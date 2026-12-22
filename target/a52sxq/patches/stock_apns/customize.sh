SKIPUNZIP=1
python3 -I "$MODPATH/restore.py" \
    "$FW_DIR/$TARGET_FIRMWARE_PATH/system/system/etc/apns-conf.xml" \
    "$WORK_DIR/system/system/etc/apns-conf.xml" || ABORT "Unexpected A52s or donor APN table"
APPLY_PATCH "system" "system/priv-app/SecTelephonyProvider/SecTelephonyProvider.apk" \
    "$MODPATH/0001-refresh-stock-apns.patch" || ABORT "Cannot update APN refresh policy"
