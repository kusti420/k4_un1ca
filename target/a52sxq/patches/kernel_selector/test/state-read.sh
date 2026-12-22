#!/usr/bin/env bash
# Reject partial reads before choosing a kernel, then retry with intact records.
set -eu
k=$(realpath "$(dirname "$0")/..")
r=$(mktemp -d)
trap 'rm -rf "$r"' EXIT
cd "$r"
export K4_KEEP_TESTMODE=1 K4_KEEP_TEST_ROOT=$r
mkdir -p tmp dev/block/by-name data/ota_package
printf '\001' >dev/block/by-name/param
echo 'Linux version 5.4.302-test (builder)' >boot
echo vb >vendor_boot
state=data/ota_package/kernel-switch.state
ident=tmp/k4-keep-kernel.ident
prop=tmp/k4-keep-kernel.prop
sed -e "/^default=/d" -e "/^\[6.12-susfs\]/a package=test.zip\nsha256=test" "$k/kernels.conf" >manifest
export PATH="$r:$PATH"
cat >sed <<'SH'
#!/bin/sh
case "$*" in
    *"$FAULT="*"$INPUT") printf '%s\n' "$PARTIAL"; exit 1;;
esac
exec /usr/bin/sed "$@"
SH
chmod +x sed
fail=0
check() {
    expected=$1
    shift
    echo result=kept >"$prop"
    rc=0
    sh "$k/twrp/keep-kernel.sh" "$1" "$r/manifest" "${@:2}" || rc=$?
    echo "$INPUT $FAULT $1 expected=$expected actual=$rc"
    [ "$rc" = "$expected" ] || fail=1
    if [ "$expected" = 2 ] && [ "$1" != preflight ]; then
        grep -qx result=failed "$prop" || fail=1
        grep -qx state=unknown "$prop" || fail=1
    fi
}
export INPUT=$state PARTIAL=6.12 FAULT
for FAULT in pending selected; do
    printf '%s=6.12\n%s=6.12-susfs\n' "$FAULT" "$FAULT" >original
    cp original "$state"
    check 0 preflight /boot /vendor_boot
    check 2 probe test
    check 2 install 6.12-susfs test
    cmp original "$state" || fail=1
done
FAULT=off
check 0 probe test
grep -qx keep=6.12-susfs "$prop"
printf 'pending=6.12\npending=\nselected=6.12-susfs\n' >"$state"
check 0 probe test
grep -qx keep=6.12-susfs "$prop"
printf "\n[5.4-rootfree]\nenabled=1\npackage=rootfree.zip\nsha256=test\n" >>manifest
printf "selected=6.12\nselected= 5.4-rootfree \r\n" >"$state"
FAULT=selected
check 0 preflight /boot /vendor_boot
FAULT=off
check 0 preflight /boot /vendor_boot
grep -qx mode=rootfree tmp/k4-kernel-mode.prop
rm "$state"
INPUT=$ident
printf 'kind=exact\nkernel=6.12-susfs\n' >"$ident"
FAULT=kernel
check 2 probe test
FAULT=kind PARTIAL=exact
check 2 probe test
FAULT=off
check 0 probe test
grep -qx keep=6.12-susfs "$prop"
exit "$fail"
