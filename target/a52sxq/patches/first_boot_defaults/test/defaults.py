"""Run the actual boot hook against a provider that can silently drop writes."""
from pathlib import Path
import subprocess
import tempfile

here = Path(__file__).resolve().parent
package = 'com.samsung.android.server.util'
stubs = {
    'android.content.Context': '''
    private final ContentResolver resolver = new ContentResolver();
    public boolean failNext;
    public ContentResolver getContentResolver() {
        if (failNext) { failNext = false; throw new IllegalStateException(); }
        return resolver;
    }
    public void sendBroadcast(Intent i) {}
    public Object getSystemService(String key) { return this; }
    public final java.util.Set<Integer> enabled = new java.util.HashSet<>();
    public int failed = -1;
    public java.util.List<Integer> attempts = new java.util.ArrayList<>();
    public void setEnabled(String name, boolean on, android.os.UserHandle u) {
        attempts.add(u.id);
        if (failed == u.id) throw new IllegalStateException();
        if (on) enabled.add(u.id); else enabled.remove(u.id);
    }
    ''',
    'android.content.Intent': '''
    public static final int FLAG_RECEIVER_FOREGROUND = 1;
    public Intent(String action) {}
    public Intent setPackage(String p) { return this; }
    public Intent addFlags(int flags) { return this; }
    ''',
    'android.content.ContentResolver': '''
    public String value, mode = "";
    public int faultWrites, writes, reads, deletes, migrations;
    public String selection, faultKey;
    public final java.util.Map<String,String> rows = new java.util.HashMap<>();
    public android.database.Cursor query(android.net.Uri uri, String[] fields, String where,
                                         String[] args, String order) {
        return new android.database.Cursor();
    }
    private android.os.Bundle selectionCall(String method, int user, android.os.Bundle args) {
        android.os.Bundle reply = new android.os.Bundle();
        boolean source = method.endsWith("_secure") && user == 0;
        if (method.startsWith("GET_")) {
            if (user == 10 && mode.equals("verify-null")) return null;
            if (source) {
                if (mode.equals("get-null")) return null;
                if (mode.equals("get-empty")) return reply;
                if (mode.equals("get-type")) { reply.putInt("value", 1); return reply; }
            }
            reply.putString("value", source ? selection : null);
        } else if (method.startsWith("PUT_")) {
            if (source) selection = args.getString("value");
        } else if (method.startsWith("DELETE_")) {
            deletes++;
            int rows = 0;
            if (user == 10 && mode.equals("profile")) return null;
            if (source) {
                migrations++;
                if (mode.equals("delete-null")) return null;
                if (mode.equals("delete-empty")) return reply;
                if (mode.equals("delete-type")) {
                    reply.putString("result_rows_deleted", "1"); return reply;
                }
                if (!mode.equals("delete-zero") && selection != null) {
                    selection = null;
                    rows = 1;
                }
                if (mode.equals("lost-reply")) return null;
            }
            reply.putInt("result_rows_deleted", rows);
        } else throw new AssertionError(method);
        return reply;
    }
    public android.os.Bundle call(String authority, String method, String key, android.os.Bundle args) {
        if (key.equals("sec_ext_hma_list")) return selectionCall(method, (Integer)args.get("_user"), args);
        if (!key.equals("accessibility_reduce_transparency")) {
            String id = args.get("_user") + method.substring(method.indexOf('_')) + "/" + key;
            boolean fault = id.equals(faultKey);
            if (fault && method.startsWith("PUT_")) faultWrites++;
            if (fault && method.startsWith("DELETE_") && mode.equals("v3-refused")) throw new SecurityException();
            android.os.Bundle result = new android.os.Bundle();
            if (method.startsWith("GET_")) {
                if (fault && mode.equals("missing")) return null;
                if (fault && mode.equals("invalid")) return result;
                result.putString("value", rows.get(id));
            } else if (method.startsWith("PUT_")) {
                if (fault && mode.equals("throw")) throw new SecurityException();
                if (!(fault && mode.equals("dropped"))) rows.put(id, args.getString("value"));
                return null;
            } else if (method.startsWith("DELETE_") && !(fault && mode.equals("undeleted"))) {
                rows.remove(id);
            }
            return result;
        }
        reads++;
        if (!"GET_global".equals(method) || !Integer.valueOf(0).equals(args.get("_user")))
            throw new IllegalStateException();
        if (mode.equals("failed") || (mode.equals("lost") && reads == 2)) return null;
        if (mode.equals("throwRead")) throw new SecurityException();
        android.os.Bundle result = new android.os.Bundle();
        if (!mode.equals("empty")) result.putString("value", value);
        return result;
    }
    ''',
    'android.os.Bundle': '''
    private final java.util.Map<String,Object> data = new java.util.HashMap<>();
    public Object get(String k) { return data.get(k); }
    public boolean containsKey(String k) { return data.containsKey(k); }
    public String getString(String k) { return (String)get(k); }
    public void putInt(String k, int v) { data.put(k,v); }
    public void putString(String k, String v) { data.put(k,v); }
    ''',
    'android.provider.Settings': '''
    public static final String AUTHORITY = "settings";
    public static class Global {
        public static boolean putInt(android.content.ContentResolver r, String key, int value) {
            r.writes++;
            if (!key.equals("accessibility_reduce_transparency") || value != 1)
                throw new IllegalStateException();
            switch (r.mode) {
                case "throwWrite": throw new SecurityException();
                case "reject": return false;
                case "drop": return true;
                case "changed": r.value = "0"; return true;
                default: r.value = "1"; return !r.mode.equals("ambiguous");
            }
        }
    }
    ''',
    'android.os.SystemProperties': '''
    public static int level, block;
    public static final java.util.Map<String,String> props = new java.util.HashMap<>();
    public static String get(String k, String d) { return props.getOrDefault(k, d); }
    public static java.util.List<Integer> commits = new java.util.ArrayList<>();
    public static int getInt(String k, int d) { return level; }
    public static void set(String k, String s) {
        if (k.startsWith("persist.sys.hma_list.")) { props.put(k, s); return; }
        int n = Integer.parseInt(s);
        if (n == block) throw new IllegalStateException();
        commits.add(n);
        level = n;
    }
    ''',
    'android.os.UserHandle': '''
    public int id;
    public static UserHandle getUserHandleForUid(int uid) {
        UserHandle h = new UserHandle(); h.id = uid / 100000; return h;
    }
    ''',
    'android.util.Slog': '''
    public static int applied;
    public static int i(String t, String m) { if (m.contains("v1 applied")) applied++; return 0; }
    public static int w(String t, String m, Throwable... e) { return 0; }
    ''',
    'android.util.Xml': '''
    public static org.xmlpull.v1.XmlPullParser resolvePullParser(java.io.InputStream stream) {
        return new org.xmlpull.v1.XmlPullParser();
    }
    ''',
    'org.xmlpull.v1.XmlPullParser': '''
    public static final int START_TAG = 2, END_DOCUMENT = 1;
    private int i;
    public int next() { return ++i <= 2 ? START_TAG : END_DOCUMENT; }
    public String getName() { return "item"; }
    public String getAttributeValue(String ns, String key) {
        if (key.equals("packageName")) return "com.k" + "4.overlay.pureblack";
        if (key.equals("isEnabled")) return "true";
        return i == 1 ? "0" : "10";
    }
    ''',
    package + '.SecUserSettings': '''
    public static int starts;
    static void start(android.content.Context c) { starts++; }
    ''',
    package + '.SecHmaSwitch': 'static void start(android.content.Context c) {}',
    package + '.SecManagerRepair': '''
    public static int starts;
    public static void start(android.content.Context c) { starts++; }
    ''',
    'android.net.Uri': '''
    public static Uri parse(String s) { return new Uri(); }
    ''',
    'android.database.Cursor': '''
    public boolean moveToNext() { return false; }
    public String getString(int n) { throw new AssertionError(); }
    public void close() {}
    ''',
}

with tempfile.TemporaryDirectory() as tmp:
    root = Path(tmp)
    for name, body in stubs.items():
        pkg, cls = name.rsplit('.', 1)
        (root / (cls + '.java')).write_text(f'package {pkg}; public class {cls} {{ {body} }}')
    src = here.parent / 'src' / package.replace('.', '/') / 'SecFirstBootDefaults.java'
    # Redirect Android data paths to this process's empty test directory.
    code = src.read_text().replace('"/data/system/', '"./system/')
    request = 'return new File("./system/users/" + userId + "/setup_defaults_v2.pending");'
    assert code.count(request) == 1, "overlay request fault injection lost"
    (root / src.name).write_text(code.replace(request, request.replace("new File(", "new BootTest.Request(")))
    subprocess.run(['javac', '-nowarn', '-source', '11', '-target', '11', '-d', root,
                    *root.glob('*.java'), src.with_name('SecHmaMigration.java'), here / 'BootTest.java'], check=True)
    subprocess.run(['java', '-cp', root, package + '.BootTest'], cwd=root, check=True)
