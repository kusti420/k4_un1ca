#!/usr/bin/env bash
# Exercise the production label branch with simulated SELinux responses.
set -eu
k=$(realpath "$(dirname "$0")/..")
d=$(mktemp -d)
trap 'rm -rf "$d"' EXIT
cd "$d"
sed -n '/^publish_state() {/,/^}/p' "$k/twrp/keep-kernel.sh" >publish
cat >>publish <<'EOF'
STATE=original
T=.
TESTMODE=0
sync() { :; }
stat() {
    if [ "$2" != '%C' ]; then command stat "$@"; return; fi
    if [ "$scenario" = unknown ]; then echo '?'; return; fi
    if [ "$3" = original ] || [ "$scenario" = same ] || [ -f changed ]; then
        echo u:object_r:ota_package_file:s0
    else
        echo u:object_r:unlabeled:s0
    fi
}
chcon() {
    [ "$1" = u:object_r:ota_package_file:s0 ] && [ "$2" = staged ] || return 1
    case "$scenario" in denied) return 1;; ignored) return 0;; repaired) touch changed;; *) return 1;; esac
}
publish_state staged
EOF
for scenario in same unknown denied ignored repaired; do
    echo old >original
    cp original state.old
    echo new >state.new
    touch staged
    rc=0
    scenario=$scenario sh publish || rc=$?
    case $scenario in
        same|repaired) test "$rc" = 0; cmp original state.new;;
        *) test "$rc" != 0; cmp original state.old;;
    esac
    echo "$scenario PASS"
done
