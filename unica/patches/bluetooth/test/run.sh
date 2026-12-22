#!/usr/bin/env bash
# The VaultKeeper edit of libbluetooth_jni.so: never on a target that ships the VaultKeeper libraries, never on code
# that only looks like the gate. Runs the real customize.sh on small files.
set -u
HERE="$(cd "$(dirname "$0")/.." && pwd)"
T="$(mktemp -d)"
trap 'rm -rf "$T"' EXIT
fails=0
check() { if [ "$2" = "$3" ]; then echo "PASS $1"; else echo "FAIL $1: $2, expected $3"; fails=1; fi; }

LOG() { :; }
ABORT() { exit 9; }
HEX_PATCH() { xxd -p -c 0 "$1" | sed "s/$2/$3/" | xxd -r -p > "$1.new" && mv "$1.new" "$1"; }

# run NAME BYTES MODULE(yes|no|disabled): prints "<exit> <bytes after>"
run() {
    local w="$T/$1"
    mkdir -p "$w/work/system/system/lib64" "$w/src/target/dev/patches"
    printf '%s' "$2" | xxd -r -p > "$w/work/system/system/lib64/libbluetooth_jni.so"
    if [ "$3" != no ]; then
        mkdir -p "$w/src/target/dev/patches/vaultkeeper"
        touch "$w/src/target/dev/patches/vaultkeeper/customize.sh"
        [ "$3" != disabled ] || touch "$w/src/target/dev/patches/vaultkeeper/disable"
    fi
    (
        trap - EXIT
        WORK_DIR="$w/work" SRC_DIR="$w/src" TARGET_CODENAME=dev TMP_DIR="$w/tmp"
        source "$HERE/customize.sh"
    )
    echo "$? $(xxd -p -c 0 "$w/work/system/system/lib64/libbluetooth_jni.so")"
}
LOOKALIKE=e863403948050037
GATE=2897773948050037
check "target with VaultKeeper, look-alike code" "$(run a $LOOKALIKE yes)" "0 $LOOKALIKE"
check "target with VaultKeeper, real gate" "$(run b $GATE yes)" "0 $GATE"
check "target without it, real gate" "$(run c $GATE no)" "0 289777392a000014"
check "module disabled, real gate" "$(run d $GATE disabled)" "0 289777392a000014"
check "target without it, look-alike code stops the build" "$(run e $LOOKALIKE no)" "9 $LOOKALIKE"
exit $fails
