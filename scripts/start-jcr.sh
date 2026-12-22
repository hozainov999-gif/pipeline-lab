#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
mkdir -p jcr-keys
if [[ ! -s jcr-keys/master.key ]]; then
  (umask 077; openssl rand -hex 32 > jcr-keys/master.key)
  # Контейнер JCR читает файл под своим UID. Папка доступна только владельцу.
  chmod 700 jcr-keys
  chmod 644 jcr-keys/master.key
fi
docker compose up -d
docker compose ps
printf '\nJCR: http://localhost:18082\n'
