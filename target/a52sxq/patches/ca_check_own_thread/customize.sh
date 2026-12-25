# See module.prop.
APK="priv-app/SystemUI/SystemUI.apk"
DECODE_APK "system_ext" "$APK" || ABORT "Failed to decode $APK"
DECODE_APK "system" "system/framework/framework.jar" || ABORT "Failed to decode framework.jar"
LOG "- Certificate check after a start: not through SystemUI's main thread"
python3 "$MODPATH/patch.py" "$APKTOOL_DIR/system_ext/$APK" "$APKTOOL_DIR/system/framework/framework.jar" ||
    ABORT "Failed to apply ca_check_own_thread"
