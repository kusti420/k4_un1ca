#!/usr/bin/env bash
# Regenerates smali/ (SystemUI) and settings/smali/ (Settings) from the Java sources (javac + d8 + baksmali). The stubs
# mirror the few members used; customize.sh and settings.sh check each of them against the decoded apks.
# With --check the result is only compared with the committed files.
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
SRC_DIR="${SRC_DIR:-$(cd "$HERE/../../../.." && pwd)}"
SMALI_JAR="${SMALI_JAR:-$SRC_DIR/out/tools/bin/apktool.jar}"
SDK="${ANDROID_HOME:-$HOME/Android/Sdk}"
BT="$(ls -d "$SDK"/build-tools/* | sort -V | tail -1)"
JAR="$(ls -d "$SDK"/platforms/android-* | sort -V | tail -1)/android.jar"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT
one() { # source dir, smali dir
    local t="$TMP/$2"
    mkdir -p "$t/stubs" "$t/cls" "$t/dex"
    javac -nowarn -source 11 -target 11 -cp "$JAR" -d "$t/stubs" $(find "$HERE/${1%src}stubs" -name '*.java') 2> "$t/log" || { cat "$t/log"; return 1; }
    javac -nowarn -source 11 -target 11 -cp "$t/stubs:$JAR" -d "$t/cls" $(find "$HERE/$1" -name '*.java') 2> "$t/log" || { cat "$t/log"; return 1; }
    "$BT/d8" --release --min-api 34 --lib "$JAR" --classpath "$t/stubs" --output "$t/dex" $(find "$t/cls" -name '*.class')
    java -cp "$SMALI_JAR" com.android.tools.smali.baksmali.Main d --di false -l --sl -o "$t/smali" "$t/dex/classes.dex"
    if [ "${CHECK:-}" ]; then diff -r "$t/smali" "$HERE/$2"; else cp -rT "$t/smali" "$HERE/$2"; fi
}
[ "${1:-}" != --check ] || CHECK=1
one src smali
one settings/src settings/smali
