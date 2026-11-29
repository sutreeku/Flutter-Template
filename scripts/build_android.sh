#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
FLAVOR="${1:-prod}"
MODE="${2:-release}"

case "$FLAVOR" in
  dev) TARGET="lib/main_dev.dart"; ENV_FILE="env/dev.json" ;;
  staging) TARGET="lib/main_staging.dart"; ENV_FILE="env/staging.json" ;;
  prod) TARGET="lib/main_prod.dart"; ENV_FILE="env/prod.json" ;;
  *)
    echo "Usage: $0 <dev|staging|prod> [debug|profile|release]"
    exit 1
    ;;
esac

cd "$ROOT_DIR"

ARGS=(--flavor "$FLAVOR" -t "$TARGET" --dart-define-from-file="$ENV_FILE")

case "$MODE" in
  debug)
    flutter build apk "${ARGS[@]}" --debug
    ;;
  profile)
    flutter build apk "${ARGS[@]}" --profile
    ;;
  release)
    flutter build appbundle "${ARGS[@]}" --release
    ;;
  *)
    echo "Unknown mode: $MODE (use debug|profile|release)"
    exit 1
    ;;
esac
