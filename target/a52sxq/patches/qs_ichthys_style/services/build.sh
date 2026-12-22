#!/usr/bin/env bash
# Regenerates K4AutoBrightnessFloor.smali from src/ (javac + d8 + baksmali). src/hidden/ declares the @hide framework
# methods the helper calls (ContentResolver.registerContentObserver(..., int userHandle)).
# This stub goes BEFORE android.jar on the javac class path only and is never given to d8.
# src/stubs/ mirrors the services.jar members used. A comment line is prepended so the file starts before .class.
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
SRC_DIR="${SRC_DIR:-$(cd "$HERE/../../../../.." && pwd)}"
SDK="${ANDROID_HOME:-$HOME/Android/Sdk}"
BT="$(ls -d "$SDK"/build-tools/* | sort -V | tail -1)"
JAR="$(ls -d "$SDK"/platforms/android-* | sort -V | tail -1)/android.jar"
TMP="$(mktemp -d)"; trap 'rm -rf "$TMP"' EXIT
mkdir -p "$TMP/hidden" "$TMP/stubs" "$TMP/cls" "$TMP/dex" "$TMP/smali"
javac -nowarn -source 11 -target 11 -cp "$JAR" -d "$TMP/hidden" $(find "$HERE/src/hidden" -name '*.java')
javac -nowarn -source 11 -target 11 -cp "$TMP/hidden:$JAR" -d "$TMP/stubs" $(find "$HERE/src/stubs" -name '*.java')
javac -nowarn -source 11 -target 11 -cp "$TMP/hidden:$JAR:$TMP/stubs" -d "$TMP/cls" "$HERE/src/com/android/server/display/K4AutoBrightnessFloor.java"
"$BT/d8" --min-api 34 --lib "$JAR" --classpath "$TMP/stubs" --output "$TMP/dex" $(find "$TMP/cls" -name '*.class')
java -cp "$SRC_DIR/out/tools/bin/apktool.jar" com.android.tools.smali.baksmali.Main d -o "$TMP/smali" "$TMP/dex/classes.dex"
# services.sh copies one file: the helper must stay a single class (no inner/anonymous classes, no lambdas).
n="$(find "$TMP/smali" -name '*.smali' | wc -l)"
[ "$n" = 1 ] || { echo "expected 1 class, d8 produced $n:" >&2; find "$TMP/smali" -name '*.smali' >&2; exit 1; }
OUT="$TMP/smali/com/android/server/display/K4AutoBrightnessFloor.smali"
! grep -q '^\.method static constructor <clinit>' "$OUT" || { echo "helper must not have a static initializer" >&2; exit 1; }
{ echo "# K4_UN1CA auto-brightness minimum floor (generated from src/ by build.sh, do not edit)."; echo; cat "$OUT"; } > "$HERE/K4AutoBrightnessFloor.smali"
echo "regenerated K4AutoBrightnessFloor.smali"
