FROM python:3.12-slim

ENV PYTHONUNBUFFERED=1 \
    PYTHONDONTWRITEBYTECODE=1 \
    HOME=/home/appuser

WORKDIR /app

RUN groupadd -g 1000 appuser \
    && useradd -m -u 1000 -g 1000 appuser \
    && mkdir -p /app/cloudtrail-data \
    && chown -R appuser:appuser /app

COPY requirements.txt /app/requirements.txt

RUN python -m pip install --no-cache-dir \
    setuptools==80.9.0 \
    supervisor==4.2.5 \
    -r /app/requirements.txt

COPY --chown=appuser:appuser app/ /app/app/
COPY --chown=appuser:appuser --chmod=644 supervisord.conf /app/supervisord.conf

USER appuser

EXPOSE 8000

CMD ["supervisord", "-c", "/app/supervisord.conf"]
