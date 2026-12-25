# See module.prop. scripts/internal/create_work_dir.sh copies /odm from the source firmware, not from the A52s.
ODM_FW="$FW_DIR/$(cut -d "/" -f 1 <<< "$TARGET_FIRMWARE")_$(cut -d "/" -f 2 <<< "$TARGET_FIRMWARE")"
ODM_V="$(sed -n 's/^ro\.vendor\.qti\.va_odm\.support=//p' "$ODM_FW/odm/etc/build.prop")"
[ "$ODM_V" = "1" ] || ABORT "stock_odm_props: stock ro.vendor.qti.va_odm.support is \"$ODM_V\", expected 1"
# init sets it in the vendor_init context: without the label and the rule the line would be refused silently
grep -q -E '^ro\.vendor\.qti\.va_odm\.support[[:space:]]+u:object_r:vendor_exported_odm_prop:s0 exact bool$' \
    "$WORK_DIR/system/system/system_ext/etc/selinux/system_ext_property_contexts" || ABORT "stock_odm_props: property label changed"
grep -q -x -F '(allow vendor_init vendor_exported_odm_prop (property_service (set)))' \
    "$WORK_DIR/system/system/system_ext/etc/selinux/system_ext_sepolicy.cil" || ABORT "stock_odm_props: vendor_init may not set the property"
SET_PROP "odm" "ro.vendor.qti.va_odm.support" "$ODM_V" || ABORT "stock_odm_props: property not set"
[ "$(grep -c -x -F 'ro.vendor.qti.va_odm.support=1' "$WORK_DIR/odm/etc/build.prop")" = "1" ] || ABORT "stock_odm_props: property not in /odm/etc/build.prop"
python3 "$SRC_DIR/target/a52sxq/post_mods.d/stock_props.py" --odm "$ODM_FW" "$WORK_DIR" || ABORT "stock_odm_props: a stock odm property is lost"
unset ODM_FW ODM_V
