#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT_DIR"

if [[ "${1:-}" == "--check-config" ]]; then
  docker compose --env-file .env.example config --quiet
  exit
fi

command -v docker >/dev/null 2>&1 || {
  printf 'ERROR: Docker is required.\n' >&2
  exit 1
}

docker compose --env-file .env.example down --remove-orphans --volumes
