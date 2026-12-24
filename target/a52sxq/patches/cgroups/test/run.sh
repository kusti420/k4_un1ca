#!/usr/bin/env bash
# Every foreground-boost cgroup a task profile joins must exist before init.rc starts servicemanager.
set -eu
MOD="$(cd "$(dirname "$0")/.." && pwd)"
# $1: a real init.rc to check instead of the reduced one below.
T="$(mktemp -d)"
trap 'rm -r "$T"' EXIT
mkdir -p "$T/system/system/etc/init/hw"
if [ $# -gt 0 ]; then
    cp "$1" "$T/system/system/etc/init/hw/init.rc"
else
    printf '%s\n' "on init" "    mkdir /dev/cpuset/sf" "    start servicemanager" "on boot" \
        > "$T/system/system/etc/init/hw/init.rc"
fi
WORK_DIR="$T"
LOG() { :; }
ABORT() { echo "ABORT: $*"; exit 1; }
# shellcheck disable=SC1091
. "$MOD/customize.sh"
OUT="$T/system/system/etc/init/hw/init.rc"
cp "$OUT" "$T/once"
. "$MOD/customize.sh"
cmp -s "$OUT" "$T/once" || { echo "FAIL: a second run changes init.rc"; exit 1; }
awk '
    /^on / || /^service / { action = $0; n++ }
    $1 == "mkdir" { made[$2] = n }
    $1 == "copy" && $3 ~ /foreground-boost/ { copied[$3] = n }
    $1 == "start" && $2 == "servicemanager" { start = n }
    END {
        if (!start) { print "FAIL: no start of servicemanager"; exit 1 }
        split("/dev/cpuctl/foreground-boost /dev/cpuset/foreground-boost", d, " ")
        for (i in d) if (made[d[i]] != start) { print "FAIL: not created in time: " d[i]; bad = 1 }
        split("/dev/cpuset/foreground-boost/cpus /dev/cpuset/foreground-boost/mems", f, " ")
        for (i in f) if (copied[f[i]] != start) { print "FAIL: not filled: " f[i]; bad = 1 }
        exit bad
    }' "$OUT"
echo "PASS: foreground-boost cgroups"
