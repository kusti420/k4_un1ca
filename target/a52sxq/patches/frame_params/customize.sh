DECODE_APK "system" "system/framework/framework.jar"
python3 "$SRC_DIR/target/a52sxq/patches/frame_params/guards.py" "$APKTOOL_DIR/system/framework/framework.jar" || ABORT "Unexpected framework frame log"
