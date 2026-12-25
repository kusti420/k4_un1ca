#!/system/bin/sh
############################################
# meta-overlayfs metainstall.sh
# Module installation hook for ext4 image support
############################################
#
# Modified for the K4_UN1CA ROM (Galaxy A52s 5G), 2026-10-24, kusti420. Upstream: meta-overlayfs v1.3.1,
# github.com/KernelSU-Modules-Repo/meta-overlayfs commit 7143eb79 (metamodule/metainstall.sh), GPL-3.0; this
# modified file is under the same licence. Changes (marked "ROM"):
#   1. set_perm was called with a mode in the SELinux-context argument (set_perm <path> 0 0 0755 0644), so its
#      chcon failed ("chcon: invalid context: 0644") and the image's mnt/ and mnt/<id> directories stayed
#      "unlabeled". They now get set_perm's default context.
#   2. Adreno GPU driver modules (lib64/egl/libGLESv2_adreno.so or lib/egl/libGLESv2_adreno.so under vendor/ or
#      system/vendor/) are not copied into the image on a ROM with a GPU driver selector
#      (/system/bin/gpudrv): the selector imports them with the stock SELinux labels, an allowlist and a
#      trial boot that falls back to the stock driver. Mounted from here they kept KernelSU's default label
#      vendor_file, which SurfaceFlinger may not read (same_process_hal_file is needed): SurfaceFlinger aborted on
#      every start ("couldn't find an OpenGL ES implementation") and the phone looped into recovery.
#   3. A directory of the module that also exists on the partition gets the partition directory's label (an
#      overlayfs merged directory shows the label of the topmost layer: the module's lib64/hw, labeled vendor_file,
#      hid the stock vendor_hal_file directory). Files keep the labels the module gave them, as before.
#   4. Every refused install prints its reason (rom_refuse), so the manager's install screen shows it.

# Constants
IMG_FILE="/data/adb/metamodule/modules.img"
MNT_DIR="/data/adb/metamodule/mnt"

# Ensure ext4 image is mounted
ensure_image_mounted() {
    if ! mountpoint -q "$MNT_DIR" 2>/dev/null; then
        ui_print "- Mounting modules image"
        mkdir -p "$MNT_DIR"
        chcon u:object_r:ksu_file:s0 "$IMG_FILE" 2>/dev/null
        mount -t ext4 -o loop,rw,noatime "$IMG_FILE" "$MNT_DIR" || {
            abort "! Failed to mount modules image"
        }
        ui_print "- Image mounted successfully"
    else
        ui_print "- Image already mounted"
    fi
}

# ROM: end an install that has not touched the installed module, with the reason on the install screen (change 4)
rom_refuse() {
    ui_print "! $1"
    ui_print "! Module not installed."
    exit 1
}

# ROM: a module that carries an Adreno GPU driver set, on a ROM whose GPU driver selector handles those (change 2)
rom_gpu_driver_module() {
    [ -f /system/bin/gpudrv ] || return 1
    for rom_v in "$1/vendor" "$1/system/vendor"; do
        for rom_l in lib64 lib; do
            [ -f "$rom_v/$rom_l/egl/libGLESv2_adreno.so" ] && return 0
        done
    done
    return 1
}

# ROM: directories that exist on the partition take its label (change 3); $1 = image copy, $2 = partition root
rom_dir_labels() {
    command -v chcon >/dev/null 2>&1 || return 0
    [ -d "$1" ] && [ ! -L "$1" ] || return 0
    find "$1" -type d | while IFS= read -r ROM_D; do
        ROM_R="${ROM_D#"$1"}"
        ROM_P="$2$ROM_R"
        if [ -d "$ROM_P" ] && [ ! -L "$ROM_P" ]; then
            chcon --reference="$ROM_P" "$ROM_D" 2>/dev/null || true
        fi
    done
}

# Determine whether this module should be moved into the ext4 image.
# We only relocate payloads that expose system/ overlays and do not opt out via skip_mount.
module_requires_overlay_move() {
    if [ -f "$MODPATH/skip_mount" ]; then
        ui_print "- skip_mount flag detected; keeping files under /data/adb/modules"
        return 1
    fi

    if rom_gpu_driver_module "$MODPATH"; then
        ui_print "- Adreno GPU driver module: not mounted by meta-overlayfs. The ROM's GPU driver selector"
        ui_print "  imports it on the next boot and tries it once (stock driver again if that boot fails):"
        ui_print "  Settings > K4_UN1CA > UI > GPU driver"
        return 1
    fi

    if [ ! -d "$MODPATH/system" ]; then
        ui_print "- No system/ directory detected; keeping files under /data/adb/modules"
        return 1
    fi

    return 0
}

# Copy SELinux contexts from src tree to destination by mirroring each entry.
copy_selinux_contexts() {
    command -v chcon >/dev/null 2>&1 || return 0

    SRC="$1"
    DST="$2"

    if [ -z "$SRC" ] || [ -z "$DST" ] || [ ! -e "$SRC" ] || [ ! -e "$DST" ]; then
        return 0
    fi

    CHCON_FLAG=""
    if [ -L "$SRC" ]; then
        CHCON_FLAG="-h"
    fi
    chcon $CHCON_FLAG --reference="$SRC" "$DST" 2>/dev/null || true

    find "$SRC" -print | while IFS= read -r PATH_SRC; do
        if [ "$PATH_SRC" = "$SRC" ]; then
            continue
        fi
        REL_PATH="${PATH_SRC#"${SRC}/"}"
        PATH_DST="$DST/$REL_PATH"
        if [ -e "$PATH_DST" ] || [ -L "$PATH_DST" ]; then
            CHCON_FLAG=""
            if [ -L "$PATH_SRC" ]; then
                CHCON_FLAG="-h"
            fi
            chcon $CHCON_FLAG --reference="$PATH_SRC" "$PATH_DST" 2>/dev/null || true
        fi
    done
}

# Only complete trees may have a recovery name. After publication the
# staging name is free again and boot can safely discard its contents.
rom_discard_previous() {
    [ -e "$ROM_OLD" ] || [ -L "$ROM_OLD" ] || return 0
    [ ! -e "$1" ] && [ ! -L "$1" ] &&
        mv "$ROM_OLD" "$1" && rm -rf "$1"
}

# Post-installation: move partition directories to ext4 image
post_install_to_image() {
    ui_print "- Copying module content to image"

    # ROM: no fifth argument, it is the SELinux context (change 1)
    set_perm "$MNT_DIR" 0 0 0755

    # ROM 13104: build a complete replacement away from the live tree.
    ROM_LIVE="$MNT_DIR/$MODID"
    ROM_OLD="$MNT_DIR/.previous.$MODID"
    MOD_IMG_DIR="$MNT_DIR/.stage.$MODID"
    mkdir "$MOD_IMG_DIR" || abort "! Cannot stage $MODID. Check free space and reboot before retrying."
    set_perm "$MOD_IMG_DIR" 0 0 0755

    # Move all partition directories
    for partition in system vendor product system_ext odm oem; do
        if [ -d "$MODPATH/$partition" ]; then
            ui_print "- Copying $partition/"
            cp -af "$MODPATH/$partition" "$MOD_IMG_DIR/" || {
                rm -rf "$MOD_IMG_DIR"
                abort "! Failed to copy $partition for $MODID. Check space in the modules image."
            }
            copy_selinux_contexts "$MODPATH/$partition" "$MOD_IMG_DIR/$partition"
            rom_dir_labels "$MOD_IMG_DIR/$partition" "/$partition"
        fi
    done

    if [ -e "$ROM_OLD" ] || [ -L "$ROM_OLD" ] || [ -L "$ROM_LIVE" ]; then
        rm -rf "$MOD_IMG_DIR"
        abort "! Unexpected previous image entry for $MODID. Reboot before retrying."
    fi
    if [ -e "$ROM_LIVE" ]; then
        mv "$ROM_LIVE" "$ROM_OLD" || {
            rm -rf "$MOD_IMG_DIR"
            abort "! Cannot save previous image entry for $MODID"
        }
    fi
    if ! mv "$MOD_IMG_DIR" "$ROM_LIVE"; then
        if [ -d "$ROM_OLD" ]; then
            mv "$ROM_OLD" "$ROM_LIVE" || ui_print "! Previous entry retained for recovery at boot"
        fi
        rm -rf "$MOD_IMG_DIR"
        abort "! Cannot publish image entry for $MODID"
    fi
    rom_discard_previous "$MOD_IMG_DIR" || ui_print "! Previous image cleanup deferred to boot"
}

# REPLACE
mark_replace() {
	replace_target="$1"
	mkdir -p "$replace_target"
	setfattr -n trusted.overlay.opaque -v y "$replace_target"
}

ui_print "- Using meta-overlayfs metainstall"

# BakaSU installer.sh updates live metadata before our image copy. Keep a
# private snapshot outside TMPDIR (removed by install_module) until commit.
ROM_SAVED=""
rom_restore_metadata() {
    [ -n "$ROM_SAVED" ] || return 0
    if [ -L "$ROM_METADATA" ]; then
        ui_print "! Metadata path changed. Backup retained at $ROM_SAVED"
        return 1
    fi
    if [ "$ROM_EXISTED" = yes ] && [ ! -e "$ROM_METADATA" ]; then
        # Boot retires the image if this directory disappears. Avoid
        # enabling a partial module when unsaved files also disappeared.
        if ! mkdir "$ROM_METADATA" || [ "$ROM_COMPLETE" != yes ]; then
            ui_print "! Module directory lost. Backup retained at $ROM_SAVED"
            return 1
        fi
    fi
    ROM_ERROR=""
    for ROM_KEY in disable remove module.prop update; do
        # mv treats directories (including links to directories) as a
        # destination container. Never put the backup inside one.
        ROM_DEST="$ROM_METADATA/$ROM_KEY"
        if [ -L "$ROM_DEST" ]; then
            rm -f "$ROM_DEST" || { ROM_ERROR=1; continue; }
        elif [ -d "$ROM_DEST" ]; then
            rmdir "$ROM_DEST" || { ROM_ERROR=1; continue; }
        fi
        if [ -f "$ROM_SAVED/$ROM_KEY" ]; then
            mv -f "$ROM_SAVED/$ROM_KEY" "$ROM_METADATA/$ROM_KEY" || ROM_ERROR=1
        else
            rm -f "$ROM_METADATA/$ROM_KEY" || ROM_ERROR=1
        fi
    done
    if [ "$ROM_EXISTED" = no ] && [ -d "$ROM_METADATA" ]; then
        rmdir "$ROM_METADATA" 2>/dev/null || ui_print "! Preserved remaining module files"
    fi
    if [ -n "$ROM_ERROR" ]; then
        ui_print "! Metadata recovery incomplete. Backup retained at $ROM_SAVED"
    else
        rmdir "$ROM_SAVED"
    fi
}

# ksud pre-extracts the selected update before calling this hook. Even a
# failed snapshot would otherwise leave that directory queued for boot.
rom_discard_attempt() {
    rm -rf "${NVBASE:?}/modules_update/${KSU_MODULE:?}" ||
        ui_print "! Failed to discard incomplete module update"
}

if [ "${BOOTMODE:-}" = true ] && [ -n "${KSU_MODULE:-}" ] && [ -n "${NVBASE:-}" ]; then
    case "$KSU_MODULE" in [!A-Za-z]*|*[!A-Za-z0-9._-]*) ui_print "! Invalid module id"; exit 1 ;; esac
    trap 'rom_discard_attempt' EXIT
    ROM_METADATA="$NVBASE/modules/$KSU_MODULE"
    [ ! -L "$ROM_METADATA" ] || rom_refuse "$ROM_METADATA is a link, not a folder. Remove it first."
    ROM_EXISTED=no
    ROM_COMPLETE=yes
    if [ -d "$ROM_METADATA" ]; then
        ROM_EXISTED=yes
        for ROM_ENTRY in "$ROM_METADATA"/* "$ROM_METADATA"/.[!.]* "$ROM_METADATA"/..?*; do
            [ -e "$ROM_ENTRY" ] || [ -L "$ROM_ENTRY" ] || continue
            case "${ROM_ENTRY##*/}" in
                disable|remove|module.prop|update) ;;
                *) ROM_COMPLETE=no; break ;;
            esac
        done
    fi
    ROM_SAVED=$(mktemp -d "$NVBASE/.module-state-XXXXXXXX") || rom_refuse "Cannot save the installed version. Is the storage full?"
    for ROM_KEY in disable remove module.prop update; do
        ROM_FILE="$ROM_METADATA/$ROM_KEY"
        if [ -e "$ROM_FILE" ] || [ -L "$ROM_FILE" ]; then
            if [ ! -f "$ROM_FILE" ] || [ -L "$ROM_FILE" ] ||
               ! cp -p "$ROM_FILE" "$ROM_SAVED/$ROM_KEY"; then
                rm -rf "$ROM_SAVED"
                ui_print "! Cannot save previous module metadata"
                exit 1
            fi
            chcon --reference="$ROM_FILE" "$ROM_SAVED/$ROM_KEY" 2>/dev/null || true
        fi
    done
    # customize.sh may replace EXIT or exit early. Run its cleanup before
    # touching the image, with the rollback handler in the parent shell.
    if ! touch "$ROM_SAVED/pending"; then
        rm -rf "$ROM_SAVED"
        rom_refuse "Cannot save the installed version. Is the storage full?"
    fi
    trap 'rom_discard_attempt; rom_restore_metadata' EXIT
    ROM_RC=0
    (
        # ksud already extracted the archive. Remember whether customize.sh
        # is required before install_module clears the staging directory.
        ROM_CUSTOM="$NVBASE/modules_update/$KSU_MODULE/customize.sh"
        ROM_CUSTOM_SUM=""
        if [ -f "$ROM_CUSTOM" ]; then
            ROM_CUSTOM_SUM=$(sha256sum "$ROM_CUSTOM") && [ -n "$ROM_CUSTOM_SUM" ] ||
                rom_refuse "Cannot read the module's install script. Copy the ZIP to the phone again."
        fi
        # Both extractions can overwrite the script. Check the first before
        # deciding SKIPUNZIP and the second before sourcing the script.
        rom_check_custom() {
            [ -n "$ROM_CUSTOM_SUM" ] || return 0
            [ -f "$ROM_CUSTOM" ] && ROM_READ_SUM=$(sha256sum "$ROM_CUSTOM") &&
                [ "$ROM_READ_SUM" = "$ROM_CUSTOM_SUM" ] ||
                abort "! Module customization changed during extraction"
        }
        # BakaSU installer.sh ignores the full extraction status. A partial
        # tree can still contain module.prop and retire a working overlay.
        # Leave optional file probes and module-owned unzip calls alone.
        unzip() {
            # The first extraction selects the directory that install_module
            # clears. Reject a short write or another ID before that removal.
            if [ "$#" = 5 ] && [ "$1" = -o ] && [ "$2" = "$ZIPFILE" ] &&
               [ "$3" = module.prop ] && [ "$4" = -d ] && [ "$5" = "$TMPDIR" ]; then
                if ! command unzip "$@" ||
                   [ "$(grep_prop id "$TMPDIR/module.prop")" != "$KSU_MODULE" ]; then
                    MODPATH="$NVBASE/modules_update/$KSU_MODULE"
                    abort "! Cannot confirm module selection"
                fi
                return 0
            fi
            # Missing SKIPUNZIP would extract the whole archive and then
            # run the script against files it never requested.
            if [ -n "$ROM_CUSTOM_SUM" ] && [ "$#" = 5 ] &&
               [ "$1" = -o ] && [ "$2" = "$ZIPFILE" ] && [ "$3" = customize.sh ] &&
               [ "$4" = -d ] && [ "$5" = "$NVBASE/modules_update/$KSU_MODULE" ]; then
                command unzip "$@" || abort "! Cannot extract module customization"
                rom_check_custom
                if grep -q '^SKIPUNZIP=1$' "$ROM_CUSTOM"; then unset -f unzip; fi
                return 0
            fi
            if [ "$#" = 6 ] && [ "$1" = -o ] && [ "$2" = "$ZIPFILE" ] &&
               [ "$3" = -x ] && [ "$4" = 'META-INF/*' ] &&
               [ "$5" = -d ] && [ "$6" = "$NVBASE/modules_update/$KSU_MODULE" ]; then
                unset -f unzip
                command unzip "$@" || abort "! Module extraction failed"
                rom_check_custom
            else
                command unzip "$@"
            fi
        }
        install_module || abort "! Module installer failed"
        if [ "$MODID" != "$KSU_MODULE" ] || [ "$MODPATH" != "$NVBASE/modules_update/$KSU_MODULE" ]; then
            abort "! Module identity differs from installer selection"
        fi
        # The pinned installer ignores errors from mktouch, rm and cp.
        # Check its writes before module EXIT cleanup can apply preferences.
        [ -d "$ROM_METADATA" ] && [ ! -L "$ROM_METADATA" ] &&
            [ -f "$ROM_METADATA/update" ] && [ ! -L "$ROM_METADATA/update" ] &&
            [ -f "$ROM_METADATA/module.prop" ] && [ ! -L "$ROM_METADATA/module.prop" ] &&
            [ -f "$MODPATH/module.prop" ] &&
            cmp -s "$MODPATH/module.prop" "$ROM_METADATA/module.prop" ||
            abort "! Cannot confirm module metadata for $MODID"
        for ROM_KEY in disable remove; do
            if [ -e "$ROM_METADATA/$ROM_KEY" ] || [ -L "$ROM_METADATA/$ROM_KEY" ]; then
                abort "! Cannot clear $ROM_KEY for $MODID"
            fi
        done
        rm -f "$ROM_SAVED/pending" || rom_refuse "Cannot finish the install. Is the storage full or read-only?"
    ) || ROM_RC=$?
    if [ -e "$ROM_SAVED/pending" ]; then
        rm -f "$ROM_SAVED/pending"
        if [ "$ROM_RC" = 0 ]; then
            ui_print "! The module's install script ended early. Module not installed."
            ROM_RC=1
        fi
    fi
    if [ "$ROM_RC" != 0 ]; then
        exit "$ROM_RC"
    fi
    MODID=$KSU_MODULE
    MODPATH="$NVBASE/modules_update/$MODID"
else
    install_module || abort "! Module installer failed"
fi

# ksud still needs the staged module.prop after this hook returns. Never
# replace or retire a working overlay if that later copy cannot succeed.
case "$MODID" in ''|[!A-Za-z]*|*[!A-Za-z0-9._-]*) abort "! Invalid module id" ;; esac
[ -n "$MODPATH" ] && [ -s "$MODPATH/module.prop" ] && [ -f "$MODPATH/module.prop" ] ||
    abort "! Missing staged module.prop for $MODID"
if [ -n "$ROM_SAVED" ]; then
    # EXIT cleanup ran after the installer checks. ksud uses fs::copy,
    # which can truncate the source when both names share an inode.
    [ ! -L "$MODPATH" ] && [ ! -L "$MODPATH/module.prop" ] &&
        [ ! -L "$ROM_METADATA" ] && [ ! -L "$ROM_METADATA/module.prop" ] &&
        [ -f "$ROM_METADATA/module.prop" ] &&
        [ ! "$MODPATH/module.prop" -ef "$ROM_METADATA/module.prop" ] ||
        abort "! Invalid metadata copy paths for $MODID"
fi
awk -v expected="$MODID" '
    /^id=/ {
        count++
        value = substr($0, 4)
        sub(/[[:space:]]+$/, "", value)
        sub(/^[[:space:]]+/, "", value)
    }
    END { exit !(count == 1 && value == expected) }
' "$MODPATH/module.prop" || abort "! Invalid staged module identity for $MODID"

if module_requires_overlay_move; then
    ensure_image_mounted
    post_install_to_image
else
    # ROM 13104: a cold image can still contain an earlier overlay or
    # a pending recovery entry. Neither belongs to the new non-overlay install.
    if [ -f "$IMG_FILE" ] || mountpoint -q "$MNT_DIR" 2>/dev/null; then
        ensure_image_mounted
        ROM_LIVE="${MNT_DIR:?}/$MODID"
        ROM_STAGE="$MNT_DIR/.stage.$MODID"
        ROM_OLD="$MNT_DIR/.previous.$MODID"
        rm -rf "$ROM_STAGE" || abort "! Cannot clear staged image entry for $MODID"
        # If publication was interrupted, .previous may be the only working
        # copy. Never delete it in place where boot recovery could restore a
        # half-removed tree. A live entry takes precedence over an older copy.
        if [ -e "$ROM_LIVE" ] || [ -L "$ROM_LIVE" ]; then
            if [ -d "$ROM_OLD" ] && { [ -L "$ROM_LIVE" ] || [ ! -d "$ROM_LIVE" ]; }; then
                abort "! Conflicting image entry for $MODID. Reboot for recovery."
            fi
            rom_discard_previous "$ROM_STAGE" || abort "! Cannot clear previous image entry for $MODID"
            ROM_RETIRE="$ROM_LIVE"
        else
            ROM_RETIRE="$ROM_OLD"
        fi
        if [ -e "$ROM_RETIRE" ] || [ -L "$ROM_RETIRE" ]; then
            mv "$ROM_RETIRE" "$ROM_STAGE" || abort "! Cannot retire old image entry for $MODID"
            rm -rf "$ROM_STAGE" || ui_print "! Retired entry will be cleaned at boot"
            ui_print "- Removed the copy of an earlier install from the modules image"
        fi
    fi
    ui_print "- Skipping move to modules image"
fi

if [ -n "$ROM_SAVED" ]; then
    trap - EXIT
    rm -rf "$ROM_SAVED" || ui_print "! Could not clean metadata backup"
fi
ui_print "- Installation complete"
