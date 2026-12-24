#!/usr/bin/env bash
# trial.sh classify names each kind of crash, and only that kind.
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd); t=$(mktemp -d); trap 'rm -rf "$t"' EXIT
one() { # <expected heading> <file> <line>
    rm -rf "$t/r"; mkdir -p "$t/r"; printf '%s\n' "$3" > "$t/r/$2"
    got=$("$here/trial.sh" classify "$t/r" | grep -v '^    ')
    [ "$got" = "$1" ] || { echo "FAIL: '$3' gave '$got', not '$1'"; exit 1; }
}
one 'MISSING LIBRARY OR SYMBOL:' logcat.txt 'E vulkan : dlopen failed: library "notgsl.so" not found: needed by /vendor/lib64/hw/vulkan.adreno.so in namespace sphal'
one 'GPU PAGE FAULT:' dmesg.txt 'kgsl-3d0: GPU PAGE FAULT: addr = 7F001000 pid= 1916 name=system_server drawctxt=5 context pid = 1916'
one 'GPU HANG OR COMMAND ERROR:' dmesg.txt 'kgsl-3d0: system_server[1916]: gpu timeout ctx 5 ts 120'
one 'WATCHDOG:' logcat.txt 'W Watchdog: *** WATCHDOG KILLING SYSTEM PROCESS: Blocked in handler on display thread'
one 'NATIVE CRASH (process, signal, first driver frame):' logcat.txt 'F DEBUG   : pid: 1916, tid: 2001, name: RenderThread  >>> system_server <<<'
one 'RESCUE:' logcat.txt 'W RescueParty: Attempting rescue level WARM_REBOOT'
one 'SELECTOR:' logcat.txt 'settle: system_server restarted (1 -> 2), trial stays testing'
one 'NOTHING FOUND: no crash line in the saved text' logcat.txt 'I ActivityManager: Start proc 1:com.android.systemui'
# a set the selector refused leaves another driver running: never a result for the wanted one (2026-12-24)
echo 'm_lab: module lab_gpu762 not usable: unexpected file: notllvm-qgl.so' > "$t/gpudrv.txt"
gl='GLES: Qualcomm, Adreno (TM) 642L, OpenGL ES 3.2 V@0863.1 (GIT@ffdf890711)'
"$here/trial.sh" loaded 863 "$gl" "$t/gpudrv.txt" > /dev/null || { echo 'FAIL: 863 in use, not seen'; exit 1; }
for v in 762.45 86 ''; do
    if got=$("$here/trial.sh" loaded "$v" "$gl" "$t/gpudrv.txt"); then echo "FAIL: '$v' passed on 863"; exit 1; fi
    grep -q '^NOT TESTED' <<< "$got" || { echo "FAIL: '$v' without NOT TESTED"; exit 1; }
done
if "$here/trial.sh" loaded 762 '' "$t/gpudrv.txt" > /dev/null; then echo 'FAIL: no GLES line passed'; exit 1; fi
echo 'lab762: 8 cases named correctly, a driver that was not in use is NOT TESTED'
