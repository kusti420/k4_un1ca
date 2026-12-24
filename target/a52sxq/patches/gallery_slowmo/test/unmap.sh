#!/usr/bin/env bash
# The offline render's shared frames: unmapped once, after the session and the last reader, whatever failed before.
set -euo pipefail
cd "$(dirname "$0")/.."
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
java=${SOURCE:-SlowMoExport.java}
{
cat <<'JAVA'
class Unmap {
    static String log = ""; static final String TAG = "t";
    static class Log { static void w(String t, String m, Throwable e) {} }
    static class ByteBuffer {}
    static class android {
        static class os {
            static class IBinder {}
            static class Parcel { void recycle() {} }
            static class SharedMemory { static boolean bad; void close() { log += "close "; } static void unmap(ByteBuffer b) { log += "unmap "; if (bad) throw new IllegalStateException(); } }
        }
    }
    static boolean dead;
    static Object req() { return null; }
    static android.os.Parcel call(android.os.IBinder s, int c, Object d) { log += "session "; if (dead) throw new IllegalStateException("dead"); return new android.os.Parcel(); }
    static String run(android.os.IBinder ses, android.os.SharedMemory shm, ByteBuffer map) {
        log = "";
JAVA
sed -n '/private void renderOffline(/,/^    }$/p' "$java" | sed -n '/^        } finally {$/,/^        }$/ { /^            /p; }'
cat <<'JAVA'
        return log.trim();
    }
    static void is(String got, String want) { if (!got.equals(want)) throw new AssertionError("'" + got + "', wanted '" + want + "'"); }
    public static void main(String[] a) {
        android.os.IBinder s = new android.os.IBinder(); android.os.SharedMemory m = new android.os.SharedMemory(); ByteBuffer b = new ByteBuffer();
        is(run(s, m, b), "session unmap close");
        dead = true; is(run(s, m, b), "session unmap close"); dead = false;
        is(run(null, m, b), "unmap close");
        is(run(null, m, null), "close");
        is(run(null, null, null), "");
        android.os.SharedMemory.bad = true; is(run(s, m, b), "session unmap close");
        System.out.println("Gallery slow motion: render frames unmapped in 6 endings");
    }
}
JAVA
} > "$work/Unmap.java"
java -XX:ActiveProcessorCount=1 "$work/Unmap.java"
python3 -I - "$java" save_smali/SlowMoExport.smali <<'PY'
import re, sys
text = open(sys.argv[1]).read()
render = text.split("private void renderOffline(")[1].split("\n    }\n")[0]
# A reader that keeps the buffer, or runs on another thread, would crash the process after the unmap.
code = re.sub(r"//.*", "", render)
uses = re.findall(r"(\w+)\((?=mem\b)", code)
if set(uses) != {"decodeSection", "encodeFrame"} or len(re.findall(r"\bmem\b", code)) != len(uses) + 2:
    sys.exit("a new user of the mapped frames in renderOffline: check that it is done before the unmap")
if "Thread" in re.sub(r"//.*", "", text.split("private int decodeSection(")[1].split("private int mQueued;")[0]):
    sys.exit("frames read on another thread")
smali = open(sys.argv[2]).read()
body, = re.findall(r"^\.method private blacklist renderOffline\(.*?^\.end method", smali, re.S | re.M)
if body.count("SharedMemory;->close()V") < 1 or body.count("SharedMemory;->unmap(") < 2:  # normal and failed render
    sys.exit("packaged render does not unmap: run build_save.sh")
PY
