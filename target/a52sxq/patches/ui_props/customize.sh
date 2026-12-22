SKIPUNZIP=1

# See module.prop. Same mechanism as abyss / k4_kbhealth: CIL appended to plat_sepolicy.cil, contexts to
# plat_property_contexts. Two types: ui_config_prop (Settings / SystemUI / system_server / kernel_check / shell) and
# ui_hook_prop (the same plus privileged apps and GMS: switches that framework hooks read inside app processes). init compiles the split policy at every boot, so a rule naming a missing type would stop the
# boot: every type the CIL names is checked first (scripts/internal/check_sepolicy.sh compiles the result at the end).
UP_SE="${MODPATH:-$SRC_DIR/target/a52sxq/patches/ui_props}/sepolicy"
UP_CIL="$WORK_DIR/system/system/etc/selinux/plat_sepolicy.cil"
UP_PC="$WORK_DIR/system/system/etc/selinux/plat_property_contexts"
for f in "$UP_CIL" "$UP_PC"; do
    [ -f "$f" ] || ABORT "ui_props: ${f//$WORK_DIR/} not found"
done
for f in ui_props.cil property_contexts; do
    [ -s "$UP_SE/$f" ] || ABORT "ui_props: sepolicy/$f missing"
done

if ! grep -q -x -F "(type ui_config_prop)" "$UP_CIL"; then
    grep -q "ui_config_prop" "$UP_CIL" && ABORT "ui_props: plat_sepolicy.cil already mentions ui_config_prop without the type"
    grep -q -E "^\(typeattributeset " "$UP_SE/ui_props.cil" && \
        ABORT "ui_props: sepolicy/ui_props.cil must not carry typeattributeset statements (merged below)"
    # Exact names must not be defined yet (a second line for one name makes property_info_serializer fail).
    while read -r NAME CTX REST; do
        case "$NAME" in "#"*|"") continue ;; esac
        grep -q -E "^${NAME//./\\.}[[:space:]]" "$UP_PC" && ABORT "ui_props: $NAME already in plat_property_contexts"
        # exact names; "prefix string" only for the two families that grow (persist.sys.slowmo_, persist.sys.pif., home_depth_clock)
        [ "$REST" = "exact string" ] || [ "$REST" = "prefix string" ] || \
            ABORT "ui_props: sepolicy/property_contexts: $NAME must be an exact or prefix string line"
    done < "$UP_SE/property_contexts"

    # Rules naming a domain that only another patch adds (kernel_check, kernel_feature_check) are dropped when that
    # domain is absent: nothing can read the property from it then. Everything else must be in the platform policy.
    UP_TMP="$(mktemp)"
    : > "$UP_TMP"
    while IFS= read -r LINE; do
        if [[ "$LINE" == "(allow "* || "$LINE" == "(dontaudit "* ]]; then
            read -r -a W <<< "$LINE"
            if [ "${W[1]}" = "kernel_check" ] && ! grep -q -x -F "(type kernel_check)" "$UP_CIL"; then
                LOGW "ui_props: no kernel_check domain in this image, its read rule is skipped"
                continue
            fi
            for t in "${W[1]}" "${W[2]}"; do
                [ "$t" = "ui_config_prop" ] || [ "$t" = "ui_hook_prop" ] && continue
                grep -q -x -F -e "(type $t)" -e "(typeattribute $t)" "$UP_CIL" || \
                    { rm -f "$UP_TMP"; ABORT "ui_props: type $t not in plat_sepolicy.cil, review sepolicy/ui_props.cil"; }
            done
        fi
        printf '%s\n' "$LINE" >> "$UP_TMP"
    done < "$UP_SE/ui_props.cil"

    # Attribute memberships go into the platform's existing statement (exactly one per attribute; abyss, k4_kbhealth,
    # adreno_driver, kernel_feature_check do the same and the device's secilc rejects a second statement).
    for a in property_type system_property_type system_internal_property_type; do
        grep -q -x -F "(typeattribute $a)" "$UP_CIL" || ABORT "ui_props: attribute $a not in plat_sepolicy.cil"
        [ "$(grep -c "^(typeattributeset $a (" "$UP_CIL")" = 1 ] || ABORT "ui_props: no single $a attribute set in plat_sepolicy.cil"
        sed -i "s/^(typeattributeset $a (/(typeattributeset $a (ui_config_prop ui_hook_prop /" "$UP_CIL"
        grep -q "^(typeattributeset $a (ui_config_prop ui_hook_prop " "$UP_CIL" || ABORT "ui_props: failed to extend $a"
        [ "$(grep -c "^(typeattributeset $a (" "$UP_CIL")" = 1 ] || ABORT "ui_props: $a attribute set duplicated"
    done
    # the vendor's slow-motion daemon reads ui_hook_prop: restricted = platform writes, vendor may read (a system_internal
    # property in a vendor domain breaks a neverallow)
    a=system_restricted_property_type
    [ "$(grep -c "^(typeattributeset $a (" "$UP_CIL")" = 1 ] || ABORT "ui_props: no single $a attribute set in plat_sepolicy.cil"
    sed -i "s/^(typeattributeset $a (/(typeattributeset $a (ui_hook_prop /" "$UP_CIL"
    grep -q "^(typeattributeset $a (ui_hook_prop " "$UP_CIL" || ABORT "ui_props: failed to extend $a"

    [ -z "$(tail -c 1 "$UP_CIL")" ] || echo >> "$UP_CIL"
    cat "$UP_TMP" >> "$UP_CIL"
    rm -f "$UP_TMP"
    [ -z "$(tail -c 1 "$UP_PC")" ] || echo >> "$UP_PC"
    cat "$UP_SE/property_contexts" >> "$UP_PC"
fi
grep -q -x -F "(allow system_app ui_config_prop (property_service (set)))" "$UP_CIL" && \
    grep -q -x -F "(allow platform_app_all ui_config_prop (file (read getattr map open)))" "$UP_CIL" || \
    ABORT "ui_props: rules missing from plat_sepolicy.cil"
grep -q -x -F "(allow priv_app_all ui_hook_prop (file (read getattr map open)))" "$UP_CIL" && \
    grep -q -x -F "(allow gmscore_app ui_hook_prop (file (read getattr map open)))" "$UP_CIL" || \
    ABORT "ui_props: ui_hook_prop rules missing from plat_sepolicy.cil (a work dir from an older ui_props? rebuild it)"
grep -q -E "^\(typeattributeset system_internal_property_type \(ui_config_prop ui_hook_prop " "$UP_CIL" || \
    ABORT "ui_props: ui_config_prop / ui_hook_prop are not internal (every app could read them)"
grep -q "^ro\.boot\.a52sxq\.susfs .*ui_config_prop" "$UP_PC" && grep -q "^persist\.sys\.qs_panel_style .*ui_config_prop" "$UP_PC" && \
    grep -q "^persist\.sys\.boot_sound .*ui_config_prop" "$UP_PC" && grep -q "^persist\.sys\.asks_check .*ui_config_prop" "$UP_PC" && \
    grep -q "^ro\.build\.version\.rom_name .*ui_config_prop" "$UP_PC" && grep -q "^persist\.sys\.gms_certprops .*ui_hook_prop" "$UP_PC" && \
    grep -q "^persist\.sys\.pif\. .*ui_hook_prop" "$UP_PC" || \
    ABORT "ui_props: plat_property_contexts entries missing"
# The slow-motion daemon (gallery_slowmo_neural, a vendor domain: the persist.sys.slowmo_* tuning switches were system_prop,
# which the vendor policy lets it read through system_prop_30_0) reads them from ui_hook_prop now. Vendor policy is
# compiled together with the platform one at boot, so it may name the platform type.
UP_VCIL="$WORK_DIR/vendor/etc/selinux/vendor_sepolicy.cil"
UP_VRULE="(allow hal_mpp_default ui_hook_prop (file (read getattr map open)))"
if [ -f "$WORK_DIR/vendor/bin/hw/mppfrcserver" ]; then
    [ -f "$UP_VCIL" ] && grep -q -x -F "(type hal_mpp_default)" "$UP_VCIL" || \
        ABORT "ui_props: mppfrcserver is in the image but vendor_sepolicy.cil has no hal_mpp_default"
    if ! grep -q -x -F "$UP_VRULE" "$UP_VCIL"; then
        [ -z "$(tail -c 1 "$UP_VCIL")" ] || echo >> "$UP_VCIL"
        printf '%s\n' "$UP_VRULE" >> "$UP_VCIL"
    fi
    grep -q -x -F "$UP_VRULE" "$UP_VCIL" || ABORT "ui_props: failed to add the hal_mpp_default rule"
fi
# Samsung's system helper app (type declared in system_ext policy) loads the hooked framework and maps the ui_hook_prop
# area at start-up; a denied read is harmless (defaults) but logs an avc line on every start (seen on 9.3.186).
UP_SCIL="$WORK_DIR/system/system/system_ext/etc/selinux/system_ext_sepolicy.cil"
UP_SRULE="(allow vendor_systemhelper_app ui_hook_prop (file (read getattr map open)))"
if [ -f "$UP_SCIL" ] && grep -q -x -F "(type vendor_systemhelper_app)" "$UP_SCIL"; then
    if ! grep -q -x -F "$UP_SRULE" "$UP_SCIL"; then
        [ -z "$(tail -c 1 "$UP_SCIL")" ] || echo >> "$UP_SCIL"
        printf '%s\n' "$UP_SRULE" >> "$UP_SCIL"
    fi
    grep -q -x -F "$UP_SRULE" "$UP_SCIL" || ABORT "ui_props: failed to add the vendor_systemhelper_app rule"
fi
# The Abyss power menu switches get abyss_config_prop from the abyss patch's own property_contexts.
if grep -q -x -F "(type abyss_config_prop)" "$UP_CIL"; then
    grep -q "^persist\.sys\.abyss_power_menu .*abyss_config_prop" "$UP_PC" && \
        grep -q "^persist\.sys\.abyss_power_menu_confirm .*abyss_config_prop" "$UP_PC" || \
        ABORT "ui_props: Abyss is in the image but its power menu properties are not abyss_config_prop"
fi
LOG "- ROM feature/state properties (qs/recents/shade style, zram, boot sound, AOD/HFR/clock switches, ASKS, kernel markers, ROM version) moved to the internal type ui_config_prop; Play Integrity / blur / slow-motion switches to ui_hook_prop (privileged apps and GMS only)"
unset UP_SE UP_CIL UP_PC UP_TMP UP_VCIL UP_VRULE NAME CTX REST LINE W a f t
