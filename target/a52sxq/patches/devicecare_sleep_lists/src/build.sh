#!/usr/bin/env bash
# Regenerates ../smali/com/samsung/android/sm/battery/ui/setting/*.smali from the Java sources here (javac + d8 + baksmali).
# The stubs (stubs/) mirror the obfuscated Device Care (SmartManager_v5) and SDHMS classes the code links against;
# they are not shipped.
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
rm -rf "$HERE/../smali"
java -cp "$SRC_DIR/out/tools/bin/apktool.jar" com.android.tools.smali.baksmali.Main d -o "$HERE/../smali" "$TMP/dex/classes.dex"
find "$HERE/../smali" -name '*.smali' | sort
# The services.jar half: K4DeepSleepGuard, against stubs of the MARs classes (only the guard itself is shipped).
mkdir -p "$TMP/sstubs" "$TMP/scls" "$TMP/sdex"
javac -nowarn -source 11 -target 11 -cp "$JAR" -d "$TMP/sstubs" $(find "$HERE/services-stubs" -name '*.java')
# the android.util/provider stubs add hidden members, so they must come before android.jar
javac -nowarn -source 8 -target 8 -bootclasspath "$TMP/sstubs:$JAR" -d "$TMP/scls" $(find "$HERE/services" -name '*.java')
"$BT/d8" --min-api 34 --lib "$JAR" --classpath "$TMP/sstubs" --output "$TMP/sdex" $(find "$TMP/scls" -name '*.class')
rm -rf "$HERE/../smali-services"
java -cp "$SRC_DIR/out/tools/bin/apktool.jar" com.android.tools.smali.baksmali.Main d -o "$HERE/../smali-services" "$TMP/sdex/classes.dex"
find "$HERE/../smali-services" -name '*.smali' | sort
