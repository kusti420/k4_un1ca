DECODE_APK "system" "system/framework/framework.jar"
python3 "$SRC_DIR/target/a52sxq/patches/blur_bounds/bounds.py" "$APKTOOL_DIR/system/framework/framework.jar" || ABORT "Unexpected canvas blur bounds"
