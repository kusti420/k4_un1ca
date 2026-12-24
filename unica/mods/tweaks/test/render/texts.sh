#!/usr/bin/env bash
# Header texts of SystemUI at large font: texts.sh APK OUT_DIR [CASE_REGEX]   (APK: a built SystemUI.apk)
# Needs the last build's work_dir for the fonts, as viewshot.sh does. exit 0 all whole, 1 faults, 2 did not run.
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
ROOT="$(cd "$HERE/../../../../.." && pwd)"
SHOT="$ROOT/target/a52sxq/patches/qs_ichthys_style/src/test/render/viewshot.sh"
# viewshot's own stand-ins only compile beside the panel's sources, so those stay in the build; ours are in scene/.
SHOT_APK="${1:?built SystemUI.apk}" SHOT_SCENE=TextScene SHOT_EXTRA="$HERE/scene" exec "$SHOT" "${2:?output directory}" "${3:-}"
