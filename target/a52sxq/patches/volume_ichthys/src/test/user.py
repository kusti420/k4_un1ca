"""Replay the panel's real preference expressions with an owner SystemUI and switching foreground."""
from pathlib import Path
import re
import subprocess
import tempfile

source = Path(__file__).resolve().parents[1] / 'com/android/systemui/volume/oneui'
visibility = (source / 'VolumeDialogVisibilityInteractor.java').read_text()
binder = (source / 'VolumeDialogSliderViewBinder.java').read_text()
slider = (source / 'OneUiVolumeSlider.java').read_text()
helper = source / 'VolumeUserSettings.java'
timeout = re.search(r'int setting = (.*);', visibility)[1]
declarations = '\n'.join(re.findall(
    r'static final (?:String VOLUME_DIALOG_\w+|int DEFAULT_TIMEOUT_MS) = .*?;', visibility + binder))
if helper.exists():
    assert 'beginLevelDrag(g);' in slider.split('private void onDrag(Gesture g,')[1]
    begin = re.search(r'g.hapticUser = (.*);', slider)[1]
    guard = re.search(r'if \((.*hapticUser.*)\) \{\s+performHapticFeedback', slider)[1]
    begin = begin.replace('getContext().getContentResolver()', 'resolver')
    guard = guard.replace('g.hapticUser', 'atStart')
else:
    old = re.search(r'boolean hapticFeedbackEnabled = ([^;]+);', binder)[1]
    begin = old.replace('slider.getContext().getContentResolver()', 'resolver') + ' ? 0 : -1'
    guard = 'atStart >= 0'

files = {
    'ActivityManager': '''package android.app;
public class ActivityManager {
    public static int user;
    public static int getCurrentUser() {
        if (user == -2) throw new IllegalStateException();
        return user;
    }
}''',
    'Process': 'package android.os; public class Process { public static int myUid() { return 1000; } }',
    'Bundle': '''package android.os;
public class Bundle {
    public int user = -1;
    public Object value;
    public boolean present;
    public boolean containsKey(String k) { return k.equals("value") && present; }
    public Object get(String k) { if (!k.equals("value")) throw new AssertionError(k); return value; }
    public void putInt(String k, int v) { if ("_user".equals(k)) user = v; }
    public String getString(String k) { if (!k.equals("value")) throw new AssertionError(k); return value instanceof String ? (String) value : null; }
}''',
    'Settings': '''package android.provider;
public class Settings {
    public static class Secure {
        public static final Object CONTENT_URI = new Object();
        public static int getInt(android.content.ContentResolver r, String key, int fallback) {
            // Secure.getInt cannot distinguish failed call/query from an absent setting.
            if (r.missing || r.truncated || r.wrongType || r.cacheMiss) return fallback;
            try { return Integer.parseInt(r.read(0, key)); }
            catch (NumberFormatException ignored) { return fallback; }
        }
    }
}''',
    'ContentResolver': '''package android.content;
import android.os.Bundle;
import android.app.ActivityManager;
import android.provider.Settings;
public class ContentResolver {
    public boolean swap, deny, invert, missing, truncated, wrongType, cacheMiss, unset, malformed;
    public int calls;
    public String read(int user, String key) {
        if (swap) ActivityManager.user = 11;
        if (deny) throw new SecurityException();
        if (user == 11 || unset) return null;
        if (malformed) return "invalid";
        if (user != 0 && user != 10) throw new AssertionError(user);
        switch (key) {
        case "volume_dialog_haptic_feedback": return ((user == 0) ^ invert) ? "1" : "0";
        case "volume_dialog_dismiss_timeout": return user == 0 ? "3200" : "7800";
        default: throw new AssertionError(key);
        }
    }
    public Bundle call(Object uri, String method, String key, Bundle args) {
        if (uri != Settings.Secure.CONTENT_URI || !method.equals("GET_secure")) throw new AssertionError(method);
        calls++;
        if (args.user != ActivityManager.user) throw new AssertionError("foreign user");
        if (missing) return null;
        Bundle result = new Bundle();
        if (truncated) return result;
        result.present = true;
        result.value = wrongType ? Integer.valueOf(1) : read(args.user, key);
        return result;
    }
}''',
    'Probe': '''package com.android.systemui.volume.oneui;
import android.app.ActivityManager;
import android.content.ContentResolver;
import android.provider.Settings;
class Probe {
    static ContentResolver resolver = new ContentResolver();
    DECLARATIONS
    static int timeout() { return TIMEOUT_EXPR; }
    static int start() { return START_EXPR; }
    static boolean tick(int atStart) { return GUARD_EXPR; }
    static int failures;
    static void check(int user, int ms, boolean haptic) {
        ActivityManager.user = user;
        int actual = timeout();
        ActivityManager.user = user;
        boolean tick = tick(start());
        if (ms != actual || haptic != tick) {
            System.err.println("user " + user + " expected " + ms + "/" + haptic + " got " + actual + "/" + tick);
            failures++;
        }
    }
    public static void main(String[] args) {
        check(0, 3200, true);
        int ongoing = start();
        if (resolver.calls != 0) throw new AssertionError("owner lost framework cache");
        check(10, 7800, false);
        if (tick(ongoing)) { System.err.println("previous user tick"); failures++; }
        resolver.invert = true;
        check(10, 7800, true);
        check(0, 3200, false);
        check(11, 3000, true);
        check(-1, 3000, false);
        check(-2, 3000, false);
        resolver.swap = true;
        check(10, 3000, false);
        resolver.swap = false;
        resolver.missing = true;
        check(10, 3000, false);
        resolver.missing = false;
        resolver.deny = true;
        check(10, 3000, false);
        resolver.deny = false;
        check(10, 7800, true);
        for (int user : new int[]{0,10}) {
            resolver.invert = user == 0;
            check(user, user == 0 ? 3200 : 7800, false);
            resolver.missing = true;
            check(user, 3000, false);
            resolver.missing = false;
            resolver.truncated = true;
            check(user, 3000, false);
            resolver.truncated = false;
            resolver.wrongType = true;
            check(user, 3000, false);
            resolver.wrongType = false;
            resolver.malformed = true;
            check(user, 3000, false);
            resolver.malformed = false;
            resolver.deny = true;
            check(user, 3000, false);
            resolver.deny = false;
            resolver.unset = true;
            check(user, 3000, true);
            int gesture = start();
            int calls = resolver.calls;
            for (int i = 0; i < 100; i++) if (!tick(gesture)) throw new AssertionError("lost tick");
            if (calls != resolver.calls) throw new AssertionError("read per tick");
            resolver.unset = false;
            check(user, user == 0 ? 3200 : 7800, false);
        }
        resolver.invert = true;
        resolver.cacheMiss = true;
        check(0, 3000, false);
        resolver.cacheMiss = false;
        resolver.invert = false;
        check(0, 3200, true);
        if (failures != 0) throw new AssertionError(failures);
        System.err.println("Volume user switch, tick, defaults and recovery passed");
    }
}'''.replace('DECLARATIONS', declarations).replace('TIMEOUT_EXPR', timeout)
    .replace('START_EXPR', begin).replace('GUARD_EXPR', guard)
}
if helper.exists():
    files['VolumeUserSettings'] = helper.read_text()
with tempfile.TemporaryDirectory() as tmp:
    for name, body in files.items():
        (Path(tmp) / (name + '.java')).write_text(body)
    subprocess.run(['javac', '--release', '11', '-d', tmp, *Path(tmp).glob('*.java')], check=True)
    subprocess.run(['java', '-cp', tmp, 'com.android.systemui.volume.oneui.Probe'], check=True)

generated = Path(__file__).resolve().parents[2] / 'smali/com/android/systemui/volume/oneui/VolumeUserSettings.smali'
code = generated.read_text()
assert 'Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z' in code
assert 'Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;' in code
assert '-0x80000000' in code
