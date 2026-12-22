FROM python:3.12-slim-bookworm
WORKDIR /app

# Получаем исправления Debian, доступные на момент сборки.
RUN apt-get update \
    && apt-get upgrade -y --no-install-recommends \
    && rm -rf /var/lib/apt/lists/*

COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt
COPY app.py .

ARG APP_VERSION=dev
ENV APP_VERSION=$APP_VERSION
EXPOSE 8000
USER 10001
CMD ["python", "-m", "flask", "--app", "app", "run", "--host", "0.0.0.0", "--port", "8000"]
