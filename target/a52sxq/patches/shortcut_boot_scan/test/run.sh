#!/usr/bin/env bash
# Runs the start-up scan as decoded, before and after the patch. Usage: run.sh [decoded services.jar] (default: the last build's)
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
MAIN="$(git -C "$HERE" rev-parse --path-format=absolute --git-common-dir)"; SRC="${MAIN%/.git}"  # a worktree has no out/
JAR="${1:-$SRC/out/target/a52sxq/apktool/system/framework/services.jar}"
[ -d "$JAR" ] || { echo "NOT TESTED: no decoded services.jar at $JAR"; exit 77; }
exec python3 "$HERE/scan.py" "$JAR" "$HERE/../patch.py"
