#!/bin/bash
# Keep the hidden framework stubs separate from other Settings controllers.
set -euo pipefail
cd "$(dirname "$0")"
sdk=${ANDROID_HOME:-$HOME/Android/Sdk}
jar=${ANDROID_JAR:-$sdk/platforms/android-36/android.jar}
tools=${BUILD_TOOLS:-$sdk/build-tools/36.0.0}
apktool=${APKTOOL:-../../../../../out/tools/bin/apktool.jar}
dir=$(mktemp -d)
trap 'rm -rf "$dir"' EXIT
pkg=com/samsung/android/settings/extended
mkdir -p "$dir"/{ship,stubs,dex}
javac --release 11 -cp "$jar" -d "$dir/stubs" $(find hidden -name '*.java')
jar cf "$dir/stubs.jar" -C "$dir/stubs" .
javac --release 11 -cp "$dir/stubs.jar:$jar" -d "$dir/ship" SelectionSave.java OwnerOnly.java
"$tools/d8" --release --min-api 33 --lib "$jar" --classpath "$dir/stubs.jar" --output "$dir/dex" "$dir/ship/$pkg/SelectionSave.class" "$dir/ship/$pkg/OwnerOnly.class"
java -cp "$apktool" com.android.tools.smali.baksmali.Main d --api 33 -o "$dir/smali" "$dir/dex/classes.dex"
test "$(cd "$dir/smali" && find . -type f | LC_ALL=C sort)" = "./$pkg/OwnerOnly.smali
./$pkg/SelectionSave.smali"
cp "$dir/smali/$pkg/OwnerOnly.smali" "$dir/smali/$pkg/SelectionSave.smali" "../../SecSettings.apk/smali_classes3/$pkg/"
