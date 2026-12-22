#!/usr/bin/env bash
# Regenerates smali/com/samsung/android/settings/extended/ui/*.smali (the Slim recents switch controller, the settings
# page and its row controller) from src/ (javac + d8 + baksmali, as home_depth_clock/settings/build.sh). src/stubs
# mirror the few SecSettings classes used; ../settings.sh checks every referenced member against the decoded apk.
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
SRC_DIR="${SRC_DIR:-$(cd "$HERE/../../../../.." && pwd)}"
SDK="${ANDROID_HOME:-$HOME/Android/Sdk}"
BT="$(ls -d "$SDK"/build-tools/* | sort -V | tail -1)"
JAR="$(ls -d "$SDK"/platforms/android-* | sort -V | tail -1)/android.jar"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT
mkdir -p "$TMP/stubs" "$TMP/cls" "$TMP/dex"
javac -nowarn -source 11 -target 11 -cp "$JAR" -d "$TMP/stubs" $(find "$HERE/src/stubs" -name '*.java')
javac -nowarn -source 11 -target 11 -cp "$JAR:$TMP/stubs" -d "$TMP/cls" $(find "$HERE/src/com" -name '*.java')
"$BT/d8" --release --min-api 34 --lib "$JAR" --classpath "$TMP/stubs" --output "$TMP/dex" $(find "$TMP/cls" -name '*.class')
rm -rf "$HERE/smali" "$HERE/RecentsStyleController.smali"
java -cp "$SRC_DIR/out/tools/bin/apktool.jar" com.android.tools.smali.baksmali.Main d --di false -l --sl -o "$HERE/smali" "$TMP/dex/classes.dex"
find "$HERE/smali" -name '*.smali' | sort
