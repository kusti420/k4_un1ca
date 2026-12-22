#!/usr/bin/env bash
# Execute the full builder up to conversion using the actual sparse headers.
set -eu
SRC_DIR=$(realpath "$(dirname "$0")/../../../../..")
builder=$SRC_DIR/scripts/internal/build_full_ota_zip.sh
TMP_DIR=$(mktemp -d)
trap 'rm -rf "$TMP_DIR"' EXIT
source <(grep '^PARTITIONS_LIST=' "$SRC_DIR/scripts/utils/install_utils.sh")
source <(sed -n '/^_CHECK_NON_EMPTY_PARAM()/,/^}/p; /^READ_BYTES_AT()/,/^}/p; /^IS_SPARSE_IMAGE()/,/^}/p' "$SRC_DIR/scripts/utils/common_utils.sh")
source <(sed -n '/^GET_IMAGE_SIZE()/,/^}/p' "$SRC_DIR/scripts/utils/build_utils.sh")
source <(sed -n '/^GENERATE_OP_LIST()/,/^}/p' "$builder")
sed -n '/^TARGET_CODENAME=/,/^for p in /{ /^for p in /!p; }' "$builder" > "$TMP_DIR/preflight"
test -s "$TMP_DIR/preflight"
LOG() { :; }
LOGE() { echo "$*" >&2; }
python3 -B "$(dirname "$0")/layout-fixture.py" "$1" "$TMP_DIR"
info=$(unzip -p "$1" build_info.txt)
failed=0
check() {
    BUILD_INFO=${3:-$info}
    local result=accept
    rm -f "$TMP_DIR/dynamic_partitions_op_list"
    (source "$TMP_DIR/preflight") || result=reject
    echo "$1 expected=$2 actual=$result"
    if [[ $result != "$2" ]]; then failed=1; fi
    if [[ $2 == reject && -e $TMP_DIR/dynamic_partitions_op_list ]]; then failed=1; fi
}
check baseline accept
mv "$TMP_DIR/odm.img" "$TMP_DIR/valid"
for fault in truncated version header chunk-size chunk-type block-count trailing; do
    cp --sparse=always "$TMP_DIR/valid" "$TMP_DIR/odm.img"
    python3 - "$TMP_DIR" "$fault" <<'PYFIX'
from pathlib import Path
import sys
root, fault = Path(sys.argv[1]), sys.argv[2]
with (root/'valid').open('rb') as f:
    data = bytearray(f.read(40))
pos = {'version': 4, 'header': 8, 'chunk-size': 36, 'chunk-type': 28, 'block-count': 16}
with (root/'odm.img').open('r+b') as f:
    if fault == 'truncated':
        f.truncate(28)
    elif fault == 'trailing':
        f.write(data)
        f.truncate((root/'valid').stat().st_size + 1)
    else:
        data[pos[fault]] ^= 1
        f.write(data)
        f.truncate((root/'valid').stat().st_size)
PYFIX
    check "$fault" reject
done
mv "$TMP_DIR/valid" "$TMP_DIR/odm.img"
check missing-device reject "$(sed '/^device=/d' <<< "$info")"
check duplicate-device reject "$info"$'\ndevice=a52sxq'
check similar-fields accept "$info"$'\ndevice_name=Galaxy\nsuper_partition_group_alias=other'
grep -qx 'add_group qti_dynamic_partitions 10638852096' "$TMP_DIR/dynamic_partitions_op_list"
for part in system vendor product odm; do
    mv "$TMP_DIR/$part.img" "$TMP_DIR/saved"
    check missing-$part reject
    touch "$TMP_DIR/$part.img"
    check empty-$part reject
    mv "$TMP_DIR/saved" "$TMP_DIR/$part.img"
done
truncate -s 4095 "$TMP_DIR/system_ext.img"
check unaligned reject
truncate -s 4096 "$TMP_DIR/system_ext.img"
check optional accept
check bad-super reject "$(sed 's/^super_partition_size=.*/super_partition_size=4096/' <<< "$info")"
check duplicate-group reject "$info"$'\nsuper_partition_group=qti_dynamic_partitions'
check static reject "$(sed 's/^use_dynamic_partitions=true/use_dynamic_partitions=false/' <<< "$info")"
exit "$failed"
