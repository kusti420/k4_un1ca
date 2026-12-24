# See module.prop. Installs /system/bin/prop_migration.sh and runs it from init.rc right before and right after load_persist_props.
LOG_STEP_IN "- Persisted values of the renamed properties move to their new names at boot"

# The domain and the prop tool come from unica/mods/prophide (applied after the target patches): the script is
# labelled vbmeta_props_exec (init -> vbmeta_props), init_props is init_exec (vbmeta_props -> init). Without that mod the label
# would not exist and the persisted values would be orphaned, so refuse to build.
PH="$SRC_DIR/unica/mods/prophide"
[ -f "$PH/customize.sh" ] && [ ! -f "$PH/disable" ] || ABORT "prop_migration: needs unica/mods/prophide (enabled)"
grep -q -F "(typetransition init vbmeta_props_exec process vbmeta_props)" "$PH/customize.sh" && \
    grep -q -F "(typetransition vbmeta_props init_exec process init)" "$PH/customize.sh" && \
    grep -q -x -F "/system/bin/init_props u:object_r:init_exec:s0" "$PH/file_context-system" || \
    ABORT "prop_migration: unica/mods/prophide no longer provides the vbmeta_props domain / init_props, review prop_migration"

EVAL "cp -f \"$MODPATH/prop_migration.sh\" \"$WORK_DIR/system/system/bin/prop_migration.sh\""
SET_METADATA "system" "system/bin/prop_migration.sh" 0 2000 755 "u:object_r:vbmeta_props_exec:s0"

# init.rc: in the post-fs-data action, directly before load_persist_props (names to delete leave the file, so they never
# become live) and directly after it (the earliest point the stored values are
# there; every reader runs later: the rest of this action, the other post-fs-data actions, early-boot triggers,
# zygote). exec waits for it. The supplementary group cache: /cache is system:cache 0770 and the vbmeta_props domain
# has no dac_override/dac_read_search, so as root alone the check for the old /cache evidence directory below could
# not even look into /cache (the test was always false and the directory never moved).
# The group system is for the same reason: /data/misc/abyss is system:system 02770, and the script looks into it once to
# decide whether Abyss was in use before it became opt-in (the end of prop_migration.sh).
INIT_RC="$WORK_DIR/system/system/etc/init/hw/init.rc"
[ -f "$INIT_RC" ] || ABORT "prop_migration: no /system/etc/init/hw/init.rc"
if ! grep -q "/system/bin/prop_migration.sh" "$INIT_RC"; then
    [ "$(grep -c "^    load_persist_props$" "$INIT_RC")" = 1 ] || ABORT "prop_migration: not exactly one load_persist_props in init.rc"
    sed -i -e '/^    load_persist_props$/i\
    # Retired property names leave /data/property before they are loaded: a live name must not be deleted\
    exec - root root -- /system/bin/prop_migration.sh stored' -e '/^    load_persist_props$/a\
    # Persisted values of renamed properties move to their current names before anything reads them\
    exec - root root cache system -- /system/bin/prop_migration.sh' "$INIT_RC"
fi
[ "$(grep -B 1 -A 2 "^    load_persist_props$" "$INIT_RC" | grep -v "^    #")" = "    exec - root root -- /system/bin/prop_migration.sh stored
    load_persist_props
    exec - root root cache system -- /system/bin/prop_migration.sh" ] || \
    ABORT "prop_migration: init.rc does not run it right before and right after load_persist_props"
# /data/property must exist by then
[ "$(sed "/^    load_persist_props$/q" "$INIT_RC" | grep -c "^    mkdir /data/property ")" = 1 ] || \
    ABORT "prop_migration: /data/property is not created before load_persist_props"

# init (the prop tool) writes into the script's $(...) pipes; the script logs one line to the kernel log and looks for
# the /cache evidence directory of builds up to 9.3.119 (play_system_updates moves it when told). The types
# are declared by unica/mods/prophide later in the build; secilc does not care about the order, and
# scripts/internal/check_sepolicy.sh compiles the final policy.
PLAT_CIL="$WORK_DIR/system/system/etc/selinux/plat_sepolicy.cil"
if ! grep -q "^; prop_migration " "$PLAT_CIL"; then
    [ -z "$(tail -c 1 "$PLAT_CIL")" ] || echo >> "$PLAT_CIL"
    {
        echo "; prop_migration (target/a52sxq/patches/prop_migration)"
        echo "(allow init vbmeta_props (fifo_file (write getattr)))"
        echo "(allow vbmeta_props kmsg_device (chr_file (write open getattr)))"
        echo "(allow vbmeta_props cache_file (dir (getattr search)))"
        # Abyss (target/a52sxq/patches/abyss, applied before this patch: the patches run in name order): the script
        # looks for files in /data/misc/abyss. Only when that patch is in the build; a rule on a missing type would
        # stop the boot.
        if grep -q -x -F "(type abyss_data_file)" "$PLAT_CIL"; then
            for t in system_data_root_file system_data_file; do
                grep -q -x -F "(type $t)" "$PLAT_CIL" || ABORT "prop_migration: type $t not in plat_sepolicy.cil"
            done
            echo "(allow vbmeta_props system_data_root_file (dir (search)))"
            echo "(allow vbmeta_props system_data_file (dir (search)))"
            echo "(allow vbmeta_props abyss_data_file (dir (getattr search read open)))"
            echo "(allow vbmeta_props abyss_data_file (file (getattr)))"
        fi
    } >> "$PLAT_CIL"
fi

LOG_STEP_OUT
if [ -f "$SRC_DIR/target/a52sxq/patches/abyss/customize.sh" ] && [ ! -f "$SRC_DIR/target/a52sxq/patches/abyss/disable" ]; then
    grep -q -x -F "(allow vbmeta_props abyss_data_file (dir (getattr search read open)))" "$PLAT_CIL" || \
        ABORT "prop_migration: the Abyss patch is enabled but its data type is not in plat_sepolicy.cil (patch order changed?)"
fi
unset PH INIT_RC PLAT_CIL t
