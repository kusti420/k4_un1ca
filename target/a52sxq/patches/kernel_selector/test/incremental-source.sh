#!/usr/bin/env bash
set -eu
builder=$(realpath "$(dirname "$0")/../../../../../scripts/internal/build_incremental_ota_zip.sh")
source <(sed -n '/^GENERATE_UPDATER_SCRIPT()/,/^}/p; /^CALCULATE_MIN_CACHE_SIZE()/,/^}/p' "$builder")
TMP_DIR=$(mktemp -d)
trap 'rm -rf "$TMP_DIR"' EXIT
cd "$TMP_DIR"
mkdir -p META-INF/com/google/android
SRC_DIR=$TMP_DIR
TARGET_CODENAME=fixture
TARGET_BUILD_INFO=fixture
TARGET_USE_DYNAMIC_PARTITIONS=false
PARTITIONS_LIST=vendor
KERNEL_BINS=""
PRINT_ASSERTIONS() { :; }
PRINT_HEADER() { :; }
GET_DEVICE_FROM_MOUNTPOINT() { printf '"/dev/block/vendor"'; }
script=META-INF/com/google/android/updater-script
failed=0
check() {
    rm -f "$script" vendor.touched_src_*
    printf '4\n16\n0\n0\n' >vendor.transfer.list
    [[ $3 == absent ]] || printf %s "$3" >vendor.touched_src_sha1
    [[ $4 == absent ]] || printf %s "$4" >vendor.touched_src_ranges
    actual=reject
    if (GENERATE_UPDATER_SCRIPT); then
        actual=unconditional
        if grep -q 'range_sha1(' "$script"; then actual=verified; fi
    fi
    echo "$1 expected=$2 actual=$actual"
    if [[ $2 != "$actual" ]]; then failed=1; fi
}
sha=$(printf '%040d' 1)
declare -A FULL_TRANSFER=()
check valid verified "$sha" 4,0,1,3,7
check adjacent verified "$sha" 4,0,1,1,3
check zero-length reject "$sha" 2,1,1
check missing-hash reject absent 2,0,1
check missing-pair reject absent absent
check missing-ranges reject "$sha" absent
check truncated-hash reject 123 2,0,1
check empty-ranges reject "$sha" ''
check mismatch reject "$sha" 4,0,1
check inverted reject "$sha" 2,4,1
check overlap reject "$sha" 4,0,3,2,4
if command -v img2sdat >/dev/null; then
    python3 - <<'DATA'
from pathlib import Path
import random
raw = random.Random(42).randbytes(4096*128)
Path("original.img").write_bytes(raw)
Path("vendor.img").write_bytes(raw[262144:]+raw[:262144])
DATA
    touch original.map vendor.map
    img2sdat -o "$TMP_DIR" -c 67108864 --src-image original.img --src-block-map original.map \
        --tgt-block-map vendor.map vendor.img >img2sdat.log 2>&1 || { tail img2sdat.log; exit 1; }
    expected=$(sha1sum original.img | cut -d ' ' -f1)
    test "$(cat vendor.touched_src_sha1)" = "$expected"
    test "$(cat vendor.touched_src_ranges)" = 2,0,128
    (GENERATE_UPDATER_SCRIPT)
    grep -Fq "range_sha1(\"/dev/block/vendor\", \"2,0,128\") == \"$expected\"" "$script"
    grep -Fq 'block_image_recover("/dev/block/vendor", "2,0,128")' "$script"
    echo "img2sdat source digest and recovery ranges PASS"
fi
FULL_TRANSFER[vendor]=1
check added unconditional absent absent
exit "$failed"
