#!/usr/bin/env bash
# A checksum tool can emit output before reporting an I/O failure.
set -eu
script="$(dirname "$0")/../twrp/keep-kernel.sh"
r=$(mktemp -d)
trap 'rm -rf "$r"' EXIT
sed -n '/^sha() /,/^avail_kb() /{ /^avail_kb() /!p; }; /^stage() /,/^}/p' "$script" >"$r/functions"
cd "$r"
cat >cases <<'SH'
. ./functions
log() { :; }
sync() { :; }
chown() { :; }
chcon() { :; }
sha256sum() {
    case "$fault:$1" in
        empty:*) return 1;;
        source:src|partial:dest.part|published:dest|cached:dest)
            command sha256sum "$1"
            return 1;;
    esac
    command sha256sum "$1"
}
echo kernel >src
digest=$(command sha256sum src)
digest=${digest%% *}
LOG=log
fail=0
for fault in source partial published cached empty retry reuse; do
    rm -f dest
    expected=$digest
    case $fault in
        cached|reuse) cp src dest;;
        empty) expected="";;
    esac
    rc=0
    stage src dest "$expected" || rc=$?
    echo "$fault rc=$rc"
    case $fault in
        retry|reuse) [ "$rc" = 0 ] && cmp src dest || fail=1;;
        *) [ "$rc" != 0 ] || fail=1;;
    esac
    [ ! -e dest.part ] || fail=1
done
exit "$fail"
SH
sh cases
