#!/usr/bin/env bash
# DressRoom must ship its dex files stored, or every odex of it carries a 27 MB copy. Runs the step dressroom.sh runs
# on the Store APK itself: raw decode, apktool.yml step, rebuild. Prints one line per check; exit 1 on a failure.
set -u
HERE="$(cd "$(dirname "$0")/.." && pwd)"
APK="$HERE/../../../../prebuilts/samsung_store_apps/DressRoom_3.0.10.38.apk"
T="$(mktemp -d)"
trap 'rm -rf "$T"' EXIT
FAILED=0
CHECK() { if [ "$2" = "$3" ]; then echo "ok   $1"; else echo "FAIL $1: got '$2', expected '$3'"; FAILED=1; fi; }

# the call in dressroom.sh, on the decoded DressRoom, after the decode
CHECK "dressroom.sh runs the step after the decode" \
    "$(grep -oE '^DECODE_APK|dex_stored\.py" "\$APKTOOL_DIR/system/\$\{DRESSROOM//system\\//\}/apktool\.yml"' "$HERE/dressroom.sh" | cut -c 1-13 | tr '\n' ' ')" \
    "DECODE_APK dex_stored.py "

printf 'version: 3\ndoNotCompress:\n- arsc\n- so\n' > "$T/a.yml"
python3 "$HERE/dressroom/dex_stored.py" "$T/a.yml"; python3 "$HERE/dressroom/dex_stored.py" "$T/a.yml"
CHECK "dex listed once, the rest kept" "$(tr '\n' ' ' < "$T/a.yml")" "version: 3 doNotCompress: - dex - arsc - so "
printf 'version: 3\n' > "$T/b.yml"
python3 "$HERE/dressroom/dex_stored.py" "$T/b.yml" 2> /dev/null; CHECK "no list is an error" "$?" "1"

if [ ! -f "$APK" ] || ! command -v apktool > /dev/null; then
    echo "SKIPPED PART: rebuild (no Store APK or no apktool)"
    exit "$FAILED"
fi
DEX() { python3 - "$1" << 'PY'
import hashlib, sys, zipfile
z = zipfile.ZipFile(sys.argv[1])
d = sorted(i for i in z.namelist() if i.startswith("classes") and i.endswith(".dex"))
print({z.getinfo(i).compress_type for i in d}, hashlib.sha256(b"".join(z.read(i) for i in d)).hexdigest())
PY
}
CHECK "the Store APK deflates its dex (else drop this step)" "$(DEX "$APK" | cut -d ' ' -f 1)" "{8}"
apktool d -s -r -f -p "$T/fw" -o "$T/d" "$APK" > "$T/log" 2>&1 || { echo "FAIL decode"; exit 1; }
[ "${1:-}" = "--without" ] || python3 "$HERE/dressroom/dex_stored.py" "$T/d/apktool.yml"
apktool b -p "$T/fw" -o "$T/new.apk" "$T/d" > "$T/log" 2>&1 || { echo "FAIL rebuild"; tail -n 3 "$T/log"; exit 1; }
CHECK "rebuilt: same dex bytes, stored" "$(DEX "$T/new.apk")" "$(DEX "$APK" | sed 's/{8}/{0}/')"
exit "$FAILED"
