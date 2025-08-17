FROM python:3.12-slim

ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1 \
    PIP_NO_CACHE_DIR=1 \
    PORT=8000 \
    UVICORN_WORKERS=2

WORKDIR /app

RUN apt-get update && apt-get install -y --no-install-recommends build-essential && rm -rf /var/lib/apt/lists/*

COPY qenani_client_db_app/requirements.txt /app/requirements.txt
RUN pip install -r /app/requirements.txt

COPY qenani_client_db_app /app

EXPOSE 8000
CMD ["sh","-c","uvicorn app:app --host 0.0.0.0 --port $PORT --workers $UVICORN_WORKERS"]
