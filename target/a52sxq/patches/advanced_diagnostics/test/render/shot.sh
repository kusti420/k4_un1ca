#!/usr/bin/env bash
# Pictures of the diagnostics page made on the PC, with the quick panel's renderer: shot.sh OUT_DIR [CASE_REGEX]
# Not part of the test run: it needs the last build's Settings and the Robolectric cache (see viewshot.sh).
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"; module="$here/../.."
tree="${K4_TREE:-$HOME/agents/claude-handoff/oneui9-205-private}"
tmp="$(mktemp -d)"; trap 'rm -r "$tmp"' EXIT
# the renderer's own stand-ins lean on the quick panel's
cp -r "$module/../qs_ichthys_style/src/stubs" "$tmp/stubs"
mkdir -p "$tmp/stubs/android/os" "$tmp/scene/android/os"
cp "$module/src/stubs/SELinux.java" "$tmp/stubs/android/os/"
cp "$module/src/stubs/SemSystemProperties.java" "$tmp/scene/android/os/"
cp "$here/PathScene.java" "$tmp/scene/"
cp -r "$module/src/settings" "$tmp/src"; cp -r "$module/src/shared/." "$tmp/src/"
SHOT_SCENE=com.samsung.android.settings.extended.ui.PathScene SHOT_SRC="$tmp/src" SHOT_STUBS="$tmp/stubs" SHOT_EXTRA="$tmp/scene" \
SHOT_APK="${SHOT_APK:-$tree/out/target/a52sxq/work_dir/system/system/priv-app/SecSettings/SecSettings.apk}" SHOT_PKG=com.android.settings \
    bash "$module/../qs_ichthys_style/src/test/render/viewshot.sh" "$@"
