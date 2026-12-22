#!/usr/bin/env bash
# apex_field on the APEX records of a real phone (PHONE_B_SERIAL, One UI 9.3.228, 2026-12-19: /metadata/apex/images).
# Its apex.img.metadata has top-level fields 2 (block size) and 4 ("/dev/block/by-name/userdata") besides the
# images; the parser stopped at field 4, so Tethering was "unverifiable" on every such phone and 9.3.229 refused.
#   target/a52sxq/patches/kernel_selector/test/tethering-real.sh
set -u
k=$(realpath "$(dirname "$0")/..")
f=$k/test/fixtures
PASS=0
FAIL=0
eq() { if [ "$2" = "$3" ]; then PASS=$((PASS + 1)); else FAIL=$((FAIL + 1)); echo "FAIL: $1: expected <$3>, got <$2>"; fi; }
eval "$(sed -n '/^apex_field() [({]/,/^[})]$/p' "$k/twrp/keep-kernel.sh")"
eq "active image" "$(apex_field "$f/c7w6e-apex-active" active com.android.tethering)" com.android.tethering_0.apex
out=$(apex_field "$f/c7w6e-apex.img.metadata" extents com.android.tethering_0.apex); rc=$?
eq "Tethering extents: status" "$rc" 0
eq "Tethering extents (sectors)" "$(printf '%s\n' "$out" | tr '\n' ' ')" \
	"14032896 12288 14049280 4096 14057472 12288 14086144 12288 14102528 19792 "
out=$(apex_field "$f/c7w6e-apex.img.metadata" extents com.android.media_0.apex); eq "another image: status" "$?" 0
eq "another image after the Tethering record" "$(printf '%s\n' "$out" | wc -l)" 1
# still strict: an unknown wire type, a truncated record
{ cat "$f/c7w6e-apex.img.metadata"; printf '\033'; } > "$f/../.bad.$$"
apex_field "$f/../.bad.$$" extents com.android.tethering_0.apex > /dev/null; eq "unknown wire type rejected" "$?" 1
head -c 2500 "$f/c7w6e-apex.img.metadata" > "$f/../.bad.$$"
apex_field "$f/../.bad.$$" extents com.android.tethering_0.apex > /dev/null; eq "truncated rejected" "$?" 1
rm -f "$f/../.bad.$$"
echo "$PASS passed, $FAIL failed"
[ "$FAIL" = 0 ]
