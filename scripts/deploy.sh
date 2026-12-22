#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
version=${1:?Укажите версию из release}
[[ "$version" =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]]
export APP_VERSION="$version"
docker compose -f docker-compose.deploy.yml pull
docker compose -f docker-compose.deploy.yml up -d --no-build
bash scripts/smoke.sh http://localhost:8080 "$version"
docker compose -f docker-compose.deploy.yml ps
