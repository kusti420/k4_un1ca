#!/bin/bash
# Host test for k4_reset_reason. Red without the patch (no script / no reason), green with it.
#   RR_SH=<shell> runs the script with another shell (e.g. the ROM's mksh + toybox under qemu-aarch64)
#   test/run.sh            fake 6.12 and 5.4 roots; also checks the ap_health offsets against the 5.4 header when
#                          K54=<5.4 kernel tree> (default ~/git/kernel_a52sxq_bone) exists
set -u
HERE=$(cd "$(dirname "$0")" && pwd); S="$HERE/../k4_reset_reason"
T=$(mktemp -d); trap 'rm -rf "$T"' EXIT
FAIL=0
check() { if [ "$2" = "$3" ]; then echo "ok   $1"; else echo "FAIL $1: got '$2' want '$3'"; FAIL=1; fi; }
[ -x "$S" ] || { echo "FAIL k4_reset_reason missing"; exit 1; }

mkimg() { # mkimg <root> <rr> [magic] : 64 KiB fake debug partition
    mkdir -p "$1/dev/block/by-name" "$1/proc"
    local f="$1/dev/block/by-name/debug"
    head -c 65536 /dev/zero > "$f"
    printf "${3:-APHEALTH}" | dd of="$f" bs=1 seek=8192 conv=notrunc 2>/dev/null
    python3 -c "import struct,sys; open(sys.argv[1],'r+b').seek(0) or None; f=open(sys.argv[1],'r+b'); f.seek(8208); f.write(struct.pack('<I',int(sys.argv[2]))); f.seek(8288); f.write(struct.pack('<QQ',0x1234,0x80))" "$f" "$2"
}
prop() { RR_ROOT="$1" ${RR_SH:-sh} "$S" --boot | sed -n "s/^$2=//p"; }
rr() { od -A n -t u4 -j 8208 -N 4 "$1/dev/block/by-name/debug" | tr -d ' '; }

# 1. 6.12: kernel panic recorded by the bootloader -> KPON, unexpected, then consumed
mkimg "$T/a" 4
out=$(RR_ROOT="$T/a" RR_HISTORY="1:RPON,2:bad value,3:NPON" ${RR_SH:-sh} "$S" --boot)
check "6.12 panic reason" "$(echo "$out" | sed -n 's/^sys.k4.reset_reason=//p')" KPON
check "6.12 panic unexpected" "$(echo "$out" | sed -n 's/^sys.k4.reset_unexpected=//p')" 1
check "6.12 raw" "$(echo "$out" | sed -n 's/^sys.k4.reset_raw=//p')" "src=ap_health rr=4 pon=0000000000001234 fault=0000000000000080"
check "6.12 history" "$(echo "$out" | sed -n 's/^persist.sys.k4.reset_history=//p' | sed 's/^[0-9]*:/T:/')" "T:KPON,1:RPON,3:NPON"
check "boot is read-only" "$(rr "$T/a")" 4
RR_ROOT="$T/a" ${RR_SH:-sh} "$S" --boot --consume >/dev/null
check "6.12 consumed" "$(rr "$T/a")" 0
check "6.12 next boot" "$(prop "$T/a" sys.k4.reset_reason)" none
# 2. watchdog and PMIC warm reset
mkimg "$T/b" 3; check "watchdog" "$(prop "$T/b" sys.k4.reset_reason)" DPON
mkimg "$T/c" 2; check "pmic warm reset" "$(prop "$T/c" sys.k4.reset_reason)" WPON
# 3. a normal reboot is expected
mkimg "$T/d" 7; check "6.12 reboot record not trusted" "$(prop "$T/d" sys.k4.reset_unexpected)" unknown
mkdir -p "$T/d5/proc"; echo RPON > "$T/d5/proc/reset_reason"; check "5.4 reboot expected" "$(prop "$T/d5" sys.k4.reset_unexpected)" 0
# 4. wrong magic: nothing read, nothing written
mkimg "$T/e" 4 XXXXXXXX
check "bad magic" "$(prop "$T/e" sys.k4.reset_reason)" unavailable
check "bad magic untouched" "$(rr "$T/e")" 4
# 5. without --consume nothing is written; history stays bounded
mkimg "$T/f" 4; RR_ROOT="$T/f" ${RR_SH:-sh} "$S" >/dev/null; check "report mode read-only" "$(rr "$T/f")" 4
long=$(for i in $(seq 1 30); do printf '%s:RPON,' $i; done)
hl=$(RR_ROOT="$T/f" RR_HISTORY="$long" ${RR_SH:-sh} "$S" --boot | sed -n 's/^persist.sys.k4.reset_history=//p')
check "history bounded" "$(RR_ROOT="$T/f" RR_HISTORY="$long" ${RR_SH:-sh} "$S" --boot | sed -n 's/^persist.sys.k4.reset_history=//p' | tr ',' '\n' | wc -l)" 10
# Android refuses a non-ro property value of 92 bytes or more (PROP_VALUE_MAX): setprop would fail and the history freeze
long=$(for i in $(seq 1 30); do printf '%s:unavailable,' 1766000000; done)
hl=$(RR_ROOT="$T/f" RR_HISTORY="$long" ${RR_SH:-sh} "$S" --boot | sed -n 's/^persist.sys.k4.reset_history=//p')
check "history fits a property value" "$([ ${#hl} -le 91 ] && echo yes || echo "no (${#hl} bytes)")" yes
check "history keeps the newest" "$(echo "$hl" | cut -d, -f1 | sed 's/^[0-9]*://')" KPON
# exactly at the limit: <now>:KPON (15) + 16 + 19 + 19 + 23 bytes with separators = 92, one too many
hl=$(RR_ROOT="$T/f" RR_HISTORY="1766000000:KPON,1766000000:unknown,1766000000:unknown,1766000000:unavailable" ${RR_SH:-sh} "$S" --boot | sed -n 's/^persist.sys.k4.reset_history=//p')
check "history at the 92-byte boundary" "$([ ${#hl} -le 91 ] && echo yes || echo "no (${#hl} bytes)")" yes
# 5.4 labels /proc/reset_reason proc_reset_reason (vendor): the domain must be allowed to read it, or it falls back
grep -q '^(allow k4_reset_reason proc_reset_reason (file (read getattr open)))$' "$HERE/../sepolicy_vendor_types.cil"
check "5.4 proc_reset_reason readable" "$?" 0
# 6. 5.4: /proc/reset_reason wins, partition untouched
mkimg "$T/g" 4; echo KPON > "$T/g/proc/reset_reason"
check "5.4 proc" "$(prop "$T/g" sys.k4.reset_raw)" "src=proc rr=na pon=na fault=na"
check "5.4 untouched" "$(rr "$T/g")" 4
# 7. no partition at all
mkdir -p "$T/h"; check "no partition" "$(prop "$T/h" sys.k4.reset_reason)" unavailable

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
