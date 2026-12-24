#!/bin/bash
# Compiles the hand-written Settings controllers in this directory to smali for SecSettings.apk/smali_classes3.
# javac (JDK 17) against stubs/ (exact signatures of the One UI 9 SecSettings build) + the SDK android.jar, then d8 and
# baksmali. Only classes of the SHIP packages are emitted (com/samsung/android/settings/display/gpudriver/,
# com/samsung/android/settings/extended/integrity/,
# com/samsung/android/settings/extended/kernel/, com/samsung/android/settings/extended/logo/, com/samsung/android/settings/extended/picker/, and the updater's InstallPower); the stubs are never shipped. A stub must never live in a SHIP
# package (it would overwrite the real class there).
#   AOSP=~/git/android ./build.sh
set -e
cd "$(dirname "$0")"
AOSP=${AOSP:-$HOME/git/android}
JDK=${JDK:-$HOME/jdk17}
ANDROID_JAR=${ANDROID_JAR:-$AOSP/prebuilts/sdk/36/public/android.jar}
D8=${D8:-$AOSP/out/host/linux-x86/bin/d8}
APKTOOL=${APKTOOL:-$(dirname "$0")/../../../../out/tools/bin/apktool.jar}
OUT=../SecSettings.apk/smali_classes3
# the in-ROM updater's battery rule, one source for both apps
POWER=../../../../target/a52sxq/patches/ota_updater/src/com/android/systemupdater/InstallPower.java
SHIP="com/samsung/android/settings/display/gpudriver com/samsung/android/settings/extended/integrity com/samsung/android/settings/extended/kernel com/samsung/android/settings/extended/logo com/samsung/android/settings/extended/picker com/android/systemupdater"
for f in "$JDK/bin/javac" "$ANDROID_JAR" "$D8" "$APKTOOL"; do [ -e "$f" ] || { echo "missing: $f" >&2; exit 1; }; done
T=$(mktemp -d); trap 'rm -rf "$T"' EXIT
"$JDK/bin/javac" --release 11 -nowarn -encoding UTF-8 -cp "$ANDROID_JAR" \
    -d "$T/classes" $(find stubs com -name "*.java") "$POWER"
mkdir -p "$T/ship"
for p in $SHIP; do
    [ -z "$(find stubs -path "stubs/$p/*" -name "*.java")" ] || { echo "stub in shipped package $p" >&2; exit 1; }
    (cd "$T/classes" && find "$p" -name "*.class" | cpio -pdm --quiet "$T/ship")
    rm -rf "${T:?}/classes/$p"
done
(cd "$T/classes" && jar cf "$T/stubs.jar" .)
"$D8" --release --min-api 33 --lib "$ANDROID_JAR" --classpath "$T/stubs.jar" --output "$T" $(find "$T/ship" -name "*.class")
java -cp "$APKTOOL" com.android.tools.smali.baksmali.Main d --api 33 -o "$T/smali" "$T/classes.dex"
# drop what an earlier build emitted for these sources (a renamed lambda or a removed inner class must not linger)
find com -name "*.java" | while read -r j; do
    rm -f "$OUT/${j%.java}.smali" "$OUT/${j%.java}"\$*.smali
done
(cd "$T/smali" && find . -name "*.smali") | while read -r f; do
    mkdir -p "$OUT/$(dirname "$f")"; cp "$T/smali/$f" "$OUT/$f"; echo "  $OUT/${f#./}"
done
