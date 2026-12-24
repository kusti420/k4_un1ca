#!/bin/bash
# Host test for k4_reset_reason: the decision table's cases, chains of boots, the kernel round, the log entries
# (cases.py), then the ap_health offsets against the 5.4 header.
#   RR_SH=<shell> runs the script with another shell (e.g. the ROM's mksh + toybox under qemu-aarch64)
#   RR_SCRIPT=<file> tests another copy of the script; K54=<5.4 kernel tree> (default ~/git/kernel_a52sxq_bone)
set -u
HERE=$(cd "$(dirname "$0")" && pwd); S="${RR_SCRIPT:-$HERE/../k4_reset_reason}"
T=$(mktemp -d); trap 'rm -rf "$T"' EXIT
FAIL=0
check() { if [ "$2" = "$3" ]; then echo "ok   $1"; else echo "FAIL $1: got '$2' want '$3'"; FAIL=1; fi; }
[ -x "$S" ] || { echo "FAIL k4_reset_reason missing"; exit 1; }
python3 -B "$HERE/cases.py" || FAIL=1

# 5.4 labels /proc/reset_reason proc_reset_reason (vendor): the domain must be allowed to read it
grep -q '^(allow k4_reset_reason proc_reset_reason (file (read getattr open)))$' "$HERE/../sepolicy_vendor_types.cil"
check "5.4 proc_reset_reason readable" "$?" 0
grep -q '^(allow k4_reset_reason proc (' "$HERE/../sepolicy.cil"
check "no rule for the generic proc label" "$?" 1

# offsets against the 5.4 source of the record
K54=${K54:-$HOME/git/kernel_a52sxq_bone}
H="$K54/include/linux/samsung/debug/sec_debug_partition_type.h"
if [ -f "$H" ] && command -v gcc >/dev/null; then
    printf '%s\n' '#include <stdint.h>' '#include <stddef.h>' '#include <stdio.h>' \
      'struct work_struct{int a;};struct completion{int a;};' '#define NR_CPUS 8' '#define ALIGN(x,a) (x)' \
      '#define SEC_DEBUG_EX_INFO_SIZE 4096' "#include \"$H\"" \
      'int main(void){printf("%d %zu %zu %zu\n",SEC_DEBUG_AP_HEALTH_OFFSET,offsetof(ap_health_t,last_rst_reason),offsetof(ap_health_t,last_dcvs.pon.pon_reason),offsetof(ap_health_t,last_dcvs.pon.fault_reason));return 0;}' > "$T/o.c"
    gcc "$T/o.c" -o "$T/o" 2>/dev/null && check "5.4 layout" "$("$T/o")" "8192 16 96 104" || { echo "FAIL 5.4 layout: compile"; FAIL=1; }
    MG=$(grep -o "AP_HEALTH_MAGIC 0x[0-9A-F]*" "$H" | cut -d' ' -f2)
    check "5.4 magic" "$MG" "0x$(printf APHEALTH | od -A n -t x8 | tr -d ' ' | tr a-f A-F)"
else
    echo "FAIL 5.4 layout not checked (no $H or gcc)"; FAIL=1
fi
[ $FAIL = 0 ] && echo "reset_reason: all passed" || echo "reset_reason: FAILED"
exit $FAIL
