from django.conf import settings
from django.db.models.signals import post_delete, post_save
from django.dispatch import receiver

from .models import DEFAULT_AVATAR_URLS, Review, UserProfile


@receiver(post_save, sender=settings.AUTH_USER_MODEL)
def ensure_user_profile(sender, instance, created, **kwargs):
    if created:
        UserProfile.objects.get_or_create(
            user=instance,
            defaults={
                "avatar_url": DEFAULT_AVATAR_URLS[instance.id % len(DEFAULT_AVATAR_URLS)]
            },
        )


@receiver(post_save, sender=Review)
def update_rating_on_review_save(sender, instance, **kwargs):
    instance.property.recalculate_rating()


@receiver(post_delete, sender=Review)
def update_rating_on_review_delete(sender, instance, **kwargs):
    instance.property.recalculate_rating()
