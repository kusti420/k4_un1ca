#!/usr/bin/env bash
# One GPU driver trial on a leased lab phone with all crash evidence kept on the PC.
#   trial.sh run <serial> <folder> built-in <530|849|863>      select a built-in set, restart, record
#   trial.sh run <serial> <folder> module <lab.zip>            install the KernelSU module, restart, record
#   trial.sh restore <serial> <folder>                         module off, the selection of the first run back
#   trial.sh classify <folder>                                 name the crash from a saved folder (no phone)
#   trial.sh loaded <version> <GLES line> <gpudrv.txt>         was the wanted driver in use (no phone)
# Needs root (su) on the phone. The ROM's own failsafe stays on: after a crash the next start uses V@0530.
set -euo pipefail
adbs() { adb -s "$SERIAL" "$@"; }
root() { adbs shell su -c "'$1'"; }

classify() {
    local d=$1 found=0
    hit() { # <name> <pattern>: first three lines of the saved text that match
        local lines
        lines=$(grep -a -h -E -m 3 -- "$2" "$d"/logcat.txt "$d"/dmesg.txt "$d"/pstore.txt "$d"/tombstones/* "$d"/dropbox/* 2> /dev/null | cut -c 1-260) || true
        [ -n "$lines" ] || return 0
        found=1; printf '%s:\n%s\n' "$1" "$(sed 's/^/    /' <<< "$lines")"
    }
    hit 'MISSING LIBRARY OR SYMBOL' 'dlopen failed: (library "[^"]*(gsl|adreno|llvm|vulkan|q3dtools|qspm)|cannot locate symbol)|failed to load.*(vulkan|egl).*(driver|hal)'
    hit 'GPU PAGE FAULT' 'PAGE FAULT|GMU fault addr'
    hit 'GPU HANG OR COMMAND ERROR' 'gpu timeout ctx|CP opcode error|fault threshold exceeded|snapshot created at'
    hit 'WATCHDOG' 'WATCHDOG KILLING SYSTEM PROCESS|Watchdog.*(Blocked|half)|kernel BUG|Kernel panic'
    hit 'NATIVE CRASH (process, signal, first driver frame)' '>>> .* <<<|Fatal signal|^ *(.*DEBUG *: *)?#[0-9]+ pc .*(adreno|gsl|llvm|libhwui|libgui|vulkan)|Abort message'
    hit 'RESCUE' 'RescueParty|rescueparty'
    hit 'SELECTOR' 'settle: |never settled|not usable|missing (not|lib)'
    [ "$found" = 1 ] || echo 'NOTHING FOUND: no crash line in the saved text'
}

props() { adbs shell 'uname -r; for p in ro.build.display.id ro.rom.version debug.hwui.renderer persist.sys.hwui_vulkan persist.sys.gpudrv.driver persist.sys.gpudrv.trial persist.sys.gpudrv.failed sys.gpudrv.active sys.gpudrv.settle sys.gpudrv.rejected sys.boot_completed sys.system_server.start_count sys.boot.reason; do echo "$p=$(getprop $p)"; done'; }

collect() {
    local d=$1
    props > "$d/props_after.txt" || true
    mkdir -p "$d/tombstones" "$d/dropbox"
    root 'cat /data/gpudrv/boot.log.prev; echo ==== this boot; cat /data/gpudrv/boot.log' > "$d/gpudrv.txt" 2>&1 || true
    root 'cat /sys/fs/pstore/* 2>/dev/null' > "$d/pstore.txt" || true
    root 'dmesg' >> "$d/dmesg.txt" || true
    root 'cat /sys/class/kgsl/kgsl-3d0/snapshot/faultcount /sys/class/kgsl/kgsl-3d0/snapshot/timestamp' > "$d/kgsl.txt" 2>&1 || true
    root 'cat /sys/class/kgsl/kgsl-3d0/snapshot/dump' > "$d/kgsl_snapshot.bin" 2> /dev/null || true
    root 'cd /data && tar -cf - $(find tombstones system/dropbox -type f -newer /data/local/tmp/gputrial.start ! -name "*.pb")' > "$d/data.tar" 2> /dev/null || true
    tar -xf "$d/data.tar" -C "$d" 2> /dev/null || true
    if [ -d "$d/system/dropbox" ]; then
        find "$d/system/dropbox" -type f -name '*.gz' -exec gunzip -f {} +
        find "$d/system/dropbox" -type f -exec mv -t "$d/dropbox" {} +
    fi
    cat "$d/gpudrv.txt" >> "$d/logcat.txt"
}

run() {
    SERIAL=$1; local d=$2 kind=$3 what=$4 id end
    [ ! -e "$d" ] || { echo "$d exists"; exit 1; }
    mkdir -p "$d"
    [ "$(root 'id -u' | tr -d '\r')" = 0 ] || { echo 'no root'; exit 1; }
    props > "$d/props_before.txt"
    root 'touch /data/local/tmp/gputrial.start'
    id=$(adbs shell cat /proc/sys/kernel/random/boot_id)
    case $kind in
        built-in) root "setprop persist.sys.gpudrv.trial pending; setprop persist.sys.gpudrv.driver $what" ;;
        module) adbs push "$what" /data/local/tmp/lab_gpu.zip; root '/data/adb/ksud module install /data/local/tmp/lab_gpu.zip' ;;
        *) echo "unknown kind $kind"; exit 1 ;;
    esac
    adbs reboot
    # Follow every restart for 6 minutes: the crash can take the phone down before anything is written to flash.
    end=$((SECONDS + 360)); : > "$d/logcat.txt"; : > "$d/dmesg.txt"
    (while [ $SECONDS -lt $end ]; do timeout $((end - SECONDS + 1)) adb -s "$SERIAL" wait-for-device logcat -b all -v threadtime >> "$d/logcat.txt" 2>&1 || true; sleep 1; done) &
    (while [ $SECONDS -lt $end ]; do timeout $((end - SECONDS + 1)) adb -s "$SERIAL" wait-for-device shell su -c "'dmesg -w'" >> "$d/dmesg.txt" 2>&1 || true; sleep 1; done) &
    wait
    timeout 180 adb -s "$SERIAL" wait-for-device shell 'while [ "$(getprop sys.boot_completed)" != 1 ]; do sleep 2; done'
    [ "$(adbs shell cat /proc/sys/kernel/random/boot_id)" != "$id" ] || { echo 'the phone never restarted: no trial'; exit 1; }
    collect "$d"
    cat "$d/props_after.txt"; classify "$d"
    adbs shell dumpsys SurfaceFlinger 2> /dev/null | grep -m 1 '^GLES:' > "$d/gles.txt" || true
    case $kind in module) what=$(unzip -p "$what" module.prop | sed -n 's/^version=//p') ;; esac
    loaded "$what" "$(cat "$d/gles.txt")" "$d/gpudrv.txt" || exit 3
}

# loaded <wanted version> <GLES line> <selector log>: the trial counts only if the wanted driver drew the screen.
# The ROM's selector can refuse a set and go on with another one; that start looks clean and says nothing.
loaded() {
    local want=${1%%.*}
    if [ -n "$want" ] && grep -q -E "V@0*$want\." <<< "$2"; then echo "LOADED: driver $want"; return 0; fi
    echo "NOT TESTED: driver ${want:-unknown} was not in use (${2:-no GLES line})"
    grep -a -E 'not usable|rejected|selected' "$3" 2> /dev/null | tail -n 3 || true
    return 1
}

restore() {
    SERIAL=$1; local old
    old=$(sed -n 's/^persist.sys.gpudrv.driver=//p' "$2/props_before.txt" | tr -d '\r')
    [ -n "$old" ] || { echo "no saved selection in $2"; exit 1; }
    root '[ ! -d /data/adb/modules/lab_gpu762 ] || /data/adb/ksud module uninstall lab_gpu762; rm -f /data/local/tmp/lab_gpu.zip /data/local/tmp/gputrial.start'
    root "setprop persist.sys.gpudrv.trial pending; setprop persist.sys.gpudrv.driver $old"
    adbs reboot
    echo "selected $old again; check sys.gpudrv.active and trial=ok 3 minutes after the start"
}

case "${1:-}" in
    run) [ $# = 5 ]; run "$2" "$3" "$4" "$5" ;;
    restore) [ $# = 3 ]; restore "$2" "$3" ;;
    classify) [ $# = 2 ]; classify "$2" ;;
    loaded) [ $# = 4 ]; loaded "$2" "$3" "$4" ;;
    *) sed -n '2,9p' "$0"; exit 2 ;;
esac
