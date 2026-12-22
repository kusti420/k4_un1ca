"""Replay the actual installer lifecycle with independently drained writer and UI queues."""
from pathlib import Path
import subprocess
import tempfile

source = (Path(__file__).resolve().parents[1] /
          "src/org/ichthys/abyss/ModuleInstallActivity.java").read_text()
state = source[source.index("    private static final String TAG"):source.index("    private String displayName")]
action = source[source.index("    private void install()"):source.index("    /** Build metadata")]
cancel = next(line for line in source.splitlines() if "R.string.cancel" in line)
start = source[source.index("        Map<String, Object> start ="):source.index("        if (start == null)")]
assert "this::install" in source
trial = r"""
import java.io.*;
import java.util.*;
import java.util.function.Consumer;
class Trial {
    static final Queue<Runnable> writer = new ArrayDeque<>(), ui = new ArrayDeque<>();
    static int checks, failures, commits, reloads;
    static boolean fail;
    static void check(boolean ok, String name) {
        checks++;
        if (!ok) { System.out.println("FAIL " + name); failures++; }
    }
    static class Thread {
        Runnable work;
        Thread(Runnable r, String name) { work = r; }
        void start() { writer.add(work); }
    }
    static class Handler {
        Handler(Object loop) {}
        boolean post(Runnable r) { return ui.add(r); }
    }
    static class Looper { static Object getMainLooper() { return null; } }
    static class Bundle {}
    static class Uri { Uri getData() { return this; } }
    static class Log { static void w(String tag, String message, Throwable t) {} }
    static class R { static class string {
        static int mod_checking=1, cancel=2, mod_installed=3, mod_install_failed=4;
    } }
    static class Toast {
        static int LENGTH_LONG;
        static Toast makeText(Activity a, Object s, int d) { return new Toast(); }
        void show() {}
    }
    interface OnBackInvokedCallback { void onBackInvoked(); }
    static class OnBackInvokedDispatcher {
        static final int PRIORITY_DEFAULT = 0;
        OnBackInvokedCallback callback;
        void registerOnBackInvokedCallback(int priority, OnBackInvokedCallback c) { callback=c; }
        void unregisterOnBackInvokedCallback(OnBackInvokedCallback c) { if (callback == c) callback=null; }
    }
    static class Intent {
        Map<String,String> extras = new HashMap<>();
        Intent putExtra(String key, String value) { extras.put(key,value); return this; }
    }
    static class Activity {
        Intent resultData;
        static final int RESULT_OK = -1;
        int result, finished, delivered;
        boolean destroyed;
        Object retained;
        final OnBackInvokedDispatcher dispatcher = new OnBackInvokedDispatcher();
        OnBackInvokedDispatcher getOnBackInvokedDispatcher() { return dispatcher; }
        void gesture() { if (dispatcher.callback != null) dispatcher.callback.onBackInvoked(); else finish(); }
        void onBackPressed() { finish(); }
        void onCreate(Bundle b) {}
        Object onRetainNonConfigurationInstance() { return null; }
        Object getLastNonConfigurationInstance() { return retained; }
        void onDestroy() { destroyed=true; }
        boolean isDestroyed() { return destroyed; }
        boolean isFinishing() { return finished > 0; }
        void runOnUiThread(Runnable r) { ui.add(r); }
        String getString(int n, Object... args) { return String.valueOf(n); }
        Uri getIntent() { return new Uri(); }
        void setResult(int r, Intent data) { result=r; resultData=data; }
        void finish() { if (++finished == 1) delivered=result; }
    }
    static class LinearLayout {
        Consumer<Object> cancel;
        boolean progress;
        void removeAllViews() { cancel=null; progress=false; }
        void addView(ProgressBar p, Object params) { progress=true; }
    }
    static class ProgressBar {
        ProgressBar(Activity a) {}
        void setIndeterminate(boolean b) {}
    }
    static class ModuleUi {
        static LinearLayout page(Activity a, boolean secure) { return new LinearLayout(); }
        static void title(LinearLayout col, String s) {}
        static Object lp(Activity a, int margin) { return null; }
        static void button(LinearLayout col, String s, Consumer<Object> c, int pad) { col.cancel=c; }
        static class SettingsForm {
            boolean valid=true;
            boolean validate() { return valid; }
            Map<String,Object> draft() { return Map.of("chosen", "07", "cleared", ""); }
            Map<String,Object> values() { return Map.of("chosen", 7); }
        }
    }
    static class ModuleSettingsActivity {
        static final String EXTRA_ID = "id";
        static Map<String,Object> readForForm(ModuleStore store, ModuleSpec spec) { return Map.of(); }
    }
    static class ModulePackage {}
    static class ModuleSpec { String name="test", id="test"; }
    static class ModuleStore {
        static class Installed {}
        static String ROOT=".";
        ModuleStore(File f) {}
        void install(ModulePackage p, ModuleSpec s, Map<String,Object> vals, String approval,
                String file, long now, Installed old) throws IOException {
            check("touch".equals(approval) && vals.equals(Map.of("chosen", 7)), "approved snapshot");
            if (fail) throw new IOException("refused");
            commits++;
        }
    }
    static class ModuleInstallActivity extends Activity {
STATE
        String displayName(Uri u) { return "picked"; }
        void load(Uri u) { reloads++; }
        Map<String,Object> inputs;
        void show(ModulePackage p, ModuleSpec spec, ModuleStore.Installed old) {
            ModuleStore store=new ModuleStore(new File("."));
START
            inputs=start;
            mCol.removeAllViews();
            mSpec=spec; mPkg=p; mOld=old; mForm=new ModuleUi.SettingsForm();
CANCEL
        }
ACTION
    }
    static ModuleInstallActivity ready() {
        var a = new ModuleInstallActivity();
        a.onCreate(null);
        writer.clear(); // model the original check succeeding by delivering show directly
        a.show(new ModulePackage(), new ModuleSpec(), null);
        return a;
    }
    static void drain(Queue<Runnable> q) { while (!q.isEmpty()) q.remove().run(); }
    static void leave(ModuleInstallActivity a, int how) {
        if (how==0) a.mCol.cancel.accept(null);
        if (how==1) a.onBackPressed();
        if (how==2) a.gesture();
    }
    public static void main(String[] args) {
        for (int i=0; i<3; i++) {
            var a=ready();
            leave(a,i);
            a.install(); // hold timer delivered after cancellation
            check(a.finished==1 && a.delivered==0 && writer.isEmpty(), "preapproval " + i);
            writer.clear();
        }
        var invalid=ready();
        invalid.mForm.valid=false;
        invalid.install();
        check(writer.isEmpty() && invalid.mCol.cancel!=null, "invalid remains editable");
        for (int timing=0; timing<4; timing++) for (int route=0; route<3; route++)
            for (boolean failure : new boolean[]{false,true}) {
                commits=reloads=0; fail=failure;
                String tag="time="+timing+" route="+route+" failure="+failure;
                var a=ready();
                String expected="module-"+timing+"-"+route;
                a.mSpec.id=expected;
                Consumer<Object> stale=a.mCol.cancel;
                a.install(); a.install();
                check(writer.size()==1 && a.mCol.progress && a.mCol.cancel==null, "busy "+tag);
                if (route==0) stale.accept(null); else leave(a,route);
                check(a.finished==0, "cannot cancel "+tag);
                if (timing>0) {
                    if (timing==2) drain(writer);
                    Object keep=a.onRetainNonConfigurationInstance();
                    a.onDestroy();
                    if (timing==3) { drain(writer); drain(ui); }
                    var b=new ModuleInstallActivity();
                    b.retained=keep; b.onCreate(new Bundle());
                    if (timing!=3) {
                        b.gesture(); b.onBackPressed();
                        check(b.finished==0 && b.mCol.progress, "rebound busy "+tag);
                    }
                    check(a.finished==0, "detached "+tag);
                    if (timing==1) {
                        Object next=b.onRetainNonConfigurationInstance();
                        b.onDestroy();
                        b=new ModuleInstallActivity();
                        b.retained=next; b.onCreate(new Bundle());
                        check(b.mCol.progress, "second rotation "+tag);
                    }
                    a=b;
                }
                drain(writer); drain(ui);
                check(reloads==0, "no package reload "+tag);
                if (failure) {
                    check(a.resultData==null && commits==0 && a.finished==0 && a.mCol.cancel!=null && !a.mCol.progress,
                            "refusal editable "+tag);
                    check(a.inputs!=null && a.inputs.equals(Map.of("chosen","07","cleared","")), "draft "+tag);
                    if (a.mCol.cancel!=null) {
                        fail=false; a.install(); drain(writer); drain(ui);
                        check(commits==1 && a.delivered==-1, "approved retry "+tag);
                    }
                } else check(commits==1 && a.finished==1 && a.delivered==-1, "published result "+tag);
                check(a.resultData!=null && expected.equals(a.resultData.extras.get(ModuleSettingsActivity.EXTRA_ID)),
                        "installed module id "+tag);
            }
        System.out.println("Installer lifecycle "+checks+" checks, "+failures+" failures");
        if (failures>0) throw new AssertionError();
    }
}
""".replace("START", start).replace("STATE", state).replace("ACTION", action).replace("CANCEL", cancel)
with tempfile.TemporaryDirectory() as tmp:
    java = Path(tmp) / "Trial.java"
    java.write_text(trial)
    subprocess.run(["javac", "-J-XX:ActiveProcessorCount=1", "--release", "17", str(java)], check=True)
    subprocess.run(["java", "-XX:ActiveProcessorCount=1", "-cp", tmp, "Trial"], check=True)
