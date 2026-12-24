#!/usr/bin/env bash
# Host unit tests of the ported IchthysOS logic (plain JVM; android.jar on the class path only so the classes load,
# the tests touch nothing that calls into it). Not shipped.
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
SRC="$(cd "$HERE/.." && pwd)"
SDK="${ANDROID_HOME:-$HOME/Android/Sdk}"
JAR="$(ls -d "$SDK"/platforms/android-* | sort -V | tail -1)/android.jar"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT
mkdir -p "$TMP/stubs" "$TMP/cls"
javac -nowarn -source 11 -target 11 -cp "$JAR" -d "$TMP/stubs" $(find "$SRC/stubs" -name '*.java') 2> "$TMP/javac.log" || { cat "$TMP/javac.log"; exit 1; }
javac -nowarn -source 11 -target 11 -cp "$JAR:$TMP/stubs" -d "$TMP/cls" $(find "$SRC/com" "$HERE/com" -name '*.java') 2> "$TMP/javac.log" || { cat "$TMP/javac.log"; exit 1; }
java -cp "$TMP/cls:$TMP/stubs:$JAR" com.android.systemui.volume.oneui.LogicTest
# Recompile against deterministic clock, audio and window doubles, outside the shipped source tree.
pkg=com/android/systemui/volume/oneui
javac --release 11 -cp "$TMP/cls:$TMP/stubs:$JAR" -d "$TMP/host" "$HERE"/host/*.java \
    "$SRC/$pkg"/VolumeDialog{VisibilityInteractor,PluginViewModel,SliderViewModel,StateInteractor,SliderInteractor}.java
java -cp "$TMP/host:$TMP/cls:$TMP/stubs:$JAR" com.android.systemui.volume.oneui.PanelTest
# The Android view must expose each gesture alternative and route it to the same callback.
python3 - "$SRC/$pkg/OneUiVolumeSlider.java" "$HERE/SliderFocus.java.in" "$TMP/SliderFocus.java" <<'PY'
from pathlib import Path
import sys
source = Path(sys.argv[1]).read_text()
node, handler = source.split('public void onInitializeAccessibilityNodeInfo(')[1].split('public boolean performAccessibilityAction(')
for action in ('ACTION_CLICK', 'ACTION_EXPAND', 'ACTION_COLLAPSE', 'ACTION_SCROLL_FORWARD', 'ACTION_SCROLL_BACKWARD'):
    if action not in node or action not in handler:
        raise SystemExit('Volume accessibility action missing or unhandled: ' + action)
for hook in ('toggleMute', 'onExpandClicked', 'OneUiExpandState.canExpand()'):
    if hook not in handler:
        raise SystemExit('Volume accessibility callback missing: ' + hook)
start = source.index('public boolean performAccessibilityAction(')
end = source.index('    /** semantics { setProgress', start)
Path(sys.argv[3]).write_text(Path(sys.argv[2]).read_text().replace('// HANDLER', source[start:end]))
if 'setStateDescription(' not in source.split('void setState(')[1].split('private void onValueEffect(')[0]:
    raise SystemExit('Mute and vibrate must be set on the slider for TalkBack')
if 'restoreValue = s.rangeEnd;' in source:
    raise SystemExit('Unknown unmute level must not default to maximum')
PY
javac --release 11 -cp "$TMP/host:$TMP/cls:$TMP/stubs:$JAR" -d "$TMP/host" "$TMP/SliderFocus.java"
java -ea -cp "$TMP/host:$TMP/cls:$TMP/stubs:$JAR" com.android.systemui.volume.oneui.SliderFocus
python3 "$HERE/user.py"
python3 -B "$HERE/tone.py"
python3 -B "$HERE/scope.py"
bash "$SRC/../test/route.sh" "$TMP/host:$TMP/cls:$TMP/stubs:$JAR"
