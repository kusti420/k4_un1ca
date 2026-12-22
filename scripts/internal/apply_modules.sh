#!/usr/bin/env bash
# Copyright (c) 2023 Salvo Giangreco
# SPDX-License-Identifier: GPL-3.0-or-later

set -e

#[
source "$SRC_DIR/scripts/utils/module_utils.sh" || exit 1

# Modules locate the extracted source/target firmwares as "$FW_DIR/$SOURCE_FIRMWARE_PATH" (make_rom.sh computes these but
# does not export them; only the config.sh values are exported)
[ "$SOURCE_FIRMWARE_PATH" ] || SOURCE_FIRMWARE_PATH="$(cut -d "/" -f 1 -s <<< "$SOURCE_FIRMWARE")_$(cut -d "/" -f 2 -s <<< "$SOURCE_FIRMWARE")"
[ "$TARGET_FIRMWARE_PATH" ] || TARGET_FIRMWARE_PATH="$(cut -d "/" -f 1 -s <<< "$TARGET_FIRMWARE")_$(cut -d "/" -f 2 -s <<< "$TARGET_FIRMWARE")"

# EOF alone cannot distinguish an empty list from a failed search. Drain the
# producer before waiting, then expose its list only on successful completion.
DISCOVER_MODULE_FILES()
{
    local -n result="$1"
    local order="$2" fd pid
    local -a paths
    shift 2
    exec {fd}< <(
        set -o pipefail
        case "$order" in
            modules) find "$@" -print0 | LC_ALL=C sort -z ;;
            patches) find "$@" -print0 | sort -zn ;;
            unsorted) find "$@" -print0 ;;
            *) exit 1 ;;
        esac
    ) || return 1
    pid=$!
    mapfile -d '' -t paths <&"$fd" || return 1
    exec {fd}<&- || return 1
    if ! wait "$pid"; then
        echo "Module discovery failed in $1" >&2
        return 1
    fi
    result=("${paths[@]}")
}

APPLY_MODULE()
{
    local MODPATH="$1"
    local MODNAME
    local MODAUTH

    if [ ! -d "$MODPATH" ]; then
        LOGE "Folder not found: ${MODPATH//$SRC_DIR\//}"
        return 1
    fi

    if [ -d "$MODPATH/$TARGET_OS_SINGLE_SYSTEM_IMAGE" ]; then
        MODPATH="$MODPATH/$TARGET_OS_SINGLE_SYSTEM_IMAGE"
    fi

    if [ ! -f "$MODPATH/module.prop" ]; then
        LOGE "File not found: ${MODPATH//$SRC_DIR\//}/module.prop"
        return 1
    elif [ -f "$MODPATH/disable" ]; then
        return 0
    else
        MODNAME="$(grep "^name" "$MODPATH/module.prop" | sed "s/name=//")"
        MODAUTH="$(grep "^author" "$MODPATH/module.prop" | sed "s/author=//" | sed "s/, /, @/g")"
    fi

    LOG_STEP_IN "- Processing \"$MODNAME\" by @$MODAUTH"

    if ! grep -q "^SKIPUNZIP=1$" "$MODPATH/customize.sh" 2> /dev/null; then
        if [ -d "$MODPATH/odm" ]; then
            ADD_TO_WORK_DIR "$MODPATH" "odm" "." 0 0 755 "u:object_r:vendor_file:s0"
        fi
        if [ -d "$MODPATH/product" ]; then
            ADD_TO_WORK_DIR "$MODPATH" "product" "." 0 0 755 "u:object_r:system_file:s0"
        fi
        if [ -d "$MODPATH/system" ]; then
            ADD_TO_WORK_DIR "$MODPATH" "system" "." 0 0 755 "u:object_r:system_file:s0"
        fi
        if [ -d "$MODPATH/system_ext" ]; then
            ADD_TO_WORK_DIR "$MODPATH" "system_ext" "." 0 0 755 "u:object_r:system_file:s0"
        fi
        if [ -d "$MODPATH/vendor" ]; then
            ADD_TO_WORK_DIR "$MODPATH" "vendor" "." 0 2000 755 "u:object_r:vendor_file:s0"
        fi
    fi

    READ_AND_APPLY_PROPS "$MODPATH"

    if [ -f "$MODPATH/customize.sh" ]; then
        . "$MODPATH/customize.sh"
    fi

    if [ -d "$MODPATH/smali" ]; then
        local -a targets
        local f
        DISCOVER_MODULE_FILES targets unsorted "$MODPATH/smali" -type d \( -name "*.apk" -o -name "*.jar" \) || exit 1
        for f in "${targets[@]}"; do
            APPLY_SMALI_PATCHES "$MODPATH/smali" "${f#"$MODPATH/smali/"}"
        done
    fi

    LOG_STEP_OUT

    return 0
}

APPLY_SMALI_PATCHES()
{
    local PATCHES_PATH="$1"
    local TARGET="$2"

    local PARTITION
    PARTITION="$(cut -d "/" -f 1 -s <<< "$TARGET")"

    if ! IS_VALID_PARTITION_NAME "$PARTITION"; then
        LOGE "\"$PARTITION\" is not a valid partition name"
        return 1
    fi

    local -a patches
    local p
    DISCOVER_MODULE_FILES patches patches "$PATCHES_PATH/$TARGET" -type f -name "*.patch" || exit 1
    for p in "${patches[@]}"; do
        local FILE="$TARGET"
        if [[ "$PARTITION" != "system" ]]; then
            FILE="$(cut -d "/" -f 2- -s <<< "$FILE")"
        fi

        APPLY_PATCH "$PARTITION" "$FILE" "$p"
    done

    return 0
}

READ_AND_APPLY_PROPS()
{
    local MODPATH="$1"
    local PARTITION

    local -a props
    local f
    DISCOVER_MODULE_FILES props unsorted "$MODPATH" -maxdepth 1 -type f -name "*.prop" || exit 1
    for f in "${props[@]}"; do
        PARTITION=$(basename "$f" | sed "s/.prop//")
        IS_VALID_PARTITION_NAME "$PARTITION" || continue

        while read -r l; do
            if [[ "$l" == "#"* ]] || [ ! "$l" ]; then
                continue
            fi

            if grep -q -F "=" <<< "$l"; then
                if [ ! "$(cut -d "=" -f 2- -s <<< "$l")" ]; then
                    SET_PROP "$PARTITION" "$(cut -d "=" -f 1 -s <<< "$l")" --delete
                else
                    SET_PROP "$PARTITION" "$(cut -d "=" -f 1 -s <<< "$l")" "$(cut -d "=" -f 2- -s <<< "$l")"
                fi
            else
                LOGE "Malformed string in $f: \"$l\""
                return 1
            fi
        done < "$f"
    done

    return 0
}
#]

if [ "$#" != "1" ]; then
    echo "Usage: apply_modules <folder>" >&2
    exit 1
elif [ ! -d "$1" ]; then
    LOGE "Folder not found: ${1//$SRC_DIR\//}"
    exit 1
fi

DISCOVER_MODULE_FILES module_dirs modules "$1" -mindepth 1 -maxdepth 1 -type d || exit 1
for f in "${module_dirs[@]}"; do
    APPLY_MODULE "$f"
done

exit 0
