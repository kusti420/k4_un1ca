#!/usr/bin/env bash
# Regenerates AbyssEnableController.smali from src/ (javac + d8 + baksmali), the same way as
# ../../qs_ichthys_style/settings/build.sh. SRC_DIR = the checkout whose out/tools/bin/apktool.jar is used.
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
SRC_DIR="${SRC_DIR:-$(cd "$HERE/../../../../.." && pwd)}"
SDK="${ANDROID_HOME:-$HOME/Android/Sdk}"
BT="$(ls -d "$SDK"/build-tools/* | sort -V | tail -1)"
JAR="$(ls -d "$SDK"/platforms/android-* | sort -V | tail -1)/android.jar"
CLS=com/samsung/android/settings/extended/AbyssEnableController
TMP="$(mktemp -d)"; trap 'rm -rf "$TMP"' EXIT
mkdir -p "$TMP/stubs" "$TMP/cls" "$TMP/dex" "$TMP/smali"
javac -nowarn -source 11 -target 11 -cp "$JAR" -d "$TMP/stubs" $(find "$HERE/src/stubs" -name '*.java')
javac -nowarn -source 11 -target 11 -cp "$TMP/stubs:$JAR" -d "$TMP/cls" "$HERE/src/$CLS.java"
"$BT/d8" --min-api 34 --lib "$JAR" --classpath "$TMP/stubs" --output "$TMP/dex" $(find "$TMP/cls" -name '*.class')
java -cp "$SRC_DIR/out/tools/bin/apktool.jar" com.android.tools.smali.baksmali.Main d -o "$TMP/smali" "$TMP/dex/classes.dex"
{ echo "# K4_UN1CA Settings controller for the Abyss master switch (generated from src/ by build.sh, do not edit)."; echo; cat "$TMP/smali/$CLS.smali"; } > "$HERE/AbyssEnableController.smali"
echo "regenerated AbyssEnableController.smali"
