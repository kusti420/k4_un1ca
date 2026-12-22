#!/usr/bin/env bash
# Exercise the builder's comparison and conversion dispatch, without a ROM build.
set -eu
builder=$(realpath "$(dirname "$0")/../../../../../scripts/internal/build_incremental_ota_zip.sh")
root=$(mktemp -d)
trap 'rm -rf "$root"' EXIT
sed -n '/^declare -A FULL_TRANSFER=/,/^done$/p' "$builder" > "$root/loop"
test -s "$root/loop"
PARTITIONS_LIST=vendor
TARGET_CACHE_PARTITION_SIZE=67108864
DEBUG=true
LOG() { :; }
LOGE() { echo "$*" >&2; }
_CHECK_NON_EMPTY_PARAM() { test -n "$2"; }
EVAL() {
    if [[ $1 == *--src-image* ]]; then echo delta; else echo full; fi > "$TMP_DIR/result"
    printf '4\n1\n0\n0\n' > "$TMP_DIR/vendor.transfer.list"
    touch "$TMP_DIR/vendor.new.dat" "$TMP_DIR/vendor.patch.dat"
    case $mode in
        no-list) rm "$TMP_DIR/vendor.transfer.list";;
        no-new) rm "$TMP_DIR/vendor.new.dat";;
        no-patch) rm "$TMP_DIR/vendor.patch.dat";;
    esac
}
failed=0
check() {
    local mode=$1
    TMP_DIR=$root/$mode
    mkdir -p "$TMP_DIR/source" "$TMP_DIR/target"
    src=$TMP_DIR/source/vendor.img
    tgt=$TMP_DIR/target/vendor.img
    printf abc > "$src"
    printf abd > "$tgt"
    case $mode in
        equal) cp "$src" "$tgt";;
        added) rm "$src";;
        longer) printf e >> "$tgt";;
        both) chmod 000 "$src" "$tgt";;
        source) chmod 000 "$src";;
        target) chmod 000 "$tgt";;
    esac
    actual=reject
    if (source "$root/loop"); then
        actual=skip
        if [[ -f $TMP_DIR/result ]]; then actual=$(cat "$TMP_DIR/result"); fi
    fi
    echo "$mode expected=$2 actual=$actual"
    if [[ $actual != "$2" ]]; then failed=1; fi
}
check equal skip
check changed delta
check longer delta
check added full
if (( EUID != 0 )); then
    check both reject
    check source reject
    check target reject
fi
check no-list reject
check no-new reject
check no-patch reject
if command -v img2sdat >/dev/null && command -v brotli >/dev/null; then
    TMP_DIR=$root/real
    mkdir -p "$TMP_DIR/source" "$TMP_DIR/target"
    PARTITIONS_LIST="vendor product system"
    DEBUG=false
    EVAL() { eval "$1" >>"$root/tool.log" 2>&1 || { tail "$root/tool.log"; return 1; }; }
    python3 - "$TMP_DIR" <<'PY'
from pathlib import Path
import random, sys
root = Path(sys.argv[1])
raw = random.Random(42).randbytes(4096*128)
for name in ('source/vendor','target/vendor','target/product','source/system','target/system'):
    (root / (name+'.img')).write_bytes(raw[262144:]+raw[:262144] if name == 'target/vendor' else raw)
    (root / (name+'.map')).touch()
PY
    cp "$TMP_DIR/target/product.img" "$root/expected"
    (source "$root/loop")
    test -s "$TMP_DIR/vendor.touched_src_sha1"
    test -s "$TMP_DIR/vendor.patch.dat"
    test -f "$TMP_DIR/vendor.new.dat"
    test -f "$TMP_DIR/product.patch.dat"
    test ! -f "$TMP_DIR/system.transfer.list"
    brotli -d -c "$TMP_DIR/product.new.dat.br" > "$root/decoded"
    cmp "$root/expected" "$root/decoded"
    echo "Real img2sdat delta, Brotli full image and unchanged partition PASS"
fi
exit "$failed"
