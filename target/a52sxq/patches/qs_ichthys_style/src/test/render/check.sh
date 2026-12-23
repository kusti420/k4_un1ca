#!/usr/bin/env bash
# The panel's real views over the Matrix, no pictures. Needs the last build's work_dir and a filled Robolectric cache.
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
TREE="${K4_TREE:-$HOME/agents/claude-handoff/oneui9-205-private}"
CACHE="${VIEWSHOT_CACHE:-$HOME/.cache/viewshot}"
ROM="$TREE/out/target/a52sxq/work_dir/system/system"
# A test run never downloads: without the built ROM and the filled cache the check is not run, and says so.
for need in "$ROM/etc/fonts.xml" "$ROM/system_ext/priv-app/SystemUI/SystemUI.apk" "$CACHE/maven/done" \
        "$CACHE/maven/libs/robolectric-*.jar" "$CACHE/maven/libs/nativeruntime-dist-compat-*.jar" "$CACHE/maven/fw/*.jar"; do
    if ! compgen -G "$need" > /dev/null; then
        echo "SKIPPED PART: panel render check not run, missing $need (built ROM: K4_TREE; the Robolectric cache is"
        echo "  filled by running viewshot.sh OUT once, which downloads about 300 MB)"
        exit 0
    fi
done
OUT="$(mktemp -d)"
trap 'rm -rf "$OUT"' EXIT
# the two scenes side by side: the panel here, the dialogs and the editor behind it
# the device list dialog and the tile editor in every language and both orientations, the dimming dialogs' links, and
# dialogs open while the text size and density change
SHOT_PNG=no SHOT_SCENE=com.android.systemui.samsung.quicksetting.shoal.DialogScene bash "$HERE/viewshot.sh" "$OUT/dialogs" \
    "${SHOT_DIALOGS:-detail-.*-(10|17)-.-port|reconf.*|(night|dim)-(en|de|ar)-10-l-port|notes-(en|ar)-10-l-port|player-(en|ar)-10-l-port|edit-(en|de|fr|es|ru|ar|ja|tr)-(10|13|17)-.-(port|land)|editnames-.*}" > "$OUT/dialogs.log" 2>&1 &
dialogs=$!
SHOT_PNG=no bash "$HERE/viewshot.sh" "$OUT" || { wait; grep -v '\tok\t' "$OUT/report.tsv" || true; exit 1; }
tail -1 "$OUT/report.tsv"
if ! wait "$dialogs"; then
    cat "$OUT/dialogs.log"
    grep -v '\tok\t' "$OUT/dialogs/report.tsv" || true
    exit 1
fi
cat "$OUT/dialogs.log"
# self-tests: each planted fault must turn the check red with its own name
for t in dialog-tall:OUTERSCROLL:detail-en-10-l-port dialog-cut:CUTHEIGHT:edit-en-10-l-port dialog-faint:CONTRAST:edit-en-10-l-land; do
    IFS=: read -r plant fault case <<< "$t"
    if SHOT_PNG=no SHOT_PLANT="$plant" SHOT_SCENE=com.android.systemui.samsung.quicksetting.shoal.DialogScene \
            bash "$HERE/viewshot.sh" "$OUT/$plant" "$case" > "$OUT/$plant.log" 2>&1 \
            || ! grep -q "$fault" "$OUT/$plant.log"; then
        cat "$OUT/$plant.log"
        echo "panel render check: the planted fault $plant was not reported as $fault"
        exit 1
    fi
done
