# Wi-Fi keeps its association across suspend (see module.prop).
LOG_STEP_IN "- Setting wowlan_triggers in the vendor wpa_supplicant overlay"
OVL="$WORK_DIR/vendor/etc/wifi/wpa_supplicant_overlay.conf"
[ -f "$OVL" ] || ABORT "wpa_supplicant_overlay.conf not found"
if ! grep -q "^wowlan_triggers=" "$OVL"; then
    # The stock file has no trailing newline
    [ -z "$(tail -c 1 "$OVL")" ] || echo >> "$OVL"
    echo "wowlan_triggers=magic_pkt" >> "$OVL"
fi
grep -qx "wowlan_triggers=magic_pkt" "$OVL" || ABORT "wowlan_triggers not set"
LOG_STEP_OUT
