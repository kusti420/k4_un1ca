"""Compile the real bridge with controlled framework events, without shipping the fakes."""
from pathlib import Path
from subprocess import run
from tempfile import TemporaryDirectory

fakes = {
    "android.os.Bundle": """
        private final java.util.Map<String,Object> values = new java.util.HashMap<>();
        public long getLong(String k) { return (long) values.getOrDefault(k, 0L); }
        public void putLong(String k, long v) { values.put(k,v); }
        public double getDouble(String k) { return (double) values.getOrDefault(k, 0.0); }
        public void putDouble(String k, double v) { values.put(k,v); }
        public void putBoolean(String k, boolean v) { values.put(k,v); }
        public boolean getBoolean(String k) { return (boolean) values.get(k); }
    """,
    "android.os.SemSystemProperties": """
        public static String value = "1";
        public static String get(String k) { return value; }
    """,
    "android.os.Process": """
        public static int uid = 1000;
        public static int myUid() { return uid; }
    """,
    "android.os.AsyncTask<P,V,R>": """
        public static Object THREAD_POOL_EXECUTOR = new Object();
        public static int submissions;
        private boolean cancelled;
        public void cancel(boolean force) { cancelled = true; }
        public boolean isCancelled() { return cancelled; }
        @SafeVarargs public final void executeOnExecutor(Object pool, P... args) {
            assert pool == THREAD_POOL_EXECUTOR;
            submissions++;
        }
        protected R doInBackground(P... args) { return null; }
        protected void onPostExecute(R result) {}
    """,
    "android.net.Uri": """
        public static Uri parse(String value) {
            assert value.equals("content://org.ichthys.abyss.energy"); return new Uri();
        }
    """,
    "android.content.pm.ResolveInfo": """
        public ResolveInfo activityInfo = this, applicationInfo = this;
        public int uid = 1000;
    """,
    "android.content.Context": """
        public android.content.pm.ResolveInfo target = new android.content.pm.ResolveInfo();
        public Intent started;
        public Context getPackageManager() { return this; }
        public android.content.pm.ResolveInfo resolveActivity(Intent i, int flags) { return target; }
        public Context getContentResolver() { return this; }
        public android.os.Bundle usage;
        public int calls;
        public android.os.Bundle call(android.net.Uri uri, String method, String arg, android.os.Bundle extras) {
            assert method.equals("usage") && arg == null;
            calls++;
            assert extras.getLong("end_ms") > extras.getLong("start_ms");
            return usage;
        }
        public void startActivity(Intent i) { started = i; }
    """,
    "android.content.Intent": """
        public android.os.Bundle extras;
        public Intent setClassName(String pkg, String cls) {
            assert pkg.equals("org.ichthys.abyss") && cls.equals(pkg + ".BatteryActivity"); return this;
        }
        public Intent putExtras(android.os.Bundle bundle) { extras = bundle; return this; }
    """,
    "android.view.View": """
        public static final int VISIBLE=0, GONE=8;
        public int visibility = -1;
        public android.content.Context context;
        public View(android.content.Context c) { context = c; }
        public android.content.Context getContext() { return context; }
        public OnClickListener listener;
        public interface OnClickListener { void onClick(View v); }
        public void setOnClickListener(OnClickListener l) { listener = l; }
        public void setVisibility(int value) { visibility = value; }
    """,
    "android.widget.TextView": "public int visibility; public void setVisibility(int v) { visibility=v; }",
    "android.util.Log": "public static void w(String tag, String message, Throwable e) { throw new AssertionError(e); }",
    "l7.c": """
        public Object b;
        public c(int id) {
            assert id == 14;
            b = java.util.Comparator.<com.samsung.android.sm.battery.entity.AppUsageEntity>
                    comparingDouble(item -> item.t).reversed();
        }
    """,
}
with TemporaryDirectory() as work:
    tmp = Path(work)
    files = [p for p in Path("src/stubs").rglob("*.java") if p.parent.name != "l7"]
    for typ, body in fakes.items():
        package, name = typ.rsplit(".", 1)
        p = tmp / (name.split("<")[0] + ".java")
        p.write_text(f'package {package}; @SuppressWarnings("unchecked") public class {name} {{ {body} }}')
        files.append(p)
    run(["javac", "-J-XX:ActiveProcessorCount=1", "--release", "11", "-d", tmp, *files,
         "src/AbyssBatteryRow.java", "test/Replay.java"], check=True)
    run(["java", "-XX:ActiveProcessorCount=1", "-ea", "-cp", tmp,
         "com.samsung.android.sm.battery.ui.graph.Replay"], check=True)
