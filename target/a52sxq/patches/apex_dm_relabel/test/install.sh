#!/usr/bin/env bash
# customize.sh on a copy of the stock policy, called by run.sh: what lands in the ROM, that secilc still compiles the
# platform policy, that building over an already patched work dir changes nothing, and that a base it does not fit stops
# the build. Neverallow rules are not checked here (30 s): the build does that in scripts/internal/check_sepolicy.sh.
# CUSTOMIZE / CIL_RULES = another version of customize.sh / sepolicy.cil.
set -uo pipefail
HERE="$(cd "$(dirname "$0")/.." && pwd)"
ROOT="$(cd "$HERE/../../../.." && pwd)"
CUSTOMIZE="${CUSTOMIZE:-$HERE/customize.sh}"
STOCK="${STOCK_CIL:-${OUT:+$OUT/fw/SM-S948B_EUX/system/system/etc/selinux/plat_sepolicy.cil}}"
[ -n "$STOCK" ] && [ -f "$STOCK" ] || { echo "SKIPPED PART: install (needs the stock policy: OUT or STOCK_CIL)"; exit 0; }
T="$(mktemp -d)"
trap 'rm -rf "$T"' EXIT
FAILS=0
bad() { echo "FAIL [install] $*"; FAILS=$((FAILS + 1)); }

mkdir -p "$T/src/target/a52sxq/patches/apex_dm_relabel"
cp "$HERE"/{apex_dm_relabel,apex_dm_relabel.rc,sepolicy.cil} "$T/src/target/a52sxq/patches/apex_dm_relabel/"
[ -z "${CIL_RULES:-}" ] || cp "$CIL_RULES" "$T/src/target/a52sxq/patches/apex_dm_relabel/sepolicy.cil"
# build <work dir>: customize.sh as the module loader sources it, with the loader's own attribute helper
build() {
    (
        SRC_DIR="$T/src" WORK_DIR="$1"
        EVAL() { eval "$1"; }
        ABORT() { echo "ABORT: $*" >&2; exit 1; }
        LOG() { :; }
        SET_METADATA() { echo "$*" >> "$WORK_DIR/metadata"; }
        source <(cat "$ROOT"/scripts/utils/*.sh | sed -n '/^SEPOLICY_ADD_TO_ATTRIBUTE()/,/^}/p')
        source "$CUSTOMIZE"
    ) 2> "$T/build.err"
}
W="$T/work"; S="$W/system/system"; CIL="$S/etc/selinux/plat_sepolicy.cil"
mkdir -p "$S"/{bin,etc/init,etc/selinux}
cp "$STOCK" "$CIL"

build "$W" || { echo "FAIL [install] clean build stopped: $(cat "$T/build.err")"; exit 1; }
cmp -s "$S/bin/apex_dm_relabel" "$HERE/apex_dm_relabel" || bad "the script is not installed"
cmp -s "$S/etc/init/apex_dm_relabel.rc" "$HERE/apex_dm_relabel.rc" || bad "the rc file is not installed"
grep -qx 'system system/bin/apex_dm_relabel 0 2000 755 u:object_r:system_file:s0' "$W/metadata" || bad "script: owner, mode or label"
grep -qx 'system system/etc/init/apex_dm_relabel.rc 0 0 644 u:object_r:system_file:s0' "$W/metadata" || bad "rc: owner, mode or label"

# the host secilc that scripts/internal/check_sepolicy.sh uses
SECILC="${SECILC:-$(command -v secilc || true)}"
[ -n "$SECILC" ] || SECILC="$HOME/.local/share/oneui9-tools/secilc"
if [ -x "$SECILC" ]; then
    "$SECILC" -m -M true -G -N -c 30 "$CIL" -o "$T/policy" -f /dev/null > "$T/secilc.log" 2>&1 \
        || bad "the patched policy does not compile: $(head -n 8 "$T/secilc.log")"
else
    echo "SKIPPED PART: policy compile (needs secilc, set SECILC)"
fi

# update: the same module over its own result, with an older script still in place
cp "$CIL" "$T/once.cil"
echo old > "$S/bin/apex_dm_relabel"
build "$W" || bad "second build stopped: $(cat "$T/build.err")"
cmp -s "$CIL" "$T/once.cil" || bad "a second build changes the policy again"
cmp -s "$S/bin/apex_dm_relabel" "$HERE/apex_dm_relabel" || bad "an older script is not replaced"

# a base the rules do not fit must stop the build and leave the policy alone
grep -v -x -F '(type apex_dm_device)' "$STOCK" > "$CIL"; cp "$CIL" "$T/before.cil"
build "$W" && bad "built although the policy has no apex_dm_device type"
cmp -s "$CIL" "$T/before.cil" || bad "policy changed by a stopped build"

[ "$FAILS" = 0 ] || { echo "apex_dm_relabel install: $FAILS FAILED"; exit 1; }
echo "apex_dm_relabel install: all ok"
