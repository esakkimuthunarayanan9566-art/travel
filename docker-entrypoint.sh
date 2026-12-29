#!/bin/sh
set -e

# Wait until PostgreSQL is reachable
echo "Waiting for PostgreSQL..."
python - <<'PY'
import os
import sys
import time

os.environ.setdefault("DJANGO_SETTINGS_MODULE", "krung_project.settings")
import django

django.setup()
from django.db import connections
from django.db.utils import OperationalError

last_err = None
for attempt in range(1, 31):
    try:
        connections["default"].ensure_connection()
        print("PostgreSQL is ready.")
        break
    except OperationalError as exc:
        last_err = exc
        print(f"Database not ready (attempt {attempt}/30), retrying in 2s...", flush=True)
        time.sleep(2)
else:
    print(f"Database connection failed: {last_err}", file=sys.stderr)
    sys.exit(1)
PY

# Apply database migrations
echo "Applying database migrations..."
python manage.py migrate --noinput

# Seed demo data unless disabled (idempotent)
if [ "${SEED_DEMO_DATA:-1}" = "1" ]; then
  echo "Seeding demo data (idempotent)..."
  python manage.py seed_krung
fi

# Optionally collect static files
if [ "${COLLECT_STATIC:-0}" = "1" ]; then
  echo "Collecting static files..."
  python manage.py collectstatic --noinput
fi

exec "$@"
