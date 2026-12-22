#!/usr/bin/env bash
# Host test of hma_config_prop: bash test/run.sh
#  - customize.sh on a copy of a built work dir's SELinux files (BASE_WORK_DIR, default the main checkout's
#    out/target/a52sxq/work_dir; skipped with a message when there is none or no secilc) appends the type once
#    (second run changes nothing), puts it into system_internal_property_type and NOT into any public / restricted /
#    core property attribute, and the whole policy compiles with secilc the way init does (-N)
#  - the type is only named by four allow rules (system_server, system_app: set + read), nothing for appdomain or shell
#  - the property context is the exact prefix persist.sys.hma_list.
set -euo pipefail
HERE="$(cd "$(dirname "$0")/.." && pwd)"
SRC="$(cd "$HERE/../../../.." && pwd)"
BASE="${BASE_WORK_DIR:-$HOME/git/MonsterROM/out/target/a52sxq/work_dir}"
SECILC="${SECILC:-$HOME/git/android/out/host/linux-x86/bin/secilc}"
ANALYZE="${SEPOLICY_ANALYZE:-$HOME/git/android/out/host/linux-x86/bin/sepolicy-analyze}"
TMP="$(mktemp -d)"; trap 'rm -rf "$TMP"' EXIT

# static checks on the sources
python3 - "$HERE" << 'PYEOF'
import re, sys
here = sys.argv[1]
cil = open(here + "/sepolicy/hma.cil").read()
rules = [l for l in cil.split("\n") if l.startswith("(") and "hma_config_prop" in l and not l.startswith("(type ") and not l.startswith("(roletype ")]
who = sorted(set(re.match(r"\(allow (\w+) ", l).group(1) for l in rules))
assert who == ["system_app", "system_server"], who
assert len(rules) == 4, rules
assert not re.search(r"(?m)^\(typeattributeset", cil)
pc = open(here + "/sepolicy/property_contexts").read()
assert re.search(r"^persist\.sys\.hma_list\.\s+u:object_r:hma_config_prop:s0 prefix string$", pc, re.M), pc
print("hma_prop: sources ok")
PYEOF

if [ ! -f "$BASE/system/system/etc/selinux/plat_sepolicy.cil" ] || [ ! -x "$SECILC" ]; then
    echo "hma_prop: no built work dir ($BASE) or secilc ($SECILC): policy compile skipped"
    exit 0
fi
W="$TMP/work_dir"
for d in system/system/etc/selinux system/system/system_ext/etc/selinux vendor/etc/selinux product/etc/selinux; do
    mkdir -p "$W/$d"
    cp -r "$BASE/$d/." "$W/$d/"
done
CIL="$W/system/system/etc/selinux/plat_sepolicy.cil"
PC="$W/system/system/etc/selinux/plat_property_contexts"
grep -q hma_config_prop "$CIL" && { echo "base policy already has hma_config_prop"; exit 1; }
run() {
    (
        ABORT() { echo "ABORT: $*"; exit 1; }
        LOG_STEP_IN() { :; }
        LOG_STEP_OUT() { :; }
        MODPATH="$HERE" WORK_DIR="$W" SRC_DIR="$SRC"
        . "$HERE/customize.sh"
    )
}
run
cp "$CIL" "$TMP/after1.cil"; cp "$PC" "$TMP/after1.pc"
run
cmp "$CIL" "$TMP/after1.cil" && cmp "$PC" "$TMP/after1.pc" || { echo "second run changed the policy"; exit 1; }
[ "$(grep -c "^(type hma_config_prop)" "$CIL")" = 1 ]
[ "$(grep -c "^persist.sys.hma_list." "$PC")" = 1 ]
for a in property_type system_property_type system_internal_property_type; do
    [ "$(grep -c "^(typeattributeset $a (" "$CIL")" = 1 ]
    grep -q "^(typeattributeset $a (hma_config_prop " "$CIL"
done
# no attribute that apps read through
if grep -E "^\(typeattributeset [a-z_]*(public|restricted|core|exported)[a-z_]*property[a-z_]* \(.*hma_config_prop" "$CIL"; then
    echo "hma_config_prop is in an app-readable property attribute"; exit 1
fi
echo "hma_prop: customize.sh ok, idempotent, internal type only"

ARGS=("$CIL")
VER="$(head -n 1 "$W/vendor/etc/selinux/plat_sepolicy_vers.txt" | tr -d '[:space:]')"
ARGS+=("$W/system/system/etc/selinux/mapping/$VER.cil")
[ -f "$W/system/system/etc/selinux/mapping/$VER.compat.cil" ] && ARGS+=("$W/system/system/etc/selinux/mapping/$VER.compat.cil")
for f in system/system/system_ext/etc/selinux/system_ext_sepolicy.cil "system/system/system_ext/etc/selinux/mapping/$VER.cil"; do
    [ -f "$W/$f" ] && ARGS+=("$W/$f")
done
[ -f "$W/product/etc/selinux/product_sepolicy.cil" ] && ARGS+=("$W/product/etc/selinux/product_sepolicy.cil")
[ -f "$W/product/etc/selinux/mapping/$VER.cil" ] && ARGS+=("$W/product/etc/selinux/mapping/$VER.cil")
for f in vendor/etc/selinux/plat_pub_versioned.cil vendor/etc/selinux/vendor_sepolicy.cil; do
    [ -f "$W/$f" ] && ARGS+=("$W/$f")
done
"$SECILC" -m -M true -G -N -c 30 "${ARGS[@]}" -o "$TMP/policy" -f /dev/null > "$TMP/secilc.log" 2>&1 || { tail -20 "$TMP/secilc.log"; exit 1; }
echo "hma_prop: policy compiles ($(stat -c %s "$TMP/policy") bytes)"
if [ -x "$ANALYZE" ]; then
    ATTRS="$("$ANALYZE" "$TMP/policy" attribute -r hma_config_prop | sed 's/^[[:space:]]*//' | sort | tr '\n' ' ')"
    [ "$ATTRS" = "property_type system_internal_property_type system_property_type " ] || { echo "attributes of hma_config_prop: $ATTRS"; exit 1; }
    echo "hma_prop: compiled policy: hma_config_prop is in exactly property_type, system_property_type, system_internal_property_type (not public / restricted / core)"
fi
