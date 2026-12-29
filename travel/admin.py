from django.contrib import admin
from django.contrib.auth import get_user_model
from django.contrib.auth.admin import UserAdmin as BaseUserAdmin
from django.utils.html import format_html

from .models import Booking, Payment, Property, Review, Room, UserProfile, Wishlist

User = get_user_model()

admin.site.site_header = "Krung Travel Administration"
admin.site.site_title = "Krung Travel Admin"
admin.site.index_title = "Bangkok Hospitality, Bookings & Payments Control"


class UserProfileInline(admin.StackedInline):
    model = UserProfile
    can_delete = False
    verbose_name_plural = "Krung Profile"


class CustomUserAdmin(BaseUserAdmin):
    inlines = (UserProfileInline,)
    list_display = ("username", "email", "first_name", "last_name", "is_staff", "date_joined")
    list_filter = ("is_staff", "is_superuser", "is_active")


admin.site.unregister(User)
admin.site.register(User, CustomUserAdmin)


class RoomInline(admin.TabularInline):
    model = Room
    extra = 1
    fields = ("name", "room_type", "price_per_night", "max_guests", "total_units", "size_sqm", "is_active")


@admin.register(Property)
class PropertyAdmin(admin.ModelAdmin):
    list_display = (
        "display_order",
        "name",
        "area",
        "city",
        "country",
        "category",
        "price_per_night",
        "rating",
        "review_count",
        "max_guests",
        "is_active",
    )
    list_display_links = ("name",)
    list_filter = ("category", "city", "country", "is_active", "area")
    search_fields = ("name", "area", "city", "country", "slug", "host_name")
    prepopulated_fields = {"slug": ("name",)}
    inlines = [RoomInline]
    ordering = ("display_order", "id")


@admin.register(Room)
class RoomAdmin(admin.ModelAdmin):
    list_display = ("name", "property", "room_type", "price_per_night", "max_guests", "total_units", "is_active")
    list_filter = ("room_type", "is_active", "property")
    search_fields = ("name", "property__name", "bed_config")


@admin.register(Booking)
class BookingAdmin(admin.ModelAdmin):
    list_display = (
        "booking_reference",
        "user",
        "property",
        "room",
        "check_in",
        "check_out",
        "total_nights",
        "total_amount",
        "status_badge",
        "created_at",
    )
    list_filter = ("status", "check_in", "property")
    search_fields = ("booking_reference", "user__username", "user__email", "guest_name", "guest_email", "property__name")
    readonly_fields = ("booking_reference", "total_nights", "total_amount", "created_at", "updated_at")
    actions = ["mark_confirmed", "mark_cancelled", "mark_completed"]

    @admin.display(description="Status")
    def status_badge(self, obj):
        colors = {
            "confirmed": "#16a34a",
            "pending_payment": "#f39419",
            "cancelled": "#dc2626",
            "completed": "#2563eb",
        }
        color = colors.get(obj.status, "#5c5156")
        return format_html(
            '<span style="padding:3px 10px;border-radius:12px;color:#fff;background:{};font-weight:600;font-size:11px;">{}</span>',
            color,
            obj.get_status_display(),
        )

    @admin.action(description="Mark selected bookings as Confirmed")
    def mark_confirmed(self, request, queryset):
        queryset.update(status=Booking.STATUS_CONFIRMED)

    @admin.action(description="Mark selected bookings as Cancelled")
    def mark_cancelled(self, request, queryset):
        queryset.update(status=Booking.STATUS_CANCELLED)

    @admin.action(description="Mark selected bookings as Completed")
    def mark_completed(self, request, queryset):
        queryset.update(status=Booking.STATUS_COMPLETED)


@admin.register(Payment)
class PaymentAdmin(admin.ModelAdmin):
    list_display = (
        "razorpay_order_id",
        "razorpay_payment_id",
        "booking",
        "user",
        "amount",
        "currency",
        "gateway_mode",
        "status",
        "paid_at",
    )
    list_filter = ("status", "gateway_mode", "currency")
    search_fields = ("razorpay_order_id", "razorpay_payment_id", "booking__booking_reference", "user__email")
    readonly_fields = ("razorpay_order_id", "razorpay_payment_id", "razorpay_signature", "raw_payload", "created_at", "paid_at")


@admin.register(Review)
class ReviewAdmin(admin.ModelAdmin):
    list_display = ("property", "user", "rating", "title", "created_at")
    list_filter = ("rating", "property")
    search_fields = ("title", "comment", "user__username", "property__name")


@admin.register(Wishlist)
class WishlistAdmin(admin.ModelAdmin):
    list_display = ("user", "property", "created_at")
    list_filter = ("property",)
    search_fields = ("user__username", "user__email", "property__name")
