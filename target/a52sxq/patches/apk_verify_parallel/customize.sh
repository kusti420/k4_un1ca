# See module.prop.
JAR="system/framework/framework.jar"
DECODE_APK "system" "$JAR" || ABORT "Failed to decode $JAR"
LOG "- Checking APK contents on several threads"
python3 "$MODPATH/patch.py" "$APKTOOL_DIR/system/${JAR//system\//}" "$MODPATH" || ABORT "Failed to apply apk_verify_parallel to $JAR"
