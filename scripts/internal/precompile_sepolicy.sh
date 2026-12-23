#!/usr/bin/env bash
#
# Compiles the finished work dir's SELinux policy once at build time, so init does not do it on every boot (1.3 s).
#
#   precompile_sepolicy.sh build                 last step of the ROM build, after everything that edits a CIL file
#   precompile_sepolicy.sh verify                recompiles the work dir and compares policy and hash files
#   precompile_sepolicy.sh verify-images <dir>   the same on the files inside <dir>/{system,vendor,product,odm}.img
#
# Only for targets with patches/sepolicy_tighten/precompile. SEPOLICY_PRECOMPILE=false leaves the policy out.
#
# What init does (checked in the ROM's own init, INIT_SHA256 below; AOSP 17 system/core/init/selinux.cpp):
#  - /odm/etc/selinux/precompiled_sepolicy if it exists, else the /vendor one. Its .plat/.system_ext/.product
#    _sepolicy_and_mapping.sha256 files must equal /system's, /system_ext's and /product's; anything else: compile.
#  - The hash files are plain text, init hashes nothing, and there is NO hash for the vendor and odm CIL files. So:
#    * the policy is in /vendor, in the same read-only image as vendor_sepolicy.cil and plat_pub_versioned.cil: a
#      different vendor image brings its own policy or none
#    * every hash file holds one hash over ALL inputs (vendor and odm too), so images of two builds never match
#    * odm_sepolicy.cil has to stay empty, nothing on the phone could notice a changed one
#    * the packed images are checked again, a work dir edited after "build" cannot be shipped
#  - The policy version is the constant 30 (-c), not the kernel's maximum (5.4: 31, 6.12: 35; both read 30).
#
# Compiler: the ROM's own /system/bin/secilc (qemu-aarch64). Not any host secilc: upstream's leaves out the Android
# netlink bits of the policy header (nlmsg_readpriv, MAC address privacy on 5.4) without a word.

# shellcheck disable=SC1091

set -euo pipefail

source "$SRC_DIR/scripts/utils/common_utils.sh" || exit 1

INIT_SHA256="aa43e9f3609c4238d70c4d0102b6616a87af734e5e87b94936548811c7e5d9f5"
POLICY_VERSION=30
POLICY="vendor/etc/selinux/precompiled_sepolicy"
HASHES=(plat system_ext product)

DIE() { LOGE "precompile_sepolicy: $1"; exit 1; }

# ON_DISK <root> <path on the phone, no leading slash>
ON_DISK()
{
    case "$2" in
        system/*) echo "$1/system/$2" ;;
        system_ext/*) if [ -d "$1/system_ext" ]; then echo "$1/$2"; else echo "$1/system/system/$2"; fi ;;
        *) echo "$1/$2" ;;
    esac
}

HASH_FILE() { case "$1" in plat) echo "system/etc/selinux/plat_sepolicy_and_mapping.sha256" ;; *) echo "$1/etc/selinux/$1_sepolicy_and_mapping.sha256" ;; esac; }

# READ_INPUTS <root>: CILS = phone paths in the order of init's command line
READ_INPUTS()
{
    local ROOT="$1" F GENFS=202404 GENFS_FILE
    VERS="$(head -n 1 "$ROOT/vendor/etc/selinux/plat_sepolicy_vers.txt")" || DIE "no plat_sepolicy_vers.txt"
    [[ "$VERS" =~ ^[0-9]+(\.[0-9]+)?$ ]] || DIE "bad vendor policy version '$VERS'"
    [ "$(sha256sum < "$ROOT/system/system/bin/init" | cut -d " " -f 1)" = "$INIT_SHA256" ] || \
        DIE "/system/bin/init is not the one this was checked against: review its policy loading, then update INIT_SHA256"
    [ ! -e "$ROOT/odm/etc/selinux/precompiled_sepolicy" ] || DIE "/odm has a precompiled policy, init would prefer it"
    CILS=("system/etc/selinux/plat_sepolicy.cil" "system/etc/selinux/mapping/$VERS.cil")
    for F in "system/etc/selinux/mapping/$VERS.compat.cil" "system_ext/etc/selinux/system_ext_sepolicy.cil" \
        "system_ext/etc/selinux/mapping/$VERS.cil" "system_ext/etc/selinux/mapping/$VERS.compat.cil" \
        "product/etc/selinux/product_sepolicy.cil" "product/etc/selinux/mapping/$VERS.cil"; do
        [ ! -e "$(ON_DISK "$ROOT" "$F")" ] || CILS+=("$F")
    done
    CILS+=("vendor/etc/selinux/plat_pub_versioned.cil" "vendor/etc/selinux/vendor_sepolicy.cil")
    F="odm/etc/selinux/odm_sepolicy.cil"
    if [ -e "$ROOT/$F" ]; then
        ! grep -q '[^[:space:]]' "$ROOT/$F" || DIE "odm_sepolicy.cil is not empty, init has no hash that covers it"
        CILS+=("$F")
    fi
    # get_genfs_labels_version(): 202404 without the vendor file; init skips a missing file below 202504
    [ ! -e "$ROOT/vendor/etc/selinux/genfs_labels_version.txt" ] || \
        DIE "the vendor has a genfs_labels_version.txt, which was never checked against init"
    GENFS_FILE="system/etc/selinux/plat_sepolicy_genfs_$GENFS.cil"
    [ ! -e "$(ON_DISK "$ROOT" "$GENFS_FILE")" ] || CILS+=("$GENFS_FILE")
    for F in "${CILS[@]}"; do
        [ -f "$(ON_DISK "$ROOT" "$F")" ] || DIE "missing /$F"
    done
}

# INPUT_HASH <root>: over path and content of every input, the compiler and the version
INPUT_HASH()
{
    local F
    {
        echo "version $POLICY_VERSION vendor $VERS"
        for F in system/bin/secilc "${CILS[@]}"; do
            echo "$F $(sha256sum < "$(ON_DISK "$1" "$F")")"
        done
    } | sha256sum | cut -d " " -f 1
}

# COMPILE <root> <output>
COMPILE()
{
    local ROOT="$1" OUT="$2" SYS="$1/system/system" Q="$TMP/qemu" F ARGS=()
    command -v qemu-aarch64 > /dev/null || \
        DIE "qemu-aarch64 not found (install qemu-user, or build with SEPOLICY_PRECOMPILE=false: init then compiles at boot)"
    if [ ! -d "$Q" ]; then
        mkdir -p "$Q/system/bin/bootstrap" "$Q/system/lib64"
        cp -L "$SYS/bin/bootstrap/linker64" "$Q/system/bin/bootstrap/linker64"
        for F in libc libm libdl; do cp -L "$SYS/lib64/bootstrap/$F.so" "$Q/system/lib64/$F.so"; done
        cp -L "$SYS/bin/secilc" "$Q/secilc"
        chmod -R u+rwX "$Q"; chmod u+x "$Q/secilc"
    fi
    for F in "${CILS[@]}"; do ARGS+=("$(ON_DISK "$ROOT" "$F")"); done
    # init's order: plat, options, mapping, -o, -f, then the rest
    if ! qemu-aarch64 -L "$Q" -E LD_LIBRARY_PATH=/system/lib64 "$Q/secilc" "${ARGS[0]}" -m -M true -G -N -v \
        -c "$POLICY_VERSION" "${ARGS[1]}" -o "$OUT" -f /dev/null "${ARGS[@]:2}" > "$TMP/log" 2>&1; then
        tail -n 20 "$TMP/log" >&2
        DIE "the policy does not compile"
    fi
    # magic, "SE Linux", version 30, MLS + both Android netlink bits
    [ "$(head -c 24 "$OUT" | od -An -tx1 | tr -d ' \n')" = "8cff7cf908000000""5345204c696e7578""1e000000""010000c0" ] || \
        DIE "unexpected policy header: $(head -c 24 "$OUT" | od -An -tx1 | tr -d '\n')"
}

VERIFY()
{
    local ROOT="$1" H WANT F
    [ -f "$ROOT/$POLICY" ] || DIE "/$POLICY is missing"
    READ_INPUTS "$ROOT"
    WANT="$(INPUT_HASH "$ROOT")"
    for H in "${HASHES[@]}"; do
        for F in "$(HASH_FILE "$H")" "$POLICY.${H}_sepolicy_and_mapping.sha256"; do
            [ "$(cat "$(ON_DISK "$ROOT" "$F")" 2> /dev/null)" = "$WANT" ] || \
                DIE "/$F does not match the CIL files (changed after the policy was compiled?)"
        done
    done
    COMPILE "$ROOT" "$TMP/verify"
    cmp -s "$TMP/verify" "$ROOT/$POLICY" || DIE "/$POLICY is not what these CIL files compile to"
    LOG "- Precompiled SELinux policy matches its ${#CILS[@]} CIL files ($(stat -c %s "$TMP/verify") bytes)"
}

# UNPACK <dir with the images> <root>: every file VERIFY reads, taken out of the images
UNPACK()
{
    local P RAW PHONE IMG_PATH DST LIST
    LIST="$(cd "$WORK_DIR" && find -L system/system/etc/selinux system/system/system_ext/etc/selinux system_ext/etc/selinux \
        product/etc/selinux vendor/etc/selinux odm/etc/selinux -type f 2> /dev/null || true)"
    LIST+=$'\n'"system/system/bin/init"$'\n'"system/system/bin/secilc"$'\n'"system/system/bin/bootstrap/linker64"
    for P in libc libm libdl; do LIST+=$'\n'"system/system/lib64/bootstrap/$P.so"; done
    for P in system system_ext product vendor odm; do
        [ -d "$WORK_DIR/$P" ] && [ ! -L "$WORK_DIR/$P" ] || continue
        [ -f "$1/$P.img" ] || DIE "no $P.img"
        RAW="$1/$P.img"
        if [ "$(head -c 4 "$RAW" | od -An -tx1 | tr -d ' ')" = 3aff26ed ]; then
            RAW="$TMP/$P.raw"
            simg2img "$1/$P.img" "$RAW" || DIE "simg2img $P failed"
        fi
        while IFS= read -r PHONE; do
            [[ "$PHONE" == "$P/"* ]] || continue
            IMG_PATH="/${PHONE#"$P/"}"
            DST="$2/$PHONE"
            mkdir -p "${DST%/*}"
            dump.erofs --cat --path="$IMG_PATH" "$RAW" > "$DST" || DIE "cannot read $IMG_PATH from $P.img"
            cmp -s "$DST" "$WORK_DIR/$PHONE" || DIE "$P.img: $IMG_PATH is not the work dir's file"
        done <<< "$LIST"
        # a file the work dir does not have, but init would prefer
        # (dump.erofs exits 0 for a missing path, so read the listing, and make sure it is one)
        if [ "$P" = odm ]; then
            dump.erofs --ls --path=/etc/selinux "$RAW" > "$TMP/ls" 2>&1 || DIE "cannot list /etc/selinux in odm.img"
            grep -q odm_property_contexts "$TMP/ls" || DIE "cannot list /etc/selinux in odm.img"
            ! grep -q precompiled_sepolicy "$TMP/ls" || DIE "odm.img has a precompiled policy"
        fi
        [ "$RAW" = "$1/$P.img" ] || rm -f "$RAW"
    done
}

[ -f "$SRC_DIR/target/$TARGET_CODENAME/patches/sepolicy_tighten/precompile" ] || exit 0
MODE="${1:-}"
if [ "${SEPOLICY_PRECOMPILE:-true}" = false ]; then
    [ ! -e "$WORK_DIR/$POLICY" ] || DIE "SEPOLICY_PRECOMPILE=false, but the work dir has a policy: build it again"
    LOGW "No precompiled SELinux policy (SEPOLICY_PRECOMPILE=false), init compiles it at every boot"
    exit 0
fi
TMP="$(mktemp -d -p "${WORK_DIR%/*}")"
trap 'rm -rf "$TMP"' EXIT

case "$MODE" in
    build)
        [ "$TARGET_OS_FILE_SYSTEM_TYPE" = erofs ] || DIE "only for read-only (erofs) images, not $TARGET_OS_FILE_SYSTEM_TYPE"
        READ_INPUTS "$WORK_DIR"
        COMPILE "$WORK_DIR" "$TMP/policy"
        HASH="$(INPUT_HASH "$WORK_DIR")"
        cp "$TMP/policy" "$WORK_DIR/$POLICY"
        SET_METADATA "vendor" "etc/selinux/precompiled_sepolicy" 0 0 644 "u:object_r:vendor_configs_file:s0" || DIE "metadata"
        for H in "${HASHES[@]}"; do
            F="$(ON_DISK "$WORK_DIR" "$(HASH_FILE "$H")")"
            # Samsung's file and its label exist already; init needs it on both sides or on neither
            [ -f "$F" ] || DIE "/$(HASH_FILE "$H") is missing in the source firmware"
            echo "$HASH" > "$F"
            echo "$HASH" > "$WORK_DIR/$POLICY.${H}_sepolicy_and_mapping.sha256"
            SET_METADATA "vendor" "etc/selinux/precompiled_sepolicy.${H}_sepolicy_and_mapping.sha256" 0 0 644 \
                "u:object_r:vendor_configs_file:s0" || DIE "metadata"
        done
        for F in "" .plat_sepolicy_and_mapping.sha256 .system_ext_sepolicy_and_mapping.sha256 .product_sepolicy_and_mapping.sha256; do
            chmod 644 "$WORK_DIR/$POLICY$F"
            [ "$(grep -c -x -F "$POLICY$F 0 0 644 capabilities=0x0" "$WORK_DIR/configs/fs_config-vendor")" = 1 ] || DIE "/$POLICY$F: owner/mode entry"
            E="/$POLICY$F"
            [ "$(grep -c -x -F "${E//./\\.} u:object_r:vendor_configs_file:s0" "$WORK_DIR/configs/file_context-vendor")" = 1 ] || DIE "/$POLICY$F: label entry"
        done
        VERIFY "$WORK_DIR"
        ;;
    verify) VERIFY "$WORK_DIR" ;;
    verify-images)
        [ -d "${2:-}" ] || DIE "usage: verify-images <dir>"
        UNPACK "$2" "$TMP/root"
        VERIFY "$TMP/root"
        ;;
    *) DIE "usage: build | verify | verify-images <dir>" ;;
esac

exit 0
