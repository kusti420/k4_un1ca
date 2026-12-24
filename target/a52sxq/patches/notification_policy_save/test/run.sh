#!/usr/bin/env bash
# Runs the end of onConversationRemoved() as decoded, before and after the patch: 0, 1 and 3 deleted channels.
# Usage: run.sh [decoded services.jar] (default: the one of the last build)
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
MAIN="$(git -C "$HERE" rev-parse --path-format=absolute --git-common-dir)"; SRC="${MAIN%/.git}"  # a worktree has no out/
exec python3 "$HERE/save.py" "$HERE/../patch.py" "${1:-$SRC/out/target/a52sxq/apktool/system/framework/services.jar}"
