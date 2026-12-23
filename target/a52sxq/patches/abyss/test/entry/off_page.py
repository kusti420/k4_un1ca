"""The page of a switched-off Abyss, from EntryActivity's real onCreate: the owner gets a row to the switch, any other user the
owner-only text, nobody the Enter button; and the page the row opens is exported and holds the switch."""
from pathlib import Path
import re
import subprocess
import tempfile
import xml.etree.ElementTree as ET

abyss = Path(__file__).resolve().parents[2]
entry = (abyss / "app/src/org/ichthys/abyss/EntryActivity.java").read_text()
start = entry.index("    @Override\n    protected void onCreate(")
create = entry[start:entry.index("\n    }\n", start) + 7].replace("    @Override\n", "")
start = entry.index("    @Override\n    protected void onResume(")
create += entry[start:entry.index("\n    }\n", start) + 7].replace("    @Override\n", "")

probe = """import java.util.*;
class Bundle {} class AudioManager { void registerAudioDeviceCallback(Object c, Object h) {} }
class Intent { String pkg, cls; Intent setClassName(String p, String c) { pkg = p; cls = c; return this; } }
class R { static class string { static final int title=1, not_installed=2, not_owner=3, open_k4_settings=4, intro=5; } }
class Enter { static boolean on, owner, system; static boolean systemUser(Object c) { return system; } static boolean enabled() { return on; } static boolean owner(Object c) { return owner; } }
class Sections { static void quick(Page p) { p.log.add("settings"); } static void apps(Page p) {} static void system(Page p) {} }
class Page {
    static Page last; final List<String> log = new ArrayList<>(); Runnable click; Intent started;
    Page(Object a, String t, boolean back) { last = this; }
    void intro(String s) { log.add("intro " + s); }
    Group group(int t) { return new Group(); }
    void start(Intent i) { started = i; } void refresh() {}
    class Group { void link(CharSequence t, CharSequence s, Runnable r) { log.add("row " + t); click = r; } }
}
class Base { void onCreate(Bundle b) {} void onResume() {} <T> T getSystemService(Class<T> c) { return null; } String getString(int i) { return "" + i; } }
class OffPage extends Base {
    Page mPage; AudioManager mAudioManager; boolean mOff, mOtherUser;
    Object mDeviceCallback, mHandler; void recreate() { throw new AssertionError("recreate"); } void refreshEnter() { throw new AssertionError("no Enter button here"); }
    void buildWelcome() {} void buildEnter(Page.Group g) { mPage.log.add("enter"); }
""" + create + """
    static String page(boolean on, boolean owner) { return page(on, owner, owner); }
    static String page(boolean on, boolean owner, boolean system) {
        Enter.on = on; Enter.owner = owner; Enter.system = system; new OffPage().onCreate(null); return String.join(",", Page.last.log);
    }
    static void check(String got, String want, String what) { if (!got.equals(want)) throw new AssertionError(what + ": " + got); }
    public static void main(String[] a) {
        check(page(false, true), "intro 2,row 4", "off, owner");
        Page.last.click.run();
        System.out.println(Page.last.started.pkg + "/" + Page.last.started.cls);
        check(page(false, false), "intro 3", "off, second user");
        check(page(true, true), "intro 5,enter,settings", "on");
        check(page(true, false), "intro 3", "on, second user or guest: no row that changes the owner's Abyss");
        check(page(true, false, true), "intro 5,enter,settings", "on, owner's page built during a user switch");
        OffPage other = new OffPage(); Enter.system = false; Enter.on = true; other.onCreate(null);
        other.onResume(); // no Enter button and no audio callback on this page
    }
}
"""
with tempfile.TemporaryDirectory() as t:
    (Path(t) / "OffPage.java").write_text(probe)
    subprocess.run(["javac", "-nowarn", "-d", t, Path(t) / "OffPage.java"], check=True)
    target = subprocess.run(["java", "-cp", t, "OffPage"], check=True, stdout=subprocess.PIPE, text=True).stdout.strip()

package, name = target.split("/")
mod = abyss.parents[3] / "unica/mods/settings/SecSettings.apk"
# (the module's manifest is a patch, not a document of its own)
blocks = re.findall(r'<activity [^>]*(?<!/)>.*?</activity>', (mod / "AndroidManifest.xml").read_text(), re.S)
hits = [b for b in blocks if f'android:name="{name}"' in b.split(">", 1)[0]]
assert package == "com.android.settings" and len(hits) == 1 and 'android:exported="true"' in hits[0].split(">", 1)[0], target
fragment = re.search(r'FRAGMENT_CLASS" android:value="([^"]+)"', hits[0])[1]
smali = next(mod.glob("smali*/" + fragment.replace(".", "/") + ".smali")).read_text()
screen = re.search(r'xf = root \+ "/res/xml/(\w+)\.xml"', (abyss / "settings_entry.sh").read_text())[1]
assert '"' + screen + '"' in smali, fragment + " does not show " + screen
for res in sorted((abyss / "app/res").glob("values*/strings.xml")):
    names = {x.get("name") for x in ET.parse(res).getroot()}
    if "not_installed" in names:
        assert {"open_k4_settings", "not_owner"} <= names, str(res)
print("PASS Abyss off: owner gets the way to the switch, other users the owner-only text, on or off")
