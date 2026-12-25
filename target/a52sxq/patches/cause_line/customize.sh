# See module.prop and README.md. The helper goes to services.jar, which apps cannot look into by class name; RilMonitor gets one private method.
for k4c_jar in services.jar telephony-common.jar; do
    DECODE_APK "system" "system/framework/$k4c_jar" || ABORT "Failed to decode $k4c_jar"
done
LOG "- Adding one cause line to crash, ANR, watchdog, low memory and radio restart records"
python3 "$SRC_DIR/target/a52sxq/patches/cause_line/apply.py" \
    "$APKTOOL_DIR/system/framework/services.jar" "$APKTOOL_DIR/system/framework/telephony-common.jar" || ABORT "Failed to apply cause_line"
unset k4c_jar
cp -a "$SRC_DIR/target/a52sxq/patches/cause_line/k4cause.sh" "$WORK_DIR/system/system/etc/k4cause.sh" || ABORT "Failed to add k4cause.sh"
SET_METADATA "system" "system/etc/k4cause.sh" 0 0 644 "u:object_r:system_file:s0" || ABORT "Failed to label k4cause.sh"
