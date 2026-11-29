#!/usr/bin/env bash

set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT_DIR"

GENERATED_DIR="lib/shared/api/generated"

echo "========================================"
echo " Komandor Start - Code Generation"
echo "========================================"

echo
echo ">> 1/6 Generate translations"
dart run slang

echo
echo ">> 2/6 Download and filter Mobile OpenAPI"
python3 scripts/filter_openapi.py

echo
echo ">> 3/6 Clean previous API generation"
rm -rf "$GENERATED_DIR"
mkdir -p "$GENERATED_DIR"

echo
echo ">> 4/6 Generate Mobile API"
dart run swagger_parser --file swagger_parser.yaml

echo
echo ">> 5/6 Fix generated Dart constructors"
python3 scripts/fix_generated_dart.py

echo
echo ">> 6/6 Generate Retrofit and JSON serialization"

dart run build_runner clean
dart run build_runner build

echo
echo "========================================"
echo " Code generation completed successfully"
echo "========================================"