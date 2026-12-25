#!/usr/bin/env bash
# Regenerates ../smali from the Java source (javac + d8 + baksmali). SRC_DIR = a checkout with out/tools built.
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
SRC_DIR="${SRC_DIR:-$(cd "$HERE/../../../../.." && pwd)}"
SDK="${ANDROID_HOME:-$HOME/Android/Sdk}"
BT="${BT:-$(find "$SDK/build-tools" -mindepth 1 -maxdepth 1 | sort -V | tail -1)}"
JAR="$(find "$SDK/platforms" -mindepth 1 -maxdepth 1 | sort -V | tail -1)/android.jar"
WORK="${WORK:?an empty directory for the class files}"
mkdir -p "$WORK/stubs" "$WORK/cls" "$WORK/dex"
# hidden members (ApplicationInfo.resourceDirs and so on) come from the test stubs, which win over android.jar
find "$HERE/../test/stubs" -name '*.java' -print0 | xargs -0 javac -nowarn --release 11 -d "$WORK/stubs"
javac -nowarn --release 11 -cp "$WORK/stubs:$JAR" -d "$WORK/cls" "$HERE/com/samsung/android/settings/applications/cachedb/K4AppLabels.java"
find "$WORK/cls" -name '*.class' -print0 | xargs -0 "$BT/d8" --min-api 35 --lib "$JAR" --classpath "$WORK/stubs" --output "$WORK/dex"
java -cp "$SRC_DIR/out/tools/bin/apktool.jar" com.android.tools.smali.baksmali.Main d -o "$HERE/../smali" "$WORK/dex/classes.dex"
