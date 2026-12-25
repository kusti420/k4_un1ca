#!/usr/bin/env bash
# Runs the certificate check as decoded, before and after the patch. Usage: run.sh [decoded files] (default: the last build's)
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
MAIN="$(git -C "$HERE" rev-parse --path-format=absolute --git-common-dir)"; SRC="${MAIN%/.git}"  # a worktree has no out/
DIR="${1:-$SRC/out/target/a52sxq/apktool}"
UI="$DIR/system_ext/priv-app/SystemUI/SystemUI.apk"; FW="$DIR/system/framework/framework.jar"
[ -d "$UI" ] && [ -d "$FW" ] || { echo "NOT TESTED: no decoded SystemUI or framework in $DIR"; exit 77; }
exec python3 "$HERE/check.py" "$UI" "$FW" "$HERE/../patch.py"
