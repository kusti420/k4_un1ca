#!/usr/bin/env bash
set -eu
k=$(realpath "$(dirname "$0")/..")
r=$(mktemp -d)
trap 'rm -rf "$r"' EXIT
export K4_KEEP_TESTMODE=1 K4_KEEP_TEST_ROOT=$r PATH=$r:$PATH
mkdir -p "$r"/{tmp,proc,dev/block/by-name,cache/recovery,data/ota_package,data/system}
printf '#!/bin/sh\n[ "$1" = ro.boot.revision ] && echo "$REV"\n' >"$r/getprop"
chmod +x "$r/getprop"
printf '\001' > "$r/dev/block/by-name/param"
echo 'Linux version 5.4.302 (builder)' > "$r/boot"
echo vb > "$r/vendor_boot"
sed '/^\[/a package=test.zip\nsha256=x' "$k/kernels.conf" > "$r/conf"
printf '\n[5.4-rootfree]\nenabled=1\npackage=r.zip\nsha256=r\n' >> "$r/conf"
cat "$k/twrp/board.sh" "$k/twrp/keep-kernel.sh" > "$r/keep"
check() {
    export REV=$1
    echo "pending=${3:-6.12}" > "$r/data/ota_package/kernel-switch.state"
    echo 6.12-susfs > "$r/tmp/k4-kernel-choice"
    rm -f "$r/tmp/k4-kernel-mode.prop"
    sh "$r/keep" preflight "$r/conf" /boot /vendor_boot > "$r/out" 2>&1 || { cat "$r/out"; exit 1; }
    grep -qx "mode=$2" "$r/tmp/k4-kernel-mode.prop" || { echo "unexpected mode for '$REV' expected $2"; cat "$r/tmp/k4-kernel-mode.prop"; exit 1; }
}
for rev in 0 1 00 01 0x01; do check "$rev" board54; done
check 1 rootfree 5.4-rootfree
for rev in 2 3 4 10 0x10 '' '?' 1a; do check "$rev" legacy; done
echo 'androidboot.revision = "1"' > "$r/proc/bootconfig"
check '' board54
for value in '"0x01"' 0X00; do
    echo "androidboot.revision = $value" > "$r/proc/bootconfig"
    check '' board54
done
for value in '"1' '0"' '"0x10"' -1; do
    echo "androidboot.revision = $value" > "$r/proc/bootconfig"
    check '' legacy
done
rm "$r/proc/bootconfig"
echo 'foo androidboot.revision=0 bar' > "$r/proc/cmdline"
check '' board54
check 3 legacy
export REV=1
sh "$r/keep" menu-plan "$r/conf" /boot /vendor_boot
grep -qx 'options=' "$r/tmp/k4-kernel-menu.plan"
sed -i '/^\[5.4\]$/,/^\[/s/^enabled=1/enabled=0/' "$r/conf"
if sh "$r/keep" preflight "$r/conf" /boot /vendor_boot; then exit 1; fi
echo 'Board preflight, menu, protected mode and missing 5.4 checks passed'

# Cross the packaged revision guard with the updater's keep-own contract.
rm -f "$r/proc/cmdline"
mkdir -p "$r/metadata/apex/images"
echo active > "$r/metadata/apex/images/active"
export K4_KEEP_TEST_UPDATER=$r/updater-script
echo 'if file_getprop("/tmp/k4-kernel-mode.prop", "mode") == "own" then' > "$K4_KEEP_TEST_UPDATER"
sed '/^\[/a package=test.zip\nsha256=x' "$k/kernels.conf" > "$r/plain"
cp "$r/plain" "$r/gated"
echo '# Tethering 371021120 (factory)' >> "$r/gated"
fail=0 total=0
cross() {
    local expected=$1 rc=0 mode
    total=$((total+1))
    rm -f "$r/tmp/k4-kernel-mode.prop"
    sh "$r/keep" preflight "$r/$policy" /boot /vendor_boot > "$r/out" 2>&1 || rc=$?
    mode=$(sed -n 's/^mode=//p' "$r/tmp/k4-kernel-mode.prop" 2>/dev/null || :)
    if [ "$rc/$mode" != "$expected" ]; then
        echo "rev=$REV $policy $scenario expected $expected got $rc/$mode"
        fail=$((fail+1))
    elif [ "$mode" = own ]; then
        sh "$r/keep" probe "$r/$policy" 9.3.999 >> "$r/out" 2>&1
        grep -qx 'state=own' "$r/tmp/k4-keep-kernel.prop"
        grep -qx 'keep=' "$r/tmp/k4-keep-kernel.prop"
    fi
}
state=$r/data/ota_package/kernel-switch.state
for REV in 00 01 02 ''; do
    for policy in plain gated; do
        echo 'Linux version 6.13.7-custom (builder)' > "$r/boot"
        rm -f "$r/tmp/k4-kernel-choice"
        : > "$state"
        scenario=custom
        cross 0/own
        echo selected=6.12 > "$state"
        scenario=stale
        cross 0/own
        case "$REV" in 00|01|02) ;; *) continue;; esac
        expected=0/board54
        if [ "$policy" = gated ]; then expected=2/; fi
        # r02 is the first board our 6.12 overlay supports: a pending 6.12 must still be installed there.
        if [ "$REV" = 02 ]; then expected=0/legacy; fi
        echo pending=6.12-susfs > "$state"
        scenario=pending
        cross "$expected"
        : > "$state"
        echo 6.12 > "$r/tmp/k4-kernel-choice"
        scenario=frontend
        cross "$expected"
        rm -f "$r/tmp/k4-kernel-choice"
        printf 'Linux version 6.12.81-4k (builder)\nandroidboot.a52sxq.k612vb=1\n' > "$r/boot"
        scenario=shipped
        cross "$expected"
    done
done
echo "Board ownership $fail/$total failed"
[ "$fail" = 0 ]
