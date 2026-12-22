DECODE_APK "system" "system/priv-app/SecSettings/SecSettings.apk" || ABORT "Failed to decode SecSettings"
python3 "$MODPATH/refresh.py" "$APKTOOL_DIR/system/priv-app/SecSettings/SecSettings.apk" || ABORT "Unexpected App info package dispatch"
LOG "- App info: refresh action buttons once per successful package change"
