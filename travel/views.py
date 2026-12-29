from datetime import date, datetime, timedelta
from decimal import Decimal
import json
import uuid

from django.contrib import messages
from django.contrib.auth import authenticate, get_user_model, login, logout, update_session_auth_hash
from django.contrib.auth.decorators import login_required
from django.contrib.auth.forms import PasswordChangeForm
from django.core.exceptions import ValidationError
from django.core.validators import validate_email
from django.db import transaction
from django.db.models import Q
from django.http import JsonResponse
from django.middleware.csrf import get_token
from django.shortcuts import get_object_or_404, redirect, render
from django.urls import reverse
from django.utils import timezone
from django.utils.http import url_has_allowed_host_and_scheme
from django.views.decorators.http import require_GET, require_POST

from .forms import KrungRegistrationForm, ProfileUpdateForm, ReviewForm
from .models import (
    DEFAULT_AVATAR_URLS,
    Booking,
    Payment,
    Property,
    Review,
    Room,
    UserProfile,
    Wishlist,
)
from .razorpay_service import (
    compute_signature,
    create_razorpay_order,
    is_live_razorpay_configured,
    verify_razorpay_signature,
)

User = get_user_model()


def _parse_iso_date(val: str):
    if not val or not isinstance(val, str):
        return None
    try:
        return datetime.strptime(val.strip(), "%Y-%m-%d").date()
    except ValueError:
        return None


def _parse_json_object(request):
    """Return the parsed JSON object, or None for malformed / non-object bodies."""
    try:
        data = json.loads(request.body.decode("utf-8"))
    except (json.JSONDecodeError, UnicodeDecodeError):
        return None
    return data if isinstance(data, dict) else None


def _to_int(value):
    if isinstance(value, bool):
        return None
    try:
        return int(value)
    except (TypeError, ValueError):
        return None


def _str_field(data, key, default=""):
    value = data.get(key)
    if isinstance(value, str):
        return value.strip()
    return default


def _safe_next_url(request, default):
    candidate = request.GET.get("next") or request.POST.get("next") or ""
    if candidate and url_has_allowed_host_and_scheme(
        candidate,
        allowed_hosts={request.get_host()},
        require_https=request.is_secure(),
    ):
        return candidate
    return default


def _serialize_property(prop: Property, wishlisted_ids: set, check_in=None, check_out=None) -> dict:
    rooms_data = []
    for room in prop.rooms.filter(is_active=True).order_by("price_per_night", "id"):
        avail = (
            room.available_units(check_in, check_out)
            if (check_in and check_out and check_out > check_in)
            else room.total_units
        )
        rooms_data.append(
            {
                "id": room.id,
                "name": room.name,
                "room_type": room.room_type,
                "room_type_label": room.get_room_type_display(),
                "price_per_night": float(room.price_per_night),
                "formatted_price": f"${int(room.price_per_night):,}",
                "max_guests": room.max_guests,
                "total_units": room.total_units,
                "available_units": avail,
                "bed_config": room.bed_config,
                "size_sqm": room.size_sqm,
                "description": room.description,
            }
        )

    reviews_data = [
        {
            "id": r.id,
            "author": r.user.get_full_name() or r.user.username,
            "avatar_url": r.reviewer_avatar_url
            or getattr(getattr(r.user, "profile", None), "avatar_url", "")
            or DEFAULT_AVATAR_URLS[0],
            "rating": r.rating,
            "title": r.title,
            "comment": r.comment,
            "created_at": r.created_at.strftime("%b %d, %Y"),
        }
        for r in prop.reviews.select_related("user", "user__profile").all()[:12]
    ]

    return {
        "id": prop.id,
        "slug": prop.slug,
        "name": prop.name,
        "area": prop.area,
        "city": prop.city,
        "country": prop.country,
        "tagline": prop.tagline,
        "category": prop.category,
        "price": float(prop.price_per_night),
        "formatted_price": prop.formatted_price(),
        "img700": prop.image_url_700,
        "img1400": prop.image_url_1400,
        "interiors": prop.interior_images,
        "host_name": prop.host_name,
        "host_avatar": prop.host_avatar_url,
        "description": prop.description,
        "amenities": prop.amenities,
        "rating": str(prop.rating),
        "rating_comma": str(prop.rating).replace(".", ","),
        "review_count": prop.review_count,
        "max_guests": prop.max_guests,
        "wishlisted": prop.id in wishlisted_ids,
        "rooms": rooms_data,
        "reviews": reviews_data,
    }


def _user_payload(user) -> dict:
    if not user or not user.is_authenticated:
        return {"is_authenticated": False}
    profile, _ = UserProfile.objects.get_or_create(user=user)
    return {
        "is_authenticated": True,
        "id": user.id,
        "username": user.username,
        "first_name": user.first_name,
        "last_name": user.last_name,
        "full_name": user.get_full_name() or user.username,
        "email": user.email,
        "phone": profile.phone,
        "avatar_url": profile.avatar_url or DEFAULT_AVATAR_URLS[0],
        "is_staff": user.is_staff,
        "is_host": profile.is_host,
    }


def _json_for_script(data) -> str:
    """Serialize JSON so it is safe to embed inside a <script> tag."""
    return (
        json.dumps(data)
        .replace("&", "\\u0026")
        .replace("<", "\\u003c")
        .replace(">", "\\u003e")
        .replace("\u2028", "\\u2028")
        .replace("\u2029", "\\u2029")
    )


def _destinations_payload(properties_qs) -> list:
    destinations = []
    by_key = {}
    for prop in properties_qs:
        key = (prop.city, prop.country)
        if key not in by_key:
            entry = {
                "city": prop.city,
                "country": prop.country,
                "tagline": prop.tagline or f"Beautiful stays in {prop.city}",
                "image": prop.image_url_700,
                "count": 0,
            }
            by_key[key] = entry
            destinations.append(entry)
        by_key[key]["count"] += 1
    return destinations


def api_destinations(request):
    props = Property.objects.filter(is_active=True).order_by("display_order", "id")
    return JsonResponse({"ok": True, "destinations": _destinations_payload(props)})


def home_view(request):
    properties = (
        Property.objects.filter(is_active=True)
        .prefetch_related("rooms", "reviews__user__profile")
        .order_by("display_order", "id")
    )
    wishlisted_ids = set()
    if request.user.is_authenticated:
        wishlisted_ids = set(
            Wishlist.objects.filter(user=request.user).values_list("property_id", flat=True)
        )

    default_ci = timezone.localdate() + timedelta(days=1)
    default_co = default_ci + timedelta(days=5)
    serialized = [
        _serialize_property(p, wishlisted_ids, default_ci, default_co) for p in properties
    ]

    booked_property_ids = []
    if request.user.is_authenticated:
        booked_property_ids = list(
            Booking.objects.filter(
                user=request.user,
                status__in=[Booking.STATUS_CONFIRMED, Booking.STATUS_COMPLETED],
            ).values_list("property_id", flat=True)
        )

    context = {
        "properties": properties,
        "properties_json": _json_for_script(serialized),
        "user_json": _json_for_script(_user_payload(request.user)),
        "booked_property_ids_json": _json_for_script(booked_property_ids),
        "initial_property_slug": request.GET.get("property", ""),
        "destinations": _destinations_payload(properties),
        "destinations_json": _json_for_script(_destinations_payload(properties)),
        "razorpay_live": is_live_razorpay_configured(),
        "avatar_choices": DEFAULT_AVATAR_URLS,
        "server_today": timezone.localdate().isoformat(),
    }
    return render(request, "travel/landing.html", context)


def _authenticate_by_identifier(request, identifier: str, password: str):
    identifier = (identifier or "").strip()
    if not identifier or not password:
        return None
    user = authenticate(request, username=identifier, password=password)
    if user is None and "@" in identifier:
        matched = User.objects.filter(email__iexact=identifier).first()
        if matched:
            user = authenticate(request, username=matched.username, password=password)
    return user


def login_view(request):
    if request.user.is_authenticated:
        return redirect("dashboard")

    next_url = _safe_next_url(request, reverse("dashboard"))
    error = None
    identifier = ""

    if request.method == "POST":
        identifier = request.POST.get("identifier", "").strip()
        password = request.POST.get("password", "")
        remember_me = request.POST.get("remember_me") == "on"
        user = _authenticate_by_identifier(request, identifier, password)
        if user is not None:
            login(request, user)
            if not remember_me:
                request.session.set_expiry(0)
            messages.success(request, f"Welcome back to Krung Travel, {user.first_name or user.username}.")
            return redirect(next_url)
        error = "Invalid email/username or password. Please check your credentials."

    return render(
        request,
        "travel/auth_login.html",
        {"error": error, "identifier": identifier, "next": next_url},
    )


def register_view(request):
    if request.user.is_authenticated:
        return redirect("dashboard")

    next_url = _safe_next_url(request, reverse("dashboard"))
    if request.method == "POST":
        form = KrungRegistrationForm(request.POST)
        if form.is_valid():
            user = form.save()
            login(request, user)
            messages.success(request, "Your Krung Travel account has been created.")
            return redirect(next_url)
    else:
        form = KrungRegistrationForm()

    return render(
        request,
        "travel/auth_register.html",
        {"form": form, "next": next_url},
    )


@require_POST
def logout_view(request):
    logout(request)
    messages.info(request, "You have signed out safely.")
    return redirect("home")


@require_POST
def api_login(request):
    data = _parse_json_object(request)
    if data is None:
        return JsonResponse({"ok": False, "error": "Invalid JSON body."}, status=400)

    identifier = _str_field(data, "identifier")
    password = data.get("password") if isinstance(data.get("password"), str) else ""
    user = _authenticate_by_identifier(request, identifier, password)
    if user is None:
        return JsonResponse(
            {"ok": False, "error": "Invalid email/username or password."},
            status=400,
        )
    login(request, user)
    wishlist_ids = list(
        Wishlist.objects.filter(user=user).values_list("property_id", flat=True)
    )
    return JsonResponse(
        {
            "ok": True,
            "csrf_token": get_token(request),
            "user": _user_payload(user),
            "wishlist_ids": wishlist_ids,
        }
    )


@require_POST
def api_register(request):
    data = _parse_json_object(request)
    if data is None:
        return JsonResponse({"ok": False, "error": "Invalid JSON body."}, status=400)

    form = KrungRegistrationForm(data)
    if not form.is_valid():
        flat_errors = []
        for field, errs in form.errors.items():
            for err in errs:
                flat_errors.append(f"{field.replace('_', ' ').title()}: {err}")
        return JsonResponse(
            {"ok": False, "error": flat_errors[0] if flat_errors else "Registration failed.", "errors": form.errors},
            status=400,
        )
    user = form.save()
    login(request, user)
    return JsonResponse(
        {
            "ok": True,
            "csrf_token": get_token(request),
            "user": _user_payload(user),
            "wishlist_ids": [],
        }
    )


@login_required
def dashboard_view(request):
    profile, _ = UserProfile.objects.get_or_create(user=request.user)
    status_filter = request.GET.get("status", "all")

    bookings_qs = (
        Booking.objects.filter(user=request.user)
        .select_related("property", "room")
        .prefetch_related("payment")
    )
    if status_filter in {
        Booking.STATUS_CONFIRMED,
        Booking.STATUS_PENDING_PAYMENT,
        Booking.STATUS_CANCELLED,
        Booking.STATUS_COMPLETED,
    }:
        bookings = bookings_qs.filter(status=status_filter)
    else:
        bookings = bookings_qs

    wishlist_items = Wishlist.objects.filter(user=request.user).select_related("property")
    all_bookings = list(bookings_qs)
    confirmed_count = sum(
        1 for b in all_bookings if b.status in (Booking.STATUS_CONFIRMED, Booking.STATUS_COMPLETED)
    )
    total_spent = sum(
        (b.total_amount for b in all_bookings if b.status in (Booking.STATUS_CONFIRMED, Booking.STATUS_COMPLETED)),
        Decimal("0.00"),
    )

    profile_form = ProfileUpdateForm(
        initial={
            "first_name": request.user.first_name,
            "last_name": request.user.last_name,
            "email": request.user.email,
            "phone": profile.phone,
            "city": profile.city,
            "country": profile.country,
            "preferred_guests": profile.preferred_guests,
            "avatar_url": profile.avatar_url or DEFAULT_AVATAR_URLS[0],
            "bio": profile.bio,
        },
        user=request.user,
    )
    password_form = PasswordChangeForm(request.user)

    return render(
        request,
        "travel/dashboard.html",
        {
            "profile": profile,
            "bookings": bookings,
            "all_bookings_count": len(all_bookings),
            "confirmed_count": confirmed_count,
            "total_spent": total_spent,
            "wishlist_items": wishlist_items,
            "profile_form": profile_form,
            "password_form": password_form,
            "status_filter": status_filter,
            "active_tab": request.GET.get("tab", "bookings"),
            "avatar_choices": DEFAULT_AVATAR_URLS,
        },
    )


@login_required
@require_POST
def profile_update_view(request):
    profile, _ = UserProfile.objects.get_or_create(user=request.user)
    form = ProfileUpdateForm(request.POST, user=request.user)
    if form.is_valid():
        cd = form.cleaned_data
        request.user.first_name = cd["first_name"].strip()
        request.user.last_name = cd["last_name"].strip()
        request.user.email = cd["email"]
        request.user.save(update_fields=["first_name", "last_name", "email"])

        profile.phone = cd.get("phone", "").strip()
        profile.city = cd.get("city", "").strip()
        profile.country = cd.get("country", "").strip()
        profile.preferred_guests = cd["preferred_guests"]
        if cd.get("avatar_url"):
            profile.avatar_url = cd["avatar_url"]
        profile.bio = cd.get("bio", "").strip()
        profile.save()
        messages.success(request, "Your profile has been updated.")
    else:
        for field, errs in form.errors.items():
            for err in errs:
                messages.error(request, f"{field.replace('_', ' ').title()}: {err}")
    return redirect(f"{reverse('dashboard')}?tab=profile")


@login_required
@require_POST
def password_change_view(request):
    form = PasswordChangeForm(request.user, request.POST)
    if form.is_valid():
        user = form.save()
        update_session_auth_hash(request, user)
        messages.success(request, "Your password has been updated securely.")
    else:
        for field, errs in form.errors.items():
            for err in errs:
                messages.error(request, err)
    return redirect(f"{reverse('dashboard')}?tab=security")


@login_required
def booking_confirmation_view(request, reference: str):
    booking = get_object_or_404(
        Booking.objects.select_related("property", "room", "user"),
        booking_reference=reference,
    )
    if booking.user_id != request.user.id and not request.user.is_staff:
        return redirect("dashboard")
    payment = getattr(booking, "payment", None)
    return render(
        request,
        "travel/booking_confirmation.html",
        {"booking": booking, "payment": payment},
    )


@login_required
@require_POST
def cancel_booking_view(request, reference: str):
    booking = get_object_or_404(Booking, booking_reference=reference, user=request.user)
    if booking.status == Booking.STATUS_CANCELLED:
        messages.info(request, "This booking is already cancelled.")
        return redirect("dashboard")
    if booking.status == Booking.STATUS_COMPLETED:
        messages.error(request, "Completed stays cannot be cancelled.")
        return redirect("dashboard")

    booking.status = Booking.STATUS_CANCELLED
    booking.save(update_fields=["status", "updated_at"])
    payment = getattr(booking, "payment", None)
    if payment and payment.status == Payment.STATUS_PAID:
        payment.status = Payment.STATUS_REFUNDED
        payment.save(update_fields=["status"])
    messages.success(request, f"Booking {booking.booking_reference} has been cancelled.")
    return redirect("dashboard")


@require_GET
def api_properties_search(request):
    check_in = _parse_iso_date(request.GET.get("check_in", ""))
    check_out = _parse_iso_date(request.GET.get("check_out", ""))
    query = (request.GET.get("q") or "").strip().lower()
    try:
        guests = max(1, int(request.GET.get("guests", "1")))
    except ValueError:
        guests = 1

    wishlisted_ids = set()
    if request.user.is_authenticated:
        wishlisted_ids = set(
            Wishlist.objects.filter(user=request.user).values_list("property_id", flat=True)
        )

    city = (request.GET.get("city") or "").strip()
    country = (request.GET.get("country") or "").strip()
    category = (request.GET.get("category") or "").strip()
    sort = (request.GET.get("sort") or "recommended").strip()
    try:
        max_price = Decimal(request.GET.get("max_price")) if request.GET.get("max_price") else None
    except Exception:
        max_price = None

    props = Property.objects.filter(is_active=True).prefetch_related("rooms", "reviews__user__profile")
    if city:
        props = props.filter(city__iexact=city)
    if country:
        props = props.filter(country__iexact=country)
    if category:
        props = props.filter(category__iexact=category)
    if max_price is not None:
        props = props.filter(price_per_night__lte=max_price)
    if query:
        props = props.filter(
            Q(name__icontains=query)
            | Q(area__icontains=query)
            | Q(city__icontains=query)
            | Q(country__icontains=query)
            | Q(category__icontains=query)
            | Q(description__icontains=query)
        )
    results = []
    for prop in props:
        matching_rooms = [
            r for r in prop.rooms.all() if r.is_active and r.max_guests >= guests
        ]
        if not matching_rooms:
            continue
        if check_in and check_out and check_out > check_in:
            if not any(r.available_units(check_in, check_out) > 0 for r in matching_rooms):
                continue
        results.append(_serialize_property(prop, wishlisted_ids, check_in, check_out))

    if sort == "price_asc":
        results.sort(key=lambda p: p["price"])
    elif sort == "price_desc":
        results.sort(key=lambda p: p["price"], reverse=True)
    elif sort == "rating":
        results.sort(key=lambda p: float(p["rating"]), reverse=True)

    return JsonResponse({"ok": True, "count": len(results), "properties": results})


@require_GET
def api_check_availability(request, pk: int):
    prop = get_object_or_404(Property, pk=pk, is_active=True)
    check_in = _parse_iso_date(request.GET.get("check_in", ""))
    check_out = _parse_iso_date(request.GET.get("check_out", ""))
    room_id_raw = request.GET.get("room_id")
    room_id = None
    if room_id_raw not in (None, ""):
        room_id = _to_int(room_id_raw)
        if room_id is None:
            return JsonResponse({"ok": False, "error": "Invalid room selection."}, status=400)

    try:
        adults = max(1, int(request.GET.get("adults", "2")))
        children = max(0, int(request.GET.get("children", "0")))
    except ValueError:
        return JsonResponse({"ok": False, "error": "Invalid guest count."}, status=400)

    total_guests = adults + children
    if not check_in or not check_out:
        return JsonResponse({"ok": False, "error": "Please select both check-in and check-out dates."}, status=400)
    if check_out <= check_in:
        return JsonResponse({"ok": False, "error": "Check-out date must be after check-in date."}, status=400)
    earliest_allowed = timezone.localdate()
    if check_in < earliest_allowed:
        return JsonResponse({"ok": False, "error": "Check-in date cannot be in the past."}, status=400)

    nights = (check_out - check_in).days
    if nights > 90:
        return JsonResponse({"ok": False, "error": "Maximum stay duration is 90 nights."}, status=400)

    rooms_qs = prop.rooms.filter(is_active=True).order_by("price_per_night", "id")
    if room_id:
        rooms_qs = rooms_qs.filter(pk=room_id)
        if not rooms_qs.exists():
            return JsonResponse({"ok": False, "error": "Selected room is not available for this property."}, status=400)

    rooms_payload = []
    any_available = False
    for room in rooms_qs:
        units_left = room.available_units(check_in, check_out)
        capacity_ok = total_guests <= room.max_guests
        is_avail = units_left > 0 and capacity_ok
        if is_avail:
            any_available = True
        subtotal = (room.price_per_night * Decimal(nights)).quantize(Decimal("0.01"))
        taxes = (subtotal * Decimal("0.10")).quantize(Decimal("0.01"))
        total = (subtotal + taxes).quantize(Decimal("0.01"))
        rooms_payload.append(
            {
                "id": room.id,
                "name": room.name,
                "room_type": room.room_type,
                "room_type_label": room.get_room_type_display(),
                "price_per_night": float(room.price_per_night),
                "max_guests": room.max_guests,
                "available_units": units_left,
                "capacity_ok": capacity_ok,
                "available": is_avail,
                "nights": nights,
                "subtotal": float(subtotal),
                "taxes_and_fees": float(taxes),
                "total_amount": float(total),
                "bed_config": room.bed_config,
                "size_sqm": room.size_sqm,
            }
        )

    return JsonResponse(
        {
            "ok": True,
            "property_id": prop.id,
            "check_in": check_in.isoformat(),
            "check_out": check_out.isoformat(),
            "nights": nights,
            "total_guests": total_guests,
            "available": any_available,
            "rooms": rooms_payload,
        }
    )


@require_POST
def api_create_booking(request):
    if not request.user.is_authenticated:
        return JsonResponse(
            {"ok": False, "auth_required": True, "error": "Please sign in to complete your booking."},
            status=401,
        )
    data = _parse_json_object(request)
    if data is None:
        return JsonResponse({"ok": False, "error": "Invalid JSON body."}, status=400)

    property_id = _to_int(data.get("property_id"))
    if property_id is None:
        return JsonResponse({"ok": False, "error": "Invalid property."}, status=400)
    prop = get_object_or_404(Property, pk=property_id, is_active=True)
    check_in = _parse_iso_date(data.get("check_in"))
    check_out = _parse_iso_date(data.get("check_out"))
    if not check_in or not check_out or check_out <= check_in:
        return JsonResponse(
            {"ok": False, "error": "Check-out date must be after check-in date."},
            status=400,
        )
    earliest_allowed = timezone.localdate()
    if check_in < earliest_allowed:
        return JsonResponse({"ok": False, "error": "Check-in date cannot be in the past."}, status=400)
    nights = (check_out - check_in).days
    if nights > 90:
        return JsonResponse({"ok": False, "error": "Maximum stay duration is 90 nights."}, status=400)

    try:
        adults = max(1, int(data.get("adults", 2)))
        children = max(0, int(data.get("children", 0)))
    except (TypeError, ValueError):
        return JsonResponse({"ok": False, "error": "Invalid guest count."}, status=400)

    guest_name = (
        _str_field(data, "guest_name")
        or request.user.get_full_name().strip()
        or request.user.username
    )
    guest_email = (
        _str_field(data, "guest_email")
        or (request.user.email or "").strip()
    )
    guest_phone = _str_field(data, "guest_phone") or (
        getattr(getattr(request.user, "profile", None), "phone", "") or ""
    )
    special_requests = _str_field(data, "special_requests")

    if not guest_email:
        return JsonResponse({"ok": False, "error": "Guest email is required for booking confirmation."}, status=400)
    try:
        validate_email(guest_email)
    except ValidationError:
        return JsonResponse({"ok": False, "error": "Please enter a valid guest email address."}, status=400)

    room_id_raw = data.get("room_id")
    room_id = None
    if room_id_raw not in (None, ""):
        room_id = _to_int(room_id_raw)
        if room_id is None:
            return JsonResponse({"ok": False, "error": "Invalid room selection."}, status=400)

    try:
        with transaction.atomic():
            rooms_qs = Room.objects.select_for_update().filter(property=prop, is_active=True)
            if room_id:
                room = get_object_or_404(rooms_qs, pk=room_id)
            else:
                room = rooms_qs.order_by("price_per_night", "id").first()
            if room is None:
                return JsonResponse({"ok": False, "error": "No active rooms found for this property."}, status=400)

            if (adults + children) > room.max_guests:
                return JsonResponse(
                    {
                        "ok": False,
                        "error": f"{room.name} accommodates up to {room.max_guests} guests.",
                    },
                    status=400,
                )

            if room.available_units(check_in, check_out) <= 0:
                return JsonResponse(
                    {
                        "ok": False,
                        "error": f"{room.name} is fully booked for those dates. Please pick another room or date range.",
                    },
                    status=409,
                )

            nights = (check_out - check_in).days
            subtotal = (room.price_per_night * Decimal(nights)).quantize(Decimal("0.01"))
            taxes = (subtotal * Decimal("0.10")).quantize(Decimal("0.01"))
            total_amount = (subtotal + taxes).quantize(Decimal("0.01"))

            booking = Booking(
                user=request.user,
                property=prop,
                room=room,
                check_in=check_in,
                check_out=check_out,
                adults=adults,
                children=children,
                total_nights=nights,
                nightly_rate=room.price_per_night,
                taxes_and_fees=taxes,
                total_amount=total_amount,
                status=Booking.STATUS_PENDING_PAYMENT,
                guest_name=guest_name,
                guest_email=guest_email,
                guest_phone=guest_phone,
                special_requests=special_requests,
            )
            booking.full_clean()
            booking.save()

            order_data = create_razorpay_order(booking)
            payment = Payment.objects.create(
                booking=booking,
                user=request.user,
                razorpay_order_id=order_data["order_id"],
                amount=booking.total_amount,
                currency=order_data["currency"],
                status=Payment.STATUS_CREATED,
                gateway_mode=order_data["mode"],
                raw_payload=order_data.get("raw", {}),
            )
    except ValidationError as exc:
        return JsonResponse({"ok": False, "error": "; ".join(exc.messages)}, status=400)
    except RuntimeError as exc:
        return JsonResponse({"ok": False, "error": str(exc)}, status=502)

    return JsonResponse(
        {
            "ok": True,
            "booking": {
                "id": booking.id,
                "reference": booking.booking_reference,
                "property_name": prop.name,
                "property_area": prop.area,
                "room_name": room.name,
                "check_in": booking.check_in.isoformat(),
                "check_out": booking.check_out.isoformat(),
                "nights": booking.total_nights,
                "guests": booking.total_guests,
                "nightly_rate": float(booking.nightly_rate),
                "taxes_and_fees": float(booking.taxes_and_fees),
                "total_amount": float(booking.total_amount),
                "guest_name": booking.guest_name,
                "guest_email": booking.guest_email,
                "guest_phone": booking.guest_phone,
            },
            "razorpay": {
                "key_id": order_data["key_id"],
                "order_id": payment.razorpay_order_id,
                "amount": order_data["amount_subunits"],
                "currency": payment.currency,
                "mode": payment.gateway_mode,
                "name": "Krung Travel",
                "description": f"{prop.name} · {room.name} ({booking.total_nights} nights)",
            },
        }
    )


@require_POST
def api_sandbox_authorize(request):
    if not request.user.is_authenticated:
        return JsonResponse({"ok": False, "error": "Authentication required."}, status=401)
    data = _parse_json_object(request)
    if data is None:
        return JsonResponse({"ok": False, "error": "Invalid JSON body."}, status=400)

    order_id = data.get("razorpay_order_id")
    if not isinstance(order_id, str) or not order_id:
        return JsonResponse({"ok": False, "error": "Missing Razorpay order id."}, status=400)
    method = _str_field(data, "method", "card")[:40] or "card"
    payment = get_object_or_404(Payment, razorpay_order_id=order_id, user=request.user)
    if payment.gateway_mode != "sandbox":
        return JsonResponse(
            {"ok": False, "error": "Sandbox authorization is disabled in live Razorpay mode."},
            status=400,
        )
    if payment.booking.status == Booking.STATUS_CANCELLED:
        return JsonResponse(
            {"ok": False, "error": "This booking has been cancelled and can no longer be paid."},
            status=400,
        )
    if payment.status == Payment.STATUS_PAID:
        return JsonResponse(
            {"ok": False, "error": "This payment has already been completed."},
            status=400,
        )

    payment_id = f"pay_krg_{uuid.uuid4().hex[:14]}"
    signature = compute_signature(order_id, payment_id, "sandbox")
    return JsonResponse(
        {
            "ok": True,
            "razorpay_order_id": order_id,
            "razorpay_payment_id": payment_id,
            "razorpay_signature": signature,
            "method": method,
        }
    )


@require_POST
def api_verify_payment(request):
    if not request.user.is_authenticated:
        return JsonResponse({"ok": False, "error": "Authentication required."}, status=401)
    data = _parse_json_object(request)
    if data is None:
        return JsonResponse({"ok": False, "error": "Invalid JSON body."}, status=400)

    order_id = data.get("razorpay_order_id")
    payment_id = data.get("razorpay_payment_id")
    signature = data.get("razorpay_signature")
    if not all(isinstance(v, str) and v for v in (order_id, payment_id, signature)):
        return JsonResponse(
            {"ok": False, "error": "Missing Razorpay payment verification fields."},
            status=400,
        )
    method = _str_field(data, "method", "razorpay")[:40] or "razorpay"

    with transaction.atomic():
        payment = get_object_or_404(
            Payment.objects.select_for_update().select_related("booking", "booking__room", "booking__property"),
            razorpay_order_id=order_id,
            user=request.user,
        )
        booking = payment.booking
        if not verify_razorpay_signature(order_id, payment_id, signature, payment.gateway_mode):
            # Never downgrade an already paid payment because of a bad/forged retry.
            if payment.status == Payment.STATUS_CREATED:
                payment.status = Payment.STATUS_FAILED
                payment.save(update_fields=["status"])
            return JsonResponse(
                {"ok": False, "error": "Razorpay signature verification failed."},
                status=400,
            )

        if booking.status == Booking.STATUS_CANCELLED:
            return JsonResponse(
                {"ok": False, "error": "This booking has been cancelled and can no longer be paid."},
                status=400,
            )

        if payment.status != Payment.STATUS_PAID:
            payment.razorpay_payment_id = payment_id
            payment.razorpay_signature = signature
            payment.payment_method = method
            payment.status = Payment.STATUS_PAID
            payment.paid_at = timezone.now()
            payment.save()

            booking.status = Booking.STATUS_CONFIRMED
            booking.save(update_fields=["status", "updated_at"])

    return JsonResponse(
        {
            "ok": True,
            "booking_reference": booking.booking_reference,
            "payment_id": payment.razorpay_payment_id,
            "confirmation_url": reverse("booking_confirmation", args=[booking.booking_reference]),
            "property_id": booking.property_id,
        }
    )


@require_POST
def api_toggle_wishlist(request):
    if not request.user.is_authenticated:
        return JsonResponse(
            {"ok": False, "auth_required": True, "error": "Sign in to save places to your wishlist."},
            status=401,
        )
    data = _parse_json_object(request)
    if data is None:
        return JsonResponse({"ok": False, "error": "Invalid JSON body."}, status=400)

    property_id = _to_int(data.get("property_id"))
    if property_id is None:
        return JsonResponse({"ok": False, "error": "Invalid property."}, status=400)
    prop = get_object_or_404(Property, pk=property_id, is_active=True)
    existing = Wishlist.objects.filter(user=request.user, property=prop).first()
    if existing:
        existing.delete()
        wishlisted = False
    else:
        Wishlist.objects.create(user=request.user, property=prop)
        wishlisted = True

    count = Wishlist.objects.filter(user=request.user).count()
    return JsonResponse({"ok": True, "wishlisted": wishlisted, "wishlist_count": count})


@require_POST
def api_submit_review(request, pk: int):
    if not request.user.is_authenticated:
        return JsonResponse(
            {"ok": False, "auth_required": True, "error": "Sign in to leave a review."},
            status=401,
        )
    prop = get_object_or_404(Property, pk=pk, is_active=True)
    data = _parse_json_object(request)
    if data is None:
        return JsonResponse({"ok": False, "error": "Invalid JSON body."}, status=400)

    form = ReviewForm(data)
    if not form.is_valid():
        return JsonResponse(
            {"ok": False, "error": "Please enter a rating (1-5), title, and review comment."},
            status=400,
        )

    profile, _ = UserProfile.objects.get_or_create(user=request.user)
    review = form.save(commit=False)
    review.property = prop
    review.user = request.user
    review.reviewer_avatar_url = profile.avatar_url or DEFAULT_AVATAR_URLS[0]
    review.save()

    prop.refresh_from_db()
    reviews_data = [
        {
            "id": r.id,
            "author": r.user.get_full_name() or r.user.username,
            "avatar_url": r.reviewer_avatar_url or DEFAULT_AVATAR_URLS[0],
            "rating": r.rating,
            "title": r.title,
            "comment": r.comment,
            "created_at": r.created_at.strftime("%b %d, %Y"),
        }
        for r in prop.reviews.select_related("user").all()[:12]
    ]
    return JsonResponse(
        {
            "ok": True,
            "rating": str(prop.rating),
            "rating_comma": str(prop.rating).replace(".", ","),
            "review_count": prop.review_count,
            "reviews": reviews_data,
        }
    )


@require_POST
def api_become_host(request):
    if not request.user.is_authenticated:
        return JsonResponse(
            {"ok": False, "auth_required": True, "error": "Sign in to register as a Krung Travel host."},
            status=401,
        )
    profile, _ = UserProfile.objects.get_or_create(user=request.user)
    profile.is_host = True
    profile.save(update_fields=["is_host", "updated_at"])
    return JsonResponse({"ok": True, "is_host": True, "message": "Host privileges enabled on your profile."})
