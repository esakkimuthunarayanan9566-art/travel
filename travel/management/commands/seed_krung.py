from decimal import Decimal
from django.contrib.auth import get_user_model
from django.core.management.base import BaseCommand
from django.db import transaction
from django.templatetags.static import static

from travel.models import DEFAULT_AVATAR_URLS, Property, Review, Room

User = get_user_model()

# Every hotel gets its own interior set from the shared 30-photo pool
# (travel/static/travel/images/interiors/interior-01.webp … -30.webp).
INTERIOR_POOL_SIZE = 30


def interior_images_for(index: int):
    start = (index * 7) % INTERIOR_POOL_SIZE
    return [
        static(f"travel/images/interiors/interior-{((start + j) % INTERIOR_POOL_SIZE) + 1:02d}.webp")
        for j in range(3)
    ]

AMENITIES = [
    "Wi-Fi",
    "Personal Bar",
    "Private Pier",
    "Superhost",
    "Own Cinema",
    "Room Service",
]

PROPERTIES_DATA = [
    {
        "slug": "riverside-teak-villa",
        "name": "Riverside Teak Villa",
        "area": "Khlong San, Bangkok",
        "category": "Villas",
        "price": Decimal("1300.00"),
        "image": static("travel/images/property-riverside-teak-villa.webp"),
        "max_guests": 6,
        "display_order": 1,
    },
    {
        "slug": "baan-suan-teak-house",
        "name": "Baan Suan Teak House",
        "area": "Thonburi, Bangkok",
        "category": "Villas",
        "price": Decimal("1200.00"),
        "image": static("travel/images/property-baan-suan-teak-house.webp"),
        "max_guests": 6,
        "display_order": 2,
    },
    {
        "slug": "sathorn-sky-condo",
        "name": "Sathorn Sky Condo",
        "area": "Sathorn, Bangkok",
        "category": "Villas",
        "price": Decimal("170.00"),
        "image": static("travel/images/property-sathorn-sky-condo.webp"),
        "max_guests": 4,
        "display_order": 3,
    },
    {
        "slug": "velvet-night-suite",
        "name": "Velvet Night Suite",
        "area": "Silom, Bangkok",
        "category": "Villas",
        "price": Decimal("120.00"),
        "image": static("travel/images/property-velvet-night-suite.webp"),
        "max_guests": 4,
        "display_order": 4,
    },
    {
        "slug": "lantern-deck-house",
        "name": "Lantern Deck House",
        "area": "Bang Rak, Bangkok",
        "category": "Villas",
        "price": Decimal("70.00"),
        "image": static("travel/images/property-lantern-deck-house.webp"),
        "max_guests": 4,
        "display_order": 5,
    },
    {
        "slug": "skyline-pool-cabana",
        "name": "Skyline Pool Cabana",
        "area": "Sukhumvit, Bangkok",
        "category": "Villas",
        "price": Decimal("105.00"),
        "image": static("travel/images/property-skyline-pool-cabana.webp"),
        "max_guests": 4,
        "display_order": 6,
    },
    {
        "slug": "grand-river-residence",
        "name": "Grand River Residence",
        "area": "Charoen Krung, Bangkok",
        "category": "Villas",
        "price": Decimal("1300.00"),
        "image": static("travel/images/property-grand-river-residence.webp"),
        "max_guests": 8,
        "display_order": 7,
    },
    {
        "slug": "palm-court-resort",
        "name": "Palm Court Resort",
        "area": "Bang Na, Bangkok",
        "category": "Villas",
        "price": Decimal("1200.00"),
        "image": static("travel/images/property-palm-court-resort.webp"),
        "max_guests": 6,
        "display_order": 8,
    },
    {
        "slug": "ayutthaya-river-teak-house",
        "name": "Ayutthaya River Teak House",
        "area": "Historic Island, Ayutthaya",
        "city": "Ayutthaya", "country": "Thailand", "category": "Teak Houses",
        "tagline": "Old temples & river stays",
        "price": Decimal("210.00"),
        "image": static("travel/images/city-ayutthaya.webp"),
        "max_guests": 6, "display_order": 9,
        "description": "A teak house on the Chao Phraya in the old capital, minutes from Wat Mahathat and riverside temples. Cycle past ancient ruins by day and dine on a lantern-lit terrace as longtail boats drift by at sunset.",
        "room_name": "Temple View Teak Sanctuary",
    },
    {
        "slug": "chiang-mai-nimman-villa",
        "name": "Nimman Garden Villa",
        "area": "Nimman, Chiang Mai",
        "city": "Chiang Mai", "country": "Thailand", "category": "Villas",
        "tagline": "Cafes, culture & mountains",
        "price": Decimal("240.00"),
        "image": static("travel/images/city-chiang-mai.webp"),
        "max_guests": 6, "display_order": 10,
        "description": "A calm garden villa in Nimman's cafe lanes with Doi Suthep on the horizon. Walk to design shops and night markets, then return to a mountain-view pool and slow Lanna evenings.",
        "room_name": "Doi View Garden Suite",
    },
    {
        "slug": "phuket-old-town-house",
        "name": "Phuket Old Town Sino House",
        "area": "Phuket Old Town, Phuket",
        "city": "Phuket", "country": "Thailand", "category": "Canal Houses",
        "tagline": "Beach + old town charm",
        "price": Decimal("180.00"),
        "image": static("travel/images/city-phuket.webp"),
        "max_guests": 4, "display_order": 11,
        "description": "A colourful Sino-Portuguese townhouse in Phuket Old Town, steps from Thalang Road cafes and shrines, with island beaches a short drive away and sunset boat trips from the pier.",
        "room_name": "Shophouse Heritage Suite",
    },
    {
        "slug": "hua-hin-beach-resort",
        "name": "Hua Hin Beachfront Resort",
        "area": "Hua Hin Beach, Hua Hin",
        "city": "Hua Hin", "country": "Thailand", "category": "Boutique Resorts",
        "tagline": "Beach resort living",
        "price": Decimal("320.00"),
        "image": static("travel/images/city-hua-hin.webp"),
        "max_guests": 8, "display_order": 12,
        "description": "Beachfront resort suites under palms in Hua Hin, with an infinity pool facing the Gulf of Thailand, night-market seafood nearby and royal seaside calm all day.",
        "room_name": "Gulf View Beach Suite",
    },
    {
        "slug": "kanchanaburi-river-resort",
        "name": "River Kwai Jungle Resort",
        "area": "River Kwai, Kanchanaburi",
        "city": "Kanchanaburi", "country": "Thailand", "category": "River Residences",
        "tagline": "River, jungle & nature",
        "price": Decimal("260.00"),
        "image": static("travel/images/city-kanchanaburi.webp"),
        "max_guests": 6, "display_order": 13,
        "description": "Riverside teak residences on the River Kwai wrapped in jungle and mountains. Wake to mist on the water, raft to waterfalls, and unwind on a bamboo terrace at golden hour.",
        "room_name": "River Kwai Terrace Suite",
    },
    {
        "slug": "pattaya-jomtien-condo",
        "name": "Jomtien Sky Pool Condo",
        "area": "Jomtien, Pattaya",
        "city": "Pattaya", "country": "Thailand", "category": "Sky Condos",
        "tagline": "Beach city nights",
        "price": Decimal("150.00"),
        "image": static("travel/images/city-pattaya.webp"),
        "max_guests": 4, "display_order": 14,
        "description": "A bright sky condo above Jomtien Beach with a rooftop pool and curved bay views. Beach mornings, beach-road cafes and Pattaya's lively nights are minutes away.",
        "room_name": "Bay View Sky Suite",
    },
    {
        "slug": "hanoi-old-quarter-house",
        "name": "Hanoi Old Quarter House",
        "area": "Old Quarter, Hanoi",
        "city": "Hanoi", "country": "Vietnam", "category": "Canal Houses",
        "tagline": "Old Quarter lanes & lakeside calm",
        "price": Decimal("190.00"),
        "image": static("travel/images/city-hanoi.webp"),
        "max_guests": 4, "display_order": 15,
        "description": "A heritage house in Hanoi's Old Quarter near Hoan Kiem Lake, with a balcony over yellow shophouses and temple lanes, street-food mornings and coffee at dawn.",
        "room_name": "Lake View Heritage Room",
    },
    {
        "slug": "da-nang-my-khe-villa",
        "name": "My Khe Beach Villa",
        "area": "My Khe, Da Nang",
        "city": "Da Nang", "country": "Vietnam", "category": "Pool Cabanas",
        "tagline": "Sunrise beach & Marble Mountains",
        "price": Decimal("280.00"),
        "image": static("travel/images/city-da-nang.webp"),
        "max_guests": 8, "display_order": 16,
        "description": "A beach villa facing My Khe's long golden curve in Da Nang, with a private pool, sunrise swims and the Son Tra peninsula and Marble Mountains on the horizon.",
        "room_name": "Beachfront Pool Villa Suite",
    },
    {
        "slug": "saigon-district1-suite",
        "name": "Saigon District 1 Rooftop Suite",
        "area": "District 1, Ho Chi Minh City",
        "city": "Ho Chi Minh City", "country": "Vietnam", "category": "Suites",
        "tagline": "River skyline & city energy",
        "price": Decimal("170.00"),
        "image": static("travel/images/city-ho-chi-minh.webp"),
        "max_guests": 4, "display_order": 17,
        "description": "A rooftop suite in District 1 overlooking the Saigon River and Bitexco Tower, steps from Ben Thanh Market, with a plunge pool above the city's evening lights.",
        "room_name": "Skyline Rooftop Suite",
    },
    {
        "slug": "kl-bukit-bintang-condo",
        "name": "Bukit Bintang Sky Condo",
        "area": "Bukit Bintang, Kuala Lumpur",
        "city": "Kuala Lumpur", "country": "Malaysia", "category": "Sky Condos",
        "tagline": "Petronas views & mall nights",
        "price": Decimal("160.00"),
        "image": static("travel/images/city-kuala-lumpur.webp"),
        "max_guests": 4, "display_order": 18,
        "description": "A sky condo in Bukit Bintang facing the Petronas Towers, with a tower-view pool deck, Jalan Alor food street below and KL's malls and monorail at your door.",
        "room_name": "Petronas View Sky Suite",
    },
    {
        "slug": "penang-george-town-house",
        "name": "George Town Heritage House",
        "area": "George Town, Penang",
        "city": "Penang", "country": "Malaysia", "category": "Teak Houses",
        "tagline": "Street art & heritage lanes",
        "price": Decimal("140.00"),
        "image": static("travel/images/city-penang.webp"),
        "max_guests": 4, "display_order": 19,
        "description": "A heritage house in George Town among colourful shophouses and street art, with a tropical courtyard pool and Penang's famous food streets around every corner.",
        "room_name": "Courtyard Heritage Suite",
    },
    {
        "slug": "taipei-datong-suite",
        "name": "Taipei Datong Lantern Suite",
        "area": "Datong, Taipei",
        "city": "Taipei", "country": "Taiwan", "category": "Suites",
        "tagline": "Temples, markets & Taipei 101",
        "price": Decimal("180.00"),
        "image": static("travel/images/city-taipei.webp"),
        "max_guests": 4, "display_order": 20,
        "description": "A lantern-lit suite in Datong, Taipei's oldest district, near Longshan Temple and night markets, with Taipei 101 glowing on the horizon after dark.",
        "room_name": "Lantern Market Suite",
    },
    {
        "slug": "hong-kong-sheung-wan-loft",
        "name": "Sheung Wan Harbour Loft",
        "area": "Sheung Wan, Hong Kong",
        "city": "Hong Kong", "country": "Hong Kong", "category": "Sky Condos",
        "tagline": "Trams, harbour & old lanes",
        "price": Decimal("310.00"),
        "image": static("travel/images/city-hong-kong.webp"),
        "max_guests": 4, "display_order": 21,
        "description": "A harbour-view loft in Sheung Wan, where trams pass historic shophouses below and Victoria Harbour sunsets turn the skyline gold. Cafes, galleries and ferries surround you.",
        "room_name": "Harbour View Loft Suite",
    },
    {
        "slug": "singapore-tiong-bahru-house",
        "name": "Tiong Bahru Garden House",
        "area": "Tiong Bahru, Singapore",
        "city": "Singapore", "country": "Singapore", "category": "Canal Houses",
        "tagline": "Heritage shophouses & garden calm",
        "price": Decimal("340.00"),
        "image": static("travel/images/city-singapore.webp"),
        "max_guests": 6, "display_order": 22,
        "description": "A boutique garden house in Tiong Bahru's Art Deco streets, with a tropical courtyard pool, neighbourhood cafes and books around the corner in Singapore's calmest heritage enclave.",
        "room_name": "Garden Courtyard Suite",
    },
    {
        "slug": "bali-canggu-villa",
        "name": "Canggu Rice Terrace Villa",
        "area": "Canggu, Bali",
        "city": "Bali", "country": "Indonesia", "category": "Pool Cabanas",
        "tagline": "Surf beach & jungle calm",
        "price": Decimal("300.00"),
        "image": static("travel/images/city-bali.webp"),
        "max_guests": 8, "display_order": 23,
        "description": "An open-air villa between Canggu's surf beach and Ubud's rice terraces, with an infinity pool over palm jungle, sunrise yoga decks and volcano views at golden hour.",
        "room_name": "Rice Terrace Pool Villa",
    },
]


class Command(BaseCommand):
    help = "Seeds Krung Travel Bangkok properties, rooms, sample users, and reviews."

    @transaction.atomic
    def handle(self, *args, **options):
        admin_user, admin_created = User.objects.get_or_create(
            username="admin",
            defaults={
                "email": "admin@krungtravel.com",
                "first_name": "Ploy",
                "last_name": "Sirikul",
                "is_staff": True,
                "is_superuser": True,
            },
        )
        if admin_created:
            admin_user.set_password("Admin@1234")
            admin_user.save()

        traveler, traveler_created = User.objects.get_or_create(
            username="ananda",
            defaults={
                "email": "ananda@krungtravel.com",
                "first_name": "Ananda",
                "last_name": "Chaiyawat",
            },
        )
        if traveler_created:
            traveler.set_password("Travel@1234")
            traveler.save()

        reviewer_2, r2_created = User.objects.get_or_create(
            username="maya_lin",
            defaults={
                "email": "maya@krungtravel.com",
                "first_name": "Maya",
                "last_name": "Lin",
            },
        )
        if r2_created:
            reviewer_2.set_password("Travel@1234")
            reviewer_2.save()

        reviewer_3, r3_created = User.objects.get_or_create(
            username="arjun_rao",
            defaults={
                "email": "arjun@krungtravel.com",
                "first_name": "Arjun",
                "last_name": "Rao",
            },
        )
        if r3_created:
            reviewer_3.set_password("Travel@1234")
            reviewer_3.save()

        for index, item in enumerate(PROPERTIES_DATA):
            desc = item.get("description") or (
                f"Set along the quiet canals of Thonburi near {item['area']}, {item['name']} "
                "pairs hand-carved golden teak architecture with effortless access to the Grand Palace, "
                "Wat Arun, and longtail river ferries bound for Chinatown street food. Unwind each evening "
                "on a lantern-lit teak terrace as the Chao Phraya glows at sunset."
            )
            prop, _ = Property.objects.update_or_create(
                slug=item["slug"],
                defaults={
                    "name": item["name"],
                    "area": item["area"],
                    "city": item.get("city", "Bangkok"),
                    "country": item.get("country", "Thailand"),
                    "tagline": item.get("tagline", ""),
                    "category": item["category"],
                    "price_per_night": item["price"],
                    "image_url_700": item["image"],
                    "image_url_1400": item["image"],
                    "interior_images": interior_images_for(index),
                    "host_name": "Ploy Sirikul",
                    "host_avatar_url": DEFAULT_AVATAR_URLS[0],
                    "description": desc,
                    "amenities": AMENITIES,
                    "base_rating": Decimal("4.80"),
                    "base_review_count": 125,
                    "max_guests": item["max_guests"],
                    "display_order": item["display_order"],
                    "is_active": True,
                },
            )

            if not prop.rooms.exists():
                Room.objects.create(
                    property=prop,
                    name=item.get("room_name", "Lantern Teak Sanctuary"),
                    room_type="villa",
                    price_per_night=item["price"],
                    max_guests=item["max_guests"],
                    total_units=3,
                    bed_config="1 King Bed + Riverfront Lounge",
                    size_sqm=115,
                    description="Primary signature residence with private river terrace and curated bar.",
                    is_active=True,
                )
                Room.objects.create(
                    property=prop,
                    name="Chao Phraya Heritage Suite",
                    room_type="suite",
                    price_per_night=(item["price"] * Decimal("1.18")).quantize(Decimal("1")),
                    max_guests=min(10, item["max_guests"] + 2),
                    total_units=2,
                    bed_config="2 King Beds · Private Pier Access",
                    size_sqm=165,
                    description="Expansive multi-room heritage suite with private cinema and butler service.",
                    is_active=True,
                )

            if not prop.reviews.exists():
                Review.objects.bulk_create(
                    [
                        Review(
                            property=prop,
                            user=traveler,
                            rating=5,
                            title="Golden sunset over the river",
                            comment=(
                                f"Staying near {item['area']} was unforgettable — golden-hour views, "
                                "warm local hospitality and seamless transfers from check-in to checkout."
                            ),
                            reviewer_avatar_url=DEFAULT_AVATAR_URLS[0],
                        ),
                        Review(
                            property=prop,
                            user=reviewer_2,
                            rating=5,
                            title="Warm teak craftsmanship and calm",
                            comment=(
                                "Every detail feels thoughtfully curated, from the scent of jasmine at "
                                "check-in to the cinema room and quiet courtyard."
                            ),
                            reviewer_avatar_url=DEFAULT_AVATAR_URLS[1],
                        ),
                        Review(
                            property=prop,
                            user=reviewer_3,
                            rating=4,
                            title="Effortless Bangkok sanctuary",
                            comment=(
                                "Minutes from historic temples yet remarkably serene. Room service and "
                                "private pier transfers ran like clockwork."
                            ),
                            reviewer_avatar_url=DEFAULT_AVATAR_URLS[2],
                        ),
                    ]
                )
            prop.recalculate_rating()

        self.stdout.write(
            self.style.SUCCESS(
                f"Seeded {len(PROPERTIES_DATA)} Krung Travel properties, rooms, reviews, and demo/admin accounts."
            )
        )
