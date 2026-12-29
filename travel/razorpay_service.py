import base64
import hashlib
import hmac
import json
import urllib.error
import urllib.request
import uuid

from django.conf import settings


def is_live_razorpay_configured() -> bool:
    return bool(settings.RAZORPAY_KEY_ID and settings.RAZORPAY_KEY_SECRET)


def create_razorpay_order(booking) -> dict:
    """
    Creates a Razorpay order via the official REST API when RAZORPAY_KEY_ID and
    RAZORPAY_KEY_SECRET are configured, or falls back to a deterministic sandbox
    order for local development with genuine HMAC-SHA256 verification.
    """
    currency = getattr(settings, "RAZORPAY_CURRENCY", "USD") or "USD"
    amount_subunits = int(round(float(booking.total_amount) * 100))

    if is_live_razorpay_configured():
        payload = json.dumps(
            {
                "amount": amount_subunits,
                "currency": currency,
                "receipt": booking.booking_reference,
                "notes": {
                    "property": booking.property.name,
                    "room": booking.room.name,
                    "check_in": booking.check_in.isoformat(),
                    "check_out": booking.check_out.isoformat(),
                },
            }
        ).encode("utf-8")
        auth_bytes = f"{settings.RAZORPAY_KEY_ID}:{settings.RAZORPAY_KEY_SECRET}".encode("utf-8")
        auth_header = base64.b64encode(auth_bytes).decode("ascii")
        req = urllib.request.Request(
            "https://api.razorpay.com/v1/orders",
            data=payload,
            headers={
                "Content-Type": "application/json",
                "Authorization": f"Basic {auth_header}",
            },
            method="POST",
        )
        try:
            with urllib.request.urlopen(req, timeout=15) as resp:
                data = json.loads(resp.read().decode("utf-8"))
            return {
                "order_id": data["id"],
                "key_id": settings.RAZORPAY_KEY_ID,
                "amount_subunits": data.get("amount", amount_subunits),
                "currency": data.get("currency", currency),
                "mode": "live",
                "raw": data,
            }
        except (urllib.error.URLError, urllib.error.HTTPError, KeyError) as exc:
            raise RuntimeError(f"Razorpay order creation failed: {exc}") from exc

    order_id = f"order_krg_{uuid.uuid4().hex[:14]}"
    return {
        "order_id": order_id,
        "key_id": "rzp_test_krungsandbox",
        "amount_subunits": amount_subunits,
        "currency": currency,
        "mode": "sandbox",
        "raw": {
            "id": order_id,
            "amount": amount_subunits,
            "currency": currency,
            "receipt": booking.booking_reference,
            "status": "created",
        },
    }


def compute_signature(order_id: str, payment_id: str, mode: str) -> str:
    secret = (
        settings.RAZORPAY_KEY_SECRET
        if mode == "live" and settings.RAZORPAY_KEY_SECRET
        else settings.RAZORPAY_SANDBOX_SECRET
    )
    msg = f"{order_id}|{payment_id}".encode("utf-8")
    return hmac.new(secret.encode("utf-8"), msg, hashlib.sha256).hexdigest()


def verify_razorpay_signature(order_id: str, payment_id: str, signature: str, mode: str) -> bool:
    if not order_id or not payment_id or not signature:
        return False
    expected = compute_signature(order_id, payment_id, mode)
    return hmac.compare_digest(expected, signature)
