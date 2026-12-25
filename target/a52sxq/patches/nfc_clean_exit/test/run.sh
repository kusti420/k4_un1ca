#!/bin/bash
# run.sh SYSTEM_DIR LIB   SYSTEM_DIR = work_dir/system/system (for bionic and libutils), LIB = libnfc_vendor_extn.so unpatched
# Runs the real library in the ROM's bionic under qemu-aarch64 and calls exit(0) in three states, before and after customize.sh.
# Needs qemu-aarch64, clang, ld.lld, debugfs.
HERE="$(cd "$(dirname "$0")" && pwd)"; SYS="$1"; LIB="$2"; BAD=0
[ -d "$SYS/lib64" ] && [ -f "$LIB" ] || { sed -n 2,4p "$0"; exit 2; }
T="$(mktemp -d)"; trap 'rm -rf "$T"' EXIT
R="$T/root"; B="$R/apex/com.android.runtime"; mkdir -p "$B" "$T/rt" "$T/w/system/system/lib64"
unzip -o -q -d "$T/rt" "$SYS"/apex/com.android.runtime.*apex
[ -f "$T/rt/original_apex" ] && unzip -o -q -d "$T/rt" "$T/rt/original_apex" apex_payload.img
debugfs -R "rdump / $B" "$T/rt/apex_payload.img" 2> /dev/null
ln -s "$SYS" "$R/system"
cat > "$T/start.s" << 'S'
.globl _start
_start: mov x0, sp
 mov x1, xzr
 adrp x2, main
 add x2, x2, :lo12:main
 adrp x3, arrays
 add x3, x3, :lo12:arrays
 b __libc_init
.data
.balign 8
arrays: .quad none, none, none, 0
none: .quad -1, 0
S
C=(clang --target=aarch64-linux-android34 -fPIE -c)
"${C[@]}" "$T/start.s" -o "$T/start.o" && "${C[@]}" -O1 -fno-builtin -fno-stack-protector -w "$HERE/exit.c" -o "$T/exit.o" \
    && ld.lld -pie -export-dynamic --allow-shlib-undefined -dynamic-linker /apex/com.android.runtime/bin/linker64 -o "$T/exit" \
        "$T/start.o" "$T/exit.o" "$SYS/lib64/libutils.so" "$SYS/lib64/libc++.so" "$B/lib64/bionic/libc.so" "$B/lib64/bionic/libdl.so" \
    || { echo "NOT TESTED: harness did not build"; exit 2; }
one()   # LIB MODE EXPECTED(ok|crash)
{
    timeout 60 qemu-aarch64 -L "$R" -E ANDROID_ROOT=/system -E LD_LIBRARY_PATH=/apex/com.android.runtime/lib64/bionic:/system/lib64 \
        "$B/bin/linker64" "$T/exit" "$1" "$2" > "$T/out" 2>&1
    local rc=$? got=other held freed
    held=$(grep -c "proxy held" "$T/out"); freed=$(grep -c "proxy released" "$T/out")
    grep -q "^exit(0)" "$T/out" && grep -q "Fatal signal 11 (SIGSEGV).*fault addr 0x0 " "$T/out" && got=crash
    [ $rc = 0 ] && grep -q "^exit(0)" "$T/out" && ! grep -q "Fatal signal" "$T/out" && [ "$held" = "$freed" ] && got=ok
    [ "$got" = "$3" ] && echo "ok   $4 $2: $got (held $held, released $freed)" || { echo "FAIL $4 $2: $got, expected $3"; tail -n 5 "$T/out"; BAD=1; }
}
F="$T/w/system/system/lib64/libnfc_vendor_extn.so"; cp "$LIB" "$F"
one "$F" none ok before; one "$F" off ok before; one "$F" crash crash before
export WORK_DIR="$T/w"; ABORT() { echo "ABORT $*"; exit 1; }
( . "$HERE/../customize.sh" ) || BAD=1
S1="$(sha256sum "$F")"; ( . "$HERE/../customize.sh" ) || BAD=1; [ "$S1" = "$(sha256sum "$F")" ] || { echo "FAIL second run changed it"; BAD=1; }
echo "bytes changed: $(cmp -l "$LIB" "$F" | wc -l) of one instruction"
one "$F" none ok after; one "$F" off ok after; one "$F" crash ok after
printf '\0' | dd of="$F" bs=1 seek=$((0x46450)) conv=notrunc 2> /dev/null; ( . "$HERE/../customize.sh" ) > /dev/null 2>&1 && { echo "FAIL other library accepted"; BAD=1; } || echo "ok   another library version stops the build"
[ $BAD = 0 ] && echo "all ok"; exit $BAD
