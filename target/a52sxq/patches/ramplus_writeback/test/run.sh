#!/usr/bin/env bash
# Exercise the ROM's patcher on the donor used by both kernel choices.
set -eo pipefail
HERE="$(cd "$(dirname "$0")/.." && pwd)"
SRC_DIR="$(cd "$HERE/../../../.." && pwd)"
source "$SRC_DIR/scripts/utils/module_utils.sh"
WORK_DIR="$(mktemp -d)"
trap 'rm -rf "$WORK_DIR"' EXIT
LIB=system/system/lib64/libfs_mgr.so
COMMON="$(git -C "$SRC_DIR" rev-parse --path-format=absolute --git-common-dir)"
DONOR="${RAMPLUS_DONOR:-$(dirname "$COMMON")/out/fw/SM-S948B_EUX/$LIB}"
mkdir -p "$WORK_DIR/system/system/lib64"
cp "$DONOR" "$WORK_DIR/$LIB"
source "$HERE/customize.sh"
echo "cd56911a545e63c0617400ba821703bcd8a2ac78e299a10caff5382cf5ec1b01  $WORK_DIR/$LIB" | sha256sum -c -
if (source "$HERE/customize.sh") >/dev/null 2>&1; then
    echo "FAIL: already modified library accepted"
    exit 1
fi
# A firmware change outside the matched instruction must force branch target review.
cp "$DONOR" "$WORK_DIR/$LIB"
printf '\x00' | dd of="$WORK_DIR/$LIB" bs=1 seek=$((0x4d6c0)) conv=notrunc status=none
if (source "$HERE/customize.sh") >/dev/null 2>&1; then
    echo "FAIL: changed branch destination accepted"
    exit 1
fi
echo "RAM Plus: verified lab output, refused repeat and changed firmware"
