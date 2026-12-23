#!/usr/bin/env bash
#
# Compiles the split SELinux policy of the work dir the way init does at boot (secilc on plat + mapping + system_ext
# + product + vendor + odm CIL), so a patch that adds a rule naming a missing type, duplicating a declaration or
# breaking the syntax fails the build here instead of bootlooping the phone. init compiles with -N (neverallows are not
# enforced), so a second compile checks them: a violating allow rule of ours fails the build unless it is listed with a
# reason in sepolicy_neverallow.list. A third compile leaves out the types we put into attributes: a stock rule that
# violates only with them is ours too. What stock violates by itself is only counted. For a52sxq, whose exceptions the list
# holds, an entry that no longer violates fails too: the list is exactly what is left, so nothing can come back unseen.
#
# secilc is not built by build_dependencies.sh: set SECILC, or it is looked up in PATH and in an AOSP out dir
# (~/git/android/out/host/linux-x86/bin/secilc). Without it the build fails, unless ALLOW_NO_SECILC=true.

# shellcheck disable=SC1091

set -eu

source "$SRC_DIR/scripts/utils/build_utils.sh" || exit 1

SECILC="${SECILC:-}"
if [ -z "$SECILC" ]; then
    SECILC="$(command -v secilc 2> /dev/null || true)"
fi
if [ -z "$SECILC" ] && [ -x "$HOME/git/android/out/host/linux-x86/bin/secilc" ]; then
    SECILC="$HOME/git/android/out/host/linux-x86/bin/secilc"
fi
# Upstream SELinux userspace secilc (3.9, built from SELinuxProject/selinux) kept outside any AOSP tree
if [ -z "$SECILC" ] && [ -x "$HOME/.local/share/oneui9-tools/secilc" ]; then
    SECILC="$HOME/.local/share/oneui9-tools/secilc"
fi
if [ -z "$SECILC" ] || [ ! -x "$SECILC" ]; then
    [[ "${ALLOW_NO_SECILC:-false}" == "true" ]] || \
        { LOGE "secilc not found (set SECILC, or ALLOW_NO_SECILC=true to build with an unchecked SELinux policy)"; exit 1; }
    LOGW "secilc not found (set SECILC), the SELinux policy is not checked"
    exit 0
fi

SYS="$WORK_DIR/system/system"
VERS_FILE="$WORK_DIR/vendor/etc/selinux/plat_sepolicy_vers.txt"
[ -f "$VERS_FILE" ] || { LOGE "No vendor plat_sepolicy_vers.txt"; exit 1; }
VER="$(head -n 1 "$VERS_FILE" | tr -d "[:space:]")"

# FIND_PART <path under the partition root> for system_ext/product: their own partition or inside /system
FIND_PART()
{
    local p
    for p in "$WORK_DIR/$1" "$SYS/$1"; do
        [ -f "$p" ] && echo "$p" && return 0
    done
    return 0
}

ARGS=("$SYS/etc/selinux/plat_sepolicy.cil" "$SYS/etc/selinux/mapping/$VER.cil")
[ -f "$SYS/etc/selinux/mapping/$VER.compat.cil" ] && ARGS+=("$SYS/etc/selinux/mapping/$VER.compat.cil")
for f in system_ext/etc/selinux/system_ext_sepolicy.cil "system_ext/etc/selinux/mapping/$VER.cil" \
    product/etc/selinux/product_sepolicy.cil "product/etc/selinux/mapping/$VER.cil"; do
    p="$(FIND_PART "$f")"
    [ -n "$p" ] && ARGS+=("$p")
done
for f in vendor/etc/selinux/plat_pub_versioned.cil vendor/etc/selinux/vendor_sepolicy.cil odm/etc/selinux/odm_sepolicy.cil; do
    [ -f "$WORK_DIR/$f" ] && ARGS+=("$WORK_DIR/$f")
done
for f in "${ARGS[@]:0:2}"; do
    [ -f "$f" ] || { LOGE "Missing ${f//$WORK_DIR\//}"; exit 1; }
done

OUT="$(mktemp -d)"
trap 'rm -rf "$OUT"' EXIT
# -vvv: without it secilc prints only the first few rules of each violated neverallow
"$SECILC" -v -v -v -m -M true -G -c 30 "${ARGS[@]}" -o "$OUT/never" -f /dev/null > "$OUT/never.log" 2>&1 &
NEVER_PID=$!
NEVER="$SRC_DIR/scripts/internal/sepolicy_neverallow.py"
mkdir "$OUT/base"
python3 -I "$NEVER" baseline "$OUT/base" "${FW_DIR:?}" "${ARGS[@]}" || { LOGE "Cannot leave our types out of the policy"; exit 1; }
"$SECILC" -v -v -v -m -M true -G -c 30 "$OUT/base/"*.cil -o "$OUT/base/never" -f /dev/null > "$OUT/base/never.log" 2>&1 &
BASE_PID=$!
if ! "$SECILC" -m -M true -G -N -c 30 "${ARGS[@]}" -o "$OUT/policy" -f /dev/null > "$OUT/log" 2>&1; then
    # already failing: only reap the second compile before the temp dir goes, its result does not matter
    wait "$NEVER_PID" "$BASE_PID" || true
    LOGE "The SELinux policy does not compile (init would fail at boot):"
    tail -n 20 "$OUT/log" >&2
    exit 1
fi
LOG "- SELinux policy compiles (${#ARGS[@]} CIL files, vendor $VER, $(stat -c %s "$OUT/policy") bytes)"

wait "$BASE_PID" || true # its log says why it failed, sepolicy_neverallow.py reads it
if ! wait "$NEVER_PID"; then
    EXACT=()
    [ "${TARGET_CODENAME:-}" != a52sxq ] || EXACT=(exact)
    python3 -I "$NEVER" check "$OUT/never.log" "$SRC_DIR/scripts/internal/sepolicy_neverallow.list" "$FW_DIR" \
        "$OUT/base/never.log" "$OUT/base/never" "${EXACT[@]}" \
        || { LOGE "neverallow violations differ from sepolicy_neverallow.list (fix the rule, or review the list)"; exit 1; }
fi

exit 0
