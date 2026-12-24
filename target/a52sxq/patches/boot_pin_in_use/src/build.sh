#!/usr/bin/env bash
# Regenerates ../SecPinInUse.smali from the Java source here (javac + d8 + baksmali).
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
SRC_DIR="${SRC_DIR:-$(cd "$HERE/../../../../.." && pwd)}"
SDK="${ANDROID_HOME:-$HOME/Android/Sdk}"
BT="$(ls -d "$SDK"/build-tools/* | sort -V | tail -1)"
JAR="$(ls -d "$SDK"/platforms/android-* | sort -V | tail -1)/android.jar"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT
mkdir -p "$TMP/cls" "$TMP/dex"
javac -nowarn -source 11 -target 11 -cp "$JAR" -d "$TMP/cls" "$HERE/com/samsung/android/server/util/SecPinInUse.java"
"$BT/d8" --min-api 34 --lib "$JAR" --output "$TMP/dex" $(find "$TMP/cls" -name '*.class')
java -cp "$SRC_DIR/out/tools/bin/apktool.jar" com.android.tools.smali.baksmali.Main d -o "$TMP/smali" "$TMP/dex/classes.dex"
[ "$(cd "$TMP/smali" && find . -type f)" = ./com/samsung/android/server/util/SecPinInUse.smali ] || { echo "unexpected class set" >&2; exit 1; }
cp "$TMP/smali/com/samsung/android/server/util/SecPinInUse.smali" "$HERE/../"
