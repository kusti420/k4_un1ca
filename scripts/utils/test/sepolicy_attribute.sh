#!/usr/bin/env bash
# One typeattributeset statement per attribute: the helper keeps it, and no module appends its own.
# 9.3.239 (2026-12-22): two modules appended "coredomain" statements and the build stopped at the next module that
# extends the attribute.
set -eu

SRC_DIR="$(cd "$(dirname "$0")/../../.." && pwd)"
export SRC_DIR
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT

cat > "$tmp/add.sh" <<'CHILD'
source "$SRC_DIR/scripts/utils/common_utils.sh"
source "$SRC_DIR/scripts/utils/module_utils.sh"
SEPOLICY_ADD_TO_ATTRIBUTE "$@"
CHILD
fail() { echo "FAIL: $*"; exit 1; }
add() { bash -e "$tmp/add.sh" "$@" > "$tmp/out" 2>&1; }   # <cil> <attribute> <type>...
refused() { ! add "$@" && grep -q "$WHY" "$tmp/out"; }

printf '%s\n' '(typeattributeset coredomain (adbd init))' '(typeattributeset coredomain_socket (adbd_socket))' > "$tmp/a.cil"
add "$tmp/a.cil" coredomain one two || fail "two types: $(cat "$tmp/out")"
add "$tmp/a.cil" coredomain three || fail "third type: $(cat "$tmp/out")"
printf '%s\n' '(typeattributeset coredomain (three one two adbd init))' '(typeattributeset coredomain_socket (adbd_socket))' | \
    cmp - "$tmp/a.cil"

# refused, file untouched: no statement, two statements, no type
cp "$tmp/a.cil" "$tmp/b.cil"
WHY="No single netdomain" refused "$tmp/a.cil" netdomain x || fail "missing attribute accepted"
WHY="no type given" refused "$tmp/a.cil" coredomain || fail "no type accepted"
cmp "$tmp/a.cil" "$tmp/b.cil"
echo '(typeattributeset coredomain (late))' >> "$tmp/a.cil"
WHY="No single coredomain" refused "$tmp/a.cil" coredomain x || fail "second statement accepted"

# modules: a policy file that is appended whole holds no membership statement (abyss.cil is merged line by line)
own_statements() # <tree>
{
    grep -rnE --include='*.cil' --include='customize.sh' '^\(typeattributeset ' "$1/target/a52sxq/patches" "$1/unica" | \
        grep -v '/abyss/sepolicy/abyss\.cil:' || true
}
found="$(own_statements "$SRC_DIR")"
[ -z "$found" ] || fail "use SEPOLICY_ADD_TO_ATTRIBUTE instead of an own statement:
$found"
mkdir -p "$tmp/tree/target/a52sxq/patches/x" "$tmp/tree/unica"
echo '(typeattributeset coredomain (x))' > "$tmp/tree/target/a52sxq/patches/x/sepolicy.cil"
[ -n "$(own_statements "$tmp/tree")" ] || fail "planted statement not seen"
echo "sepolicy attributes: PASS"
