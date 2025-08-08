#!/bin/bash
set -e

echo "Application: ${1}"

case "$1" in
    django)
        if [ "$(grep -c "USE_ENV_PROD=1" .env)" -eq 1 ]; then

            echo "Running with production environment..."
            /gunicorn_runner.sh
        fi

        until nc -z "postgres-shell" "5432"; do
            echo "Waiting for database at postgres-shell:5432 to be ready..."
            sleep 2
        done

        exec ./manage.py runserver 0.0.0.0:8000
        ;;
    *)
        exec "$@"
        ;;
esac
