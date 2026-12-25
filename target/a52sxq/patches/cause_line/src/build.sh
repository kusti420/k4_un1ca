#!/usr/bin/env bash
# Regenerates ../smali from org/ichthys/cause/*.java (javac --release 11, d8, baksmali). customize.sh refuses stale smali by its hash.
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"; SDK="${ANDROID_HOME:-$HOME/Android/Sdk}"
APKTOOL="${APKTOOL_JAR:-$HERE/../../../../../out/tools/bin/apktool.jar}"
BT="$(ls -d "$SDK"/build-tools/* | sort -V | tail -1)"; JAR="$(ls -d "$SDK"/platforms/android-* | sort -V | tail -1)/android.jar"
TMP="$(mktemp -d)"; trap 'rm -rf "$TMP"' EXIT; mkdir -p "$TMP/cls" "$TMP/dex" "$TMP/smali"
javac -nowarn --release 11 -cp "$JAR" -d "$TMP/cls" "$HERE"/org/ichthys/cause/*.java
"$BT/d8" --min-api 36 --lib "$JAR" --output "$TMP/dex" $(find "$TMP/cls" -name '*.class')
java -cp "$APKTOOL" com.android.tools.smali.baksmali.Main d -o "$TMP/smali" "$TMP/dex/classes.dex"
mkdir -p "$HERE/../smali"; rm -f "$HERE"/../smali/*.smali; cp "$TMP"/smali/org/ichthys/cause/*.smali "$HERE/../smali/"
cat "$HERE"/org/ichthys/cause/*.java | sha256sum | cut -c1-64 > "$HERE/../smali/SOURCE.sha256"
ls "$HERE/../smali"
