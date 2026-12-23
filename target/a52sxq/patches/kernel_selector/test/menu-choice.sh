#!/usr/bin/env bash
# The ROM zip's install-time kernel menu (twrp/keep-kernel.sh menu_choose, run by preflight) and the keep step's
# decision that follows it (probe), with simulated volume keys (a stand-in getevent) in a stand-in recovery root.
#   target/a52sxq/patches/kernel_selector/test/menu-choice.sh
set -u
k=$(realpath "$(dirname "$0")/..")
r=$(mktemp -d)
trap 'rm -rf "$r"' EXIT
export K4_KEEP_TESTMODE=1 K4_KEEP_TEST_ROOT=$r K4_KEEP_TEST_MENU_WAIT=1
mkdir -p "$r/bin"
# Test only private files, avoid flushing the host disks.
printf '#!/bin/sh\nexit 0\n' > "$r/bin/sync"
chmod +x "$r/bin/sync"
# getevent -lqc 1: one queued key per call (keys file, one "up"/"down" per line); an empty queue = nobody presses
cat > "$r/bin/getevent" << 'SH'
#!/bin/sh
q=$K4_KEEP_TEST_ROOT/keys
k=$(sed -n 1p "$q" 2>/dev/null)
if [ -z "$k" ]; then sleep 30; exit 0; fi
sed -i 1d "$q"
case $k in
up) echo "/dev/input/event0: EV_KEY       KEY_VOLUMEUP         DOWN";;
down) echo "/dev/input/event0: EV_KEY       KEY_VOLUMEDOWN       DOWN";;
esac
SH
chmod +x "$r/bin/getevent"
export PATH="$r/bin:$PATH"
# installed manifest: 5.4 = the ROM's own (default=1), every other entry shipped
sed -e '/^default=/d' -e '/^\[5.4\]$/a default=1' -e '/^\[6.12\(-susfs\)\?\]$/a package=x.zip\nsha256=x' "$k/kernels.conf" > "$r/manifest"
PASS=0
FAIL=0
eq() { if [ "$2" = "$3" ]; then PASS=$((PASS + 1)); else FAIL=$((FAIL + 1)); echo "FAIL: $1: expected <$3>, got <$2>"; fi; }
state=$r/data/ota_package/kernel-switch.state
# setup <installed release> <data: open|fresh|locked> [state contents]
setup() {
	rm -rf "$r/tmp" "$r/data" "$r/dev" "$r/cache" "$r/boot" "$r/vendor_boot" "$r/keys"
	mkdir -p "$r/tmp" "$r/dev/block/by-name" "$r/cache/recovery"
	printf '\001' > "$r/dev/block/by-name/param"
	echo "Linux version $1 (builder)" > "$r/boot"
	echo vb > "$r/vendor_boot"
	case $2 in
	open) mkdir -p "$r/data/ota_package" "$r/data/system"; [ $# -lt 3 ] || printf '%s' "$3" > "$state";;
	fresh) mkdir -p "$r/data";;
	locked) mkdir -p "$r/data/ota_package" "$r/data/system"; printf 'selected=5.4\n' > "$state"; chmod 000 "$state";;
	esac
}
keys() { printf '%s\n' "$@" > "$r/keys"; }
# run: preflight (menu) + probe; sets CH (menu answer), KEEP (probe keep=), FROM (probe from=), SEL (state selected=)
run() {
	sh "$k/twrp/keep-kernel.sh" preflight "$r/manifest" /boot /vendor_boot > "$r/out" 2>&1
	PRC=$?
	CH=$(cat "$r/tmp/k4-kernel-chosen" 2>/dev/null)
	sh "$k/twrp/keep-kernel.sh" probe "$r/manifest" 9.3.999 >> "$r/out" 2>&1
	KEEP=$(sed -n 's/^keep=//p' "$r/tmp/k4-keep-kernel.prop")
	FROM=$(sed -n 's/^from=//p' "$r/tmp/k4-keep-kernel.prop")
	SEL=$( [ -r "$state" ] && sed -n 's/^selected=//p' "$state" | tail -n 1)
}
if [ "$(id -u)" = 0 ]; then echo "run as a normal user (the locked case needs an unreadable file)"; exit 2; fi

# K4_MENU_PART=layout5.4|default: only one half (test/recovery-env.sh runs the halves side by side)
PART=${K4_MENU_PART:-all}
if [ "$PART" != default ]; then
# keys
setup 5.4.302-test open; keys; run
eq "timeout: preflight" "$PRC" 0
eq "timeout: no choice ever = 6.12-susfs" "$CH" 6.12-susfs
eq "timeout: keep" "$KEEP" 6.12-susfs
eq "timeout: from" "$FROM" menu
eq "timeout: recorded for Settings" "$SEL" 6.12-susfs
setup 5.4.302-test open; keys down up; run
eq "Vol- Vol+ = option 2" "$CH" 6.12
eq "option 2 keep" "$KEEP" 6.12
setup 5.4.302-test open; keys down down up; run
eq "Vol- Vol- Vol+ = 5.4" "$CH" 5.4
eq "5.4: nothing installed over the ROM's images" "$KEEP" ""
eq "5.4 recorded" "$SEL" 5.4
setup 5.4.302-test open; keys down down down up; run
eq "wraps (no 5.4-rootfree in this build)" "$CH" 6.12-susfs
setup 5.4.302-test open; keys up; run
eq "Vol+ at once = preselected" "$CH" 6.12-susfs
# decision table (no key: the preselection)
setup 5.4.302-test open "selected=5.4
"; keys; run
eq "explicit 5.4 kept" "$CH" 5.4
eq "explicit 5.4: no install" "$KEEP" ""
setup 5.4.302-test open "selected=6.12
keep=6.12
keepResult=kept
"; keys; run
eq "explicit 6.12 kept" "$KEEP" 6.12
eq "state rewritten to one selected line" "$(cat "$state")" "selected=6.12"
setup 5.4.302-test open "pending=6.12-susfs
boot=b1
selected=5.4
"; keys; run
eq "pending wins" "$CH" 6.12-susfs
setup 6.12.58-test open; keys; run
eq "installed 6.12 without markers, no state: 6.12 + SUSFS (owner 2026-12-19)" "$KEEP" 6.12-susfs
# a plain 6.12 says so (k612vb marker, no susfs marker): kept as it is
setup 6.12.58-test open; echo 'androidboot.a52sxq.k612vb=1' > "$r/vendor_boot"; keys; run
eq "installed plain 6.12 (marker), no state: kept" "$KEEP" 6.12
# the three cases of 2026-12-19: no explicit choice ends on 6.12 + SUSFS
setup 6.12.81-4k open; echo 'androidboot.a52sxq.susfs=1' > "$r/vendor_boot"; keys; run
eq "6.12-susfs installed, no state: 6.12-susfs" "$KEEP" 6.12-susfs
setup 6.12.81-4k locked; echo 'androidboot.a52sxq.susfs=1' > "$r/vendor_boot"; keys; run
eq "6.12-susfs installed, locked /data: 6.12-susfs" "$KEEP" 6.12-susfs
setup 6.13.7-custom open; keys; run
eq "unknown kernel, no state: 6.12-susfs" "$KEEP" 6.12-susfs
setup 6.12.81-4k open; echo 'androidboot.a52sxq.susfs=0' > "$r/vendor_boot"; keys; run
eq "susfs=0 says plain 6.12: kept" "$KEEP" 6.12
setup 5.4.302-test fresh; keys; run
eq "fresh /data: 6.12-susfs" "$KEEP" 6.12-susfs
eq "fresh /data: nothing written" "$([ -e "$state" ] && echo yes)" ""
setup 5.4.302-test locked; keys; run
eq "locked: the default is 6.12 + SUSFS, not 5.4" "$CH" 6.12-susfs
eq "locked: 6.12-susfs installed" "$KEEP" 6.12-susfs
grep -q "Data is locked" "$r/out" && PASS=$((PASS + 1)) || { FAIL=$((FAIL + 1)); echo "FAIL: locked notice"; }
setup 5.4.302-test locked; keys down up; run
eq "locked: 6.12-susfs not offered" "$CH" 5.4
setup 6.12.58-test locked; keys; run
eq "locked, installed 6.12 without markers: 6.12-susfs" "$KEEP" 6.12-susfs
setup 5.4.302-test locked; chmod 700 "$r/data/ota_package"; rm -rf "$r/data/ota_package"; keys; run
eq "undecrypted /data (no ota_package, has system): 6.12 + SUSFS, not 5.4" "$CH" 6.12-susfs
# front-end hook
setup 5.4.302-test open; keys; echo 6.12 > "$r/tmp/k4-kernel-choice"; run
eq "hook: 6.12" "$CH" 6.12
eq "hook consumed" "$([ -e "$r/tmp/k4-kernel-choice" ] && echo yes)" ""
setup 5.4.302-test open; keys down up; echo 7.0 > "$r/tmp/k4-kernel-choice"; run
eq "bad hook: key menu" "$CH" 6.12
# root-free: no menu, untouched
setup 5.4.302-test open "selected=5.4-rootfree
"; keys down up; run
eq "rootfree selected: no menu" "$CH" ""
eq "rootfree selected: state untouched" "$SEL" 5.4-rootfree
setup 5.4.302-test open; keys down up; printf '5.4-rootfree\n' > "$r/cache/recovery/k4-rootfree-ota.pending"; run
eq "rootfree intent: no menu" "$CH" ""
eq "rootfree intent: no install" "$KEEP" ""
# Check the actual recovery pipe, not just stderr in the recovery log.
refusal() {
    local msg=$1 expected=$2 rc=0
    K4_KEEP_TEST_OUTFD=8 sh "$k/twrp/keep-kernel.sh" preflight "$r/manifest" /boot /vendor_boot \
        8>"$r/ui" >"$r/out" 2>&1 || rc=$?
    # owner 2026-12-19: a former refusal never stops the install (exit 0); <expected> = "<mode> <chosen kernel or ->"
    [ "$expected" = 0 ] || eq "$msg: continues as" "$rc $(sed -n 's/^mode=//p' "$r/tmp/k4-kernel-mode.prop" 2>/dev/null) $(cat "$r/tmp/k4-kernel-chosen" 2>/dev/null || echo -)" "0 $expected"
    [ "$expected" != 0 ] || eq "$msg: exit status" "$rc" 0
    [ "$expected" = 0 ] || eq "$msg: never 5.4 over another kernel" "$(case $expected in legacy\ -) grep -c '^release=5[.]4' "$r/tmp/k4-keep-kernel.ident" 2>/dev/null || echo 0;; *) echo ok;; esac | sed 's/^1$/ok/')" ok
    # owner 2026-12-20: the reason goes to the recovery log; the screen gets one short line saying which kernel
    eq "$msg: in the recovery log" "$(grep -Fc "$msg" "$r/out" | sed 's/^[1-9][0-9]*$/yes/')" yes
    eq "$msg: screen is one kernel line" "$(grep '^ui_print .' "$r/ui" | grep -vc '^ui_print Kernel: .\{1,32\}$')/$(grep -c '^ui_print .' "$r/ui")" 0/1
}
setup 5.4.302-test open "selected=5.4-rootfree
"
refusal '5.4-rootfree package' 'legacy -'
echo broken > "$r/cache/recovery/k4-rootfree-ota.pending"
refusal 'pending kernel choice' 'legacy -'
rm "$r/dev/block/by-name/param"
# the one hard stop left: an unknown boot flag (the last step must set it, before any write)
rc=0; K4_KEEP_TEST_OUTFD=8 sh "$k/twrp/keep-kernel.sh" preflight "$r/manifest" /boot /vendor_boot 8>"$r/ui" >"$r/out" 2>&1 || rc=$?
eq "Samsung boot flag: stops before writes" "$rc" 2
eq "Samsung boot flag: visible in recovery" "$(grep '^ui_print ' "$r/ui" | grep -Fc 'Samsung boot flag')" 1
setup 6.12.58-test open
rm "$r/vendor_boot"
refusal 'vendor_boot' 'legacy 6.12-susfs'
mkdir "$state"
refusal 'kernel selection file' 'legacy 6.12-susfs'
# with 5.4-rootfree shipped it is option 4
printf '\n[5.4-rootfree]\nlabel=5.4 without KernelSU\ndefault=0\nenabled=1\npackage=rootfree.zip\nsha256=y\n' >> "$r/manifest"
setup 5.4.302-test open; keys down down down up; run
eq "option 4 = 5.4-rootfree" "$CH" 5.4-rootfree
eq "option 4 mode" "$(cat "$r/tmp/k4-kernel-mode.prop")" "mode=rootfree"
grep -q "5.4 no root (not recommended)" "$r/out" && PASS=$((PASS + 1)) || { FAIL=$((FAIL + 1)); echo "FAIL: option 4 label"; }
# Android 17 stores an active image name, NOT a version. Two non-contiguous
# extents exercise the same read as a pinned APEX, using a private fake device.
mkdir -p "$r/metadata/apex/images"
active=$r/metadata/apex/images/active
tether() {
	python3 - "$r" "$1" <<'PY'
import io, pathlib, struct, sys, zipfile
root = pathlib.Path(sys.argv[1])
images = root / 'metadata/apex/images'
def var(v):
    return bytes([v]) if v < 128 else bytes([128 + v % 128]) + var(v >> 7)
def field(n, b):
    return var(n * 8 + 2) + var(len(b)) + b
def extent(start, size):
    return field(2, struct.pack('<BQBQ',9,start,17,size))
name = b'com.android.tethering'
image = name + b'_0.apex'
(images/'active').write_bytes(field(1,field(1,b'other_0.apex')+field(2,b'other')) +
                              field(1,field(1,image)+field(2,name)))
(images/'apex.img.metadata').write_bytes(field(1,field(1,image)+extent(8192,4096)+extent(0,4096)))
data = io.BytesIO()
with zipfile.ZipFile(data,'w') as z:
    z.writestr('apex_payload.img', bytes(4500))
    z.writestr('apex_manifest.pb',field(1,name)+var(16)+var(int(sys.argv[2])))
raw = data.getvalue().ljust(8192,b'\0')
(root/'dev/block/by-name/userdata').write_bytes(raw[4096:]+bytes(4096)+raw[:4096])
PY
}
plan() {
	sh "$k/twrp/keep-kernel.sh" menu-plan "$r/manifest" /boot /vendor_boot > "$r/out" 2>&1 || return 1
	sed -n 's/^options=//p' "$r/tmp/k4-kernel-menu.plan"
}
# guarded: Tethering not verified; the 5.4 options stay offered (with a warning), the preselection is never 5.4
guarded() {
	eq "$1" "$(plan)" "$2"
	eq "$1: preselection is not 5.4" "$(sed -n 's/^preselect=//p' "$r/tmp/k4-kernel-menu.plan" | grep -c '^5[.]4')" 0
}
source "$k/lib.sh"
printf 'abc def Tethering 371021120 (factory) = Tethering 372038420 (train)\n' > "$r/known"
KSEL_TETHERING "$r/known" >> "$r/manifest" || exit 1
eq "both versions packaged" "$(grep -c '^# Tethering ' "$r/manifest")" 2
setup 6.12.58-test open "selected=5.4
"
both='6.12-susfs 6.12 5.4 5.4-rootfree'
safe='6.12-susfs 6.12'
eq "factory with no updated APEX" "$(plan)" "$both"
tether 372038420
eq "known active version" "$(plan)" "$both"
tether 372038421
cp "$active" "$r/before"
cat "$r/before" >> "$active"
guarded "duplicate active entry" "$both"
mv "$r/before" "$active"
cp "$r/dev/block/by-name/userdata" "$r/device"
guarded "unknown active version offers 5.4 with a warning" "$both"
echo 5.4 > "$r/tmp/k4-kernel-choice"
keys up; run
eq "a 5.4 picked in the front end is honoured (warned)" "$CH" 5.4
eq "the warning is shown" "$(grep -c 'WARNING: 5.4 may not start (boot loop)' "$r/out")" 1
eq "visible blocked version" "$(grep -c 'Tethering 372038421' "$r/out")" 1
cmp -s "$r/device" "$r/dev/block/by-name/userdata" && PASS=$((PASS+1)) || { FAIL=$((FAIL+1)); echo "FAIL: userdata changed"; }
eq "temporary image removed" "$([ -e "$r/tmp/k4-keep-kernel/train.zip" ] && echo yes)" ""
# 9.3.230: a 6.12 pick still printed a 4-line "switching to 5.4 is unsafe" warning. Shown only for a 5.4 pick, in
# at most 2 lines of at most 40 columns; the reason stays in the recovery log (stderr).
vis() { sh "$k/twrp/keep-kernel.sh" preflight "$r/manifest" /boot /vendor_boot 2> "$r/err"; }
cp "$r/device" "$r/dev/block/by-name/userdata"
echo 5.4 > "$r/tmp/k4-kernel-choice"; keys up
vis > "$r/vis"
eq "5.4 pick: warning lines" "$(grep -c -i 'tethering' "$r/vis")" 1
eq "5.4 pick: warning is 2 lines" "$(grep -A1 'WARNING: 5.4 may not start' "$r/vis" | wc -l)" 2
eq "5.4 pick: warning lines fit 40 columns" "$(grep -A1 'WARNING: 5.4 may not start' "$r/vis" | awk 'length > 40' | wc -l)" 0
eq "5.4 pick: reason in the log" "$(grep -c 'Tethering 372038421' "$r/err")" 1
cp "$r/device" "$r/dev/block/by-name/userdata"
echo 6.12-susfs > "$r/tmp/k4-kernel-choice"; keys up
vis > "$r/vis"
eq "6.12-susfs pick: chosen" "$(cat "$r/tmp/k4-kernel-chosen")" 6.12-susfs
eq "6.12-susfs pick: no 5.4 warning on screen" "$(grep -c -i 'tethering\|5[.]4' "$r/vis")" 0
eq "6.12-susfs pick: reason still in the log" "$(grep -c 'Tethering 372038421' "$r/err")" 1
# Owner 2026-12-20 ("ascii version nr, rom name, target device, and thats essentially it"): the screen up to the
# first phase line is the ROM header (scripts/utils/install_utils.sh PRINT_HEADER, run as the build runs it) and the
# key menu, exactly these lines, none wider than 40 columns, at most 12 (9.3.230 photo: the top was cut off).
bi='version=9.3.230-e6df8e5e
name=Galaxy A52s 5G
oneui_version=90000
source_fingerprint=samsung/m3qxxx/qssi_64:17/CP2A.260605.016/S948BXXS4BZIG:user/release-keys
target_fingerprint=samsung/a52sxxqq/a52sxxq:14/UP1A.231005.007/A528BXXU5FWK4:user/release-keys'
u=$k/../../../../scripts/utils
hdr() {
	bash -c 'eval "$(sed -n "/^_CHECK_NON_EMPTY_PARAM()/,/^}/p" "$1/common_utils.sh")"
		eval "$(sed -n "/^[A-Z_]*()/,/^}/p" "$1/install_utils.sh")"; '"$1" _ "$u" "$bi" |
		sed -n 's/^ *ui_print("\(.*\)");$/\1/p' | sed 's/\\\\/\\/g'
}
hdr 'PRINT_HEADER "$2"' > "$r/banner"
eq "banner: version art, ROM name, device" "$(cat "$r/banner")" "  ___     _____    ____   _____   ___
 / _ \   |___ /   |___ \ |___ /  / _ \\
| (_) |    |_ \     __) |  |_ \ | | | |
 \__, |   ___) |   / __/  ___) || |_| |
   /_/ o |____/ o |_____||____/  \___/
K4_UN1CA for Galaxy A52s 5G"
cp "$r/device" "$r/dev/block/by-name/userdata"
[ ! -e "$r/tmp/k4-kernel-choice" ] || mv "$r/tmp/k4-kernel-choice" "$r/tmp/k4-kernel-choice.old"
keys
vis > "$r/vis"
eq "no key: the menu's screen" "$(cat "$r/vis")" "Kernel: Vol- = next, Vol+ = select
1) 6.12 + SUSFS (recommended)
2) 6.12
3) 5.4
4) 5.4 no root
> 6.12 + SUSFS (recommended)"
cat "$r/banner" "$r/vis" > "$r/screen"
eq "screen before the first phase line: at most 12 lines" "$(awk 'END { print (NR <= 12) }' "$r/screen")" 1
eq "screen: no line over 40 columns" "$(awk 'length > 40' "$r/screen" | wc -l)" 0
rm "$r/dev/block/by-name/userdata"
guarded "unreadable pinned image" "$both"
printf '\012\006bad' > "$active"
guarded "incomplete active list" "$both"
setup 6.12.58-test locked; tether 372038421
guarded "locked data" "6.12-susfs 5.4"
setup 5.4.302-test open; tether 372038421
eq "already running 5.4" "$(plan)" "$both"
echo 'androidboot.a52sxq.k612vb=1' > "$r/vendor_boot"
guarded "6.12 marker despite reported 5.4 release" "$both"
setup 6.12.58-test open "selected=5.4-rootfree
"; tether 372038421
refusal 'Tethering 372038421' 'legacy 6.12-susfs'
# A kernel K4 does not ship, on a locked /data, with Tethering not provable (9.3.229 lab report): the install goes on
# and leaves that kernel alone (owner 2026-12-19), no Tethering refusal (nothing switches to 5.4). test/keep-own.sh has
# the rest of that case.
printf '%s\n' 'file_getprop("/tmp/k4-kernel-mode.prop", "mode") == "own"' > "$r/updater-script"
export K4_KEEP_TEST_UPDATER=$r/updater-script
setup 6.13.7-custom locked; tether 372038421
refusal 'keeping your own kernel (Linux 6.13.7-custom)' 0
eq "custom kernel: no Tethering refusal" "$(grep '^ui_print ' "$r/ui" | grep -c 'Tethering')" 0
eq "custom kernel: mode" "$(cat "$r/tmp/k4-kernel-mode.prop")" "mode=own"
setup 6.13.7-custom locked; rm -f "$r/dev/block/by-name/userdata"
refusal 'keeping your own kernel (Linux 6.13.7-custom)' 0
setup 6.12.58-test open "selected=5.4-rootfree
"; tether 372038421
refusal 'Tethering 372038421' 'legacy 6.12-susfs'
eq "K4 kernel: no custom-kernel line" "$(grep '^ui_print ' "$r/ui" | grep -c 'custom or unknown')" 0

fi
if [ "$PART" != layout5.4 ]; then
# ---- 6.12 + SUSFS is the default (the ROM zip's own images, owner 2026-12-19); 5.4 only when chosen
sed -e '/^default=/d' -e '/^\[6.12-susfs\]$/a default=1' -e '/^\[5.4\]$/a default=0' \
    -e '/^\[\(5.4\|6.12\(-susfs\)\?\)\]$/a package=x.zip\nsha256=x' "$k/kernels.conf" > "$r/manifest"
eq "new layout: one default" "$(grep -c '^default=1' "$r/manifest")" 1
plan() { sh "$k/twrp/keep-kernel.sh" menu-plan "$r/manifest" /boot /vendor_boot > "$r/out" 2>&1; sed -n "s/^$1=//p" "$r/tmp/k4-kernel-menu.plan" 2>/dev/null; }
setup 5.4.302-test open; keys; run
eq "default 6.12-susfs, 5.4 installed, no choice: preselected" "$CH" 6.12-susfs
eq "default 6.12-susfs, 5.4 installed, no choice: nothing over the ROM's images" "$KEEP" ""
setup 5.4.302-test open
eq "default 6.12-susfs: options, each once, 5.4 offered" "$(plan options)" "6.12-susfs 6.12 5.4"
setup 5.4.302-test open "selected=5.4
"; keys; run
eq "default 6.12-susfs: explicit 5.4 installed" "$KEEP" 5.4
setup 5.4.302-test open; keys down down up; run
eq "default 6.12-susfs: 5.4 chosen in the menu" "$CH" 5.4
eq "default 6.12-susfs: 5.4 chosen in the menu installed" "$KEEP" 5.4
setup 5.4.302-test locked; chmod 700 "$r/data/ota_package"; rm -rf "$r/data/ota_package"; keys; run
eq "default 6.12-susfs, undecrypted /data, 5.4 installed: the default" "$CH" 6.12-susfs
eq "default 6.12-susfs, undecrypted /data: no install" "$KEEP" ""
setup 6.12.58-test open; echo 'androidboot.a52sxq.k612vb=1' > "$r/vendor_boot"; keys; run
eq "default 6.12-susfs, plain 6.12 installed: kept" "$KEEP" 6.12
setup 6.12.81-4k locked; echo 'androidboot.a52sxq.k612vb=1 androidboot.a52sxq.susfs=1' > "$r/vendor_boot"; keys; run
eq "default 6.12-susfs: a former build's 6.12-susfs is recognised" "$(sed -n 's/^kernel=//p' "$r/tmp/k4-keep-kernel.ident")" 6.12-susfs
eq "default 6.12-susfs: a former build's 6.12-susfs, locked: the default, no install" "$CH $KEEP" "6.12-susfs "
setup 6.13.7-custom open; keys; run
eq "default 6.12-susfs, unknown kernel: the default" "$KEEP" ""
eq "default 6.12-susfs, unknown kernel: never 5.4" "$(grep -c 'keep=5.4' "$r/tmp/k4-keep-kernel.prop")" 0
fi
echo "$PASS passed, $FAIL failed"
[ "$FAIL" = 0 ]
