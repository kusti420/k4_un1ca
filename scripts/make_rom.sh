#!/usr/bin/env bash
# Copyright (c) 2025 Salvo Giangreco
# SPDX-License-Identifier: GPL-3.0-or-later

# [
source "$SRC_DIR/scripts/utils/build_utils.sh" || exit 1

FORCE=false
BUILD_ROM=false
BUILD_TARGET_FILES=true
BUILD_FLASHABLE_ZIP=false

START_TIME="$(date +%s)"
# Time the top-level stages in this shell. Child scripts retain their own indentation.
ROM_TIMING_LEVEL="${INDENT_LEVEL:-0}"

SOURCE_FIRMWARE_PATH="$(cut -d "/" -f 1 -s <<< "$SOURCE_FIRMWARE")_$(cut -d "/" -f 2 -s <<< "$SOURCE_FIRMWARE")"
TARGET_FIRMWARE_PATH="$(cut -d "/" -f 1 -s <<< "$TARGET_FIRMWARE")_$(cut -d "/" -f 2 -s <<< "$TARGET_FIRMWARE")"

GET_WORK_DIR_HASH()
{
    # prebuilts/ is copied into the work dir by patches (e.g. prebuilts/ichthys32, prebuilts/samsung): include it,
    # or updated blobs would be skipped as "No changes"
    find "$SRC_DIR/unica" "$SRC_DIR/target/$TARGET_CODENAME" "$SRC_DIR/platform/$TARGET_PLATFORM" "$SRC_DIR/scripts" \
        "$SRC_DIR/prebuilts" -type f -print0 2> /dev/null | \
        sort -z | xargs -0 sha1sum | sha1sum | cut -d " " -f 1
}

PREPARE_SCRIPT()
{
    while [ "$#" != 0 ]; do
        if [[ "$1" == "--force" ]] || [[ "$1" == "-f" ]]; then
            FORCE=true
        elif [[ "$1" == "--no-target-files" ]] || [[ "$1" == "-x" ]]; then
            BUILD_TARGET_FILES=false
            BUILD_FLASHABLE_ZIP=false
        elif [[ "$1" == "--build-rom-zip" ]] || [[ "$1" == "-z" ]]; then
            BUILD_TARGET_FILES=true
            BUILD_FLASHABLE_ZIP=true
        else
            if [[ "$1" == "-"* ]]; then
                LOGE "Unknown option: $1"
            fi
            PRINT_USAGE
            exit 1
        fi

        shift
    done
}

# shellcheck disable=SC2317,SC2329
PRINT_BUILD_OUTCOME()
{
    local EXIT_CODE="$?"
    local END_TIME
    local ESTIMATED

    END_TIME="$(date +%s)"
    ESTIMATED="$((END_TIME - START_TIME))"

    if [ "$EXIT_CODE" != "0" ]; then
        echo -n -e '\n\033[1;31m'"Build failed "
    else
        echo -n -e '\n\033[1;32m'"Build completed "
    fi
    echo -e "in $((ESTIMATED / 3600))hrs $(((ESTIMATED / 60) % 60))min $((ESTIMATED % 60))sec."'\033[0m\n'
}

PRINT_USAGE()
{
    echo "Usage: make_rom [options]" >&2
    echo " -f, --force : Force ROM build" >&2
    echo " -x, --no-target-files : Do not build target-files zip" >&2
    echo " -z, --build-rom-zip : Build flashable zip" >&2
}
# ]

PREPARE_SCRIPT "$@"

# Hash the build environment once, before anything is applied: writing a hash taken at the end would
# record edits made while the build was running as already built, and the next run would skip them
WORK_DIR_HASH="$(GET_WORK_DIR_HASH)"

if $FORCE; then
    BUILD_ROM=true
else
    if [ -f "$WORK_DIR/.completed" ]; then
        if [[ "$(cat "$WORK_DIR/.completed")" == "$WORK_DIR_HASH" ]]; then
            LOGW "No changes have been detected in the build environment"
            BUILD_ROM=false
        else
            LOGW "Changes detected in the build environment"
            BUILD_ROM=true
        fi
    else
        BUILD_ROM=true
    fi
fi

trap 'PRINT_BUILD_OUTCOME' EXIT
trap 'echo' INT

if $BUILD_ROM; then
    [ -d "$APKTOOL_DIR" ] && rm -rf "$APKTOOL_DIR"
    [ -f "$WORK_DIR/.completed" ] && rm -f "$WORK_DIR/.completed"
    # Patches report non-applicable hunks here: start each build with an empty list (it used to grow across builds)
    rm -f "$OUT_DIR/skipped_patches.txt"
    # APKs staged for /system/preload by device patches (knox_kernel_compat, samsung_restore_apps): only
    # unica/mods/preload removes the dir, so a build that stopped earlier would leave a stale or delisted APK behind
    rm -rf "${WORK_DIR:?}/.extra_preload"

    if [ ! -f "$FW_DIR/$SOURCE_FIRMWARE_PATH/.extracted" ] || [ ! -f "$FW_DIR/$TARGET_FIRMWARE_PATH/.extracted" ]; then
        if [ ! -f "$ODIN_DIR/$SOURCE_FIRMWARE_PATH/.downloaded" ] || [ ! -f "$ODIN_DIR/$TARGET_FIRMWARE_PATH/.downloaded" ]; then
            LOG_STEP_IN true "Downloading required firmwares"
            "$SRC_DIR/scripts/download_fw.sh" || exit 1
            LOG_STEP_OUT
        fi
        LOG_STEP_IN true "Extracting required firmwares"
        "$SRC_DIR/scripts/extract_fw.sh" || exit 1
        LOG_STEP_OUT
    fi

    LOG_STEP_IN true "Creating work dir"
    "$SRC_DIR/scripts/internal/create_work_dir.sh" || exit 1
    LOG_STEP_OUT

    if [ -d "$SRC_DIR/platform/$TARGET_PLATFORM/patches" ]; then
        LOG_STEP_IN true "Applying platform patches"
        "$SRC_DIR/scripts/internal/apply_modules.sh" "$SRC_DIR/platform/$TARGET_PLATFORM/patches" || exit 1
        LOG_STEP_OUT
    fi
    if [ -d "$SRC_DIR/target/$TARGET_CODENAME/patches" ]; then
        LOG_STEP_IN true "Applying device patches"
        "$SRC_DIR/scripts/internal/apply_modules.sh" "$SRC_DIR/target/$TARGET_CODENAME/patches" || exit 1
        LOG_STEP_OUT
    fi
    if [ -d "$SRC_DIR/unica/patches" ]; then
        LOG_STEP_IN true "Applying ROM patches"
        "$SRC_DIR/scripts/internal/apply_modules.sh" "$SRC_DIR/unica/patches" || exit 1
        LOG_STEP_OUT
    fi

    if [ -d "$SRC_DIR/unica/mods" ]; then
        LOG_STEP_IN true "Applying ROM mods"
        "$SRC_DIR/scripts/internal/apply_modules.sh" "$SRC_DIR/unica/mods" || exit 1
        LOG_STEP_OUT
    fi

    LOG_STEP_IN true "Checking the SELinux policy"
    "$SRC_DIR/scripts/internal/check_sepolicy.sh" || exit 1
    LOG_STEP_OUT

    if [ -d "$APKTOOL_DIR" ]; then
        LOG_STEP_IN true "Checking smali invoke register counts"
        python3 "$SRC_DIR/scripts/internal/check_smali_invokes.py" --cache "$OUT_DIR/smali-invokes.json" "$APKTOOL_DIR" || exit 1
        LOG_STEP_OUT
    fi

    if [ -d "$APKTOOL_DIR" ]; then
        LOG_STEP_IN true "Building APKs/JARs"

        while IFS= read -r f; do
            f="${f/$APKTOOL_DIR\//}"
            PARTITION="$(cut -d "/" -f 1 -s <<< "$f")"
            if [[ "$PARTITION" == "system" ]]; then
                "$SRC_DIR/scripts/apktool.sh" b "system" "$f" &
            else
                "$SRC_DIR/scripts/apktool.sh" b "$PARTITION" "$(cut -d "/" -f 2- -s <<< "$f")" &
            fi
        done < <(find "$APKTOOL_DIR" -type d \( -name "*.apk" -o -name "*.jar" \))

        # "wait pid1 pid2 ..." only returns the status of the last pid: check every build job
        BUILD_FAILED=false
        for p in $(jobs -p); do
            wait "$p" || BUILD_FAILED=true
        done
        $BUILD_FAILED && exit 1

        LOG_STEP_OUT

        LOG_STEP_IN true "Verifying rebuilt dex files with the ART verifier"
        "$SRC_DIR/scripts/internal/check_dex_verify.sh" || exit 1
        LOG_STEP_OUT
    fi

    LOG_STEP_IN true "Regenerating boot image profile"
    "$SRC_DIR/scripts/internal/regen_boot_profile.sh" || exit 1
    LOG_STEP_OUT

    LOG_STEP_IN true "Regenerating app profiles"
    "$SRC_DIR/scripts/internal/regen_app_profiles.sh" || exit 1
    LOG_STEP_OUT

    # Last step that reads the work dir's jars/APKs/APEXes/props: every boot classpath jar, system_server jar and app
    # is final here, and the apps are preopted against the boot image this step has just built
    LOG_STEP_IN true "Compiling the boot image, system_server jars and apps"
    "$SRC_DIR/scripts/internal/build_boot_image.sh" || exit 1
    LOG_STEP_OUT

    "$SRC_DIR/scripts/internal/check_skipped_patches.sh" "$OUT_DIR/skipped_patches.txt" || exit 1

    # Nothing after this may touch a CIL file (create_target_files_zip.sh checks the packed images again)
    LOG_STEP_IN true "Precompiling the SELinux policy"
    "$SRC_DIR/scripts/internal/precompile_sepolicy.sh" build || exit 1
    LOG_STEP_OUT

    echo -n "$WORK_DIR_HASH" > "$WORK_DIR/.completed"
fi

if $BUILD_TARGET_FILES || $BUILD_FLASHABLE_ZIP; then
    ZIP_FILE_NAME="${TARGET_CODENAME}_"
    if [ "$(GET_PROP "system" "ro.build.version.rom")" ]; then
        ZIP_FILE_NAME+="$(GET_PROP "system" "ro.build.version.rom")"
    else
        ZIP_FILE_NAME+="$ROM_VERSION"
    fi
    ZIP_FILE_NAME+="-target_files.zip"

    # Same version string across uncommitted rebuilds: regenerate when the work dir is newer
    if [ -f "$OUT_DIR/$ZIP_FILE_NAME" ] && [ "$WORK_DIR/.completed" -nt "$OUT_DIR/$ZIP_FILE_NAME" ]; then
        LOGW "Work dir changed since ${OUT_DIR//$SRC_DIR\//}/$ZIP_FILE_NAME, rebuilding it"
        rm -f "$OUT_DIR/$ZIP_FILE_NAME"
    fi
    if [ ! -f "$OUT_DIR/$ZIP_FILE_NAME" ]; then
        LOG_STEP_IN true "Creating target-files zip"
        # A combined build immediately extracts this intermediate for OTA generation.
        # Store its entries to avoid a compression/decompression pass. Standalone
        # target-files builds use Deflate for smaller archives.
        if $BUILD_FLASHABLE_ZIP; then
            export TARGET_FILES_COMPRESSION="${TARGET_FILES_COMPRESSION:-store}"
        fi
        "$SRC_DIR/scripts/internal/create_target_files_zip.sh" "$OUT_DIR/$ZIP_FILE_NAME" || exit 1
        LOG_STEP_OUT
    else
        LOGW "File already exists: ${OUT_DIR//$SRC_DIR\//}/$ZIP_FILE_NAME"
    fi

    if $BUILD_FLASHABLE_ZIP; then
        LOG_STEP_IN true "Creating flashable zip"
        "$SRC_DIR/scripts/build_flashable_zip.sh" "$OUT_DIR/$ZIP_FILE_NAME" || exit 1
        LOG_STEP_OUT
    fi
fi

exit 0
