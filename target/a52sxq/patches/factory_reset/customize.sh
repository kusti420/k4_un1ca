DECODE_APK "system" "system/priv-app/SecSettings/SecSettings.apk" || ABORT "Settings decode failed"
python3 "$MODPATH/patch.py" "$APKTOOL_DIR/system/priv-app/SecSettings/SecSettings.apk" || ABORT "Unexpected factory reset screen"
