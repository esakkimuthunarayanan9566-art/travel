from django.conf import settings


def krung_globals(request):
    wishlist_count = 0
    if request.user.is_authenticated:
        wishlist_count = request.user.wishlist_items.count()
    return {
        "brand_name": "Krung Travel",
        "wishlist_count": wishlist_count,
        "razorpay_live_configured": bool(
            settings.RAZORPAY_KEY_ID and settings.RAZORPAY_KEY_SECRET
        ),
    }
