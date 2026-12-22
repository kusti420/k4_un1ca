SKIPUNZIP=1

# Keybox health reporter (see module.prop). Three parts:
#   prebuilt/system_ext/bin/kbhealth   the helper, an IchthysOS build output (prebuilt/PROVENANCE.txt, SHA256SUMS)
#   kbhealth.rc                        /system_ext/etc/init/kbhealth.rc: the oneshot + its on-demand trigger (which
#                                      also creates /data/misc/k4); nothing at boot
#   sepolicy/                          domain kbhealth, kbhealth_exec, kbhealth_data_file, kbhealth_prop + contexts
# The Settings side (Spoof settings > Keybox health) is in unica/mods/settings (src/com/.../extended/integrity).
KBH_PRE="$MODPATH/prebuilt"
KBH_SE="$MODPATH/sepolicy"
[ -f "$MODPATH/kbhealth.rc" ] || ABORT "k4_kbhealth: kbhealth.rc missing"
for f in kbhealth.cil file_contexts property_contexts; do
    [ -s "$KBH_SE/$f" ] || ABORT "k4_kbhealth: sepolicy/$f missing"
done
[ -f "$KBH_PRE/system_ext/bin/kbhealth" ] || \
    ABORT "k4_kbhealth: prebuilt/system_ext/bin/kbhealth missing (copy the k4-kbhealth build output in, see prebuilt/PROVENANCE.txt)"
[ -f "$KBH_PRE/SHA256SUMS" ] || ABORT "k4_kbhealth: prebuilt/SHA256SUMS missing"
(cd "$KBH_PRE" && sha256sum --quiet --strict -c SHA256SUMS) || ABORT "k4_kbhealth: prebuilt/ does not match prebuilt/SHA256SUMS"
# The names below are compiled into the helper; Settings (KeyboxHealthPreferenceController) and kbhealth.rc use the
# same ones. A helper rebuilt with other names would set properties nothing allows and write where nobody reads.
for s in "sys.k4.kbhealth.result" "sys.k4.kbhealth.summary" "/data/misc/k4/kbhealth.json" "persist.sys.gms_certprops" \
    "/data/adb/teesim/keybox.xml" "/data/adb/tricky_store/keybox.xml" "/data/adb/modules"; do
    grep -q -a -F "$s" "$KBH_PRE/system_ext/bin/kbhealth" || \
        ABORT "k4_kbhealth: the prebuilt helper has no \"$s\" (rebuilt with other names? update kbhealth.rc, sepolicy and Settings)"
done

# /system_ext is a directory of the system image on this target unless the target builds a system_ext partition.
if $TARGET_OS_BUILD_SYSTEM_EXT_PARTITION; then
    KBH_EXT_DIR="$WORK_DIR/system_ext"
    KBH_EXT_PART="system_ext"
    KBH_EXT_PFX=""
else
    KBH_EXT_DIR="$WORK_DIR/system/system/system_ext"
    KBH_EXT_PART="system"
    KBH_EXT_PFX="system/system_ext/"
fi
[ -d "$KBH_EXT_DIR/bin" ] && [ -d "$KBH_EXT_DIR/etc/init" ] || ABORT "k4_kbhealth: ${KBH_EXT_DIR//$WORK_DIR/}/bin or etc/init not found"
# Dynamic deps of a soong rust_binary with prefer_rlib: bionic + liblog/libcutils/libbase (librustutils' bindings).
# libc/libm/libdl are symlinks into the runtime APEX in the image.
for f in libc.so libm.so libdl.so liblog.so libcutils.so libbase.so libc++.so; do
    [ -e "$WORK_DIR/system/system/lib64/$f" ] || [ -L "$WORK_DIR/system/system/lib64/$f" ] || \
        ABORT "k4_kbhealth: /system/lib64/$f not in the image"
done
# --- SELinux ----------------------------------------------------------------------------------------------------------
# Same mechanism as abyss / adreno_driver: CIL appended to plat_sepolicy.cil, contexts to plat_file_contexts /
# plat_property_contexts. init compiles the split policy at every boot, so a rule naming a missing type would stop the
# boot: every type the CIL names is checked first (scripts/internal/check_sepolicy.sh compiles the result at the end).
KBH_CIL="$WORK_DIR/system/system/etc/selinux/plat_sepolicy.cil"
KBH_FC="$WORK_DIR/system/system/etc/selinux/plat_file_contexts"
KBH_PC="$WORK_DIR/system/system/etc/selinux/plat_property_contexts"
for f in "$KBH_CIL" "$KBH_FC" "$KBH_PC"; do
    [ -f "$f" ] || ABORT "k4_kbhealth: ${f//$WORK_DIR/} not found"
done
if ! grep -q -x -F "(type kbhealth)" "$KBH_CIL"; then
    grep -q -E "kbhealth" "$KBH_CIL" && ABORT "k4_kbhealth: plat_sepolicy.cil already mentions kbhealth without the kbhealth type"
    grep -q -E "kbhealth|^/data/misc/k4" "$KBH_FC" && ABORT "k4_kbhealth: plat_file_contexts already has kbhealth or /data/misc/k4"
    grep -q -E "^sys\.k4\." "$KBH_PC" && ABORT "k4_kbhealth: sys.k4. already in plat_property_contexts"
    grep -q -E "^\(typeattributeset " "$KBH_SE/kbhealth.cil" && \
        ABORT "k4_kbhealth: sepolicy/kbhealth.cil must not carry typeattributeset statements (merged below)"

    # Every name in the 2nd/3rd place of a rule must be declared by the platform policy or by kbhealth.cil itself.
    KBH_OWN="$(sed -n "s/^(type \([a-z_]*\))$/\1/p" "$KBH_SE/kbhealth.cil")"
    for t in $(grep -E "^\((allow|dontaudit|typetransition) " "$KBH_SE/kbhealth.cil" | cut -d " " -f 2,3 | tr " " "\n" | sort -u); do
        [ "$t" = "self" ] && continue
        grep -q -x -F "$t" <<< "$KBH_OWN" && continue
        grep -q -x -F -e "(type $t)" -e "(typeattribute $t)" "$KBH_CIL" || \
            ABORT "k4_kbhealth: type $t not in plat_sepolicy.cil, review sepolicy/kbhealth.cil"
    done

    # Attribute memberships go into the platform's existing statement (exactly one per attribute; abyss,
    # adreno_driver, kernel_feature_check do the same and insist on that too).
    for a in "domain kbhealth" "coredomain kbhealth" \
        "file_type kbhealth_exec kbhealth_data_file" "exec_type kbhealth_exec" "system_file_type kbhealth_exec" \
        "data_file_type kbhealth_data_file" "core_data_file_type kbhealth_data_file" \
        "property_type kbhealth_prop" "system_property_type kbhealth_prop"; do
        n="${a%% *}"
        grep -q -x -F "(typeattribute $n)" "$KBH_CIL" || ABORT "k4_kbhealth: attribute $n not in plat_sepolicy.cil"
        [ "$(grep -c "^(typeattributeset $n (" "$KBH_CIL")" = 1 ] || ABORT "k4_kbhealth: no single $n attribute set in plat_sepolicy.cil"
        sed -i "s/^(typeattributeset $n (/(typeattributeset $n (${a#* } /" "$KBH_CIL"
        grep -q "^(typeattributeset $n (${a#* } " "$KBH_CIL" || ABORT "k4_kbhealth: failed to extend $n"
        [ "$(grep -c "^(typeattributeset $n (" "$KBH_CIL")" = 1 ] || ABORT "k4_kbhealth: $n attribute set duplicated"
    done

    [ -z "$(tail -c 1 "$KBH_CIL")" ] || echo >> "$KBH_CIL"
    cat "$KBH_SE/kbhealth.cil" >> "$KBH_CIL"
    [ -z "$(tail -c 1 "$KBH_FC")" ] || echo >> "$KBH_FC"
    cat "$KBH_SE/file_contexts" >> "$KBH_FC"
    [ -z "$(tail -c 1 "$KBH_PC")" ] || echo >> "$KBH_PC"
    cat "$KBH_SE/property_contexts" >> "$KBH_PC"
fi
grep -q -x -F "(roletype r kbhealth)" "$KBH_CIL" && \
    grep -q -x -F "(allow system_app kbhealth_prop (property_service (set)))" "$KBH_CIL" && \
    grep -q -x -F "(allow kbhealth system_prop (file (read getattr map open)))" "$KBH_CIL" || \
    ABORT "k4_kbhealth: rules missing from plat_sepolicy.cil"
grep -q -E "^\(typeattributeset domain \((.* )?kbhealth[ )]" "$KBH_CIL" || \
    ABORT "k4_kbhealth: kbhealth is not in the domain attribute set"
grep -q "^/data/misc/k4(" "$KBH_FC" && grep -q "kbhealth_exec" "$KBH_FC" || ABORT "k4_kbhealth: plat_file_contexts entries missing"
grep -q "^sys\.k4\.kbhealth\. " "$KBH_PC" || ABORT "k4_kbhealth: plat_property_contexts entries missing"

# --- helper + init script ---------------------------------------------------------------------------------------------
LOG "- Keybox health: /system_ext/bin/kbhealth, /system_ext/etc/init/kbhealth.rc, SELinux domain kbhealth"
EVAL "cp -f \"$KBH_PRE/system_ext/bin/kbhealth\" \"$KBH_EXT_DIR/bin/kbhealth\"" || ABORT "k4_kbhealth: kbhealth copy failed"
SET_METADATA "$KBH_EXT_PART" "${KBH_EXT_PFX}bin/kbhealth" 0 2000 755 "u:object_r:kbhealth_exec:s0"
EVAL "cp -f \"$MODPATH/kbhealth.rc\" \"$KBH_EXT_DIR/etc/init/kbhealth.rc\"" || ABORT "k4_kbhealth: kbhealth.rc copy failed"
SET_METADATA "$KBH_EXT_PART" "${KBH_EXT_PFX}etc/init/kbhealth.rc" 0 0 644 "u:object_r:system_file:s0"

unset KBH_PRE KBH_SE KBH_EXT_DIR KBH_EXT_PART KBH_EXT_PFX KBH_CIL KBH_FC KBH_PC KBH_OWN a n f s t
