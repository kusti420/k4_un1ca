#!/usr/bin/env bash
# Regenerates ShoalQsStyleController.smali from src/ (javac + d8 + baksmali). A comment line is prepended so the file
# starts before .class (the patch's helper check wants a line before it; harmless here, kept for consistency).
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
SRC_DIR="${SRC_DIR:-$(cd "$HERE/../../../../.." && pwd)}"
SDK="${ANDROID_HOME:-$HOME/Android/Sdk}"
BT="$(ls -d "$SDK"/build-tools/* | sort -V | tail -1)"
JAR="$(ls -d "$SDK"/platforms/android-* | sort -V | tail -1)/android.jar"
TMP="$(mktemp -d)"; trap 'rm -rf "$TMP"' EXIT
mkdir -p "$TMP/stubs" "$TMP/cls" "$TMP/dex" "$TMP/smali"
javac -nowarn -source 11 -target 11 -cp "$JAR" -d "$TMP/stubs" $(find "$HERE/src/stubs" -name '*.java')
javac -nowarn -source 11 -target 11 -cp "$JAR:$TMP/stubs" -d "$TMP/cls" "$HERE/src/com/samsung/android/settings/extended/ui/ShoalQsStyleController.java" \
    "$HERE/src/com/samsung/android/settings/extended/ui/ShoalQsOptionController.java"
"$BT/d8" --min-api 34 --lib "$JAR" --classpath "$TMP/stubs" --output "$TMP/dex" $(find "$TMP/cls" -name '*.class')
java -cp "$SRC_DIR/out/tools/bin/apktool.jar" com.android.tools.smali.baksmali.Main d -o "$TMP/smali" "$TMP/dex/classes.dex"
for c in ShoalQsStyleController ShoalQsOptionController; do
    { echo "# K4_UN1CA Settings controller for the IchthysOS quick panel (generated from src/ by build.sh, do not edit)."; echo; cat "$TMP/smali/com/samsung/android/settings/extended/ui/$c.smali"; } > "$HERE/$c.smali"
    echo "regenerated $c.smali"
done
