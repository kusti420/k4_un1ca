package com.android.systemui.volume.oneui;

import android.os.Handler;
import android.view.accessibility.AccessibilityNodeInfo;
import android.view.accessibility.AccessibilityManager;
import com.android.systemui.plugins.VolumeDialogController;
import com.android.systemui.plugins.VolumeDialogController.State;
import com.android.systemui.plugins.VolumeDialogController.StreamState;
import com.samsung.systemui.splugins.volume.VolumePanelState;
import com.samsung.systemui.splugins.volume.VolumeInfraMediator;
import java.util.*;
import java.util.function.Consumer;

// Exercise production visibility and slider code without a window or an audio service.
class OneUiVolume {
    static boolean smartView, sync;
    static int queries, disconnectAt, warnings;
    static VolumeInfraMediator mediator = new VolumeInfraMediator() {
        public boolean isSmartView() {
            if (disconnectAt == 1) throw new IllegalStateException("display disconnected");
            return smartView;
        }
        public boolean isSupportTvVolumeSync() {
            queries++;
            if (disconnectAt == 2) throw new IllegalStateException("display disconnected");
            return sync;
        }
    };
    static VolumeInfraMediator infraMediator() { return mediator; }
    static VolumePanelState store = new VolumePanelState();
    static VolumePanelState oneUiStoreState() { return store; }
    static void safe(Runnable r) { r.run(); }
    static void logError(String what, RuntimeException error) {
        if (disconnectAt == 0 || !"display disconnected".equals(error.getMessage())) throw error;
        warnings++;
    }
}
class VolumeDialog {
    static VolumeDialog current;
    Consumer<VolumeDialog> dismissed;
    boolean closed;
    boolean dismissedFromModel;
    void dismissFromModel() { dismissedFromModel = true; dismiss(); }
    VolumeDialog(android.content.Context c, VolumeDialogVisibilityInteractor v) {}
    void setOnDismissListener(Consumer<VolumeDialog> listener) { dismissed = listener; }
    void show() { current = this; }
    void dismiss() { closed = true; }
    void deliverDismiss() { dismissed.accept(this); }
}
class VolumeDialogCallbacksInteractor {
    interface Listener {
        default void onAccessibilityModeChanged(boolean value) {}
        default void onStateChanged(State s) {}
        default void onScreenOff() {}
        default void onShowRequested(int reason, boolean locked, int mode) {}
        default void onDismissRequested(int reason) {}
        default void onVolumeChangedFromKey() {}
    }
    final Handler mainHandler = new Handler();
    Runnable observe(Listener listener) { return () -> {}; }
}
class VolumeDialogViewModel {
    static String streamLabel(android.content.Context c, VolumeDialogStreamModel m) { return "Media"; }
}

public class PanelTest {
    static final List<String> failures = new ArrayList<>();
    static void check(String name, boolean ok) { if (!ok) failures.add(name); }
    private static VolumeDialogStreamModel stream(int s, boolean active, int level, int min, int max) {
        return new VolumeDialogStreamModel(s, s >= 100, active, level, min, max, false, true, 0, null, false);
    }

    private static VolumeDialogStateModel state(int active, boolean a11y, VolumeDialogStreamModel... ms) {
        Map<Integer, VolumeDialogStreamModel> map = new LinkedHashMap<>();
        for (VolumeDialogStreamModel m : ms) map.put(m.stream, m);
        return new VolumeDialogStateModel(a11y, false, map, 2, 2, 0, active, false, false, false, false, false);
    }

    private static List<Integer> streams(List<VolumeDialogSliderType> types) {
        List<Integer> out = new ArrayList<>();
        for (VolumeDialogSliderType t : types) out.add(t.audioStream);
        return out;
    }
    public static void main(String[] args) {
        VolumeDialogCallbacksInteractor callbacks = new VolumeDialogCallbacksInteractor();
        Handler handler = callbacks.mainHandler;
        VolumeDialogController controller = new VolumeDialogController();
        VolumeDialogStreamModel media = stream(3, true, 4, 0, 15);
        VolumeDialogStateInteractor states = new VolumeDialogStateInteractor(callbacks, controller);
        State data = new State();
        data.activeStream = 3;
        StreamState music = new StreamState();
        music.level = 400;
        data.states.put(3, music);
        states.onStateChanged(data);
        VolumeDialogVisibilityInteractor visibility = new VolumeDialogVisibilityInteractor(
                callbacks, controller, states, null, new AccessibilityManager(), () -> false);
        VolumeDialogPluginViewModel plugin = new VolumeDialogPluginViewModel(null, visibility);
        visibility.onShowRequested(1, false, 0);
        VolumeDialog first = VolumeDialog.current;
        visibility.onScreenOff();
        check("screen off closes synchronously", first.closed && !controller.visible && handler.count() == 0);
        first.deliverDismiss();
        visibility.onShowRequested(1, false, 0);
        VolumeDialog second = VolumeDialog.current;
        visibility.onDismissRequested(3);
        visibility.onShowRequested(1, false, 0);
        second.dismissFromModel();
        second.deliverDismiss();
        check("new show survives hide", controller.visible && VolumeDialog.current != second);
        visibility.onShowRequested(1, false, 0);
        VolumeDialog.current.deliverDismiss();
        check("unexpected window close", !controller.visible && !plugin.hasDialog());
        visibility.onShowRequested(1, false, 0);
        DialogScope scope = new DialogScope();
        VolumeDialogSliderInteractor audio = new VolumeDialogSliderInteractor(new VolumeDialogSliderType(0, 3), controller, states);
        VolumeDialogSliderViewModel slider = new VolumeDialogSliderViewModel(null, scope,
                new VolumeDialogSliderType(0, 3), audio, states, visibility, callbacks);
        slider.setStreamVolume(9, true);
        handler.advance(999);
        check("grace period", slider.value().value == 9);
        handler.advance(1);
        check("rejected request rolls back", slider.value().value == 4);
        slider.setStreamVolume(9, true);
        slider.setStreamVolume(9, true);
        check("retry once", controller.writes == 2);
        music.level = 900;
        states.onStateChanged(data);
        handler.advance(1000);
        check("accepted level retained", slider.value().value == 9);
        int accepted = controller.writes;
        music.muted = true;
        music.muteSupported = true;
        states.onStateChanged(data);
        check("external mute retains last audible level", slider.value().value == 0 && music.level == 900);
        slider.setStreamVolume(9, true);
        states.onStateChanged(data);
        slider.setStreamVolume(9, true);
        check("same target after mute sent once", controller.writes == accepted + 1);
        handler.advance(1000);
        check("unchanged mute rolls back", slider.value().value == 0);
        slider.setStreamVolume(9, true);
        check("retry after ignored unmute", controller.writes == accepted + 2);
        music.muted = false;
        states.onStateChanged(data);
        handler.advance(1000);
        slider.setStreamVolume(9, true);
        check("accepted unmute stays coalesced", controller.writes == accepted + 2);
        slider.onSliderDragStarted();
        slider.setStreamVolume(14, true);
        handler.advance(1200);
        check("drag held", slider.value().value == 14);
        slider.onSliderDragFinished();
        handler.advance(1000);
        check("reconcile after release", slider.value().value == 9);
        slider.setStreamVolume(8, true);
        scope.dispose();
        check("recheck disposed", handler.count() == 1);
        handler.advance(3000);
        check("normal timeout", !controller.visible);
        VolumeDialogStateModel a11y = state(3, true, media, stream(10, false, 3, 1, 15));
        check("expanded accessibility", streams(VolumeDialogSlidersInteractor.sliderTypes(a11y, true, false)).contains(10));
        VolumeDialogSlidersInteractor rows = new VolumeDialogSlidersInteractor(false);
        rows.onExpanded(true);
        rows.onState(a11y);
        check("a11y present", streams(rows.value().floatingSliders).contains(10));
        rows.onState(state(3, false, media, stream(10, false, 3, 1, 15)));
        check("a11y removed", !streams(rows.value().floatingSliders).contains(10));
        visibility.onShowRequested(1, false, 0);
        OneUiExpandState.toggle();
        check("unlocked expansion", OneUiExpandState.expanded());
        visibility.onShowRequested(1, true, 0);
        check("collapse on lock", !OneUiExpandState.expanded());
        OneUiExpandState.collapse();
        OneUiExpandState.toggle();
        check("locked expansion blocked", !OneUiExpandState.expanded());
        visibility.onShowRequested(1, false, 0);
        OneUiExpandState.toggle();
        check("expansion restored", OneUiExpandState.expanded());
        DialogScope extra = new DialogScope();
        VolumeDialogSliderViewModel fine = bind(3, extra, controller, states, visibility, callbacks);
        music.level = 10;
        states.onStateChanged(data);
        check("one tenth step displayed", fine.value().value == 0.1f);
        int quietIcon = fine.value().icon;
        music.level = 0;
        states.onStateChanged(data);
        check("audible media has an unmuted icon", quietIcon != fine.value().icon);
        music.level = 20;
        states.onStateChanged(data);
        check("fine step change", fine.value().value == 0.2f);
        fine.setStreamVolume(0.2f, true);
        check("fine step restore", controller.level == 20 && fine.value().value == 0.2f);
        for (int stream : new int[]{1, 2, 5, 6, 21, 22}) data.states.put(stream, new StreamState());
        states.onStateChanged(data);
        VolumeDialogSliderViewModel system = bind(1, extra, controller, states, visibility, callbacks);
        VolumeDialogSliderViewModel ring = bind(2, extra, controller, states, visibility, callbacks);
        VolumeDialogSliderViewModel notification = bind(5, extra, controller, states, visibility, callbacks);
        VolumeDialogSliderViewModel sco = bind(6, extra, controller, states, visibility, callbacks);
        for (int mode : new int[]{0, 1, 2}) {
            data.ringerModeInternal = mode;
            states.onStateChanged(data);
            check("system and notification mode " + mode, system.value().isDisabled == (mode != 2)
                    && notification.value().isDisabled == (mode != 2) && !ring.value().isDisabled);
        }
        data.zenMode = 1;
        data.disallowRinger = true;
        data.fixedSCOVolume = true;
        states.onStateChanged(data);
        check("notification zen", notification.value().isDisabled);
        check("fixed SCO", sco.value().isDisabled);
        int before = controller.writes;
        notification.setStreamVolume(7, true);
        sco.setStreamVolume(8, true);
        check("no writes through disabled controls", controller.writes == before);
        data.zenMode = 0;
        data.fixedSCOVolume = false;
        OneUiVolume.store.allSoundOff = true;
        states.onStateChanged(data);
        check("mute all", fine.value().isDisabled && system.value().isDisabled && ring.value().isDisabled);
        OneUiVolume.store.allSoundOff = false;
        states.onStateChanged(data);
        check("unblocked", !fine.value().isDisabled && !notification.value().isDisabled && !sco.value().isDisabled);
        data.dualAudio = true;
        states.onStateChanged(data);
        check("no volume request without an output address", fine.value().isDisabled);
        music.bluetoothDeviceAddress = "primary";
        data.states.get(22).bluetoothDeviceAddress = "secondary";
        states.onStateChanged(data);
        rows.onExpanded(false);
        rows.onState(states.value());
        check("dual audio rows", streams(rows.value().floatingSliders).contains(22));
        audio.setStreamVolume(7);
        check("primary write", "primary".equals(controller.address) && controller.level == 700);
        VolumeDialogSliderInteractor secondOutput = new VolumeDialogSliderInteractor(new VolumeDialogSliderType(0, 22), controller, states);
        secondOutput.setStreamVolume(4);
        check("secondary write", "secondary".equals(controller.address) && controller.level == 400);
        fine.onSliderDragStarted();
        fine.setStreamVolume(6, true);
        int priorRouteWrites = controller.writes;
        music.bluetoothDeviceAddress = "replacement";
        states.onStateChanged(data);
        fine.setStreamVolume(8, true);
        check("old drag does not change a replacement output", controller.writes == priorRouteWrites);
        fine.onSliderDragFinished();
        fine.setStreamVolume(8, true);
        check("new gesture reaches replacement output", "replacement".equals(controller.address) && controller.level == 800);
        OneUiVolume.store.multiSoundBt = true;
        data.states.get(21).bluetoothDeviceAddress = "app";
        states.onStateChanged(data);
        rows.onState(states.value());
        check("separate app row", streams(rows.value().floatingSliders).contains(21));
        audio.setStreamVolume(5);
        check("ordinary media after reroute", controller.address == null);
        new VolumeDialogSliderInteractor(new VolumeDialogSliderType(0, 21), controller, states).setStreamVolume(6);
        check("app write", "app".equals(controller.address) && controller.level == 600);
        data.dualAudio = false;
        states.onStateChanged(data);
        rows.onState(states.value());
        check("single separate app remains", streams(rows.value().floatingSliders).contains(21)
                && !streams(rows.value().floatingSliders).contains(22));
        OneUiVolume.store.multiSoundBt = false;
        states.onStateChanged(data);
        rows.onState(states.value());
        check("remove dual rows", !streams(rows.value().floatingSliders).contains(22)
                && !streams(rows.value().floatingSliders).contains(21));
        int writes = controller.writes;
        secondOutput.setStreamVolume(4);
        check("no disconnected device write", writes == controller.writes);
        State display = new State();
        display.activeStream = 20;
        StreamState tv = new StreamState();
        tv.level = 5;
        tv.levelMax = 30;
        display.states.put(20, tv);
        display.states.put(3, music);
        StreamState cast = new StreamState();
        cast.dynamic = true;
        display.states.put(100, cast);
        OneUiVolume.sync = true;
        states.onStateChanged(display);
        VolumeDialogSliderViewModel remote = bind(20, extra, controller, states, visibility, callbacks);
        check("no TV sync query without Smart View", OneUiVolume.queries == 0 && !remote.value().isDisabled);
        OneUiVolume.smartView = true;
        states.onStateChanged(display);
        remote.setStreamVolume(12, true);
        check("TV sync prevents optimistic edit", remote.value().isDisabled && remote.value().value == 5);
        check("TV sync suppresses controller request", controller.writes == writes);
        check("TV sync leaves music and cast available", !fine.value().isDisabled && !states.value().streamModels.get(100).blocked);
        OneUiVolume.sync = false;
        states.onStateChanged(display);
        writes = controller.writes;
        remote.setStreamVolume(9, true);
        check("unsupported sync unchanged", !remote.value().isDisabled && remote.value().value == 9
                && controller.writes == writes + 1);
        OneUiVolume.sync = true;
        states.onStateChanged(display);
        check("new sync cancels pending edit", remote.value().isDisabled && remote.value().value == 5);
        for (int query = 1; query <= 2; query++) {
            OneUiVolume.disconnectAt = query;
            try {
                states.onStateChanged(display);
                check("unknown TV capability keeps prior behavior " + query,
                        !remote.value().isDisabled && OneUiVolume.warnings == query);
            } catch (RuntimeException e) {
                failures.add("display query escaped state callback " + query + " " + e);
            }
            OneUiVolume.disconnectAt = 0;
            states.onStateChanged(display);
            check("TV capability recovered " + query, remote.value().isDisabled);
        }
        OneUiVolume.smartView = false;
        states.onStateChanged(data);
        // The extra accessibility and output rows must also fit at large screen zoom.
        for (int count = 5; count <= 9; count++) {
            for (int[] size : new int[][]{{858,121,27,43}, {895,101,23,36}, {2214,101,23,36}}) {
                int room = size[0], width = size[1], divider = size[2];
                divider = VolumeDialogLayout.rowDivider(room, count, width, divider);
                width = VolumeDialogLayout.rowWidth(room, count, width, divider);
                check("positive size and gaps", width > 0 && divider > 0);
                if (count == 5 || room == 2214) check("ordinary size preserved", width == size[1] && divider == size[2]);
                int pad = VolumeDialogLayout.rowPadding(room, count, width, divider, size[3]);
                check("all " + count + " floating controls within " + room,
                        count * (width + 2 * pad) + (count + 1) * divider <= room);
            }
        }
        for (Object[] c : new Object[][]{
                {0f, 0f, VolumeDialogSliderIconProvider.IC_VOLUME_RINGER_VIBRATE, "volume_panel_hint_vibrate"},
                {0f, 0f, VolumeDialogSliderIconProvider.IC_VOLUME_MEDIA_MUTE, "volume_panel_hint_muted"},
                {5f, 0f, VolumeDialogSliderIconProvider.IC_VOLUME_MEDIA, null},
                {1f, 1f, VolumeDialogSliderIconProvider.IC_VOLUME_BT_SCO, null}}) {
            String hint = OneUiVolumeSlider.stateHint(new VolumeDialogSliderStateModel(
                    (float) c[0], false, (float) c[1], 15f, (int) c[2], "Media"));
            check("spoken state " + c[3] + " got " + hint, java.util.Objects.equals(hint, c[3]));
        }
        int[] actions = {0, 0};
        Runnable expand = () -> actions[0]++;
        Runnable mute = () -> actions[1]++;
        VolumeDialogSliderStateModel control = fine.value();
        OneUiExpandState.setKeyguardLocked(true);
        check("reject locked expansion", !OneUiVolumeSlider.performPanelAction(control, false,
                AccessibilityNodeInfo.ACTION_EXPAND, expand, mute));
        OneUiExpandState.setKeyguardLocked(false);
        check("expand", OneUiVolumeSlider.performPanelAction(control, false,
                AccessibilityNodeInfo.ACTION_EXPAND, expand, mute));
        check("collapse", OneUiVolumeSlider.performPanelAction(control, true,
                AccessibilityNodeInfo.ACTION_COLLAPSE, expand, mute));
        check("ignore stale expansion", !OneUiVolumeSlider.performPanelAction(control, true,
                AccessibilityNodeInfo.ACTION_EXPAND, expand, mute));
        check("mute", OneUiVolumeSlider.performPanelAction(control, false,
                AccessibilityNodeInfo.ACTION_CLICK, expand, mute));
        OneUiVolume.store.allSoundOff = true;
        states.onStateChanged(data);
        check("no blocked mute", !OneUiVolumeSlider.performPanelAction(fine.value(), false,
                AccessibilityNodeInfo.ACTION_CLICK, expand, mute));
        check("no duplicate actions", actions[0] == 2 && actions[1] == 1);
        extra.dispose();
        if (!failures.isEmpty()) throw new AssertionError(failures);
    }

    private static VolumeDialogSliderViewModel bind(int stream, DialogScope scope, VolumeDialogController c,
            VolumeDialogStateInteractor states, VolumeDialogVisibilityInteractor visibility,
            VolumeDialogCallbacksInteractor callbacks) {
        VolumeDialogSliderType type = new VolumeDialogSliderType(0, stream);
        return new VolumeDialogSliderViewModel(null, scope, type,
                new VolumeDialogSliderInteractor(type, c, states), states, visibility, callbacks);
    }
}
