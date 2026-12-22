# Copyright (c) 2026 Salvo Giangreco
# SPDX-License-Identifier: GPL-3.0-or-later

# [
source "$SRC_DIR/scripts/utils/build_utils.sh" || return 1

# shellcheck disable=SC2034
KERNEL_BINS="dt dtbo init_boot vendor_boot"
# shellcheck disable=SC2034
PARTITIONS_LIST="system vendor product system_ext odm vendor_dlkm odm_dlkm system_dlkm"

_GET_PARTITION_SIZE()
{
    local PARTITION_NAME="$1"

    local PARTITION_SIZE
    PARTITION_SIZE="TARGET_$(tr "[:lower:]" "[:upper:]" <<< "$PARTITION_NAME")_PARTITION_SIZE"
    _CHECK_NON_EMPTY_PARAM "$PARTITION_SIZE" "${!PARTITION_SIZE//none/}" || return 1

    echo -n "${!PARTITION_SIZE}"
}
# ]

# GET_DEVICE_FROM_MOUNTPOINT <mountpoint>
# Returns the device path for the supplied mountpoint.
GET_DEVICE_FROM_MOUNTPOINT()
{
    _CHECK_NON_EMPTY_PARAM "MOUNTPOINT" "$1" || return 1

    local MOUNTPOINT="$1"

    local FSTAB_FILE="$SRC_DIR/target/$TARGET_CODENAME/installer/recovery.fstab"
    if [ ! -f "$FSTAB_FILE" ]; then
        if grep -q "TARGET_PLATFORM=" "$SRC_DIR/target/$TARGET_CODENAME/config.sh"; then
            FSTAB_FILE="$SRC_DIR/platform/"
            FSTAB_FILE+="$(grep "TARGET_PLATFORM=" "$SRC_DIR/target/$TARGET_CODENAME/config.sh" | cut -d "=" -f 2 | sed "s/\"//g")"
            FSTAB_FILE+="/installer/recovery.fstab"
        fi
    fi
    if [ ! -f "$FSTAB_FILE" ]; then
        LOGE "File not found: target/$TARGET_CODENAME/installer/recovery.fstab"
        exit 1
    fi

    if $TARGET_USE_DYNAMIC_PARTITIONS && IS_VALID_PARTITION_NAME "${MOUNTPOINT/\//}"; then
        echo -n "map_partition(\"${MOUNTPOINT/\//}\")"
    else
        local DEVICE
        DEVICE="$(grep -w "$MOUNTPOINT" "$FSTAB_FILE")"
        DEVICE="$(sed "/^#/d" <<< "$DEVICE")"
        DEVICE="$(head -n 1 <<< "$DEVICE")"
        DEVICE="$(cut -f 1 <<< "$DEVICE" | cut -d " " -f 1)"

        if [ ! "$DEVICE" ]; then
            if [[ "$MOUNTPOINT" == "/dt" ]]; then
                GET_DEVICE_FROM_MOUNTPOINT "/dtb"
            elif [[ "$MOUNTPOINT" == "/system" ]]; then
                GET_DEVICE_FROM_MOUNTPOINT "/"
            else
                LOGW "No entry for \"$MOUNTPOINT\" found in target fstab"
                exit 1
            fi
        else
            echo -n "\"$DEVICE\""
        fi
    fi
}

# PRINT_ASSERTIONS <info>
# Returns the assertions code text to be used in the updater-script file.
PRINT_ASSERTIONS()
{
    _CHECK_NON_EMPTY_PARAM "BUILD_INFO" "$1" || return 1

    local BUILD_INFO="$1"

    local DEVICE
    DEVICE="$(grep "^device" <<< "$BUILD_INFO" | cut -d "=" -f 2 -s)"

    if [ "$(grep "^model" <<< "$BUILD_INFO" | cut -d "=" -f 2 -s)" ]; then
        local TARGET_ASSERT_MODEL
        TARGET_ASSERT_MODEL="$(grep "^model" <<< "$BUILD_INFO" | cut -d "=" -f 2 -s)"
        IFS=';' read -r -a TARGET_ASSERT_MODEL <<< "$TARGET_ASSERT_MODEL"

        for i in "${TARGET_ASSERT_MODEL[@]}"; do
            echo -n 'getprop("ro.boot.em.model") == "'
            echo -n "$i"
            echo -n '" || '
        done
        echo -n '(ui_print(" "); ui_print("ERROR: this zip is for a different device. Nothing was changed on your phone; download the build made for your device."); ui_print(" "); '
        echo -n 'abort("E3004: This package is for \"'
        echo -n "$DEVICE"
        echo    '\" devices; this is a \"" + getprop("ro.product.device") + "\"."));'
    else
        echo -n 'getprop("ro.product.device") == "'
        echo -n "$DEVICE"
        echo -n '" || (ui_print(" "); ui_print("ERROR: this zip is for a different device. Nothing was changed on your phone; download the build made for your device."); ui_print(" "); '
        echo -n 'abort("E3004: This package is for \"'
        echo -n "$DEVICE"
        echo    '\" devices; this is a \"" + getprop("ro.product.device") + "\"."));'
    fi

    if [ ! -d "$SRC_DIR/target/$DEVICE" ]; then
        LOGE "Folder not found: target/$DEVICE"
        return 1
    fi

    if [ -f "$SRC_DIR/target/$DEVICE/installer/assertions.edify" ]; then
        cat "$SRC_DIR/target/$DEVICE/installer/assertions.edify"
    fi
}

# PRINT_BUILD_INFO <info> [info]
# Returns the text to be used in the build_info.txt file.
# Both source and target info can be passed for incremental zips.
PRINT_BUILD_INFO()
{
    local SOURCE_BUILD_INFO
    local TARGET_BUILD_INFO

    if [[ "$#" == "1" ]]; then
        TARGET_BUILD_INFO="$1"
    elif [[ "$#" == "2" ]]; then
        SOURCE_BUILD_INFO="$1"
        TARGET_BUILD_INFO="$2"
    else
        _CHECK_NON_EMPTY_PARAM "BUILD_INFO" "$1"
        return 1
    fi

    echo -n "device="
    grep "^device" <<< "$TARGET_BUILD_INFO" | cut -d "=" -f 2 -s
    echo -n "version="
    grep "^version" <<< "$TARGET_BUILD_INFO" | cut -d "=" -f 2 -s
    echo -n "timestamp="
    grep "^timestamp" <<< "$TARGET_BUILD_INFO" | cut -d "=" -f 2 -s
    echo -n "security_patch_version="
    grep "^security_patch" <<< "$TARGET_BUILD_INFO" | cut -d "=" -f 2 -s
    echo -n "incremental="
    if [ "$SOURCE_BUILD_INFO" ]; then
        grep "^timestamp" <<< "$SOURCE_BUILD_INFO" | cut -d "=" -f 2 -s
    else
        echo "0"
    fi
}

# _ONEUI_VERSION_STRING <oneui_version>: 90000 -> "9.0", 90001 -> "9.0.1"
_ONEUI_VERSION_STRING()
{
    local MAJOR MINOR PATCH
    MAJOR=$(bc -l <<< "scale=0; $1 / 10000")
    MINOR=$(bc -l <<< "scale=0; $1 % 10000 / 100")
    PATCH=$(bc -l <<< "scale=0; $1 % 100")
    if [[ "$PATCH" != "0" ]]; then
        echo "$MAJOR.$MINOR.$PATCH"
    else
        echo "$MAJOR.$MINOR"
    fi
}

# PRINT_HEADER <info>
# Returns the header text to be used in the updater-script file. Owner 2026-12-20: the version number as ASCII art,
# the ROM name and the target device, nothing else (no credits, fingerprints or rules). Every line fits the
# 40-column recovery console (installer-screen.py checks the whole success path).
PRINT_HEADER()
{
    _CHECK_NON_EMPTY_PARAM "BUILD_INFO" "$1" || return 1

    local ROM_VERSION TARGET_NAME
    ROM_VERSION="$(grep "^version" <<< "$1" | cut -d "=" -f 2 -s)"
    TARGET_NAME="$(grep "^name" <<< "$1" | cut -d "=" -f 2 -s)"

    PRINT_BIG_VERSION "$ROM_VERSION"
    # one line: the header plus the largest key menu (4 kernels) is 12 lines, what the 9.3.230 photo showed fits
    echo    "ui_print(\"K4_UN1CA for $TARGET_NAME\");"
}

# PRINT_BIG_VERSION <version>
# Returns ui_print() calls drawing the leading "N.N.N" of <version> as outline digits (5 rows), centred in the 40
# columns of the recovery console. The rows are built first and measured as drawn (right-trimmed), so a row never
# wraps; when the widest does not fit, the plain version on one line instead. The dot is 2 columns wide so a
# three-digit patch fits (9.3.444, the widest with the 7-column 4: 39 columns); the earlier 3-column "(_)" made 9.3.230 41 columns.
PRINT_BIG_VERSION()
{
    local VER ROW i c LINE WIDTH PAD
    local -a ROWS=()
    VER="$(grep -o -E "^[0-9]+(\\.[0-9]+)*" <<< "$1" || true)"
    local -A G=(
        [0]="  ___  @ / _ \\ @| | | |@| |_| |@ \\___/ "
        [1]=" _ @/ |@| |@| |@|_|"
        [2]=" ____  @|___ \\ @  __) |@ / __/ @|_____|"
        [3]=" _____ @|___ / @  |_ \\ @ ___) |@|____/ "
        [4]=" _ _   @| | |  @| | |_ @|_   _|@  |_|  "
        [5]=" ____  @| ___| @|___ \\ @ ___) |@|____/ "
        [6]="  __   @ / /_  @| '_ \\ @| (_) |@ \\___/ "
        [7]=" _____ @|___  |@   / / @  / /  @ /_/   "
        [8]="  ___  @ ( _ ) @ / _ \\ @| (_) |@ \\___/ "
        [9]="  ___  @ / _ \\ @| (_) |@ \\__, |@   /_/ "
        [.]="  @  @  @  @o "
    )
    WIDTH=0
    if [ -n "$VER" ]; then
        for ROW in 1 2 3 4 5; do
            LINE=""
            for (( i = 0; i < ${#VER}; i++ )); do
                c="${VER:i:1}"
                LINE+="$(cut -d "@" -f "$ROW" <<< "${G[$c]}")"
            done
            LINE="${LINE%"${LINE##*[! ]}"}"
            ROWS+=("$LINE")
            [ "${#LINE}" -gt "$WIDTH" ] && WIDTH=${#LINE}
        done
    fi
    if [ -z "$VER" ] || [ "$WIDTH" -gt 40 ]; then
        echo "ui_print(\"$1\");"
        return 0
    fi
    PAD="$(printf "%*s" $(( (40 - WIDTH) / 2 )) "")"
    for LINE in "${ROWS[@]}"; do
        LINE="$PAD$LINE"
        LINE="${LINE//\\/\\\\}"
        echo "ui_print(\"$LINE\");"
    done
}


# SIGN_IMAGE_WITH_AVB <file>
# Signs the supplied image with avbtool if not AVB-signed already.
# The TARGET_${PARTITION_NAME}_PARTITION_SIZE environment variable is required to be set.
SIGN_IMAGE_WITH_AVB()
{
    _CHECK_NON_EMPTY_PARAM "FILE" "$1" || return 1

    local FILE="$1"

    if ! avbtool info_image --image "$FILE" &> /dev/null; then
        local PARTITION_NAME
        PARTITION_NAME="$(basename "$FILE")"
        PARTITION_NAME="${PARTITION_NAME//.img/}"

        _GET_PARTITION_SIZE "$PARTITION_NAME" > /dev/null || return 1

        local CMD
        CMD+="avbtool add_hash_footer "
        CMD+="--image \"$FILE\" "
        CMD+="--partition_size \"$(_GET_PARTITION_SIZE "$PARTITION_NAME")\" "
        CMD+="--partition_name \"$PARTITION_NAME\" "
        CMD+="--hash_algorithm \"sha256\" "
        CMD+="--algorithm \"SHA256_RSA4096\" "
        CMD+="--key \"$SRC_DIR/security/avb/testkey_rsa4096.pem\""

        LOG "- Signing image with AVB"
        EVAL "$CMD" || return 1
    fi
}

# Stage on the destination filesystem so a failed signer or copy cannot
# truncate an existing OTA. Keep the builder's EXIT trap in the parent.
SAVE_OTA_ZIP()
(
    local output=$1 stage work
    shift
    work=$(realpath -- "$TMP_DIR") || exit 1
    local parent
    parent=$(realpath -e -- "$(dirname -- "$output")") || exit 1
    output="$parent/$(basename -- "$output")"
    if [[ $parent == "$work" || $parent == "$work/"* || -L $output ||
          ( -e $output && ! -f $output ) ]]; then
        LOGE "Invalid OTA output path: $output"
        exit 1
    fi
    local input
    for input in "$@"; do
        if [[ $output -ef $input ]]; then
            LOGE "OTA output would overwrite input: $input"
            exit 1
        fi
    done

    stage=$(mktemp -d -- "$parent/.ota-XXXXXXXX") || exit 1
    trap 'rm -rf -- "$stage"' EXIT
    trap 'exit 1' INT TERM HUP
    if ! $DEBUG || $ROM_IS_OFFICIAL; then
        LOG "- Signing zip"
        signapk -w "$PUBLIC_KEY_PATH" "$PRIVATE_KEY_PATH" "$TMP_DIR/rom.zip" "$stage/rom.zip" || exit 1
    else
        mv -f -- "$TMP_DIR/rom.zip" "$stage/rom.zip" || exit 1
    fi

    python3 "$SRC_DIR/scripts/internal/verify_ota_zip.py" "$stage/rom.zip" || exit 1
    python3 -c 'import os, sys; os.replace(*sys.argv[1:])' "$stage/rom.zip" "$output" || exit 1
)
