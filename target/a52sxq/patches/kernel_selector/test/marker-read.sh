#!/usr/bin/env bash
# Both 6.12 variants have the same release. Failed marker scans must stop preflight. (owner 2026-12-19: preflight then goes on with the fallback, exit 0, no identity)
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
cat >grep <<'SH'
#!/bin/sh
case "$FAULT:$*" in
    banner:*"Linux version "*) echo "Linux version 5.4.0"; exit 2;;
    family:"-q -x -E -- "*) exit 2;;
    scan:"-a -o -E androidboot"*|lookup:*"/ident.marks"|required:*"k612vb=1 "*"/ident.marks") exit 2;;
esac
exec /usr/bin/grep "$@"
SH
cat >head <<'SH'
#!/bin/sh
case "$FAULT:$*" in
    magic_io:"-c 8 $PWD/boot") exit 1;;
    magic_partial:"-c 8 $PWD/boot") /usr/bin/head "$@"; exit 1;;
    magic_vendor:"-c 8 $PWD/vendor_boot")
        if [ -e interrupted ]; then exit 1; fi
        touch interrupted;;
    vendor_io:"-c $vendor_size $PWD/vendor_boot") exit 1;;
    partial_io:"-c $vendor_size $PWD/vendor_boot") /usr/bin/head "$@"; exit 1;;
    release_io:"-c $boot_size $PWD/boot") exit 1;;
    release_partial:"-c $boot_size $PWD/boot")
        if [ ! -e interrupted ]; then
            touch interrupted
            /usr/bin/head "$@"
            exit 1
        fi;;
    boot_io:"-c $boot_size $PWD/boot")
        if [ -e "scanned-$boot_size" ]; then exit 1; fi
        touch "scanned-$boot_size";;
esac
exec /usr/bin/head "$@"
SH
export vendor_size=$(stat -c %s vendor_boot) boot_size=$(stat -c %s boot)
cat >od <<'SH'
#!/bin/sh
case "$FAULT:$*" in
    field_*:*" -j ${FAULT#field_} -N 4 "*) /usr/bin/od "$@"; exit 1;;
    truncated:*" -j 2100 -N 4 "*) echo "0 16"; exit 0;;
    dtb_io:*" -j 2100 -N 4 "*) exit 1;;
esac
exec /usr/bin/od "$@"
SH
chmod +x grep head od
export PATH="$r:$PATH" FAULT
fail=0
for FAULT in banner family scan lookup vendor_io partial_io boot_io release_io release_partial retry required plain; do
    if [ "$FAULT" = required ]; then echo vb >vendor_boot; fi
    [ ! -e interrupted ] || unlink interrupted
    rc=0
    sh "$k/twrp/keep-kernel.sh" preflight "$k/kernels.conf" /boot /vendor_boot || rc=$?
    ident=tmp/k4-keep-kernel.ident
    echo "$FAULT rc=$rc $(head -1 "$ident" 2>/dev/null || true)"
    case "$FAULT" in
        banner|family|scan|lookup|vendor_io|partial_io|boot_io|release_io|release_partial|required) { [ "$rc" = 0 ] && ! grep -q "^kernel=." "$ident" 2>/dev/null && [ -s tmp/k4-kernel-mode.prop ]; } || fail=1;;
        retry) [ "$rc" = 0 ] && grep -qx kernel=6.12-susfs "$ident" || fail=1;;
        plain) # no marker either way: 6.12 + SUSFS (owner 2026-12-19)
        [ "$rc" = 0 ] && grep -qx kernel=6.12-susfs "$ident" || fail=1;;
    esac
done

# Exercise the header-bounded reads and DTB markers on v3/v4.
cp boot banner
for version in 3 4; do
    python3 - "$version" <<'IMAGES'
import pathlib, struct, sys
version = int(sys.argv[1])
banner = pathlib.Path('banner').read_bytes() + bytes(262144) + b'Linux version 5.4.0 (later)'
boot = bytearray(4096)
struct.pack_into('<8sI28xI', boot, 0, b'ANDROID!', len(banner), version)
pathlib.Path('boot').write_bytes(boot + banner)
vendor = bytearray(8192)
struct.pack_into('<8sII', vendor, 0, b'VNDRBOOT', version, 4096)
struct.pack_into('<II', vendor, 2096, 2112 if version == 3 else 2128, 4096)
markers = b'androidboot.a52sxq.k612vb=1 androidboot.a52sxq.susfs=1'
vendor[4096:4096+len(markers)] = markers
pathlib.Path('vendor_boot').write_bytes(vendor)
IMAGES
    unlink "scanned-$boot_size"
    vendor_size=8192
    boot_size=$(stat -c %s boot)
    fields=(8 12 24 40 2096 2100)
    if [ "$version" = 4 ]; then fields+=(2112 2124); fi
    for FAULT in magic_io magic_partial magic_vendor vendor_io partial_io boot_io release_io release_partial dtb_io truncated "${fields[@]/#/field_}" retry; do
        [ ! -e interrupted ] || unlink interrupted
        rc=0
        sh "$k/twrp/keep-kernel.sh" preflight "$k/kernels.conf" /boot /vendor_boot || rc=$?
        echo "v$version $FAULT rc=$rc"
        if [ "$FAULT" = retry ]; then
            [ "$rc" = 0 ] && grep -qx kernel=6.12-susfs "$ident" || fail=1
        else
            { [ "$rc" = 0 ] && ! grep -q "^kernel=." "$ident" 2>/dev/null && [ -s tmp/k4-kernel-mode.prop ]; } || fail=1
        fi
    done
    # Keep the first marker but cut off the second in a short DTB.
    # A missing marker after early EOF must not select the plain variant.
    FAULT=clean
    cp vendor_boot vendor.full
    truncate -s $((4096 + 28)) vendor_boot
    rc=0
    sh "$k/twrp/keep-kernel.sh" preflight "$k/kernels.conf" /boot /vendor_boot || rc=$?
    if [ "$rc" != 0 ] || grep -q "^kernel=." "$ident" 2>/dev/null || [ ! -s tmp/k4-kernel-mode.prop ]; then
        echo "FAIL v$version short DTB rc=$rc $(head -1 "$ident" 2>/dev/null || true)"
        fail=1
    fi
    mv vendor.full vendor_boot
    # The only banner is stale, beyond the declared kernel.
    python3 - <<'STALE'
import pathlib, struct
boot = bytearray(4096 + 64)
struct.pack_into('<8sI28xI', boot, 0, b'ANDROID!', 64, pathlib.Path('boot').read_bytes()[40])
pathlib.Path('boot').write_bytes(boot + b'Linux version 6.12.81-test (stale)')
STALE
    for FAULT in clean magic_io; do
        rc=0
        sh "$k/twrp/keep-kernel.sh" preflight "$k/kernels.conf" /boot /vendor_boot || rc=$?
        echo "v$version stale $FAULT rc=$rc $(head -1 "$ident" 2>/dev/null || true)"
        if [ "$FAULT" = clean ]; then
            [ "$rc" = 0 ] && grep -qx kind=unreadable "$ident" || fail=1
        else
            { [ "$rc" = 0 ] && ! grep -q "^kernel=." "$ident" 2>/dev/null && [ -s tmp/k4-kernel-mode.prop ]; } || fail=1
        fi
    done
done
FAULT=clean
echo 'readable image without a release' >boot
rc=0
sh "$k/twrp/keep-kernel.sh" preflight "$k/kernels.conf" /boot /vendor_boot || rc=$?
echo "no_banner rc=$rc"
[ "$rc" = 0 ] && grep -qx kind=unreadable "$ident" || fail=1
cp banner boot
echo vb >vendor_boot

# A successful hash of a failed read must never establish exact identity.
size=$(stat -c %s boot)
digest=$(sha256sum boot)
sed "/^\[5\.4\]$/a default=1\nboot_size=$size\nboot_sha256=${digest%% *}" "$k/kernels.conf" >manifest
cat >head <<'SH'
#!/bin/sh
if [ "$*" = "-c $size $PWD/boot" ] && [ "$FAULT" = read ]; then
    /usr/bin/head "$@"
    exit 1
fi
exec /usr/bin/head "$@"
SH
cat >sha256sum <<'SH'
#!/bin/sh
case "$FAULT" in short) cat >/dev/null; echo abc; exit 0;; invalid) cat >/dev/null; printf "%063dZ\n" 0; exit 0;; esac
/usr/bin/sha256sum "$@" || exit 1
[ "$FAULT" != hash ]
SH
chmod +x head sha256sum
export size
for FAULT in exact read hash short invalid mismatch; do
    if [ "$FAULT" = mismatch ]; then sed -i 's/test/diff/' boot; fi
    rc=0
    sh "$k/twrp/keep-kernel.sh" preflight manifest /boot /vendor_boot || rc=$?
    echo "$FAULT rc=$rc $(grep '^kind=' "$ident" 2>/dev/null || true)"
    case "$FAULT" in
        read|hash|short|invalid) { [ "$rc" = 0 ] && ! grep -q "^kernel=." "$ident" 2>/dev/null && [ -s tmp/k4-kernel-mode.prop ]; } || fail=1;;
        exact|mismatch) [ "$rc" = 0 ] && grep -qx "kind=$([ "$FAULT" = exact ] && echo exact || echo family)" "$ident" || fail=1;;
    esac
done

# A raw image's AVB footer excludes an old release in the partition padding.
python3 - <<'IMAGE'
import pathlib, struct
body = b'unknown image'
stale = b' Linux version 6.12.81-test (stale)'
footer = struct.pack('>4sIIQ44x', b'AVBf', 1, 0, len(body))
pathlib.Path('boot').write_bytes(body + stale + footer)
IMAGE
cat >tail <<'SH'
#!/bin/sh
case "$FAULT:$*" in
    footer_io:"-c 64 $PWD/boot") exit 1;;
    footer_partial:"-c 64 $PWD/boot") /usr/bin/tail "$@"; exit 1;;
    footer_short:"-c 64 $PWD/boot") /usr/bin/tail -c 10 "$PWD/boot"; exit 0;;
esac
exec /usr/bin/tail "$@"
SH
cat >wc <<'SH'
#!/bin/sh
if [ "$FAULT" = size_io ]; then /usr/bin/wc "$@"; exit 1; fi
exec /usr/bin/wc "$@"
SH
chmod +x tail wc
cp boot padded
for FAULT in footer_io footer_partial footer_short size_io zero oversized overflow footer_clean; do
    cp padded boot
    case "$FAULT" in
        zero|oversized|overflow)
            python3 - "$FAULT" <<'FIELD'
import pathlib, struct, sys
p = pathlib.Path('boot')
data = bytearray(p.read_bytes())
size = {'zero': 0, 'oversized': len(data), 'overflow': 2**32 + 13}[sys.argv[1]]
struct.pack_into('>Q', data, len(data) - 52, size)
p.write_bytes(data)
FIELD
            ;;
    esac
    rc=0
    sh "$k/twrp/keep-kernel.sh" preflight "$k/kernels.conf" /boot /vendor_boot || rc=$?
    echo "$FAULT rc=$rc $(head -1 "$ident" 2>/dev/null || true)"
    if [ "$FAULT" = footer_clean ]; then
        [ "$rc" = 0 ] && grep -qx kind=unreadable "$ident" || fail=1
    else
        { [ "$rc" = 0 ] && ! grep -q "^kernel=." "$ident" 2>/dev/null && [ -s tmp/k4-kernel-mode.prop ]; } || fail=1
    fi
done
exit "$fail"
