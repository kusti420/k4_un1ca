# Boot side of the KernelSU manager guard (see module.prop). Only with the kernels that carry KernelSU.
if [ -f "$SRC_DIR/target/a52sxq/patches/kernel_bone_machine/disable" ]; then
    LOG "- Stock kernel in use, nothing to do"
    return 0
fi
[ -f "$SRC_DIR/target/a52sxq/patches/first_boot_defaults/disable" ] && \
    ABORT "ksu_manager_fit: needs patches/first_boot_defaults (SecManagerRepair)"
grep -q -F '"sys.k4.ksu_uapi"' "$SRC_DIR/target/a52sxq/patches/first_boot_defaults/SecManagerRepair.smali" || \
    ABORT "ksu_manager_fit: SecManagerRepair.smali does not read sys.k4.ksu_uapi (run first_boot_defaults/src/build.sh)"
grep -q -F '.extra_preload/ReSukiSU/base.apk' "$SRC_DIR/target/a52sxq/patches/knox_kernel_compat/customize.sh" || \
    ABORT "ksu_manager_fit: knox_kernel_compat no longer stages /system/preload/ReSukiSU/base.apk"

SYS="$WORK_DIR/system/system"
EVAL "cp -f \"$SRC_DIR/target/a52sxq/patches/ksu_manager_fit/ksu_fit\" \"$SYS/bin/ksu_fit\"" || ABORT "ksu_manager_fit: copy failed"
SET_METADATA "system" "system/bin/ksu_fit" 0 2000 755 "u:object_r:system_file:s0"

cat > "$SYS/etc/init/ksu_fit.rc" << 'RCEOF'
# KernelSU manager guard (target/a52sxq/patches/ksu_manager_fit). u:r:ksu:s0 exists only while KernelSU is loaded;
# without it neither command starts and sys.k4.ksu_uapi stays empty, which means: leave the manager alone.
# exec, not start: SecManagerRepair reads the property when the boot finishes.
on post-fs-data
    exec u:r:ksu:s0 root root -- /system/bin/timeout 10 /system/bin/sh /system/bin/ksu_fit uapi

# SecManagerRepair sets sys.k4.ksu_manager after it has checked the installed manager, at boot and after each install.
on property:sys.user.0.ce_available=true && property:sys.k4.ksu_manager=*
    start ksu_fit_prefs

service ksu_fit_prefs /system/bin/timeout 20 /system/bin/sh /system/bin/ksu_fit prefs
    user root
    group root
    seclabel u:r:ksu:s0
    oneshot
    disabled
RCEOF
SET_METADATA "system" "system/etc/init/ksu_fit.rc" 0 0 644 "u:object_r:system_file:s0"

# sys.* and persist.sys.* are system_prop, which every app can read: "ksu" there gives KernelSU away. hma_config_prop
# (patches/hma_prop) is the existing type with exactly the access needed: set and read by system_server, no app, no
# shell. KernelSU's own domain, which sets sys.k4.ksu_uapi, may do everything. No new type or rule.
KF_PC="$SYS/etc/selinux/plat_property_contexts"
grep -q -x -F "(allow system_server hma_config_prop (property_service (set)))" "$SYS/etc/selinux/plat_sepolicy.cil" && \
    grep -q -E "^\(typeattributeset system_internal_property_type \((.* )?hma_config_prop[ )]" "$SYS/etc/selinux/plat_sepolicy.cil" || \
    ABORT "ksu_manager_fit: needs patches/hma_prop (hma_config_prop)"
[ -z "$(tail -c 1 "$KF_PC")" ] || echo >> "$KF_PC"
for p in sys.k4.ksu_uapi sys.k4.ksu_manager persist.sys.ksu_restored; do
    grep -q "^$p " "$KF_PC" || echo "$p u:object_r:hma_config_prop:s0 exact string" >> "$KF_PC"
    grep -q -x -F "$p u:object_r:hma_config_prop:s0 exact string" "$KF_PC" || ABORT "ksu_manager_fit: $p has another label"
done
LOG "- KernelSU manager guard: /system/bin/ksu_fit"
unset SYS KF_PC p
