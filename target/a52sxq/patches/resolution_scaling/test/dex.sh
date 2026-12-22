#!/usr/bin/env bash
# Supply the decoded framework.jar and the build's apktool.jar. Never edit either.
set -euo pipefail
if (( $# == 0 )); then
    out="${OUT_DIR:-$(cd "$(dirname "$0")/../../../../.." && pwd)/out}"
    set -- "$out/target/a52sxq/apktool/system/framework/framework.jar" "$out/tools/bin/apktool.jar"
fi
framework="$(realpath "${1:?framework.jar directory}")"
apktool="$(realpath "${2:?apktool.jar}")"
cd "$(dirname "$0")/.."
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
cp -R "$framework/smali" "$tmp/"
python3 -B position.py "$tmp"
cp "$tmp/smali/android/app/ContextImpl.smali" "$tmp/once"
python3 -B position.py "$tmp"
cmp "$tmp/once" "$tmp/smali/android/app/ContextImpl.smali"
java -Xmx2g -XX:ActiveProcessorCount=2 -cp "$apktool" com.android.tools.smali.smali.Main a -j 2 -a 34 -o "$tmp/classes.dex" "$tmp/smali"
test -s "$tmp/classes.dex"
(cd "$tmp" && sha256sum classes.dex)
sed -i 's/\.locals 3$/.locals 4/;s/k4_volume_raw/unknown_hook/g' "$tmp/smali/android/app/ContextImpl.smali"
if python3 -B position.py "$tmp" 2>"$tmp/error"; then exit 1; fi
grep -F 'ValueError: unexpected ContextImpl preference dispatch' "$tmp/error"
