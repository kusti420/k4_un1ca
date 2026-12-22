#!/usr/bin/env bash
# Regenerates AdaptiveDelayPreferenceController.smali from the .java next to it (javac + d8 + baksmali).
# src/stubs mirror the SecSettings classes used; customize.sh and post_mods.sh check them against the decoded apk.
# APKTOOL_JAR overrides the apktool.jar of SRC_DIR (a fresh worktree has no out/).
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
SRC_DIR="${SRC_DIR:-$(cd "$HERE/../../../.." && pwd)}"
APKTOOL_JAR="${APKTOOL_JAR:-$SRC_DIR/out/tools/bin/apktool.jar}"
SDK="${ANDROID_HOME:-$HOME/Android/Sdk}"
BT="$(ls -d "$SDK"/build-tools/* | sort -V | tail -1)"
JAR="$(ls -d "$SDK"/platforms/android-* | sort -V | tail -1)/android.jar"
NAME=AdaptiveDelayPreferenceController
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT
mkdir -p "$TMP/stubs" "$TMP/cls" "$TMP/dex" "$TMP/smali"
javac -nowarn -source 8 -target 8 -cp "$JAR" -d "$TMP/stubs" $(find "$HERE/src/stubs" -name '*.java')
javac -nowarn -source 8 -target 8 -cp "$JAR:$TMP/stubs" -d "$TMP/cls" "$HERE/$NAME.java"
"$BT/d8" --release --min-api 34 --lib "$JAR" --classpath "$TMP/stubs" --output "$TMP/dex" $(find "$TMP/cls" -name '*.class')
java -cp "$APKTOOL_JAR" com.android.tools.smali.baksmali.Main d --di false -l --sl -o "$TMP/smali" "$TMP/dex/classes.dex"
[ "$(find "$TMP/smali" -name '*.smali' | wc -l)" = 1 ] || { echo "expected exactly one class" >&2; exit 1; }
{ echo "# Generated from $NAME.java next to this file (d8 + baksmali, see its header)."
  echo "# Do not edit by hand; customize.sh installs it into SecSettings and substitutes the property name."
  cat "$TMP/smali/com/samsung/android/settings/display/controller/$NAME.smali"; } > "$HERE/$NAME.smali"
echo "regenerated $NAME.smali"
