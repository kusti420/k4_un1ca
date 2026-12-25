#!/usr/bin/env bash
# Rebuild smali/ from src/. With --check the result is only compared with the committed file.
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"; SRC_DIR="${SRC_DIR:-$(cd "$HERE/../../../.." && pwd)}"
SMALI_JAR="${SMALI_JAR:-$SRC_DIR/out/tools/bin/apktool.jar}"; SDK="${ANDROID_HOME:-$HOME/Android/Sdk}"
BT="$(ls -d "$SDK"/build-tools/* | sort -V | tail -1)"; JAR="$(ls -d "$SDK"/platforms/android-* | sort -V | tail -1)/android.jar"
T="$(mktemp -d)"; trap 'rm -rf "$T"' EXIT
mkdir -p "$T/stubs" "$T/cls" "$T/dex"
javac -nowarn -source 11 -target 11 -cp "$JAR" -d "$T/stubs" $(find "$HERE/stubs" -name '*.java') 2> "$T/log" || { cat "$T/log"; exit 1; }
javac -nowarn -source 11 -target 11 -cp "$T/stubs:$JAR" -d "$T/cls" $(find "$HERE/src" -name '*.java') 2> "$T/log" || { cat "$T/log"; exit 1; }
"$BT/d8" --release --min-api 34 --lib "$JAR" --classpath "$T/stubs" --output "$T/dex" $(find "$T/cls" -name '*.class')
java -cp "$SMALI_JAR" com.android.tools.smali.baksmali.Main d --di false -l --sl -o "$T/smali" "$T/dex/classes.dex"
if [ "${1:-}" = --check ]; then diff -r "$T/smali" "$HERE/smali"; else cp -rT "$T/smali" "$HERE/smali"; fi
