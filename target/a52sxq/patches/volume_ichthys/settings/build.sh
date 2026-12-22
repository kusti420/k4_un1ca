#!/usr/bin/env bash
# Regenerates OneUi6VolumeController.smali from src/ (javac + d8 + baksmali against src/stubs, which mirror only the
# SecSettings / hidden framework classes it links against).
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
SRC_DIR="${SRC_DIR:-$(cd "$HERE/../../../../.." && pwd)}"
APKTOOL_JAR="${APKTOOL_JAR:-$SRC_DIR/out/tools/bin/apktool.jar}"
SDK="${ANDROID_HOME:-$HOME/Android/Sdk}"
BT="$(ls -d "$SDK"/build-tools/* | sort -V | tail -1)"
JAR="$(ls -d "$SDK"/platforms/android-* | sort -V | tail -1)/android.jar"
PKG="com/samsung/android/settings/extended/ui"
TMP="$(mktemp -d)"; trap 'rm -rf "$TMP"' EXIT
mkdir -p "$TMP/stubs" "$TMP/cls" "$TMP/dex" "$TMP/smali"
javac -nowarn -source 11 -target 11 -cp "$JAR" -d "$TMP/stubs" $(find "$HERE/src/stubs" -name '*.java')
javac -nowarn -source 11 -target 11 -cp "$TMP/stubs:$JAR" -d "$TMP/cls" "$HERE/src/$PKG/OneUi6VolumeController.java"
[ "$(cd "$TMP/cls" && find . -name '*.class' | sort | tr '\n' ' ')" = "./$PKG/OneUi6VolumeController.class " ] \
    || { echo "unexpected classes (an inner class would need its own smali file)"; exit 1; }
"$BT/d8" --min-api 34 --lib "$JAR" --classpath "$TMP/stubs" --output "$TMP/dex" $(find "$TMP/cls" -name '*.class')
java -cp "$APKTOOL_JAR" com.android.tools.smali.baksmali.Main d -o "$TMP/smali" "$TMP/dex/classes.dex"
{ echo "# K4_UN1CA Settings controller for the One UI 6 volume panel overlay (generated from src/ by build.sh, do not edit)."
  echo; cat "$TMP/smali/$PKG/OneUi6VolumeController.smali"; } > "$HERE/OneUi6VolumeController.smali"
echo "regenerated OneUi6VolumeController.smali"
