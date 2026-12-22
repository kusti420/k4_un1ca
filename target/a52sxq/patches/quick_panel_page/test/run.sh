#!/usr/bin/env bash
# The controllers on the host, then the real scripts (panel rows, this page, layout) on a small SecSettings tree:
# rows move to the page, dependencies, search, a second run changes nothing, and an unplaced option stops the build.
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
export SRC_DIR="$(cd "$HERE/../../../../.." && pwd)"
SDK="${ANDROID_HOME:-$HOME/Android/Sdk}"
JAR="$(ls -d "$SDK"/platforms/android-* | sort -V | tail -1)/android.jar"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT
mkdir -p "$TMP/stubs" "$TMP/cls"
javac -nowarn -source 11 -target 11 -cp "$JAR" -d "$TMP/stubs" $(find "$HERE/../stubs" -name '*.java') 2>/dev/null
javac -nowarn -source 11 -target 11 -cp "$TMP/stubs:$JAR" -d "$TMP/cls" $(find "$HERE/../src" "$HERE/com" -name '*.java') 2>/dev/null
java -cp "$TMP/stubs:$TMP/cls:$JAR" com.samsung.android.settings.extended.ui.PageTest
python3 -B "$HERE/page.py" "$TMP/tree"
