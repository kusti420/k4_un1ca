#!/usr/bin/env bash
set -eu
cd "$(dirname "$0")/.."
SRC_DIR=$(realpath ../../../..)
WORK_DIR=$(mktemp -d)
trap 'rm -rf "$WORK_DIR"' EXIT
ABORT() { echo "$*" >&2; exit 1; }
rc=$WORK_DIR/system/system/etc/init/hw/init.rc
helper=$WORK_DIR/vendor/bin/hcgcd
mkdir -p "$(dirname "$rc")" "$(dirname "$helper")"
cat > "$WORK_DIR/input" <<'RC'
on property:sys.boot_completed=1
    start hcgcd

    chown system radio /sys/class/sec/switch/otg_test

# HCGC Daemon
service hcgcd /vendor/bin/hcgcd
    user root
    group root
    class main
    oneshot
    disabled

# Sensor.
on property:bugreport.mode=*
    setprop sys.sensordebug_enable true
RC
if [[ $# == 1 ]]; then cp "$1" "$WORK_DIR/input"; fi
cp "$WORK_DIR/input" "$rc"
( source ./customize.sh )
sed -e '/^    start hcgcd$/d' -e '/^# HCGC Daemon$/,/^$/d' "$WORK_DIR/input" > "$WORK_DIR/expected"
cmp "$rc" "$WORK_DIR/expected"
if grep -q hcgcd "$rc"; then exit 1; fi
cp "$WORK_DIR/input" "$rc"
touch "$helper"
chmod 755 "$helper"
( source ./customize.sh )
cmp "$rc" "$WORK_DIR/input"
rm "$helper"
echo "    start hcgcd" >> "$rc"
cp "$rc" "$WORK_DIR/before"
if ( source ./customize.sh ) 2>"$WORK_DIR/error"; then exit 1; fi
grep -q 'unexpected hcgcd' "$WORK_DIR/error"
cmp "$rc" "$WORK_DIR/before"
echo "HCGC absent removed, present preserved, duplicate refused"
