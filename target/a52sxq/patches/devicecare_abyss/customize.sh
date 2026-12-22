DC_ABYSS_APK="system/priv-app/SmartManager_v5/SmartManager_v5.apk"
DECODE_APK "system" "$DC_ABYSS_APK" || ABORT "Could not decode $DC_ABYSS_APK"
python3 "$MODPATH/patch.py" "$APKTOOL_DIR/system/priv-app/SmartManager_v5/SmartManager_v5.apk" \
    || ABORT "Could not add the Abyss session row to Device Care"
