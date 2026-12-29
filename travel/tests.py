from datetime import date, timedelta
from decimal import Decimal
import json

from django.contrib.auth import get_user_model
from django.core import mail
from django.test import Client, TestCase, override_settings
from django.urls import reverse
from django.utils import timezone

from .models import Booking, Payment, Property, Review, Room, UserProfile, Wishlist
from .razorpay_service import compute_signature

User = get_user_model()


@override_settings(RAZORPAY_KEY_ID="", RAZORPAY_KEY_SECRET="")
class KrungTravelTests(TestCase):
    @classmethod
    def setUpTestData(cls):
        cls.user = User.objects.create_user(
            username="niran",
            email="niran@krungtravel.com",
            password="StrongPassword!123",
            first_name="Niran",
            last_name="Sukhothai",
        )
        cls.admin = User.objects.create_superuser(
            username="boss",
            email="boss@krungtravel.com",
            password="BossPassword!123",
        )
        cls.prop = Property.objects.create(
            slug="riverside-teak-villa",
            name="Riverside Teak Villa",
            area="Khlong San, Bangkok",
            category="Villas",
            price_per_night=Decimal("1300.00"),
            image_url_700="/static/travel/images/property-riverside-teak-villa.webp",
            image_url_1400="/static/travel/images/property-riverside-teak-villa.webp",
            interior_images=[],
            description="Teak villa overlooking the river.",
            amenities=["Wi-Fi", "Personal Bar"],
            max_guests=4,
            display_order=1,
        )
        cls.room = Room.objects.create(
            property=cls.prop,
            name="Lantern Teak Sanctuary",
            room_type="villa",
            price_per_night=Decimal("1300.00"),
            max_guests=4,
            total_units=1,
        )

    def test_landing_page_renders_and_contains_brand(self):
        resp = self.client.get(reverse("home"))
        self.assertEqual(resp.status_code, 200)
        self.assertContains(resp, "Krung Travel")
        self.assertContains(resp, "WELCOME")
        self.assertContains(resp, "Recomended Places to Stay")
        self.assertContains(resp, "Riverside Teak Villa")

    def test_registration_login_by_email_and_password_reset(self):
        c = Client()
        reg_resp = c.post(
            reverse("register"),
            {
                "username": "suda_bkk",
                "first_name": "Suda",
                "last_name": "Rattan",
                "email": "suda@krungtravel.com",
                "phone": "+66812345678",
                "password1": "BangkokStay!2026",
                "password2": "BangkokStay!2026",
            },
        )
        self.assertEqual(reg_resp.status_code, 302)
        new_user = User.objects.get(username="suda_bkk")
        self.assertEqual(new_user.profile.phone, "+66812345678")
        c.post(reverse("logout"))

        # Login with email
        login_resp = c.post(
            reverse("login"),
            {"identifier": "suda@krungtravel.com", "password": "BangkokStay!2026"},
        )
        self.assertEqual(login_resp.status_code, 302)

        # Password reset request
        reset_resp = c.post(reverse("password_reset"), {"email": "suda@krungtravel.com"})
        self.assertEqual(reset_resp.status_code, 302)
        self.assertEqual(len(mail.outbox), 1)
        self.assertIn("Krung Travel", mail.outbox[0].subject)

    def test_availability_booking_razorpay_verification_and_double_booking_guard(self):
        c = Client()
        c.force_login(self.user)

        ci = timezone.localdate() + timedelta(days=1)
        co = ci + timedelta(days=3)

        avail_resp = c.get(
            reverse("api_check_availability", args=[self.prop.id]),
            {
                "check_in": ci.isoformat(),
                "check_out": co.isoformat(),
                "adults": 2,
                "children": 0,
                "room_id": self.room.id,
            },
        )
        self.assertEqual(avail_resp.status_code, 200)
        avail_data = avail_resp.json()
        self.assertTrue(avail_data["available"])
        self.assertEqual(avail_data["nights"], 3)
        self.assertEqual(avail_data["rooms"][0]["total_amount"], 4290.0)

        # Create booking
        create_resp = c.post(
            reverse("api_create_booking"),
            data=json.dumps(
                {
                    "property_id": self.prop.id,
                    "room_id": self.room.id,
                    "check_in": ci.isoformat(),
                    "check_out": co.isoformat(),
                    "adults": 2,
                    "children": 0,
                    "guest_name": "Niran Sukhothai",
                    "guest_email": "niran@krungtravel.com",
                }
            ),
            content_type="application/json",
        )
        self.assertEqual(create_resp.status_code, 200)
        create_data = create_resp.json()
        order_id = create_data["razorpay"]["order_id"]
        ref = create_data["booking"]["reference"]

        # Reject forged Razorpay signature
        bad_verify = c.post(
            reverse("api_verify_payment"),
            data=json.dumps(
                {
                    "razorpay_order_id": order_id,
                    "razorpay_payment_id": "pay_fake_123",
                    "razorpay_signature": "forged_sig",
                }
            ),
            content_type="application/json",
        )
        self.assertEqual(bad_verify.status_code, 400)

        # Authorize via sandbox & verify genuine HMAC signature
        auth_resp = c.post(
            reverse("api_sandbox_authorize"),
            data=json.dumps({"razorpay_order_id": order_id, "method": "upi"}),
            content_type="application/json",
        )
        self.assertEqual(auth_resp.status_code, 200)
        auth_data = auth_resp.json()

        verify_resp = c.post(
            reverse("api_verify_payment"),
            data=json.dumps(auth_data),
            content_type="application/json",
        )
        self.assertEqual(verify_resp.status_code, 200)
        booking = Booking.objects.get(booking_reference=ref)
        self.assertEqual(booking.status, Booking.STATUS_CONFIRMED)
        self.assertEqual(booking.payment.status, Payment.STATUS_PAID)

        # Confirmation view works
        conf_resp = c.get(reverse("booking_confirmation", args=[ref]))
        self.assertEqual(conf_resp.status_code, 200)
        self.assertContains(conf_resp, ref)

        # Second overlapping booking on 1-unit room must be blocked (409)
        conflict_resp = c.post(
            reverse("api_create_booking"),
            data=json.dumps(
                {
                    "property_id": self.prop.id,
                    "room_id": self.room.id,
                    "check_in": (ci + timedelta(days=1)).isoformat(),
                    "check_out": co.isoformat(),
                    "adults": 2,
                    "children": 0,
                }
            ),
            content_type="application/json",
        )
        self.assertEqual(conflict_resp.status_code, 409)

    def test_wishlist_review_dashboard_profile_and_admin(self):
        c = Client()
        c.force_login(self.user)

        # Wishlist toggle
        w1 = c.post(
            reverse("api_toggle_wishlist"),
            data=json.dumps({"property_id": self.prop.id}),
            content_type="application/json",
        )
        self.assertEqual(w1.status_code, 200)
        self.assertTrue(w1.json()["wishlisted"])

        # Submit review
        r_resp = c.post(
            reverse("api_submit_review", args=[self.prop.id]),
            data=json.dumps(
                {
                    "rating": 5,
                    "title": "Pure magic on the river",
                    "comment": "Every lantern reflected on the Chao Phraya.",
                }
            ),
            content_type="application/json",
        )
        self.assertEqual(r_resp.status_code, 200)
        self.prop.refresh_from_db()
        self.assertEqual(self.prop.review_count, 126)

        # Dashboard + Profile update
        dash = c.get(reverse("dashboard"))
        self.assertEqual(dash.status_code, 200)
        prof_resp = c.post(
            reverse("profile_update"),
            {
                "first_name": "Niran",
                "last_name": "Updated",
                "email": "niran@krungtravel.com",
                "phone": "+6699999999",
                "city": "Bangkok",
                "country": "Thailand",
                "preferred_guests": 3,
                "bio": "Loves river views",
            },
        )
        self.assertEqual(prof_resp.status_code, 302)
        self.user.refresh_from_db()
        self.assertEqual(self.user.last_name, "Updated")
        self.assertEqual(self.user.profile.preferred_guests, 3)

        # Admin panel accessible to superuser
        admin_client = Client()
        admin_client.force_login(self.admin)
        for path in [
            "/admin/",
            "/admin/travel/property/",
            "/admin/travel/room/",
            "/admin/travel/booking/",
            "/admin/travel/payment/",
            "/admin/travel/review/",
        ]:
            self.assertEqual(admin_client.get(path).status_code, 200)

    # ---------- Regression tests for robustness / validation fixes ----------
    def _post_json(self, url, payload=None, raw=None, client=None):
        body = raw if raw is not None else json.dumps(payload)
        return (client or self.client).post(url, data=body, content_type="application/json")

    def test_booking_rejects_past_overlong_and_malformed_requests(self):
        c = Client()
        c.force_login(self.user)
        today = timezone.localdate()
        base = {
            "property_id": self.prop.id,
            "room_id": self.room.id,
            "check_in": (today + timedelta(days=1)).isoformat(),
            "check_out": (today + timedelta(days=3)).isoformat(),
            "adults": 2,
            "children": 0,
            "guest_email": "niran@krungtravel.com",
        }
        url = reverse("api_create_booking")

        # Past check-in must be rejected even within a few days
        past = dict(base, check_in=(today - timedelta(days=1)).isoformat(), check_out=(today + timedelta(days=1)).isoformat())
        self.assertEqual(self._post_json(url, past, client=c).status_code, 400)

        # > 90 nights must be rejected at booking creation as well as availability
        too_long = dict(base, check_out=(today + timedelta(days=95)).isoformat())
        self.assertEqual(self._post_json(url, too_long, client=c).status_code, 400)

        # Malformed / non-object JSON behaves as 400, not 500
        for raw in ["{bad", "null", "[]"]:
            self.assertEqual(self._post_json(url, raw=raw, client=c).status_code, 400, raw)

        # Non-numeric ids and invalid email are validation errors
        for bad in (
            {"property_id": "abc"},
            {"room_id": "abc"},
            {"property_id": 999999},
            {"guest_email": "not-an-email"},
        ):
            self.assertEqual(self._post_json(url, dict(base, **bad), client=c).status_code in (400, 404), True, bad)

    def test_cancelled_pending_booking_cannot_be_confirmed_by_late_payment(self):
        c = Client()
        c.force_login(self.user)
        today = timezone.localdate()
        resp = self._post_json(
            reverse("api_create_booking"),
            {
                "property_id": self.prop.id,
                "room_id": self.room.id,
                "check_in": (today + timedelta(days=4)).isoformat(),
                "check_out": (today + timedelta(days=6)).isoformat(),
                "adults": 2,
                "children": 0,
                "guest_email": "niran@krungtravel.com",
            },
            client=c,
        )
        self.assertEqual(resp.status_code, 200)
        data = resp.json()
        ref = data["booking"]["reference"]
        order_id = data["razorpay"]["order_id"]
        self.assertEqual(c.post(reverse("cancel_booking", args=[ref])).status_code, 302)

        auth = self._post_json(
            reverse("api_sandbox_authorize"), {"razorpay_order_id": order_id}, client=c
        )
        self.assertEqual(auth.status_code, 400)
        verify = self._post_json(
            reverse("api_verify_payment"),
            {
                "razorpay_order_id": order_id,
                "razorpay_payment_id": "pay_late",
                "razorpay_signature": "sig_late",
            },
            client=c,
        )
        self.assertEqual(verify.status_code, 400)
        booking = Booking.objects.get(booking_reference=ref)
        self.assertEqual(booking.status, Booking.STATUS_CANCELLED)

    def test_availability_rejects_past_dates_and_bad_room_ids(self):
        other_prop = Property.objects.create(
            slug="other-test-villa",
            name="Other Test Villa",
            area="Bali",
            category="Villas",
            price_per_night=Decimal("900.00"),
            image_url_700="/static/travel/images/property-bali-canggu-villa.webp",
            image_url_1400="/static/travel/images/property-bali-canggu-villa.webp",
            description="Other villa.",
            max_guests=4,
            display_order=99,
        )
        other_room = Room.objects.create(
            property=other_prop,
            name="Other Room",
            room_type="villa",
            price_per_night=Decimal("900.00"),
            max_guests=4,
            total_units=1,
        )
        today = timezone.localdate()
        ci, co = today + timedelta(days=2), today + timedelta(days=4)
        url = reverse("api_check_availability", args=[self.prop.id])
        params = {"check_in": ci.isoformat(), "check_out": co.isoformat(), "adults": 2}

        past = dict(params, check_in=(today - timedelta(days=1)).isoformat(), check_out=(today + timedelta(days=1)).isoformat())
        self.assertEqual(self.client.get(url, past).status_code, 400)
        self.assertEqual(self.client.get(url, dict(params, room_id="abc")).status_code, 400)
        self.assertEqual(self.client.get(url, dict(params, room_id=other_room.id)).status_code, 400)
        self.assertEqual(self.client.get(url, dict(params, room_id=self.room.id)).status_code, 200)

    def test_malformed_json_and_ids_on_api_endpoints(self):
        c = Client()
        c.force_login(self.user)
        for url in (reverse("api_login"), reverse("api_register"), reverse("api_toggle_wishlist")):
            for raw in ["{bad", "null", "[]"]:
                self.assertEqual(self._post_json(url, raw=raw, client=c).status_code, 400, (url, raw))
        self.assertEqual(
            self._post_json(reverse("api_toggle_wishlist"), {"property_id": "abc"}, client=c).status_code,
            400,
        )
        self.assertEqual(
            self._post_json(
                reverse("api_submit_review", args=[self.prop.id]), raw="null", client=c
            ).status_code,
            400,
        )

    def test_login_ignores_external_next_redirect(self):
        resp = self.client.post(
            reverse("login") + "?next=https://evil.example.com/phish",
            {"identifier": "niran", "password": "StrongPassword!123"},
        )
        self.assertEqual(resp.status_code, 302)
        self.assertEqual(resp["Location"], reverse("dashboard"))
