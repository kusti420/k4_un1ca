#!/usr/bin/env bash
# Usage: run.sh [decoded services.jar directory]
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
SRC_DIR="${SRC_DIR:-$(cd "$HERE/../../../../.." && pwd)}"
SERVICES="${1:-$SRC_DIR/out/target/a52sxq/apktool/system/framework/services.jar}"
[ -d "$SERVICES" ] || { echo "SKIPPED: no decoded services.jar at $SERVICES"; exit 2; }
JAR="$SRC_DIR/out/tools/bin/apktool.jar"
[ ! -f "$JAR" ] || export APKTOOL_JAR="$JAR"
python3 "$HERE/colors_once.py" "$SERVICES"
