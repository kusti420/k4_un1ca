#!/usr/bin/env bash
# Compile only the row. The Samsung API stub is never packaged.
set -euo pipefail
cd "$(dirname "$0")"
SRC_DIR="${SRC_DIR:-$(cd ../../../../.. && pwd)}"
sdk="${ANDROID_HOME:-$HOME/Android/Sdk}"
bt="$(ls -d "$sdk"/build-tools/* | sort -V | tail -1)"
jar="$(ls -d "$sdk"/platforms/android-* | sort -V | tail -1)/android.jar"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
mkdir "$tmp"/{stub,classes,dex}
javac --release 11 -cp "$jar" -d "$tmp/stub" $(find stubs -name "*.java") ../../abyss/settings/src/stubs/android/os/SemSystemProperties.java
javac --release 11 -cp "$jar:$tmp/stub" -d "$tmp/classes" AbyssBatteryRow.java
"$bt/d8" --thread-count 1 --min-api 34 --lib "$jar" --classpath "$tmp/stub" --output "$tmp/dex" "$tmp"/classes/com/samsung/android/sm/battery/ui/graph/*.class
java -cp "$SRC_DIR/out/tools/bin/apktool.jar" com.android.tools.smali.baksmali.Main d -j 1 -o "$tmp/smali" "$tmp/dex/classes.dex"
test "$(find "$tmp/smali" -name '*.smali' | wc -l)" = 1
cp -r "$tmp/smali" ..
