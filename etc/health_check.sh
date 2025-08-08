#!/bin/bash
set -e
DJANGO_APP_STATUS_URL="http://localhost:8000/status/"

curl --fail -L ${DJANGO_APP_STATUS_URL} || exit 1
