#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
OUT_DIR="$ROOT_DIR/lib/shared/api/openapi"
OUT_FILE="$OUT_DIR/user.openapi.json"
URL="${1:-https://api.dev.start.sm-komandor.ruopenapi.json}"

mkdir -p "$OUT_DIR"
curl -fsSL "$URL" -o "$OUT_FILE"
echo "Saved openapi config to $OUT_FILE"
