#!/usr/bin/env bash
# Regenerates ZramAlgorithmController.smali from src/ (javac + d8 + baksmali).
# APKTOOL_JAR overrides the apktool.jar of SRC_DIR (a fresh worktree has no out/).
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
SRC_DIR="${SRC_DIR:-$(cd "$HERE/../../../../.." && pwd)}"
APKTOOL_JAR="${APKTOOL_JAR:-$SRC_DIR/out/tools/bin/apktool.jar}"
SDK="${ANDROID_HOME:-$HOME/Android/Sdk}"
BT="$(ls -d "$SDK"/build-tools/* | sort -V | tail -1)"
JAR="$(ls -d "$SDK"/platforms/android-* | sort -V | tail -1)/android.jar"
TMP="$(mktemp -d)"; trap 'rm -rf "$TMP"' EXIT
mkdir -p "$TMP/stubs" "$TMP/cls" "$TMP/dex" "$TMP/smali"
javac -nowarn -source 11 -target 11 -cp "$JAR" -d "$TMP/stubs" $(find "$HERE/src/stubs" -name '*.java')
javac -nowarn -source 11 -target 11 -cp "$JAR:$TMP/stubs" -d "$TMP/cls" "$HERE/src/com/samsung/android/settings/extended/ui/ZramAlgorithmController.java"
"$BT/d8" --min-api 34 --lib "$JAR" --classpath "$TMP/stubs" --output "$TMP/dex" $(find "$TMP/cls" -name '*.class')
java -cp "$APKTOOL_JAR" com.android.tools.smali.baksmali.Main d -o "$TMP/smali" "$TMP/dex/classes.dex"
[ "$(find "$TMP/smali" -name '*.smali' | wc -l)" = 1 ] || { echo "expected exactly one class"; find "$TMP/smali" -name '*.smali'; exit 1; }
{ echo "# K4_UN1CA Settings controller for the zstd zram switch (generated from src/ by build.sh, do not edit)."; echo; cat "$TMP/smali/com/samsung/android/settings/extended/ui/ZramAlgorithmController.smali"; } > "$HERE/ZramAlgorithmController.smali"
echo "regenerated ZramAlgorithmController.smali"
