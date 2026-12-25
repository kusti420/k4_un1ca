# See module.prop and nfc_conf.py. The build stops when either firmware's file or the NFC library is not the reviewed one.
[ -f "$WORK_DIR/vendor/lib64/nfc_nci_sec.so" ] || ABORT "nfc_slsi_config: the vendor has no S.LSI NFC HAL"
NFC_FW="$FW_DIR/$(cut -d "/" -f 1 <<< "$TARGET_FIRMWARE")_$(cut -d "/" -f 2 <<< "$TARGET_FIRMWARE")"
python3 "$SRC_DIR/target/a52sxq/patches/nfc_slsi_config/nfc_conf.py" "$NFC_FW/system/system/etc/libnfc-nci.conf" \
    "$WORK_DIR/system/system/etc/libnfc-nci.conf" "$WORK_DIR/system/system/apex/com.android.nfcservices.capex" \
    "$WORK_DIR/vendor/etc/libnfc-sec-vendor.conf" || ABORT "nfc_slsi_config: libnfc-nci.conf not replaced"
SET_METADATA "system" "system/etc/libnfc-nci.conf" 0 0 644 "u:object_r:system_file:s0" || ABORT "nfc_slsi_config: no metadata"
unset NFC_FW
