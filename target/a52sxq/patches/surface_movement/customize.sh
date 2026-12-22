DECODE_APK "system" "system/framework/framework.jar"
python3 "$SRC_DIR/target/a52sxq/patches/surface_movement/changes.py" "$APKTOOL_DIR/system/framework/framework.jar" || ABORT "Unexpected SurfaceView movement branches"
python3 "$SRC_DIR/target/a52sxq/patches/surface_movement/bg.py" "$APKTOOL_DIR/system/framework/framework.jar" || ABORT "Unexpected SurfaceView RGB transaction"
