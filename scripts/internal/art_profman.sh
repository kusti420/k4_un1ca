#!/usr/bin/env bash
# SPDX-License-Identifier: GPL-3.0-or-later
#
# art_profman.sh <profman arg>...      (or: ART_TOOL=dex2oat64 art_profman.sh <dex2oat arg>...; art_dex2oat64 links here)
#
# Runs the profman (or dex2oat64) of the ART module this ROM ships (arm64) under qemu-aarch64, so regenerating the boot
# and app profiles and verifying rebuilt dex files need no host AOSP build. It is the fallback the regen_*_profiles.sh scripts use when no host profman is
# set: 9.3.207 was built after the host build at ~/git/android was removed and shipped the source profiles
# unregenerated (boot-framework.oat 228 KiB instead of 6 MiB, launcher odex 140 KiB instead of 5.3 MiB).
#
# The ART and runtime APEX binaries and libraries are extracted once per APEX pair into $TMP_DIR/art_profman.
# Host paths in the arguments stay valid: qemu only redirects paths that exist inside the sysroot.

set -o pipefail
[ -d "$WORK_DIR/system/system/apex" ] || { echo "art_profman.sh: WORK_DIR/system/system/apex not found" >&2; exit 1; }
QEMU="${QEMU_AARCH64:-$(command -v qemu-aarch64)}"
[ -x "$QEMU" ] || { echo "art_profman.sh: qemu-aarch64 not found" >&2; exit 1; }

TOOL="${ART_TOOL:-profman}"
[[ "$(basename "$0")" == "art_dex2oat64" ]] && TOOL="dex2oat64"
APEXES="$WORK_DIR/system/system/apex"
ART_APEX="$(ls "$APEXES/"*.android.art*.apex 2> /dev/null | head -n 1)"
RUNTIME_APEX="$(ls "$APEXES/"com.android.runtime*.apex 2> /dev/null | head -n 1)"
I18N_APEX="$(ls "$APEXES/"*.android.i18n*.apex 2> /dev/null | head -n 1)"
STATSD_APEX="$(ls "$APEXES/"*.android.os.statsd*.apex 2> /dev/null | head -n 1)"
TZDATA_APEX="$(ls "$APEXES/"*.android.tzdata*.apex 2> /dev/null | head -n 1)"
for A in "$ART_APEX" "$RUNTIME_APEX" "$I18N_APEX" "$STATSD_APEX" "$TZDATA_APEX"; do
    [ -f "$A" ] || { echo "art_profman.sh: ART/runtime/i18n/statsd/tzdata APEX missing in $APEXES" >&2; exit 1; }
done

KEY="$(cat "$ART_APEX" "$RUNTIME_APEX" "$I18N_APEX" "$STATSD_APEX" "$TZDATA_APEX" | sha256sum | cut -c1-16)" || exit 1
# Let verify_dex.py fingerprint the same runtime without unpacking it.
if [[ $# == 1 && $1 == --print-art-cache-key ]]; then
    printf '%s\n' "$KEY"
    exit 0
fi
BASE="${TMP_DIR:-${TMPDIR:-/tmp}}/art_profman"
SYSROOT="$BASE/$KEY"

# EXTRACT <apex> <dir>: bin/, lib64/ and etc/ of an APEX's payload (ext4 or erofs, plain or compressed APEX)
EXTRACT()
{
    local APEX="$1" OUT="$2" TMP
    TMP="$(mktemp -d "$BASE/x.XXXXXX")" || return 1
    if unzip -l "$APEX" "original_apex" &> /dev/null; then
        unzip -p "$APEX" "original_apex" > "$TMP/original_apex" || return 1
        unzip -p "$TMP/original_apex" "apex_payload.img" > "$TMP/payload.img" || return 1
    else
        unzip -p "$APEX" "apex_payload.img" > "$TMP/payload.img" || return 1
    fi
    mkdir -p "$OUT"
    if [[ "$(xxd -p -s 1024 -l 4 "$TMP/payload.img")" == "e2e1f5e0" ]]; then
        extract.erofs -i "$TMP/payload.img" -x -s -o "$TMP/erofs" &> /dev/null || return 1
        cp -a "$TMP/erofs/payload/bin" "$TMP/erofs/payload/lib64" "$TMP/erofs/payload/etc" "$OUT/" 2> /dev/null
    else
        local DIR
        for DIR in "bin" "lib64" "etc"; do
            debugfs -R "rdump /$DIR $OUT" "$TMP/payload.img" &> /dev/null
        done
    fi
    rm -rf "$TMP"
    [ -d "$OUT/lib64" ] || [ -d "$OUT/etc" ]
}

READY()
{
    [[ -x "$1/apex/com.android.art/bin/profman" &&
       -x "$1/apex/com.android.art/bin/dex2oat64" &&
       -x "$1/apex/com.android.runtime/bin/linker64" &&
       "$(readlink "$1/system")" == "$WORK_DIR/system/system" ]]
}

# FD 9 stays open across exec so pruning waits for active QEMU readers.
mkdir -p "$BASE" || exit 1
exec 9< "$BASE" || exit 1
while :; do
    flock -s 9 || exit 1
    READY "$SYSROOT" && break
    flock -u 9 || exit 1
    flock -x 9 || exit 1
    # Another writer may have repaired the cache while we waited.
    READY "$SYSROOT" && continue
    NEW="$(mktemp -d "$BASE/new.XXXXXX")" || exit 1
    EXTRACT "$ART_APEX" "$NEW/apex/com.android.art" && EXTRACT "$RUNTIME_APEX" "$NEW/apex/com.android.runtime" \
        && EXTRACT "$I18N_APEX" "$NEW/apex/com.android.i18n" && EXTRACT "$STATSD_APEX" "$NEW/apex/com.android.os.statsd" \
        && EXTRACT "$TZDATA_APEX" "$NEW/apex/com.android.tzdata" \
        || { rm -rf "$NEW"; echo "art_profman.sh: failed to extract the APEXes" >&2; exit 1; }
    ln -s "$WORK_DIR/system/system" "$NEW/system" && READY "$NEW" \
        || { rm -rf "$NEW"; echo "art_profman.sh: incomplete ART sysroot" >&2; exit 1; }
    # Keep one sysroot: drop the ones of older APEX pairs
    find "$BASE" -mindepth 1 -maxdepth 1 -type d ! -name "new.*" ! -name "x.*" -exec rm -rf {} +
    mv -T "$NEW" "$SYSROOT" || { rm -rf "$NEW"; exit 1; }
done

exec "$QEMU" -L "$SYSROOT" \
    -E LD_LIBRARY_PATH="/apex/com.android.art/lib64:/apex/com.android.runtime/lib64/bionic:/apex/com.android.runtime/lib64:/apex/com.android.i18n/lib64:/apex/com.android.os.statsd/lib64:/system/lib64" \
    -E ANDROID_ROOT=/system -E ANDROID_ART_ROOT=/apex/com.android.art -E ANDROID_I18N_ROOT=/apex/com.android.i18n \
    -E ANDROID_TZDATA_ROOT=/apex/com.android.tzdata -E ANDROID_DATA="${ANDROID_DATA:-${TMPDIR:-/tmp}}" -E ANDROID_LOG_TAGS="*:w" \
    "$SYSROOT/apex/com.android.runtime/bin/linker64" "/apex/com.android.art/bin/$TOOL" "$@" \
    2> >(grep -v -e "linker configuration" >&2)
