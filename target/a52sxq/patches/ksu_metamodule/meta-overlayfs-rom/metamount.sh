#!/system/bin/sh
# meta-overlayfs Module Mount Handler
# This script is the entry point for dual-directory module mounting
#
# Modified for the K4_UN1CA ROM (Galaxy A52s 5G), 2026-10-24, kusti420. Upstream: meta-overlayfs v1.3.1,
# github.com/KernelSU-Modules-Repo/meta-overlayfs commit 7143eb79 (metamodule/metamount.sh), GPL-3.0; this
# modified file is under the same licence. Changes (marked "ROM"):
#   1. On a ROM with a GPU driver selector (/system/bin/gpudrv), an Adreno GPU driver module's copy in
#      the image (put there by an earlier install through the unmodified metainstall.sh) is deleted before mounting,
#      so it is never mounted: the selector imports the module from /data/adb/modules/<id> with the right SELinux
#      labels and a trial boot (see metainstall.sh). Mounted from here with KernelSU's default label vendor_file,
#      SurfaceFlinger could not load the driver and the phone bootlooped. The module itself is not touched.
#   2. The copy of a module that is gone (no /data/adb/modules/<id> any more) is deleted: metauninstall.sh runs
#      before this script mounts the image, finds it unmounted and skips its cleanup, so the copy stayed - and a
#      later install of the same id copied over it, mounting the old version's leftover files with the new one.
#   3. When this script ends without mounting any module, the manager app shows why as this module's description
#      (rom_no_mount), and the kernel log has it. ksud only logs a warning then, the phone starts without modules.

MODDIR="${0%/*}"
IMG_FILE="$MODDIR/modules.img"
MNT_DIR="$MODDIR/mnt"
RW_ROOT="/data/adb/modules/.rw"
# ROM: the module metadata directory (the same one MODULE_METADATA_DIR names below)
MODULE_DIR_ROM="/data/adb/modules"
PARTITIONS="system vendor product system_ext odm oem"

# Log function
log() {
    echo "[meta-overlayfs] $1"
}

# ROM: the one way out without a mounted module. $1 = step for the log, $2 = reason, $3 = what the user can do.
# --temp: ksud drops the text at the next boot, so it can never outlive the failure.
rom_no_mount() {
    log "ERROR: no module mounted: $2"
    echo "meta-overlayfs: no module mounted ($1)" 2>/dev/null > /dev/kmsg
    if [ -r /system/etc/k4cause.sh ]; then
        . /system/etc/k4cause.sh
        K4CAUSE_KMSG=1 k4cause module_mount "metamount/$1" modules_mounted "none_mounted" none "" "" ksu_metamodule
    fi
    KSU_MODULE="${KSU_MODULE:-meta-overlayfs}" "${ROM_KSUD:-/data/adb/ksud}" module config set --temp override.description \
        "NO MODULE WAS MOUNTED at this start: $2. $3" || log "Cannot show the reason in the manager"
    exit 1
}

log "Starting module mount process"

# Ensure ext4 image is mounted
if ! mountpoint -q "$MNT_DIR" 2>/dev/null; then
    log "Image not mounted, mounting now..."

    # Check if image file exists
    if [ ! -f "$IMG_FILE" ]; then
        rom_no_mount image_missing "the modules image is missing" "Install this module and your other modules again."
    fi

    # Create mount point
    mkdir -p "$MNT_DIR"

    # Mount the ext4 image
    chcon u:object_r:ksu_file:s0 "$IMG_FILE" 2>/dev/null
    mount -t ext4 -o loop,rw,noatime "$IMG_FILE" "$MNT_DIR" || {
        rom_no_mount image_mount "the modules image could not be mounted" "Restart the phone. If this stays, install this module and your other modules again."
    }
    log "Image mounted successfully at $MNT_DIR"
else
    log "Image already mounted at $MNT_DIR"
fi

# ROM 13104: recover interrupted replacements before scanning module directories.
# Reclaim abandoned space and retirement names before attempting any
# recovery rename. Only .previous entries can hold a restorable copy.
for ROM_STAGE in "$MNT_DIR"/.stage.[A-Za-z]*; do
    if [ -d "$ROM_STAGE" ] && [ ! -L "$ROM_STAGE" ]; then
        rm -rf "$ROM_STAGE" || log "Cannot clear $ROM_STAGE"
    fi
done
for ROM_OLD in "$MNT_DIR"/.previous.[A-Za-z]*; do
    [ -d "$ROM_OLD" ] && [ ! -L "$ROM_OLD" ] || continue
    ROM_LIVE="$MNT_DIR/${ROM_OLD##*/.previous.}"
    if [ -d "$ROM_LIVE" ] && [ ! -L "$ROM_LIVE" ]; then
        # Move the obsolete copy out of the recovery namespace before
        # deleting any files. Leave failed deletions for the next boot.
        ROM_STAGE="$MNT_DIR/.stage.${ROM_LIVE##*/}"
        if [ -e "$ROM_STAGE" ] || [ -L "$ROM_STAGE" ] ||
           ! mv "$ROM_OLD" "$ROM_STAGE"; then
            log "Retaining $ROM_OLD for a later cleanup attempt"
        else
            rm -rf "$ROM_STAGE" || log "Cannot clear $ROM_STAGE"
        fi
        continue
    fi
    # Publication renames a directory. A file or link cannot establish that
    # publication succeeded. Preserve it without following or replacing it.
    if [ -e "$ROM_LIVE" ] || [ -L "$ROM_LIVE" ]; then
        ROM_CONFLICT="$MNT_DIR/.conflict.${ROM_LIVE##*/}"
        if [ -e "$ROM_CONFLICT" ] || [ -L "$ROM_CONFLICT" ] ||
           ! mv "$ROM_LIVE" "$ROM_CONFLICT"; then
            log "Cannot isolate $ROM_LIVE. Recovery copy retained at $ROM_OLD"
            continue
        fi
        log "Preserved unexpected image entry at $ROM_CONFLICT"
    fi
    mv "$ROM_OLD" "$ROM_LIVE" || log "Cannot recover $ROM_OLD"
done

# ROM: copies of removed modules (change 2) and Adreno GPU driver modules (change 1) are not mounted
# Only the image copy is retired. The mount binary resolves enabled IDs
# from the separate metadata tree and looks them up by exact directory name.
rom_retire_copy() {
    ROM_TRASH="$MNT_DIR/.stage.$ROM_ID"
    if [ -e "$ROM_TRASH" ] || [ -L "$ROM_TRASH" ] ||
       [ -e "$MNT_DIR/.previous.$ROM_ID" ] || [ -L "$MNT_DIR/.previous.$ROM_ID" ] ||
       ! mv "$ROM_C" "$ROM_TRASH"; then
        log "ERROR: cannot isolate stale image entry for $ROM_ID"
        return 1
    fi
    rm -rf "$ROM_TRASH" || log "$ROM_ID: isolated image entry retained for cleanup at boot"
}

rom_is_gpu() {
    for ROM_B in "$1" "$2"; do
        for ROM_V in "$ROM_B/vendor" "$ROM_B/system/vendor"; do
            for ROM_L in lib64 lib; do
                [ ! -f "$ROM_V/$ROM_L/egl/libGLESv2_adreno.so" ] || return 0
            done
        done
    done
    return 1
}

# The binary uses metadata directory iteration order as overlay priority.
# Keep that directory intact. Filter only its separate content lookups when
# an obsolete GPU image entry cannot be renamed.
# A reset can bypass the EXIT trap. Only unlink our own content links
# from views whose owner is gone. Leave other entries and live views alone.
rom_reap_views() {
    for ROM_STALE in "$1"/.content-k4-*-????????; do
        [ -d "$ROM_STALE" ] && [ ! -L "$ROM_STALE" ] || continue
        ROM_OWNER=${ROM_STALE##*/.content-k4-}
        ROM_OWNER=${ROM_OWNER%-????????}
        case "$ROM_OWNER" in ''|*[!0-9]*) continue ;; esac
        [ ! -d "/proc/$ROM_OWNER" ] || continue
        for ROM_LINK in "$ROM_STALE"/*; do
            [ -L "$ROM_LINK" ] || continue
            [ "$(readlink "$ROM_LINK")" = "$MNT_DIR/${ROM_LINK##*/}" ] || continue
            rm -f "$ROM_LINK" || log "Cannot remove stale link $ROM_LINK"
        done
        rmdir "$ROM_STALE" 2>/dev/null || log "Retaining nonempty view $ROM_STALE"
    done
}
rom_reap_views "$MODDIR"
rom_reap_views "$MNT_DIR"

ROM_VIEW=""
ROM_WHY="" # what the last failed step below needed; rom_no_mount names it
rom_build_view() {
    ROM_VIEW=$(mktemp -d "$1/.content-k4-$$-XXXXXXXX") || { ROM_WHY="no temporary folder could be made"; return 1; }
    for ROM_ENTRY in "$MNT_DIR"/*; do
        # The unfiltered collector follows directory links. Keep the same
        # eligible paths here without moving or deleting their targets.
        [ -d "$ROM_ENTRY" ] || continue
        # Match collect_enabled_modules() before consuming a link inode.
        # An excluded entry must never prevent an unrelated overlay loading.
        ROM_META="$MODULE_DIR_ROM/${ROM_ENTRY##*/}"
        [ -e "$ROM_META/module.prop" ] || continue
        [ ! -e "$ROM_META/disable" ] && [ ! -e "$ROM_META/skip_mount" ] || continue
        [ "$ROM_ENTRY" != "$ROM_C" ] || continue
        rom_is_gpu "$ROM_ENTRY" "$ROM_META" && continue
        ln -s "$ROM_ENTRY" "$ROM_VIEW/${ROM_ENTRY##*/}" || { ROM_WHY="a module could not be linked"; return 1; }
    done
    return 0
}

rom_clear_view() {
    [ -z "$ROM_VIEW" ] || rm -rf "$ROM_VIEW" || { ROM_WHY="a temporary folder could not be removed"; return 1; }
    ROM_VIEW=""
}

rom_exclude_gpu() {
    if [ -z "$ROM_VIEW" ]; then
        [ -d "$MODULE_DIR_ROM" ] || { ROM_WHY="the modules folder is missing"; return 1; }
        trap 'rom_clear_view' EXIT
        if ! rom_build_view "$MODDIR"; then
            rom_clear_view || return 1
            # The mounted ext4 image has its own inode pool. Retry there
            # once, rebuilding all eligible links before invoking the binary.
            log "Retrying filtered module view inside the mounted image"
            rom_build_view "$MNT_DIR" || return 1
        fi
    fi
    if [ -L "$ROM_VIEW/$ROM_ID" ]; then
        rm -f "$ROM_VIEW/$ROM_ID" || { ROM_WHY="a link could not be removed"; return 1; }
    fi
    log "$ROM_ID: excluded stale GPU copy from this mount pass"
}

# Mounting the old copy of a GPU driver can stop the phone from starting, so without the filter nothing is mounted.
rom_no_filter() {
    rom_no_mount gpu_filter "an old copy of the GPU driver module $ROM_ID could not be left out ($ROM_WHY)" "Free some storage space and restart the phone, or remove that module."
}

for ROM_C in "$MNT_DIR"/*; do
    [ -d "$ROM_C" ] || continue
    ROM_ID="${ROM_C##*/}"
    # The mount binary follows content links. An unresolved recovery
    # conflict can leave one live. Filter it without touching its target.
    if [ -L "$ROM_C" ]; then
        ROM_LINK_META="$MODULE_DIR_ROM/$ROM_ID"
        if [ -f /system/bin/gpudrv ] && [ -e "$ROM_LINK_META/module.prop" ] &&
           [ ! -e "$ROM_LINK_META/disable" ] && [ ! -e "$ROM_LINK_META/skip_mount" ] &&
           rom_is_gpu "$ROM_C" "$ROM_LINK_META"; then
            rom_exclude_gpu || rom_no_filter
        fi
        continue
    fi
    [ "$ROM_ID" = lost+found ] && continue
    if [ -d "$MODULE_DIR_ROM" ] && [ ! -d "$MODULE_DIR_ROM/$ROM_ID" ]; then
        rom_retire_copy || log "$ROM_ID: removed module has no active metadata, retry cleanup at boot"
        continue
    fi
    if [ -f /system/bin/gpudrv ]; then
        if rom_is_gpu "$ROM_C" "$MODULE_DIR_ROM/$ROM_ID"; then
            rom_retire_copy || rom_exclude_gpu || rom_no_filter
            log "$ROM_ID: Adreno GPU driver module, left to the ROM's GPU driver selector (image copy isolated)"
            echo "meta-overlayfs: $ROM_ID: Adreno GPU driver module, left to the ROM's GPU driver selector" > /dev/kmsg 2>/dev/null
        fi
    fi
done

# Binary path (architecture-specific binary selected during installation)
BINARY="$MODDIR/meta-overlayfs"

if [ ! -f "$BINARY" ]; then
    rom_no_mount binary_missing "a file of this module is missing" "Install this module again."
fi

# Special .rw handling
if [ -d "$RW_ROOT" ]; then
    log "Applying SELinux contexts for RW partition structures"

    for part in $PARTITIONS; do
        PART_DIR="$RW_ROOT/$part"
        REFERENCE_PATH="/$part"
        if [ -d "$PART_DIR" ] && [ -e "$REFERENCE_PATH" ]; then
            chcon --reference="$REFERENCE_PATH" "$PART_DIR" 2>/dev/null
            UPPER_DIR="$PART_DIR/upperdir"
            if [ -d "$UPPER_DIR" ]; then
                chcon --reference="$PART_DIR" "$UPPER_DIR" 2>/dev/null
            fi
            WORK_DIR="$PART_DIR/workdir"
            if [ -d "$WORK_DIR" ]; then
                chcon --reference="$PART_DIR" "$WORK_DIR" 2>/dev/null
            fi
        fi
    done
fi

# Set dual-directory environment variables
export MODULE_METADATA_DIR="$MODULE_DIR_ROM"
export MODULE_CONTENT_DIR="${ROM_VIEW:-$MNT_DIR}"

log "Metadata directory: $MODULE_METADATA_DIR"
log "Content directory: $MODULE_CONTENT_DIR"
log "Executing $BINARY"

# Execute the mount binary
"$BINARY"
EXIT_CODE=$?

if [ $EXIT_CODE -ne 0 ]; then
    rom_no_mount binary_failed "mounting ended with error $EXIT_CODE" "Turn off the module you installed last and restart the phone."
fi

log "Mount completed successfully"
exit 0
