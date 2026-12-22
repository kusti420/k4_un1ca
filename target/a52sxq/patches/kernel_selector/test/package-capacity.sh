#!/usr/bin/env bash
# Exercise the real blockdev branch against disposable stand-ins.
set -eu
d=$(mktemp -d)
trap 'rm -rf "$d"' EXIT
helper=$(realpath "$(dirname "$0")/../twrp/verify.sh")
sed 's/ -b / -c /g' "$helper" >"$d/verify"
cd "$d"
unset K4_KSEL_TESTMODE
# Only stat these nodes. Capacity is provided by the blockdev stub.
ln -s /dev/null part
ln -s /dev/full second
ln -s /dev/zero third
ln -s part alias
cat >blockdev <<'SH'
#!/bin/sh
[ "$1" = --getsize64 ] || exit 1
case "$2" in
    part|second|third|alias) echo 4096;;
    short) echo 4095;;
    failed) echo 4096; exit 1;;
    garbage) echo unknown;;
    empty) exit 1;;
    large) echo 4294967296;;
    max) echo 9223372036854775807;;
    overflow) echo 9223372036854775808;;
    huge) echo 999999999999999999999999;;
esac
SH
chmod +x blockdev
export PATH="$d:$PATH"
for f in short failed garbage empty huge large max overflow; do ln -s /dev/full "$f"; done
fail=0
check() {
    expected=$1
    shift
    rc=0
    sh verify fits "$@" >log 2>&1 || rc=$?
    echo "$* expected=$expected actual=$rc"
    [ "$rc" = "$expected" ] || fail=1
}
check 0 part 4096 second 4095 third 4000
check 1 part 4096 part 4095 third 4000
check 1 part 4096 second 4095 alias 4000
check 1 part 4096 second 4095 second 4000
ln -sfn /dev/zero max
check 0 large 4294967296 max 9223372036854775807
check 1 large 4294967297
check 1 overflow 1
check 1 part 4097
check 0 part 999
for f in short failed garbage empty huge missing; do check 1 part 4096 "$f" 4096; done
for size in 0 -1 garbage 99999999999999999999999; do check 1 part "$size"; done
check 1 part 4096 part
check 1
cp "$helper" verify
export K4_KSEL_TESTMODE=1
truncate -s 4096 image
cp image other
ln image same
ln -s image linked
check 0 image 4096 other 4096
check 1 image 4096 same 4096
check 1 image 4096 linked 4096
exit "$fail"
