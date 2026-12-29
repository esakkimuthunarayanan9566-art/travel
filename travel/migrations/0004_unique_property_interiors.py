from django.db import migrations
from django.templatetags.static import static

POOL_SIZE = 30


def assign_unique_interiors(apps, schema_editor):
    Property = apps.get_model("travel", "Property")
    props = Property.objects.order_by("display_order", "id")
    for index, prop in enumerate(props):
        start = (index * 7) % POOL_SIZE
        prop.interior_images = [
            static(f"travel/images/interiors/interior-{((start + j) % POOL_SIZE) + 1:02d}.webp")
            for j in range(3)
        ]
        prop.save(update_fields=["interior_images"])


class Migration(migrations.Migration):

    dependencies = [
        ("travel", "0003_property_city_property_country_property_tagline"),
    ]

    operations = [
        migrations.RunPython(assign_unique_interiors, migrations.RunPython.noop),
    ]
