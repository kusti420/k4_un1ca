#!/usr/bin/env bash
# Patches a copy of the source libhwui.so with the shipped customize.sh and runs the machine code of its save decision.
# $1 or LIBHWUI = the S26 Ultra's libhwui.so (default: out/fw of this or the integration checkout). NOFIX=1: unpatched.
set -eu
H="$(cd "$(dirname "$0")/.." && pwd)"
P=out/fw/SM-S948B_EUX/system/system/lib64/libhwui.so
SRC="${1:-${LIBHWUI:-$H/../../../../$P}}"
[ -f "$SRC" ] || SRC="$HOME/agents/claude-handoff/oneui9-205-private/$P"
[ -f "$SRC" ] || { echo "SKIPPED PART: no source libhwui.so"; exit 0; }
T="$(mktemp -d)"
trap 'rm -r "$T"' EXIT
export WORK_DIR="$T/work"
mkdir -p "$WORK_DIR/system/system/lib64"
cp "$SRC" "$WORK_DIR/system/system/lib64/libhwui.so"
LOG() { :; }
LOGE() { echo "$*" >&2; }
ABORT() { echo "$*" >&2; exit 1; }
_CHECK_NON_EMPTY_PARAM() { [ -n "$2" ]; }
sed -n '/^HEX_PATCH()/,/^}/p; /^HEX_PATCH_ONCE()/,/^}/p' "$H/../../../../scripts/utils/module_utils.sh" > "$T/hex.sh"
. "$T/hex.sh"
[ "${NOFIX:-}" ] || . "$H/customize.sh"
python3 "$H/test/draw.py" "$SRC" "$WORK_DIR/system/system/lib64/libhwui.so"
[ -z "${NOFIX:-}" ] || exit 0
# the library is now another one than the source: it must be refused, not patched on a guess
if (. "$H/customize.sh") 2> /dev/null; then echo "FAIL: an unknown libhwui.so was accepted"; exit 1; fi
