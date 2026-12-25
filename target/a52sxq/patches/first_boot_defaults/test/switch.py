"""The real SecHmaSwitch: what the package filter is told about the Hide My Applist switch, from boot on."""
from pathlib import Path
import subprocess
import tempfile

here = Path(__file__).resolve().parent
package = 'com.samsung.android.server.util'
stubs = {
    'android.net.Uri': 'public String key;',
    'android.database.ContentObserver': '''public final android.os.Handler h;
        public ContentObserver(android.os.Handler h) { this.h = h; } public void onChange(boolean self) {}''',
    'android.content.ContentResolver': '''public Integer value; public boolean refuse, fail; public int observers;
        android.database.ContentObserver o;
        public void registerContentObserver(android.net.Uri u, boolean d, android.database.ContentObserver o) {
            if (refuse) throw new SecurityException();
            if (d || !u.key.equals("sec_ext_hma")) throw new AssertionError(u.key);
            observers++; this.o = o; }
        public void set(Integer v) { value = v; if (o != null) o.h.post(() -> o.onChange(false)); }''',
    'android.content.Context': '''public ContentResolver r = new ContentResolver();
        public ContentResolver getContentResolver() { return r; }''',
    'android.os.Handler': '''public java.util.List<Runnable> queue = new java.util.ArrayList<>();
        public boolean post(Runnable r) { return queue.add(r); }
        public void drain() { while (!queue.isEmpty()) queue.remove(0).run(); }''',
    'android.provider.Settings': '''public static class System {
        public static android.net.Uri getUriFor(String k) { android.net.Uri u = new android.net.Uri(); u.key = k; return u; }
        public static int getInt(android.content.ContentResolver r, String k, int d) {
            if (r.fail) throw new IllegalStateException(); return r.value == null ? d : r.value; } }''',
    'android.util.Slog': 'public static int w(String t, String m, Throwable e) { return 0; }',
    'com.android.internal.os.BackgroundThread': '''public static android.os.Handler h = new android.os.Handler();
        public static android.os.Handler getHandler() { return h; }''',
    'com.samsung.android.core.compat.HideAppListUtils': '''public static int now = -1; public static boolean absent;
        public static void setSwitch(int v) { if (absent) throw new NoSuchMethodError(); now = v; }''',
}
test = """package PKG;
import android.content.*; import android.os.Handler; import com.android.internal.os.BackgroundThread;
import com.samsung.android.core.compat.HideAppListUtils;
public class SwitchTest {
    static Handler bg = BackgroundThread.h; static int checks;
    static void check(boolean ok, String what) { if (!ok) throw new AssertionError(what); checks++; }
    static Context boot(Integer stored) throws Exception {
        java.lang.reflect.Field f = SecHmaSwitch.class.getDeclaredField("sStarted");
        f.setAccessible(true); f.setBoolean(null, false);
        bg.queue.clear(); HideAppListUtils.now = -1; HideAppListUtils.absent = false;
        Context c = new Context(); c.r.value = stored; return c;
    }
    static void is(int want, String what) { bg.drain(); check(HideAppListUtils.now == want, what + ": " + HideAppListUtils.now); }
    public static void main(String[] a) throws Exception {
        Integer[] stored = {null, 1, 0, 7}; int[] want = {1, 1, 0, 0};
        for (int i = 0; i < stored.length; i++) {
            Context c = boot(stored[i]); SecHmaSwitch.start(c);
            check(HideAppListUtils.now == -1, "read on the boot thread");
            is(want[i], "stored " + stored[i]);
        }
        Context c = boot(1); SecHmaSwitch.start(c); c.r.set(0); is(0, "changed before the first read");
        c.r.set(1); is(1, "on"); c.r.set(null); is(1, "row deleted"); c.r.set(0); is(0, "off");
        SecHmaSwitch.start(c); check(c.r.observers == 1, "finishBooting twice");
        c.r.fail = true; c.r.set(1); is(-1, "an unreadable switch must go back to the direct read");
        c.r.fail = false; c.r.set(1); is(1, "readable again");
        c = boot(1); c.r.refuse = true; SecHmaSwitch.start(c); is(-1, "not followed: direct read");
        c.r.refuse = false; SecHmaSwitch.start(c); is(1, "registration tried again");
        c = boot(1); HideAppListUtils.absent = true; SecHmaSwitch.start(c); is(-1, "build without the mod");
        System.out.println("the package filter's switch follows the setting: " + checks + " checks");
    }
}
""".replace('PKG', package)
with tempfile.TemporaryDirectory() as t:
    root = Path(t)
    for name, body in stubs.items():
        pkg, cls = name.rsplit('.', 1)
        (root / (cls + '.java')).write_text(f'package {pkg}; public class {cls} {{ {body} }}')
    (root / 'SwitchTest.java').write_text(test)
    src = here.parent / 'src' / package.replace('.', '/') / 'SecHmaSwitch.java'
    subprocess.run(['javac', '-nowarn', '-d', root, *root.glob('*.java'), src], check=True)
    subprocess.run(['java', '-cp', root, package + '.SwitchTest'], check=True)
