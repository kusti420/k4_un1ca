#!/usr/bin/env bash
# A partial manifest must never change installed kernel identification (nor stop the install: owner 2026-12-19).
set -eu
k=$(realpath "$(dirname "$0")/..")
r=$(mktemp -d)
trap 'rm -rf "$r"' EXIT
cd "$r"
export K4_KEEP_TESTMODE=1 K4_KEEP_TEST_ROOT=$r
mkdir -p tmp dev/block/by-name data/ota_package
printf '\001' >dev/block/by-name/param
echo 'Linux version 6.12.81-test (builder)' >boot
echo 'androidboot.a52sxq.k612vb=1 androidboot.a52sxq.susfs=1' >vendor_boot
cat >sed <<'SH'
#!/bin/sh
case "$FAULT:$*" in
    enabled:*enabled=*kernels.conf|package:*package=*kernels.conf|digest:*^sha256=*kernels.conf) exit 1;;
    ids:*'/\1/p '*'kernels.conf') echo 6.12; exit 1;;
    family:*'uname='*'kernels.conf'|marker:*'marker='*'kernels.conf'|exclude:*'marker_absent='*'kernels.conf'|default:*'default='*'kernels.conf') exit 1;;
esac
exec /usr/bin/sed "$@"
SH
chmod +x sed
export PATH="$r:$PATH" FAULT
fail=0
for FAULT in ids family marker exclude default retry; do
    rc=0
    sh "$k/twrp/keep-kernel.sh" preflight "$k/kernels.conf" /boot /vendor_boot || rc=$?
    ident=tmp/k4-keep-kernel.ident
    echo "$FAULT rc=$rc $(head -1 "$ident" 2>/dev/null || true) mode=$(cat tmp/k4-kernel-mode.prop 2>/dev/null) chosen=$(cat tmp/k4-kernel-chosen 2>/dev/null) $(grep "^kernel=" $ident 2>/dev/null)"
    if [ "$FAULT" = retry ]; then
        [ "$rc" = 0 ] && grep -qx kernel=6.12-susfs "$ident" || fail=1
    else
        # no identity from a partial manifest; the install goes on (owner 2026-12-19) with the ROM's images
        [ "$rc" = 0 ] && ! grep -q '^kernel=.' "$ident" 2>/dev/null && grep -qx mode=legacy tmp/k4-kernel-mode.prop || fail=1
    fi
done
FAULT=default
echo selected=6.12-susfs >data/ota_package/kernel-switch.state
rc=0
sh "$k/twrp/keep-kernel.sh" probe "$k/kernels.conf" test || rc=$?
echo "probe rc=$rc"
[ "$rc" = 2 ] && grep -qx result=failed tmp/k4-keep-kernel.prop || fail=1
[ "$(cat data/ota_package/kernel-switch.state)" = selected=6.12-susfs ] || fail=1
for id in 6.12-susfs 5.4-rootfree; do
    printf '[%s]\nenabled=1\npackage=test.zip\nsha256=test\n' "$id" >>kernels.conf
done
state=data/ota_package/kernel-switch.state
for FAULT in enabled package digest retry; do
    echo selected=6.12-susfs >"$state"
    rc=0
    sh "$k/twrp/keep-kernel.sh" probe "$r/kernels.conf" test || rc=$?
    echo "$FAULT probe rc=$rc $(tail -1 "$state")"
    if [ "$FAULT" = retry ]; then
        [ "$rc" = 0 ] && grep -qx keep=6.12-susfs tmp/k4-keep-kernel.prop || fail=1
    else
        [ "$rc" = 2 ] && grep -qx state=unknown tmp/k4-keep-kernel.prop || fail=1
    fi
    [ "$(cat "$state")" = selected=6.12-susfs ] || fail=1
    echo selected=5.4-rootfree >"$state"
    rc=0
    sh "$k/twrp/keep-kernel.sh" preflight "$r/kernels.conf" /boot /vendor_boot || rc=$?
    echo "$FAULT protected rc=$rc mode=$(cat tmp/k4-kernel-mode.prop 2>/dev/null) chosen=$(cat tmp/k4-kernel-chosen 2>/dev/null)"
    if [ "$FAULT" = retry ]; then
        [ "$rc" = 0 ] && grep -qx mode=rootfree tmp/k4-kernel-mode.prop || fail=1
    else
        # root-free cannot be verified from a partial manifest: not root-free, the install goes on
        [ "$rc" = 0 ] && grep -qx mode=legacy tmp/k4-kernel-mode.prop || fail=1
    fi
done
exit "$fail"
