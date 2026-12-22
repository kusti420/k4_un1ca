"""Replay a long-press with unset favorites, profile changes and a broken SettingsProvider."""
from pathlib import Path
import subprocess
import tempfile

src = Path(__file__).resolve().parents[2] / 'com/android/systemui/recents/slim'
panel = (src / 'SlimPanel.java').read_text()
logic = (src / 'SlimLogic.java').read_text()

def method(source, name):
    start = source.index(name)
    return source[start:source.index('\n    }', start) + 6]

methods = ''.join(method(panel, name) for name in (
    'private boolean boundCard(', 'private String string(', 'public void favorite('))
for name in ('private static String readFavorites(', 'private boolean refreshFavorites('):
    if name in panel:
        methods += method(panel, name)
toggles = ''.join(method(logic, name) for name in ('static Set<String> favorites(', 'static String toggleFavorite('))
probe = """
import java.util.*;
class FavoriteProbe {
    int mSettingsUser = 10;
    static String TAG = "Slim";
    Object mList = new Object();
    boolean mShowing = true, mSettingsStale;
    static int foreground;
    static class SlimTasks { static int currentUser() { return foreground; } }
    static class Log { static void e(Object... args) {} static void w(Object... args) {} }
    class SlimCardView {
        SlimCardView item = this;
        int owner = 10, userId = 150;
        String identifier = "new";
        Object getParent() { return mList; }
    }
    static class SlimLogic {
        static String KEY_FAVORITES = "favorites";
        """ + toggles + """
    }
    static class Bundle extends HashMap<String,Object> {
        void putInt(String k, int v) { put(k, v); }
        String getString(String k) { return (String) get(k); }
    }
    static class Settings {
        static class System {
            static String CONTENT_URI = "settings/system";
            static String getString(Resolver r,String key) { return r.read(); }
            static boolean putString(Resolver r,String key,String value) {
                if (r.mode.equals("denied")) return false;
                r.writes++;
                if (r.mode.equals("ignore")) return true;
                r.store = value;
                if (r.mode.equals("after")) r.mode = "offline";
                return true;
            }
        }
    }
    static class Resolver {
        int writes;
        String mode, store;
        String read() {
            if (mode.equals("error")) throw new IllegalStateException();
            if (mode.equals("switch")) foreground = 0;
            if (mode.equals("missing") || mode.equals("offline") || mode.equals("malformed")) return null;
            return store;
        }
        Bundle call(String uri,String method,String key,Bundle args) {
            if (!"GET_system".equals(method) || !"settings/system".equals(uri)
                    || !"favorites".equals(key) || !Integer.valueOf(10).equals(args.get("_user")))
                throw new AssertionError("incorrect user, key or table");
            if (mode.equals("offline")) return null;
            Bundle out = new Bundle();
            if (!mode.equals("missing")) {
                if (mode.equals("malformed")) out.put("value", 123);
                else out.put("value", read());
            }
            return out;
        }
    }
    Resolver mResolver = new Resolver();
    String displayed = "unchanged";
    void applyFavorites(String v) { displayed = v; }
    """ + methods.replace('android.os.Bundle', 'Bundle').replace('android.content.ContentResolver', 'Resolver') + """
    boolean test(String mode, String before, String after) {
        foreground = 10;
        mResolver.mode = mode;
        mResolver.store = before;
        SlimCardView card = new SlimCardView();
        if (mode.equals("stale")) card.owner = 0;
        favorite(card);
        boolean write = !Objects.equals(before, after);
        boolean pass = Objects.equals(mResolver.store, after) && mResolver.writes == (write ? 1 : 0)
                && Objects.equals(displayed, write ? after : "unchanged");
        if (!pass) System.err.println("FAILED " + mode + " stored=" + mResolver.store + " writes=" + mResolver.writes);
        return pass;
    }
    public static void main(String[] args) {
        String old = "old|hidden";
        int failures = 0;
        for (String mode : new String[]{"error", "missing", "offline", "malformed", "denied", "switch", "stale"})
            if (!new FavoriteProbe().test(mode, old, old)) failures++;
        if (!new FavoriteProbe().test("unset", null, "new")) failures++;
        if (!new FavoriteProbe().test("empty", "", "new")) failures++;
        if (!new FavoriteProbe().test("add", old, old + "|new")) failures++;
        if (!new FavoriteProbe().test("remove", "old|new|hidden", old)) failures++;
        if (!new FavoriteProbe().test("last", "new", "")) failures++;
        for (String mode : new String[]{"ignore", "after"}) {
            FavoriteProbe t = new FavoriteProbe();
            t.mResolver.mode = mode;
            t.displayed = t.mResolver.store = "new";
            t.favorite(t.new SlimCardView());
            if (!"new".equals(t.displayed) || t.mResolver.writes != 1
                    || !t.mResolver.store.equals(mode.equals("ignore") ? "new" : "")) {
                System.err.println("unverified favorite removal displayed " + mode);
                failures++;
            }
        }
        if (failures != 0) throw new AssertionError(failures + " incorrect favorite updates");
        System.out.println("14 favorite updates and failure controls passed");
    }
}
"""
with tempfile.TemporaryDirectory() as tmp:
    path = Path(tmp, "FavoriteProbe.java")
    path.write_text(probe)
    subprocess.run(["java", str(path)], cwd=tmp, check=True)
