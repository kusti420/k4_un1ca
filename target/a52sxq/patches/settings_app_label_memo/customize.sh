# Settings: keep the names of unchanged apps for the app list cache (see module.prop).
# smali/ is generated from src/ by src/build.sh. Test: test/run.sh DECODED_SECSETTINGS
DECODE_APK "system" "system/priv-app/SecSettings/SecSettings.apk" || ABORT "Failed to decode SecSettings"
python3 "$MODPATH/patch.py" "$APKTOOL_DIR/system/priv-app/SecSettings/SecSettings.apk" || ABORT "Unexpected Settings app list cache"
LOG "- Settings: app list cache keeps the names of unchanged apps"
