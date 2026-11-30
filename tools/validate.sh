#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
mkdir -p dist/logs
run_checked() {
  local log="$1"; shift
  timeout 180s "$@" 2>&1 | tee "$log"
  if grep -Eq '(^|[[:space:]])(SCRIPT ERROR:|ERROR:|Parse Error:|FAIL:)' "$log"; then
    echo "Engine error in $log" >&2; return 1
  fi
}
run_checked dist/logs/import.log godot --headless --path app --import
run_checked dist/logs/tests.log godot --headless --path app --script res://tests/run_all.gd
grep -Eq 'FOUNDATION TESTS: [1-9][0-9]* checks; 0 failures' dist/logs/tests.log
run_checked dist/logs/smoke.log godot --headless --path app --quit-after 10
