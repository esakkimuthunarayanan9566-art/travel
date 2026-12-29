import builtins
from datetime import timedelta
from decimal import Decimal
import uuid

from django.conf import settings
from django.core.exceptions import ValidationError
from django.core.validators import MaxValueValidator, MinValueValidator
from django.db import models
from django.templatetags.static import static
from django.utils import timezone


DEFAULT_AVATAR_URLS = [
    static("travel/images/avatar-1.webp"),
    static("travel/images/avatar-2.webp"),
    static("travel/images/avatar-3.webp"),
]


class UserProfile(models.Model):
    user = models.OneToOneField(
        settings.AUTH_USER_MODEL,
        on_delete=models.CASCADE,
        related_name="profile",
    )
    phone = models.CharField(max_length=32, blank=True)
    city = models.CharField(max_length=80, default="Bangkok", blank=True)
    country = models.CharField(max_length=80, default="Thailand", blank=True)
    bio = models.TextField(blank=True)
    avatar_url = models.CharField(max_length=500, default=DEFAULT_AVATAR_URLS[0], blank=True)
    preferred_guests = models.PositiveSmallIntegerField(
        default=2, validators=[MinValueValidator(1), MaxValueValidator(16)]
    )
    is_host = models.BooleanField(default=False)
    created_at = models.DateTimeField(auto_now_add=True)
    updated_at = models.DateTimeField(auto_now=True)

    def __str__(self):
        return f"Profile({self.user.username})"


class Property(models.Model):
    CATEGORY_CHOICES = [
        ("Villas", "Villas"),
        ("Teak Houses", "Teak Houses"),
        ("Sky Condos", "Sky Condos"),
        ("Suites", "Suites"),
        ("Canal Houses", "Canal Houses"),
        ("Pool Cabanas", "Pool Cabanas"),
        ("River Residences", "River Residences"),
        ("Boutique Resorts", "Boutique Resorts"),
    ]

    slug = models.SlugField(max_length=120, unique=True)
    name = models.CharField(max_length=160)
    area = models.CharField(max_length=160)
    city = models.CharField(max_length=80, default="Bangkok")
    country = models.CharField(max_length=80, default="Thailand")
    tagline = models.CharField(max_length=160, blank=True)
    category = models.CharField(max_length=60, choices=CATEGORY_CHOICES, default="Villas")
    price_per_night = models.DecimalField(max_digits=10, decimal_places=2)
    image_url_700 = models.CharField(max_length=500)
    image_url_1400 = models.CharField(max_length=500)
    interior_images = models.JSONField(default=list)
    host_name = models.CharField(max_length=120, default="Ploy Sirikul")
    host_avatar_url = models.CharField(max_length=500, default=DEFAULT_AVATAR_URLS[0])
    description = models.TextField()
    amenities = models.JSONField(default=list)
    base_rating = models.DecimalField(max_digits=3, decimal_places=2, default=Decimal("4.80"))
    base_review_count = models.PositiveIntegerField(default=125)
    rating = models.DecimalField(max_digits=3, decimal_places=1, default=Decimal("4.8"))
    review_count = models.PositiveIntegerField(default=128)
    max_guests = models.PositiveSmallIntegerField(default=6)
    display_order = models.PositiveSmallIntegerField(default=1)
    is_active = models.BooleanField(default=True)
    created_at = models.DateTimeField(auto_now_add=True)
    updated_at = models.DateTimeField(auto_now=True)

    class Meta:
        ordering = ["display_order", "id"]
        verbose_name_plural = "Properties"

    def __str__(self):
        return f"{self.name} ({self.area})"

    def formatted_price(self):
        return f"${int(self.price_per_night):,}"

    def recalculate_rating(self):
        reviews = self.reviews.all()
        db_count = reviews.count()
        total_reviews = self.base_review_count + db_count
        if total_reviews == 0:
            self.rating = Decimal("4.8")
            self.review_count = 0
        else:
            weighted_sum = self.base_rating * self.base_review_count + sum(
                Decimal(r.rating) for r in reviews
            )
            avg = (weighted_sum / Decimal(total_reviews)).quantize(Decimal("0.1"))
            self.rating = avg
            self.review_count = total_reviews
        self.save(update_fields=["rating", "review_count", "updated_at"])


class Room(models.Model):
    ROOM_TYPES = [
        ("villa", "Private Villa"),
        ("suite", "River Suite"),
        ("pavilion", "Teak Pavilion"),
        ("penthouse", "Skyline Penthouse"),
        ("residence", "Grand Residence"),
    ]

    property = models.ForeignKey(Property, on_delete=models.CASCADE, related_name="rooms")
    name = models.CharField(max_length=140)
    room_type = models.CharField(max_length=32, choices=ROOM_TYPES, default="villa")
    price_per_night = models.DecimalField(max_digits=10, decimal_places=2)
    max_guests = models.PositiveSmallIntegerField(
        default=4, validators=[MinValueValidator(1), MaxValueValidator(16)]
    )
    total_units = models.PositiveSmallIntegerField(
        default=2, validators=[MinValueValidator(1), MaxValueValidator(50)]
    )
    bed_config = models.CharField(max_length=120, default="1 King Bed · Sunset Terrace")
    size_sqm = models.PositiveSmallIntegerField(default=95)
    description = models.TextField(blank=True)
    is_active = models.BooleanField(default=True)

    class Meta:
        ordering = ["price_per_night", "id"]

    def __str__(self):
        return f"{self.property.name} — {self.name}"

    def available_units(self, check_in, check_out):
        if not self.is_active or not check_in or not check_out or check_out <= check_in:
            return 0
        hold_cutoff = timezone.now() - timedelta(minutes=15)
        overlapping = self.bookings.filter(
            check_in__lt=check_out,
            check_out__gt=check_in,
        ).filter(
            models.Q(status=Booking.STATUS_CONFIRMED)
            | models.Q(status=Booking.STATUS_PENDING_PAYMENT, created_at__gte=hold_cutoff)
        )
        booked_count = overlapping.count()
        return max(0, self.total_units - booked_count)


class Booking(models.Model):
    STATUS_PENDING_PAYMENT = "pending_payment"
    STATUS_CONFIRMED = "confirmed"
    STATUS_CANCELLED = "cancelled"
    STATUS_COMPLETED = "completed"

    STATUS_CHOICES = [
        (STATUS_PENDING_PAYMENT, "Pending Payment"),
        (STATUS_CONFIRMED, "Confirmed"),
        (STATUS_CANCELLED, "Cancelled"),
        (STATUS_COMPLETED, "Completed"),
    ]

    booking_reference = models.CharField(max_length=24, unique=True, editable=False)
    user = models.ForeignKey(
        settings.AUTH_USER_MODEL, on_delete=models.CASCADE, related_name="bookings"
    )
    property = models.ForeignKey(Property, on_delete=models.CASCADE, related_name="bookings")
    room = models.ForeignKey(Room, on_delete=models.CASCADE, related_name="bookings")
    check_in = models.DateField()
    check_out = models.DateField()
    adults = models.PositiveSmallIntegerField(
        default=2, validators=[MinValueValidator(1), MaxValueValidator(16)]
    )
    children = models.PositiveSmallIntegerField(
        default=0, validators=[MinValueValidator(0), MaxValueValidator(12)]
    )
    total_nights = models.PositiveSmallIntegerField(default=1)
    nightly_rate = models.DecimalField(max_digits=10, decimal_places=2)
    taxes_and_fees = models.DecimalField(max_digits=10, decimal_places=2, default=Decimal("0.00"))
    total_amount = models.DecimalField(max_digits=10, decimal_places=2)
    status = models.CharField(
        max_length=24, choices=STATUS_CHOICES, default=STATUS_PENDING_PAYMENT
    )
    guest_name = models.CharField(max_length=150)
    guest_email = models.EmailField()
    guest_phone = models.CharField(max_length=32, blank=True)
    special_requests = models.TextField(blank=True)
    created_at = models.DateTimeField(auto_now_add=True)
    updated_at = models.DateTimeField(auto_now=True)

    class Meta:
        ordering = ["-created_at"]
        indexes = [
            models.Index(fields=["room", "check_in", "check_out", "status"]),
            models.Index(fields=["user", "status"]),
        ]

    def __str__(self):
        return f"{self.booking_reference} · {self.property.name}"

    @builtins.property
    def total_guests(self):
        return self.adults + self.children

    def clean(self):
        if self.check_in and self.check_out and self.check_out <= self.check_in:
            raise ValidationError("Check-out date must be after check-in date.")
        if self.room_id and self.property_id and self.room.property_id != self.property_id:
            raise ValidationError("Selected room does not belong to the chosen property.")
        if self.room_id and (self.adults + self.children) > self.room.max_guests:
            raise ValidationError(
                f"Selected room accommodates up to {self.room.max_guests} guests."
            )

    def save(self, *args, **kwargs):
        if not self.booking_reference:
            self.booking_reference = f"KRG-{timezone.now().year}-{uuid.uuid4().hex[:6].upper()}"
        if self.check_in and self.check_out and self.check_out > self.check_in:
            self.total_nights = (self.check_out - self.check_in).days
        if not self.nightly_rate and self.room_id:
            self.nightly_rate = self.room.price_per_night
        if self.nightly_rate is not None and self.total_nights:
            subtotal = self.nightly_rate * Decimal(self.total_nights)
            if not self.taxes_and_fees:
                self.taxes_and_fees = (subtotal * Decimal("0.10")).quantize(Decimal("0.01"))
            self.total_amount = (subtotal + self.taxes_and_fees).quantize(Decimal("0.01"))
        super().save(*args, **kwargs)


class Payment(models.Model):
    STATUS_CREATED = "created"
    STATUS_PAID = "paid"
    STATUS_FAILED = "failed"
    STATUS_REFUNDED = "refunded"

    STATUS_CHOICES = [
        (STATUS_CREATED, "Created"),
        (STATUS_PAID, "Paid"),
        (STATUS_FAILED, "Failed"),
        (STATUS_REFUNDED, "Refunded"),
    ]

    booking = models.OneToOneField(
        Booking, on_delete=models.CASCADE, related_name="payment"
    )
    user = models.ForeignKey(
        settings.AUTH_USER_MODEL, on_delete=models.CASCADE, related_name="payments"
    )
    razorpay_order_id = models.CharField(max_length=120, unique=True)
    razorpay_payment_id = models.CharField(max_length=120, blank=True)
    razorpay_signature = models.CharField(max_length=256, blank=True)
    amount = models.DecimalField(max_digits=10, decimal_places=2)
    currency = models.CharField(max_length=8, default="USD")
    status = models.CharField(max_length=20, choices=STATUS_CHOICES, default=STATUS_CREATED)
    payment_method = models.CharField(max_length=40, blank=True)
    gateway_mode = models.CharField(max_length=20, default="sandbox")
    raw_payload = models.JSONField(default=dict, blank=True)
    created_at = models.DateTimeField(auto_now_add=True)
    paid_at = models.DateTimeField(null=True, blank=True)

    class Meta:
        ordering = ["-created_at"]

    def __str__(self):
        return f"{self.razorpay_order_id} ({self.status})"


class Wishlist(models.Model):
    user = models.ForeignKey(
        settings.AUTH_USER_MODEL, on_delete=models.CASCADE, related_name="wishlist_items"
    )
    property = models.ForeignKey(
        Property, on_delete=models.CASCADE, related_name="wishlisted_by"
    )
    created_at = models.DateTimeField(auto_now_add=True)

    class Meta:
        unique_together = ("user", "property")
        ordering = ["-created_at"]

    def __str__(self):
        return f"{self.user.username} ♥ {self.property.name}"


class Review(models.Model):
    property = models.ForeignKey(Property, on_delete=models.CASCADE, related_name="reviews")
    user = models.ForeignKey(
        settings.AUTH_USER_MODEL, on_delete=models.CASCADE, related_name="reviews"
    )
    booking = models.ForeignKey(
        Booking, on_delete=models.SET_NULL, null=True, blank=True, related_name="reviews"
    )
    rating = models.PositiveSmallIntegerField(
        validators=[MinValueValidator(1), MaxValueValidator(5)]
    )
    title = models.CharField(max_length=120)
    comment = models.TextField()
    reviewer_avatar_url = models.CharField(max_length=500, blank=True)
    created_at = models.DateTimeField(auto_now_add=True)

    class Meta:
        ordering = ["-created_at"]

    def __str__(self):
        return f"{self.property.name} · {self.rating}★ by {self.user.username}"
