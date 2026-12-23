#!/usr/bin/env bash
# The Internet dialog's rows at text 1.0 to 2.0, measured and drawn from real SystemUI resources (InternetScene.java).
#   internet.sh OUT patched|stock     the last build's decoded resources, with or without dialog/internet_rows.py,
#                                     compiled by apktool (stock is only stock while that build predates the fix)
# Needs apktool, the last build's decoded SystemUI (K4_TREE) and the Robolectric cache (viewshot.sh). Not in run.sh:
# compiling SystemUI's resources takes minutes and about 1 GB.
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
MODULE="$(cd "$HERE/../../.." && pwd)"
OUT="${1:?output directory}"; WHAT="${2:?patched or stock}"
TREE="${K4_TREE:-$HOME/agents/claude-handoff/oneui9-205-private}"
DEC="$TREE/out/target/a52sxq/apktool/system_ext/priv-app/SystemUI/SystemUI.apk"
TOOLS="$TREE/out/tools"
case "$WHAT" in patched|stock) ;; *) echo "patched or stock, not $WHAT" >&2; exit 2 ;; esac
[ -d "$DEC/res" ] || { echo "SKIPPED PART: no decoded SystemUI at $DEC" >&2; exit 0; }
mkdir -p "$OUT"
SRC="$OUT/dec-$WHAT"
[ ! -e "$SRC" ] || { echo "$SRC exists: give a new output directory" >&2; exit 2; }
mkdir "$SRC"
for part in "$DEC"/*; do
    case "$(basename "$part")" in smali*|build) ;; *) cp -a "$part" "$SRC/" ;; esac
done
[ "$WHAT" = stock ] || python3 -B "$MODULE/dialog/internet_rows.py" "$SRC/res"
PATH="$TOOLS/bin:$PATH" apktool b -j 2 -p "$TOOLS/apktool/framework" -o "$OUT/$WHAT.apk" "$SRC" > "$OUT/apktool-$WHAT.log" 2>&1 \
    || { tail -20 "$OUT/apktool-$WHAT.log"; exit 2; }
SHOT_APK="$OUT/$WHAT.apk" SHOT_SCENE=com.android.systemui.samsung.quicksetting.shoal.InternetScene \
    SHOT_EXTRA="$HERE/internet" bash "$HERE/viewshot.sh" "$OUT/$WHAT"
