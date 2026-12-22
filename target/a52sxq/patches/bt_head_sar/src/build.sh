#!/usr/bin/env bash
# Regenerates ../BtHeadSar*.smali from com/samsung/android/server/audio/BtHeadSar.java (javac --release 11 + d8 + baksmali).
# stubs/ only declares the hidden framework / services.jar members the helper uses; they are not shipped
# (the helper is copied into services.jar, next to the real classes).
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
SRC_DIR="${SRC_DIR:-$(cd "$HERE/../../../../.." && pwd)}"
APKTOOL_JAR="${APKTOOL_JAR:-$SRC_DIR/out/tools/bin/apktool.jar}"
SDK="${ANDROID_HOME:-$HOME/Android/Sdk}"
BT="$(ls -d "$SDK"/build-tools/* | sort -V | tail -1)"
JAR="$(ls -d "$SDK"/platforms/android-* | sort -V | tail -1)/android.jar"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT
mkdir -p "$TMP/stubs" "$TMP/cls" "$TMP/dex" "$TMP/smali"
javac -nowarn --release 11 -cp "$JAR" -d "$TMP/stubs" $(find "$HERE/stubs" -name '*.java')
javac -nowarn --release 11 -cp "$TMP/stubs:$JAR" -d "$TMP/cls" $(find "$HERE/com" -name '*.java')
"$BT/d8" --min-api 36 --lib "$JAR" --classpath "$TMP/stubs" --output "$TMP/dex" $(find "$TMP/cls" -name '*.class')
java -cp "$APKTOOL_JAR" com.android.tools.smali.baksmali.Main d -o "$TMP/smali" "$TMP/dex/classes.dex"
DEST="${1:-$HERE/..}"
rm -f "$DEST"/BtHeadSar*.smali
cp "$TMP"/smali/com/samsung/android/server/audio/BtHeadSar*.smali "$DEST"
ls "$DEST"/BtHeadSar*.smali
