#!/usr/bin/env bash
# A kernel K4 cannot reinstall (custom, unknown, or a K4 kernel this build does not ship) and no explicit request for
# one of ours: the ROM installs, the user's boot/vendor_boot/dtbo stay as they are (mode=own), nothing is refused
# (owner 2026-12-19: "dont stop the rom install if they use their own thing"). An explicit request still installs ours.
#   target/a52sxq/patches/kernel_selector/test/keep-own.sh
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
# the ROM zip's updater-script skips its image writes under mode=own (installer/customize.sh)
printf 'if file_getprop("/tmp/k4-kernel-mode.prop", "mode") == "own" then\n' > "$r/updater-script"
export K4_KEEP_TEST_UPDATER=$r/updater-script
if [ "$(id -u)" = 0 ]; then echo "run as a normal user (the locked case needs an unreadable file)"; exit 2; fi
# 5.4 = the ROM's own (default=1); 6.12 and 6.12-susfs shipped. Tethering allowlist present, so a non-5.4 kernel needs
# a provable Tethering version before 5.4 may be written.
sed -e '/^\[5.4\]$/a default=1' -e '/^\[6.12\(-susfs\)\?\]$/a package=x.zip\nsha256=x' "$k/kernels.conf" > "$r/manifest"
printf '# Tethering 371021120 (factory)\n' >> "$r/manifest"
# the same build without a 6.12 package
sed -e '/^\[5.4\]$/a default=1' -e '/^\[6.12-susfs\]$/a package=x.zip\nsha256=x' "$k/kernels.conf" > "$r/manifest-no612"
printf '# Tethering 371021120 (factory)\n' >> "$r/manifest-no612"
PASS=0
FAIL=0
eq() { if [ "$2" = "$3" ]; then PASS=$((PASS + 1)); else FAIL=$((FAIL + 1)); echo "FAIL: $1: expected <$3>, got <$2>"; fi; }
state=$r/data/ota_package/kernel-switch.state
# setup <boot contents> <data: open|locked> [state contents]; no userdata device = Tethering cannot be proven
setup() {
	chmod -R u+rwx "$r/data" 2>/dev/null
	rm -rf "$r/tmp" "$r/data" "$r/dev" "$r/cache" "$r/boot" "$r/vendor_boot" "$r/metadata"
	mkdir -p "$r/tmp" "$r/dev/block/by-name" "$r/cache/recovery" "$r/metadata/apex/images"
	printf '\001' > "$r/dev/block/by-name/param"
	printf '%s\n' "$1" > "$r/boot"
	echo vb > "$r/vendor_boot"
	echo x > "$r/metadata/apex/images/active"
	mkdir -p "$r/data/ota_package" "$r/data/system"
	case $2 in
	open) [ $# -lt 3 ] || printf '%s' "$3" > "$state";;
	locked) printf 'selected=5.4\n' > "$state"; chmod 000 "$state";;
	esac
}
# run [manifest]: preflight on the recovery pipe, then probe; RC, MODE, PROP, UI
run() {
	local m=${1:-$r/manifest}
	RC=0
	K4_KEEP_TEST_OUTFD=8 sh "$k/twrp/keep-kernel.sh" preflight "$m" /boot /vendor_boot 8>"$r/ui" >"$r/out" 2>&1 || RC=$?
	MODE=$(sed -n 's/^mode=//p' "$r/tmp/k4-kernel-mode.prop" 2>/dev/null)
	PROP=""
	if [ "$RC" = 0 ]; then
		sh "$k/twrp/keep-kernel.sh" probe "$m" 9.3.999 >> "$r/out" 2>&1 || PROP=probe-failed
		[ -n "$PROP" ] || PROP=$(grep -E '^(keep|state)=' "$r/tmp/k4-keep-kernel.prop" | tr '\n' ' ')
	fi
	UI=$(sed -n 's/^ui_print \(..*\)$/\1/p' "$r/ui")
}
# owner 2026-12-20: one short screen line; the detail (release, where to switch) goes to the recovery log
own_line() { printf 'Kernel: keeping the installed one'; }
own_log() { printf 'Kernel check: keeping your own kernel (Linux %s). K4 kernels stay available in Settings > Kernel.' "$1"; }

# 1. last night's case (recovery_failed.isffInnm.log, 9.3.229): a kernel K4 does not ship, /data locked, Tethering not
#    provable. Old: "Kernel check: Cannot verify active Tethering. Switching to 5.4 is unsafe." and exit 2.
setup "Linux version 6.13.7-custom (builder)" locked
run
eq "custom+locked: install continues" "$RC" 0
eq "custom+locked: images left alone" "$MODE" own
eq "custom+locked: probe installs nothing" "$PROP" "keep= state=own "
eq "custom+locked: one clear line" "$UI" "$(own_line 6.13.7-custom)"
eq "custom+locked: the detail in the recovery log" "$(grep -Fc "$(own_log 6.13.7-custom)" "$r/out")" 1
eq "custom+locked: no Tethering block" "$(grep -c Tethering "$r/ui")" 0
# 2. the same kernel with /data open and nothing recorded: no longer overwritten by the ROM's 5.4
setup "Linux version 6.13.7-custom (builder)" open
run
eq "custom+open: install continues" "$RC" 0
eq "custom+open: images left alone" "$MODE" own
eq "custom+open: probe" "$PROP" "keep= state=own "
eq "custom+open: line" "$UI" "$(own_line 6.13.7-custom)"
eq "custom+open: no menu-plan options (front end stays out)" \
	"$(sh "$k/twrp/keep-kernel.sh" menu-plan "$r/manifest" /boot /vendor_boot >/dev/null 2>&1; cat "$r/tmp/k4-kernel-menu.plan")" \
	"options=
preselect="
# 3. a stale selected= (the user switched to a K4 kernel once, then flashed their own) does not overwrite it
setup "Linux version 6.13.7-custom (builder)" open "selected=6.12
"
run
eq "custom+stale selected: own" "$MODE" own
eq "custom+stale selected: probe" "$PROP" "keep= state=own "
# 4. a boot image whose release cannot be read: kept as well, release named unknown
setup "" open
printf 'no banner in this kernel\n' > "$r/k"
mkbootimg --kernel "$r/k" --header_version 4 -o "$r/boot" || { echo "mkbootimg failed"; exit 2; }
run
eq "unidentified image: install continues" "$RC" 0
eq "unidentified image: own" "$MODE" own
eq "unidentified image: line" "$UI" "$(own_line unknown)"
# 4b. no boot image at all (zeroes, torn write): not "own", the ROM writes its kernel as before
setup "" open; head -c 4096 /dev/zero > "$r/boot"
run
eq "zeroed boot: ROM path" "$MODE" legacy
eq "zeroed boot: no own line" "$(grep -c 'keeping your own' "$r/ui")" 0
# 4c. the installer front end picked one of ours: installed, not kept
setup "Linux version 6.13.7-custom (builder)" open
echo 6.12 > "$r/tmp/k4-kernel-choice"
run
eq "custom+front-end choice: ROM path" "$MODE" legacy
eq "custom+front-end choice: installs it" "$PROP" "keep=6.12 state=selected "
# 5. the user asked for ours in Settings (pending=): installed exactly as before
setup "Linux version 6.13.7-custom (builder)" open "pending=6.12-susfs
selected=6.12
"
run
eq "custom+pending: preflight" "$RC" 0
eq "custom+pending: ROM path" "$MODE" legacy
eq "custom+pending: installs ours" "$PROP" "keep=6.12-susfs state=selected "
eq "custom+pending: no own line" "$(grep -c 'keeping your own kernel' "$r/ui")" 0
# 6. locked /data, a K4 6.12 this build does not ship, Tethering not provable. Old: refused (nothing left to offer).
setup "Linux version 6.12.81-4k (builder)
androidboot.a52sxq.k612vb=1" locked
run "$r/manifest-no612"
eq "K4 not shipped+locked: install continues" "$RC" 0
eq "K4 not shipped+locked: images left alone" "$MODE" own
eq "K4 not shipped+locked: probe" "$PROP" "keep= state=own "
eq "K4 not shipped+locked: line" "$UI" "Kernel: keeping the installed one"
eq "K4 not shipped+locked: the detail in the recovery log" "$(grep -Fc "Kernel check: keeping your installed K4 kernel 6.12 (Linux 6.12.81-4k). K4 kernels stay available in Settings > Kernel." "$r/out")" 1
# 7. locked /data, a shipped K4 kernel: the same id is reinstalled (unchanged behaviour)
setup "Linux version 6.12.81-4k (builder)
androidboot.a52sxq.k612vb=1" locked
run
eq "K4 shipped+locked: preflight" "$RC" 0
eq "K4 shipped+locked: ROM path" "$MODE" legacy
eq "K4 shipped+locked: same id" "$PROP" "keep=6.12 state=selected "
# 8. install refuses to act on an own-kernel flash, naming why
setup "Linux version 6.13.7-custom (builder)" open
run
rc=0; sh "$k/twrp/keep-kernel.sh" install "$r/manifest" 6.12 9.3.999 > "$r/out" 2>&1 || rc=$?
eq "own: install refused" "$rc" 2
eq "own: install names why" "$(grep -c 'own kernel' "$r/out")" 1
# 9. a root-free transaction still pending on /cache with Tethering not provable: the reason is shown, the install
#    goes on (owner 2026-12-19) and never with 5.4 over this kernel
setup "Linux version 6.13.7-custom (builder)" open
printf '5.4-rootfree\n' > "$r/cache/recovery/k4-rootfree-ota.pending"
printf '\n[5.4-rootfree]\nlabel=5.4 without KernelSU\ndefault=0\nenabled=1\npackage=rootfree.zip\nsha256=y\n' > "$r/rf"
cat "$r/manifest" "$r/rf" > "$r/manifest-rf"
run "$r/manifest-rf"
eq "rootfree intent: continues" "$RC" 0
eq "rootfree intent: not 5.4" "$MODE $(cat "$r/tmp/k4-kernel-chosen" 2>/dev/null)" "legacy 6.12-susfs"
# owner 2026-12-20: the reason in the recovery log, the screen says which kernel
eq "rootfree intent: reason named in the log" "$(grep -c 'Cannot verify active Tethering' "$r/out")" 1
eq "rootfree intent: screen" "$(sed -n 's/^ui_print \(..*\)$/\1/p' "$r/ui")" "Kernel: 6.12 + SUSFS (recommended)"
# 10. an installer that does not skip its image writes under mode=own: no own mode; the install goes on with the
#     preferred 6.12 package after the ROM, never 5.4 unchecked over the user's kernel
printf 'nothing\n' > "$r/no-gate"
setup "Linux version 6.13.7-custom (builder)" locked
K4_KEEP_TEST_UPDATER=$r/no-gate run
eq "no gate: continues" "$RC" 0
eq "no gate: not own, not 5.4" "$MODE $(cat "$r/tmp/k4-kernel-chosen" 2>/dev/null)" "legacy 6.12-susfs"
# 6.12 + SUSFS is installed, not 5.4: no 5.4 Tethering warning on screen (9.3.230), the reason only in the log (10b)
eq "no gate: no 5.4 Tethering warning on screen" "$(grep -c -i 'tethering' "$r/ui")" 0
# 10b. the reason also goes to stderr: AOSP/LineageOS recovery logs a child's stderr but shows its ui_print pipe
#      only on screen (9.3.229 through our recovery: "see the kernel check message above", none in the log)
setup "Linux version 6.13.7-custom (builder)" locked
K4_KEEP_TEST_UPDATER=$r/no-gate K4_KEEP_TEST_OUTFD=8 sh "$k/twrp/keep-kernel.sh" preflight "$r/manifest" /boot /vendor_boot \
	8>/dev/null >/dev/null 2>"$r/err"
eq "no gate: reason in the recovery log (stderr)" "$(grep -c 'Cannot verify active Tethering' "$r/err")" 1
echo "$PASS passed, $FAIL failed"
[ "$FAIL" = 0 ]
