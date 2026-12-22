# SUSFS runtime defaults (see module.prop). Only active while the bone-machine kernel patch is enabled, so a build
# with the stock kernel is unchanged. Turns on, by default and once per boot, the SUSFS capabilities the kernel
# compiles in but leaves inert - through ksud's own SUSFS interface, in KernelSU's own domain (u:r:ksu:s0). No new
# SELinux type is added: that domain already exists whenever the ReSukiSU kernel is loaded and is the one ksud's
# boot stages (and the metamodule install) run in.
if [ -f "$SRC_DIR/target/a52sxq/patches/kernel_bone_machine/disable" ]; then
    LOG "- Stock kernel in use, nothing to do"
    return 0
fi

SRC="$SRC_DIR/target/a52sxq/patches/susfs_defaults"
SYS="$WORK_DIR/system/system"

EVAL "cp -f \"$SRC/susfs_defaults\" \"$SYS/bin/susfs_defaults\"" || ABORT "susfs_defaults: script copy failed"
SET_METADATA "system" "system/bin/susfs_defaults" 0 2000 755 "u:object_r:system_file:s0"

EVAL "cp -f \"$SRC/k4_vector_policy\" \"$SYS/bin/k4_vector_policy\"" || ABORT "k4_vector_policy: script copy failed"
SET_METADATA "system" "system/bin/k4_vector_policy" 0 0 755 "u:object_r:system_file:s0"

# Boot hook: after boot_completed, a oneshot service in KernelSU's own domain applies the SUSFS defaults. It is a
# no-op on a non-KernelSU boot (the script checks ksud first). Mirrors ksu_metamodule's metamod_apply service.
RC="$SYS/etc/init/susfs_defaults.rc"
cat > "$RC" << 'RCEOF'
# SUSFS runtime defaults (target/a52sxq/patches/susfs_defaults). ksud's own boot-completed stage runs before this.
on property:sys.boot_completed=1
    start susfs_defaults

# KernelSU's own domain u:r:ksu:s0 (the domain ksud's boot stages and the metamodule install run in; it only exists
# while the KernelSU kernel's policy is loaded). The script turns the SUSFS toggles on through ksud. Bounded.
service susfs_defaults /system/bin/timeout 60 /system/bin/sh /system/bin/susfs_defaults
    user root
    group root
    seclabel u:r:ksu:s0
    oneshot
    disabled

# TWRP's /sdcard/TWRP folder (settings + backups) is what Native Detector reports as "Detected Magisk". It sits in
# credential-encrypted storage, so it is hidden from non-root apps once user 0's storage is unlocked.
on property:sys.user.0.ce_available=true
    start susfs_defaults_twrp

service susfs_defaults_twrp /system/bin/timeout 30 /system/bin/sh /system/bin/susfs_defaults twrp
    user root
    group root
    seclabel u:r:ksu:s0
    oneshot
    disabled
RCEOF
SET_METADATA "system" "system/etc/init/susfs_defaults.rc" 0 0 644 "u:object_r:system_file:s0"

LOG "- SUSFS runtime defaults on by default: /system/bin/susfs_defaults, applied once per boot in u:r:ksu:s0"
unset SRC SYS RC
