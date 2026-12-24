# See module.prop.
JAR="system/framework/services.jar"
DECODE_APK "system" "$JAR" || ABORT "Failed to decode $JAR"
LOG "- Reading app shortcuts at start only from apps that changed"
python3 "$MODPATH/patch.py" "$APKTOOL_DIR/system/${JAR//system\//}" || ABORT "Failed to apply shortcut_boot_scan"
