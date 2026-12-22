SKIPUNZIP=1

# SELinux type for the Hide My Applist list properties (see module.prop). Same mechanism as k4_kbhealth / abyss: CIL
# appended to plat_sepolicy.cil, the context to plat_property_contexts. init compiles the split policy at every boot, so
# a rule naming a missing type would stop the boot: every type the CIL names is checked first
# (scripts/internal/check_sepolicy.sh compiles the result at the end).
HMA_SE="$MODPATH/sepolicy"
HMA_CIL="$WORK_DIR/system/system/etc/selinux/plat_sepolicy.cil"
HMA_PC="$WORK_DIR/system/system/etc/selinux/plat_property_contexts"
for f in hma.cil property_contexts; do
    [ -s "$HMA_SE/$f" ] || ABORT "hma_prop: sepolicy/$f missing"
done
for f in "$HMA_CIL" "$HMA_PC"; do
    [ -f "$f" ] || ABORT "hma_prop: ${f//$WORK_DIR/} not found"
done

LOG_STEP_IN "- Hide My Applist list: SELinux type hma_config_prop (internal property type, system_server + Settings only)"
if ! grep -q -x -F "(type hma_config_prop)" "$HMA_CIL"; then
    grep -q "hma_config_prop" "$HMA_CIL" && ABORT "hma_prop: plat_sepolicy.cil already mentions hma_config_prop without the type"
    grep -q "^persist\.sys\.hma_list\." "$HMA_PC" && ABORT "hma_prop: persist.sys.hma_list. already in plat_property_contexts"
    grep -q -E "^\(typeattributeset " "$HMA_SE/hma.cil" && \
        ABORT "hma_prop: sepolicy/hma.cil must not carry typeattributeset statements (merged below)"

    # Every name in the 2nd/3rd place of a rule must be declared by the platform policy or by hma.cil itself.
    HMA_OWN="$(sed -n "s/^(type \([a-z_]*\))$/\1/p" "$HMA_SE/hma.cil")"
    for t in $(grep -E "^\((allow|dontaudit|typetransition) " "$HMA_SE/hma.cil" | cut -d " " -f 2,3 | tr " " "\n" | sort -u); do
        grep -q -x -F "$t" <<< "$HMA_OWN" && continue
        grep -q -x -F -e "(type $t)" -e "(typeattribute $t)" "$HMA_CIL" || \
            ABORT "hma_prop: type $t not in plat_sepolicy.cil, review sepolicy/hma.cil"
    done

    # Attribute memberships go into the platform's existing statement (exactly one per attribute).
    for n in property_type system_property_type system_internal_property_type; do
        grep -q -x -F "(typeattribute $n)" "$HMA_CIL" || ABORT "hma_prop: attribute $n not in plat_sepolicy.cil"
        [ "$(grep -c "^(typeattributeset $n (" "$HMA_CIL")" = 1 ] || ABORT "hma_prop: no single $n attribute set in plat_sepolicy.cil"
        sed -i "s/^(typeattributeset $n (/(typeattributeset $n (hma_config_prop /" "$HMA_CIL"
        grep -q "^(typeattributeset $n (hma_config_prop " "$HMA_CIL" || ABORT "hma_prop: failed to extend $n"
        [ "$(grep -c "^(typeattributeset $n (" "$HMA_CIL")" = 1 ] || ABORT "hma_prop: $n attribute set duplicated"
    done

    [ -z "$(tail -c 1 "$HMA_CIL")" ] || echo >> "$HMA_CIL"
    cat "$HMA_SE/hma.cil" >> "$HMA_CIL"
    [ -z "$(tail -c 1 "$HMA_PC")" ] || echo >> "$HMA_PC"
    cat "$HMA_SE/property_contexts" >> "$HMA_PC"
fi
grep -q -x -F "(roletype object_r hma_config_prop)" "$HMA_CIL" && \
    grep -q -x -F "(allow system_app hma_config_prop (property_service (set)))" "$HMA_CIL" && \
    grep -q -x -F "(allow system_server hma_config_prop (file (read getattr map open)))" "$HMA_CIL" || \
    ABORT "hma_prop: rules missing from plat_sepolicy.cil"
grep -q -E "^\(typeattributeset system_internal_property_type \((.* )?hma_config_prop[ )]" "$HMA_CIL" || \
    ABORT "hma_prop: hma_config_prop is not in system_internal_property_type (apps could read the list)"
grep -q "^persist\.sys\.hma_list\. .*hma_config_prop" "$HMA_PC" || ABORT "hma_prop: plat_property_contexts entry missing"
# the framework side (unica/mods/hma 0002 patch) must be what reads these properties
[ -f "$SRC_DIR/unica/mods/hma/smali/system/framework/framework.jar/0002-Keep-the-Hide-My-Applist-list-in-system-properties.patch" ] || \
    ABORT "hma_prop: unica/mods/hma 0002 patch missing"
LOG_STEP_OUT

unset HMA_SE HMA_CIL HMA_PC HMA_OWN f n t
