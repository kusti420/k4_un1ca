#!/usr/bin/env bash
# Android skips a packed app that is not on the preload list, and says so only in the log. The helper puts it there or
# stops the build; both overlays that lay unused in 9.3.248 go through it.
set -eu

SRC_DIR="$(cd "$(dirname "$0")/../../.." && pwd)"
export SRC_DIR
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
export WORK_DIR="$tmp/work"
list="$WORK_DIR/system/system/etc/sysconfig/allowed-system-preload-apps.xml"
mkdir -p "${list%/*}"

cat > "$tmp/allow.sh" <<'CHILD'
source "$SRC_DIR/scripts/utils/common_utils.sh"
source "$SRC_DIR/scripts/utils/module_utils.sh"
ALLOW_SYSTEM_PRELOAD "$@"
CHILD
fail() { echo "FAIL: $*"; exit 1; }
allow() { bash -e "$tmp/allow.sh" "$@" > "$tmp/out" 2>&1; }
refused() { ! allow "$@" && grep -q "$WHY" "$tmp/out"; }

printf '%s\n' '<?xml version="1.0"?>' '<config>' '    <allowed-system-preload package="com.example.one"/>' '</config>' > "$list"
allow com.example.two || fail "new package: $(cat "$tmp/out")"
allow com.example.two || fail "second run: $(cat "$tmp/out")"
printf '%s\n' '<?xml version="1.0"?>' '<config>' '    <allowed-system-preload package="com.example.one"/>' \
    '    <allowed-system-preload package="com.example.two"/>' '</config>' | cmp - "$list" || fail "list content"

cp "$list" "$tmp/before"
WHY="not a package name" refused 'x" y' || fail "bad name accepted"
WHY="not a package name" refused "" || fail "empty name accepted"
cmp "$tmp/before" "$list" || fail "a refused name changed the list"
printf '%s\n' '</config>' >> "$list"
WHY="unexpected list layout" refused com.example.three || fail "two endings accepted"
rm "$list"
WHY="no allowed-system-preload-apps.xml" refused com.example.three || fail "missing list accepted"

# every overlay we build has its package on the list
for pair in "unica/mods/knoxpatch com.samsung.android.rampart.downloadmodetext" \
            "target/a52sxq/patches/bixby_training_et os.ichthys.overlay.bixby.wakeup"; do
    set -- $pair
    grep -qE "^ +ALLOW_SYSTEM_PRELOAD \"?${2//./\\.}\"?\$" "$SRC_DIR/$1/customize.sh" || fail "$2 is packed but not allowed"
done
grep -q "\"com.samsung.android.rampart\"" "$SRC_DIR/unica/mods/knoxpatch/auto_blocker_text.py" || fail "overlay package name changed"
grep -q 'package="os.ichthys.overlay.bixby.wakeup"' "$SRC_DIR/target/a52sxq/patches/bixby_training_et/AndroidManifest.xml" || fail "overlay package name changed"
echo "allow_system_preload: ok"
