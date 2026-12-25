# See module.prop. The app is one the ROM already rebuilds (unica/patches/dvfs, charging_in_use_toggle).
SDHMS="system/priv-app/SamsungDeviceHealthManagerService/SamsungDeviceHealthManagerService.apk"
DECODE_APK "system" "$SDHMS" || ABORT "sdhms_thermal_log_batch: failed to decode $SDHMS"
LOG "- Saving the thermal history in one database commit"
python3 "$SRC_DIR/target/a52sxq/patches/sdhms_thermal_log_batch/patch.py" "$APKTOOL_DIR/$SDHMS" \
    || ABORT "sdhms_thermal_log_batch: smali patch failed"
unset SDHMS
