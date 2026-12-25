#!/usr/bin/env bash
# Host tests of the honeycomb and junction maths and the geometry helpers (ShoalLayout.java), the page split (ShoalPages.java), the colour maths
# (ShoalColor.java, ShoalContrast.java + the AOSP CAM16 code it runs on, ShoalCam.java), the palette's derived roles
# (ShoalTheme.derive, compiled against android.jar but run without touching an Android type), the brightness slider
# maths (ShoalTrack.java and the BrightnessUtils mapping), the collapsed row's tile selection (ShoalCollapsedTiles.java)
# the tile editor's rules (ShoalTileRules.java: the k4_shoal_* keys; ShoalEditLayout.java: the editor model;
# ShoalEditHistory.java: what it shows and undoes to), the
# transition ramps (ShoalMotion.java), the flashlight popup's steps, placement and slider gesture
# (ShoalTorchLevels.java, ShoalTorchDrag.java) and the
# crash-loop breaker's counting (ShoalStrikes.java) and the shade mode keeper's rules (ShoalSplitRules.java).
# Nothing here is shipped.
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
PKG=com/android/systemui/samsung/quicksetting/shoal
SDK="${ANDROID_HOME:-$HOME/Android/Sdk}"
JAR="$(ls -d "$SDK"/platforms/android-* | sort -V | tail -1)/android.jar"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT
javac -nowarn -source 11 -target 11 -d "$TMP" "$HERE/../$PKG/ShoalLayout.java" "$HERE/../$PKG/ShoalTrack.java" \
    "$HERE/../$PKG/ShoalBrightnessMath.java" \
    "$HERE/../$PKG/ShoalFit.java" "$HERE/$PKG/FitTest.java" \
    "$HERE/../$PKG/ShoalPages.java" "$HERE/../$PKG/ShoalColor.java" "$HERE/../$PKG/ShoalContrast.java" \
    "$HERE/../$PKG/ShoalCam.java" "$HERE/../$PKG/ShoalNavBar.java" "$HERE/$PKG/NavBarTest.java" "$HERE/$PKG/LayoutTest.java" "$HERE/$PKG/GeometryTest.java" \
    "$HERE/$PKG/BrightnessTest.java" "$HERE/$PKG/PagesTest.java" "$HERE/$PKG/ColorTest.java" \
    "$HERE/../$PKG/ShoalJunctions.java" "$HERE/$PKG/JunctionsTest.java" \
    "$HERE/../$PKG/ShoalCollapsedTiles.java" "$HERE/$PKG/CollapsedTest.java" \
    "$HERE/../$PKG/ShoalTileRules.java" "$HERE/../$PKG/ShoalEditLayout.java" "$HERE/../$PKG/ShoalEditHistory.java" \
    "$HERE/../$PKG/ShoalEditMotion.java" \
    "$HERE/$PKG/EditTest.java" \
    "$HERE/../$PKG/ShoalMotion.java" "$HERE/$PKG/MotionTest.java" \
    "$HERE/../$PKG/ShoalTorchLevels.java" "$HERE/../$PKG/ShoalTorchDrag.java" "$HERE/$PKG/TorchTest.java" \
    "$HERE/../$PKG/ShoalStrikes.java" "$HERE/$PKG/StrikesTest.java" \
    "$HERE/../$PKG/ShoalSplitRules.java" "$HERE/$PKG/SplitTest.java" \
    "$HERE/../$PKG/ShoalSteps.java" "$HERE/../$PKG/ShoalClockFormat.java" "$HERE/$PKG/StepsTest.java" \
    "$HERE/../$PKG/ShoalMediaMath.java" "$HERE/$PKG/MediaTest.java" \
    "$HERE/../$PKG/ShoalNotes.java" "$HERE/$PKG/NotesTest.java"
javac -nowarn -source 11 -target 11 -cp "$JAR:$TMP" -d "$TMP" "$HERE/../$PKG/ShoalTheme.java" "$HERE/../$PKG/ShoalUser.java" "$HERE/$PKG/ThemeTest.java" \
    "$HERE/$PKG/ContrastTest.java"
java -cp "$TMP" com.android.systemui.samsung.quicksetting.shoal.LayoutTest
java -cp "$TMP" com.android.systemui.samsung.quicksetting.shoal.FitTest
java -cp "$TMP" com.android.systemui.samsung.quicksetting.shoal.GeometryTest
java -cp "$TMP" com.android.systemui.samsung.quicksetting.shoal.JunctionsTest
java -cp "$TMP" com.android.systemui.samsung.quicksetting.shoal.BrightnessTest
java -cp "$TMP" com.android.systemui.samsung.quicksetting.shoal.PagesTest
java -cp "$TMP" com.android.systemui.samsung.quicksetting.shoal.ColorTest
java -cp "$TMP:$JAR" com.android.systemui.samsung.quicksetting.shoal.ThemeTest
java -cp "$TMP:$JAR" com.android.systemui.samsung.quicksetting.shoal.ContrastTest
java -cp "$TMP" com.android.systemui.samsung.quicksetting.shoal.CollapsedTest
java -cp "$TMP" com.android.systemui.samsung.quicksetting.shoal.EditTest
java -cp "$TMP" com.android.systemui.samsung.quicksetting.shoal.MotionTest
java -cp "$TMP" com.android.systemui.samsung.quicksetting.shoal.TorchTest
java -cp "$TMP" com.android.systemui.samsung.quicksetting.shoal.StrikesTest
java -cp "$TMP" com.android.systemui.samsung.quicksetting.shoal.SplitTest
java -cp "$TMP" com.android.systemui.samsung.quicksetting.shoal.StepsTest
java -cp "$TMP" com.android.systemui.samsung.quicksetting.shoal.MediaTest
java -cp "$TMP" com.android.systemui.samsung.quicksetting.shoal.NotesTest
java -cp "$TMP" com.android.systemui.samsung.quicksetting.shoal.NavBarTest
# Replays ported from review/weekly-dec10 (shoal-localized-seconds, shoal-art).
bash "$HERE/replay/locale.sh"
bash "$HERE/replay/art.sh"
bash "$HERE/replay/store.sh"
bash "$HERE/replay/navbar.sh"
python3 -B "$HERE/replay/split-profile.py" >&2
python3 -B "$HERE/replay/dialogs.py"
python3 -B "$HERE/replay/header-date.py"
python3 -B "$HERE/replay/header-user.py"
python3 -B "$HERE/replay/user-settings.py"
python3 -B "$HERE/replay/ringer.py"
python3 -B "$HERE/replay/haptics.py" >&2
python3 -B "$HERE/replay/dc-motor.py" >&2
python3 -B "$HERE/replay/header-width.py"
python3 -B "$HERE/replay/slider-width.py"
python3 -B "$HERE/replay/slider-labels.py" >&2
python3 -B "$HERE/replay/edit-viewport.py"
python3 -B "$HERE/replay/clock-toggle.py"
python3 -B "$HERE/replay/dock.py" "$HERE/../$PKG/ShoalMediaDock.java" "$TMP"
bash "$HERE/replay/player.sh"
python3 -B "$HERE/replay/icon-work.py" "$HERE/../$PKG/ShoalTileView.java" "$TMP"
python3 -B "$HERE/replay/icon-geometry.py" >&2
python3 -B "$HERE/replay/qs-visual.py" >&2
python3 -B "$HERE/replay/fit.py" >&2
python3 -B "$HERE/replay/tile-bind.py" >&2
python3 -B "$HERE/replay/tile-switch.py" >&2
python3 -B "$HERE/replay/tile-provider.py" >&2
python3 -B "$HERE/replay/dialog-wrap.py" >&2
python3 -B "$HERE/replay/internet-rows.py" >&2
python3 -B "$HERE/replay/catalog.py" "$HERE/../$PKG/ShoalEditTiles.java" >&2
python3 -B "$HERE/replay/editor-store.py" >&2
python3 -B "$HERE/replay/notes-copy.py" >&2
python3 -B "$HERE/replay/notes-draft.py" >&2
python3 -B "$HERE/replay/notes_span_touch.py" >&2
python3 -B "$HERE/replay/guard.py" >&2
python3 -B "$HERE/replay/slider-auto.py" >&2
python3 -B "$HERE/replay/brightness-queue.py" >&2
python3 -B "$HERE/replay/media-user.py" >&2
python3 -B "$HERE/replay/media-player-tick.py" >&2
python3 -B "$HERE/replay/media-dock-tick.py" >&2
# MotionTest exercises both ramps. Check the actual drawable wiring as well.
python3 - "$HERE/../$PKG/ShoalPanelView.java" <<'PY'
from pathlib import Path
import sys
source = Path(sys.argv[1]).read_text()
motion = source.split("private void applyExpansion(float e, float s) {", 1)[1].split("\n    }", 1)[0]
for line in ("float content = ShoalMotion.contentAlpha(e, s);", "scroll.setAlpha(content);",
             "sheetGround.setAlpha(Math.round(255f * content));"):
    if motion.count(line) != 1:
        sys.exit("QS sheet must follow content expansion: missing or repeated " + line)
if source.count("sheetGround.setAlpha(") != 1:
    sys.exit("Multiple sheet alpha owners")
PY
python3 -B "$HERE/dismissed.py"
bash "$HERE/render/check.sh" >&2
