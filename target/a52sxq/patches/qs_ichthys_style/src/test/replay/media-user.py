"""The media dock asks for the foreground user four times a second or more: one reflection lookup, never a cached user."""
from pathlib import Path
import re
import subprocess
import tempfile

if not __debug__:
    raise RuntimeError("run without -O")

SRC = Path(__file__).resolve().parents[2] / 'com/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock.java'
text = SRC.read_text()
end = text.index('    private boolean ownsMedia()')
method = text.index('    private static int foregroundUser()')
field = text.find('    private static java.lang.reflect.Method currentUserMethod;')
block = text[field if 0 <= field < method else method:end]
assert block.count('ActivityManager.class.getMethod(') == 1
block = block.replace('ActivityManager.class.getMethod(', 'lookup().getMethod(')

JAVA = '''public class MediaUser {
    static final class Log { static void w(String a, String b, Throwable t) {} }
    static final class ShoalQs { static final String TAG = "t"; }
    public static final class ActivityManager {
        static int user; static boolean fail;
        public static int getCurrentUser() { if (fail) throw new SecurityException(); return user; }
    }
    static int lookups;
    static Class<?> lookup() { lookups++; return ActivityManager.class; }
''' + block + '''
    public static void main(String[] args) {
        for (int i = 0; i < 40; i++) {
            ActivityManager.user = i % 3 == 0 ? 0 : 10;
            if (foregroundUser() != ActivityManager.user) throw new AssertionError("stale user");
        }
        if (lookups != 1) throw new AssertionError("40 calls made " + lookups + " method lookups");
        ActivityManager.fail = true;
        if (foregroundUser() != -1) throw new AssertionError("failure must answer -1");
        ActivityManager.fail = false;
        if (foregroundUser() != ActivityManager.user) throw new AssertionError("no recovery");
        System.out.println("PASS media dock foreground user: 1 lookup, user read every call");
    }
}
'''
with tempfile.TemporaryDirectory() as tmp:
    source = Path(tmp) / 'MediaUser.java'
    source.write_text(JAVA)
    subprocess.run(['javac', '-d', tmp, str(source)], check=True)
    subprocess.run(['java', '-cp', tmp, 'MediaUser'], check=True)
