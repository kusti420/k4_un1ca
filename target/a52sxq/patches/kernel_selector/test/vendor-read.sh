#!/usr/bin/env bash
# A partial vendor command line cannot establish the installed variant.
set -eu
k=$(realpath "$(dirname "$0")/..")
r=$(mktemp -d)
trap 'rm -rf "$r"' EXIT
cd "$r"
export K4_KEEP_TESTMODE=1 K4_KEEP_TEST_ROOT=$r
mkdir -p tmp dev/block/by-name data/ota_package
printf '\001' >dev/block/by-name/param
echo 'Linux version 5.4.302-test (builder)' >boot
cp "$k/kernels.conf" manifest
printf '\n[5.4-rootfree]\nenabled=1\npackage=test.zip\nsha256=test\n' >>manifest
cat >dd <<'SH'
#!/bin/sh
case "$*" in
    *vendor_boot*skip=28*) if [ "$FAULT" = io ]; then /usr/bin/dd "$@"; exit 1; fi;;
esac
exec /usr/bin/dd "$@"
SH
chmod +x dd
export PATH="$r:$PATH" FAULT
fail=0
for version in 3 4; do
    for FAULT in short io normal; do
        printf "VNDRBOOT\\00$version" >vendor_boot
        truncate -s 28 vendor_boot
        printf 'androidboot.a52sxq.rootfree=1' >>vendor_boot
        if [ "$FAULT" != short ]; then truncate -s 4096 vendor_boot; fi
        rc=0
        sh "$k/twrp/keep-kernel.sh" preflight "$r/manifest" /boot /vendor_boot || rc=$?
        echo "v$version $FAULT rc=$rc"
        if [ "$FAULT" = normal ]; then
            [ "$rc" = 0 ] && grep -qx mode=rootfree tmp/k4-kernel-mode.prop || fail=1
        else
            { [ "$rc" = 0 ] && ! grep -q "^kernel=." tmp/k4-keep-kernel.ident 2>/dev/null && [ -s tmp/k4-kernel-mode.prop ]; } || fail=1
        fi
    done
done
exit "$fail"
