#!/usr/bin/env bash
# Interrupt recovery state processing after selection.
set -eu
k=$(realpath "$(dirname "$0")/..")
r=$(mktemp -d)
trap 'rm -rf "$r"' EXIT
cd "$r"
export K4_KEEP_TESTMODE=1 K4_KEEP_TEST_ROOT=$r
mkdir -p tmp data/ota_package bin
state=data/ota_package/kernel-switch.state
cat >bin/cat <<'EOF'
#!/bin/sh
if [ "$FAULT" = snapshot ] && [ "$1" = "$K4_KEEP_TEST_ROOT/data/ota_package/kernel-switch.state" ]; then
    echo selected=6.12-susfs
    exit 1
fi
if [ "$FAULT" = shortwrite ] && [ "${1##*/}" = state.new ]; then
    echo selected=6
    exit 1
fi
exec /usr/bin/cat "$@"
EOF
cat >bin/grep <<'EOF'
#!/bin/sh
if [ "$1" = -v ] && [ "$2" = -E ]; then
    case "$FAULT" in
        read) exit 2;;
        partial) echo selected=6.12-susfs; exit 2;;
        changed) echo 'pending=5.4' >> "$K4_KEEP_TEST_ROOT/data/ota_package/kernel-switch.state";;
    esac
fi
exec /usr/bin/grep "$@"
EOF
cat >bin/sync <<'EOF'
#!/bin/sh
[ "$FAULT" != sync ]
EOF
cat >bin/mv <<'EOF'
#!/bin/sh
[ "$FAULT" != rename ] || exit 1
exec /usr/bin/mv "$@"
EOF
chmod +x bin/*
fail=0
for fault in snapshot read partial changed shortwrite sync rename normal; do
    printf '%s\n' selected=6.12-susfs pending=unavailable boot=b1 keep=old keepResult=running > "$state"
    chmod 640 "$state"
    before=$(stat -c '%u:%g:%a' "$state")
    cp "$state" expected
    case $fault in
        changed) echo pending=5.4 >>expected;;
        normal) sed -i '/^keep/d' expected
            printf '%s\n' keep=unavailable keepResult=failed keepWhy=unavailable keepRom=test >>expected;;
    esac
    FAULT=$fault PATH="$r/bin:$PATH" sh "$k/twrp/keep-kernel.sh" probe "$k/kernels.conf" test
    test "$(stat -c '%u:%g:%a' "$state")" = "$before"
    test "$(find data/ota_package -type f | wc -l)" = 1
    if cmp -s "$state" expected; then echo "$fault PASS"; else echo "$fault FAIL"; fail=1; fi
done
exit "$fail"
