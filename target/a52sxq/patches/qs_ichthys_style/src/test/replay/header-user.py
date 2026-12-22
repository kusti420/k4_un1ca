"""Replay the clock formatter and tracker callback against a system-owned root."""
from pathlib import Path
import re
import subprocess
import tempfile

src = Path(__file__).resolve().parents[2]
pkg = Path("com/android/systemui/samsung/quicksetting/shoal")
java = (src / pkg / "ShoalHeader.java").read_text()
reset = re.search(r"    private void resetFormats\(\) \{.*?\n    }", java, re.S)[0]
callback = re.search(r"    private final UserTracker.Callback clockUserChanged = .*?\n    };", java, re.S)
program = """
package com.android.systemui.samsung.quicksetting.shoal;
import java.text.SimpleDateFormat;
import java.util.*;
class ShoalHeader {
    static class Context { boolean use24; }
    static class UserTracker {
        interface Callback { void onUserChanged(int id, Context context); }
        Context foreground = new Context();
        Context getUserContext() { return foreground; }
    }
    static class DateFormat {
        static boolean is24HourFormat(Context c) { return c.use24; }
        static String getBestDateTimePattern(Locale l, String skeleton) {
            switch(skeleton) {
                case "Hm": return "HH:mm";
                case "hm": return "h:mm a";
                case "Hms": return "HH:mm:ss";
                case "hms": return "h:mm:ss a";
                case "ms": return "mm:ss";
                default: return "EEE, d MMMM";
            }
        }
    }
    static final String DATE_PATTERN = "EEE, d MMMM";
    final UserTracker clockUsers = new UserTracker();
    final Context root = new Context();
    Context getContext() { return root; }
    boolean attached = true, secondsUse24;
    Locale secondsLocale;
    String[] secondLabels;
    ShoalHeaderTime clock;
    boolean isAttachedToWindow() { return attached; }
    void guarded(String label, Runnable task) { task.run(); }
    void requestLayout() {}
    void invalidate() {}
""" + reset + "\n" + (callback[0] if callback else "UserTracker.Callback clockUserChanged = (id, context) -> {};") + """
    void check(String step) {
        clock.update(54307000L);
        String expected = clockUsers.foreground.use24 ? "15:05" : "3:05";
        if (!expected.equals(clock.time) || !":07".equals(clock.seconds))
            throw new AssertionError(step+" expected "+expected+" got "+clock.time+clock.seconds);
    }
    public static void main(String[] args) {
        Locale.setDefault(Locale.US);
        TimeZone.setDefault(TimeZone.getTimeZone("UTC"));
        for (boolean owner : new boolean[]{true,false})
        for (boolean guest : new boolean[]{true,false}) {
            ShoalHeader h = new ShoalHeader();
            h.root.use24 = owner;
            h.clockUsers.foreground.use24 = guest;
            h.resetFormats();
            h.check("attach");
            h.clockUsers.foreground = h.root;
            h.clockUserChanged.onUserChanged(0, h.root);
            h.check("switch");
            h.attached = false;
            ShoalHeaderTime previous = h.clock;
            h.clockUsers.foreground = new Context();
            h.clockUsers.foreground.use24 = guest;
            h.clockUserChanged.onUserChanged(10, h.clockUsers.foreground);
            if (previous != h.clock) throw new AssertionError("detached");
            h.attached = true;
            h.resetFormats();
            h.check("reveal");
        }
    }
}
"""
with tempfile.TemporaryDirectory() as work:
    source = Path(work) / "ShoalHeader.java"
    source.write_text(program)
    subprocess.run(["javac", "-d", work, source, src/pkg/"ShoalClockFormat.java",
                    src/pkg/"ShoalHeaderTime.java"], check=True)
    subprocess.run(["java", "-cp", work, "com.android.systemui.samsung.quicksetting.shoal.ShoalHeader"], check=True)
assert "new ShoalHeader(context, panel, false)" in java and "new ShoalHeader(context, panel, true)" in java
for method, call in (("onAttachedToWindow", "addCallback"), ("onDetachedFromWindow", "removeCallback"),
                     ("onVisibilityAggregated", "resetFormats")):
    body = re.search(r"void " + method + r"\(.*?\n    }", java, re.S)[0]
    assert call + "(" in body, method
smali = (src.parent/"smali"/pkg/"ShoalHeader.smali").read_text()
for method in ("getUserContext", "addCallback", "removeCallback"):
    assert "UserTrackerImpl;->" + method + "(" in smali, method
print("PASS both header constructors, foreground formats, visible switch, detached callback and reveal")
