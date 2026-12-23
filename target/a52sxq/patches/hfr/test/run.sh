#!/usr/bin/env bash
# The delay row states the dim-light rule that lowdim_hold.py proves.
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
grep -q '"sec_ext_adaptive_delay_summary", ".*dim light stays at 120 Hz")' "$HERE/../customize.sh" ||
    { echo "adaptive delay summary hides the dim-light hold"; exit 1; }
python3 "$HERE/lowdim_hold.py"
