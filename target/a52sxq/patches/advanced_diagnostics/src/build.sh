#!/usr/bin/env bash
# Regenerate only the two isolated diagnostic helpers. No APK or image builds.
set -euo pipefail
cd "$(dirname "$0")"
python3 ../schema.py --check
python3 ../rules.py --check
sdk="${ANDROID_HOME:-$HOME/Android/Sdk}"
lib="$sdk/platforms/android-36/android.jar"
tool="${APKTOOL_JAR:-${SRC_DIR:-$(cd ../../../../.. && pwd)}/out/tools/bin/apktool.jar}"
test -s "$tool"
tmp=$(mktemp -d)
trap 'rm -r "$tmp"' EXIT
javac --release 11 -cp "$lib" -d "$tmp/stubs" stubs/*.java
for part in ui settings; do
    mkdir "$tmp/$part-dex"
    javac --release 11 -cp "$lib:$tmp/stubs" -sourcepath shared -implicit:none -d "$tmp/$part" "$part"/*.java
    "$sdk/build-tools/36.0.0/d8" --min-api 34 --lib "$lib" --classpath "$tmp/stubs" --output "$tmp/$part-dex" $(find "$tmp/$part" -name '*.class' | LC_ALL=C sort)
    java -cp "$tool" com.android.tools.smali.baksmali.Main d -o "$tmp/output/$part" "$tmp/$part-dex/classes.dex"
done
test -s "$tmp/output/ui/com/android/systemui/k4/K4Trace.smali"
test -s "$tmp/output/settings/com/samsung/android/settings/extended/ui/K4DiagnosticsActivity.smali"
(cd "$tmp/output"; find ui settings -name "*.smali" | LC_ALL=C sort | xargs sha256sum > sha256.txt)
if [[ ${1:-} == --check ]]; then
    diff -ru ../generated "$tmp/output"
else
    if [[ -d ../generated ]]; then mv ../generated "$tmp/old"; fi
    mv "$tmp/output" ../generated
fi
