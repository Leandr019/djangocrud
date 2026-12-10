#!/usr/bin/env bash
set -o errexit

echo "PYTHON: $(which python3) $(python3 --version)"
echo "PIP: $(which pip)"
echo "PYTHON2: $(which python) $(python --version || true)"
ls -la /opt/render/project/src/.venv/bin/ 2>&1 | head -n 20
pip show gunicorn 2>&1 | head -n 20

pip install -r requirements.txt

python manage.py collectstatic --no-input
python manage.py migrate