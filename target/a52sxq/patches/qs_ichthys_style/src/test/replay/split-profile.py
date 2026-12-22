"""Run the ShoalSplit observer and restore with host Android stand-ins."""
from pathlib import Path
import subprocess as sp
import tempfile

source = Path(__file__).resolve().parents[2] / 'com/android/systemui/samsung/quicksetting/shoal'
def controller(name):
    lines = (source / (name + '.java')).read_text().splitlines()
    return '\n'.join(line for line in lines if not line.startswith(('import android.', 'package ')))

probe = """
import java.util.*;
class Bundle extends HashMap<String,Object> {
    void putInt(String k, int v) { put(k, v); }
}
class ContentResolver {
    Bundle call(Uri uri, String method, String key, Bundle args) {
        if (uri != Settings.Secure.CONTENT_URI || !"GET_secure".equals(method)) throw new AssertionError();
        int id = (Integer) args.get("_user");
        Bundle result = new Bundle();
        if (Settings.Secure.unavailable == 1) return null;
        if (Settings.Secure.unavailable == 2) return result;
        result.put("value", Settings.Secure.unavailable == 3 ? 42 : Settings.Secure.getStringForUser(this,key,id));
        return result;
    }
    ContentObserver observer;
    int user;
    public void registerContentObserver(Uri uri, boolean d, ContentObserver o, int user) {
        this.user = user;
        observer = o;
    }
    public void registerContentObserver(Uri uri, boolean d, ContentObserver o) {
        registerContentObserver(uri, d, o, 0);
    }
    void unregisterContentObserver(ContentObserver o) { observer = null; }
    void change(int id) { if (observer != null && (user == -1 || user == id)) observer.onChange(false); }
}
class ActivityManager {
    public static int getCurrentUser() { return Settings.Secure.user; }
}
class Intent {}
class IntentFilter { IntentFilter(String action) { if (!"android.intent.action.USER_SWITCHED".equals(action)) throw new AssertionError(); } }
abstract class BroadcastReceiver { public abstract void onReceive(Context c, Intent i); }
class Context {
    static final int RECEIVER_NOT_EXPORTED = 4;
    BroadcastReceiver receiver;
    void registerReceiver(BroadcastReceiver r, IntentFilter f, int flags) {
        if (flags != RECEIVER_NOT_EXPORTED) throw new AssertionError();
        receiver = r;
    }
    void switchTo(int user) {
        Settings.Secure.user = user;
        receiver.onReceive(this, new Intent());
        Handler.drain();
    }
    final ContentResolver resolver = new ContentResolver();
    Context getApplicationContext() { return this; }
    ContentResolver getContentResolver() { return resolver; }
}
class Uri {}
class ContentObserver { ContentObserver(Handler handler) {} public void onChange(boolean self) {} }
class Looper { static Looper getMainLooper() { return new Looper(); } }
class Handler {
    static Runnable pending;
    Handler(Looper l) {}
    void removeCallbacks(Runnable r) { if (r == pending) pending = null; }
    void postDelayed(Runnable r, long delay) { pending = r; }
    static void drain() { Runnable r = pending; pending = null; if (r != null) r.run(); }
}
class SystemClock { static long elapsedRealtime() { return 100; } }
class SystemProperties { static String get(String key, String fallback) { return "shoal"; } }
class Log {
    static void w(String tag, String msg, Throwable t) { if (Settings.Secure.unavailable == 0 || !(t instanceof IllegalStateException)) throw new AssertionError(t); }
    static void w(String tag, String msg) { throw new AssertionError(msg); }
    static void i(String tag, String msg) {}
}
class ShoalQs {
    static final String TAG = "Shoal", STYLE_ON = "shoal", PROP_STYLE = "persist.sys.qs_panel_style";
    static Object livePanel = new Object();
}
class ShoalGuard { static boolean forcedOff(ContentResolver cr) { return false; } }
class Settings {
    public static class Secure {
        static Map<Integer, Map<String, String>> data = new HashMap<>();
        static int user;
        static final Uri CONTENT_URI = new Uri();
        static int unavailable;
        static boolean failRestore, failBackup;
        static boolean switchOnRead, loseRestore, loseBackup, replaceOnDelete;
        static int deniedDeletes, lostDeletes;
        static String afterReset;
        static Uri getUriFor(String k) { return new Uri(); }
        static Map<String,String> values(int id) {
            return data.computeIfAbsent(id == -2 ? user : id, i -> new HashMap<>());
        }
        public static String getStringForUser(ContentResolver cr, String key, int id) {
            if (unavailable != 0 && ShoalSplit.SPLIT.equals(key)) return null;
            String result = values(id).get(key);
            if (key.equals(ShoalSplit.SPLIT) && result == null && afterReset != null) {
                if (afterReset.equals("offline")) unavailable = 1;
                else values(id).put(afterReset, "0");
                afterReset = null;
            }
            if (switchOnRead) { user = 10; switchOnRead = false; }
            return result;
        }
        public static boolean putStringForUser(ContentResolver cr, String key, String value, int id) {
            if (failRestore && key.equals(ShoalSplit.SPLIT)) return false;
            if (failBackup && key.equals(ShoalSplit.PREV)) return false;
            if (key.equals(ShoalSplit.SPLIT) && loseRestore) return true;
            if (key.equals(ShoalSplit.PREV)) {
                if (value != null && loseBackup) return true;
                if (value == null) {
                    if (replaceOnDelete) {
                        replaceOnDelete = false;
                        values(id).put(key, "default");
                        return false;
                    }
                    if (deniedDeletes > 0) { deniedDeletes--; return false; }
                    if (lostDeletes > 0) { lostDeletes--; return true; }
                }
            }
            if (value == null) values(id).remove(key); else values(id).put(key, value);
            return true;
        }
        static String getString(ContentResolver cr, String key) { return getStringForUser(cr, key, 0); }
        static boolean putString(ContentResolver cr, String k, String v) { return putStringForUser(cr,k,v,0); }
    }
}
class Probe extends Settings.Secure {
    static final Context context = new Context();
    static final String SPLIT = ShoalSplit.SPLIT, PREV = ShoalSplit.PREV;
    static int errors;
    static void setup() {
        ShoalSplit.stop();
        deniedDeletes = lostDeletes = 0;
        loseRestore = loseBackup = replaceOnDelete = false;
        data.clear(); user = 0; failBackup = false; failRestore = false; switchOnRead = false;
        values(0).put(SPLIT,"0"); values(0).put(PREV,"1");
        values(10).put(SPLIT,"1");
    }
    static void test(String label, boolean ok) {
        System.out.println((ok ? "PASS " : "FAIL ") + label + " " + data);
        if (!ok) errors++;
    }
    public static void main(String[] args) {
        for (int id : new int[]{0, 10}) {
            for (String event : new String[]{"reset", "lost", "offline", PREV, SPLIT}) {
                setup(); user = id;
                values(id).remove(SPLIT); values(id).put(PREV,"1");
                if (event.equals("lost")) lostDeletes = 1;
                else if (!event.equals("reset")) afterReset = event;
                ShoalSplit.restore(context.resolver);
                unavailable = 0;
                boolean clean = event.equals("reset") || event.equals("lost");
                test("reset restore " + id + " " + event,
                     Objects.equals(values(id).get(SPLIT), event.equals(SPLIT) ? "0" : null)
                     && Objects.equals(values(id).get(PREV), clean ? null : event.equals(PREV) ? "0" : "1"));
                if (clean) {
                    values(id).put(SPLIT,"0");
                    ShoalSplit.restore(context.resolver);
                    test("combined after reset " + id + " " + event, "0".equals(values(id).get(SPLIT)));
                }
            }
            for (int fault : new int[]{1, 2, 3}) {
                setup(); user = id;
                values(id).put(SPLIT, "0"); values(id).put(PREV, "0");
                unavailable = fault;
                ShoalSplit.start(context); Handler.drain();
                unavailable = 0;
                test("unavailable read keeps combined backup " + fault, "0".equals(values(id).get(PREV)));
                ShoalSplit.restore(context.resolver);
                test("combined after recovery", "0".equals(values(id).get(SPLIT)) && !values(id).containsKey(PREV));
            }
            setup(); user = id;
            values(id).remove(SPLIT); values(id).put(PREV, "0");
            ShoalSplit.start(context); Handler.drain();
            test("confirmed reset", "default".equals(values(id).get(PREV)) && "0".equals(values(id).get(SPLIT)));
            ShoalSplit.restore(context.resolver);
            test("Samsung default restored", "1".equals(values(id).get(SPLIT)));
        }
        setup();
        ShoalSplit.start(context); Handler.drain();
        values(0).put(SPLIT,"1"); context.resolver.change(0); Handler.drain();
        test("owner together correction", "0".equals(values(0).get(SPLIT)));
        ShoalSplit.restore(context.resolver);
        test("owner restore", "1".equals(values(0).get(SPLIT)) && !values(0).containsKey(PREV));
        setup(); user = 10;
        ShoalSplit.start(context); Handler.drain();
        test("secondary together correction", "0".equals(values(10).get(SPLIT)));
        test("secondary previous split retained", "1".equals(values(10).get(PREV)));
        ShoalSplit.restore(context.resolver);
        test("global crash guard restores owner and secondary", "1".equals(values(0).get(SPLIT))
             && "1".equals(values(10).get(SPLIT)) && !values(0).containsKey(PREV));
        setup(); values(10).put(PREV,"0"); switchOnRead = true;
        ShoalSplit.restore(context.resolver);
        test("switch between restore read and write", "1".equals(values(0).get(SPLIT))
             && !values(0).containsKey(PREV) && "0".equals(values(10).get(PREV)));
        setup(); failRestore = true;
        ShoalSplit.restore(context.resolver);
        test("provider rejects restore, keep owner backup", "1".equals(values(0).get(PREV)));
        failRestore = false;
        ShoalSplit.watchUsers(context, false);
        test("later startup retries rejected restore", "1".equals(values(0).get(SPLIT)) && !values(0).containsKey(PREV));
        setup();
        ShoalSplit.watchUsers(context, true);
        ShoalSplit.start(context); Handler.drain();
        failBackup = true; context.switchTo(10);
        test("failed backup leaves secondary split intact", "1".equals(values(10).get(SPLIT)));
        failBackup = false; context.resolver.change(10); Handler.drain();
        test("external write corrected", "0".equals(values(10).get(SPLIT)) && "1".equals(values(10).get(PREV)));
        context.switchTo(11);
        test("switch without notification", "0".equals(values(11).get(SPLIT)) && "default".equals(values(11).get(PREV)));
        context.switchTo(0);
        ShoalSplit.stop();
        values(0).put(SPLIT, "1"); values(0).remove(PREV); // Settings owner disabled, new process
        ShoalSplit.watchUsers(context, false);
        context.switchTo(10);
        test("return after off restores user 10", "1".equals(values(10).get(SPLIT)) && !values(10).containsKey(PREV)
             && "0".equals(values(11).get(SPLIT)));
        context.switchTo(11);
        test("return after off restores user 11", "1".equals(values(11).get(SPLIT)) && !values(11).containsKey(PREV));
        values(10).put(SPLIT, "0"); context.switchTo(10);
        test("no stale backup after restoration", "0".equals(values(10).get(SPLIT)));
        setup();
        values(10).put(SPLIT, "0");
        ShoalSplit.watchUsers(context, true);
        ShoalSplit.start(context); Handler.drain(); context.switchTo(10);
        test("secondary already together", !values(10).containsKey(PREV));
        values(10).put(SPLIT, "1"); switchOnRead = true;
        user = 0; values(0).put(SPLIT, "1");
        context.resolver.change(0); Handler.drain();
        test("switch between correction read and write", "0".equals(values(0).get(SPLIT))
             && "1".equals(values(10).get(SPLIT)) && !values(10).containsKey(PREV));
        ShoalSplit.stop();
        for (int id : new int[]{0, 10}) {
            for (int lost = 0; lost < 2; lost++) {
                setup(); user = id;
                values(id).put(SPLIT,"0"); values(id).put(PREV,"1");
                deniedDeletes = 1 - lost; lostDeletes = lost;
                ShoalSplit.restore(context.resolver);
                values(id).put(SPLIT,"0"); // Newer Samsung panel choice after successful return.
                ShoalSplit.restore(context.resolver);
                test("later layout preserved " + id + " lost=" + lost,
                     "0".equals(values(id).get(SPLIT)) && !values(id).containsKey(PREV));
            }
        }
        setup(); values(0).put(SPLIT,"1"); values(0).put(PREV,"0");
        ShoalSplit.restore(context.resolver);
        test("later explicit split wins", "1".equals(values(0).get(SPLIT)) && !values(0).containsKey(PREV));
        setup(); loseRestore = true;
        ShoalSplit.restore(context.resolver);
        test("dropped restore keeps backup", "1".equals(values(0).get(PREV)));
        setup(); replaceOnDelete = true;
        ShoalSplit.restore(context.resolver);
        test("new backup preserved", "default".equals(values(0).get(PREV)));
        setup(); deniedDeletes = 99;
        ShoalSplit.restore(context.resolver);
        test("bounded deletion", deniedDeletes == 97 && "1".equals(values(0).get(PREV)));
        setup(); loseBackup = true;
        ShoalSplit.watchUsers(context,true);
        ShoalSplit.start(context); Handler.drain(); context.switchTo(10);
        test("dropped backup leaves secondary split intact", "1".equals(values(10).get(SPLIT)));
        ShoalSplit.stop();
        if (errors != 0) throw new AssertionError(errors + " failed");
    }
}
"""
with tempfile.TemporaryDirectory() as tmp:
    src = Path(tmp) / 'Probe.java'
    src.write_text(probe + controller('ShoalSplit') + '\n' + controller('ShoalSplitRules'))
    sp.run(['javac', src], check=True)
    sp.run(['java', '-cp', tmp, 'Probe'], check=True)

# SystemUI must register this even on the first Samsung attach after a style restart.
qs = (source / "ShoalQs.java").read_text()
watch = qs[qs.index("private static synchronized void watchStyle"):qs.index("public static boolean attach(")]
if watch.count("ShoalSplit.watchUsers(app, want);") != 1 or "if (shoalAtStart != null) return;" not in watch:
    raise AssertionError("missing once-per-process user watch")
if qs.index("watchStyle(app, want);") >= qs.index("return want && attachPanel(controller);"):
    raise AssertionError("user watch skipped in Samsung mode")
smali = source.parents[6] / "smali" / source.relative_to(source.parents[5])
if "ShoalSplit;->watchUsers(Landroid/content/Context;Z)V" not in (smali / "ShoalQs.smali").read_text():
    raise AssertionError("generated SystemUI missing user watch")
