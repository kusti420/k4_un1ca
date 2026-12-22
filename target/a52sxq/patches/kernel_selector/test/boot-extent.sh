#!/usr/bin/env bash
# A surviving banner in a short boot image cannot establish kernel identity; the install still goes on.
set -eu
k=$(realpath "$(dirname "$0")/..")
r=$(mktemp -d)
trap 'rm -rf "$r"' EXIT
cd "$r"
export K4_KEEP_TESTMODE=1 K4_KEEP_TEST_ROOT=$r
# the ROM zip's updater-script skips its image writes under mode=own (as every zip with this keep-kernel.sh does)
printf 'if file_getprop("/tmp/k4-kernel-mode.prop", "mode") == "own" then\n' > "$r/updater-script"
export K4_KEEP_TEST_UPDATER=$r/updater-script
mkdir -p tmp dev/block/by-name data/ota_package
printf '\001' >dev/block/by-name/param
echo 'androidboot.a52sxq.k612vb=1 androidboot.a52sxq.susfs=1' >vendor_boot
fail=0
for version in 0 1 2 3 4 5; do
    for mode in exact short; do
        python3 - "$version" "$mode" <<'PY'
import pathlib, struct, sys
v = int(sys.argv[1])
page = 2048 if v < 3 else 4096
header = bytearray(page)
kernel = b'Linux version 6.12.81-test (builder)\n'
struct.pack_into('<8sI24xII', header, 0, b'ANDROID!', len(kernel), page if v < 3 else 0, v)
pathlib.Path('boot').write_bytes(header + (kernel if sys.argv[2] == 'exact' else kernel[:-1]))
PY
        rc=0
        sh "$k/twrp/keep-kernel.sh" preflight "$k/kernels.conf" /boot /vendor_boot || rc=$?
        ident=tmp/k4-keep-kernel.ident
        echo "v$version $mode rc=$rc $(head -1 "$ident" 2>/dev/null || true)"
        if [ "$mode" = exact ] && [ "$version" -le 4 ]; then
            [ "$rc" = 0 ] && grep -qx kernel=6.12-susfs "$ident" || fail=1
        else
            # no identity from a short image; the install goes on (owner 2026-12-19) and leaves that image alone
            [ "$rc" = 0 ] && ! grep -q '^kernel=.' "$ident" 2>/dev/null && grep -qx mode=own tmp/k4-kernel-mode.prop || fail=1
        fi
    done
done
exit "$fail"
