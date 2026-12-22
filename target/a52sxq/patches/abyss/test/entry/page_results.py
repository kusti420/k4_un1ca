"""Run production Page result routing and picker launches with recreated Activity hosts."""
from pathlib import Path
import subprocess
import tempfile

src = Path(__file__).resolve().parents[2] / "app/src/org/ichthys/abyss"
page = (src / "Page.java").read_text()
mod = (src / "ModuleSettingsActivity.java").read_text()
caps = (src / "CapturesRows.java").read_text()
sec = (src / "SectionActivity.java").read_text()


def block(text, start, end):
    return text[text.index(start):text.index(end, text.index(start))]


def method(text, name):
    return block(text, name, "\n    }") + "\n    }\n"


fields = block(page, "    private static final int FIRST_REQUEST", "    private final LinearLayout mCol;")
fields += block(page, "    private final SparseArray<Result>", "    private TextView mLastTitle;")
routing = block(page, "    void registerResult(", "    void start(Intent i)")
launch = block(mod, "    private void pickUpdate()", "    private Set<String> newOrigins(")
launch += method(caps, "    private void saveToFile()")
actions = method(mod, "private void actions()")
build = method(caps, "void build(CharSequence title)")
# Keep each registration intact, including a block lambda's nested statements.
def registrations(body):
    lines = iter(body.splitlines(True))
    for line in lines:
        if "mPage.registerResult(" not in line:
            continue
        yield line
        if line.rstrip().endswith("-> {"):
            close = line[:len(line) - len(line.lstrip())] + "});"
            for nested in lines:
                yield nested
                if nested.rstrip() == close:
                    break
            else:
                raise ValueError("unterminated result callback")


bindings = "".join(registrations(actions + build))
for owner, key in [(mod, '"module:" + mMod.id'), (sec, '"section:" + s.id')]:
    assert f"mPage.restoreResults(savedInstanceState, {key});" in method(owner, "protected void onCreate(")
    assert "mPage.saveResults(out);" in method(owner, "protected void onSaveInstanceState(")
    assert "mPage.onActivityResult(requestCode, resultCode, data);" in method(owner, "protected void onActivityResult(")

fixture = """
import java.util.*;

class Replay {
    static class Bundle {
        final Map<String,Integer> ints = new HashMap<>();
        final Map<String,int[]> arrays = new HashMap<>();
        void putInt(String k, int v) { ints.put(k,v); }
        int getInt(String k, int d) { return ints.getOrDefault(k,d); }
        void putIntArray(String k, int[] v) { arrays.put(k,v.clone()); }
        int[] getIntArray(String k) { return arrays.get(k); }
    }
    static class SparseArray<T> extends HashMap<Integer,T> {}
    static class SparseIntArray extends TreeMap<Integer,Integer> {
        int get(int k, int d) { return getOrDefault(k,d); }
        void delete(int k) { remove(k); }
        int keyAt(int i) { return new ArrayList<>(keySet()).get(i); }
        int valueAt(int i) { return get(keyAt(i)); }
    }
    static class ActivityNotFoundException extends RuntimeException {}
    static class ModuleInstallActivity {}
    static class Intent {
        static final int ACTION_OPEN_DOCUMENT=1, ACTION_CREATE_DOCUMENT=2, CATEGORY_OPENABLE=3,
                EXTRA_TITLE=4, EXTRA_MIME_TYPES=5, FLAG_GRANT_READ_URI_PERMISSION=8;
        final int action;
        String data;
        int flags;
        Intent(int a) { action=a; }
        Intent(Activity a, Class<?> c) { action=c==ModuleInstallActivity.class ? 3 : -1; }
        Intent addCategory(int c) { return this; }
        Intent setType(String s) { return this; }
        Intent putExtra(int k,Object v) { return this; }
        Map<String,String> extras = new HashMap<>();
        Intent putExtra(String key,String value) { extras.put(key,value); return this; }
        String getStringExtra(String key) { return extras.get(key); }
        String getData() { return data; }
        Intent setData(String d) { data=d; return this; }
        Intent addFlags(int f) { flags |= f; return this; }
    }
    static class R {
        static class string {
            static int mod_no_picker, mod_cant_install, captures_file_name, captures_write_failed;
        }
    }
    static class Log { static void w(String tag,String message,Throwable e) {} }
    static class Toast {
        static final int LENGTH_SHORT=0;
        static Toast makeText(Activity a,int id,int length) { a.errors++; return new Toast(); }
        void show() {}
    }
    static class Activity {
        static final int RESULT_OK=-1;
        int request, errors, refreshes;
        RuntimeException failure;
        Intent intent;
        void startActivityForResult(Intent i, int code) {
            request = code;
            if (failure != null) throw failure;
            intent = i;
        }
        String getString(int id) { return "fixture"; }
        void recreate() { refreshes++; }
    }
    static class Page {
        Page(Activity host) { a=host; }
""" + fields + routing + """
    }
    static class Host extends Activity {
        static final String TAG = "fixture";
        static final String EXTRA_ID = "id";
        static class Module { String id; }
        final Module mMod = new Module();
        boolean mBusy;
        final Host mA = this;
        final Page mPage = new Page(this);
        int exports;
        Host(Bundle in, String owner) {
            mMod.id = owner.substring(owner.indexOf(':')+1);
            mPage.restoreResults(in, owner);
""" + bindings + """
        }
        Bundle save() {
            Bundle out = new Bundle();
            mPage.saveResults(out);
            return out;
        }
        int pending() { return mPage.mPending.size(); }
        void deliver(int code, int result, Intent i) { mPage.onActivityResult(code,result,i); }
        void onSaved(int code, Intent i) {
            if (code==RESULT_OK && i!=null && i.getData()!=null) exports++;
        }
""" + launch + """
    }

    static int checks;
    static List<String> failed = new ArrayList<>();
    static void check(boolean ok,String name) {
        checks++;
        if (!ok) failed.add(name);
    }
    public static void main(String[] args) {
        String owner="module:radio";
        Intent picked = new Intent(0).setData("content://fixture");
        Host a = new Host(null,owner);
        a.saveToFile();
        int code = a.request;
        a.deliver(code,-1,picked);
        a.deliver(code,-1,picked);
        check(a.exports==1 && a.pending()==0,"single use");
        a.failure = new ActivityNotFoundException();
        for (int i=0; i<32; i++) a.pickUpdate();
        check(a.pending()==0 && a.errors==32, "rollback failed launches");
        a.failure = null;
        a.saveToFile();
        int capture = a.request;
        a.pickUpdate();
        int update = a.request;
        Bundle state = a.save();
        Host b = new Host(state,owner);
        b.deliver(update,-1,picked);
        check(b.intent!=null && b.intent.action==3 && b.intent.flags==8
                && "content://fixture".equals(b.intent.data), "resume update");
        int install = b.request;
        check(install>update && install>capture, "fresh request id");
        b.deliver(capture,-1,picked);
        b.deliver(capture,-1,picked);
        check(a.exports==1 && b.exports==1 && b.pending()==1, "current capture owner");
        Host c = new Host(b.save(),owner);
        c.deliver(install,0,null);
        c.deliver(install,-1,picked);
        check(c.refreshes==0 && !c.mBusy && c.pending()==0,"cancel keeps edits and consumes result");
        Host unrelated = new Host(b.save(),owner);
        unrelated.deliver(install,-1,new Intent(0).putExtra(Host.EXTRA_ID,"other"));
        unrelated.deliver(install,-1,new Intent(0).putExtra(Host.EXTRA_ID,"radio"));
        check(unrelated.refreshes==0 && !unrelated.mBusy && unrelated.pending()==0,
                "unrelated install consumes request without refresh");
        Host same = new Host(b.save(),owner);
        same.deliver(install,-1,new Intent(0).putExtra(Host.EXTRA_ID,"radio"));
        check(same.refreshes==1 && same.mBusy && same.pending()==0,"same id refresh");
        Host installed = new Host(b.save(),owner);
        installed.deliver(install,-1,picked);
        installed.deliver(install,-1,picked);
        check(installed.refreshes==1 && installed.mBusy && installed.pending()==0 && b.refreshes==0,
                "successful install refreshes current host exactly once");
        for (String other : List.of("module:new","section:radio")) {
            Host d = new Host(state,other);
            d.saveToFile();
            d.deliver(capture,-1,picked);
            d.deliver(update,-1,picked);
            check(d.exports==0 && d.intent.action==2 && d.pending()==1,"owner mismatch "+other);
        }
        Host section = new Host(null,"section:music");
        section.saveToFile();
        Host restored = new Host(section.save(),"section:music");
        restored.deliver(section.request,-1,picked);
        check(restored.exports==1 && section.exports==0,"section export");
        Host cancel = new Host(state,owner);
        cancel.deliver(capture,0,null);
        cancel.deliver(update,0,null);
        cancel.deliver(update,-1,picked);
        check(cancel.exports==0 && cancel.intent==null && cancel.pending()==0,"cancel consumes");
        Host malformed = new Host(state,owner);
        malformed.deliver(update,-1,new Intent(0));
        malformed.deliver(capture,-1,null);
        check(malformed.pending()==0 && malformed.intent==null && malformed.exports==0,"missing URI");
        Host unavailable = new Host(state,owner);
        unavailable.mPage.mHandlers.remove(Page.SAVE_CAPTURES);
        unavailable.deliver(capture,-1,picked);
        check(unavailable.pending()==1 && unavailable.intent==null && unavailable.exports==0,
                "missing capture row consumes without rerouting");
        for (RuntimeException failure : List.of(new SecurityException(),new IllegalStateException())) {
            Host denied = new Host(state,owner);
            denied.failure = failure;
            try {
                denied.deliver(update,-1,picked);
                denied.saveToFile();
                denied.pickUpdate();
                check(denied.pending()==1 && denied.errors==3,"launch denied");
                denied.failure = null;
                denied.deliver(capture,-1,picked);
                check(denied.pending()==0 && denied.exports==1,"rollback preserves other requests");
            } catch (RuntimeException e) {
                failed.add("uncaught launch denial " + e.getClass());
            }
        }
        if (!failed.isEmpty()) throw new AssertionError(failed.toString());
        System.out.println("Page result routing checks passed: "+checks);
    }
}
"""

with tempfile.TemporaryDirectory() as tmp:
    path = Path(tmp) / "Replay.java"
    path.write_text(fixture)
    subprocess.run(["java", str(path)], check=True)
