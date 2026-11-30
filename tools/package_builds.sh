#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
root="$PWD"
mkdir -p dist/windows dist/android dist/logs dist/artifacts
run_export() {
  local log="$1"; shift
  timeout 300s godot --headless --path app "$@" 2>&1 | tee "$log"
  if grep -Eq '(^|[[:space:]])(SCRIPT ERROR:|ERROR:|Parse Error:)' "$log"; then return 1; fi
}
run_export dist/logs/windows-export.log --export-release "Windows Portable" "$root/dist/windows/AmericanGameNight.exe"
test -s dist/windows/AmericanGameNight.exe
test -s dist/windows/AmericanGameNight.pck
run_export dist/logs/android-export.log --export-debug "Android Debug" "$root/dist/android/AmericanGameNight-debug.apk"
test -s dist/android/AmericanGameNight-debug.apk
unzip -tq dist/android/AmericanGameNight-debug.apk
"${ANDROID_HOME}/build-tools/35.0.1/apksigner" verify --verbose dist/android/AmericanGameNight-debug.apk
unzip -Z1 dist/android/AmericanGameNight-debug.apk | grep -E '^lib/arm64-v8a/.*\.so$'
cp docs/BUILD_FOUNDATION.md dist/windows/README.md
cp docs/ENGINE_NOTICE.txt dist/windows/ENGINE_NOTICE.txt
(cd dist/windows && zip -q -r ../artifacts/AmericanGameNight-windows-x64-portable.zip .)
cp dist/android/AmericanGameNight-debug.apk dist/artifacts/
cp docs/ENGINE_NOTICE.txt dist/artifacts/
python3 - <<'PY'
import hashlib, json, os, pathlib
d = pathlib.Path("dist/artifacts")
files = sorted(d.glob("AmericanGameNight-*"))
manifest = {"commit": os.environ["GITHUB_SHA"], "engine": "4.7.2-stable", "slice": "v0.0D", "artifacts": [{"name": p.name, "size": p.stat().st_size, "sha256": hashlib.file_digest(p.open("rb"), "sha256").hexdigest()} for p in files]}
assert len(files) == 2
(d / "manifest.json").write_text(json.dumps(manifest, indent=2) + "\n")
PY
