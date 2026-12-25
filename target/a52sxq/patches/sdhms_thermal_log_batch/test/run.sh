#!/usr/bin/env bash
# Usage: run.sh [decoded SamsungDeviceHealthManagerService.apk directory]   (UNPATCHED=1: Samsung's code, must fail)
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
SRC_DIR="${SRC_DIR:-$(cd "$HERE/../../../../.." && pwd)}"
APP="${1:-$SRC_DIR/out/target/a52sxq/apktool/system/priv-app/SamsungDeviceHealthManagerService/SamsungDeviceHealthManagerService.apk}"
[ -d "$APP" ] || { echo "SKIPPED: no decoded app at $APP"; exit 2; }
python3 "$HERE/save.py" "$APP"
