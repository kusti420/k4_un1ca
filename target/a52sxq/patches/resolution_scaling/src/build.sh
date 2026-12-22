#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
sdk="${ANDROID_HOME:-$HOME/Android/Sdk}"
jar="$sdk/platforms/android-36/android.jar"
apktool="${APKTOOL_JAR:-$PWD/../../../../../out/tools/bin/apktool.jar}"
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
mkdir "$tmp/cls" "$tmp/dex"
javac --release 11 -cp "$jar" -d "$tmp/cls" VolumePosition.java
"$sdk/build-tools/36.0.0/d8" --min-api 34 --lib "$jar" --output "$tmp/dex" "$tmp"/cls/android/app/*.class
java -cp "$apktool" com.android.tools.smali.baksmali.Main d -o "$tmp/smali" "$tmp/dex/classes.dex"
dest="${OUT_SMALI:-../smali}/android/app"
mkdir -p "$dest"
rm -f "$dest"/VolumePosition*.smali
cp "$tmp"/smali/android/app/VolumePosition*.smali "$dest/"
