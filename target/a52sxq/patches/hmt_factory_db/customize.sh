# *#0*# is the donor's HMT app. It reads its menu, limits and sysfs paths from the database inside the donor's
# FactoryTestProvider, so both describe the S26 Ultra (an MLC test, its sensor limits and nodes). Keep the donor
# schema and test ids, which HMT has hard coded, and take the values from the stock A52s provider of the target
# firmware (merge_factory_db.py).
#
# This re-signs FactoryTestProvider with the ROM key. It is android.uid.system on the system partition, so the
# signature patch (unica/patches/signature) keeps it a platform app. HMT itself is not touched.
PROVIDER="system/priv-app/FactoryTestProvider/FactoryTestProvider.apk"
STOCK_PROVIDER="$FW_DIR/$TARGET_FIRMWARE_PATH/system/system/priv-app/FactoryTestProvider/FactoryTestProvider.apk"

[ -f "$STOCK_PROVIDER" ] || ABORT "Stock FactoryTestProvider not found: $STOCK_PROVIDER"
DECODE_APK "system" "$PROVIDER" || ABORT "Failed to decode $PROVIDER"

LOG "- Using the target's hardware test tables in $PROVIDER"
python3 "$MODPATH/merge_factory_db.py" \
    "$APKTOOL_DIR/system/${PROVIDER//system\//}/assets/factoryproviderdb.db" "$STOCK_PROVIDER" \
    || ABORT "Failed to merge the factory test database"

unset PROVIDER STOCK_PROVIDER
