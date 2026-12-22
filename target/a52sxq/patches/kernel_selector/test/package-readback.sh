#!/usr/bin/env bash
# Inject read errors after output so a matching digest alone cannot pass.
set -eu
verify=$(realpath "$(dirname "$0")/../twrp/verify.sh")
d=$(mktemp -d)
trap 'rm -rf "$d"' EXIT
cd "$d"
printf kernel >image
printf kernel-padding >part
digest=$(sha256sum image)
digest=${digest%% *}
export tools=${READBACK_TOOLS:-/usr/bin}
for tool in head sha256sum; do
    cat >"$tool" <<'SH'
#!/bin/sh
name=${0##*/}
"$tools/$name" "$@" || exit 1
[ "$name" != "$fault" ]
SH
    chmod +x "$tool"
done
export PATH="$d:$PATH" fault
failed=0
check() {
    expected=$1
    shift
    rc=0
    sh "$verify" check "$@" >log 2>&1 || rc=$?
    echo "$fault expected=$expected actual=$rc"
    [ "$rc" = "$expected" ] || failed=1
}
for fault in head sha256sum; do check 1 part 6 "$digest"; done
fault=missing
check 1
fault=incomplete
check 1 part 6 "$digest" part 6
fault=zero
check 1 part 0 "$(printf '' | sha256sum | cut -d ' ' -f1)"
fault=short
check 1 image 6 "$digest" image 6 bad
fault=corrupt
check 1 part 7 "$digest"
fault=retry
check 0 part 6 "$digest" image 6 "$digest" part 6 "$digest"
exit "$failed"
