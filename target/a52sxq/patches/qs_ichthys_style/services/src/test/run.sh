#!/usr/bin/env bash
# Host test of the auto-brightness floor maths (K4AutoBrightnessFloor.sanitize/clamp/floor). Compiled exactly as
# build.sh compiles the helper (hidden/ before android.jar, then the services stubs); nothing here is shipped.
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
SRC="$HERE/.."
SDK="${ANDROID_HOME:-$HOME/Android/Sdk}"
JAR="$(ls -d "$SDK"/platforms/android-* | sort -V | tail -1)/android.jar"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT
mkdir -p "$TMP/hidden" "$TMP/stubs" "$TMP/cls"
javac -nowarn -source 11 -target 11 -cp "$JAR" -d "$TMP/hidden" $(find "$SRC/hidden" -name '*.java')
javac -nowarn -source 11 -target 11 -cp "$TMP/hidden:$JAR" -d "$TMP/stubs" $(find "$SRC/stubs" -name '*.java')
javac -nowarn -source 11 -target 11 -cp "$TMP/hidden:$JAR:$TMP/stubs" -d "$TMP/cls" \
    "$SRC/com/android/server/display/K4AutoBrightnessFloor.java" "$HERE/com/android/server/display/FloorTest.java"
python3 -B "$HERE/switch.py"
java -cp "$TMP/cls:$TMP/stubs:$JAR" com.android.server.display.FloorTest
