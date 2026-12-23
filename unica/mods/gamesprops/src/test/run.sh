#!/usr/bin/env bash
# Host test of GamesPropsUtils, run from the smali in the framework.jar patch: bash src/test/run.sh [PATCH]
# golden.json is what each listed package got from the code that built all maps in <clinit>; a change of the game
# list or of a device's values is made there too.
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
PATCH="${1:-$HERE/../../smali/system/framework/framework.jar/0001-Introduce-GamesPropsUtils.patch}"
python3 -I "$HERE/gamesprops_test.py" "$PATCH" "$HERE/golden.json"
