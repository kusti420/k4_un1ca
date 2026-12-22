#!/usr/bin/env bash
set -euo pipefail
MODPATH="$(cd "$(dirname "$0")/.." && pwd)"
root="$(cd "$MODPATH/../../../.." && pwd)"
FW_DIR="${FW_DIR:-$root/out/fw}"
TARGET_FIRMWARE_PATH=SM-A528B_BTU
rel=system/system/etc/apns-conf.xml
stock="$FW_DIR/$TARGET_FIRMWARE_PATH/$rel"
donor="$FW_DIR/SM-S948B_EUX/$rel"
WORK_DIR="$(mktemp -d)"
trap 'rm -rf "$WORK_DIR"' EXIT
file="$WORK_DIR/$rel"
mkdir -p "$(dirname "$file")"
cp "$donor" "$file"
ABORT() { echo "$*" >&2; exit 1; }
package=system/priv-app/SecTelephonyProvider/SecTelephonyProvider.apk
mkdir -p "$WORK_DIR/system/system/framework"
cp "$FW_DIR/SM-S948B_EUX/system/system/framework/framework-res.apk" "$WORK_DIR/system/system/framework/"
decoded="$WORK_DIR/provider"
java -XX:ActiveProcessorCount=1 -Xmx768m -jar "$FW_DIR/../tools/bin/apktool.jar" \
    d --no-debug-info -j 1 -r -o "$decoded" "$FW_DIR/SM-S948B_EUX/system/$package"
APPLY_PATCH() {
    [[ $1 == system && $2 == "$package" ]] || return 1
    local args=(--unsafe-paths --directory="$decoded")
    if git apply "${args[@]}" --check "$3" 2>/dev/null; then
        git apply "${args[@]}" "$3"
    else
        git apply "${args[@]}" -R --check "$3"
    fi
}
upgrade() { python3 -I "$MODPATH/test/upgrade.py" "$decoded" 0x2b946f7e; }
if upgrade >"$WORK_DIR/red"; then ABORT "expected stock provider failures"; fi
grep -F '7 conflict checks, 1 rejection, 6 replay, 4 numeric checks, failures 13' "$WORK_DIR/red"
python3 -I "$MODPATH/test/check.py" "$stock" "$donor" "$file" before
source "$MODPATH/customize.sh"
python3 -I "$MODPATH/test/check.py" "$stock" "$donor" "$file" after
cp "$file" "$WORK_DIR/once"
source "$MODPATH/customize.sh"
cmp "$file" "$WORK_DIR/once"
upgrade
for fault in changed conflict; do
    cp "$donor" "$file"
    python3 -I "$MODPATH/test/check.py" "$stock" "$donor" "$file" "$fault"
    cp "$file" "$WORK_DIR/before"
    if (source "$MODPATH/customize.sh") >"$WORK_DIR/error" 2>&1; then
        echo "accepted $fault" >&2
        exit 1
    fi
    cmp "$file" "$WORK_DIR/before"
done
echo 'APN merge repeat and two failure controls passed'
