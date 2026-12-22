#!/usr/bin/env bash
# Exercise the builder's exact transition from compatibility to op generation.
set -eu
SRC_DIR=$(realpath "$(dirname "$0")/../../../../..")
builder=$SRC_DIR/scripts/internal/build_incremental_ota_zip.sh
TMP_DIR=$(mktemp -d)
trap 'rm -rf "$TMP_DIR"' EXIT
source <(grep '^PARTITIONS_LIST=' "$SRC_DIR/scripts/utils/install_utils.sh")
source <(sed -n '/^INCREMENTAL_FIELD()/,/^}/p; /^VERIFY_SOURCE_COMPATIBILITY()/,/^}/p; /^GENERATE_OP_LIST()/,/^}/p' "$builder")
LOG() { :; }
LOGE() { echo "$*" >&2; }
GET_IMAGE_SIZE() { stat -c %s "$1"; }
TARGET_CODENAME=a52sxq
for side in source target; do
    mkdir "$TMP_DIR/$side"
    unzip -p "$1" build_info.txt > "$TMP_DIR/$side/info"
    unzip -Z1 "$1" | while read -r name; do
        if [[ "$name" =~ ^[a-z_]+\.img$ ]]; then truncate -s 4096 "$TMP_DIR/$side/$name"; fi
    done
    archive=$(realpath "$1")
    ln -s "$archive" "$TMP_DIR/$side.zip"
    shift
done
failed=0
check() {
    SOURCE_BUILD_INFO=$(cat "$TMP_DIR/source/info")
    TARGET_BUILD_INFO=$(cat "$TMP_DIR/target/info")
    TARGET_USE_DYNAMIC_PARTITIONS=$(INCREMENTAL_FIELD use_dynamic_partitions "$TARGET_BUILD_INFO")
    rm -f "$TMP_DIR/dynamic_partitions_op_list"
    rc=accept
    (source <(sed -n '/^VERIFY_SOURCE_COMPATIBILITY$/,/^for p in /{ /^for p in /!p; }' "$builder")) || rc=reject
    echo "$1 expected=$2 actual=$rc"
    if [[ -f "$TMP_DIR/dynamic_partitions_op_list" ]]; then
        cat "$TMP_DIR/dynamic_partitions_op_list"
        if [[ $2 == reject ]]; then failed=1; fi
    elif [[ $2 == accept ]]; then failed=1
    fi
    if [[ $rc != "$2" ]]; then failed=1; fi
}
check baseline accept
for side in target source; do
    for part in vendor system odm product; do
        path="$TMP_DIR/$side/$part.img"
        rm "$path"
        check "$side-missing-$part" reject
        truncate -s 0 "$path"
        check "$side-empty-$part" reject
        truncate -s 4096 "$path"
    done
done
truncate -s 4096 "$TMP_DIR/target/system_ext.img"
check optional-add accept
grep -qx 'add system_ext qti_dynamic_partitions' "$TMP_DIR/dynamic_partitions_op_list"
rm "$TMP_DIR/target/system_ext.img"
for side in target source; do
    for part in system_ext vendor_dlkm odm_dlkm system_dlkm; do
        image="$TMP_DIR/$side/$part.img"
        truncate -s 0 "$image"
        check "$side-empty-$part" reject
        truncate -s 4095 "$image"
        check "$side-unaligned-$part" reject
        rm "$image"
    done
    image="$TMP_DIR/$side/system_ext.img"
    limit=$(INCREMENTAL_FIELD super_qti_dynamic_partitions_group_size "$(cat "$TMP_DIR/$side/info")")
    truncate -s "$((limit - 4 * 4096))" "$image"
    check "$side-optional-exact" accept
    truncate -s "$((limit - 3 * 4096))" "$image"
    check "$side-optional-overflow" reject
    rm "$image"
done
for side in target source; do
    file="$TMP_DIR/$side/info"
    cp "$file" "$file.bak"
    sed -i 's/^use_dynamic_partitions=true/use_dynamic_partitions=false/' "$file"
    check "$side-static" reject
    cp "$file.bak" "$file"
    grep '^super_partition_group=' "$file.bak" >> "$file"
    check "$side-duplicate-group" reject
    sed 's/^super_qti_dynamic_partitions_group_size=.*/super_qti_dynamic_partitions_group_size=bad/' "$file.bak" > "$file"
    check "$side-malformed-size" reject
    mv "$file.bak" "$file"
done
# Use the actual sparse headers for the final sizing pass without extracting images.
for side in target source; do
    python3 -B "$(dirname "$0")/layout-fixture.py" "$TMP_DIR/$side.zip" "$TMP_DIR/$side"
done
source <(sed -n '/^_CHECK_NON_EMPTY_PARAM()/,/^}/p; /^READ_BYTES_AT()/,/^}/p; /^IS_SPARSE_IMAGE()/,/^}/p' "$SRC_DIR/scripts/utils/common_utils.sh")
source <(sed -n '/^GET_IMAGE_SIZE()/,/^}/p' "$SRC_DIR/scripts/utils/build_utils.sh")
check sparse-headers accept
raw="$TMP_DIR/target/vendor_dlkm.img"
truncate -s 4095 "$raw"
test "$(GET_IMAGE_SIZE "$raw")" = 4095
check raw-one-byte-short reject
truncate -s 4096 "$raw"
check raw-aligned accept
rm "$raw"
for side in target source; do
    image="$TMP_DIR/$side/vendor.img"
    cp "$image" "$image.bak"
    printf '\0\0\0\0' | dd of="$image" bs=1 seek=16 conv=notrunc status=none
    check "$side-zero-blocks" reject
    printf '\377\377\377\377' | dd of="$image" bs=1 seek=16 conv=notrunc status=none
    check "$side-oversized" reject
    mv "$image.bak" "$image"
done
exit "$failed"
