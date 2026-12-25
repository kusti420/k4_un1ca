"""The real SecHmaHome against a role service with its own lock and thread: the filter's home app equals the role
service's answer once events are delivered, for every user, and the filter never waits. Usage: home.py <unica/mods/hma>"""
from pathlib import Path
import subprocess
import sys
import tempfile

mod = Path(sys.argv[1]).resolve()
package = 'com.samsung.android.server.util'
stubs = {
    'android.os.UserHandle': '''public final int id; UserHandle(int i) { id = i; } public static final UserHandle ALL = new UserHandle(-1);
        public static UserHandle of(int i) { return new UserHandle(i); } public int getIdentifier() { return id; }''',
    'android.os.Binder': '''public static int cleared; public static long clearCallingIdentity() { return ++cleared; }
        public static void restoreCallingIdentity(long t) { cleared--; }''',
    'android.os.Handler': '',
    'android.util.Slog': 'public static int lines; public static int w(String t, String m, Throwable e) { lines++; return 0; }',
    'com.android.internal.os.BackgroundThread': 'public static android.os.Handler getHandler() { return new android.os.Handler(); }',
    'android.content.IntentFilter': 'public final String action; public IntentFilter(String a) { action = a; }',
    'android.content.Intent': '''final int user; public Intent(int u) { user = u; }
        public int getIntExtra(String k, int d) { return k.equals("android.intent.extra.user_handle") ? user : d; }''',
    'android.content.BroadcastReceiver': 'public void onReceive(Context c, Intent i) {}',
    'android.content.Context': '''public static final int RECEIVER_NOT_EXPORTED = 4; public BroadcastReceiver removed; public int receivers;
        public android.app.role.RoleManager roles = new android.app.role.RoleManager();
        public <T> T getSystemService(Class<T> c) { return c.cast(roles); }
        public Intent registerReceiver(BroadcastReceiver r, IntentFilter f, String p, android.os.Handler h, int flags) {
            if (!f.action.equals("android.intent.action.USER_REMOVED")) throw new AssertionError(f.action);
            receivers++; removed = r; return null; }''',
    # The role service: events wait in a queue (its ForegroundThread) until drained.
    'android.app.role.RoleManager': '''public boolean refuse, fail; public int listeners, reads;
        final java.util.Map<Integer, java.util.List<String>> holders = new java.util.HashMap<>();
        final java.util.ArrayDeque<Runnable> queue = new java.util.ArrayDeque<>();
        OnRoleHoldersChangedListener listener; java.util.concurrent.Executor executor;
        public java.util.List<String> getRoleHoldersAsUser(String role, android.os.UserHandle u) {
            if (!role.equals("android.app.role.HOME")) throw new AssertionError(role);
            if (android.os.Binder.cleared < 1) throw new SecurityException("caller's identity");
            reads++; if (fail) throw new IllegalStateException();
            return holders.getOrDefault(u.id, java.util.Collections.emptyList()); }
        public void addOnRoleHoldersChangedListenerAsUser(java.util.concurrent.Executor e, OnRoleHoldersChangedListener l, android.os.UserHandle u) {
            if (u != android.os.UserHandle.ALL) throw new AssertionError("only one user"); if (refuse) throw new IllegalStateException();
            listeners++; executor = e; listener = l; }
        public void set(int user, String home) {
            holders.put(user, home == null ? java.util.Collections.emptyList() : java.util.List.of(home)); event("android.app.role.HOME", user); }
        public void event(String role, int user) { queue.add(() -> { if (listener != null) executor.execute(() -> {
            long t = android.os.Binder.clearCallingIdentity();
            try { listener.onRoleHoldersChanged(role, android.os.UserHandle.of(user)); } finally { android.os.Binder.restoreCallingIdentity(t); } }); }); }
        public void drain() { while (!queue.isEmpty()) queue.remove().run(); }''',
}
test = """package PKG;
import android.content.*; import android.app.role.RoleManager; import java.util.*;
public class HomeTest {
    static int checks; static Context c; static RoleManager r;
    static void check(boolean ok, String what) { if (!ok) throw new AssertionError(what); checks++; }
    static void boot() throws Exception {
        for (String n : new String[] {"sHomes", "sStarted"}) {
            java.lang.reflect.Field f = SecHmaHome.class.getDeclaredField(n); f.setAccessible(true);
            f.set(null, n.equals("sHomes") ? Collections.emptyMap() : (Object) false); }
        c = new Context(); r = c.roles;
    }
    static void is(int user, String want, String what) {
        check(Objects.equals(SecHmaHome.of(user), want), what + ": " + SecHmaHome.of(user) + ", want " + want); }
    /** The role service's answer now, for every user it knows. */
    static void settled(String what, int... users) {
        r.drain(); for (int u : users) { android.os.Binder.cleared++; List<String> h = r.getRoleHoldersAsUser("android.app.role.HOME", android.os.UserHandle.of(u));
            android.os.Binder.cleared--; is(u, h.isEmpty() ? null : h.get(0), what + " user " + u); } }
    public static void main(String[] a) throws Exception {
        boot(); is(0, null, "nothing known"); check(r.reads == 0, "the filter's question reached the role service");
        // first boot: the grant is done and its event is still waiting when the owner's start returns
        r.set(0, "a.home"); SecHmaHome.follow(c, 0); is(0, "a.home", "before the first launcher starts"); settled("first boot", 0);
        r.set(0, "b.home"); is(0, "a.home", "event not delivered yet"); settled("home changed", 0, 10); is(0, "b.home", "two home apps, one holder");
        r.event("android.app.role.SMS", 0); int n = r.reads; r.drain(); check(r.reads == n, "another role was read");
        r.set(0, null); settled("home app removed, no other", 0); r.set(0, "a.home"); settled("fallback", 0);
        // a second user: an event before its start is not taken, its start reads it, the first grant comes as an event
        r.set(10, null); r.drain(); SecHmaHome.follow(c, 10); is(10, null, "new user before the grant"); r.set(10, "a.home");
        r.drain(); is(10, "a.home", "the grant's event, before the user's start goes on"); SecHmaHome.follow(c, 10);
        r.set(10, "b.home"); settled("users apart", 0, 10); is(0, "a.home", "owner untouched");
        SecHmaHome.follow(c, 11); settled("work profile without a home app", 0, 10, 11);
        c.removed.onReceive(c, new Intent(10)); is(10, null, "removed user"); is(0, "a.home", "owner after a removal");
        r.set(10, "late.home"); r.drain(); is(10, null, "a late event brought a removed user back");
        SecHmaHome.follow(c, 10); is(10, "late.home", "the number used again");
        // restarted phone or framework: a known user's home app is there before its services start
        boot(); r.holders().put(0, List.of("a.home")); r.holders().put(10, List.of("b.home"));
        SecHmaHome.follow(c, 0); SecHmaHome.follow(c, 10); is(0, "a.home", "restart, owner"); is(10, "b.home", "restart, second user");
        check(r.listeners == 1 && c.receivers == 1, "registered " + r.listeners + " times");
        // failures hide, and are made good
        boot(); r.set(0, "a.home"); r.refuse = true; SecHmaHome.follow(c, 0); is(0, "a.home", "read without a listener");
        r.set(0, "b.home"); r.drain(); r.refuse = false; SecHmaHome.follow(c, 10); is(0, "b.home", "changes missed before a late start");
        r.fail = true; r.set(0, "a.home"); r.drain(); is(0, null, "an unreadable home app"); r.fail = false; r.set(0, "a.home"); settled("readable again", 0);
        boot(); c.roles = null; SecHmaHome.follow(c, 0); is(0, null, "no role service"); check(android.os.Binder.cleared == 0, "identity");
        // a slow read must not replace a newer answer, and the question must not wait for either
        boot(); r.set(0, "a.home"); SecHmaHome.follow(c, 0);
        Thread holder; synchronized (SecHmaHome.class) { String[] got = new String[1];
            holder = new Thread(() -> got[0] = SecHmaHome.of(0)); holder.start(); holder.join(2000);
            check("a.home".equals(got[0]), "the filter waited for the follower's lock"); }
        System.out.println("the package filter's home app follows the role service: " + checks + " checks");
    }
}
""".replace('PKG', package)
stubs['android.app.role.RoleManager'] += ' public java.util.Map<Integer, java.util.List<String>> holders() { return holders; }'
with tempfile.TemporaryDirectory() as t:
    root = Path(t)
    for name, body in stubs.items():
        pkg, cls = name.rsplit('.', 1)
        (root / (cls + '.java')).write_text(f'package {pkg}; public class {cls} {{ {body} }}')
    (root / 'OnRoleHoldersChangedListener.java').write_text('package android.app.role; public interface OnRoleHoldersChangedListener '
                                                            '{ void onRoleHoldersChanged(String r, android.os.UserHandle u); }')
    (root / 'HomeTest.java').write_text(test)
    src = mod / 'src/services' / package.replace('.', '/') / 'SecHmaHome.java'
    subprocess.run(['javac', '-nowarn', '-d', root, *root.glob('*.java'), src], check=True)
    subprocess.run(['java', '-cp', root, package + '.HomeTest'], check=True)
