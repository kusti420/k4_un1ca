#!/usr/bin/env bash
# Replay df output without changing free space or touching a mount.
set -eu
d=$(mktemp -d)
trap 'rm -rf "$d"' EXIT
sed -n '/^avail_kb() {/,/^}/p' "$(dirname "$0")/../twrp/keep-kernel.sh" >"$d/check"
cd "$d"
cat >>check <<'SH'
df() {
    echo 'Filesystem 1024-blocks Used Available Capacity Mounted on'
    case $case_name in
        empty) return 0;;
        partial) echo '/dev/x 100000 20000 80000';;
        failed) echo '/dev/x 100000 20000 80000 20% /data'; return 1;;
        overflow) echo '/dev/x 4295067296 0 4295067296 0% /data';;
        shifted) echo '/dev/with space 100000 99999 1 99% /data';;
        full) echo '/dev/x 100000 100000 0 100% /data';;
        valid) echo '/dev/x 100000 20000 80000 20% /data';;
        tmpfs) echo 'tmpfs 65536 1024 64512 2% /tmp';;
    esac
}
fail=0
for case_name in empty partial failed overflow shifted full valid tmpfs; do
    case $case_name in
        valid) expected=80000;;
        tmpfs) expected=64512;;
        full) expected=0;;
        *) expected=error;;
    esac
    value=$(avail_kb /data/ota_package) || value=error
    echo "$case_name expected=$expected actual=$value"
    [ "$value" = "$expected" ] || fail=1
done
exit "$fail"
SH
sh check
