#!/usr/bin/env bash
# The recovery-side scripts must run in ANY recovery, not only TWRP. TWRP has busybox (awk, lz4, hexdump ...);
# AOSP/LineageOS-based recoveries, ours included, have toybox and mksh only. 9.3.229 sideloaded through our recovery
# stopped with "Kernel check stopped this update" because apex_field needed awk (TWRP: fine).
# This runs the keep-kernel tests with keep-kernel.sh started by a sh that sees only the commands of our
# recovery's /system/bin (recovery-bin.list; refresh: ls <recovery out>/root/system/bin > recovery-bin.list):
#   1. host sh + host tools of those names only (always);
#   2. the recovery's own mksh and toybox under qemu-aarch64 (when qemu-aarch64 and K4_RECOVERY_ROOT, default
#      ~/git/recovery-platform/out/target/product/a52sxq/recovery/root, exist; otherwise printed as NOT RUN).
#   target/a52sxq/patches/kernel_selector/test/recovery-env.sh
set -u
k=$(realpath "$(dirname "$0")/..")
w=$(mktemp -d)
trap 'rm -rf "$w"' EXIT
# <test>[:<K4_MENU_PART>]: menu-choice.sh in its two halves, side by side
TESTS=${K4_RECENV_TESTS:-"menu-choice.sh:layout5.4 menu-choice.sh:default keep-own.sh"}
FAIL=0
host_sh=$(command -v sh)
# shim <dir> <sh>: "sh" for the test harness; keep-kernel.sh then sees the test's own stubs (under the test root)
# and <dir>, nothing from the host
shim() {
	mkdir -p "$w/shim-$1"
	cat > "$w/shim-$1/sh" <<SH
#!/bin/bash
p=""
IFS=: read -ra parts <<< "\$PATH"
for d in "\${parts[@]}"; do case \$d in "\${K4_KEEP_TEST_ROOT:-/nonexistent}"/*) p="\$p\$d:";; esac; done
$4PATH="\$p$2" exec $3 "\$@"
SH
	chmod +x "$w/shim-$1/sh"
}
# run_all <label>: every test at once, in the background (each has its own root; the emulated pass alone takes
# minutes per test); report <label> prints their results in order
run_all() {
	local t
	for t in $TESTS; do
		(PATH="$w/shim-$1:$PATH" K4_MENU_PART=${t#*:} bash "$k/test/${t%%:*}" > "$w/out-$1-$t" 2>&1) &
	done
}
report() {
	local t out
	for t in $TESTS; do
		out=$(tail -n 40 "$w/out-$1-$t" 2>/dev/null)
		if printf '%s\n' "$out" | tail -n 1 | grep -qE '^[0-9]+ passed, 0 failed$'; then
			echo "ok: $1: $t: $(printf '%s\n' "$out" | tail -n 1)"
		else
			FAIL=$((FAIL + 1)); echo "FAIL: $1: $t"; printf '%s\n' "$out" | grep -v '^ok' | tail -n 15
		fi
	done
}
# 1. host tools, recovery names only
mkdir -p "$w/hostbin"
while read -r n; do
	[ "$n" = sh ] && continue
	f=$(command -v "$n" 2>/dev/null) && [ -x "$f" ] && ln -s "$f" "$w/hostbin/$n"
done < "$k/test/recovery-bin.list"
ln -s "$host_sh" "$w/hostbin/sh"
for n in awk lz4 hexdump busybox; do
	[ ! -e "$w/hostbin/$n" ] || { echo "FAIL: recovery-bin.list names $n: not a toybox recovery list"; exit 1; }
done
# a busy PC can need more than the 1 s key wait before the stub's key arrives (job 12066)
shim host "$w/hostbin" "$host_sh" "K4_KEEP_TEST_MENU_WAIT=5 "
run_all host
# 2. the recovery's own binaries
root=${K4_RECOVERY_ROOT:-$HOME/git/recovery-platform/out/target/product/a52sxq/recovery/root}
if q=$(command -v qemu-aarch64) && [ -x "$root/system/bin/sh" ]; then
	mkdir -p "$w/recbin"
	for f in "$root"/system/bin/*; do
		n=${f##*/}
		printf '#!/bin/bash\nexec %q -L %q %q "$@"\n' "$q" "$root" "$f" > "$w/recbin/$n"
		chmod +x "$w/recbin/$n"
	done
	# emulated commands are slow: a 1 s key wait (menu-choice.sh) would time out before the stub's key arrives
	shim recovery "$w/recbin" "$w/recbin/sh" "K4_KEEP_TEST_MENU_WAIT=5 "
	run_all recovery
	wait
	report host
	report recovery
else
	wait
	report host
	echo "NOT RUN: recovery mksh/toybox under qemu-aarch64 (no qemu-aarch64 or no $root/system/bin/sh)"
fi
[ "$FAIL" = 0 ] && echo "recovery-env: all passed" || { echo "recovery-env: $FAIL failed"; exit 1; }
