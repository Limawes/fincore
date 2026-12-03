#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT_DIR"

ENV_FILE=".env.example"
if [[ -f ".env" ]]; then
  ENV_FILE=".env"
fi

if [[ "${1:-}" == "--check-config" ]]; then
  docker compose --env-file "$ENV_FILE" config --quiet
  exit
fi

command -v docker >/dev/null 2>&1 || {
  printf 'ERROR: Docker is required.\n' >&2
  exit 1
}
docker compose version >/dev/null 2>&1 || {
  printf 'ERROR: Docker Compose is required.\n' >&2
  exit 1
}

"$ROOT_DIR/scripts/bootstrap-local.sh"
docker compose --env-file "$ENV_FILE" up --build --detach
"$ROOT_DIR/scripts/smoke-local.sh"
