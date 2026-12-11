#!/bin/sh
set -e
tries=0
until python manage.py migrate --noinput; do
  tries=$((tries+1))
  if [ "$tries" -ge 30 ]; then echo "Database never came up"; exit 1; fi
  echo "Database not ready, retrying in 5 seconds..."
  sleep 5
done
python manage.py collectstatic --noinput
python manage.py createsuperuser --noinput || true
exec gunicorn chita.wsgi --bind 0.0.0.0:${PORT:-8000}
