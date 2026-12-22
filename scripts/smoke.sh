#!/usr/bin/env bash
set -euo pipefail
base_url=${1:?Укажите URL приложения}
version=${2:?Укажите ожидаемую версию}
base_url=${base_url%/}
for attempt in $(seq 1 30); do
  if health=$(curl --noproxy localhost,127.0.0.1 -fsS --max-time 3 "$base_url/health" 2>/dev/null); then
    printf '%s\n' "$health"
    jq -e '.status == "ok"' <<< "$health" >/dev/null
    body=$(curl --noproxy localhost,127.0.0.1 -fsS --max-time 3 "$base_url/")
    printf '%s\n' "$body"
    jq -e --arg version "$version" '.version == $version' <<< "$body" >/dev/null
    exit 0
  fi
  sleep 1
done
printf 'Приложение не ответило на %s/health\n' "$base_url" >&2
exit 1
