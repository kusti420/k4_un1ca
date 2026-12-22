#!/usr/bin/env python3
"""Replay foreground haptic preferences against a retained system-user panel."""
from pathlib import Path
import subprocess
import sys
import tempfile

src = Path(sys.argv[1]) if len(sys.argv) > 1 else Path(__file__).resolve().parents[2]
pkg = 'com.android.systemui.samsung.quicksetting.shoal'
production = src / pkg.replace('.', '/') / 'ShoalHaptics.java'
sources = {
    'Context.java': """
package android.content;
public class Context {
    private final ContentResolver resolver = new ContentResolver();
    public ContentResolver getContentResolver() { return resolver; }
}
""",
    'ContentResolver.java': """
package android.content;
public class ContentResolver { public int getUserId() { return 0; } }
""",
    'Settings.java': """
package android.provider;
import android.content.ContentResolver;
public class Settings {
    public static class System {
        public static Integer[][] values = new Integer[11][2];
        public static int getInt(ContentResolver resolver, String key, int fallback) {
            return getIntForUser(resolver, key, fallback, resolver.getUserId());
        }
        public static int getIntForUser(ContentResolver resolver, String key, int fallback, int user) {
            int index;
            if ("qs_tile_haptic".equals(key)) index = 0;
            else if ("qs_brightness_slider_haptic".equals(key)) index = 1;
            else throw new AssertionError(key);
            Integer value = values[user][index];
            return value == null ? fallback : value;
        }
    }
}
""",
    'ActivityManager.java': """
package android.app;
public class ActivityManager {
    public static int user;
    public static int getCurrentUser() { return user; }
}
""",
    'Replay.java': 'package ' + pkg + ';\n' + """
import android.app.ActivityManager;
import android.content.Context;
import android.provider.Settings;

public class Replay {
    static final Context panel = new Context();
    static int checks, failures;
    static void check(int user, boolean tile, boolean slider) {
        ActivityManager.user = user;
        boolean[] got = {ShoalHaptics.tileHaptics(panel), ShoalHaptics.sliderHaptics(panel)};
        for (int i = 0; i < 2; i++) {
            checks++;
            if (got[i] != (i == 0 ? tile : slider)) {
                failures++;
                System.err.println("check " + checks + " user " + user
                    + (i == 0 ? " tile" : " slider") + " got " + got[i]);
            }
        }
    }
    public static void main(String[] args) {
        Integer[][] prefs = Settings.System.values;
        for (int tile = 0; tile <= 1; tile++) {
            for (int slider = 0; slider <= 1; slider++) {
                prefs[0] = new Integer[]{tile, slider};
                prefs[10] = new Integer[]{1 - tile, 1 - slider};
                check(0, tile == 1, slider == 1);
                check(10, tile == 0, slider == 0);
                check(0, tile == 1, slider == 1);
            }
        }
        prefs[0] = new Integer[]{0, 0};
        prefs[10] = new Integer[]{null, null};
        check(10, true, true);
        prefs[10] = new Integer[]{-1, 2};
        check(10, true, true);
        check(-1, false, false);
        check(0, false, false);
        if (failures != 0) throw new AssertionError(failures + "/" + checks + " wrong");
        System.out.println("Haptics foreground preference checks " + checks);
    }
}
""",
}

with tempfile.TemporaryDirectory() as work:
    for name, body in sources.items():
        (Path(work) / name).write_text(body)
    subprocess.run(['javac', '-d', work, str(production.resolve()), *sources], cwd=work, check=True)
    subprocess.run(['java', '-cp', work, pkg + '.Replay'], cwd=work, check=True)
