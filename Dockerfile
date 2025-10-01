FROM python:3.12-slim

ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1 \
    PORT=8000 \
    DJANGO_SETTINGS_MODULE=mysite.settings

WORKDIR /app
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

COPY app/ ./app/
WORKDIR /app/app

# Collect static if needed (safe even if none)
RUN mkdir -p /app/staticfiles

EXPOSE 8000
CMD ["bash", "-lc", "python manage.py migrate --noinput && \
                      gunicorn tiny.wsgi:application --bind 0.0.0.0:$PORT --workers 2 --timeout 60"]