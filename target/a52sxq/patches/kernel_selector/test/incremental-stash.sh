#!/usr/bin/env bash
set -eu
builder=$(realpath "$(dirname "$0")/../../../../../scripts/internal/build_incremental_ota_zip.sh")
source <(sed -n '/^CALCULATE_MIN_CACHE_SIZE()/,/^}/p' "$builder")
TMP_DIR=$(mktemp -d)
trap 'rm -rf "$TMP_DIR"' EXIT
cd "$TMP_DIR"
fail=0
check() {
    rc=0
    size=$(CALCULATE_MIN_CACHE_SIZE) || rc=$?
    if [ "$rc" != 0 ]; then size=reject; fi
    echo "$1 expected=$2 actual=$size"
    if [ "$size" != "$2" ]; then fail=1; fi
}
printf '4\n100\n0\n0\n' >product.transfer.list
check zero 0
printf '4\n100\n0\n64\n' >vendor.transfer.list
check missing 262144
printf 'invalid' > vendor.max_stashed_size
check invalid reject
printf '4096' > vendor.max_stashed_size
check mismatch reject
printf '262144' >vendor.max_stashed_size
check valid 262144
printf '4\n1000\n0\n512\n' >system.transfer.list
check maximum 2097152
printf '4\n1000\n0\n' >system.transfer.list
check truncated reject
printf '4\n1000\n0\n-1\n' >system.transfer.list
check negative reject
printf '4\n1000\n0\n18446744073709551616\n' >system.transfer.list
check overflow reject
rm system.transfer.list
printf 4096 >system.max_stashed_size
check orphan reject
exit "$fail"
