#!/bin/sh
set -eu

connect_url="${CONNECT_URL:-http://localhost:8083}"
ready=0
for attempt in $(seq 1 60); do
  if curl --fail --silent "${connect_url}/connectors" >/dev/null; then
    ready=1
    break
  fi
  sleep 2
done

if [ "$ready" -ne 1 ]; then
  printf 'Kafka Connect did not become ready at %s\n' "$connect_url" >&2
  exit 1
fi

curl --fail --silent --show-error \
  -X PUT \
  -H 'Content-Type: application/json' \
  --data-binary @account-connector.json \
  "${connect_url}/connectors/account-connector/config"
printf '\nPostgreSQL connector configuration submitted to %s\n' "$connect_url"
