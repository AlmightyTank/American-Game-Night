#!/usr/bin/env bash
set -euo pipefail
version=4.7.2-stable
base="https://github.com/godotengine/godot-builds/releases/download/$version"
work="$(mktemp -d)"
trap 'rm -rf "$work"' EXIT
cd "$work"
curl --fail --location --retry 3 --silent --show-error "$base/Godot_v$version"_linux.x86_64.zip -o editor.zip
echo "cadd3204e728a35d3f13adb7fd0d7902636b79f6b95c40c265eb73b6c35329e4  editor.zip" | sha256sum --check
unzip -q editor.zip
mkdir -p "$HOME/.local/bin"
install -m 0755 "Godot_v$version"_linux.x86_64 "$HOME/.local/bin/godot"
if [[ -n "${GITHUB_PATH:-}" ]]; then echo "$HOME/.local/bin" >> "$GITHUB_PATH"; fi
"$HOME/.local/bin/godot" --version | grep -E '^4\.7\.2\.stable'
if [[ "${1:-}" == "--templates" ]]; then
  curl --fail --location --retry 3 --silent --show-error "$base/Godot_v$version"_export_templates.tpz -o templates.tpz
  echo "f298490b8d44d934be425a5a65a51bf15f422428b229a06a6e11d9ffea248011  templates.tpz" | sha256sum --check
  unzip -q templates.tpz
  target="${XDG_DATA_HOME:-$HOME/.local/share}/godot/export_templates/4.7.2.stable"
  mkdir -p "$target"
  cp -a templates/. "$target/"
  test -s "$target/windows_release_x86_64.exe"
  test -s "$target/android_debug.apk"
fi
