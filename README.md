# Krung Travel — Bangkok & Southeast Asia Stays

A complete Django 6 + PostgreSQL travel booking website featuring a cinematic, data-driven landing page, 16 destinations across Southeast Asia (Bangkok + 15 more cities), 23 properties, 46 room types, wishlist, reviews, traveler dashboard, and Razorpay online payments (live/test) with a built-in sandbox simulator fallback.

---

## Tech Stack

| Component | Version / Tool |
|---|---|
| Language | Python 3.15.3 |
| Framework | Django 6.1.4 |
| Database | PostgreSQL 19 (`krung_travel`) |
| DB Driver | psycopg 3.3.11 (`psycopg-binary`) |
| Images | Pillow 13.0.0 |
| Payments | Razorpay Checkout (live/test keys) or built-in sandbox simulator |
| Frontend | Django templates, vanilla JS SPA, local WebP images |
| Platform | Windows (PowerShell / CMD), `start.bat` included |

---

## Project Structure

```
D:\3danimal\
├── manage.py                  # Django management entrypoint
├── start.bat                  # One-click migrate + runserver (Windows)
├── Dockerfile                 # Web app image (Python 3.13 + Django)
├── docker-compose.yml         # Web + PostgreSQL services
├── docker-entrypoint.sh       # Wait for DB, migrate, seed, start server
├── requirements.txt           # Python dependencies
├── .dockerignore
├── .env.example               # Example environment configuration
├── .env                       # Local environment secrets (gitignored)
├── .gitignore
├── README.md                  # This file
├── database\
│   └── krung_travel.sql       # Full PostgreSQL dump (schema + data)
├── krung_project\             # Django project settings / URLs / WSGI
│   ├── settings.py
│   ├── urls.py
│   ├── asgi.py
│   └── wsgi.py
├── templates\
│   └── travel\                # Landing SPA, dashboard, auth, reset, confirmation pages
└── travel\                    # Main app
    ├── models.py              # Property, Room, Booking, Payment, Wishlist, Review, UserProfile
    ├── views.py               # Pages + JSON APIs
    ├── forms.py               # Registration, profile, review forms
    ├── urls.py                # All routes
    ├── admin.py               # Admin panel configuration
    ├── razorpay_service.py    # Razorpay order creation + HMAC verification
    ├── signals.py             # Rating recalculation signals
    ├── tests.py               # Automated test suite
    ├── migrations\            # 0001–0004
    ├── management\commands\
    │   └── seed_krung.py      # Seeds 23 properties, rooms, reviews, demo users
    └── static\travel\
        └── images\            # All local WebP property, city, interior, avatar images
```

---

## Prerequisites

1. **Python 3.13+** (tested on 3.15.3)
2. **PostgreSQL** running on `127.0.0.1:5432` (tested on PostgreSQL 19)
3. **Python packages**:

```powershell
pip install django==6.1.4 pillow==13.0.0 psycopg[binary]==3.3.11
```

4. **PostgreSQL CLI tools** (`psql`, `pg_dump`) available in PATH, e.g. `C:\Program Files\PostgreSQL\19\bin`.

---

## Quick Start

```powershell
cd D:\3danimal

# 1. Ensure the database exists
psql -U postgres -c "CREATE DATABASE krung_travel;"

# 2. Restore the included SQL dump (schema + demo data)
psql -U postgres -d krung_travel -f database\krung_travel.sql

# 3. Apply any pending migrations (safe if dump is up to date)
python manage.py migrate --noinput

# 4. (Optional) re-seed demo data — idempotent, does not duplicate rows
python manage.py seed_krung

# 5. Start the development server
python manage.py runserver 127.0.0.1:8000
```

Or simply double-click **`start.bat`** (runs `migrate` then `runserver` at `http://127.0.0.1:8000/`).

> Alternative without restoring the SQL file: create an empty database, run `python manage.py migrate`, then `python manage.py seed_krung` to populate all properties, rooms, reviews and demo accounts.

---

## Run with Docker

The project includes `Dockerfile`, `docker-compose.yml`, `docker-entrypoint.sh`, `requirements.txt`, `.dockerignore`, and `.env.example`. Docker Compose starts both **PostgreSQL** and the **Django web app**, waits for the database, runs migrations, and seeds the demo data automatically (idempotent).

**Prerequisite:** Docker Desktop (or Docker Engine + Compose v2) must be installed and running.

```powershell
cd D:\3danimal

# Build and start web + PostgreSQL in the background
docker compose up --build -d

# Follow logs
docker compose logs -f web

# Check status / health
docker compose ps

# Stop containers (keeps database volume)
docker compose down

# Stop and delete the database volume (full reset — next start re-seeds)
docker compose down -v
```

Then open:

- Website: **http://127.0.0.1:8000/**
- Admin panel: **http://127.0.0.1:8000/admin/** (`admin` / `Admin@1234`)
- PostgreSQL from host (optional): `127.0.0.1:5433`, user/password/db from `.env` (default `postgres` / `root` / `krung_travel`)

### Docker details

- `web` container: builds `Dockerfile` (`python:3.13-slim`), installs `requirements.txt`, runs as non-root `appuser`, exposes port `8000`.
- `db` container: `postgres:16-alpine`, stores data in named volume `pgdata`, health-checked with `pg_isready`.
- `docker-entrypoint.sh` waits for PostgreSQL, runs `python manage.py migrate --noinput`, then runs `python manage.py seed_krung` when `SEED_DEMO_DATA=1` (default), then starts the server (`python manage.py runserver 0.0.0.0:8000`).
- Compose automatically reads `D:\3danimal\.env` for variable interpolation:
  - `DB_HOST` is forced to `db` inside the container; host port `5433` is published for external DB tools.
  - `DJANGO_ALLOWED_HOSTS` automatically includes `web` in addition to `.env` hosts.
  - Razorpay/SMTP variables in `.env` are passed into the container at runtime. `.env` itself is excluded from the image via `.dockerignore`.
- Disable automatic seeding: `SEED_DEMO_DATA=0 docker compose up --build -d` (PowerShell: `$env:SEED_DEMO_DATA="0"; docker compose up --build -d`).
- Run management commands in the container:

```powershell
docker compose exec web python manage.py seed_krung
docker compose exec web python manage.py createsuperuser
docker compose exec web python manage.py test travel -v 2 --noinput
docker compose exec web python manage.py check
```

- Run the test suite in a disposable container (never touches the compose DB service data):

```powershell
docker compose run --rm -e SEED_DEMO_DATA=0 web python manage.py test travel -v 2 --noinput
```

- Restore the SQL dump into the Docker database (optional; automatic seeding already populates equivalent data):

```powershell
# PowerShell
Get-Content database\krung_travel.sql | docker compose exec -T db psql -U postgres -d krung_travel
```

- Change code: rebuild with `docker compose up --build -d`. To enable live reload during development, mount the source: `docker compose run --rm -p 8000:8000 -v "${PWD}:/app" web python manage.py runserver 0.0.0.0:8000` (or add a volume in `docker-compose.yml`).

> If you copy the project to another machine, create `.env` from `.env.example` (or let Compose defaults apply). Never bake real secrets into the Dockerfile or commit `.env`.

---

## Demo Login Accounts

All accounts work on the site login page (`/login/`) and in the landing-page Sign In modal. You can enter either the **username** or the **email address**.

| Role | Username | Email | Password | Access |
|---|---|---|---|---|
| Admin / Superuser | `admin` | `admin@krungtravel.com` | `Admin@1234` | Full site + Django Admin (`/admin/`) |
| Traveler (demo) | `ananda` | `ananda@krungtravel.com` | `Travel@1234` | Dashboard, bookings, wishlist, reviews, become-host |
| Reviewer / Traveler | `maya_lin` | `maya@krungtravel.com` | `Travel@1234` | Regular user account |
| Reviewer / Traveler | `arjun_rao` | `arjun@krungtravel.com` | `Travel@1234` | Regular user account |

- Admin panel: **http://127.0.0.1:8000/admin/** → login with `admin` / `Admin@1234`.
- New travelers can also self-register at `/register/`.
- Demo users created by `seed_krung` only receive their default password when first created.

---

## Important URLs

| Page / API | URL |
|---|---|
| Landing page (hero, search, destinations, stays) | `http://127.0.0.1:8000/` |
| Login page | `http://127.0.0.1:8000/login/` |
| Register page | `http://127.0.0.1:8000/register/` |
| Password reset | `http://127.0.0.1:8000/password-reset/` |
| Traveler dashboard | `http://127.0.0.1:8000/dashboard/` (`?tab=bookings|wishlist|profile|security`) |
| Booking confirmation | `http://127.0.0.1:8000/bookings/<reference>/confirmation/` |
| Admin panel | `http://127.0.0.1:8000/admin/` |
| Properties search API | `/api/properties/search/?city=&country=&category=&max_price=&guests=&check_in=&check_out=&sort=&q=` |
| Destinations API | `/api/destinations/` |
| Availability API | `/api/properties/<id>/availability/?check_in=YYYY-MM-DD&check_out=YYYY-MM-DD&adults=2&children=0&room_id=` |
| Auth APIs | `POST /api/auth/login/`, `POST /api/auth/register/` |
| Booking / payment APIs | `POST /api/bookings/create/`, `POST /api/payments/sandbox-authorize/`, `POST /api/payments/verify/` |
| Wishlist / review / host APIs | `POST /api/wishlist/toggle/`, `POST /api/properties/<id>/reviews/`, `POST /api/host/enable/` |

Direct property link: `http://127.0.0.1:8000/?property=riverside-teak-villa` opens that property's detail view directly.

---

## All Running & Management Commands

Run from `D:\3danimal`:

```powershell
# Apply database migrations
python manage.py migrate

# Apply migrations non-interactively
python manage.py migrate --noinput

# Seed/refresh demo data (idempotent)
python manage.py seed_krung

# Run development server
python manage.py runserver 127.0.0.1:8000

# Run server on all interfaces / custom port
python manage.py runserver 0.0.0.0:8000

# Create an extra superuser / admin
python manage.py createsuperuser

# Change a user's password from terminal
python manage.py changepassword <username>

# System check
python manage.py check

# Verify no missing migrations
python manage.py makemigrations --check --dry-run

# Create migrations after model changes
python manage.py makemigrations

# Show migration status
python manage.py showmigrations

# Run the automated test suite (uses sandbox Razorpay, never live API)
python manage.py test travel -v 2 --noinput

# Open Django shell
python manage.py shell

# Collect static files (for production serving; not needed with DEBUG=True)
python manage.py collectstatic --noinput

# Clear sessions / cache if needed
python manage.py clearsessions
```

---

## Database & SQL File

A ready-to-restore PostgreSQL dump is included at:

```
D:\3danimal\database\krung_travel.sql
```

It is a plain-text PostgreSQL dump (`pg_dump --clean --if-exists --no-owner --no-privileges`) containing the complete schema and data for the app: properties, rooms, reviews, user profiles, demo accounts, bookings/payments, auth/users, sessions, admin log.

### Restore the SQL file

```powershell
# Create the database (skip if it already exists)
psql -U postgres -c "CREATE DATABASE krung_travel;"

# Restore schema + all data (drops/recreates existing objects)
psql -U postgres -d krung_travel -f database\krung_travel.sql

# Verify
psql -U postgres -d krung_travel -c "\dt"
psql -U postgres -d krung_travel -c "SELECT COUNT(*) AS properties FROM travel_property;"
```

If `psql` prompts for a password, enter your PostgreSQL `postgres` password (see `.env` → `DB_PASSWORD`).

### Create a fresh SQL dump

```powershell
pg_dump -U postgres -d krung_travel --clean --if-exists --no-owner --no-privileges -f database\krung_travel.sql
```

Or set `PGPASSWORD` first in PowerShell:

```powershell
$env:PGPASSWORD = "your-postgres-password"
pg_dump -h 127.0.0.1 -p 5432 -U postgres -d krung_travel --clean --if-exists --no-owner --no-privileges --encoding=UTF8 -f database\krung_travel.sql
```

### Restore on another machine

1. Install PostgreSQL and create database `krung_travel`.
2. Run `psql -U postgres -d krung_travel -f database\krung_travel.sql`.
3. Copy/create `.env` with your own `DB_PASSWORD`, `DJANGO_SECRET_KEY`, and optional Razorpay/email settings.
4. Run `python manage.py migrate` and `python manage.py runserver`.
5. Login with the demo accounts above.

> The SQL dump contains password hashes for demo accounts and no `.env` secrets (Razorpay keys live only in `.env`, which is gitignored). Do not commit real production credentials.

---

## Environment Configuration (`.env`)

Located at `D:\3danimal\.env` (loaded automatically by `krung_project/settings.py`; gitignored). Example keys:

```dotenv
DJANGO_SECRET_KEY=change-me-to-a-long-random-string
DJANGO_DEBUG=True
DJANGO_ALLOWED_HOSTS=127.0.0.1,localhost

DB_NAME=krung_travel
DB_USER=postgres
DB_PASSWORD=postgres
DB_HOST=127.0.0.1
DB_PORT=5432

# Razorpay — leave both blank to use the built-in sandbox checkout simulator.
# Fill with rzp_test_... or rzp_live_... keys for real Razorpay Checkout.
RAZORPAY_KEY_ID=
RAZORPAY_KEY_SECRET=
RAZORPAY_CURRENCY=USD

# Email (optional). If EMAIL_HOST is blank, reset emails print to the server console.
EMAIL_HOST=
EMAIL_PORT=587
EMAIL_HOST_USER=
EMAIL_HOST_PASSWORD=
EMAIL_USE_TLS=True
DEFAULT_FROM_EMAIL=concierge@krungtravel.com
```

- **Database**: defaults in `settings.py` match `DB_NAME=krung_travel`, `DB_USER=postgres`, `DB_PASSWORD=root`, `DB_HOST=127.0.0.1`, `DB_PORT=5432` if env vars are absent.
- **Razorpay**: this project's local `.env` is already configured with Razorpay API keys. When keys are present, the site loads Razorpay Checkout (`checkout.razorpay.com/v1/checkout.js`) and creates real orders via the Razorpay Orders API; payments are verified server-side with HMAC-SHA256. When keys are blank, checkout falls back to the built-in sandbox simulator with genuine HMAC verification.
- **Tests**: `travel/tests.py` overrides Razorpay settings to sandbox mode so tests never call the live Razorpay API.
- **Password reset**: with the default console email backend, the reset link is printed in the terminal running `runserver`. Configure `EMAIL_HOST` etc. to send real emails.

> ⚠️ With live Razorpay keys active, completing a booking can charge a real card. Never expose `.env` or commit it to git. For development/sandbox mode, clear `RAZORPAY_KEY_ID` and `RAZORPAY_KEY_SECRET`.

---

## Features Included

- **Landing page SPA**: cinematic multi-city hero slider (16 destinations), city pills, thumbnails, animated wiping transitions, auto-rotation (pauses on manual city selection).
- **Search bar**: location/neighborhood popover, custom calendar with past-date blocking, guests stepper, search synced with the stays grid and `/api/properties/search/`.
- **Destinations section ("More Cities Like Bangkok")**: 16 cities across Thailand, Vietnam, Malaysia, Taiwan, Hong Kong, Singapore, Indonesia with country filter chips.
- **Stays grid**: 23 properties from 15+ cities, first-stay-per-city ordering, sorting (recommended / price / rating), wishlist hearts, See All reset.
- **Property detail view**: photos, unique 3-image interior set per property, gallery lightbox, room selection, live availability & pricing, detail calendar, reviews, similar stays, booking button.
- **Booking + payments**: date/guest validation (no past check-in, max 90 nights, capacity & inventory checks, 15-minute pending hold), Razorpay checkout (live/test) or sandbox simulator, signature verification, receipt/confirmation page, cancellation with refund status.
- **Accounts**: register/login with username or email, logout, password reset via email link, change password, profile editing with avatar choices, preferred guests, bio, become-host.
- **Dashboard**: booking history with status filters, wishlist tab, profile settings, security tab.
- **Admin panel**: manage properties/rooms (with inline rooms), bookings (with status actions), payments, reviews, wishlist, users.
- **All images stored locally** in `travel/static/travel/images/` (properties, cities, interiors, avatars) — no external image URLs.
- **Robust APIs**: JSON body validation, safe ID parsing, HTML escaping for user content, safe redirects, CSRF protection.

---

## Demo Data Summary

| Entity | Count |
|---|---|
| Destinations | 16 (Bangkok + 15 cities) |
| Properties | 23 |
| Room types | 46 (2 per property) |
| Reviews | 69 |
| Demo users | 4 (1 admin + 3 travelers) |
| Property images | 23 unique local WebP images |
| Interior images | 30-image pool; every property has a unique 3-image set |

See `database/krung_travel.sql` for the saved snapshot and current bookings/payments state.

---

## Troubleshooting

- **`connection refused` / migration fails**: ensure PostgreSQL service is running and `.env` DB credentials are correct.
- **`psql` / `pg_dump` not recognized**: add `C:\Program Files\PostgreSQL\19\bin` to PATH or run from that folder.
- **Static images/CSS not loading**: ensure `DJANGO_DEBUG=True` during local development, or run `python manage.py collectstatic` for production.
- **Razorpay checkout not opening / order error**:
  - Check `RAZORPAY_KEY_ID` / `RAZORPAY_KEY_SECRET` in `.env` and restart the server after editing `.env`.
  - Confirm `RAZORPAY_CURRENCY=USD` is supported by your Razorpay account (USD orders verified working with current keys).
  - Clear both keys to use the built-in sandbox simulator.
- **Password reset email not received**: default backend prints the email/link to the `runserver` terminal; configure SMTP settings in `.env` for real delivery.
- **Port 8000 busy**: run `python manage.py runserver 127.0.0.1:8001`.
