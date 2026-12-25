#!/usr/bin/env bash
# Every way keep-kernel.sh and rootfree-ota.sh end without doing their job writes one K4CAUSE line, a good end none.
set -u
HERE="$(cd "$(dirname "$0")" && pwd)"; S="${K4_CAUSE_TEST_TWRP:-$HERE/../twrp}"
T="$(mktemp -d)"; trap 'rm -rf "$T"' EXIT; bad=0
LINE='^K4CAUSE action=kernel_switch step=[A-Za-z0-9_/]+ expected=[^ =]+ got=[^ =]+ waiting_on=none since=unknown last_good=unknown src=kernel_selector$'
# check <name> <file> <lines> <text>
check() {
	n=$(grep -c -E "$LINE" "$2" 2>/dev/null); [ "$n" = "$3" ] && { [ "$3" = 0 ] || grep -q -F -- "$4" "$2"; } ||
		{ bad=1; echo "FAIL $1: $n lines, expected $3 with '$4'"; grep K4CAUSE "$2" 2>/dev/null; }
	[ "$(grep -c K4CAUSE "$2" 2>/dev/null)" = "$n" ] || { bad=1; echo "FAIL $1: a line that breaks the format"; }
}
fresh() {
	rm -rf "$T/r"; mkdir -p "$T/r/tmp" "$T/r/dev/block/by-name" "$T/r/data/ota_package" "$T/r/cache/recovery"
	printf '[5.4]\nenabled=1\ndefault=1\npackage=kernel-5.4.zip\nsha256=00\nsource=rom\n' > "$T/conf"; LOG=$T/r/tmp/k4-keep-kernel.log; : > "$LOG"
}
keep() { K4_KEEP_TESTMODE=1 K4_KEEP_TEST_ROOT="$T/r" bash "$S/keep-kernel.sh" "$1" "$T/conf" "${@:2}" > "$T/out" 2>&1; }
fresh; keep normal-boot; check "boot flag missing" "$LOG" 1 "step=keep_kernel/boot_flag expected=flag_readable got=param_partition_not_readable"
fresh; keep restore-installed; check "nothing to restore" "$LOG" 1 "step=keep_kernel/restore expected=previous_kernel_back got=no_saved_copy"
fresh; echo 'no id!' > "$T/r/tmp/k4-kernel-chosen"; keep probe 9.9.9; check "damaged menu answer" "$LOG" 1 "step=keep_kernel/decide expected=kernel_choice_known got=menu_answer_is_no_kernel_id"
fresh; keep probe 9.9.9; check "good probe" "$LOG" 0 ""
rootfree() { K4_KEEP_TESTMODE=1 K4_KEEP_TEST_ROOT="$T/r" bash "$S/rootfree-ota.sh" "$1" "$T/conf" /a /b /c > "$T/out" 2>&1; }
fresh; rootfree prepare; check "no root-free package" "$T/out" 1 "step=rootfree_ota/verify_package expected=done got=exit:"
fresh; rootfree write; check "no partitions" "$T/out" 1 "step=rootfree_ota/check_partitions expected=done got=exit:"
[ $bad = 0 ] && echo PASS; exit $bad
