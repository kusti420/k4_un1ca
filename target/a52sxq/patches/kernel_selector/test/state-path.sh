#!/usr/bin/env bash
# Recovery must never block on a non-file while inspecting Settings state.
set -eu
k=$(realpath "$(dirname "$0")/..")
r=$(mktemp -d)
trap 'rm -rf "$r"' EXIT
cd "$r"
export K4_KEEP_TESTMODE=1 K4_KEEP_TEST_ROOT=$r
mkdir -p tmp dev/block/by-name data/ota_package
printf '\001' >dev/block/by-name/param
echo 'Linux version 5.4.302-test (builder)' >boot
echo vb >vendor_boot
echo 'selected=6.12' >original
state=data/ota_package/kernel-switch.state
fail=0
check() {
    expected=$1
    shift
    echo 'result=kept' >tmp/k4-keep-kernel.prop
    rc=0
    timeout 6 sh "$k/twrp/keep-kernel.sh" "$1" "$k/kernels.conf" "${@:2}" >/dev/null 2>&1 || rc=$?
    echo "$shape $1 expected=$expected actual=$rc"
    if [ "$rc" != "$expected" ]; then fail=1; fi
    if [ "$expected" = 2 ] && [ "$1" != preflight ]; then
        grep -qx 'result=failed' tmp/k4-keep-kernel.prop || fail=1
        grep -qx 'state=unknown' tmp/k4-keep-kernel.prop || fail=1
    fi
}
for shape in link dangling directory pipe unrelated; do
    case $shape in
        link) ln -s "$r/original" "$state";;
        dangling) ln -s "$r/missing" "$state";;
        directory) mkdir "$state";;
        pipe) mkfifo "$state";;
        unrelated) mkfifo data/ota_package/other;;
    esac
    if [ "$shape" = unrelated ]; then
        check 0 probe test
    else
        check 0 preflight /boot /vendor_boot
        check 2 probe test
        check 2 install 6.12 test
    fi
    if [ "$(cat original)" != 'selected=6.12' ]; then
        echo "$shape changed linked file"
        fail=1
        echo 'selected=6.12' >original
    fi
    if [ "$shape" = directory ]; then rmdir "$state"; else rm -f "$state"; fi
done
# Preflight must publish both the detected identity and the chosen mode.
for name in k4-keep-kernel.ident k4-kernel-mode.prop; do
    path=tmp/$name
    rm -f "$path"
    shape=$name-directory
    mkdir "$path"
    # the kernel mode cannot be recorded at all: the one case where preflight still stops (the updater-script needs
    # it); an unwritable identity only means the fallback (owner 2026-12-19)
    want=0; [ "$name" != k4-kernel-mode.prop ] || want=2
    check "$want" preflight /boot /vendor_boot
    rmdir "$path"
    shape=$name-readback
    mkdir -p bin
    cat > bin/cmp <<'EOF'
#!/bin/sh
for arg in "$@"; do
    [ "$arg" != "$DENY" ] || exit 1
done
exec /usr/bin/cmp "$@"
EOF
    chmod +x bin/cmp
    DENY="$r/$path" PATH="$r/bin:$PATH" check "$want" preflight /boot /vendor_boot
    shape=$name-retry
    check 0 preflight /boot /vendor_boot
    grep -qx mode=legacy tmp/k4-kernel-mode.prop || fail=1
    grep -q '^kind=' tmp/k4-keep-kernel.ident || fail=1
done
exit "$fail"
