# See module.prop. logd must still know the sizes per buffer and the reinit service, or the rc file would do nothing.
grep -q -a -F 'ro.logd.size.' "$WORK_DIR/system/system/bin/logd" || ABORT "log_room: logd does not read ro.logd.size.<buffer>"
grep -q '^service logd-reinit ' "$WORK_DIR/system/system/etc/init/logd.rc" || ABORT "log_room: no logd-reinit service"
cp -a "$SRC_DIR/target/a52sxq/patches/log_room/log_room.rc" "$WORK_DIR/system/system/etc/init/log_room.rc" || ABORT "Failed to add log_room.rc"
SET_METADATA "system" "system/etc/init/log_room.rc" 0 0 644 "u:object_r:system_file:s0" || ABORT "Failed to label log_room.rc"
