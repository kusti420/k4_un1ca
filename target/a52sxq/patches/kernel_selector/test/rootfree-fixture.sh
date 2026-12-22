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
export KSEL_INSTALL_UTILS="$t/install-utils"
cat > "$KSEL_INSTALL_UTILS" <<'EOF'
SIGN_IMAGE_WITH_AVB() { avbtool verify_image --image "$1" --key "$SRC_DIR/security/avb/testkey_rsa4096.pem" >/dev/null; }
GET_DEVICE_FROM_MOUNTPOINT() { printf '"/dev/block/bootdevice/by-name/%s"\n' "${1#/}"; }
EOF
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
for p in boot vendor_boot dtbo; do cp "$stock/$p.img" "$zipdir/$p.img"; done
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
assert s.count('Using verified root-free package for ') == 3 and '"write"' in s
legacy = 'assert(file_getprop("/tmp/k4-kernel-mode.prop", "mode") == "legacy");'
assert s.count(legacy) == 4 and 'else\n  ' + legacy + '\n# Kernel selector' in s
for p in ('boot','dtbo','vendor_boot'):
    assert f'else\n  {legacy}\n  package_extract_file("{p}.img",' in s
print('PASS normal ROM updater branches, preflight before super metadata and no rooted partition writes in protected branch')
PYTEST
python3 "$k/test/rootfree-fixture.py" "$stock" "$pkg" "$k" "$t"
