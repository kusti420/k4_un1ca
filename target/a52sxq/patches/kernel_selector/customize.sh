SKIPUNZIP=1

# Kernel selector (Settings > K4_UN1CA Settings > UI > Kernel), see module.prop. Build-time part 1: checks the inputs,
# so a build with a broken kernel list stops here and not at the end, and gives Settings what it needs to install a
# kernel through TWRP. Part 2, the packages and the installed manifest, is package.sh, sourced from
# target/a52sxq/post_mods.sh (after the ROM patches and mods that still rewrite boot.img / vendor_boot.img).
#
# Switch path (KernelSelectorActivity in unica/mods/settings, the same key-free TWRP install as the in-ROM updater,
# target/a52sxq/patches/ota_updater Ota.installAndReboot): Settings checks the free space, verifies the built-in package's sha256, stages it
# in /cache/recovery (or, /cache too full, in /data/ota_package: TWRP 3.7.1 reads it without the user's credentials; CE
# storage stays locked in TWRP), always also
# this build's own kernel as /data/ota_package/kernel-<default>-restore.zip, writes /cache/recovery/openrecoveryscript
# (param flag reset first, install, reboot) and reboots to recovery. There are no A/B slots: a kernel that does not
# start cannot roll itself back, the restore zip in /data/ota_package is the way back (flash it from TWRP).
# A ROM update keeps the selected kernel: twrp/keep-kernel.sh, shipped in the ROM zip and run by its updater-script
# after the ROM's own images are written (target/a52sxq/installer/customize.sh adds it, lib.sh KSEL_KEEP_EDIFY).
# Settings runs as system_app (SecSettings, android.uid.system): DAC is fine (/data/ota_package and /cache/recovery
# are system:cache 0770), SELinux needs the rules below (stock gives them to system_server, gmscore, uncrypt and
# priv_app only; the ota_updater patch adds them for the SystemUpdater app's domains).
KSEL_DIR="$MODPATH"
# shellcheck source=/dev/null
source "$KSEL_DIR/lib.sh"

KSEL_MSG="$(KSEL_CHECK_CONF "$KSEL_DIR/kernels.conf")" || ABORT "kernel_selector: kernels.conf: $KSEL_MSG"
for f in twrp/updater-script.in twrp/verify.sh twrp/README.txt.in twrp/keep-kernel.sh package.sh; do
    [ -f "$KSEL_DIR/$f" ] || ABORT "kernel_selector: $f missing"
done
[ -f "$SRC_DIR/prebuilts/bootable/deprecated-ota/updater" ] || ABORT "kernel_selector: prebuilts/bootable/deprecated-ota/updater missing"
[ ! -f "$SRC_DIR/target/$TARGET_CODENAME/patches/kernel_bone_machine/disable" ] || \
    ABORT "kernel_selector: needs patches/kernel_bone_machine (its kernel is the default entry)"
# part 2 must run, or Settings would offer a manifest-less, package-less selector (it hides itself, but say so here)
grep -q '^ *source "\$SRC_DIR/target/a52sxq/patches/kernel_selector/package.sh"$' "$SRC_DIR/target/$TARGET_CODENAME/post_mods.sh" || \
    ABORT "kernel_selector: target/$TARGET_CODENAME/post_mods.sh does not source kernel_selector/package.sh"
for id in $(KSEL_IDS "$KSEL_DIR/kernels.conf"); do
    [ "$(KSEL_GET "$KSEL_DIR/kernels.conf" "$id" source)" = "prebuilt" ] || continue
    if [ "$(KSEL_GET "$KSEL_DIR/kernels.conf" "$id" enabled)" = 1 ]; then
        KSEL_MSG="$(KSEL_CHECK_PREBUILT "$KSEL_DIR" "$KSEL_DIR/kernels.conf" "$id")" || ABORT "kernel_selector: $KSEL_MSG"
        LOG "- kernel_selector: $id enabled ($(KSEL_GET "$KSEL_DIR/kernels.conf" "$id" file))"
    else
        LOG "- kernel_selector: $id wired but disabled (not shipped, hidden in Settings)"
    fi
done

CIL="$WORK_DIR/system/system/etc/selinux/plat_sepolicy.cil"
[ -f "$CIL" ] || ABORT "kernel_selector: plat_sepolicy.cil not found"
for t in system_app ota_package_file cache_recovery_file cache_file; do
    grep -q -x -F "(type $t)" "$CIL" || ABORT "kernel_selector: type $t not in plat_sepolicy.cil"
done
[ -z "$(tail -c 1 "$CIL")" ] || echo >> "$CIL"
for RULE in \
    "(allow system_app ota_package_file (dir (ioctl read write getattr lock open watch watch_reads add_name remove_name search)))" \
    "(allow system_app ota_package_file (file (ioctl read write create getattr setattr lock append map unlink rename open watch watch_reads)))" \
    "(allow system_app cache_file (dir (getattr search)))" \
    "(allow system_app cache_recovery_file (dir (ioctl read write getattr lock open add_name remove_name search)))" \
    "(allow system_app cache_recovery_file (file (ioctl read write create getattr setattr lock append link unlink rename open)))"; do
    grep -q -x -F "$RULE" "$CIL" || echo "$RULE" >> "$CIL"
    grep -q -x -F "$RULE" "$CIL" || ABORT "kernel_selector: sepolicy rule missing: $RULE"
done
# /system/etc/kernels gets its own file type: system_file under /system/etc is listable and readable by every app
# (appdomain system_file r_dir_perms), which would hand any app kernels.conf and the package names. Same mechanism as
# k4_kbhealth: CIL appended to plat_sepolicy.cil, the type added to the platform's single file_type / system_file_type
# statements, the contexts appended to plat_file_contexts (package.sh also labels the files with SET_METADATA).
KSEL_SE="$KSEL_DIR/sepolicy"
KSEL_FC="$WORK_DIR/system/system/etc/selinux/plat_file_contexts"
for f in kernel_pkg.cil file_contexts; do
    [ -s "$KSEL_SE/$f" ] || ABORT "kernel_selector: sepolicy/$f missing"
done
[ -f "$KSEL_FC" ] || ABORT "kernel_selector: plat_file_contexts not found"
if ! grep -q -x -F "(type kernel_pkg_file)" "$CIL"; then
    grep -q -E "kernel_pkg_file" "$CIL" && ABORT "kernel_selector: plat_sepolicy.cil already mentions kernel_pkg_file without its type"
    grep -q -E "^/\(system\|system/system\)/etc/kernels|^/system/etc/kernels" "$KSEL_FC" && \
        ABORT "kernel_selector: plat_file_contexts already has /system/etc/kernels"
    grep -q -E "^\(typeattributeset " "$KSEL_SE/kernel_pkg.cil" && \
        ABORT "kernel_selector: sepolicy/kernel_pkg.cil must not carry typeattributeset statements (merged below)"
    # every name in the 2nd/3rd place of a rule must be declared by the platform policy or by kernel_pkg.cil itself
    KSEL_OWN="$(sed -n "s/^(type \([a-z_]*\))$/\1/p" "$KSEL_SE/kernel_pkg.cil")"
    for t in $(grep -E "^\(allow " "$KSEL_SE/kernel_pkg.cil" | cut -d " " -f 2,3 | tr " " "\n" | sort -u); do
        grep -q -x -F "$t" <<< "$KSEL_OWN" && continue
        grep -q -x -F -e "(type $t)" -e "(typeattribute $t)" "$CIL" || ABORT "kernel_selector: type $t not in plat_sepolicy.cil, review sepolicy/kernel_pkg.cil"
    done
    for a in file_type system_file_type; do
        grep -q -x -F "(typeattribute $a)" "$CIL" || ABORT "kernel_selector: attribute $a not in plat_sepolicy.cil"
        [ "$(grep -c "^(typeattributeset $a (" "$CIL")" = 1 ] || ABORT "kernel_selector: no single $a attribute set in plat_sepolicy.cil"
        sed -i "s/^(typeattributeset $a (/(typeattributeset $a (kernel_pkg_file /" "$CIL"
        grep -q "^(typeattributeset $a (kernel_pkg_file " "$CIL" || ABORT "kernel_selector: failed to extend $a"
        [ "$(grep -c "^(typeattributeset $a (" "$CIL")" = 1 ] || ABORT "kernel_selector: $a attribute set duplicated"
    done
    cat "$KSEL_SE/kernel_pkg.cil" >> "$CIL"
    [ -z "$(tail -c 1 "$KSEL_FC")" ] || echo >> "$KSEL_FC"
    cat "$KSEL_SE/file_contexts" >> "$KSEL_FC"
fi
grep -q -x -F "(allow system_app kernel_pkg_file (file (getattr open read)))" "$CIL" || ABORT "kernel_selector: kernel_pkg_file rules missing from plat_sepolicy.cil"
grep -q -E "^\(typeattributeset file_type \((.* )?kernel_pkg_file[ )]" "$CIL" && \
    grep -q -E "^\(typeattributeset system_file_type \((.* )?kernel_pkg_file[ )]" "$CIL" || \
    ABORT "kernel_selector: kernel_pkg_file is not in file_type / system_file_type"
grep -q "kernel_pkg_file" "$KSEL_FC" || ABORT "kernel_selector: plat_file_contexts entry missing"
# no rule may hand the type to an app domain (the point of the type)
grep -E "^\(allow (appdomain|untrusted_app[a-z_0-9]*|priv_app|platform_app|isolated_app|ephemeral_app|shell) kernel_pkg_file " "$CIL" && \
    ABORT "kernel_selector: an app domain was granted kernel_pkg_file"
LOG "- kernel_selector: /system/etc/kernels is kernel_pkg_file (system_app only)"
LOG "- kernel_selector: inputs checked, system_app may stage kernels in /data/ota_package and write the TWRP script"
unset KSEL_DIR KSEL_MSG CIL RULE f t id a KSEL_SE KSEL_FC KSEL_OWN
unset -f KSEL_IDS KSEL_GET KSEL_ROM_ID KSEL_CHECK_CONF KSEL_CHECK_PREBUILT KSEL_KEEP_EDIFY KSEL_KEEP_PROP
