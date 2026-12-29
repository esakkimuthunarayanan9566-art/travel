from django.contrib.auth import views as auth_views
from django.urls import path

from . import views

urlpatterns = [
    path("", views.home_view, name="home"),
    # Authentication
    path("login/", views.login_view, name="login"),
    path("register/", views.register_view, name="register"),
    path("logout/", views.logout_view, name="logout"),
    path(
        "password-reset/",
        auth_views.PasswordResetView.as_view(
            template_name="travel/password_reset_form.html",
            email_template_name="travel/password_reset_email.html",
            subject_template_name="travel/password_reset_subject.txt",
        ),
        name="password_reset",
    ),
    path(
        "password-reset/done/",
        auth_views.PasswordResetDoneView.as_view(
            template_name="travel/password_reset_done.html"
        ),
        name="password_reset_done",
    ),
    path(
        "reset/<uidb64>/<token>/",
        auth_views.PasswordResetConfirmView.as_view(
            template_name="travel/password_reset_confirm.html"
        ),
        name="password_reset_confirm",
    ),
    path(
        "reset/done/",
        auth_views.PasswordResetCompleteView.as_view(
            template_name="travel/password_reset_complete.html"
        ),
        name="password_reset_complete",
    ),
    # User Dashboard & Bookings
    path("dashboard/", views.dashboard_view, name="dashboard"),
    path("dashboard/profile/", views.profile_update_view, name="profile_update"),
    path("dashboard/password/", views.password_change_view, name="password_change"),
    path(
        "bookings/<str:reference>/confirmation/",
        views.booking_confirmation_view,
        name="booking_confirmation",
    ),
    path(
        "bookings/<str:reference>/cancel/",
        views.cancel_booking_view,
        name="cancel_booking",
    ),
    # JSON APIs for cinematic landing / detail SPA + Razorpay
    path("api/auth/login/", views.api_login, name="api_login"),
    path("api/auth/register/", views.api_register, name="api_register"),
    path("api/properties/search/", views.api_properties_search, name="api_properties_search"),
    path("api/destinations/", views.api_destinations, name="api_destinations"),
    path(
        "api/properties/<int:pk>/availability/",
        views.api_check_availability,
        name="api_check_availability",
    ),
    path("api/bookings/create/", views.api_create_booking, name="api_create_booking"),
    path(
        "api/payments/sandbox-authorize/",
        views.api_sandbox_authorize,
        name="api_sandbox_authorize",
    ),
    path("api/payments/verify/", views.api_verify_payment, name="api_verify_payment"),
    path("api/wishlist/toggle/", views.api_toggle_wishlist, name="api_toggle_wishlist"),
    path(
        "api/properties/<int:pk>/reviews/",
        views.api_submit_review,
        name="api_submit_review",
    ),
    path("api/host/enable/", views.api_become_host, name="api_become_host"),
]
