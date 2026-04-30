#!/bin/sh
set -eu

echo "Running migrations..."
python manage.py migrate --noinput

echo "Collecting static..."
python manage.py collectstatic --noinput

echo "Creating admin user if needed..."
python manage.py create_admin_user || true

echo "Static files present:"
find /app -path "*govuk-frontend.min.js" -o -path "*main.css" | sort
find /app/static_files -maxdepth 4 -type f | sort | head -100

echo "Starting gunicorn..."
exec gunicorn \
  --bind 0.0.0.0:8000 \
  --access-logfile - \
  --error-logfile - \
  config.wsgi:application