#!/bin/bash
# Build script for deployment

set -o errexit  # exit on error

pip install -r requirements.txt

cd blogged

python manage.py collectstatic --noinput
python manage.py migrate