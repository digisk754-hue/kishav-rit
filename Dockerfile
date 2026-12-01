FROM python:3.12-slim

WORKDIR /app
ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1

RUN apt-get update && apt-get install -y --no-install-recommends \
    libgl1 libglib2.0-0 && rm -rf /var/lib/apt/lists/*

COPY pyproject.toml .
RUN pip install --no-cache-dir fastapi uvicorn pydantic numpy cryptography argon2-cffi \
    httpx python-multipart opencv-python-headless google-genai

COPY resq/ ./resq/
COPY web/ ./web/
COPY tools/ ./tools/

EXPOSE 8080
CMD ["sh", "-c", "uvicorn resq.app:create_app --factory --host 0.0.0.0 --port ${PORT:-8080}"]
