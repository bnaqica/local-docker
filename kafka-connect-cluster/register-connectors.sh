#!/bin/sh
# Run by the one-shot `connect-setup` service once Connect, Postgres and OpenSearch are healthy.
# Creates or updates every connector in connectors/*.json (file format: {"name": ..., "config": {...}}).
#
# Add or edit a file in connectors/, then re-run:  docker compose up connect-setup
# PUT /connectors/<name>/config is idempotent, so re-running is safe.

set -e

CONNECT_URL="http://kafka-connect:8083"

for file in /connectors/*.json; do
  # Pull "name" and the "config" object out of the file without jq (not in the curl image)
  name=$(sed -n 's/^ *"name": *"\([^"]*\)".*/\1/p' "$file" | head -n 1)
  config=$(tr -d '\n' < "$file" | sed 's/.*"config": *\({.*}\) *} *$/\1/')

  echo "Registering $name"
  curl -sf -X PUT -H "Content-Type: application/json" \
    --data "$config" "$CONNECT_URL/connectors/$name/config" > /dev/null
done

# Give tasks a moment to start, then show their state
sleep 5
for file in /connectors/*.json; do
  name=$(sed -n 's/^ *"name": *"\([^"]*\)".*/\1/p' "$file" | head -n 1)
  curl -sf "$CONNECT_URL/connectors/$name/status"
  echo
done
