# Samsung dispatches service type 1 for both manual time keys even when
# Always or sunset owns the display. Keep the existing master and Custom
# checks. Use the type already read. Unknown values retain donor behaviour.
DECODE_APK "system" "system/priv-app/BlueLightFilter/BlueLightFilter.apk" || return 1
python3 -B "$MODPATH/window.py" "$APKTOOL_DIR/system/priv-app/BlueLightFilter/BlueLightFilter.apk/smali/com/samsung/android/bluelightfilter/b.smali" || return 1
