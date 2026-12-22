"""Fresh process simulation against production guard and strikes, with real temporary guard files."""
from pathlib import Path
import re
import subprocess
import tempfile

src = Path(__file__).resolve().parents[2] / "com/android/systemui/samsung/quicksetting/shoal"


def source(name):
    return (src / (name + ".java")).read_text()


guard = re.sub(r'(?m)^(?:package|import android\.).*;$', '', source('ShoalGuard'))
# Inject an I/O failure at the byte read only. The prior file and writable parent
# directory stay real, so replacing a good record on failure is observable.
assert guard.count('Files.readAllBytes(') == 1
guard = guard.replace('Files.readAllBytes(', 'readBytes(')
strikes = re.sub(r'(?m)^(?:package|import) .*;$', '', source('ShoalStrikes'))
probe = 'import java.util.ArrayList;\n' + guard.rstrip()[:-1] + """
    static class Settings {
        static class Global {
            static int mode, attempts, boot;
            static String value;
            static String BOOT_COUNT = "boot_count";
            static int getInt(ContentResolver cr, String k, int d) {
                return boot;
            }
            static boolean hide;
            static String getString(ContentResolver cr, String k) {
                if (hide) {
                    hide = false;
                    throw new IllegalStateException();
                }
                return value;
            }
            static boolean putString(ContentResolver cr, String k, String v) {
                attempts++;
                if (mode == 1)
                    return false;
                if (mode == 2)
                    throw new IllegalStateException();
                if (mode != 3)
                    value = v;
                if (mode == 4)
                    hide = true;
                return true;
            }
        }
    }
    static class Context {
        ContentResolver getContentResolver() {
            return new ContentResolver();
        }
        Context createDeviceProtectedStorageContext() {
            return this;
        }
        File getFilesDir() {
            return dir;
        }
    }
    static class ContentResolver {}
    static class Log {
        static void e(Object... a) {}
        static void w(Object... a) {}
    }
    static class Looper {
        static Object getMainLooper() {
            return null;
        }
    }
    static class Handler {
        Handler(Object l) {}
        void postDelayed(Runnable task, long ms) {}
    }
    static class SystemClock {
        static long now;
        static long elapsedRealtime() {
            return ++now;
        }
    }
    static class SystemProperties {
        static String val = "shoal";
        static boolean writable;
        static String get(String k, String d) {
            return val;
        }
        static void set(String k, String v) {
            if (!writable)
                throw new SecurityException();
            val = v;
        }
    }
    static class ShoalQs {
        static String PROP_STYLE = "", STYLE_OFF = "off", TAG = "";
    }
    static class ShoalSplit {
        static int restored;
        static void restore(ContentResolver cr) {
            restored++;
        }
    }
    static class android {
        static class os {
            static class Process {
                static void killProcess(int pid) {
                    throw new AssertionError();
                }
                static int myPid() {
                    return 0;
                }
            }
        }
    }
    static File dir;
    static boolean failRead;
    static byte[] readBytes(java.nio.file.Path path) throws java.io.IOException {
        if (failRead) {
            failRead = false;
            throw new java.io.IOException("transient read failure");
        }
        return Files.readAllBytes(path);
    }
    static boolean start() {
        begun = false;
        off = false;
        file = null;
        strikes = null;
        Thread.setDefaultUncaughtExceptionHandler(null);
        boolean result = begin(new Context());
        Thread.setDefaultUncaughtExceptionHandler(null);
        return result;
    }
    static void check(boolean b, String step) {
        if (!b)
            throw new AssertionError(step);
    }
    static void trigger(int mode, boolean blamed) {
        Settings.Global.boot++;
        Settings.Global.mode = mode;
        Settings.Global.value = null;
        Settings.Global.attempts = ShoalSplit.restored = 0;
        for (int i = 0; i < 3; i++) {
            check(start(), "premature guard");
            if (blamed) {
                Throwable t = new Throwable();
                t.setStackTrace(new StackTraceElement[] {new StackTraceElement(
                    "com.android.systemui.samsung.quicksetting.shoal.Test", "foo", "Test.java", 5)});
                crashed(t);
            }
        }
        check(!start(), "guard failed");
        check(!begin(new Context()), "second attach allowed in failed process");
        check(Settings.Global.attempts == 1, "unexpected attempts");
    }
    static void readRecovery() throws Exception {
        java.nio.file.Path path = new File(dir, FILE).toPath();
        Settings.Global.boot++;
        check(Files.notExists(path) && start(), "first start rejected");
        check(ShoalStrikes.parse(Files.readString(path)).pending, "first start unrecorded");
        for (String invalid : new String[] {"boot=invalid", "x".repeat(4097)}) {
            Files.writeString(path, invalid);
            check(start() && ShoalStrikes.parse(Files.readString(path)).pending, "invalid record fallback lost");
        }
        for (boolean blamed : new boolean[] {false, true}) {
            trigger(1, blamed); // a disable failed, so a valid record already warrants a retry
            String before = Files.readString(path);
            Settings.Global.mode = 0;
            failRead = true;
            check(start() && !failRead, "guard read error stopped panel or missed fault");
            check(before.equals(Files.readString(path)), "read error replaced strikes");
            healthy();
            deliberate();
            check(before.equals(Files.readString(path)), "deferred callback replaced strikes");
            check(!start() && "1".equals(Settings.Global.value), "next start missed guard retry");
            Settings.Global.value = null;
            deliberate();
            check(start(), "manual recovery after read retry");
        }
    }
    public static void main(String[] args) throws Exception {
        dir = new File(args[0]);
        readRecovery();
        for (boolean blamed : new boolean[] {false, true}) {
            for (int mode = 0; mode < 5; mode++) {
                trigger(mode, blamed);
                Settings.Global.mode = 0;
                boolean enabled = start();

                check(!enabled, "lost guard history");
                check(Settings.Global.attempts == (mode == 0 || mode == 4 ? 1 : 2), "retry missing");
                check("1".equals(Settings.Global.value), "no marker");
                check(ShoalSplit.restored > 0, "shade not restored");
                Settings.Global.value = null;
                deliberate();
                check(start(), "manual reenable rejected after persisted guard");
                trigger(mode, blamed);
                // A real user style change while SystemUI is running on Samsung's panel.
                Settings.Global.mode = 0;
                Settings.Global.value = null;
                deliberate();
                check(start(), "manual reenable rejected after failed marker");
                SystemProperties.writable = true;
                trigger(1, blamed);
                check(SystemProperties.val.equals("off"), "property fallback lost");
                SystemProperties.writable = false;
                SystemProperties.val = "shoal";
                check(start(), "explicit style enable after fallback");
                trigger(1, blamed);
                Settings.Global.boot++;
                check(start(), "boot did not reset");
            }
        }
    }
}
""" + strikes
with tempfile.TemporaryDirectory() as tmp:
    path = Path(tmp) / "ShoalGuard.java"
    path.write_text(probe)
    subprocess.run(["java", "-XX:ActiveProcessorCount=1", path, tmp], check=True)
print("Shoal crash guard: early deaths, panel crashes, marker retries, property fallback and re-enable passed")
