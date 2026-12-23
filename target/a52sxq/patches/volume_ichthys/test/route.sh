#!/usr/bin/env bash
# F148: keep the pill bound across a controller reroute. Reuse PanelTest's
# controller, clock and constant Media label. Stub drawing and haptics only
# in the two extracted View methods. Assert both emitted state and writes.
set -euo pipefail
src="$(cd "$(dirname "$0")/../src" && pwd)"
pkg=com/android/systemui/volume/oneui
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
cd "$src"
python3 - "$pkg/OneUiVolumeSlider.java" "$tmp/RouteTest.java" <<'PY'
import sys
from pathlib import Path
source = Path(sys.argv[1]).read_text()
def method(signature):
    start = source.index(signature)
    return source[start:source.index('\n    }', start)+6]
Path(sys.argv[2]).write_text("""package com.android.systemui.volume.oneui;

import android.view.accessibility.AccessibilityManager;
import com.android.systemui.plugins.VolumeDialogController;
import java.util.Objects;

class RouteTest {
    VolumeDialogSliderViewModel vm;
    VolumeDialogSliderStateModel state;
    RouteTest fill = this, callbacks = this;
    float lastSeenValue, restoreValue = Float.NaN;
    boolean dragging;
    static class Gesture { boolean dragStarted = true; int mode = 1; }
    Gesture gesture;
    static class Specs { static final float DISABLED_ALPHA = .5f; }
    void snapTo(float f) {}
    void animateTo(Object... args) {}
    boolean isRunning() { return false; }
    void setAlpha(float f) {}
    void setContentDescription(String s) {}
    void setStateDescription(CharSequence s) {}
    static String stateHint(VolumeDialogSliderStateModel s) { return null; }
    android.content.res.Resources getResources() { return null; }
    android.content.Context getContext() { return null; }
    void invalidate() {}
    void setTouched(boolean value) {}
    void onDragFinished() { vm.onSliderDragFinished(); }
    void onValueEffect(float f) {}
    void onValueChanged(float f) { vm.setStreamVolume(f, true); }
    void onValueChangeFinished(float f) { vm.onSliderChangeFinished(f); }
""" + method('    void setState(') + '\n' + method('    private void toggleMute(') + '\n' +
    method('    private void cancelGesture(') + '\n' + method('    private void onDragCancel(') + """
    boolean replay(String name, boolean dual, boolean bt, boolean nextBt, String address, String nextAddress, boolean gap, int expected) {
        VolumeDialogCallbacksInteractor callbacks = new VolumeDialogCallbacksInteractor();
        VolumeDialogController controller = new VolumeDialogController();
        VolumeDialogStateInteractor states = new VolumeDialogStateInteractor(callbacks, controller);
        VolumeDialogController.State data = new VolumeDialogController.State();
        VolumeDialogController.StreamState music = new VolumeDialogController.StreamState();
        data.activeStream = 3;
        data.dualAudio = dual;
        data.states.put(3, music);
        music.level = 1300;
        music.muteSupported = true;
        music.routedToBluetooth = bt;
        music.bluetoothDeviceAddress = address;
        music.bluetoothDeviceName = "Media";
        states.onStateChanged(data);
        VolumeDialogVisibilityInteractor visibility = new VolumeDialogVisibilityInteractor(
                callbacks, controller, states, null, new AccessibilityManager(), () -> false);
        DialogScope scope = new DialogScope();
        VolumeDialogSliderType type = new VolumeDialogSliderType(0, 3);
        vm = new VolumeDialogSliderViewModel(null, scope, type,
                new VolumeDialogSliderInteractor(type, controller, states), states, visibility, callbacks);
        vm.observe(this::setState);
        toggleMute();
        if (controller.writes != 1 || controller.level != 0) throw new AssertionError(name + " mute");
        music.level = 0;
        music.muted = true;
        states.onStateChanged(data);
        VolumeDialogSliderStateModel before = state;
        gesture = new Gesture();
        dragging = true;
        vm.onSliderDragStarted();
        if (gap) states.onStateChanged(new VolumeDialogController.State());
        music.routedToBluetooth = nextBt;
        music.bluetoothDeviceAddress = nextAddress;
        states.onStateChanged(data);
        boolean changed = state != before;
        if (state.value != 0 || !state.label.equals(before.label)
                || (address != null && state.icon != before.icon)) throw new AssertionError(name + " fixture");
        boolean cancelled = gesture == null && !dragging;
        cancelGesture();
        toggleMute();
        boolean ok = changed == (expected != 1300) && cancelled == changed && controller.writes == 2
                && controller.level == expected && Objects.equals(controller.address, dual ? nextAddress : null);
        System.out.println(name + " emitted=" + changed + " cancelled=" + cancelled + " level=" + controller.level
                + " address=" + controller.address + " ok=" + ok);
        scope.dispose();
        return ok;
    }

    public static void main(String[] args) {
        boolean ok = new RouteTest().replay("speaker", false, false, false, null, null, false, 1300);
        ok &= new RouteTest().replay("same BT", true, true, true, "A", "A", false, 1300);
        ok &= new RouteTest().replay("speaker to BT", false, false, true, null, null, false, 100);
        ok &= new RouteTest().replay("BT to speaker", false, true, false, null, null, false, 100);
        ok &= new RouteTest().replay("dual address", true, true, true, "A", "B", false, 100);
        ok &= new RouteTest().replay("single BT", false, true, true, "A", "A", false, 1300);
        ok &= new RouteTest().replay("single address", false, true, true, "A", "B", false, 100);
        ok &= new RouteTest().replay("stream returns", false, false, false, null, null, true, 100);
        if (!ok) throw new AssertionError("incorrect media restore across output changes");
    }
}
""")
PY
if (( $# )); then
    # Called by src/test/run.sh with its host doubles first on the classpath.
    cp="$1"
    javac --release 11 -cp "$cp" -d "$tmp/host" "$tmp/RouteTest.java"
else
    sdk="${ANDROID_HOME:-$HOME/Android/Sdk}"
    jar="$(ls -d "$sdk"/platforms/android-* | sort -V | tail -1)/android.jar"
    javac --release 11 -cp "$jar" -d "$tmp/stubs" $(find stubs -name '*.java')
    javac --release 11 -cp "$tmp/stubs:$jar" -d "$tmp/cls" $(find com -name '*.java')
    cp="$tmp/cls:$tmp/stubs:$jar"
    javac --release 11 -cp "$cp" -d "$tmp/host" test/host/*.java "$tmp/RouteTest.java" \
        "$pkg"/VolumeDialog{VisibilityInteractor,PluginViewModel,SliderViewModel,StateInteractor,SliderInteractor}.java
fi
java -cp "$tmp/host:$cp" com.android.systemui.volume.oneui.RouteTest
