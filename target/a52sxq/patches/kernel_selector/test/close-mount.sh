#!/usr/bin/env bash
# Simulate a busy read-only system mount without performing any mounts.
set -eu
script="$(dirname "$0")/../twrp/keep-kernel.sh"
r=$(mktemp -d)
trap 'rm -rf "$r"' EXIT
sed -n '/^system_close() /,/^# fail /p' "$script" | sed 's@/proc/mounts@./mounts@g' >"$r/functions"
sed "s@/proc/mounts@./mounts@g" "$script" >"$r/recovery"
cp "$(dirname "$script")/../kernels.conf" "$r/manifest"
cd "$r"
cat >cases <<'SH'
. ./functions
T=$PWD/work
MP=$T/system
CACHE=$PWD/cache
LOG=$PWD/log
log() { echo "$*" >>"$LOG"; }
umount() {
    echo "$*" >>calls
    case "$mode:$1" in
        normal:*|lazy:-l) : >mounts; return 0;;
        *) return 1;;
    esac
}
fail=0
for mode in normal lazy busy previous unreadable; do
    mkdir -p "$MP" "$CACHE/recovery"
    echo sentinel >"$MP/file"
    echo "device $MP erofs ro 0 0" >mounts
    : >calls
    : >"$LOG"
    OWN_MP=1
    case "$mode" in previous|unreadable) OWN_MP=0;; esac
    [ "$mode" != unreadable ] || unlink mounts
    finish
    echo "$mode owned=$OWN_MP attempts=$(wc -l <calls) retained=$(test -f "$MP/file" && echo yes || echo no)"
    case "$mode" in
        normal|lazy) [ "$OWN_MP" = 0 ] && [ ! -e "$T" ] || fail=1;;
        busy) [ "$OWN_MP" = 1 ] && [ -f "$MP/file" ] || fail=1;;
        previous|unreadable) [ ! -s calls ] && [ -f "$MP/file" ] || fail=1;;
    esac
    [ -f "$CACHE/recovery/k4-keep-kernel.log" ] || fail=1
done
exit "$fail"
SH
sh cases
export K4_KEEP_TESTMODE=1 K4_KEEP_TEST_ROOT=$r
mp=$r/tmp/k4-keep-kernel/system
mkdir -p "$mp" dev/block/by-name
echo "device $mp erofs ro 0 0" >mounts
echo retained >"$mp/file"
printf '\001' >dev/block/by-name/param
echo 'Linux version 6.12.81-test (builder)' >boot
echo vb >vendor_boot
rc=0
sh recovery preflight manifest /boot /vendor_boot || rc=$?
echo "mounted preflight rc=$rc"
# a busy workspace no longer stops the install (owner 2026-12-19); the mount is still left alone
test "$rc" = 0
grep -qx mode=legacy tmp/k4-kernel-mode.prop
test -f "$mp/file"
: >mounts
sh recovery preflight manifest /boot /vendor_boot
test ! -e "$mp"
echo 'detached retry passed'
