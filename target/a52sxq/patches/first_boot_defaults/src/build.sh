#!/usr/bin/env bash
# Regenerates ../Sec*.smali from the Java source here (javac + d8 + baksmali).
# stubs/ only declares the hidden framework methods the helper calls (SystemProperties, Slog, IIntentSender); they are not shipped -
# the helper lives in services.jar, which has the real ones.
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
SRC_DIR="${SRC_DIR:-$(cd "$HERE/../../../../.." && pwd)}"
SDK="${ANDROID_HOME:-$HOME/Android/Sdk}"
BT="$(ls -d "$SDK"/build-tools/* | sort -V | tail -1)"
JAR="$(ls -d "$SDK"/platforms/android-* | sort -V | tail -1)/android.jar"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT
mkdir -p "$TMP/stubs" "$TMP/cls" "$TMP/dex"
javac -nowarn -source 11 -target 11 -cp "$JAR" -d "$TMP/stubs" $(find "$HERE/stubs" -name '*.java')
javac -nowarn -source 11 -target 11 -cp "$JAR:$TMP/stubs" -d "$TMP/cls" $(find "$HERE/com" -name '*.java')
"$BT/d8" --min-api 34 --lib "$JAR" --classpath "$TMP/stubs" --output "$TMP/dex" $(find "$TMP/cls" -name '*.class')
java -cp "$SRC_DIR/out/tools/bin/apktool.jar" com.android.tools.smali.baksmali.Main d -o "$TMP/smali" "$TMP/dex/classes.dex"
ls "$TMP/smali/com/samsung/android/server/util/"
# customize.sh installs exactly this set (and aborts when one is missing); extend both lists together.
EXPECTED='SecFirstBootDefaults.smali
SecHmaMigration.smali
SecHmaSwitch.smali
SecManagerFitRule.smali
SecManagerPathRule.smali
SecManagerRepair$Status.smali
SecManagerRepair.smali
SecUserSettings.smali'
[ "$(cd "$TMP/smali/com/samsung/android/server/util/" && LC_ALL=C ls)" = "$EXPECTED" ] || { echo "unexpected class set" >&2; exit 1; }
[ "$(cd "$TMP/smali" && find . -type f | wc -l)" = 8 ] || { echo "classes outside com/samsung/android/server/util" >&2; exit 1; }
rm -f "$HERE"/../Sec*.smali
cp "$TMP/smali/com/samsung/android/server/util/"*.smali "$HERE/../"
