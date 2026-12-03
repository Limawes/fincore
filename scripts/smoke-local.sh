#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT_DIR"

APP_PORT="${FINCORE_APP_PORT:-8080}"
APP_URL="${FINCORE_APP_URL:-http://localhost:$APP_PORT}"

is_app_response() {
  case "$1" in
    200|400|401|403|404|422) return 0 ;;
    *) return 1 ;;
  esac
}

wait_for_app() {
  for _ in $(seq 1 60); do
    STATUS="$(curl -sS -o /dev/null -w '%{http_code}' -X POST "$APP_URL/fincore/auth/v1.0/login" 2>/dev/null || true)"
    if is_app_response "$STATUS"; then
      return 0
    fi
    sleep 2
  done
  return 1
}

if ! wait_for_app; then
  printf 'ERROR: Customer/Auth application did not become reachable at %s\n' "$APP_URL" >&2
  docker compose --env-file .env.example logs --tail=100 customer-auth >&2 || true
  exit 1
fi

AUTH_STATUS="$(curl -sS -o /dev/null -w '%{http_code}' -X POST "$APP_URL/fincore/auth/v1.0/login")"
CUSTOMER_STATUS="$(curl -sS -o /dev/null -w '%{http_code}' "$APP_URL/fincore/api/customer/v1.0/00000000-0000-0000-0000-000000000000")"

if is_app_response "$AUTH_STATUS" && is_app_response "$CUSTOMER_STATUS"; then
  printf 'Customer/Auth application reachable (auth=%s, customer=%s)\n' "$AUTH_STATUS" "$CUSTOMER_STATUS"
else
  printf 'ERROR: unexpected application responses: auth=%s customer=%s\n' "$AUTH_STATUS" "$CUSTOMER_STATUS" >&2
  exit 1
fi
