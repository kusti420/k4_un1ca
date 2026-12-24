#!/usr/bin/env bash
# SPDX-License-Identifier: GPL-3.0-or-later
#
# Rebuilds the shipped app/jar profiles (<file>.prof next to an APK or jar) of every file the build modified,
# and adds the target's own text profiles (target/<codename>/profiles/<file>.txt) to the matching APK/jar.
#
# Samsung ships cloud profiles for a few heavy packages (services.jar, semwifi-service.jar, SamsungCamera,
# SamsungContacts, HoneyBoard, ...). ART keys them by dex checksum, so once a patch rebuilds the APK/jar the
# profile matches nothing and apktool.sh drops it: ArtService/odrefresh then compile the package with an empty
# speed-profile (= verify only) and it runs in the interpreter/JIT until background dexopt has collected a
# runtime profile days later. Converting the source profile to text against the source file and back against
# the final file keeps Samsung's method list intact (same approach as regen_boot_profile.sh).
#
# The source file and profile are the ones the APK/jar really came from: a file a patch added from prebuilts/
# (ADD_TO_WORK_DIR records it in configs/prebuilt_origins) uses that prebuilt and the .prof beside it, every
# other file the source firmware's.
#
# Packages Samsung ships no profile for (Settings, launcher, ...) get the same verify-only treatment after
# every flash; a text profile dumped from a used device (profman --dump-classes-and-methods) placed in
# target/<codename>/profiles/<apk or jar name>.txt[.gz] is compiled in the same way. When both exist they are merged.
#
# Uses PROFMAN=/path/to/profman, profman in PATH, an AOSP host build at
# ~/git/android/out/host/linux-x86/bin/profman, or else the ART module's profman under qemu-aarch64
# (scripts/internal/art_profman.sh). Without any of them the build aborts: the source profiles match nothing in
# the patched jars/APKs, so the ROM would ship an almost uncompiled boot image (9.3.92-9.3.111 did). Set
# ALLOW_NO_PROFMAN=true to build anyway (warning only).

# [
source "$SRC_DIR/scripts/utils/build_utils.sh" || exit 1

SOURCE_FIRMWARE_PATH="$(cut -d "/" -f 1 -s <<< "$SOURCE_FIRMWARE")_$(cut -d "/" -f 2 -s <<< "$SOURCE_FIRMWARE")"
SOURCE_DIR="$FW_DIR/$SOURCE_FIRMWARE_PATH"
EXTRA_DIR="$SRC_DIR/target/$TARGET_CODENAME/profiles"

# DEX_LOCATION <path relative to the firmware/work dir root>
# system/system/framework/x.jar -> /system/framework/x.jar, system/system/system_ext/.. -> /system_ext/..,
# product/.. -> /product/.., odm/.. -> /odm/..
DEX_LOCATION()
{
    local REL="$1"
    local R
    R="${REL#system/system/system_ext/}"
    [[ "$R" == "$REL" ]] || { echo "/system_ext/$R"; return; }
    R="${REL#system/system/}"
    [[ "$R" == "$REL" ]] || { echo "/system/$R"; return; }
    echo "/$REL"
}

# PARTITION_OF <relative path> -> partition name; ENTRY_OF <relative path> -> path inside that partition
PARTITION_OF() { cut -d "/" -f 1 <<< "$1"; }
ENTRY_OF() { cut -d "/" -f 2- <<< "$1"; }

# REGEN_PROFILE <relative path of the APK/jar>
REGEN_PROFILE()
{
    local REL="$1"
    local SOURCE_FILE="$SOURCE_DIR/$REL"
    local TARGET_FILE="$WORK_DIR/$REL"
    local SOURCE_PROFILE="$SOURCE_DIR/$REL.prof"
    local PROFILE="$WORK_DIR/$REL.prof"
    local EXTRA="$EXTRA_DIR/$(basename "$REL").txt"
    [ -f "$EXTRA" ] || EXTRA="$EXTRA_DIR/$(basename "$REL").txt.gz"
    local LOCATION NAME SOURCE_METHODS TARGET_METHODS HAD_PROFILE
    LOCATION="$(DEX_LOCATION "$REL")"
    NAME="$(basename "$REL")"

    DONE["$REL"]=1
    [ -f "$TARGET_FILE" ] || return 0

    local ORIGIN="${PREBUILT[$REL]}"
    if [ "$ORIGIN" ]; then
        SOURCE_FILE="$ORIGIN"
        SOURCE_PROFILE="$ORIGIN.prof"
        if [ ! -s "$SOURCE_PROFILE" ] && { [ -e "$SOURCE_PROFILE" ] || [ -f "$SOURCE_DIR/$REL.prof" ]; }; then
            LOGE "Missing or empty $NAME.prof beside the prebuilt $NAME comes from (${ORIGIN#"$SRC_DIR/"})"
            exit 1
        fi
        if [ ! -f "$ORIGIN" ]; then # split in the repo (<file>.00, .01, ...)
            SOURCE_FILE="$TMP/origin-$NAME"
            if ! cat "$ORIGIN".[0-9][0-9] > "$SOURCE_FILE"; then
                LOGE "Prebuilt not found: ${ORIGIN#"$SRC_DIR/"}"
                exit 1
            fi
        fi
        # an unmodified prebuilt that still has its own profile is left alone
        [ ! -f "$EXTRA" ] && cmp -s "$SOURCE_FILE" "$TARGET_FILE" && cmp -s "$SOURCE_PROFILE" "$PROFILE" && return 0
    fi

    : > "$TMP/profile.txt"
    if [ -f "$SOURCE_PROFILE" ] && [ -f "$SOURCE_FILE" ]; then
        if ! "$PROFMAN" --dump-classes-and-methods --profile-file="$SOURCE_PROFILE" --apk="$SOURCE_FILE" \
                --dex-location="$LOCATION" >> "$TMP/profile.txt" 2> "$TMP/err.txt"; then
            LOGE "Failed to dump the source $NAME.prof ($(head -n 1 "$TMP/err.txt"))"
            exit 1
        fi
        if [ "$ORIGIN" ] && ! grep -q -- "->" "$TMP/profile.txt"; then
            LOGE "No methods in $NAME.prof of ${ORIGIN#"$SRC_DIR/"}"
            exit 1
        fi
    fi
    if [ -f "$EXTRA" ]; then
        case "$EXTRA" in
            *.gz) zcat "$EXTRA" >> "$TMP/profile.txt" ;;
            *) cat "$EXTRA" >> "$TMP/profile.txt" ;;
        esac
    fi
    SOURCE_METHODS="$(grep -c -- "->" "$TMP/profile.txt")"
    [ "$SOURCE_METHODS" -gt 0 ] || return 0

    rm -f "$TMP/new.prof"
    if ! "$PROFMAN" --create-profile-from="$TMP/profile.txt" --apk="$TARGET_FILE" --dex-location="$LOCATION" \
            --reference-profile-file="$TMP/new.prof" > /dev/null 2> "$TMP/err.txt"; then
        LOGE "Failed to create $NAME.prof ($(head -n 1 "$TMP/err.txt"))"
        exit 1
    fi
    "$PROFMAN" --dump-classes-and-methods --profile-file="$TMP/new.prof" --apk="$TARGET_FILE" \
        --dex-location="$LOCATION" > "$TMP/check.txt" 2> /dev/null
    TARGET_METHODS="$(grep -c -- "->" "$TMP/check.txt")"

    HAD_PROFILE=false
    [ -f "$PROFILE" ] && HAD_PROFILE=true
    cp -f "$TMP/new.prof" "$PROFILE"
    $HAD_PROFILE || SET_METADATA "$(PARTITION_OF "$REL")" "$(ENTRY_OF "$REL").prof" 0 0 644 "u:object_r:system_file:s0"
    LOG "- $( $HAD_PROFILE && echo Regenerated || echo Created ) $NAME.prof ($TARGET_METHODS/$SOURCE_METHODS methods)"
    REGENERATED=$((REGENERATED + 1))
}
# ]

PROFMAN="${PROFMAN:-$(command -v profman)}"
[ -x "$PROFMAN" ] || PROFMAN="$HOME/git/android/out/host/linux-x86/bin/profman"
# Fallback: the ART module's own profman under qemu-aarch64 (scripts/internal/art_profman.sh)
[ -x "$PROFMAN" ] || PROFMAN="$SRC_DIR/scripts/internal/art_profman.sh"
if [ ! -x "$PROFMAN" ]; then
    [[ "$ALLOW_NO_PROFMAN" == "true" ]] || { LOGE "profman not found (set PROFMAN, or ALLOW_NO_PROFMAN=true to ship the unmatched source app profiles)"; exit 1; }
    LOGW "profman not found (set PROFMAN), keeping the source app profiles"
    exit 0
fi

TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT
REGENERATED=0

# <path in the work dir> -> prebuilt file it was added from
declare -A PREBUILT=() DONE=()
if [ -f "$WORK_DIR/configs/prebuilt_origins" ]; then
    while IFS=$'\t' read -r REL ORIGIN; do
        PREBUILT["$REL"]="$ORIGIN"
    done < "$WORK_DIR/configs/prebuilt_origins"
fi

# 1. Source profiles whose APK/jar was modified by the build (apktool.sh deleted the stale .prof)
while IFS= read -r SOURCE_PROFILE; do
    REL="${SOURCE_PROFILE#$SOURCE_DIR/}"
    REL="${REL%.prof}"
    [[ "$REL" == *.apk || "$REL" == *.jar ]] || continue
    [ -f "$SOURCE_DIR/$REL" ] && [ -f "$WORK_DIR/$REL" ] || continue
    cmp -s "$SOURCE_DIR/$REL" "$WORK_DIR/$REL" && continue
    REGEN_PROFILE "$REL"
done < <(find "$SOURCE_DIR/system" "$SOURCE_DIR/product" "$SOURCE_DIR/odm" -name "*.prof" ! -name "boot-image.prof" 2> /dev/null | sort)

# 2. Prebuilts with their own profile that the source firmware has none for
while IFS= read -r REL; do
    [ "$REL" ] && [ -z "${DONE[$REL]}" ] && [ -e "${PREBUILT[$REL]}.prof" ] && [ -f "$WORK_DIR/$REL" ] || continue
    REGEN_PROFILE "$REL"
done < <(printf '%s\n' "${!PREBUILT[@]}" | sort)

# 3. The target's own text profiles, for APKs/jars not handled above
if [ -d "$EXTRA_DIR" ]; then
    while IFS= read -r EXTRA; do
        NAME="$(basename "$EXTRA")"
        NAME="${NAME%.gz}"
        NAME="${NAME%.txt}"
        TARGET_FILE="$(find "$WORK_DIR/system" "$WORK_DIR/product" "$WORK_DIR/odm" -name "$NAME" -type f 2> /dev/null | head -n 1)"
        if [ ! -f "$TARGET_FILE" ]; then
            LOGW "No $NAME in the work dir for $(basename "$EXTRA"), skipping"
            continue
        fi
        REL="${TARGET_FILE#$WORK_DIR/}"
        # already merged in step 1 or 2
        [ "${DONE[$REL]}" ] && continue
        REGEN_PROFILE "$REL"
    done < <(find "$EXTRA_DIR" -name "*.txt" -o -name "*.txt.gz" 2> /dev/null | sort)
fi

[ "$REGENERATED" -eq 0 ] && LOG "- Nothing to regenerate"
exit 0
