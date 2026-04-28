#!/bin/sh
set -eu

# Wait for PostgreSQL to be ready
echo "Waiting for PostgreSQL..."
until PGPASSWORD=$POSTGRES_PASSWORD psql -h postgres -U postgres -d postgres -c '\q' 2>/dev/null; do
  echo "PostgreSQL is unavailable - sleeping"
  sleep 1
done
echo "PostgreSQL is ready!"

# Create target database if it does not exist
echo "Ensuring database exists..."
if ! PGPASSWORD=$POSTGRES_PASSWORD psql -h postgres -U postgres -tAc "SELECT 1 FROM pg_database WHERE datname='short_term_lets_spike';" | grep -q 1; then
  echo "Database short_term_lets_spike not found, creating..."
  PGPASSWORD=$POSTGRES_PASSWORD createdb -h postgres -U postgres short_term_lets_spike
else
  echo "Database short_term_lets_spike already exists"
fi

echo "Running migrations..."
python manage.py migrate

# Create admin user
echo "Creating admin user if needed..."
python manage.py create_admin_user

# Start the development server
echo "Starting development server..."
python manage.py runserver 0.0.0.0:8000
