#!/bin/bash
set -e

# Apply DB schema migrations
./manage.py migrate

# Organizes Django admin static files e.g: CSS/JS/images
rm -rf ./app/staticfiles/
./manage.py collectstatic

# Creates a default superuser account:
./manage.py shell < ./etc/setup_admin_user.py
