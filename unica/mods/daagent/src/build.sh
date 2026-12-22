#!/usr/bin/env bash
# Regenerate only the service hunks, keeping the Samsung donor edits intact.
set -eu
cd "$(dirname "$0")"
sdk=${ANDROID_HOME:-"$HOME/Android/Sdk"}
jar=${APKTOOL_JAR:-"$HOME/agents/claude-handoff/oneui9-205-private/out/tools/bin/apktool.jar"}
android="$sdk/platforms/android-36/android.jar"
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
base=com/samsung/android/da/daagent/service
export JAVA_TOOL_OPTIONS="-XX:ActiveProcessorCount=1 -Xmx512m"
javac --release 8 -g:none -classpath "$android" -d "$tmp" hidden/DAUtility.java PackageRefreshJob.java
"$sdk/build-tools/36.0.0/d8" --min-api 29 --thread-count 1 --lib "$android" --classpath "$tmp" --output "$tmp" "$tmp/$base/"*.class
java -cp "$jar" com.android.tools.smali.baksmali.Main d -j 1 --use-locals -o "$tmp/smali" "$tmp/classes.dex"
python3 - "$tmp" "$base" <<'PY'
from pathlib import Path
import sys
patch, = Path('../smali').rglob('*Dual-Messenger.patch')
text = patch.read_text().split('--- /dev/null\n',1)[0]
root = Path(sys.argv[1])
files = sorted((root/'smali'/sys.argv[2]).glob('*.smali'))
assert {p.name for p in files} == {'PackageRefreshJob.smali','PackageRefreshJob$Work.smali','PackageRefreshJob$Finish.smali'}
for file in files:
    lines = file.read_text().splitlines()
    text += f'--- /dev/null\n+++ b/{file.relative_to(root)}\n@@ -0,0 +1,{len(lines)} @@\n'
    text += ''.join('+'+line+'\n' for line in lines)
patch.write_text(text)
PY
