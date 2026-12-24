#!/bin/bash
# Host test for ksud_update. usage: run.sh [path/to/ksud_update]
HERE=$(cd "$(dirname "$0")" && pwd); SCRIPT=${1:-$HERE/../ksud_update}; T=$(mktemp -d); bad=0
fake() { printf 'ELF com.resukisu.resukisu 4.2.0 (uapi: %s) %s\n' "$2" "${3:-}" > "$1"; }
run() { KSUD_UPDATE_ADB=$T/adb KSUD_UPDATE_ROM=$T/rom KSUD_UPDATE_KERNEL="echo uapi_version: $1" \
    KSUD_UPDATE_OWNER= KSUD_UPDATE_LABEL="${LBL-}" KSUD_UPDATE_LOG=$T/log sh "$SCRIPT"; }
new() { rm -rf "$T/adb"; mkdir -p "$T/adb"; fake "$T/rom" 7 rom; }
same() { cmp -s "$1" "$2" || { echo "FAIL $3"; bad=1; }; }
new; rm -rf "$T/adb"; mkdir "$T/adb"; run 7; [ -z "$(ls -A "$T/adb")" ] || { echo "FAIL no root: files appeared"; bad=1; }
new; fake "$T/adb/ksud" 5 old; cp "$T/adb/ksud" "$T/old"; run 7; same "$T/adb/ksud" "$T/rom" "update 5->7"
same "$T/adb/ksud.rom-prev" "$T/old" "backup"; [ "$(stat -c %a "$T/adb/ksud")" = 755 ] || { echo "FAIL mode"; bad=1; }
run 7; same "$T/adb/ksud" "$T/rom" "second boot"
run 5; same "$T/adb/ksud" "$T/old" "back to old kernel"
new; fake "$T/adb/ksud" 7 newer-own; cp "$T/adb/ksud" "$T/k"; run 7; same "$T/adb/ksud" "$T/k" "same UAPI, own build"
run 5; same "$T/adb/ksud" "$T/k" "old kernel, ksud not ours"
new; fake "$T/adb/ksud" 5 old; run 7; fake "$T/adb/ksud" 7 users-own; cp "$T/adb/ksud" "$T/k"; run 5; same "$T/adb/ksud" "$T/k" "replaced after our update, not restored"
new; fake "$T/adb/ksud" 8 future; cp "$T/adb/ksud" "$T/k"; run 7; same "$T/adb/ksud" "$T/k" "never downgrade"
new; fake "$T/adb/ksud" 5; cp "$T/adb/ksud" "$T/k"; run 8; same "$T/adb/ksud" "$T/k" "ROM ksud older than kernel"
run 0; same "$T/adb/ksud" "$T/k" "no driver"
new; echo 'com.sukisu.ultra (uapi: 2)' > "$T/adb/ksud"; cp "$T/adb/ksud" "$T/k"; run 7; same "$T/adb/ksud" "$T/k" "other fork"
new; fake "$T/adb/ksud" 5; cp "$T/adb/ksud" "$T/k"; LBL=bad:label run 7 2>/dev/null; same "$T/adb/ksud" "$T/k" "label failure keeps old"
[ ! -e "$T/adb/ksud.rom-new" ] || { echo "FAIL temp file left"; bad=1; }
rm -rf "$T"; [ $bad = 0 ] && echo "ksud_update: all cases ok"; exit $bad
