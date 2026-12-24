package com.android.systemui.volume.oneui;

import java.util.ArrayList;
import java.util.Arrays;
import java.util.LinkedHashMap;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Map;

/**
 * Host unit tests of the IchthysOS logic as ported (src/test/run.sh). Expected values come from the IchthysOS Kotlin
 * sources (sliders/domain/interactor/VolumeDialogSlidersInteractor.kt, OneUiVolumeSlider.kt,
 * VolumeDialogVisibilityInteractor.kt, VolumeDialogOverscrollViewModel.kt, VolumeDialogSliderIconProvider.kt) and
 * from One UI's units (SamsungStreams).
 */
public final class LogicTest {
    private static int pass, fail;

    private static void check(String what, boolean ok) {
        if (ok) {
            pass++;
        } else {
            fail++;
            System.out.println("FAIL: " + what);
        }
    }

    private static void eq(String what, Object got, Object want) {
        check(what + ": expected " + want + ", got " + got, want == null ? got == null : want.equals(got));
    }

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

    static void labels() {
        java.util.Locale en = java.util.Locale.ENGLISH, de = java.util.Locale.GERMANY;
        check("whole step", "7".equals(OneUiSliderMath.stepLabel(70, en)));
        check("half step", "7.5".equals(OneUiSliderMath.stepLabel(75, en)));
        check("German half step", "7,5".equals(OneUiSliderMath.stepLabel(75, de)));
        check("Arabic digits", "\u0667\u066b\u0665".equals(OneUiSliderMath.stepLabel(75, java.util.Locale.forLanguageTag("ar-EG"))));
        check("100 steps", "100".equals(OneUiSliderMath.stepLabel(1000, de)));
    }

    static double lum(double grey) {
        double v = grey / 255;
        return v <= .03928 ? v / 12.92 : Math.pow((v + .055) / 1.055, 2.4);
    }

    /** Light theme: number, dots and icon are readable over anything, and the level stays visible on it. */
    static void contrast() {
        contrast("light", VolumeDialogSlidersViewBinder.ONEUI_BLUR_FOREGROUND_LIGHT, OneUiVolumeSlider.Specs.LIGHT);
        contrast("dark", VolumeDialogSlidersViewBinder.ONEUI_BLUR_FOREGROUND, OneUiVolumeSlider.Specs.DARK);
    }

    /** Number, icon and level stay readable on the pill whatever is behind it: the glyphs stand on the track or the level. */
    static void contrast(String theme, int tint, OneUiVolumeSlider.Specs.Palette colors) {
        double a = (tint >>> 24) / 255.0, fa = (colors.fill >>> 24) / 255.0, glyph = lum(colors.glyph & 255);
        for (int behind : new int[] {0, 64, 128, 192, 255}) {
            double track = behind * (1 - a) + (tint & 255) * a;
            double level = (colors.fill & 255) * fa + track * (1 - fa);
            check(theme + " glyph on the track over " + behind, ratio(glyph, lum(track)) >= 4.5);
            check(theme + " glyph on the level over " + behind, ratio(glyph, lum(level)) >= 4.5);
            check(theme + " level over " + behind, level - track >= 40);
        }
    }

    static double ratio(double a, double b) {
        return (Math.max(a, b) + .05) / (Math.min(a, b) + .05);
    }

    public static void main(String[] args) {
        expandState();
        sliders();
        timeouts();
        sliderMath();
        overscroll();
        units();
        icons();
        springs();
        labels();
        contrast();
        System.out.println("LogicTest: " + pass + " passed, " + fail + " failed");
        if (fail != 0) System.exit(1);
    }

    static void expandState() {
        OneUiExpandState.resetForTest();
        List<Boolean> seen = new ArrayList<>();
        Runnable off = OneUiExpandState.observe(seen::add);
        eq("observe replays the current value", seen, Arrays.asList(false));
        OneUiExpandState.toggle();
        OneUiExpandState.toggle();
        OneUiExpandState.collapse();   // already collapsed: no emission (StateFlow)
        eq("toggle / collapse emissions", seen, Arrays.asList(false, true, false));
        List<Boolean> changes = new ArrayList<>();
        Runnable off2 = OneUiExpandState.observeChanges(changes::add);
        OneUiExpandState.toggle();
        eq("observeChanges: no initial value", changes, Arrays.asList(true));
        off.run();
        off2.run();
        OneUiExpandState.collapse();
        eq("unsubscribed", seen.size() + "," + changes.size(), "4,1");
        OneUiExpandState.resetForTest();
    }

    static void sliders() {
        VolumeDialogStreamModel call = stream(0, false, 3, 1, 5), sys = stream(1, false, 5, 0, 15),
                ring = stream(2, false, 5, 0, 15), music = stream(3, false, 7, 0, 15), alarm = stream(4, false, 5, 0, 15),
                notif = stream(5, false, 5, 0, 15), a11y = stream(10, false, 5, 1, 15), dtmf = stream(8, false, 5, 0, 15);
        VolumeDialogStateModel s = state(3, false, call, sys, ring, stream(3, true, 7, 0, 15), alarm, notif, a11y, dtmf);
        eq("collapsed: the active stream only", streams(VolumeDialogSlidersInteractor.sliderTypes(s, false, false)),
                Arrays.asList(3));
        eq("expanded: active, music, ring, then alarm (no predicate: priority = stream 4, ties notification, stable), notification, system",
                streams(VolumeDialogSlidersInteractor.sliderTypes(s, true, false)), Arrays.asList(3, 2, 4, 5, 1));
        VolumeDialogStateModel ringActive = state(2, false, call, sys, stream(2, true, 5, 0, 15), music, alarm, notif);
        eq("expanded with ring active", streams(VolumeDialogSlidersInteractor.sliderTypes(ringActive, true, false)),
                Arrays.asList(2, 3, 4, 5, 1));
        eq("collapsed, ring active: ring + default music", streams(VolumeDialogSlidersInteractor.sliderTypes(ringActive, false, false)),
                Arrays.asList(2, 3));
        VolumeDialogStateModel withA11y = state(2, true, stream(2, true, 5, 0, 15), music, a11y);
        eq("a11y slider when shown, after music", streams(VolumeDialogSlidersInteractor.sliderTypes(withA11y, false, false)),
                Arrays.asList(2, 3, 10));
        VolumeDialogStateModel callActive = state(0, false, stream(0, true, 3, 1, 5), music, ring);
        eq("expanded keeps the active call", streams(VolumeDialogSlidersInteractor.sliderTypes(callActive, true, false)),
                Arrays.asList(0, 3, 2));
        for (int active : new int[] {0, 6}) {
            VolumeDialogStateModel inCall = state(active, false, stream(active, true, 3, 1, 5),
                    sys, ring, music, alarm, notif);
            List<Integer> shown = streams(VolumeDialogSlidersInteractor.sliderTypes(inCall, true, false));
            eq("call or SCO plus all controls", shown, Arrays.asList(active, 3, 2, 4, 5, 1));
            int rows = shown.size() - 1;
            // Width available left of the centred background at 1080px, 450 and 540 dpi.
            eq("default portrait", VolumeDialogLayout.rowPadding(895, rows, 101, 23, 36), 25);
            eq("large display zoom", VolumeDialogLayout.rowPadding(858, rows, 121, 27, 43), 9);
        }
        // A voice call may move to SCO and back without closing the dialog.
        for (boolean expanded : new boolean[] {false, true}) {
            for (int first : new int[] {0, 6}) {
                VolumeDialogSlidersInteractor panel = new VolumeDialogSlidersInteractor(false);
                panel.onExpanded(expanded);
                for (int active : new int[] {first, 6 - first, first}) {
                    panel.onState(state(active, false, stream(0, active == 0, 3, 1, 5),
                            stream(6, active == 6, 4, 1, 8), sys, ring, music, alarm, notif));
                    eq("main follows call route " + active, panel.value().slider.audioStream, active);
                    eq("one call control across handover " + active, streams(panel.value().floatingSliders),
                            expanded ? Arrays.asList(3, 2, 4, 5, 1) : Arrays.asList(3));
                }
            }
        }
        // A disconnected remote session must release its row before the next volume gesture.
        for (boolean expanded : new boolean[] {false, true}) {
            for (int id : new int[] {99, 100}) {
                VolumeDialogSlidersInteractor cast = new VolumeDialogSlidersInteractor(false);
                cast.onExpanded(expanded);
                cast.onState(state(id, false, stream(id, true, 4, 0, 10), sys, ring, music, alarm, notif));
                cast.onState(state(-1, false));
                eq("empty snapshot keeps current control", cast.value().slider.audioStream, id);
                cast.onState(state(0, false, stream(id, false, 4, 0, 10), stream(0, true, 3, 1, 5),
                        sys, ring, music, alarm, notif));
                eq("connected session keeps its place", cast.value().slider.audioStream, id);
                for (int route : new int[] {6, 0}) {
                    cast.onState(state(route, false, stream(route, true, 4, 1, 8), sys, ring, music, alarm, notif));
                    eq("disconnected session gives main to call", cast.value().slider.audioStream, route);
                    eq("only current call and standard rows", streams(cast.value().floatingSliders),
                            expanded ? Arrays.asList(3, 2, 4, 5, 1) : Arrays.asList(3));
                }
                cast.onState(state(id, false, stream(id, true, 4, 0, 10), call, sys, ring, music, alarm, notif));
                check("session can return", streams(cast.value().floatingSliders).contains(id));
                cast.onState(state(0, false, stream(0, true, 3, 1, 5), sys, ring, music, alarm, notif));
                eq("detached side row disappears", streams(cast.value().floatingSliders),
                        expanded ? Arrays.asList(3, 2, 4, 5, 1) : Arrays.asList(3));
            }
        }
        VolumeDialogSlidersInteractor mediaFirst = new VolumeDialogSlidersInteractor(false);
        mediaFirst.onExpanded(true);
        mediaFirst.onState(s);
        for (int active : new int[] {0, 6, 0}) {
            mediaFirst.onState(state(active, false, stream(active, true, 3, 1, 5), sys, ring, music, alarm, notif));
            eq("keep media main during route change", mediaFirst.value().slider.audioStream, 3);
            eq("replace floating call in place", streams(mediaFirst.value().floatingSliders),
                    Arrays.asList(2, 4, 5, 1, active));
        }
        eq("landscape restores full gap", VolumeDialogLayout.rowPadding(2214, 5, 101, 23, 36), 36);
        eq("ordinary music unchanged", VolumeDialogLayout.rowPadding(895, 4, 101, 23, 36), 36);
        eq("no floating streams", VolumeDialogLayout.rowPadding(0, 0, 101, 23, 36), 36);
        eq("never use negative padding", VolumeDialogLayout.rowPadding(80, 5, 101, 23, 36), 0);
        VolumeDialogStateModel remote = state(3, false, stream(3, true, 7, 0, 15), stream(100, false, 5, 0, 15));
        List<VolumeDialogSliderType> rt = VolumeDialogSlidersInteractor.sliderTypes(remote, false, false);
        eq("dynamic remote stream is a remote media slider", rt.get(1).kind, VolumeDialogSliderType.REMOTE_MEDIA_STREAM);
        eq("broadcast stream is audio sharing",
                VolumeDialogSlidersInteractor.toType(stream(99, false, 0, 0, 1)).kind, VolumeDialogSliderType.AUDIO_SHARING_STREAM);
        // runningReduce: the set accumulates within one expand state (first-seen stays main), resets on a flip
        VolumeDialogSlidersInteractor.SliderAccum a = new VolumeDialogSlidersInteractor.SliderAccum(
                new LinkedHashSet<>(VolumeDialogSlidersInteractor.sliderTypes(s, false, false)), false);
        a = VolumeDialogSlidersInteractor.reduce(a, new VolumeDialogSlidersInteractor.SliderAccum(
                new LinkedHashSet<>(VolumeDialogSlidersInteractor.sliderTypes(ringActive, false, false)), false));
        VolumeDialogSlidersInteractor.VolumeDialogSlidersModel m = VolumeDialogSlidersInteractor.toModel(a);
        eq("accumulated: main stays the first seen", m.slider.audioStream, 3);
        eq("accumulated: ring added as floating", streams(m.floatingSliders), Arrays.asList(2));
        a = VolumeDialogSlidersInteractor.reduce(a, new VolumeDialogSlidersInteractor.SliderAccum(
                new LinkedHashSet<>(VolumeDialogSlidersInteractor.sliderTypes(ringActive, true, false)), true));
        eq("expand flip: fresh set", streams(new ArrayList<>(a.types)), Arrays.asList(2, 3, 4, 5, 1));
        check("empty set: no model", VolumeDialogSlidersInteractor.toModel(new VolumeDialogSlidersInteractor.SliderAccum(
                new LinkedHashSet<>(), false)) == null);
    }

    static void timeouts() {
        VolumeDialogVisibilityInteractor.RecommendedTimeout id = (t, flags) -> t;
        eq("collapsed: the setting (3 s default)", VolumeDialogVisibilityInteractor.computeTimeout(false, 3000, false, false, id), 3000);
        eq("expanded: at least 5 s", VolumeDialogVisibilityInteractor.computeTimeout(true, 3000, false, false, id), 5000);
        eq("expanded: a longer setting wins", VolumeDialogVisibilityInteractor.computeTimeout(true, 8000, false, false, id), 8000);
        int[] flags = new int[1];
        VolumeDialogVisibilityInteractor.RecommendedTimeout rec = (t, f) -> {
            flags[0] = f;
            return t * 2;
        };
        eq("a11y recommended timeout applies", VolumeDialogVisibilityInteractor.computeTimeout(false, 3000, false, false, rec), 6000);
        eq("a11y flags: controls", flags[0], VolumeDialogVisibilityInteractor.FLAG_CONTENT_CONTROLS);
        VolumeDialogVisibilityInteractor.computeTimeout(false, 3000, false, true, rec);
        eq("a11y flags with the safety warning: text + controls", flags[0],
                VolumeDialogVisibilityInteractor.FLAG_CONTENT_TEXT | VolumeDialogVisibilityInteractor.FLAG_CONTENT_CONTROLS);
        VolumeDialogVisibilityInteractor.computeTimeout(false, 3000, true, true, rec);
        eq("hovering: controls only", flags[0], VolumeDialogVisibilityInteractor.FLAG_CONTENT_CONTROLS);
    }

    static void sliderMath() {
        eq("drag: whole steps, half up", OneUiSliderMath.dragValue(7f, -10f, 300, 0f, 15f), 7f + Math.round(0.5f));
        eq("drag up a third of the height = a third of the span", OneUiSliderMath.dragValue(5f, -100f, 300, 0f, 15f), 10f);
        eq("drag clamps at max", OneUiSliderMath.dragValue(14f, -300f, 300, 0f, 15f), 15f);
        eq("drag clamps at min", OneUiSliderMath.dragValue(1f, 300f, 300, 0f, 15f), 0f);
        eq("drag mode: vertical", OneUiSliderMath.dragMode(3f, 5f), 1);
        eq("drag mode: horizontal swipe", OneUiSliderMath.dragMode(-6f, 5f), 2);
        check("toward edge: panel on the right, swipe right", OneUiSliderMath.towardEdge(10f, false));
        check("toward edge: panel on the left, swipe left", OneUiSliderMath.towardEdge(-10f, true));
        eq("span of an empty range is 1", OneUiSliderMath.span(3f, 3f), 1f);
        eq("fraction", OneUiSliderMath.fraction(5f, 0f, 20f), 0.25f);
        float[] mute = OneUiSliderMath.toggleMute(9f, 0f, 15f, 15f);
        eq("mute: remembers the level, goes to min", mute[0] + "," + mute[1], "9.0,0.0");
        float[] unmute = OneUiSliderMath.toggleMute(0f, 0f, 15f, mute[0]);
        eq("unmute: restores", unmute[1], 9f);
        float[] first = OneUiSliderMath.toggleMute(0f, 0f, 15f, 15f);
        eq("unmute when the previous level was maximum", first[1], 15f);
        float[] low = OneUiSliderMath.toggleMute(1f, 1f, 7f, 1f);
        eq("unmute to a restore value at min: min + 1", low[1], 2f);
        VolumeDialogStreamModel m = stream(3, true, 7, 0, 15);
        eq("grace: the user's value within 1 s", OneUiSliderMath.stateValue(m, 9f, 1000, 1999), 9f);
        eq("grace over: the model", OneUiSliderMath.stateValue(m, 9f, 1000, 2000), 7f);
        eq("grace: the user set the minimum", OneUiSliderMath.stateValue(stream(2, true, 7, 0, 15), 0.2f, 1000, 1500), 0f);
        VolumeDialogStreamModel muted = new VolumeDialogStreamModel(3, false, true, 7, 0, 15, true, true, 0, null, false);
        eq("muted shows min", OneUiSliderMath.stateValue(muted, null, 0, 5000), 0f);
        eq("level coerced", OneUiSliderMath.coerceLevel(stream(3, true, 20, 0, 15)).level, 15);
        eq("a11y scroll = range / 20", OneUiSliderMath.a11yScrollTarget(5f, 0f, 20f, true), 6f);
        eq("slide translation at 0", OneUiSliderMath.slideTranslation(200, 0f), 200);
        eq("slide translation at 1", OneUiSliderMath.slideTranslation(200, 1f), 0);
        eq("slide translation half (Int lerp rounds -100.5 half up)", OneUiSliderMath.slideTranslation(201, 0.5f), 101);
        eq("slide alpha = ceil", OneUiSliderMath.slideAlpha(0.01f), 1f);
        eq("slide alpha at 0", OneUiSliderMath.slideAlpha(0f), 0f);
    }

    static void overscroll() {
        VolumeDialogOverscrollViewModel.Curve linear = t -> t;
        List<String> ev = new ArrayList<>();
        VolumeDialogOverscrollViewModel vm = new VolumeDialogOverscrollViewModel(56f, linear,
                new VolumeDialogOverscrollViewModel.Sink() {
                    public void move(float px) { ev.add("m" + px); }
                    public void animate(float px) { ev.add("a" + px); }
                });
        vm.onTouch(VolumeDialogOverscrollViewModel.TOUCH_START, 100f);   // before any slider value: nothing
        eq("no slider value yet", ev.size(), 0);
        vm.setSlider(15f, 0f, 15f);   // at max: direction -1, replays the latest touch as the start position
        vm.onTouch(VolumeDialogOverscrollViewModel.TOUCH_MOVE, 70f);     // 30 px up = 10 px offset (ratio 3)
        vm.onTouch(VolumeDialogOverscrollViewModel.TOUCH_MOVE, 130f);    // down from max: no overscroll
        vm.onTouch(VolumeDialogOverscrollViewModel.TOUCH_END, 130f);
        eq("at max: up overscrolls a third of the travel, down does not, release springs back", ev,
                Arrays.asList("m-10.0", "m0.0", "a0.0"));
        ev.clear();
        vm.setSlider(7f, 0f, 15f);
        eq("mid range: settles to 0", ev, Arrays.asList("a0.0"));
        eq("interpolated: capped by the curve at the max deviation",
                VolumeDialogOverscrollViewModel.interpolatedOffset(0f, 1000f, -1f, 56f, t -> Math.min(1f, t)), -56f);
        eq("direction at min", VolumeDialogOverscrollViewModel.directionForVertical(0f, 0f, 15f), 1f);
    }

    static void units() {
        eq("media fine level -> steps", SamsungStreams.levelToSteps(3, 750), 8);
        eq("media steps -> fine level", SamsungStreams.stepsToLevel(3, 8, false), 800);
        eq("dual audio is fine media", SamsungStreams.stepsToLevel(22, 4, false), 400);
        eq("ring: steps as is", SamsungStreams.levelToSteps(2, 5), 5);
        eq("SCO: write level - 1", SamsungStreams.stepsToLevel(6, 5, false), 4);
        eq("SCO with remote mic: as is", SamsungStreams.stepsToLevel(6, 5, true), 5);
        eq("SCO at 0 stays 0", SamsungStreams.stepsToLevel(6, 0, false), 0);
        eq("SCO glyph = voice call", SamsungStreams.glyphStream(6), 0);
        eq("multi sound glyph = media", SamsungStreams.glyphStream(21), 3);
        check("smart view looks remote", SamsungStreams.looksRemote(20));
        check("audio sharing", SamsungStreams.looksAudioSharing(23));
    }

    static void icons() {
        eq("media", VolumeDialogSliderIconProvider.getStreamIcon(3, 10, 0, 15, false, false, 2, false),
                VolumeDialogSliderIconProvider.IC_VOLUME_MEDIA);
        eq("media low", VolumeDialogSliderIconProvider.getStreamIcon(3, 3, 0, 15, false, false, 2, false),
                VolumeDialogSliderIconProvider.IC_VOLUME_MEDIA_LOW);
        eq("media muted", VolumeDialogSliderIconProvider.getStreamIcon(3, 0, 0, 15, false, false, 2, false),
                VolumeDialogSliderIconProvider.IC_VOLUME_MEDIA_MUTE);
        eq("media on BT", VolumeDialogSliderIconProvider.getStreamIcon(3, 5, 0, 15, false, true, 2, false),
                VolumeDialogSliderIconProvider.IC_VOLUME_MEDIA_BT);
        eq("SCO on BT = BT call", VolumeDialogSliderIconProvider.getStreamIcon(6, 3, 1, 7, false, true, 2, false),
                VolumeDialogSliderIconProvider.IC_VOLUME_BT_SCO);
        eq("ring, vibrate", VolumeDialogSliderIconProvider.getStreamIcon(2, 0, 0, 15, false, false, 1, false),
                VolumeDialogSliderIconProvider.IC_VOLUME_RINGER_VIBRATE);
        eq("ring, silent", VolumeDialogSliderIconProvider.getStreamIcon(2, 0, 0, 15, false, false, 0, false),
                VolumeDialogSliderIconProvider.IC_RING_VOLUME_OFF);
        eq("notification muted (normal ringer)", VolumeDialogSliderIconProvider.getStreamIcon(5, 0, 0, 15, true, false, 2, false),
                VolumeDialogSliderIconProvider.IC_VOLUME_RINGER_MUTE);
        eq("alarm", VolumeDialogSliderIconProvider.getStreamIcon(4, 5, 1, 15, false, false, 2, false),
                VolumeDialogSliderIconProvider.IC_ALARM);
        eq("assistant (11)", VolumeDialogSliderIconProvider.getStreamIcon(11, 5, 0, 15, false, false, 2, false),
                VolumeDialogSliderIconProvider.IC_VOLUME_VOICE_CHAT);
        eq("voice call", VolumeDialogSliderIconProvider.getStreamIcon(0, 3, 1, 5, false, false, 2, false),
                VolumeDialogSliderIconProvider.IC_PHONE);
        eq("unknown stream: system glyph", VolumeDialogSliderIconProvider.getStreamIcon(9, 3, 0, 15, false, false, 2, false),
                VolumeDialogSliderIconProvider.IC_VOLUME_SYSTEM);
        eq("zen blocks: the mode icon", VolumeDialogSliderIconProvider.getStreamIcon(3, 3, 0, 15, false, false, 2, true),
                VolumeDialogSliderIconProvider.ICON_ZEN_MODE);
        eq("cast (20)", VolumeDialogSliderIconProvider.getCastIcon(false), VolumeDialogSliderIconProvider.IC_VOLUME_REMOTE);
        eq("audio sharing (23) muted", VolumeDialogSliderIconProvider.getAudioSharingIcon(true),
                VolumeDialogSliderIconProvider.IC_VOLUME_MEDIA_BT_MUTE);
        for (int r = 1; r <= 21; r++) {
            check("every icon has a One UI glyph: " + r, VolumeDialogSliderIconProvider.oneUiStreamIconRes(r) >= 0);
        }
        eq("zen icon has no glyph", VolumeDialogSliderIconProvider.oneUiStreamIconRes(VolumeDialogSliderIconProvider.ICON_ZEN_MODE), -1);
        VolumeDialogStateModel zen = new VolumeDialogStateModel(false, false, new LinkedHashMap<>(), 2, 2, 1, 3,
                true, true, false, false, false);
        check("zen: media blocked", VolumeDialogSliderIconProvider.zenBlocksStream(3, zen));
        check("zen: alarms blocked", VolumeDialogSliderIconProvider.zenBlocksStream(4, zen));
        check("zen: system not blocked", !VolumeDialogSliderIconProvider.zenBlocksStream(1, zen));
        VolumeDialogStateModel noZen = new VolumeDialogStateModel(false, false, new LinkedHashMap<>(), 2, 2, 0, 3,
                true, true, true, true, false);
        check("zen off: nothing blocked", !VolumeDialogSliderIconProvider.zenBlocksStream(3, noZen));
    }

    static void springs() {
        // the estimated duration really settles: one ms after it (Compose truncates to whole ms) the spring is within the
        // visibility threshold
        float[][] specs = {{300f, 0.6f}, {200f, 1f}, {450f, 1f}, {150f, 0.7f}, {800f, 0.6f}, {1500f, 2f}};
        for (float[] sp : specs) {
            long d = SpringMath.composeDurationMillis(sp[0], sp[1], 0f, 1f, 0f, SpringMath.COMPOSE_DEFAULT_THRESHOLD);
            check("duration positive " + Arrays.toString(sp), d > 0 && d < 10_000);
            float[] at = SpringMath.updateValues(1f, sp[0], sp[1], 0f, 0f, d + 1);
            check("settled at the estimate " + Arrays.toString(sp) + " d=" + d + " x=" + at[0],
                    Math.abs(at[0] - 1f) <= SpringMath.COMPOSE_DEFAULT_THRESHOLD * 1.01f);
            float[] early = SpringMath.updateValues(1f, sp[0], sp[1], 0f, 0f, d / 4.0);
            check("not settled at a quarter " + Arrays.toString(sp), Math.abs(early[0] - 1f) > SpringMath.COMPOSE_DEFAULT_THRESHOLD);
            long d2 = SpringMath.composeDurationMillis(sp[0], sp[1], 0f, 1f, 0f, SpringMath.COMPOSE_DEFAULT_THRESHOLD / 10f);
            check("smaller threshold, longer duration " + Arrays.toString(sp), d2 > d);
        }
        check("dyn equilibrium", SpringMath.dynAtEquilibrium(1.0004f, 0.01f, 1f, 0.001f));
        check("dyn not at equilibrium (velocity)", !SpringMath.dynAtEquilibrium(1f, 1f, 1f, 0.001f));
    }
}
