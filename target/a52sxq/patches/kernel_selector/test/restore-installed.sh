#!/usr/bin/env bash
# A failed install of the chosen kernel after the ROM must put back the kernel installed before the update, not
# write this build's 5.4 (coordinator 2026-12-19). preflight saves boot, vendor_boot and dtbo of a kernel that is
# not 5.4; restore-installed writes them back with a readback; with no copy it fails, and the updater-script then
# writes the default as before.
#   target/a52sxq/patches/kernel_selector/test/restore-installed.sh
set -u
k=$(realpath "$(dirname "$0")/..")
r=$(mktemp -d)
trap 'chmod -R u+rwx "$r" 2>/dev/null; rm -rf "$r"' EXIT
export K4_KEEP_TESTMODE=1 K4_KEEP_TEST_ROOT=$r K4_KEEP_TEST_MENU_WAIT=1
mkdir -p "$r/bin"
printf '#!/bin/sh\nexit 0\n' > "$r/bin/sync"
printf '#!/bin/sh\nsleep 30\n' > "$r/bin/getevent"
chmod +x "$r/bin/sync" "$r/bin/getevent"
export PATH="$r/bin:$PATH"
printf 'if file_getprop("/tmp/k4-kernel-mode.prop", "mode") == "own" then\n' > "$r/updater-script"
export K4_KEEP_TEST_UPDATER=$r/updater-script
sed -e '/^\[5.4\]$/a default=1' -e '/^\[6.12\(-susfs\)\?\]$/a package=x.zip\nsha256=x' "$k/kernels.conf" > "$r/manifest"
PASS=0
FAIL=0
eq() { if [ "$2" = "$3" ]; then PASS=$((PASS + 1)); else FAIL=$((FAIL + 1)); echo "FAIL: $1: expected <$3>, got <$2>"; fi; }
setup() {
	rm -rf "$r/tmp" "$r/data" "$r/dev" "$r/cache" "$r/boot" "$r/vendor_boot" "$r/dtbo"
	mkdir -p "$r/tmp" "$r/dev/block/by-name" "$r/cache/recovery" "$r/data/ota_package" "$r/data/system"
	printf '\001' > "$r/dev/block/by-name/param"
	printf 'Linux version %s (builder)\n' "$1" > "$r/boot"
	printf "androidboot.a52sxq.k612vb=1\n# vendor_boot of %s\n" "$1" > "$r/vendor_boot"
	echo "dtbo of $1" > "$r/dtbo"
	echo 6.12 > "$r/tmp/k4-kernel-choice"
}
rom_writes() { for p in boot vendor_boot dtbo; do echo "ROM $p" > "$r/$p"; done; }
kk() { K4_KEEP_TEST_OUTFD=8 sh "$k/twrp/keep-kernel.sh" "$@" 8>>"$r/ui" >>"$r/out" 2>&1; }
# 6.12 installed, 6.12 chosen: the ROM writes 5.4, the 6.12 install fails, the installed 6.12 comes back
setup 6.12.58-test
cp "$r/boot" "$r/boot.before"; cp "$r/vendor_boot" "$r/vb.before"; cp "$r/dtbo" "$r/dtbo.before"
kk preflight "$r/manifest" /boot /vendor_boot; eq "preflight" "$?" 0
eq "ROM path" "$(sed -n 's/^mode=//p' "$r/tmp/k4-kernel-mode.prop")" legacy
rom_writes
kk restore-installed "$r/manifest"; eq "restore-installed" "$?" 0
cmp -s "$r/boot" "$r/boot.before" && cmp -s "$r/vendor_boot" "$r/vb.before" && cmp -s "$r/dtbo" "$r/dtbo.before"
eq "boot, vendor_boot and dtbo are the installed kernel's again" "$?" 0
eq "says so" "$(grep -c '^ui_print Kept the previous kernel[.]$' "$r/ui")" 1
# 5.4 installed: nothing saved, restore fails, the updater-script writes the default (5.4) as before
setup 5.4.302-test
kk preflight "$r/manifest" /boot /vendor_boot; eq "5.4: preflight" "$?" 0
rom_writes
kk restore-installed "$r/manifest"; eq "5.4: no copy, restore fails" "$?" 1
eq "5.4: ROM images stay" "$(cat "$r/boot")" "ROM boot"
echo "$PASS passed, $FAIL failed"
[ "$FAIL" = 0 ]
