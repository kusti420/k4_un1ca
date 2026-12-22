#!/usr/bin/env bash
set -eu
cd "$(dirname "$0")/.."
WORK_DIR=$(mktemp -d)
trap 'rm -rf "$WORK_DIR"' EXIT
ABORT() { echo "$*" >&2; exit 1; }
SET_METADATA() { [[ "$*" == "system system/etc/init/a52sxq_sim_model.rc 0 0 644 u:object_r:system_file:s0" ]]; }
vendor=$WORK_DIR/vendor/etc/init/init.vendor.rilcommon.rc
system=$WORK_DIR/system/system/etc/init/a52sxq_sim_model.rc
mkdir -p "$(dirname "$vendor")" "$(dirname "$system")"
cat > "$vendor" <<'RC'
service sim_config /vendor/bin/secril_config_svc SimConfig
    user radio
    group radio
    oneshot
    disabled

on fs
    chown radio radio /mnt/vendor/efs/factory.prop
    chmod 0600 /mnt/vendor/efs/factory.prop
    exec_start sim_config

on post-fs-data
    exec_start network_config
RC
cp "$vendor" "$WORK_DIR/input"
if [[ ${1:-} != --baseline ]]; then source customize.sh; fi
python3 test/model.py "$vendor" "$system"
for fault in repeat missing duplicate; do
    if [[ $fault != repeat ]]; then
        mv "$system" "$WORK_DIR/previous-$fault"
        if [[ $fault == missing ]]; then
            sed '/exec_start sim_config/d' "$WORK_DIR/input" > "$vendor"
        else
            cat "$WORK_DIR/input" "$WORK_DIR/input" > "$vendor"
        fi
    fi
    cp "$vendor" "$WORK_DIR/before"
    if (source customize.sh) 2>/dev/null; then echo "accepted $fault"; exit 1; fi
    cmp "$vendor" "$WORK_DIR/before"
    if [[ $fault != repeat ]]; then cp "$WORK_DIR/previous-$fault" "$system"; fi
done
echo 'repeated, missing and duplicate RC controls passed'
