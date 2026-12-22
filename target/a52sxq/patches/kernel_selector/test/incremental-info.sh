#!/usr/bin/env bash
# Exercise incremental Edify generation and target customization without building a delta.
set -e
SRC_DIR=$(realpath "$(dirname "$0")/../../../../..")
out=$(realpath "$1")
WORK_DIR="$out/target/a52sxq/work_dir"
builder=$SRC_DIR/scripts/internal/build_incremental_ota_zip.sh
root=$(mktemp -d)
trap 'rm -rf "$root"' EXIT
TMP_DIR=$root/zip
mkdir -p "$TMP_DIR/META-INF/com/google/android"
# customize.sh wraps the updater for the AROMA page, so the builder must copy it first.
# Run the builder's own line: the test has to fail if that line goes away or moves.
copy_updater=$(grep -nF '"$TMP_DIR/META-INF/com/google/android/update-binary"' "$builder" || true)
customize_at=$(grep -n '^if .*installer/customize.sh' "$builder" | cut -d: -f1)
if [[ -z "$copy_updater" || "$copy_updater" == *$'\n'* || "${copy_updater%%:*}" -ge "$customize_at" ]]; then
    echo "expected one copy of update-binary before customize.sh in $builder" >&2
    exit 1
fi
source <(echo "${copy_updater#*:}")
for name in boot vendor_boot dtbo; do ln -s "$WORK_DIR/kernel/$name.img" "$TMP_DIR/$name.img"; done
SOURCE_BUILD_INFO=$(unzip -p "$2" build_info.txt)
TARGET_BUILD_INFO=$(unzip -p "$3" build_info.txt)
TARGET_CODENAME=a52sxq
TARGET_USE_DYNAMIC_PARTITIONS=true
declare -A FULL_TRANSFER=()
source <(grep -E '^(PARTITIONS_LIST|KERNEL_BINS)=' "$SRC_DIR/scripts/utils/install_utils.sh")
source <(sed -n '/^GENERATE_UPDATER_SCRIPT()/,/^}/p' "$builder")
PRINT_ASSERTIONS() { :; }
PRINT_HEADER() { :; }
source <(sed -n '/^CALCULATE_MIN_CACHE_SIZE()/,/^}/p' "$builder")
if [[ "$4" == shrink || "$4" == grow || "$4" == same ]]; then
    printf '4\n2048\n0\n1024\n' > "$TMP_DIR/vendor.transfer.list"
    printf '2,0,1' > "$TMP_DIR/vendor.touched_src_ranges"
    printf '%040d' 0 > "$TMP_DIR/vendor.touched_src_sha1"
    printf '4194304' > "$TMP_DIR/vendor.max_stashed_size"
    old=4194304
    if [[ "$4" == shrink ]]; then old=12582912; fi
    printf '# %s partition vendor from %s to 8388608\nresize vendor 8388608\n' "${4^}" "$old" > "$TMP_DIR/dynamic_partitions_op_list"
fi
source <(sed -n '/^GET_DEVICE_FROM_MOUNTPOINT()/,/^}/p' "$SRC_DIR/scripts/utils/install_utils.sh")
source <(sed -n '/^IS_VALID_PARTITION_NAME()/,/^}/p; /^_CHECK_NON_EMPTY_PARAM()/,/^}/p' "$SRC_DIR/scripts/utils/common_utils.sh")
LOG() { echo "$*"; }
LOGE() { echo "$*" >&2; }
LOG_STEP_IN() { :; }
LOG_STEP_OUT() { :; }
source <(sed -n '/^INCREMENTAL_FIELD()/,/^}/p; /^VERIFY_SOURCE_COMPATIBILITY()/,/^}/p' "$builder")
VERIFY_SOURCE_COMPATIBILITY
if [[ "$4" != shrink && "$4" != grow ]]; then
    source <(sed -n '/^GENERATE_OP_LIST()/,/^}/p' "$builder")
    mkdir "$TMP_DIR/source" "$TMP_DIR/target"
    for side in source target; do truncate -s 8388608 "$TMP_DIR/$side/vendor.img"; done
    GET_IMAGE_SIZE() { stat -c %s "$1"; }
    GENERATE_OP_LIST
    echo "unchanged layout bytes=$(stat -c %s "$TMP_DIR/dynamic_partitions_op_list")"
fi
GENERATE_UPDATER_SCRIPT
source <(sed -n "/^GENERATE_OTA_METADATA()/,/^}/p" "$builder")
EVAL() { eval "$1"; }
GENERATE_OTA_METADATA
expected=0
if [[ "$4" == shrink || "$4" == grow || "$4" == same ]]; then expected=4194304; fi
grep -x "ota-required-cache=$expected" "$TMP_DIR/META-INF/com/android/metadata"
proto="$SRC_DIR/external/android-tools/vendor/build/tools/releasetools/ota_metadata.proto"
if [ -f "$proto" ]; then
    decoded=$(protoc --decode=build.tools.releasetools.OtaMetadata --proto_path="$(dirname "$proto")" "$proto" < "$TMP_DIR/META-INF/com/android/metadata.pb")
    cache=$(sed -n 's/^required_cache: //p' <<< "$decoded")
    test "${cache:-0}" = "$expected"
    echo "metadata.pb cache=${cache:-0}"
else
    echo 'metadata.pb cache check skipped: no ota_metadata.proto in this tree'
fi
! compgen -G "$TMP_DIR/*.max_stashed_size" || exit 1
if [ "$4" = stale ]; then BUILD_INFO="$SOURCE_BUILD_INFO"; else unset BUILD_INFO; fi
mode=$4
updater=$SRC_DIR/prebuilts/bootable/deprecated-ota/updater
selector=$SRC_DIR/target/$TARGET_CODENAME/patches/kernel_selector
version=$(sed -n 's/^version=//p' <<< "$TARGET_BUILD_INFO")
size=$(sed -n 's/^super_partition_size=//p' <<< "$TARGET_BUILD_INFO")
# Run the builder's customize step on $TMP_DIR with the kernels in $WORK_DIR. $1: 1 if these include 5.4-rootfree.
check_install() {
    local rootfree=$1 meta script
    source <(sed -n '/^if .*installer\/customize.sh/,/^fi$/p' "$builder")
    meta=$TMP_DIR/META-INF/com/google/android
    script=$meta/updater-script
    # Recovery starts update-binary. It must be the menu page, with the real updater kept beside it.
    if [ -f "$selector/aroma/disable" ]; then
        cmp "$updater" "$meta/update-binary"
    else
        cmp "$selector/aroma/update-binary" "$meta/update-binary"
        cmp "$updater" "$meta/update-binary-k4"
    fi
    grep -F '"probe"' "$script"
    grep -Fq "\"probe\", \"/tmp/k4-keep-kernels.conf\", \"$version\"" "$script"
    grep -Fq "\"capacity\", \"/dev/block/by-name/super\", \"$size\"" "$script"
    test "$(grep -c '"capacity"' "$script")" = 4
    test "$(grep -c '"readback"' "$script")" = 9
    if [[ "$mode" == shrink || "$mode" == grow || "$mode" == same ]]; then
        python3 -B - "$script" "$mode" "$updater" "$rootfree" <<'CHECK'
from pathlib import Path
import sys
s = Path(sys.argv[1]).read_text()
order = ['E3010', '"capacity"', '"preflight"', '"prepare54"', 'block_image_recover(', '"prepare"', 'apply_patch_space(4194304)', 'block_image_update(', 'update_dynamic_partitions(']
if sys.argv[2] == 'same':
    assert 'update_dynamic_partitions(' not in s, 'unnecessary metadata update for identical layouts'
    order.pop()
if sys.argv[2] == 'grow':
    order[-2:] = reversed(order[-2:])
if sys.argv[4] != '1':
    # The same helper also stages rooted 5.4. No root-free operation may run.
    assert 'kernel-5.4-rootfree.zip' not in s and '"write"' not in s and '"prepare"' not in s, 'root-free step without a root-free package'
    order.remove('"prepare"')
positions = [s.index(x) for x in order]
print(dict(zip(order,positions)))
assert positions == sorted(positions)
# Force a parse of the complete script. Abort before any updater action.
import subprocess, zipfile
d = Path(sys.argv[1]).parents[4]
with zipfile.ZipFile(d/'parse.zip','w') as z:
    z.writestr('build_info.txt', 'device=a52sxq\nincremental=1796920354\n')
    z.write(d/'dynamic_partitions_op_list','dynamic_partitions_op_list')
    z.writestr('META-INF/com/google/android/updater-script', 'abort("PARSE_ONLY");\n'+s)
sys.path.insert(0, str(Path(sys.argv[3]).parents[3]/'scripts/internal'))
from verify_ota_zip import check_routes, partition_layout, check_boot_routes
check_boot_routes(s)
with zipfile.ZipFile(d/'parse.zip') as archive:
    check_routes(archive, s, *partition_layout(archive))
r = subprocess.run(['qemu-aarch64',sys.argv[3],'3','1','parse.zip'],cwd=d,
                   stdout=subprocess.PIPE,stderr=subprocess.STDOUT,timeout=10)
assert r.returncode != 0 and b'PARSE_ONLY' in r.stdout, r.stdout[-600:]
CHECK
    fi
}

# The 5.4-rootfree kernel is optional in a build. Check the staged kernels as they are, then the other case.
kernels=$WORK_DIR/system/system/etc/kernels
section() { awk -v keep="$1" '/^\[/ {on=($0=="[5.4-rootfree]")} on==keep' "$kernels/kernels.conf"; }
other=$root/other/system/system/etc/kernels
mkdir -p "$other"
cp -a "$TMP_DIR" "$root/other-zip"
ln -s "$kernels"/kernel-*.zip "$other"
section 0 > "$other/kernels.conf"
if section 1 | grep -qx enabled=1; then
    staged=1
else
    staged=0
    # customize.sh only copies this package and compares its hash with the manifest.
    rm -f "$other/kernel-5.4-rootfree.zip"
    echo 'root-free test package' > "$other/kernel-5.4-rootfree.zip"
    printf '%s\n' '' '[5.4-rootfree]' 'label=5.4 without KernelSU' default=0 enabled=1 package=kernel-5.4-rootfree.zip \
        "sha256=$(sha256sum "$other/kernel-5.4-rootfree.zip" | cut -d ' ' -f1)" >> "$other/kernels.conf"
fi
check_install "$staged"
echo "staged kernels PASS rootfree=$staged"
TMP_DIR=$root/other-zip
WORK_DIR=$root/other
check_install "$((1 - staged))"
echo "changed kernels PASS rootfree=$((1 - staged))"
echo "$4 PASS $version $size"
