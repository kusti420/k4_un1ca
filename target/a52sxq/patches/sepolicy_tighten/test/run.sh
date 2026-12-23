#!/usr/bin/env bash
# scripts/internal/precompile_sepolicy.sh on a copy of a built work dir's policy files (BASE_WORK_DIR or WORK_DIR,
# default the main checkout's): the policy equals an independent run of init's own command line, init's hash decision
# accepts it, and every change made afterwards (work dir or image) is refused.
set -euo pipefail
SRC_DIR="$(cd "$(dirname "$0")/../../../../.." && pwd)"
BASE="${BASE_WORK_DIR:-${WORK_DIR:-$HOME/git/MonsterROM/out/target/a52sxq/work_dir}}"
PATH="$PATH:$HOME/git/MonsterROM/out/tools/bin"
if [ ! -f "$BASE/system/system/bin/secilc" ] || ! command -v qemu-aarch64 > /dev/null; then
    echo "SKIPPED PART: precompiled policy (needs a built work dir and qemu-aarch64)"; exit 0
fi
T="$(mktemp -d)"; trap 'rm -rf "$T"' EXIT
W="$T/work_dir"; mkdir -p "$W/configs" "$W/system/system/lib64/bootstrap" "$W/system/system/bin/bootstrap"
for d in system/system/etc system/system/system_ext/etc vendor/etc odm/etc product/etc; do
    mkdir -p "$W/$d"; cp -r "$BASE/$d/selinux" "$W/$d/"
done
cp -L "$BASE"/system/system/bin/{init,secilc} "$W/system/system/bin/"
cp -L "$BASE/system/system/bin/bootstrap/linker64" "$W/system/system/bin/bootstrap/"
cp -L "$BASE"/system/system/lib64/bootstrap/{libc,libm,libdl}.so "$W/system/system/lib64/bootstrap/"
chmod -R u+rwX "$W"
for p in system vendor odm product; do cp "$BASE/configs/file_context-$p" "$BASE/configs/fs_config-$p" "$W/configs/"; done
rm -f "$W"/vendor/etc/selinux/precompiled_sepolicy*
sed -i '/precompiled_sepolicy/d' "$W"/configs/*-vendor
export SRC_DIR WORK_DIR="$W" TARGET_CODENAME=a52sxq TARGET_OS_FILE_SYSTEM_TYPE=erofs
unset SEPOLICY_PRECOMPILE
TOOL="$SRC_DIR/scripts/internal/precompile_sepolicy.sh"
V="$W/vendor/etc/selinux"; SE="$W/system/system/etc/selinux"
FAILS=0; bad() { echo "FAIL $*"; FAILS=$((FAILS + 1)); }
refused() { # refused <name> <text> <command...>
    local n="$1" t="$2"; shift 2
    if "$@" > "$T/log" 2>&1; then bad "$n: accepted"; elif ! grep -q -F -- "$t" "$T/log"; then bad "$n: other reason: $(tail -n 2 "$T/log")"; else echo "ok: refused: $n"; fi
}
refused "no policy" "is missing" bash "$TOOL" verify
bash "$TOOL" build > "$T/log" 2>&1 || { cat "$T/log"; exit 1; }
bash "$TOOL" build > "$T/log" 2>&1 || { echo "second run:"; cat "$T/log"; exit 1; }

# init's argument vector, written out from its disassembly and not taken from the tool
X="$W/system/system/system_ext/etc/selinux"; Q="$T/q"; mkdir -p "$Q/system/bin/bootstrap" "$Q/system/lib64"
cp "$W/system/system/bin/bootstrap/linker64" "$Q/system/bin/bootstrap/"; cp "$W"/system/system/lib64/bootstrap/*.so "$Q/system/lib64/"
qemu-aarch64 -L "$Q" -E LD_LIBRARY_PATH=/system/lib64 "$W/system/system/bin/secilc" "$SE/plat_sepolicy.cil" -m -M true -G -N -v -c 30 \
    "$SE/mapping/30.0.cil" -o "$T/init-policy" -f /dev/null "$SE/mapping/30.0.compat.cil" "$X/system_ext_sepolicy.cil" "$X/mapping/30.0.cil" \
    "$X/mapping/30.0.compat.cil" "$W/product/etc/selinux/product_sepolicy.cil" "$W/product/etc/selinux/mapping/30.0.cil" \
    "$V/plat_pub_versioned.cil" "$V/vendor_sepolicy.cil" "$W/odm/etc/selinux/odm_sepolicy.cil" > "$T/log" 2>&1 || { tail "$T/log"; exit 1; }
if cmp "$T/init-policy" "$V/precompiled_sepolicy"; then echo "ok: equal to init's own compile ($(sha256sum < "$T/init-policy" | cut -c1-16))"; else bad "differs from init's compile"; fi
for h in "$SE/plat" "$X/system_ext" "$W/product/etc/selinux/product"; do
    [ -s "$h"_sepolicy_and_mapping.sha256 ] && cmp -s "$h"_sepolicy_and_mapping.sha256 "$V/precompiled_sepolicy.${h##*/}_sepolicy_and_mapping.sha256" || bad "init would refuse ${h##*/}"
done

plant() { # plant <name> <file> <expected text> <mode...>: one appended line, checked, taken back
    cp "$2" "$T/save"; echo '(allow shell kernel (file (read)))' >> "$2"; refused "$1" "$3" bash "$TOOL" "${@:4}"; cp "$T/save" "$2"
}
M="does not match the CIL files"
plant "vendor CIL changed" "$V/vendor_sepolicy.cil" "$M" verify
plant "versioned CIL changed" "$V/plat_pub_versioned.cil" "$M" verify
plant "platform CIL changed" "$SE/plat_sepolicy.cil" "$M" verify
plant "mapping changed" "$SE/mapping/30.0.cil" "$M" verify
plant "system_ext CIL changed" "$X/system_ext_sepolicy.cil" "$M" verify
plant "product CIL changed" "$W/product/etc/selinux/product_sepolicy.cil" "$M" verify
plant "odm CIL not empty" "$W/odm/etc/selinux/odm_sepolicy.cil" "is not empty" verify
plant "odm CIL not empty (build)" "$W/odm/etc/selinux/odm_sepolicy.cil" "is not empty" build
plant "other init" "$W/system/system/bin/init" "not the one" build
plant "policy changed" "$V/precompiled_sepolicy" "is not what" verify
plant "hash changed" "$SE/plat_sepolicy_and_mapping.sha256" "$M" verify
touch "$W/odm/etc/selinux/precompiled_sepolicy"; refused "odm policy" "init would prefer it" bash "$TOOL" verify; rm "$W/odm/etc/selinux/precompiled_sepolicy"
bash "$TOOL" verify > "$T/log" 2>&1 || { bad "restored files refused"; cat "$T/log"; }

if command -v mkfs.erofs > /dev/null && command -v dump.erofs > /dev/null && command -v img2simg > /dev/null; then
    I="$T/img"; mkdir "$I"
    for p in system vendor odm product; do mkfs.erofs -zlz4hc "$I/$p.raw" "$W/$p" > /dev/null 2>&1; img2simg "$I/$p.raw" "$I/$p.img"; done
    if bash "$TOOL" verify-images "$I" > "$T/log" 2>&1; then echo "ok: packed images"; else bad "good images refused"; cat "$T/log"; fi
    plant "work dir changed after packing" "$V/vendor_sepolicy.cil" "is not the work dir's file" verify-images "$I"
    O="$W/odm/etc/selinux/precompiled_sepolicy"; cp "$I/odm.img" "$T/odm.good"
    echo old > "$O"; mkfs.erofs -zlz4hc "$T/odm.bad" "$W/odm" > /dev/null 2>&1; rm "$O"; cp "$T/odm.bad" "$I/odm.img"
    refused "odm image with a policy" "odm.img has a precompiled policy" bash "$TOOL" verify-images "$I"
    cp "$T/odm.good" "$I/odm.img"
    cp "$V/vendor_sepolicy.cil" "$T/save2"; echo '(allow shell kernel (file (read)))' >> "$V/vendor_sepolicy.cil"
    mkfs.erofs -zlz4hc "$I/vendor.img" "$W/vendor" > /dev/null 2>&1
    refused "vendor image packed with a changed CIL" "$M" bash "$TOOL" verify-images "$I"
    cp "$T/save2" "$V/vendor_sepolicy.cil"
else
    echo "SKIPPED PART: images (needs mkfs.erofs, dump.erofs, img2simg)"
fi
# init loads a stale policy without a message, so the build must run both steps, stop when one fails, and in this order:
# after the last step that can edit a CIL file, and between packing the images and writing the zip.
in_order() { # FILE REGEX...: each matches, and every match of one comes before every match of the next
    local f=$1 re last=0 n; shift
    for re in "$@"; do
        n=$(grep -nE "$re" "$f" | cut -d: -f1)
        [ -n "$n" ] && [ "$(head -n1 <<< "$n")" -gt "$last" ] || return 1
        last=$(tail -n1 <<< "$n")
    done
}
sites() { # MAKE_ROM CREATE_TARGET_FILES
    in_order "$1" '^ *"\$SRC_DIR/scripts/(internal/(apply_modules|check_sepolicy|build_boot_image)|apktool)\.sh"' \
        '^ *"\$SRC_DIR/scripts/internal/precompile_sepolicy\.sh" build \|\| exit 1$' '> "\$WORK_DIR/\.completed"' &&
    in_order "$2" '^ *"\$SRC_DIR/scripts/build_fs_image\.sh"' \
        '^ *"\$SRC_DIR/scripts/internal/precompile_sepolicy\.sh" verify-images "\$TMP_DIR" \|\| exit 1$' 'LOG "- Creating zip"'
}
MR="$SRC_DIR/scripts/make_rom.sh" TF="$SRC_DIR/scripts/internal/create_target_files_zip.sh"
if sites "$MR" "$TF"; then echo "ok: build order"; else bad "make_rom.sh or create_target_files_zip.sh does not run the policy steps in the right place"; fi
for f in "$MR" "$TF"; do
    for edit in '/precompile_sepolicy\.sh/d' '/precompile_sepolicy\.sh/s/ || exit 1//' '/precompile_sepolicy\.sh/{h;d};$G'; do
        sed "$edit" "$f" > "$T/site"
        if [ "$f" = "$MR" ]; then sites "$T/site" "$TF"; else sites "$MR" "$T/site"; fi && bad "accepted $(basename "$f") after $edit"
    done
done
[ "$FAILS" = 0 ] || { echo "precompiled policy: $FAILS FAILED"; exit 1; }
echo "precompiled policy: all ok"
