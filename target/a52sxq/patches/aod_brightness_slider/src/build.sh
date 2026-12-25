#!/usr/bin/env bash
# Regenerates ../AODBrightnessSlider.smali from the Java source here (javac + d8 + baksmali, as qs_ichthys_style).
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
SRC_DIR="${SRC_DIR:-$(cd "$HERE/../../../../.." && pwd)}"
SDK="${ANDROID_HOME:-$HOME/Android/Sdk}"
BT="$(ls -d "$SDK"/build-tools/* | sort -V | tail -1)"
JAR="$(ls -d "$SDK"/platforms/android-* | sort -V | tail -1)/android.jar"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT
mkdir -p "$TMP/stubs" "$TMP/cls" "$TMP/dex" "$TMP/smali"
# hidden platform classes (android.os.SystemProperties) come from stubs/, not shipped
javac -nowarn -source 11 -target 11 -cp "$JAR" -d "$TMP/stubs" $(find "$HERE/stubs" -name '*.java')
javac -nowarn -source 11 -target 11 -cp "$JAR:$TMP/stubs" -d "$TMP/cls" "$HERE/com/android/systemui/doze/AODBrightnessSlider.java" \
    "$HERE/com/samsung/android/hardware/context/K4AodIndex.java"
"$BT/d8" --min-api 34 --lib "$JAR" --classpath "$TMP/stubs" --output "$TMP/dex" $(find "$TMP/cls" -name '*.class')
java -cp "$SRC_DIR/out/tools/bin/apktool.jar" com.android.tools.smali.baksmali.Main d -o "$TMP/smali" "$TMP/dex/classes.dex"
{ echo "# SystemUI helper for the a52sxq AOD brightness choice (generated from src/ by build.sh, do not edit)."; echo; cat "$TMP/smali/com/android/systemui/doze/AODBrightnessSlider.smali"; } > "$HERE/../AODBrightnessSlider.smali"
{ echo "# Goes into framework.jar, see steady_light.py (generated from src/ by build.sh, do not edit)."; echo; cat "$TMP/smali/com/samsung/android/hardware/context/K4AodIndex.smali"; } > "$HERE/../K4AodIndex.smali"
echo "regenerated AODBrightnessSlider.smali K4AodIndex.smali"
