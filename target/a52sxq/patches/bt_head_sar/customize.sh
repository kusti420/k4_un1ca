# Lower Bluetooth transmit power at the ear, see module.prop. The Bluetooth APEX itself stays as bt_a2dp_offload ships it.
# Smali: patch.py; helper source: src/ (regenerate with src/build.sh).
BT_HEAD_SAR="$SRC_DIR/target/a52sxq/patches/bt_head_sar"
SERVICES="system/framework/services.jar"
bash "$BT_HEAD_SAR/apex_check.sh" "$WORK_DIR/system/system/apex/com.android.bt.apex" || \
    ABORT "bt_head_sar: com.android.bt.apex lost Samsung's SAR call"
DECODE_APK "system" "$SERVICES" || ABORT "Failed to decode $SERVICES"
python3 "$BT_HEAD_SAR/patch.py" "$APKTOOL_DIR/system/${SERVICES//system\//}" || ABORT "Failed to apply bt_head_sar"
LOG "- Bluetooth power follows the earpiece (BtHeadSar)"
unset BT_HEAD_SAR SERVICES
