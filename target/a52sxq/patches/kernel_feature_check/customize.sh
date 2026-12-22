# See module.prop. Report only: nothing here changes how the kernel or any feature is configured.
SRC="$SRC_DIR/target/a52sxq/patches/kernel_feature_check"
SYS="$WORK_DIR/system/system"
CIL="$SYS/etc/selinux/plat_sepolicy.cil"
VCIL="$WORK_DIR/vendor/etc/selinux/vendor_sepolicy.cil"

# Tester command and the boot-time check (one line to logcat tag KernelCheck + sys.kernel_check.* properties)
EVAL "cp -f \"$SRC/kernel_check\" \"$SYS/bin/kernel_check\"" || ABORT "kernel_feature_check: diag copy failed"
SET_METADATA "system" "system/bin/kernel_check" 0 2000 755 "u:object_r:system_file:s0"
EVAL "cp -f \"$SRC/kernel_check.rc\" \"$SYS/etc/init/kernel_check.rc\"" || ABORT "kernel_feature_check: rc copy failed"
SET_METADATA "system" "system/etc/init/kernel_check.rc" 0 0 644 "u:object_r:system_file:s0"

# SELinux: a small enforcing domain for the check. The init shell domain (sec_system_init_shell) cannot read
# /proc/version, kallsyms, config.gz, cgroups or most of sysfs, and cannot set system_prop. init compiles the split
# policy at boot, so a rule naming a type that does not exist would stop the boot: check every type first.
[ -f "$CIL" ] || ABORT "kernel_feature_check: plat_sepolicy.cil not found"
[ -f "$VCIL" ] || ABORT "kernel_feature_check: vendor_sepolicy.cil not found"
if ! grep -q -x -F "(type kernel_check)" "$CIL"; then
    for t in init shell_exec toolbox_exec system_file proc_version proc proc_kallsyms proc_modules config_gz proc_cgroups sysfs \
        sysfs_btf configfs property_socket system_prop usb_uvc_enabled_prop bootloader_prop; do
        grep -q -x -F "(type $t)" "$CIL" || ABORT "kernel_feature_check: type $t not in plat_sepolicy.cil, review sepolicy.cil"
    done
    # secilc rejects a second typeattributeset for an attribute, so extend the existing domain set
    [ "$(grep -c "^(typeattributeset domain (" "$CIL")" = 1 ] || ABORT "kernel_feature_check: no single domain attribute set in plat_sepolicy.cil"
    sed -i "s/^(typeattributeset domain (/(typeattributeset domain (kernel_check /" "$CIL"
    grep -q "^(typeattributeset domain (kernel_check " "$CIL" || ABORT "kernel_feature_check: failed to add kernel_check to domain"
    SEPOLICY_ADD_TO_ATTRIBUTE "$CIL" coredomain kernel_check
    # its own property type for sys.kernel_check.* (it used to set any system_prop): a platform-private system property
    # (init's property area + dumpstate via property_type; shell reads it in sepolicy.cil). It is also an INTERNAL type
    # (system_internal_property_type, like abyss_config_prop): no ordinary app may read sys.kernel_check.id (the exact
    # kernel build) or .missing; only kernel_check and the shell have a rule on it
    for a in property_type system_property_type system_internal_property_type; do
        [ "$(grep -c "^(typeattributeset $a (" "$CIL")" = 1 ] || ABORT "kernel_feature_check: no single $a attribute set in plat_sepolicy.cil"
        sed -i "s/^(typeattributeset $a (/(typeattributeset $a (kernel_check_prop /" "$CIL"
        grep -q "^(typeattributeset $a (kernel_check_prop " "$CIL" || ABORT "kernel_feature_check: failed to add kernel_check_prop to $a"
    done
    PC="$SYS/etc/selinux/plat_property_contexts"
    grep -q "^sys\.kernel_check\." "$PC" && ABORT "kernel_feature_check: sys.kernel_check. already in plat_property_contexts"
    [ -z "$(tail -c 1 "$PC")" ] || echo >> "$PC"
    echo "sys.kernel_check.          u:object_r:kernel_check_prop:s0" >> "$PC"
    [ -z "$(tail -c 1 "$CIL")" ] || echo >> "$CIL"
    cat "$SRC/sepolicy.cil" >> "$CIL"
    # Vendor sysfs labels (battery/pass_through, kgsl): only if this vendor defines them; without them those probes
    # report "not checked" instead of a false MISSING.
    while read -r RULE; do
        t="$(echo "$RULE" | cut -d " " -f 3)"
        if grep -q -x -F "(type $t)" "$VCIL"; then
            echo "$RULE" >> "$CIL"
        else
            LOGW "kernel_feature_check: vendor type $t not found, kernel_check cannot check what it labels at boot"
        fi
    done < "$SRC/sepolicy_vendor_types.cil"
fi
grep -q -x -F "(allow kernel_check shell_exec (file (read getattr map execute open entrypoint)))" "$CIL" || \
    ABORT "kernel_feature_check: kernel_check rules missing from plat_sepolicy.cil"

LOG "- Added kernel_check and the boot-time kernel check (logcat KernelCheck, sys.kernel_check.*)"
unset SRC SYS CIL VCIL RULE t a PC
