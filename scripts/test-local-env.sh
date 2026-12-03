#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT_DIR"

fail() {
  printf 'FAIL: %s\n' "$1" >&2
  exit 1
}

test -f compose.yaml || fail "compose.yaml is missing"
docker compose --env-file .env.example config --quiet >/dev/null ||
  fail "docker compose config is invalid"

docker compose --env-file .env.example config --format json |
  grep -q '"postgres-customer"' || fail "customer PostgreSQL service is missing"
docker compose --env-file .env.example config --format json |
  grep -q '"postgres-auth"' || fail "Auth PostgreSQL service is missing"
docker compose --env-file .env.example config --format json |
  grep -q '"kafka"' || fail "Kafka service is missing"
docker compose --env-file .env.example config --format json |
  grep -q '"customer-auth"' || fail "Customer/Auth application service is missing"
docker compose --env-file .env.example config --format json |
  grep -q '"healthcheck"' || fail "service health checks are missing"

"./scripts/local-up.sh" --check-config ||
  fail "local-up.sh does not validate configuration"

"./scripts/local-down.sh" --check-config ||
  fail "local-down.sh does not validate configuration"

printf 'Local environment configuration checks passed.\n'
