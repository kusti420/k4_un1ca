# The screen is created by unica/mods/settings later in the build.
grep -Fxq '    source "$SRC_DIR/target/a52sxq/patches/advanced_diagnostics/settings.sh"' "$SRC_DIR/target/a52sxq/post_mods.sh" \
    || ABORT "Advanced diagnostics: missing post_mods entry"
LOG "- Advanced diagnostics scheduled after K4 settings"

# K4Wake (Settings) reads the kernel's wakeup source counters and the last resume reason: read only, and the
# only domain added is system_app. Stock gives it neither (getattr on the two directories only).
K4W_CIL="$WORK_DIR/system/system/etc/selinux/plat_sepolicy.cil"
[ -f "$K4W_CIL" ] || ABORT "Advanced diagnostics: plat_sepolicy.cil not found"
for t in sysfs_wakeup sysfs_wakeup_reasons; do
    grep -q -x -F "(type $t)" "$K4W_CIL" || ABORT "Advanced diagnostics: type $t not in plat_sepolicy.cil"
    for rule in "(allow system_app $t (dir (search getattr)))" "(allow system_app $t (file (read open getattr)))"; do
        grep -q -x -F "$rule" "$K4W_CIL" || echo "$rule" >> "$K4W_CIL" \
            || ABORT "Advanced diagnostics: cannot extend plat_sepolicy.cil"
    done
done
