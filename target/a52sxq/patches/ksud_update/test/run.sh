#!/usr/bin/env bash
# Host test of ksud_update: the build side (real customize.sh of knox_kernel_compat and ksud_update on a fake work
# dir, real pinned APKs) and the on-phone script (script.sh). Usage: run.sh [repo root]
HERE="$(cd "$(dirname "$0")" && pwd)"
ROOT="${1:-$(cd "$HERE/../../../../.." && pwd)}"
T="$(mktemp -d)"
trap 'rm -rf "$T"' EXIT
bad=0
fail() { echo "FAIL $CASE: $*"; bad=1; }
P=target/a52sxq/patches

# a fake source tree: the real patch files, copied so a case can change them
fresh() {
    rm -rf "$T/src" "$T/work" "$T/meta" "$T/log" "$T/err"
    mkdir -p "$T/src/$P/kernel_selector" "$T/src/$P/first_boot_defaults" "$T/src/prebuilts/kernel"
    mkdir -p "$T/work/system/system/etc/init/hw" "$T/work/system/system/bin"
    cp -r "$ROOT/$P/knox_kernel_compat" "$ROOT/$P/kernel_bone_machine" "$T/src/$P/"
    [ ! -d "$ROOT/$P/ksud_update" ] || cp -r "$ROOT/$P/ksud_update" "$T/src/$P/"
    cp "$ROOT/$P/kernel_selector/lib.sh" "$ROOT/$P/kernel_selector/kernels.conf" "$T/src/$P/kernel_selector/"
    for d in "$ROOT/$P/kernel_selector/prebuilt/"*/; do
        d="$(basename "$d")"
        mkdir -p "$T/src/$P/kernel_selector/prebuilt/$d"
        cp "$ROOT/$P/kernel_selector/prebuilt/$d/SHA256SUMS" "$T/src/$P/kernel_selector/prebuilt/$d/"
    done
    ln -s "$ROOT/prebuilts/kernel/bone-machine" "$T/src/prebuilts/kernel/bone-machine"
    RC="$T/work/system/system/etc/init/hw/init.rc"
    printf '%s\n' 'on post-fs-data' '    installkey /data' '' '# guard comment' \
        'on post-fs-data && property:ro.gpudrv.rootfree=0' \
        '    exec u:r:ksu:s0 root root -- /system/bin/timeout 20 /system/bin/sh /system/bin/gpudrv guard' > "$RC"
    cp "$RC" "$T/init.stock"
}
patch() ( # patch NAME: run that patch's customize.sh as the build does (subshell: ABORT ends only the patch)
    SRC_DIR="$T/src" WORK_DIR="$T/work"
    LOG() { echo "$*" >> "$T/log"; }
    ABORT() { echo "$*" >&2; exit 1; }
    EVAL() { eval "$1"; }
    SET_METADATA() { echo "$*" >> "$T/meta"; }
    . "$SRC_DIR/$P/$1/customize.sh" 2> "$T/err"
)
table() { sed -i "s/^\([0-9a-f]\{64\}\) 5 $1/\1 7 $1/" "$T/src/$P/ksud_update/kernels.uapi" 2> /dev/null; }
all7() { sed -i 's/^\([0-9a-f]\{64\}\) 5 /\1 7 /' "$T/src/$P/ksud_update/kernels.uapi" 2> /dev/null; }
manager() { sha256sum "$T/work/.extra_preload/ReSukiSU/base.apk" 2> /dev/null | cut -c1-8; }
reason() { cat "$T/err" 2> /dev/null; }

CASE="shipped kernels (UAPI 5)"; fresh
patch knox_kernel_compat || fail "knox: $(reason)"
[ "$(manager)" = 29516aa9 ] || fail "manager $(manager), want the ReSukiSU one"
patch ksud_update || fail "ksud_update: $(reason)"
cmp -s "$RC" "$T/init.stock" && [ ! -e "$T/work/system/system/bin/ksud_rom" ] && [ ! -e "$T/meta" ] || fail "build changed"

CASE="all kernels UAPI 7"; fresh; all7
patch knox_kernel_compat || fail "knox: $(reason)"
[ "$(manager)" = 5c6bcda2 ] || fail "manager $(manager), want the BakaSU one"
patch ksud_update || fail "ksud_update: $(reason)"
[ "$(grep -a -o '(uapi: [0-9]*)' "$T/work/system/system/bin/ksud_rom" 2> /dev/null)" = "(uapi: 7)" ] || fail "no UAPI 7 ksud_rom"
cmp -s "$T/work/system/system/bin/ksud_update" "$ROOT/$P/ksud_update/ksud_update" || fail "script not installed"
for f in ksud_rom ksud_update; do
    grep -q -x -F "system system/bin/$f 0 2000 755 u:object_r:system_file:s0" "$T/meta" 2> /dev/null || fail "metadata of $f"
done
[ "$(grep -c 'system/bin/ksud_update' "$RC")" = 1 ] || fail "init action count"
[ "$(grep -n 'system/bin/ksud_update' "$RC" | cut -d: -f1)" -lt "$(grep -n 'guard comment' "$RC" | cut -d: -f1)" ] 2> /dev/null || fail "not before the guard"
[ "$(tail -n 3 "$RC")" = "$(tail -n 3 "$T/init.stock")" ] || fail "guard block no longer last"
cp "$RC" "$T/once"; patch ksud_update || fail "second run: $(reason)"; cmp -s "$RC" "$T/once" || fail "not idempotent"

CASE="no guard in init.rc"; fresh; all7; printf 'on post-fs-data\n    installkey /data\n' > "$RC"
patch ksud_update || fail "$(reason)"
[ "$(tail -n 1 "$RC" | grep -c 'system/bin/ksud_update')" = 1 ] || fail "action not appended"

for k in "5.4" "6.12," "6.12 SUSFS"; do
    CASE="only $k moved to UAPI 7"; fresh; table "$k"
    patch knox_kernel_compat && fail "knox accepted a mix"
    reason | grep -q "different KernelSU UAPI" || fail "reason: $(reason)"
    patch ksud_update && fail "ksud_update accepted a mix"
done

CASE="unlisted kernel zip"; fresh; all7; sed -i '/6\.12 SUSFS/d' "$T/src/$P/ksud_update/kernels.uapi" 2> /dev/null
patch knox_kernel_compat && fail "knox accepted an unlisted zip"
reason | grep -q "not listed" || fail "reason: $(reason)"

CASE="stock kernel"; fresh; all7; : > "$T/src/$P/kernel_bone_machine/disable"
patch ksud_update || fail "$(reason)"; cmp -s "$RC" "$T/init.stock" || fail "init.rc changed"

CASE="script, real ksud binaries"; mkdir -p "$T/real/adb"
unzip -p "$ROOT/prebuilts/kernel/bone-machine/ReSukiSU_v4.2.0-rc3_35222-arm64-v8a-release.apk" lib/arm64-v8a/libksud.so > "$T/real/adb/ksud"
unzip -p "$ROOT/prebuilts/kernel/bone-machine/BakaSU_v1.0.0_35341-arm64-v8a-release.apk" lib/arm64-v8a/libksud.so > "$T/real/rom" 2> /dev/null
KSUD_UPDATE_ADB="$T/real/adb" KSUD_UPDATE_ROM="$T/real/rom" KSUD_UPDATE_KERNEL="echo uapi_version: 7" KSUD_UPDATE_OWNER= \
    KSUD_UPDATE_LABEL= KSUD_UPDATE_LOG="$T/real/log" sh "$ROOT/$P/ksud_update/ksud_update"
grep -q -x -F 'ksud_update: updated UAPI 5 -> 7' "$T/real/log" 2> /dev/null && cmp -s "$T/real/adb/ksud" "$T/real/rom" || \
    fail "35222 ksud not replaced: $(cat "$T/real/log" 2> /dev/null)"

CASE="script"; bash "$HERE/script.sh" "$ROOT/$P/ksud_update/ksud_update" || fail "script.sh"
[ $bad = 0 ] && echo "ksud_update: build cases ok"
exit $bad
