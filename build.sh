#!/usr/bin/env bash
set -o errexit

/usr/bin/python3 -m pip install -r requirements.txt

/usr/bin/python3 manage.py collectstatic --no-input
/usr/bin/python3 manage.py migrate