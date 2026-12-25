"""The real SecUserSettings with the reader an app uses (HideDeveloperStatusUtils: its own user's rows): what the owner
chose holds for users made before and after it, at boot and while the phone runs."""
from pathlib import Path
import re
import subprocess
import tempfile

here = Path(__file__).resolve().parent
repo = here.parents[4]
package = 'com.samsung.android.server.util'
hook = (repo / 'unica/mods/settings/smali/system/framework/framework.jar/0004-Introduce-HideDeveloperStatusUtils.patch').read_text()
# the two rows the framework hook reads are the two that are copied
assert hook.count('const-string v0, "sec_ext_hide_dev_list"') == 1 and 'Settings$Secure;->getString(' in hook
assert hook.count('const-string v1, "sec_ext_hide_dev"') == 1 and 'Settings$System;->getInt(' in hook
# Every switch a page writes for all users needs the copy too, or a user made later gets its default. Not sec_ext_hma: only
# system_server reads it, through the contexts of its own services (the owner's row).
copied = set(re.findall(r'\{"(?:secure|system)", "([a-z_]+)"\}',
             (here.parent / 'src' / package.replace('.', '/') / 'SecUserSettings.java').read_text()))
shipped = set(re.findall(r'const-string v\d+, "(sec_ext_[a-z_]+)"', (here.parent / 'SecUserSettings.smali').read_text()))
written = set()
for root in ('unica/mods', 'target/a52sxq/patches'):
    for path in (repo / root).rglob('*.smali'):
        code = path.read_text(errors='replace')
        if 'Lcom/samsung/android/settings/extended/ProfileSwitch;->write(' in code:
            keys = set(re.findall(r'const-string(?:/jumbo)? [vp]\d+, "(sec_ext_[a-z_]+)"\n(?:(?!const-string|\.end method).*\n)*?'
                                  r'.*ProfileSwitch;->write\(', code))
            assert keys, f'{path}: the key it writes for every user was not found'
            written |= keys
assert {'sec_ext_hide_dev', 'sec_ext_hma'} <= written, written
assert copied == shipped, f'SecUserSettings.smali is stale: {copied ^ shipped}'
assert written - {'sec_ext_hma'} <= copied, f'later users miss {written - copied - {"sec_ext_hma"}}'
hma = (repo / 'unica/mods/hma/smali/system/framework/services.jar/0001-Introduce-HideAppListUtils.patch').read_text()
assert hma.count('HideAppListUtils;->shouldHideAppList(Landroid/content/Context;') == 2
for owner in ('pm/ComputerEngine;->mContext:', 'wm/ActivityTaskManagerService;->mContext:'):
    assert re.search(re.escape(owner) + r'Landroid/content/Context;\n(?:(?!invoke).*\n)*\+    invoke-static \{[vp]\d+, [vp]\d+\}, '
                     r'Lcom/samsung/android/core/compat/HideAppListUtils;->shouldHideAppList\(', hma), owner

stubs = {
    'android.content.BroadcastReceiver': 'public void onReceive(Context c, Intent i) {}',
    'android.content.ContentResolver': '',
    'android.content.Intent': '''public String action; public int user = -1;
        public int getIntExtra(String k, int d) { return k.equals("android.intent.extra.user_handle") ? user : d; }''',
    'android.content.IntentFilter': 'public String action; public IntentFilter(String a) { action = a; }',
    'android.content.Context': '''public static final int RECEIVER_NOT_EXPORTED = 4;
        public BroadcastReceiver receiver; public String action; public boolean refuse; public int receivers;
        public ContentResolver getContentResolver() { return new ContentResolver(); }
        public Intent registerReceiver(BroadcastReceiver r, IntentFilter f, String p, android.os.Handler h, int flags) {
            if (refuse) throw new IllegalStateException();
            receivers++; receiver = r; action = f.action; return null; }''',
    'android.os.Handler': '''public java.util.List<Runnable> queue = new java.util.ArrayList<>();
        public boolean post(Runnable r) { return queue.add(r); }''',
    'android.util.Slog': 'public static int warnings; public static int w(String t, String m, Throwable e) { return ++warnings; }',
    'com.android.internal.os.BackgroundThread': '''public static android.os.Handler h = new android.os.Handler();
        public static android.os.Handler getHandler() { return h; }''',
    package + '.SecFirstBootDefaults': '''
        static java.util.Map<String, String> db = new java.util.TreeMap<>();
        static int[] users = {0}; static int fail = -1, writes; static Runnable onPut;
        static int[] userIds() { return users; }
        static String get(android.content.ContentResolver r, String t, String k, int u) {
            if (u == fail) throw new IllegalStateException(); return db.get(u + t + k); }
        static void put(android.content.ContentResolver r, String t, String k, String v, int u) {
            writes++; db.put(u + t + k, v); if (onPut != null) { Runnable o = onPut; onPut = null; o.run(); } }''',
}
test = """package PKG;
import android.content.*; import com.android.internal.os.BackgroundThread; import java.util.*;
public class UsersTest {
    static final String LIST = "securesec_ext_hide_dev_list", ON = "systemsec_ext_hide_dev", CORNERS = "systemsec_ext_lock_shortcut_corners";
    static Map<String, String> db; static Context c; static int checks;
    static void check(boolean ok, String what) { if (!ok) throw new AssertionError(what + " " + db); checks++; }
    /** A new boot is a new system_server. */
    static void newProcess() throws Exception {
        BackgroundThread.h.queue.clear();
        try {
            java.lang.reflect.Field f = SecUserSettings.class.getDeclaredField("sStarted");
            f.setAccessible(true); f.setBoolean(null, false);
        } catch (NoSuchFieldException e) { } // no guard: the counts below tell
    }
    static void boot(int... users) throws Exception {
        db = SecFirstBootDefaults.db; SecFirstBootDefaults.users = users; SecFirstBootDefaults.writes = 0;
        c = new Context(); newProcess(); SecUserSettings.start(c);
        check("android.intent.action.USER_ADDED".equals(c.action), "not listening");
        for (Runnable r : BackgroundThread.h.queue) r.run();
    }
    static void add(int user) { Intent i = new Intent(); i.user = user; c.receiver.onReceive(c, i); }
    static void seen(int user, String list, String on) {
        check(Objects.equals(list, db.get(user + LIST)) && Objects.equals(on, db.get(user + ON)), "user " + user);
    }
    public static void main(String[] a) throws Exception {
        boot(0, 10); add(150);
        check(db.isEmpty() && SecFirstBootDefaults.writes == 0, "wrote for a choice never made");
        db.put("0" + LIST, "bank.app"); db.put("0" + ON, "1");
        add(11); seen(11, "bank.app", "1"); add(150); seen(150, "bank.app", "1");
        boot(0, 10, 11, 150); seen(10, "bank.app", "1");
        check(SecFirstBootDefaults.writes == 2, "users in line were written again");
        db.put("0" + LIST, ""); db.put("0" + ON, "0"); // emptied and switched off by the owner
        add(12); seen(12, "", "0"); seen(0, "", "0");
        SecFirstBootDefaults.onPut = () -> db.put("0" + LIST, "newer.app"); // the page saves meanwhile
        add(13); seen(13, "newer.app", "0");
        SecFirstBootDefaults.fail = 10; boot(0, 10, 14); seen(14, "newer.app", "0"); SecFirstBootDefaults.fail = -1;
        add(-1); add(0); seen(0, "newer.app", "0");
        check(db.get("14" + CORNERS) == null, "wrote corners for a choice never made");
        db.put("0" + CORNERS, "0"); // Samsung's place, chosen by the owner for the whole phone
        add(15); check("0".equals(db.get("15" + CORNERS)), "a later user gets the shortcuts near the corners again");
        boot(0, 10, 15); check("0".equals(db.get("10" + CORNERS)), "corners of an earlier user");
        newProcess(); c = new Context(); c.refuse = true; SecUserSettings.start(c); // boot goes on
        check(c.receivers == 0 && BackgroundThread.h.queue.isEmpty(), "refused registration");
        c.refuse = false; SecUserSettings.start(c); // finishBooting again
        check(c.receivers == 1 && BackgroundThread.h.queue.size() == 1, "a refused registration was not tried again");
        newProcess(); c = new Context(); SecUserSettings.start(c); SecUserSettings.start(c);
        check(c.receivers == 1 && BackgroundThread.h.queue.size() == 1, "finishBooting twice: " + c.receivers
                + " receivers, " + BackgroundThread.h.queue.size() + " passes");
        System.out.println("later users get the owner's phone-wide choices: " + checks + " checks");
    }
}
""".replace('PKG', package)
with tempfile.TemporaryDirectory() as t:
    root = Path(t)
    for name, body in stubs.items():
        pkg, cls = name.rsplit('.', 1)
        (root / (cls + '.java')).write_text(f'package {pkg}; public class {cls} {{ {body} }}')
    (root / 'UsersTest.java').write_text(test)
    src = here.parent / 'src' / package.replace('.', '/') / 'SecUserSettings.java'
    subprocess.run(['javac', '-nowarn', '-d', root, *root.glob('*.java'), src], check=True)
    subprocess.run(['java', '-cp', root, package + '.UsersTest'], check=True)
