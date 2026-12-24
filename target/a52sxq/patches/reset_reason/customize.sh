# See module.prop. Report only: reads the bootloader's reset reason and consumes it as the 5.4 kernel does.
SRC="$SRC_DIR/target/a52sxq/patches/reset_reason"
SYS="$WORK_DIR/system/system"
CIL="$SYS/etc/selinux/plat_sepolicy.cil"
VCIL="$WORK_DIR/vendor/etc/selinux/vendor_sepolicy.cil"

EVAL "cp -f \"$SRC/k4_reset_reason\" \"$SYS/bin/k4_reset_reason\"" || ABORT "reset_reason: script copy failed"
SET_METADATA "system" "system/bin/k4_reset_reason" 0 2000 755 "u:object_r:system_file:s0"
EVAL "cp -f \"$SRC/k4_reset_reason.rc\" \"$SYS/etc/init/k4_reset_reason.rc\"" || ABORT "reset_reason: rc copy failed"
SET_METADATA "system" "system/etc/init/k4_reset_reason.rc" 0 0 644 "u:object_r:system_file:s0"

# SELinux: own enforcing domain (same mechanism as kernel_feature_check). init compiles the split policy at boot, so
# a rule naming a missing type would stop the boot: check every type first.
[ -f "$CIL" ] || ABORT "reset_reason: plat_sepolicy.cil not found"
[ -f "$VCIL" ] || ABORT "reset_reason: vendor_sepolicy.cil not found"
if ! grep -q -x -F "(type k4_reset_reason)" "$CIL"; then
    for t in init shell_exec toolbox_exec system_file proc proc_cmdline proc_uptime block_device devpts logd logd_socket logdw_socket \
        property_socket shell system_app dumpstate; do
        grep -q -x -F "(type $t)" "$CIL" || ABORT "reset_reason: type $t not in plat_sepolicy.cil, review sepolicy.cil"
    done
    [ "$(grep -c "^(typeattributeset domain (" "$CIL")" = 1 ] || ABORT "reset_reason: no single domain attribute set"
    sed -i "s/^(typeattributeset domain (/(typeattributeset domain (k4_reset_reason /" "$CIL"
    grep -q "^(typeattributeset domain (k4_reset_reason " "$CIL" || ABORT "reset_reason: failed to add the domain"
    SEPOLICY_ADD_TO_ATTRIBUTE "$CIL" coredomain k4_reset_reason
    for a in property_type system_property_type system_internal_property_type; do
        [ "$(grep -c "^(typeattributeset $a (" "$CIL")" = 1 ] || ABORT "reset_reason: no single $a attribute set"
        sed -i "s/^(typeattributeset $a (/(typeattributeset $a (k4_reset_reason_prop /" "$CIL"
        grep -q "^(typeattributeset $a (k4_reset_reason_prop " "$CIL" || ABORT "reset_reason: failed to add the prop to $a"
    done
    PC="$SYS/etc/selinux/plat_property_contexts"
    grep -q "^sys\.k4\.reset_\|^persist\.sys\.bootreset_" "$PC" && ABORT "reset_reason: reset properties already in plat_property_contexts"
    [ -z "$(tail -c 1 "$PC")" ] || echo >> "$PC"
    echo "sys.k4.reset_              u:object_r:k4_reset_reason_prop:s0" >> "$PC"
    echo "persist.sys.bootreset_      u:object_r:k4_reset_reason_prop:s0" >> "$PC"
    [ -z "$(tail -c 1 "$CIL")" ] || echo >> "$CIL"
    cat "$SRC/sepolicy.cil" >> "$CIL"
    while read -r RULE; do
        t="$(echo "$RULE" | cut -d " " -f 3)"
        if grep -q -x -F "(type $t)" "$VCIL"; then
            echo "$RULE" >> "$CIL"
        else
            LOGW "reset_reason: vendor type $t not found, the debug partition cannot be read (reason stays unavailable)"
        fi
    done < "$SRC/sepolicy_vendor_types.cil"
fi
grep -q -x -F "(allow k4_reset_reason shell_exec (file (read getattr map execute open entrypoint)))" "$CIL" || \
    ABORT "reset_reason: rules missing from plat_sepolicy.cil"

LOG "- Added k4_reset_reason (sys.k4.reset_verdict: was the last restart a reset; sys.k4.reset_round: kernel round)"
unset SRC SYS CIL VCIL RULE t a PC
