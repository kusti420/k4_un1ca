#!/usr/bin/env bash
# Run only recovery's space check with real staged package sizes and hashes.
set -eu
script="$(dirname "$0")/../twrp/keep-kernel.sh"
source <(sed -n '/^sha() /,/^}/p; /^matches_sha() /,/^}/p; /^re_id() /p; /^cget() /,/^}/p' "$script")
check=$(sed -n '/^S_PKG=$(stat/,/^\[ "\$have" -ge "\$need" \]/p' "$script")
test -n "$check"
OTA=$(mktemp -d)
trap 'rm -rf "$OTA"' EXIT
STAGE=$OTA
MP_ETC=$1
CONF="$1/kernels.conf"
ID=6.12-susfs
DEF=5.4
ZIP="$OTA/kernel-$ID.zip"
RESTORE="$OTA/kernel-$DEF-restore.zip"
PKG=$(cget "$ID" package)
DEF_PKG=$(cget "$DEF" package)
PKG_SHA=$(cget "$ID" sha256)
DEF_SHA=$(cget "$DEF" sha256)
test -n "$PKG_SHA" && test -n "$DEF_SHA" || exit 1
cp "$1/kernel-$ID.zip" "$ZIP"
cp "$1/kernel-$DEF.zip" "$RESTORE"
avail_kb() {
    # Charge each interrupted copy for the blocks it still occupies.
    local remaining=$free part
    for part in "$RESTORE.part" "$ZIP.part"; do
        if [[ -f $part ]]; then
            remaining=$((remaining - $(stat -c %b "$part") / 2))
        fi
    done
    if [[ ${charge_zip:-0} == 1 && -f $ZIP ]]; then
        remaining=$((remaining - $(stat -c %b "$ZIP") / 2))
    fi
    echo "$remaining"
}
source <(sed -n '/^fail() {/,/^}/p' "$script")
ui_print() { :; }
state_put() { :; }
prop_put() { :; }
finish() { :; }
ROM=test
expect() {
    free=$1
    result=reject
    if (eval "$check"); then result=accept; fi
    echo "$3 expected=$2 actual=$result"
    test "$result" = "$2"
}
expect 16384 accept verified-pair
expect 16383 reject reserve
cmp "$1/kernel-$ID.zip" "$ZIP"
printf unrelated > "$OTA/unrelated.part"
printf interrupted > "$RESTORE.part"
printf interrupted > "$ZIP.part"
expect 16384 accept interrupted-copies
test ! -e "$RESTORE.part" && test ! -e "$ZIP.part" || exit 1
test "$(cat "$OTA/unrelated.part")" = unrelated
cmp "$1/kernel-$ID.zip" "$ZIP"
cmp "$1/kernel-$DEF.zip" "$RESTORE"
STAGE=$OTA/locked
mkdir "$STAGE"
printf preserved > "$RESTORE.part"
expect 131072 accept locked-data
test "$(cat "$RESTORE.part")" = preserved
unlink "$RESTORE.part"
STAGE=$OTA
mv "$RESTORE" "$RESTORE.saved"
restore_kb=$((($(stat -c %s "$RESTORE.saved") + 1023) / 1024))
expect "$((16384 + restore_kb))" accept selected-only
expect "$((16383 + restore_kb))" reject short-restore
cmp "$1/kernel-$ID.zip" "$ZIP"
mv "$RESTORE.saved" "$RESTORE"
# Previous build's cached selection is the only obstacle to fitting its replacement.
printf stale >> "$ZIP"
charge_zip=1
saved_sha=$PKG_SHA
PKG_SHA=invalid
expect 16384 reject bad-replacement
test -f "$ZIP"
PKG_SHA=$saved_sha
expect "$((16384 + ($(stat -c %s "$1/kernel-$ID.zip") + 1023) / 1024))" accept stale-reclaim
charge_zip=0
cmp "$1/kernel-$DEF.zip" "$RESTORE"
printf stale > "$ZIP"
expect 16384 reject stale
test ! -e "$ZIP"
ln -s "$1/kernel-$ID.zip" "$ZIP"
expect 16384 reject symlink
unlink "$ZIP"
expect 16384 reject missing
expect "$((16384 + ($(stat -c %s "$1/kernel-$ID.zip") + 1023) / 1024))" accept exact
# A stale size in the manifest must not consume the safety reserve.
sed 's/^size=.*/size=1/' "$CONF" >"$OTA/short.conf"
CONF=$OTA/short.conf
expect 16385 reject understated-selected
unlink "$RESTORE"
expect 16386 reject understated-pair
PKG=missing.zip
expect 131072 reject unreadable-selected
