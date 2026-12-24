#!/usr/bin/env bash
# Regenerates ../ParallelChunkDigests.smali from the Java source here (javac + d8 + baksmali). APKTOOL_JAR=path if out/ is elsewhere.
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
SRC_DIR="${SRC_DIR:-$(cd "$HERE/../../../../.." && pwd)}"
SDK="${ANDROID_HOME:-$HOME/Android/Sdk}"
BT="$(ls -d "$SDK"/build-tools/* | sort -V | tail -1)"
JAR="$(ls -d "$SDK"/platforms/android-* | sort -V | tail -1)/android.jar"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT
mkdir -p "$TMP/stubs" "$TMP/cls" "$TMP/dex"
javac -nowarn --release 11 -d "$TMP/stubs" $(find "$HERE/../test/stubs" -name '*.java')
javac -nowarn --release 11 -cp "$TMP/stubs" -d "$TMP/cls" "$HERE/android/util/apk/ParallelChunkDigests.java"
"$BT/d8" --min-api 34 --lib "$JAR" --classpath "$TMP/stubs" --output "$TMP/dex" $(find "$TMP/cls" -name '*.class')
java -cp "${APKTOOL_JAR:-$SRC_DIR/out/tools/bin/apktool.jar}" com.android.tools.smali.baksmali.Main d -o "$TMP/smali" "$TMP/dex/classes.dex"
cp "$TMP"/smali/android/util/apk/ParallelChunkDigests*.smali "${OUT:-$HERE/..}/"
ls "$TMP/smali/android/util/apk"
