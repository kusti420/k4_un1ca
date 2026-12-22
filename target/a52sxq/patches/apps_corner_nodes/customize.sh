DECODE_APK "system" "system/priv-app/SecSettings/SecSettings.apk"
python3 "$SRC_DIR/target/a52sxq/patches/apps_corner_nodes/nodes.py" "$APKTOOL_DIR/system/priv-app/SecSettings/SecSettings.apk" || ABORT "Unexpected Settings rounded corner geometry"
python3 "$SRC_DIR/target/a52sxq/patches/apps_corner_nodes/insets.py" "$APKTOOL_DIR/system/priv-app/SecSettings/SecSettings.apk" || ABORT "Unexpected Settings inset fill"
