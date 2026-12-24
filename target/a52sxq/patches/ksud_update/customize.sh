# See module.prop. Only for a build whose kernels speak KernelSU UAPI 7; with UAPI 5 kernels nothing is added.
if [ -f "$SRC_DIR/target/a52sxq/patches/kernel_bone_machine/disable" ]; then
    LOG "- Stock kernel in use, nothing to do"
    return 0
fi
SRC="$SRC_DIR/target/a52sxq/patches/ksud_update"
. "$SRC/ksu_pin.sh"
UAPI="$(KSU_ROM_UAPI)" || ABORT "ksud_update: $UAPI"
if [ "$UAPI" = 5 ]; then
    LOG "- Kernels speak KernelSU UAPI 5, nothing to do"
    unset SRC UAPI
    return 0
fi

SYS="$WORK_DIR/system/system"
# ksud is the libksud.so of the same APK as the preloaded manager: one pin, one UAPI
KSU_ROM_APK "$UAPI" || ABORT "ksud_update: no manager pinned for UAPI $UAPI"
[ "$(sha256sum "$KSU_APK" | cut -d " " -f 1)" = "$KSU_SHA" ] || ABORT "ksud_update: sha256 mismatch for $KSU_APK"
EVAL "unzip -p \"$KSU_APK\" lib/arm64-v8a/libksud.so > \"$SYS/bin/ksud_rom\"" || ABORT "ksud_update: no libksud.so"
[ "$(grep -a -o '(uapi: [0-9]*)' "$SYS/bin/ksud_rom" | head -n 1)" = "(uapi: $UAPI)" ] || \
    ABORT "ksud_update: ksud is not UAPI $UAPI"
grep -a -q -F com.resukisu.resukisu "$SYS/bin/ksud_rom" || ABORT "ksud_update: unexpected ksud build"
SET_METADATA "system" "system/bin/ksud_rom" 0 2000 755 "u:object_r:system_file:s0"
EVAL "cp -f \"$SRC/ksud_update\" \"$SYS/bin/ksud_update\"" || ABORT "ksud_update: copy failed"
SET_METADATA "system" "system/bin/ksud_update" 0 2000 755 "u:object_r:system_file:s0"

# post-fs-data is the first stage with /data/adb (device-encrypted, no unlock needed). An action written in init.rc
# runs before the ones KernelSU appends to it, so the new ksud is in place for ksud's own post-fs-data.
INIT_RC="$SYS/etc/init/hw/init.rc"
EXEC="    exec u:r:ksu:s0 root root -- /system/bin/timeout 20 /system/bin/sh /system/bin/ksud_update"
if ! grep -q -x -F "$EXEC" "$INIT_RC"; then
    grep -q "^ *installkey /data$" "$INIT_RC" || ABORT "ksud_update: unexpected init.rc"
    # adreno_driver requires its guard action to stay the last one of init.rc: go before it and its comment
    awk -v cmd="$EXEC" '
        { line[NR] = $0 }
        /\/system\/bin\/gpudrv guard$/ { at = NR - 1 }
        END {
            if (at) while (at > 1 && line[at - 1] ~ /^#/) at--
            for (i = 1; i <= NR; i++) {
                if (i == at) printf "on post-fs-data\n%s\n\n", cmd
                print line[i]
            }
            if (!at) printf "\non post-fs-data\n%s\n", cmd
        }' "$INIT_RC" > "$INIT_RC.ksud" && cat "$INIT_RC.ksud" > "$INIT_RC" || ABORT "ksud_update: cannot edit init.rc"
    rm -f "$INIT_RC.ksud"
fi
[ "$(grep -c -x -F "$EXEC" "$INIT_RC")" = 1 ] || ABORT "ksud_update: init action missing"
LOG "- ksud from $KSU_NAME staged; updated at post-fs-data when the installed one is older"
unset SRC UAPI SYS INIT_RC EXEC KSU_APK KSU_SHA KSU_NAME
