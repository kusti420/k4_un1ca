#!/usr/bin/env bash
# Host only. Supply qualified full signed partitions, the reviewed no-KSU Image, ROM build tools and private output dir.
set -euo pipefail
stock=$(realpath "${1:?signed input image directory}")
export K4_ROOTFREE_54_IMAGE=$(realpath "${2:?raw no-KSU Image}")
tools=$(realpath "${3:?ROM tools bin}")
result=$(realpath "${4:?private output directory}")
version=${5:?version of signed ROM}
k=$(cd "$(dirname "$0")/.." && pwd)
export SRC_DIR=$(cd "$k/../../../.." && pwd)
t=$(mktemp -d)
trap 'rm -rf "$t"' EXIT
export PATH="$tools:$PATH"
mkdir -p "$t/work/kernel" "$t/work/system/system/etc" "$t/fw/SM-A528B_BTU/kernel" "$t/tmp" "$t/bin"
# Fixtures should never flush file systems used by concurrent live builds.
printf '#!/bin/sh\nexec /usr/bin/sync -f "%s"\n' "$t" > "$t/bin/sync"
chmod 755 "$t/bin/sync"
export PATH="$t/bin:$PATH"
for p in boot vendor_boot dtbo; do cp "$stock/$p.img" "$t/work/kernel/$p.img"; done
ln -s "$stock/boot.img" "$t/fw/SM-A528B_BTU/kernel/boot.img"
export WORK_DIR="$t/work" TMP_DIR="$t/tmp" TARGET_CODENAME=a52sxq TARGET_FIRMWARE=SM-A528B/BTU/0 FW_DIR="$t/fw"
export TARGET_DISABLE_AVB_SIGNING=false TARGET_USE_DYNAMIC_PARTITIONS=true DEBUG=false ROM_IS_OFFICIAL=false
export TARGET_BOOT_PARTITION_SIZE=100663296 TARGET_VENDOR_BOOT_PARTITION_SIZE=100663296 TARGET_DTBO_PARTITION_SIZE=25165824
export KSEL_INSTALL_UTILS="$t/install-utils"
cat > "$KSEL_INSTALL_UTILS" <<'EOF'
SIGN_IMAGE_WITH_AVB() {
    # the default 6.12 images arrive unsigned, the stock ones must already carry a valid signature
    if ! avbtool info_image --image "$1" > /dev/null 2>&1; then
        local p s; p=$(basename "$1" .img); s="TARGET_${p^^}_PARTITION_SIZE"
        avbtool add_hash_footer --image "$1" --partition_name "$p" --partition_size "${!s}" \
            --key "$SRC_DIR/security/avb/testkey_rsa4096.pem" --algorithm SHA256_RSA4096 || return 1
    fi
    avbtool verify_image --image "$1" --key "$SRC_DIR/security/avb/testkey_rsa4096.pem" >/dev/null
}
GET_DEVICE_FROM_MOUNTPOINT() { printf '"/dev/block/bootdevice/by-name/%s"\n' "${1#/}"; }
EOF
# The default 6.12 images check the ROM's /data entry (lib.sh, ICE_RAW=1); a stand-in without hardware-wrapped keys.
mkdir -p "$t/work/vendor/etc"
echo '/dev/block/bootdevice/by-name/userdata /data f2fs noatime,nosuid,nodev latemount,wait,check,fileencryption=ice' > "$t/work/vendor/etc/fstab.qcom"
GET_PROP() { printf '%s\n' "$version"; }
LOG() { echo "$*"; }
LOGE() { echo "$*" >&2; }
ABORT() { echo "$*" >&2; exit 1; }
SET_METADATA() { :; }
EVAL() { eval "$1"; }
( set +u; source "$k/package.sh" )
pkg="$WORK_DIR/system/system/etc/kernels"
for p in kernel-5.4.zip kernel-5.4-rootfree.zip kernels.conf; do cp "$pkg/$p" "$result/$p"; done
# Invoke the normal installer-side generator with its existing environment and paths.
zipdir="$t/rom"
mkdir -p "$zipdir/META-INF/com/google/android"
for p in boot vendor_boot dtbo; do cp "$WORK_DIR/kernel/$p.img" "$zipdir/$p.img"; done
edify="$zipdir/META-INF/com/google/android/updater-script"
printf "fixture updater\n" > "${edify%/*}/update-binary"
{
    echo '# --- Start patching dynamic partitions ---'
    echo 'update_dynamic_partitions(...);'
    for p in dtbo vendor_boot boot; do printf 'package_extract_file("%s.img", "/dev/block/bootdevice/by-name/%s");\n' "$p" "$p"; done
    echo 'set_progress(1.000000);'
} > "$edify"
( set +u; TMP_DIR="$zipdir"; BUILD_INFO="version=$version"$'\nsuper_partition_size=10643046400'; source "$KSEL_INSTALL_UTILS"; source "$SRC_DIR/target/a52sxq/installer/customize.sh" )
if [[ ! -f "$k/aroma/disable" ]]; then
    cmp "$k/aroma/update-binary" "${edify%/*}/update-binary"
    printf "fixture updater\n" | cmp - "${edify%/*}/update-binary-k4"
fi
cp "$edify" "$result/updater-script"
python3 - "$edify" <<'PYTEST'
from pathlib import Path
import sys
s=Path(sys.argv[1]).read_text()
assert s.index('E3010') < s.index('"capacity", "/dev/block/by-name/super", "10643046400"') < s.index('"preflight"') < s.index('"prepare"') < s.index('update_dynamic_partitions(')
assert s.index('update_dynamic_partitions(') < s.index('"write"') < s.index('set_progress(')
mode = 'file_getprop("/tmp/k4-kernel-mode.prop", "mode") == "%s"'
legacy = 'assert(' + mode % 'legacy' + ');'
# The ROM's own images: skipped for both 5.4 modes and for a kept own kernel, written only in legacy mode.
for p in ('boot','dtbo','vendor_boot'):
    guard = ('if ' + mode % 'board54' + ' || ' + mode % 'rootfree' + ' then\n  "";\nelse\n'
             'if ' + mode % 'own' + ' then\n  "";\nelse\n  ' + legacy + '\n  package_extract_file("' + p + '.img",')
    assert s.count(guard) == 1, p
assert s.count(legacy) == 3
# After them: root-free writes its own package, board54 the rooted 5.4, everything else is the kernel selector's.
write = s.index('"write"')
branch = 'if ' + mode % 'rootfree' + ' then\n'
assert s.count('"write"') == 1 and s.rindex(branch, 0, write) > s.index('update_dynamic_partitions(')
assert s[s.rindex(branch, 0, write) + len(branch):write].count('\n') == 0
rest = s[write:].split('\nelse\n', 2)
assert len(rest) == 3 and '"write54"' in rest[1] and rest[1].startswith('if ' + mode % 'board54' + ' then\n')
assert rest[2].startswith('assert(' + mode % 'legacy' + ' || ' + mode % 'own' + ');\n# Kernel selector')
assert 'package_extract_file(' not in rest[0] + rest[1]
print('PASS normal ROM updater branches, preflight before super metadata and no rooted partition writes in protected branch')
PYTEST
python3 "$k/test/rootfree-fixture.py" "$stock" "$pkg" "$k" "$t"
