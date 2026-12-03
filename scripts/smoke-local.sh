#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT_DIR"

APP_URL="${FINCORE_APP_URL:-http://localhost:8080}"

wait_for_app() {
  for _ in $(seq 1 60); do
    STATUS="$(curl -sS -o /dev/null -w '%{http_code}' -X POST "$APP_URL/fincore/auth/v1.0/login" 2>/dev/null || true)"
    case "$STATUS" in
      400|422|403|200) return ;;
    esac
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

if [[ "$AUTH_STATUS" == "400" || "$AUTH_STATUS" == "422" || "$AUTH_STATUS" == "403" || "$AUTH_STATUS" == "200" ]]; then
  printf 'Customer/Auth application reachable (auth=%s, customer=%s)\n' "$AUTH_STATUS" "$CUSTOMER_STATUS"
else
  printf 'ERROR: unexpected Auth response: HTTP %s\n' "$AUTH_STATUS" >&2
  exit 1
fi
