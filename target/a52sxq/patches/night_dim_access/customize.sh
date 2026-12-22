# patches/night_dim_access: see module.prop
SRC="$SRC_DIR/target/a52sxq/patches/night_dim_access"
VRC="$WORK_DIR/vendor/etc/init/hw/init.samsung.display.rc"
[ -f "$VRC" ] || ABORT "night_dim_access: vendor display rc not found"
if grep -q "night_dim" "$VRC"; then
    LOG "night_dim_access: vendor rc already handles night_dim, nothing to add"
else
    EVAL "cp -f \"$SRC/night_dim_access.rc\" \"$WORK_DIR/system/system/etc/init/a52sxq_night_dim_access.rc\"" || ABORT "night_dim_access: failed to install the rc"
    SET_METADATA "system" "system/etc/init/a52sxq_night_dim_access.rc" 0 0 644 "u:object_r:system_file:s0"
fi
