#!/usr/bin/env bash
set -euo pipefail
: "${ANDROID_HOME:?Android SDK missing}"
: "${JAVA_HOME_17_X64:?JDK 17 missing}"
export JAVA_HOME="$JAVA_HOME_17_X64"
export PATH="$JAVA_HOME/bin:$PATH"
sdkmanager --sdk_root="$ANDROID_HOME" "platform-tools" "build-tools;35.0.1" "platforms;android-35"
java -version
mkdir -p "${XDG_CONFIG_HOME:-$HOME/.config}/godot" "$HOME/.android"
# CI uses a fresh HOME/settings; paths on GitHub-hosted Linux are plain ASCII.
cat > "${XDG_CONFIG_HOME:-$HOME/.config}/godot/editor_settings-4.7.tres" <<EOF
[gd_resource type="EditorSettings" format=3]

[resource]
export/android/java_sdk_path = "$JAVA_HOME"
export/android/android_sdk_path = "$ANDROID_HOME"
EOF
debug_key="$HOME/.android/agn-ci-debug.keystore"
if [[ ! -f "$debug_key" ]]; then
  keytool -genkeypair -noprompt -keystore "$debug_key" -storepass android -keypass android -alias androiddebugkey -keyalg RSA -keysize 2048 -validity 10000 -dname "CN=AGN CI Debug,O=Test,C=US"
fi
# Debug-only ephemeral key, not a release credential.
{
  echo "JAVA_HOME=$JAVA_HOME"
  echo "GODOT_ANDROID_KEYSTORE_DEBUG_PATH=$debug_key"
  echo "GODOT_ANDROID_KEYSTORE_DEBUG_USER=androiddebugkey"
  echo "GODOT_ANDROID_KEYSTORE_DEBUG_PASSWORD=android"
} >> "${GITHUB_ENV:?Run on GitHub Actions}"
echo "$JAVA_HOME/bin" >> "$GITHUB_PATH"
