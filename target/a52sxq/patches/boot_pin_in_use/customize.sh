# See module.prop.
JAR="system/framework/services.jar"
DECODE_APK "system" "$JAR" || ABORT "Failed to decode $JAR"
LOG "- Pinning only the boot files that are in use"
python3 "$MODPATH/patch.py" jar "$APKTOOL_DIR/system/${JAR//system\//}" "$MODPATH/SecPinInUse.smali" || ABORT "Failed to apply boot_pin_in_use to $JAR"
python3 "$MODPATH/patch.py" xml "$WORK_DIR/vendor/etc/vramdiskd.xml" "$WORK_DIR/system/system/bin/app_process32" || ABORT "Failed to apply boot_pin_in_use to vramdiskd.xml"
