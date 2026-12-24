# See module.prop.
JAR="system/framework/services.jar"
DECODE_APK "system" "$JAR" || ABORT "Failed to decode $JAR"
LOG "- Saving notification settings on shortcut removal only when a channel changed"
python3 "$MODPATH/patch.py" "$APKTOOL_DIR/system/${JAR//system\//}" || ABORT "Failed to apply notification_policy_save"
