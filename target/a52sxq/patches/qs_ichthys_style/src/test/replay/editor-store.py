"""Run production tile editor refresh, history, commit and undo with faulting Settings and QSHost."""
from pathlib import Path
import re
import subprocess
import tempfile

src = Path(__file__).resolve().parents[2] / "com/android/systemui/samsung/quicksetting/shoal"
store = (src / "ShoalTileStore.java").read_text()
view = (src / "ShoalEditView.java").read_text()


def methods(code, names):
    return "\n".join(re.findall(
        r"^    (?:private |static |private static )?[\w<>]+ (?:" + names + r")\(.*?^    }$",
        code, re.M | re.S))


fixture = """
package com.android.systemui.samsung.quicksetting.shoal;
import java.util.*;

class EditorReplay {
    static String fail;
    static int writes, targets, hostCalls;
    static String reject, readback, missing, unavailable;
    static int openCursors;
    static int mode;
    static boolean switchOnWrite;
    static final Map<String,String> values = new HashMap<>();
    static class Log {
        static void w(Object... a) {}
        static void e(Object... a) {}
        static void i(Object... a) {}
    }
    int owner = 0;
    final Context layoutUser = new Context();
    static class ShoalEditor {
        static boolean active = true;
        static int userOf(Context c) { return c.getUserId(); }
        static boolean mayWrite(QSHost h, Context c) { return active; }
        static boolean canEdit(Context c, int owner) { return active && owner == providerUser; }
    }
    static class ShoalQs { static String TAG = ""; }
    static class Cursor implements AutoCloseable {
        String key;
        Cursor(String key) { this.key = key; openCursors++; }
        boolean moveToFirst() { return values.containsKey(key); }
        String getString(int n) { return values.get(key); }
        public void close() { openCursors--; }
    }
    static int providerUser, guestCalls, guestQueries, reply;
    static class Bundle {
        int user = -1;
        String value;
        boolean present = true;
        void putInt(String k, int v) { check("_user".equals(k), "wrong provider argument"); user = v; }
        boolean containsKey(String k) { return present && "value".equals(k); }
        Object get(String k) { check("value".equals(k), "wrong result key"); return reply == 3 ? 42 : value; }
    }
    static class ContentResolver {
        Bundle call(String uri, String method, String key, Bundle args) {
            check("secure".equals(uri) && "GET_secure".equals(method) && args.user == 10, "wrong target");
            guestCalls++;
            if (reply == 1) return null;
            Bundle out = new Bundle();
            out.present = reply != 2;
            out.value = values.get(key);
            return out;
        }
        Cursor query(String key, String[] projection, String selection, String[] args, String order) {
            // Samsung's single-user SettingsProvider.query uses the calling UID (owner).
            if (providerUser == 10) {
                guestQueries++;
                return new Cursor(key) {
                    boolean moveToFirst() { return true; }
                    String getString(int n) { return "mobile"; }
                };
            }
            if (key.equals(unavailable)) return null;
            return new Cursor(key);
        }
    }
    static class Context { public int getUserId() { return providerUser; } ContentResolver getContentResolver() { return new ContentResolver(); } }
    static class Settings {
        static class Secure {
            static final String CONTENT_URI = "secure";
            static String getUriFor(String key) { return key; }
            static String getString(ContentResolver cr, String key) {
                if (key.equals(missing)) return null;
                if (key.equals(readback)) {
                    readback = null;
                    throw new IllegalStateException(key);
                }
                if (key.equals(fail)) throw new IllegalStateException(key);
                return values.get(key);
            }
            static boolean putString(ContentResolver cr, String key, String value) {
                writes++;
                if (switchOnWrite) { switchOnWrite = false; ShoalEditor.active = false; }
                boolean fault = key.equals(reject);
                if (fault) {
                    targets++;
                    reject = null;
                    if (mode == 0) return false;
                    if (mode == 1) throw new IllegalStateException(key);
                    if (mode == 2) return true;
                    if (mode == 6) {
                        values.put(ShoalTileStore.BIG_KEY, "nfc");
                        return false;
                    }
                }
                if (value == null) values.remove(key);
                else values.put(key, value);
                if (fault && mode == 3) throw new IllegalStateException(key);
                if (fault && mode == 5) readback = key;
                return !fault || mode == 5;
            }
        }
    }
    static final List<String> all = Arrays.asList("custom", "test", "internet", "flash", "mobile", "nfc");
    static class QSHost {
        List<?> current = all, arriving;
        boolean delayed;
        void deliver() {
            if (arriving != null) current = arriving;
            arriving = null;
        }
        List<?> getSpecs() {
            if ("host".equals(fail)) throw new IllegalStateException();
            if ("empty".equals(fail)) return Collections.emptyList();
            if ("null".equals(fail)) return null;
            if ("invalid".equals(fail)) return Arrays.asList("test", 42);
            return current;
        }
        List<String> getDefaultTileList() { return all; }
        void changeTilesByUser(List<String> before, List<?> after, boolean reset) {
            hostCalls++;
            if ("host".equals(reject)) {
                reject = null;
                targets++;
                throw new IllegalStateException();
            }
            // CurrentTilesInteractorImpl.setTiles drops requests equal to the current list.
            if (delayed && !reset) {
                if (!current.equals(after)) arriving = new ArrayList<>(after);
            } else {
                arriving = null;
                current = new ArrayList<>(after);
            }
            writes++;
        }
    }
    static class ShoalEditTiles {
        static class Tile { String spec; }
        List<Tile> all() { return Collections.emptyList(); }
        ArrayList<String> allowedSpecs() { return new ArrayList<>(all); }
    }
    static class ShoalTileStore {
        static void setQuickColumns(Context c, int value) { writes++; }
        static void setQuickRows(Context c, int value) { writes++; }
        static int quickColumns(Context c) { return 7; }
        static int quickRows(Context c) { return 1; }
""" + "\n".join(re.findall(r"^    static final String \w+_KEY = .*;$", store, re.M)) + methods(
    store, "specs|editorSpecs|expandedSpecs|read|readChecked|put|write|apply|reset") + """
    }
    ShoalEditHistory history = new ShoalEditHistory();
    QSHost host = new QSHost();
    ShoalEditTiles source = new ShoalEditTiles();
    Context getContext() { return new Context(); }
    int columns, rows;
    List<ShoalEditTiles.Tile> tiles;
    List<String> expandedSpecs;
    Map<String,ShoalEditTiles.Tile> bySpec = new HashMap<>();
    void render() {}
    void refreshSoon() {}
    void awaitStores(boolean waiting) {}
""" + re.search(r"^    private boolean released, .*;$", view, re.M)[0] + methods(
    view, "refresh|commit|undo|beforeEdit|saveLayout|saveShape") + "\n".join(
        re.findall(r"^    private (?:List<String> awaitingOrder|boolean undoQueued);$", view, re.M)) + """
    static void check(boolean ok, String phase) {
        if (!ok) throw new AssertionError(phase + " failure=" + fail + " writes=" + writes);
    }
    static class Ui {
        void removeCallbacks(Object task) {}
        void scrollToTop() {}
    }
    Ui main = new Ui(), expanded = main;
    Object pendingTimeout;
    void reset() {
""" + re.search(r'qs_edit_mode_reset_dialog_content.*?setPositiveButton.*?-> \{(.*?)^ +\}\)', view, re.S | re.M)[1] + """
    }
    static void partialWrites() {
        for (String fault : List.of(ShoalTileStore.BIG_KEY, ShoalTileStore.JUNCTIONS_KEY,
                ShoalTileStore.QUICK_KEY, ShoalTileStore.QUICK_ONLY_KEY, "host")) {
            // Reject, throw, silently ignore, throw after storage, reject after storage, fail readback.
            for (mode = 0; mode < 6; mode++) {
                EditorReplay e = new EditorReplay();
                values.clear();
                values.put(ShoalTileStore.BIG_KEY, "");
                values.put(ShoalTileStore.QUICK_COLUMNS_KEY, "5");
                e.refresh();
                Map<String,String> before = new HashMap<>(values);
                ShoalEditLayout original = e.history.committed();
                ShoalEditLayout next = ShoalEditLayout.decode(all, "test", "flash", "mobile", "mobile");
                reject = fault;
                hostCalls = targets = 0;
                e.commit(next);
                check(targets == 1 && hostCalls == (fault.equals("host") ? 1 : 0)
                        && before.equals(values) && !e.history.canUndo() && original.equals(e.history.committed()),
                        "partial commit " + fault + " mode " + mode);
                e.commit(next);
                check(e.history.depth() == 1 && next.equals(e.history.committed()), "retry commit");
                Map<String,String> edited = new HashMap<>(values);
                reject = fault;
                hostCalls = targets = 0;
                e.reset();
                check(targets == 1 && hostCalls == (fault.equals("host") ? 1 : 0)
                        && edited.equals(values) && e.history.depth() == 1, "partial reset " + fault);
                reject = ShoalTileStore.QUICK_COLUMNS_KEY;
                e.reset();
                check(edited.equals(values) && e.history.depth() == 1, "partial reset columns");
                reject = fault;
                hostCalls = targets = 0;
                e.undo();
                check(targets == 1 && hostCalls == (fault.equals("host") ? 1 : 0)
                        && edited.equals(values) && e.history.depth() == 1
                        && next.equals(e.history.committed()), "partial undo " + fault);
                e.undo();
                check(before.equals(values) && !e.history.canUndo() && all.equals(e.host.current), "retry undo");
                e.commit(next);
                e.reset();
                check(values.isEmpty() && !e.history.canUndo(), "retry reset");
            }
        }
    }
    static void preflight() {
        EditorReplay e = new EditorReplay();
        values.clear();
        e.refresh();
        ShoalEditLayout next = ShoalEditLayout.decode(all, "test", "flash", "mobile", "mobile");
        fail = ShoalTileStore.QUICK_ONLY_KEY;
        writes = hostCalls = 0;
        e.commit(next);
        check(writes == 0 && !e.history.canUndo(), "last key unavailable after refresh");
        fail = null;
        e.refresh();
        mode = 6;
        reject = ShoalTileStore.QUICK_ONLY_KEY;
        e.commit(next);
        check(values.equals(Map.of(ShoalTileStore.BIG_KEY, "nfc")) && !e.history.canUndo()
                && hostCalls == 0, "rollback overwrote a newer setting");
    }
    void timeout() {
""" + re.search(r'private final Runnable pendingTimeout = .*?\{(.*?)^    \};', view, re.S | re.M)[1] + """
    }
    static void rapidUndo() {
        for (String action : List.of("deliver", "timeout", "reset", "release", "rejected")) {
            EditorReplay e = new EditorReplay();
            e.host.delayed = true;
            values.clear();
            values.put(ShoalTileStore.BIG_KEY, "");
            e.refresh();
            ShoalEditLayout original = e.history.committed();
            ShoalEditLayout reordered = ShoalEditLayout.decode(
                    List.of("test", "custom", "internet", "flash", "mobile", "nfc"), "", null, null);
            hostCalls = 0;
            e.commit(reordered);
            check(hostCalls == 1 && e.host.arriving != null, "pending host order");
            e.undo();
            e.refresh(); // unrelated key notification while Samsung still returns the old order
            check(hostCalls == 1 && e.history.canUndo(), "Undo consumed before host update");
            if (action.equals("timeout")) e.timeout();
            if (action.equals("release")) e.released = true;
            if (action.equals("reset")) {
                e.reset();
                check(!e.history.canUndo() && hostCalls == 2, "reset pending undo");
                continue;
            }
            if (action.equals("rejected")) reject = "host";
            e.host.deliver();
            e.refresh();
            if (action.equals("timeout") || action.equals("release")) {
                check(hostCalls == 1 && e.history.canUndo(), "unexpected stale undo");
                continue;
            }
            if (action.equals("rejected")) {
                check(e.history.canUndo() && hostCalls == 2, "lost rejected undo");
                e.undo();
            }
            e.host.deliver();
            e.refresh();
            check(!e.history.canUndo() && original.equals(e.history.committed()) && all.equals(e.host.current),
                    "late host overwrote undo");
        }
    }
    static void missingSetting() {
        for (String big : List.of("custom", "")) {
            EditorReplay e = new EditorReplay();
            values.clear();
            values.put(ShoalTileStore.BIG_KEY, big);
            missing = unavailable = ShoalTileStore.BIG_KEY;
            writes = hostCalls = 0;
            e.refresh();
            e.commit(e.history.committed().withCollapsed(List.of("test")));
            e.reset();
            check(writes == 0 && !e.history.canUndo() && big.equals(values.get(missing)),
                    "null getter and unavailable cursor");
            unavailable = null;
            e.refresh();
            e.commit(e.history.committed().withCollapsed(List.of("test")));
            check(big.equals(values.get(missing)) && e.history.canUndo(), "null getter recovered");
            Map<String,String> before = new HashMap<>(values);
            reject = ShoalTileStore.QUICK_KEY;
            mode = 0;
            e.reset();
            check(values.equals(before) && e.history.canUndo(), "null getter rollback");
            e.reset();
            check(values.isEmpty() && !e.history.canUndo() && openCursors == 0, "null getter reset");
            missing = null;
        }
    }
    static void ownerBoundary() {
        EditorReplay e = new EditorReplay();
        e.host.delayed = true;
        values.clear();
        values.put(ShoalTileStore.BIG_KEY, "");
        e.refresh();
        ShoalEditLayout original = e.history.committed();
        e.commit(ShoalEditLayout.decode(List.of("test", "custom", "internet", "flash", "mobile", "nfc"),
                "", null, null));
        e.undo();
        writes = hostCalls = 0;
        ShoalEditor.active = false;
        e.host.deliver();
        e.refresh();
        check(hostCalls == 0 && e.history.canUndo(), "stale queued undo");
        e.commit(original);
        e.reset();
        e.saveShape(true, 5);
        e.saveShape(false, 2);
        check(writes == 0 && hostCalls == 0 && e.history.canUndo(), "stale editor write");
        ShoalEditor.active = true;
        e.saveShape(true, 5);
        e.saveShape(false, 2);
        check(writes == 2, "active steppers");
        e.undo();
        check(hostCalls == 1 && !e.history.canUndo(), "manual retry");
    }
    static void switchDuringSave() {
        EditorReplay e = new EditorReplay();
        values.clear();
        values.put(ShoalTileStore.BIG_KEY, "");
        e.refresh();
        Map<String,String> before = new HashMap<>(values);
        hostCalls = 0;
        switchOnWrite = true;
        e.commit(ShoalEditLayout.decode(all, "test", "flash", "mobile", "mobile"));
        check(!switchOnWrite && hostCalls == 0 && before.equals(values) && !e.history.canUndo(),
                "foreground changed between settings write and host");
        ShoalEditor.active = true;
    }
    static void guestUnset() {
        values.clear();
        providerUser = 10;
        EditorReplay e = new EditorReplay();
        e.owner = 10;
        e.refresh();
        check(e.layoutLoaded && guestQueries == 0 && guestCalls >= 4
                && ShoalEditLayout.decode(all, null, null, null, null).equals(e.history.committed()),
                "guest unset read owner via query, queries=" + guestQueries);
        values.put(ShoalTileStore.BIG_KEY, "custom");
        e.refresh();
        check(ShoalEditLayout.decode(all, "custom", null, null, null).equals(e.history.committed()),
                "guest explicit layout");
        for (reply = 1; reply <= 3; reply++) {
            writes = hostCalls = 0;
            e.refresh();
            e.commit(e.history.committed().withCollapsed(List.of("test")));
            check(!e.layoutLoaded && writes == 0 && hostCalls == 0, "guest missing reply " + reply);
        }
        reply = 0;
        e.refresh();
        switchOnWrite = true;
        Map<String,String> before = new HashMap<>(values);
        e.commit(e.history.committed().withCollapsed(List.of("test")));
        check(!switchOnWrite && values.equals(before) && hostCalls == 0, "guest scoped rollback");
        ShoalEditor.active = true;
        e.refresh();
        e.reset();
        check(values.isEmpty() && guestQueries == 0 && e.layoutLoaded, "guest reset");
        providerUser = 0;
    }
    public static void main(String[] args) {
        guestUnset();
        switchDuringSave();
        ownerBoundary();
        missingSetting();
        rapidUndo();
        partialWrites();
        preflight();
        for (String fault : Arrays.asList(ShoalTileStore.BIG_KEY, ShoalTileStore.JUNCTIONS_KEY,
                ShoalTileStore.QUICK_KEY, ShoalTileStore.QUICK_ONLY_KEY, "host", "empty", "null", "invalid")) {
            EditorReplay e = new EditorReplay();
            values.clear();
            values.put(ShoalTileStore.BIG_KEY, "custom");
            values.put(ShoalTileStore.QUICK_KEY, "flash");
            Map<String,String> original = new HashMap<>(values);
            writes = 0;
            fail = fault;
            e.refresh();
            e.commit(e.history.committed().withCollapsed(List.of("test")));
            check(values.equals(original) && writes == 0 && !e.history.canUndo(), "first read");
            fail = null;
            e.refresh();
            e.commit(e.history.committed().withCollapsed(List.of("test")));
            check("test".equals(values.get(ShoalTileStore.QUICK_KEY))
                    && "custom".equals(values.get(ShoalTileStore.BIG_KEY)) && e.history.canUndo(), "edit");
            e.refresh();
            int saved = writes;
            fail = "host";
            e.undo();
            check(saved == writes && e.history.depth() == 1, "host unavailable during undo");
            fail = null;
            e.refresh();
            fail = "invalid";
            e.commit(e.history.committed().toCircle("custom"));
            check(saved == writes && e.history.depth() == 1, "bad spec during commit");
            fail = null;
            e.refresh();
            fail = fault;
            e.refresh();
            e.undo();
            e.commit(e.history.committed().toCircle("custom"));
            check(saved == writes && e.history.depth() == 1, "failed reload");
            fail = null;
            e.refresh();
            e.undo();
            check(values.equals(original) && !e.history.canUndo(), "undo");
        }
        EditorReplay e = new EditorReplay();
        values.clear();
        e.refresh();
        e.commit(e.history.committed().toBig("custom"));
        check(values.get(ShoalTileStore.BIG_KEY).contains("custom"), "unset keys");
        System.out.println("Shoal editor store: 8 read faults, recovery, write, undo and unset passed");
    }
}
"""
with tempfile.TemporaryDirectory() as tmp:
    path = Path(tmp) / "EditorReplay.java"
    path.write_text(fixture.replace("android.content.ContentResolver", "ContentResolver"))
    files = [src / (name + ".java") for name in ("ShoalEditLayout", "ShoalEditHistory", "ShoalTileRules",
                                               "ShoalLayout", "ShoalJunctions")]
    subprocess.run(["javac", "-d", tmp, path, *files], check=True)
    subprocess.run(["java", "-cp", tmp, "com.android.systemui.samsung.quicksetting.shoal.EditorReplay"], check=True)
