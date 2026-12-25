#!/usr/bin/env python3
"""The tile and brightness slider haptics on a DC motor (Galaxy A52s) and on a motor that has every effect.

Runs the real ShoalTileActions, ShoalSliderHaptics, ShoalHaptics and the haptic part of ShoalTileView.apply on small Android
stand-ins. Which feedback constants a DC motor plays comes from the server's decoded code
(notif_swipe_tick/test/HapticFeedbackVibrationProvider.smali), run in that test's interpreter.
"""
from pathlib import Path
import os
import re
import subprocess
import sys
import tempfile

SRC = Path(__file__).resolve().parents[2]
SWIPE = SRC.parents[1] / "notif_swipe_tick" / "test"
sys.path.insert(0, str(SWIPE))
import swipe  # noqa: E402

PKG = "com.android.systemui.samsung.quicksetting.shoal"
MAIN = SRC / PKG.replace(".", "/")
server = (SWIPE / "HapticFeedbackVibrationProvider.smali").read_text()


def played(constant):
    """The vibration index a DC motor gets for performHapticFeedback(constant), or None."""
    return swipe.execute(server, "getVibrationForHapticFeedback(I)", [constant],
                         lambda sig, v: v[0], lambda field: 1)


audible = {c: played(c) for c in list(range(0, 40)) + [10001, 50025, 50056, 50132]}
audible = {c: i for c, i in audible.items() if i}      # 0 is null: no effect
assert audible == {0: 100, 50132: 100}, audible

view = (MAIN / "ShoalTileView.java").read_text()
block = re.findall(r"^            if \(h != ShoalSteps\.HAPTIC_NONE && ShoalHaptics\.tileHaptics\(getContext\(\)\)\) \{\n.*?^            \}\n",
                   view, re.M | re.S)
assert len(block) == 1, len(block)

fakes = {
    "android/os/SystemClock.java": "package android.os; public class SystemClock { public static long now;"
                                   " public static long elapsedRealtime(){return now;} public static long uptimeMillis(){return now;} }",
    "android/util/Log.java": "package android.util; public class Log {"
                             " public static int w(String t,String m,Throwable e){throw new AssertionError(m,e);}"
                             " public static int e(String t,String m,Throwable e){throw new AssertionError(m,e);}"
                             " public static int e(String t,String m){throw new AssertionError(m);}"
                             " public static int d(String t,String m){return 0;} }",
    "android/os/VibrationAttributes.java": "package android.os; public class VibrationAttributes { public static final int USAGE_TOUCH=18;"
                                           " public static VibrationAttributes createForUsage(int u){return new VibrationAttributes();} }",
    "android/os/VibrationEffect.java": """package android.os; public class VibrationEffect { public int primitive;
 public static Composition startComposition(){return new Composition();}
 public static class Composition { public static final int PRIMITIVE_TICK=7, PRIMITIVE_LOW_TICK=8; int p;
  public Composition addPrimitive(int p,float s){this.p=p;return this;}
  public VibrationEffect compose(){VibrationEffect e=new VibrationEffect();e.primitive=p;return e;} } }""",
    "android/os/Vibrator.java": """package android.os; public class Vibrator { public static int type; public static boolean primitives;
 public int semGetSupportedVibrationType(){return type;}
 public boolean areAllPrimitivesSupported(int... p){return primitives;}
 public int[] getPrimitiveDurations(int... p){return new int[]{12};}
 public void vibrate(VibrationEffect e,VibrationAttributes a){android.view.View.log.add("p"+e.primitive+"@"+SystemClock.now);} }""",
    "android/content/ContentResolver.java": "package android.content; public class ContentResolver {}",
    "android/content/Context.java": """package android.content; public class Context { public static final String VIBRATOR_SERVICE="vibrator";
 public ContentResolver getContentResolver(){return new ContentResolver();}
 public Object getSystemService(String n){return new android.os.Vibrator();}
 public <T> T getSystemService(Class<T> c){return c.cast(new android.os.Vibrator());} }""",
    "android/provider/Settings.java": """package android.provider; public class Settings { public static class System {
 public static java.util.Map<String,Integer> values=new java.util.HashMap<>();
 public static int getInt(android.content.ContentResolver r,String k,int d){return values.getOrDefault(k,d);}
 public static int getIntForUser(android.content.ContentResolver r,String k,int d,int u){return values.getOrDefault(k,d);} } }""",
    "android/app/ActivityManager.java": "package android.app; public class ActivityManager { public static int getCurrentUser(){return 0;} }",
    "android/view/HapticFeedbackConstants.java": """package android.view; public class HapticFeedbackConstants {
 public static final int LONG_PRESS=0, TOGGLE_ON=21, TOGGLE_OFF=22, SEGMENT_TICK=26, SEGMENT_FREQUENT_TICK=27;
 public static int semGetVibrationIndex(int i){return 50000+i;} }""",
    "android/view/View.java": """package android.view; public class View {
 public static java.util.List<String> log=new java.util.ArrayList<>();
 public android.content.Context getContext(){return new android.content.Context();}
 public boolean performHapticFeedback(int c){log.add("h"+c+"@"+android.os.SystemClock.now);return true;} }""",
    PKG.replace(".", "/") + "/DcReplay.java": "package " + PKG + """;
import android.os.SystemClock;
import android.os.Vibrator;
import android.provider.Settings;
import android.view.HapticFeedbackConstants;
import android.view.View;
import java.util.*;

public class DcReplay {
    static class Tile extends View {
        void changed(int h) {
""" + block[0] + """
        }
    }
    static List<String> take() { List<String> l = new ArrayList<>(View.log); View.log.clear(); return l; }
    static void eq(Object got, Object want, String what) {
        if (!got.equals(want)) { failures++; System.err.println("FAIL " + what + ": got " + got + ", want " + want); }
    }
    static void ok(boolean good, String what) { if (!good) { failures++; System.err.println("FAIL " + what); } }
    static int failures;

    /** The taps a DC motor plays out of what was asked for: their times. */
    static List<Long> taps(List<String> asked) {
        List<Long> t = new ArrayList<>();
        for (String s : asked) {
            ok(!s.startsWith("p"), "no primitive on this motor");
            if (s.startsWith("h0@")) t.add(Long.parseLong(s.substring(3)));
            else ok(false, "the server drops " + s);
        }
        return t;
    }

    static void drag(ShoalSliderHaptics s, float from, float to, long ms) {
        long begin = SystemClock.now;
        for (long at = 0; at <= ms; at += 8) {
            SystemClock.now = begin + at;
            s.onProgress(from + (to - from) * at / ms, 1f);
        }
    }

    public static void main(String[] args) {
        boolean dc = args[0].equals("dc");
        Vibrator.type = dc ? 1 : 5;
        Vibrator.primitives = args[0].equals("primitives");
        SystemClock.now = 100000L;
        Tile tile = new Tile();
        ShoalSliderHaptics slider = new ShoalSliderHaptics(new View());
        tile.changed(ShoalSteps.HAPTIC_SWITCH_ON);
        tile.changed(ShoalSteps.HAPTIC_SWITCH_OFF);
        tile.changed(ShoalSteps.HAPTIC_NONE);
        if (dc) eq(taps(take()).size(), 2, "one tap for on, one for off");
        else eq(take(), Arrays.asList("h21@100000", "h22@100000"), "other motors: Android's own toggle effects");
        slider.start();
        drag(slider, .1f, .9f, 1600);
        List<String> asked = take();
        if (dc) {
            List<Long> t = taps(asked);
            ok(t.size() >= 4 && t.size() <= 8, "a slow drag ticks a few times: " + t);
            for (int i = 1; i < t.size(); i++) ok(t.get(i) - t.get(i - 1) >= 225, "drag ticks stay apart: " + t);
            SystemClock.now += 1000;
            slider.start();
            drag(slider, .3f, 1f, 400);
            long end = SystemClock.now;
            drag(slider, 1f, 1f, 400);
            t = taps(take());
            ok(!t.isEmpty() && t.get(t.size() - 1) >= end - 8 && t.get(t.size() - 1) <= end, "the end ticks once: " + t + " end " + end);
            slider.start();
            for (int i = 0; i < 40; i++) { SystemClock.now += 8; slider.onProgress(i % 2 == 0 ? 1f : .97f, 1f); }
            t = taps(take());
            for (int i = 1; i < t.size(); i++) ok(t.get(i) - t.get(i - 1) >= 120, "trembling at the end is no buzz: " + t);
        } else {
            String kind = args[0].equals("primitives") ? "p8@" : "h27@";
            ok(asked.size() >= 20, "fine ticks: " + asked.size());
            for (String s : asked) ok(s.startsWith(kind), s);
            slider.onProgress(1f, 1f);
            slider.onProgress(.99f, 1f);
            asked = take();
            eq(asked.size(), 2, "the end and leaving it tick at once");
        }
        Settings.System.values.put("qs_tile_haptic", 0);
        Settings.System.values.put("qs_brightness_slider_haptic", 0);
        SystemClock.now += 5000;
        tile.changed(ShoalSteps.HAPTIC_SWITCH_ON);
        slider.start();
        drag(slider, .1f, 1f, 800);
        eq(take(), Arrays.asList(), "both switches off");
        if (failures != 0) { System.err.println(failures + " failed on " + args[0]); System.exit(1); }
        System.out.println("haptics on " + args[0] + " ok");
    }
}
""",
}

sdk = Path(os.environ.get("ANDROID_HOME", str(Path.home() / "Android/Sdk"))) / "platforms"
android = max(sdk.glob("android-*"), key=lambda p: [int(n) for n in re.findall(r"\d+", p.name)]) / "android.jar"
with tempfile.TemporaryDirectory() as tmp:
    work = Path(tmp)
    stubs, real, out, fake = (work / n for n in ("stubs", "real", "out", "fake"))
    for d in (stubs, real, out):
        d.mkdir()
    for name, body in fakes.items():
        (fake / name).parent.mkdir(parents=True, exist_ok=True)
        (fake / name).write_text(body)
    javac = ["javac", "-nowarn", "-source", "11", "-target", "11"]
    quiet = dict(check=True, stderr=subprocess.PIPE, text=True)
    try:
        subprocess.run(javac + ["-cp", str(android), "-d", str(stubs)] + [str(p) for p in (SRC / "stubs").rglob("*.java")], **quiet)
        # The real classes, as build.sh compiles them.
        subprocess.run(javac + ["-cp", f"{android}:{stubs}", "-d", str(real)] + [str(p) for p in (SRC / "com").rglob("*.java")], **quiet)
        # The stand-ins take android.jar's place when they run.
        subprocess.run(javac + ["-cp", f"{real}:{stubs}:{android}", "-d", str(out)] + [str(fake / n) for n in fakes], **quiet)
    except subprocess.CalledProcessError as e:
        sys.exit(e.stderr)
    bad = [k for k in ("dc", "primitives", "plain")
           if subprocess.run(["java", "-cp", f"{out}:{real}:{stubs}:{android}", PKG + ".DcReplay", k]).returncode]
if bad:
    sys.exit("failed on: " + ", ".join(bad))
