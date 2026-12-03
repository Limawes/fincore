#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
LOCAL_DIR="$ROOT_DIR/.local"
CUSTOMER_DIR="$LOCAL_DIR/fincore-customer"

mkdir -p "$LOCAL_DIR"

if [[ -d "$CUSTOMER_DIR/.git" ]]; then
  git -C "$CUSTOMER_DIR" pull --ff-only
else
  git clone https://github.com/Limawes/fincore-customer.git "$CUSTOMER_DIR"
fi

if [[ ! -f "$CUSTOMER_DIR/pom.xml" ]]; then
  printf 'ERROR: fincore-customer has no pom.xml at %s\n' "$CUSTOMER_DIR" >&2
  exit 1
fi
