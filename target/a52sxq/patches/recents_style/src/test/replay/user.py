from pathlib import Path
src = Path(__file__).resolve().parents[2] / 'com/android/systemui/recents/slim'
panel = (src / 'SlimPanel.java').read_text()
assert 'mApp.getContentResolver()' not in panel, 'owner resolver still used'
for operation in ('getInt', 'getString', 'putString'):
    assert 'Settings.System.' + operation + '(mResolver,' in panel
assert 'mResolver.unregisterContentObserver(mSettings)' in panel
assert 'mResolver.registerContentObserver(' in panel
assert 'SlimTasks.forUser(mApp, user)' in panel
assert 'mSettingsUser != SlimTasks.currentUser()' in panel
print('Foreground user resolver for reads, writes and observer lifetime')

# Exercise the production binding and accessors with two independent provider stores.
import subprocess
import tempfile
methods = panel[panel.index('private android.content.ContentResolver mResolver;'):panel.index('/** The settings the panel reads')]
probe = """
class UserProbe {
    static class Log {static void w(Object... a){}}
    void invalidateTaskSettings(){}
    static String TAG="";
    static class Context {
        android.content.ContentResolver r = new android.content.ContentResolver();
        android.content.ContentResolver getContentResolver() { return r; }
    }
    static class SlimTasks {
        static int user;
        static Context other = new Context();
        static int currentUser() { return user; }
        static Context forUser(Context app, int id) { return id == 0 ? app : id == 10 ? other : null; }
    }
    static class Settings {
        static class System {
            static String getUriFor(String k) { return k; }
            static int getInt(android.content.ContentResolver r, String k, int d) { return r.value; }
            static String getString(android.content.ContentResolver r, String k) { return "" + r.value; }
        }
    }
    static class SlimLogic { static String[] READ_KEYS = {"favorites","position"}; }
    Context mApp = new Context();
    Object mSettings = new Object();
    boolean mSettingsStale;
    void profileChanged() { mSettingsStale = true; }
""" + methods + """
    void run() {
        mApp.r.value = 42;
        SlimTasks.other.r.value = 7;
        bindSettings();
        assert mSettingsContext == mApp && setting("position", -1) == 42;
        SlimTasks.user = 10;
        bindSettings();
        bindSettings();
        assert mSettingsContext == SlimTasks.other;
        assert mApp.r.count == 0 && SlimTasks.other.r.count == 2;
        assert setting("position", -1) == 7 && string("favorites").equals("7");
        SlimTasks.user = 11;
        bindSettings();
        assert mSettingsContext == null;
        assert string("favorites") == null && SlimTasks.other.r.count == 0;
        SlimTasks.user = 0;
        bindSettings();
        assert mSettingsContext == mApp;
        assert mApp.r.count == 2 && string("favorites").equals("42");
    }
    public static void main(String[] args) { new UserProbe().run(); }
}
"""
with tempfile.TemporaryDirectory() as tmp:
    Path(tmp, "UserProbe.java").write_text(probe)
    Path(tmp, "ContentResolver.java").write_text("""package android.content;
public class ContentResolver {
    public int count, value;
    public void registerContentObserver(String key, boolean nested, Object o) { count++; }
    public void unregisterContentObserver(Object o) { count = 0; }
}""")
    subprocess.run(["javac", "-d", ".", "ContentResolver.java", "UserProbe.java"], cwd=tmp, check=True)
    subprocess.run(["java", "-ea", "UserProbe"], cwd=tmp, check=True)
