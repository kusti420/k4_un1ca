#!/usr/bin/env bash
# Copyright (c) 2026 Salvo Giangreco
# SPDX-License-Identifier: GPL-3.0-or-later

# [
source "$SRC_DIR/scripts/utils/install_utils.sh" || exit 1

PRIVATE_KEY_PATH="$SRC_DIR/security/"
PUBLIC_KEY_PATH="$SRC_DIR/security/"
if $ROM_IS_OFFICIAL; then
    PRIVATE_KEY_PATH+="unica_ota"
    PUBLIC_KEY_PATH+="unica_ota"
else
    PRIVATE_KEY_PATH+="aosp_testkey"
    PUBLIC_KEY_PATH+="aosp_testkey"
fi
PRIVATE_KEY_PATH+=".pk8"
PUBLIC_KEY_PATH+=".x509.pem"

CALCULATE_MIN_CACHE_SIZE()
{
    # Version 4 transfer lists declare the peak number of 4096-byte stash
    # blocks in line four. Check img2sdat's optional byte count against it.
    python3 - "$TMP_DIR" <<'STASH'
from pathlib import Path
import sys

root = Path(sys.argv[1])
peak = 0
for record in root.glob("*.max_stashed_size"):
    if not record.with_suffix(".transfer.list").is_file():
        raise SystemExit(f"Missing transfer list for {record.name}")
for path in root.glob("*.transfer.list"):
    with path.open("rb") as stream:
        version, total, slots, blocks = (stream.readline(32).rstrip(b"\n") for _ in range(4))
    if version != b"4" or not all(v.isdigit() and len(v) <= 10 for v in (total, slots, blocks)):
        raise SystemExit(f"Invalid transfer header: {path.name}")
    size = int(blocks) * 4096
    sidecar = path.with_name(path.name.removesuffix(".transfer.list") + ".max_stashed_size")
    if sidecar.exists() and sidecar.read_bytes().strip() != str(size).encode():
        raise SystemExit(f"Inconsistent stash size: {sidecar.name}")
    peak = max(peak, size)
print(peak)
STASH
}

# https://android.googlesource.com/platform/build/+/refs/tags/android-16.0.0_r4/tools/releasetools/common.py#4067
GENERATE_OP_LIST()
{
    local OP_LIST_FILE="$TMP_DIR/dynamic_partitions_op_list"

    local SOURCE_SUPER_GROUP_NAME
    local SOURCE_SUPER_GROUP_SIZE
    local TARGET_SUPER_GROUP_NAME
    local TARGET_SUPER_GROUP_SIZE

    SOURCE_SUPER_GROUP_NAME="$(grep "^super_partition_group=" <<< "$SOURCE_BUILD_INFO" | cut -d "=" -f 2 -s)"
    SOURCE_SUPER_GROUP_SIZE="$(grep "^super_${SOURCE_SUPER_GROUP_NAME}_group_size=" <<< "$SOURCE_BUILD_INFO" | cut -d "=" -f 2 -s)"
    TARGET_SUPER_GROUP_NAME="$(grep "^super_partition_group=" <<< "$TARGET_BUILD_INFO" | cut -d "=" -f 2 -s)"
    TARGET_SUPER_GROUP_SIZE="$(grep "^super_${TARGET_SUPER_GROUP_NAME}_group_size=" <<< "$TARGET_BUILD_INFO" | cut -d "=" -f 2 -s)"

    local SOURCE_PARTITION_SIZE=0
    local TARGET_PARTITION_SIZE=0
    local OCCUPIED_SPACE=0
    local UNCHANGED=true
    if [[ "$SOURCE_SUPER_GROUP_NAME" != "$TARGET_SUPER_GROUP_NAME" ||
          "$SOURCE_SUPER_GROUP_SIZE" != "$TARGET_SUPER_GROUP_SIZE" ]]; then
        UNCHANGED=false
    fi

    {
        for p in $PARTITIONS_LIST; do
            if [ -f "$TMP_DIR/source/$p.img" ] && [ ! -f "$TMP_DIR/target/$p.img" ]; then
                UNCHANGED=false
                echo "remove $p"
            fi
        done
        for p in $PARTITIONS_LIST; do
            if [ -f "$TMP_DIR/source/$p.img" ] && [ -f "$TMP_DIR/target/$p.img" ] && \
                [[ "$SOURCE_SUPER_GROUP_NAME" != "$TARGET_SUPER_GROUP_NAME" ]]; then
                echo "# Move partition $p from $SOURCE_SUPER_GROUP_NAME to default"
                echo "move $p default"
            fi
        done
        for p in $PARTITIONS_LIST; do
            if [ -f "$TMP_DIR/source/$p.img" ] && [ -f "$TMP_DIR/target/$p.img" ]; then
                SOURCE_PARTITION_SIZE="$(GET_IMAGE_SIZE "$TMP_DIR/source/$p.img")" || exit 1
                TARGET_PARTITION_SIZE="$(GET_IMAGE_SIZE "$TMP_DIR/target/$p.img")" || exit 1
                if [ "$SOURCE_PARTITION_SIZE" -gt "$TARGET_PARTITION_SIZE" ]; then
                    echo "# Shrink partition $p from $SOURCE_PARTITION_SIZE to $TARGET_PARTITION_SIZE"
                    echo "resize $p $TARGET_PARTITION_SIZE"
                    OCCUPIED_SPACE=$((OCCUPIED_SPACE + TARGET_PARTITION_SIZE))
                fi
            fi
        done
        if [[ "$SOURCE_SUPER_GROUP_NAME" != "$TARGET_SUPER_GROUP_NAME" ]]; then
            echo "remove_group $SOURCE_SUPER_GROUP_NAME"
        fi
        if [[ "$SOURCE_SUPER_GROUP_NAME" == "$TARGET_SUPER_GROUP_NAME" ]] && \
            [ "$SOURCE_SUPER_GROUP_SIZE" -gt "$TARGET_SUPER_GROUP_SIZE" ]; then
            echo "# Shrink group $TARGET_SUPER_GROUP_NAME from $SOURCE_SUPER_GROUP_SIZE to $TARGET_SUPER_GROUP_SIZE"
            echo "resize_group $TARGET_SUPER_GROUP_NAME $TARGET_SUPER_GROUP_SIZE"
        fi
        if [[ "$SOURCE_SUPER_GROUP_NAME" != "$TARGET_SUPER_GROUP_NAME" ]]; then
            echo "# Add group $TARGET_SUPER_GROUP_NAME with maximum size $TARGET_SUPER_GROUP_SIZE"
            echo "add_group $TARGET_SUPER_GROUP_NAME $TARGET_SUPER_GROUP_SIZE"
        fi
        if [[ "$SOURCE_SUPER_GROUP_NAME" == "$TARGET_SUPER_GROUP_NAME" ]] && \
            [ "$SOURCE_SUPER_GROUP_SIZE" -lt "$TARGET_SUPER_GROUP_SIZE" ]; then
            echo "# Grow group $TARGET_SUPER_GROUP_NAME from $SOURCE_SUPER_GROUP_SIZE to $TARGET_SUPER_GROUP_SIZE"
            echo "resize_group $TARGET_SUPER_GROUP_NAME $TARGET_SUPER_GROUP_SIZE"
        fi
        for p in $PARTITIONS_LIST; do
            if [ ! -f "$TMP_DIR/source/$p.img" ] && [ -f "$TMP_DIR/target/$p.img" ]; then
                UNCHANGED=false
                echo "# Add partition $p to group $TARGET_SUPER_GROUP_NAME"
                echo "add $p $TARGET_SUPER_GROUP_NAME"
            fi
        done
        for p in $PARTITIONS_LIST; do
            if [ ! -f "$TMP_DIR/target/$p.img" ]; then
                continue
            fi
            if [ -f "$TMP_DIR/source/$p.img" ]; then
                SOURCE_PARTITION_SIZE="$(GET_IMAGE_SIZE "$TMP_DIR/source/$p.img")" || exit 1
            else
                SOURCE_PARTITION_SIZE=0
            fi
            TARGET_PARTITION_SIZE="$(GET_IMAGE_SIZE "$TMP_DIR/target/$p.img")" || exit 1
            if [ "$SOURCE_PARTITION_SIZE" -lt "$TARGET_PARTITION_SIZE" ]; then
                echo "# Grow partition $p from $SOURCE_PARTITION_SIZE to $TARGET_PARTITION_SIZE"
                echo "resize $p $TARGET_PARTITION_SIZE"
                OCCUPIED_SPACE=$((OCCUPIED_SPACE + TARGET_PARTITION_SIZE))
            fi
        done
        for p in $PARTITIONS_LIST; do
            if [ -f "$TMP_DIR/source/$p.img" ] && [ -f "$TMP_DIR/target/$p.img" ] && \
                [[ "$SOURCE_SUPER_GROUP_NAME" != "$TARGET_SUPER_GROUP_NAME" ]]; then
                echo "# Move partition $p from default to $TARGET_SUPER_GROUP_NAME"
                echo "move $p $TARGET_SUPER_GROUP_NAME"
            fi
        done
    } > "$OP_LIST_FILE" || exit 1

    for p in $PARTITIONS_LIST; do
        if [ -f "$TMP_DIR/source/$p.img" ] && [ -f "$TMP_DIR/target/$p.img" ]; then
            SOURCE_PARTITION_SIZE="$(GET_IMAGE_SIZE "$TMP_DIR/source/$p.img")" || exit 1
            TARGET_PARTITION_SIZE="$(GET_IMAGE_SIZE "$TMP_DIR/target/$p.img")" || exit 1
            if [[ "$SOURCE_PARTITION_SIZE" == "$TARGET_PARTITION_SIZE" ]]; then
                OCCUPIED_SPACE=$((OCCUPIED_SPACE + TARGET_PARTITION_SIZE))
            else
                UNCHANGED=false
            fi
        fi
    done

    if $UNCHANGED; then
        echo '# Unchanged dynamic partition layout' > "$OP_LIST_FILE" || exit 1
    elif [ ! -s "$OP_LIST_FILE" ]; then
        LOGE "Missing partition operations for a changed layout"
        exit 1
    fi

    if [ "$OCCUPIED_SPACE" -gt "$TARGET_SUPER_GROUP_SIZE" ]; then
        LOGE "OS size ($OCCUPIED_SPACE) is bigger than the target group size ($TARGET_SUPER_GROUP_SIZE)"
        exit 1
    fi
}

GENERATE_OTA_METADATA()
{
    local PROTO_FILE="$SRC_DIR/external/android-tools/vendor/build/tools/releasetools/ota_metadata.proto"

    local DEVICE
    local RELEASE
    local SOURCE_INCREMENTAL
    local TARGET_INCREMENTAL
    local TIMESTAMP
    local SECURITY_PATCH_LEVEL
    local SOURCE_FINGERPRINT
    local TARGET_FINGERPRINT

    DEVICE="$(grep "^device=" <<< "$TARGET_BUILD_INFO" | cut -d "=" -f 2 -s)"
    RELEASE="$(grep "^os_version" <<< "$TARGET_BUILD_INFO" | cut -d "=" -f 2 -s)"
    SOURCE_INCREMENTAL="$(grep "^build_incremental" <<< "$SOURCE_BUILD_INFO" | cut -d "=" -f 2 -s)"
    TARGET_INCREMENTAL="$(grep "^build_incremental" <<< "$TARGET_BUILD_INFO" | cut -d "=" -f 2 -s)"
    TIMESTAMP="$(grep "^build_date" <<< "$TARGET_BUILD_INFO" | cut -d "=" -f 2 -s)"
    SECURITY_PATCH_LEVEL="$(grep "^security_patch" <<< "$TARGET_BUILD_INFO" | cut -d "=" -f 2 -s)"
    SOURCE_FINGERPRINT="$(grep "^source_fingerprint" <<< "$SOURCE_BUILD_INFO" | cut -d "=" -f 2 -s)"
    TARGET_FINGERPRINT="$(grep "^source_fingerprint" <<< "$TARGET_BUILD_INFO" | cut -d "=" -f 2 -s)"

    mkdir -p "$TMP_DIR/META-INF/com/android"

    # https://android.googlesource.com/platform/build/+/refs/tags/android-16.0.0_r4/tools/releasetools/ota_utils.py#258
    if [ -f "$PROTO_FILE" ]; then
        local MESSAGE

        MESSAGE+="type: BLOCK"
        MESSAGE+=", precondition: {device: \\\"$DEVICE\\\""
        MESSAGE+=", build: \\\"$SOURCE_FINGERPRINT\\\""
        MESSAGE+=", build_incremental: \\\"$SOURCE_INCREMENTAL\\\"}"
        MESSAGE+=", postcondition: {device: \\\"$DEVICE\\\""
        MESSAGE+=", build: \\\"$TARGET_FINGERPRINT\\\""
        MESSAGE+=", build_incremental: \\\"$TARGET_INCREMENTAL\\\""
        MESSAGE+=", timestamp: $TIMESTAMP"
        MESSAGE+=", sdk_level: \\\"$RELEASE\\\""
        MESSAGE+=", security_patch_level: \\\"$SECURITY_PATCH_LEVEL\\\"}"
        MESSAGE+=", required_cache: $REQUIRED_CACHE"

        EVAL "protoc --encode=build.tools.releasetools.OtaMetadata --proto_path=\"$(dirname "$PROTO_FILE")\" \"$PROTO_FILE\" <<< \"$MESSAGE\" > \"$TMP_DIR/META-INF/com/android/metadata.pb\"" || exit 1
    fi

    # https://android.googlesource.com/platform/build/+/refs/tags/android-16.0.0_r4/tools/releasetools/ota_utils.py#313
    {
        echo "ota-required-cache=$REQUIRED_CACHE"
        echo "ota-type=BLOCK"
        echo "post-build=$TARGET_FINGERPRINT"
        echo "post-build-incremental=$TARGET_INCREMENTAL"
        echo "post-sdk-level=$RELEASE"
        echo "post-security-patch-level=$SECURITY_PATCH_LEVEL"
        echo "post-timestamp=$TIMESTAMP"
        echo "pre-build=$SOURCE_FINGERPRINT"
        echo "pre-build-incremental=$SOURCE_INCREMENTAL"
        echo "pre-device=$DEVICE"
    } > "$TMP_DIR/META-INF/com/android/metadata"
}

GENERATE_UPDATER_SCRIPT()
{
    # Share one checked value between Edify, metadata and metadata.pb.
    REQUIRED_CACHE="$(CALCULATE_MIN_CACHE_SIZE)" || exit 1
    find "$TMP_DIR" -maxdepth 1 -type f -name "*.max_stashed_size" -delete || exit 1
    local SCRIPT_FILE="$TMP_DIR/META-INF/com/google/android/updater-script"

    local source_record source_ranges source_hash
    local PARTITION_COUNT=0

    [ -f "$TMP_DIR/vendor.transfer.list" ] && PARTITION_COUNT=$((PARTITION_COUNT + 1))
    [ -f "$TMP_DIR/product.transfer.list" ] && PARTITION_COUNT=$((PARTITION_COUNT + 1))
    [ -f "$TMP_DIR/system_ext.transfer.list" ] && PARTITION_COUNT=$((PARTITION_COUNT + 1))
    [ -f "$TMP_DIR/odm.transfer.list" ] && PARTITION_COUNT=$((PARTITION_COUNT + 1))
    [ -f "$TMP_DIR/vendor_dlkm.transfer.list" ] && PARTITION_COUNT=$((PARTITION_COUNT + 1))
    [ -f "$TMP_DIR/odm_dlkm.transfer.list" ] && PARTITION_COUNT=$((PARTITION_COUNT + 1))
    [ -f "$TMP_DIR/system_dlkm.transfer.list" ] && PARTITION_COUNT=$((PARTITION_COUNT + 1))

    {
        PRINT_ASSERTIONS "$TARGET_BUILD_INFO" || exit 1

        PRINT_HEADER "$TARGET_BUILD_INFO" || exit 1

        # https://android.googlesource.com/platform/build/+/refs/tags/android-16.0.0_r4/tools/releasetools/non_ab_ota.py#397
        echo '# --- Before incremental source verification ---'
        # https://android.googlesource.com/platform/build/+/refs/tags/android-16.0.0_r4/tools/releasetools/common.py#3492
        for p in $PARTITIONS_LIST; do
            if [ ! -f "$TMP_DIR/$p.transfer.list" ]; then
                continue
            fi
            if [[ ${FULL_TRANSFER[$p]:-} == 1 ]]; then
                :
            else
                # A missing checksum must never turn a source delta into a full write.
                source_record="$(python3 - "$TMP_DIR/$p" <<'SOURCE'
from pathlib import Path
import re
import sys

base = Path(sys.argv[1])
digest = base.with_suffix(".touched_src_sha1")
ranges = base.with_suffix(".touched_src_ranges")
if not digest.is_file() or not ranges.is_file():
    raise SystemExit(f"Missing source verification data for {base.name}")
sha = digest.read_bytes()
raw = ranges.read_bytes()
if not re.fullmatch(rb"[0-9a-f]{40}", sha):
    raise SystemExit(f"Invalid source SHA-1 for {base.name}")
fields = raw.split(b",")
if not all(v.isdigit() and len(v) <= 10 for v in fields):
    raise SystemExit(f"Invalid source range syntax for {base.name}")
count, *bounds = map(int, fields)
if (not count or count != len(bounds) or count % 2 or
        any(a >= b for a, b in zip(bounds[::2], bounds[1::2])) or
        any(a > b for a, b in zip(bounds[1::2], bounds[2::2]))):
    raise SystemExit(f"Invalid source ranges for {base.name}")
print(sha.decode(), raw.decode())
SOURCE
)" || exit 1
                read -r source_hash source_ranges <<< "$source_record" || exit 1
                rm -f "$TMP_DIR/$p.touched_src_sha1" "$TMP_DIR/$p.touched_src_ranges" || exit 1
                echo -n "if (range_sha1("
                GET_DEVICE_FROM_MOUNTPOINT "/$p"
                echo -n ', "'
                echo -n "$source_ranges"
                echo -n '") == "'
                echo -n "$source_hash"
                echo -n '" || block_image_verify('
                GET_DEVICE_FROM_MOUNTPOINT "/$p"
                echo -n ', package_extract_file("'
                echo -n "$p.transfer.list"
                echo -n '"), "'
                echo -n "$p.new.dat"
                echo -n '", "'
                echo -n "$p.patch.dat"
                echo    '")) then'
                echo    '"";'
                echo    'else'
                echo -n "ifelse (block_image_recover("
                GET_DEVICE_FROM_MOUNTPOINT "/$p"
                echo -n ', "'
                echo -n "$source_ranges"
                echo -n '") && block_image_verify('
                GET_DEVICE_FROM_MOUNTPOINT "/$p"
                echo -n ', package_extract_file("'
                echo -n "$p.transfer.list"
                echo -n '"), "'
                echo -n "$p.new.dat"
                echo -n '", "'
                echo -n "$p.patch.dat"
                echo -n '"), ui_print("'
                echo -n "$p recovered successfully."
                echo -n '"), abort("'
                [[ "$p" == "system" ]] && echo -n "E1004" || echo -n "E2004"
                echo -n ": $p partition fails to recover"
                echo    '"));'
                echo    "endif;"
            fi
        done

        echo '# --- Before incremental cache check ---'
        if [ "$REQUIRED_CACHE" -gt "0" ]; then
            # https://android.googlesource.com/platform/build/+/refs/tags/android-16.0.0_r4/tools/releasetools/edify_generator.py#212
            echo -n "apply_patch_space("
            echo -n "$REQUIRED_CACHE"
            echo -n ") || abort("
            echo    '"E3006: Not enough free space on /cache to apply patches.");'
        fi

        # https://android.googlesource.com/platform/build/+/refs/tags/android-16.0.0_r4/tools/releasetools/non_ab_ota.py#453
        echo -e "\n# ---- start making changes here ----\n"

        if $TARGET_USE_DYNAMIC_PARTITIONS; then
            # https://android.googlesource.com/platform/build/+/refs/tags/android-16.0.0_r4/tools/releasetools/common.py#4032
            echo -e "\n# --- Start patching dynamic partitions ---\n"
            for p in $PARTITIONS_LIST; do
                if [ ! -f "$TMP_DIR/$p.transfer.list" ]; then
                    continue
                fi
                if grep -q "Shrink partition $p " "$TMP_DIR/dynamic_partitions_op_list"; then
                    echo -e "\n# Patch partition $p\n"
                    if [[ "$p" == "system" ]]; then
                        echo -n 'show_progress(0.'
                        echo -n "$(bc -l <<< "9 - $PARTITION_COUNT")"
                        echo    '00000, 0);'
                    else
                        echo    'show_progress(0.100000, 0);'
                    fi
                    echo -n "block_image_update("
                    GET_DEVICE_FROM_MOUNTPOINT "/$p"
                    echo -n ', package_extract_file("'
                    echo -n "$p.transfer.list"
                    echo -n '"), "'
                    echo -n "$p.new.dat"
                    [ -f "$TMP_DIR/$p.new.dat.br" ] && echo -n ".br"
                    echo -n '", "'
                    echo -n "$p.patch.dat"
                    echo    '") ||'
                    echo -n '  abort("'
                    [[ "$p" == "system" ]] && echo -n "E1001" || echo -n "E2001"
                    echo -n ": Failed to update $p image."
                    echo    '");'
                fi
            done
            if ! grep -Fxq '# Unchanged dynamic partition layout' "$TMP_DIR/dynamic_partitions_op_list"; then
                echo -e "\n# Update dynamic partition metadata\n"
                echo -n 'assert(update_dynamic_partitions(package_extract_file("dynamic_partitions_op_list")'
                if [ -f "$TMP_DIR/unsparse_super_empty.img" ]; then
                    # https://github.com/LineageOS/android_build/commit/98549f6893c3a93057e2d4cdd1015a93e9473b16
                    # https://github.com/LineageOS/android_bootable_deprecated-ota/commit/e97be4333bd3824b8561c9637e9e6de28bc29da0
                    echo -n ', package_extract_file("unsparse_super_empty.img")'
                fi
                echo    '));'
            fi
        fi
        for p in $PARTITIONS_LIST; do
            if [ ! -f "$TMP_DIR/$p.transfer.list" ]; then
                continue
            fi
            if ! $TARGET_USE_DYNAMIC_PARTITIONS || ! grep -q "Shrink partition $p " "$TMP_DIR/dynamic_partitions_op_list"; then
                $TARGET_USE_DYNAMIC_PARTITIONS && echo -e "\n# Patch partition $p\n"
                if [[ "$p" == "system" ]]; then
                    echo -n 'show_progress(0.'
                    echo -n "$(bc -l <<< "9 - $PARTITION_COUNT")"
                    echo    '00000, 0);'
                else
                    echo    'show_progress(0.100000, 0);'
                fi
                echo -n "block_image_update("
                GET_DEVICE_FROM_MOUNTPOINT "/$p"
                echo -n ', package_extract_file("'
                echo -n "$p.transfer.list"
                echo -n '"), "'
                echo -n "$p.new.dat"
                [ -f "$TMP_DIR/$p.new.dat.br" ] && echo -n ".br"
                echo -n '", "'
                echo -n "$p.patch.dat"
                echo    '") ||'
                echo -n '  abort("'
                [[ "$p" == "system" ]] && echo -n "E1001" || echo -n "E2001"
                echo -n ": Failed to update $p image."
                echo    '");'
            fi
        done
        $TARGET_USE_DYNAMIC_PARTITIONS && echo -e "\n# --- End patching dynamic partitions ---\n"

        for b in $KERNEL_BINS; do
            if [ -f "$TMP_DIR/$b.img" ]; then
                echo -n 'package_extract_file("'
                echo -n "$b.img"
                echo -n '", '
                GET_DEVICE_FROM_MOUNTPOINT "/$b"
                echo    ");"
            fi
        done
        if [ -f "$TMP_DIR/boot.img" ]; then
            echo -n 'package_extract_file("boot.img", '
            GET_DEVICE_FROM_MOUNTPOINT "/boot"
            echo    ");"
        fi

        if [ -f "$SRC_DIR/target/$TARGET_CODENAME/installer/install-end.edify" ]; then
            cat "$SRC_DIR/target/$TARGET_CODENAME/installer/install-end.edify"
        fi

        echo    'set_progress(1.000000);'

    } > "$SCRIPT_FILE"
}

# Require a single nonempty value, including when a duplicate line is empty.
INCREMENTAL_FIELD()
{
    awk -v key="$1=" 'index($0,key)==1 { count++; value=substr($0,length(key)+1) }
        END { if (count==1 && length(value)) print value }' <<< "$2"
}

VERIFY_SOURCE_COMPATIBILITY()
{
    local SOURCE_DEVICE
    local SOURCE_SPL
    local TARGET_DEVICE
    local TARGET_SPL

    SOURCE_DEVICE="$(INCREMENTAL_FIELD device "$SOURCE_BUILD_INFO")"
    SOURCE_SPL="$(INCREMENTAL_FIELD security_patch "$SOURCE_BUILD_INFO")"
    TARGET_DEVICE="$(INCREMENTAL_FIELD device "$TARGET_BUILD_INFO")"
    TARGET_SPL="$(INCREMENTAL_FIELD security_patch "$TARGET_BUILD_INFO")"

    if [[ -z "$SOURCE_DEVICE" || "$SOURCE_DEVICE" != "$TARGET_DEVICE" ]]; then
        LOGE "Source device ($SOURCE_DEVICE) does not match target device ($TARGET_DEVICE)"
        exit 1
    fi

    # Empty dates resolve to today, and an invalid date can leave test with
    # a nonnumeric operand. Validate both archive fields before comparing.
    local patch
    for patch in "$SOURCE_SPL" "$TARGET_SPL"; do
        if [[ ! "$patch" =~ ^[0-9]{4}-[0-9]{2}-[0-9]{2}$ ]] ||
            [[ "$(date -u --date "$patch" +%F 2>/dev/null)" != "$patch" ]]; then
            LOGE "Invalid security_patch in incremental source or target build_info.txt"
            exit 1
        fi
    done
    if [[ "$SOURCE_SPL" > "$TARGET_SPL" ]]; then
        LOGE "Target security patch level ($TARGET_SPL) is older than source SPL ($SOURCE_SPL)"
        exit 1
    fi
}
# ]

if [ "$#" != "3" ]; then
    echo "Usage: build_incremental_ota_zip <file> <file> <output>" >&2
    exit 1
fi

SOURCE_ZIP="$1"
TARGET_ZIP="$2"
OUTPUT_FILE="$3"

if ! unzip -l "$SOURCE_ZIP" | grep -q "build_info.txt" || unzip -l "$SOURCE_ZIP" | grep -q "META-INF"; then
    LOGE "File not valid: ${SOURCE_ZIP//$SRC_DIR\//}"
    exit 1
fi

if ! unzip -l "$TARGET_ZIP" | grep -q "build_info.txt" || unzip -l "$TARGET_ZIP" | grep -q "META-INF"; then
    LOGE "File not valid: ${TARGET_ZIP//$SRC_DIR\//}"
    exit 1
fi

# Own only this invocation's scratch files, even on failure or interruption.
work_parent="${OUT_DIR:?}/target/${TARGET_CODENAME:?}"
mkdir -p -- "$work_parent" || exit 1
TMP_DIR=$(mktemp -d -- "$work_parent/zip.XXXXXXXX") || exit 1
trap 'rm -rf -- "$TMP_DIR"' EXIT
trap 'exit 1' INT TERM HUP
mkdir -p "$TMP_DIR/META-INF/com/google/android" || exit 1
cp -a "$SRC_DIR/prebuilts/bootable/deprecated-ota/updater" "$TMP_DIR/META-INF/com/google/android/update-binary" || exit 1

LOG "- Extracting source files"
EVAL "unzip -o \"$SOURCE_ZIP\" -d \"$TMP_DIR/source\"" || exit 1

LOG "- Extracting target files"
EVAL "unzip -o \"$TARGET_ZIP\" -d \"$TMP_DIR/target\"" || exit 1

SOURCE_BUILD_INFO="$(cat "$TMP_DIR/source/build_info.txt")"
TARGET_BUILD_INFO="$(cat "$TMP_DIR/target/build_info.txt")"

TARGET_CODENAME="$(grep "^device=" <<< "$TARGET_BUILD_INFO" | cut -d "=" -f 2 -s)"
if [ ! -d "$SRC_DIR/target/$TARGET_CODENAME" ]; then
    LOGE "Folder not found: target/$TARGET_CODENAME"
    exit 1
fi

TARGET_USE_DYNAMIC_PARTITIONS="$(grep "^use_dynamic_partitions=" <<< "$TARGET_BUILD_INFO" | cut -d "=" -f 2 -s)"

VERIFY_SOURCE_COMPATIBILITY

# Validate the device layout before missing files become remove/add operations.
if [ -f "$SRC_DIR/target/$TARGET_CODENAME/installer/check-incremental.sh" ]; then
    (source "$SRC_DIR/target/$TARGET_CODENAME/installer/check-incremental.sh") || exit 1
fi

if $TARGET_USE_DYNAMIC_PARTITIONS; then
    LOG "- Generating dynamic_partitions_op_list"
    GENERATE_OP_LIST
fi

declare -A FULL_TRANSFER=()
for p in $PARTITIONS_LIST; do
    if [ ! -f "$TMP_DIR/target/$p.img" ]; then
        continue
    fi

    if [ -f "$TMP_DIR/source/$p.img" ]; then
        # cmp returns 1 for different contents and >1 for a comparison error.
        result=0
        cmp -s -- "$TMP_DIR/source/$p.img" "$TMP_DIR/target/$p.img" || result=$?
        if (( result > 1 )); then
            LOGE "Cannot compare source and target $p.img"
            exit 1
        fi
        if (( result == 0 )); then
            rm -f "$TMP_DIR/source/$p.img" "$TMP_DIR/source/$p.map" \
                "$TMP_DIR/target/$p.img" "$TMP_DIR/target/$p.map" || exit 1
            continue
        fi
        _CHECK_NON_EMPTY_PARAM "TARGET_CACHE_PARTITION_SIZE" "${TARGET_CACHE_PARTITION_SIZE//none/}" || exit 1
        LOG "- Generating $p.img block diff"
        EVAL "img2sdat -o \"$TMP_DIR\" -c \"$TARGET_CACHE_PARTITION_SIZE\" --src-image \"$TMP_DIR/source/$p.img\" --src-block-map \"$TMP_DIR/source/$p.map\" --tgt-block-map \"$TMP_DIR/target/$p.map\" \"$TMP_DIR/target/$p.img\"" || exit 1
    else
        FULL_TRANSFER[$p]=1
        LOG "- Converting $p.img to $p.new.dat"
        EVAL "img2sdat -o \"$TMP_DIR\" --tgt-block-map \"$TMP_DIR/target/$p.map\" \"$TMP_DIR/target/$p.img\"" || exit 1
    fi

    # Empty data streams are legal, but recovery still needs both ZIP entries.
    if [[ ! -s "$TMP_DIR/$p.transfer.list" || ! -f "$TMP_DIR/$p.new.dat" ||
          ! -f "$TMP_DIR/$p.patch.dat" ]]; then
        LOGE "Incomplete img2sdat output for $p.img"
        exit 1
    fi
    rm -f "$TMP_DIR/source/$p.img" "$TMP_DIR/source/$p.map" \
        "$TMP_DIR/target/$p.img" "$TMP_DIR/target/$p.map" || exit 1

    if [[ ${FULL_TRANSFER[$p]:-} == 1 ]] && ! $DEBUG; then
        LOG "- Compressing $p.new.dat"
        # https://android.googlesource.com/platform/build/+/refs/tags/android-15.0.0_r1/tools/releasetools/common.py#3585
        EVAL "brotli --quality=6 --output=\"$TMP_DIR/$p.new.dat.br\" \"$TMP_DIR/$p.new.dat\"" || exit 1
        if [[ ! -s "$TMP_DIR/$p.new.dat.br" ]]; then
            LOGE "Missing compressed data for $p.img"
            exit 1
        fi
        rm -f "$TMP_DIR/$p.new.dat" || exit 1
    fi
done

while IFS= read -r f; do
    IMG="$(basename "$f")"
    LOG "- Copying $IMG from target files"
    mv -f "$f" "$TMP_DIR/$IMG"
done < <(find "$TMP_DIR/target" -maxdepth 1 -type f -name "*.img")

while IFS= read -r f; do
    rm -f "$f"
done < <(find "$TMP_DIR/source" -maxdepth 1 -type f -name "*.img")

rm -rf "$TMP_DIR/source" "$TMP_DIR/target"

LOG "- Generating updater-script"
GENERATE_UPDATER_SCRIPT

LOG "- Generating build_info.txt"
PRINT_BUILD_INFO "$SOURCE_BUILD_INFO" "$TARGET_BUILD_INFO" > "$TMP_DIR/build_info.txt" || exit 1

LOG "- Generating OTA metadata"
GENERATE_OTA_METADATA

if [ -d "$SRC_DIR/target/$TARGET_CODENAME/installer/root" ]; then
    LOG "- Copying target custom install files"
    EVAL "cp -a \"$SRC_DIR/target/$TARGET_CODENAME/installer/root/\"* \"$TMP_DIR\"" || exit 1
fi

if [ -f "$SRC_DIR/target/$TARGET_CODENAME/installer/customize.sh" ]; then
    LOG_STEP_IN "- Running target custom install script"
    (
    # Target hooks use the same build metadata as full OTA generation.
    BUILD_INFO="$TARGET_BUILD_INFO"
    . "$SRC_DIR/target/$TARGET_CODENAME/installer/customize.sh"
    ) || exit 1
    LOG_STEP_OUT
fi

LOG "- Creating zip"
EVAL "rm -f \"$TMP_DIR/rom.zip\"" || exit 1
# https://android.googlesource.com/platform/build/+/refs/tags/android-15.0.0_r1/tools/releasetools/common.py#3601
# https://android.googlesource.com/platform/build/+/refs/tags/android-15.0.0_r1/tools/releasetools/common.py#3609
# https://android.googlesource.com/platform/build/+/refs/tags/android-15.0.0_r1/tools/releasetools/ota_utils.py#184
# https://android.googlesource.com/platform/build/+/refs/tags/android-15.0.0_r1/tools/releasetools/ota_utils.py#186
EVAL "cd \"$TMP_DIR\" && 7z a -tzip -mx=0 -mmt=$(nproc) $TMP_DIR/rom.zip -r *.patch.dat -ir!META-INF/com/android/* -i!*.new.dat.br" || exit 1
EVAL "cd \"$TMP_DIR\" && 7z a -tzip -mx=3 -mmt=$(nproc) $TMP_DIR/rom.zip -r * -xr!META-INF/com/android/* -x!*.new.dat.br -x!*.patch.dat -x!rom.zip" || exit 1

SAVE_OTA_ZIP "$OUTPUT_FILE" "$TARGET_ZIP" "$SOURCE_ZIP" || exit 1

exit 0
