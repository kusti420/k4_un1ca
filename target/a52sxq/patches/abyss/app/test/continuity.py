"""Run NetLogService's real sampler with deterministic counters and elapsed time."""
from pathlib import Path
import subprocess
import tempfile

source = (Path(__file__).resolve().parents[1] / "src/org/ichthys/abyss/NetLogService.java").read_text()
sample = source[source.index("private void sample()"):source.index("// ---- path probe")]
host = """
import java.io.File;
import java.util.*;

class Replay {
    File dir = new File(".");
    boolean running = true;
    static int i, gap;
    static long now;
    static String links;
    static class Thread {
        static void sleep(int ms) throws InterruptedException {
            if (++i == links.length()) throw new InterruptedException();
            now += ms + (i == gap ? 30000 : 3);
        }
    }
    static class SystemClock { static long elapsedRealtime() { return now; } }
    static class NetLog {
        static String now() { return ""; }
        static void append(Object... args) {}
        static void cap(Object... args) {}
    }
    String physicalDefault() {
        return switch (links.charAt(i)) {
            case '-' -> null;
            case '!' -> throw new RuntimeException("lost");
            case 'c' -> "rmnet0";
            default -> "wlan0";
        };
    }
    int[] tx, rx;
    Map<String,long[]> counters() {
        if (links.charAt(i) == '?') return Map.of();
        long[] row = {rx[i], tx[i], 100, 100};
        return Map.of("wlan0", row, "rmnet0", row);
    }
    List<Integer> marks = new ArrayList<>();
    void mark(String kind, String what) { marks.add(i); }
    int failed;
    void check(String label, String path, int pause, int[] sends, int[] receives, Integer... expected) {
        i = -1; now = 20000; links = path; gap = pause; tx = sends; rx = receives;
        marks.clear();
        sample();
        if (!marks.equals(Arrays.asList(expected))) {
            System.err.println(label + " got " + marks + " expected " + Arrays.toString(expected));
            failed++;
        }
    }
    public static void main(String[] args) { new Replay().test(); }
    void test() {
        int[] txs = {0,3,5,5,5,5,5}, quiet = new int[10], reply = {0,0,0,1,1,1,1};
        check("reported reconnect", "www---w", -1, txs, reply);
        check("reply", "wwwwwww", -1, txs, reply);
        check("stall and cooldown", "wwwwww", -1, new int[]{0,3,5,5,10,15}, quiet, 3);
        check("suspend", "wwww", 2, txs, quiet);
        check("lost sample", "ww!ww", -1, new int[]{0,3,5,5,6}, quiet);
        check("missing counters", "www???w", -1, txs, quiet);
        check("handover", "wccc", -1, txs, quiet);
        check("counter reset", "wwww", -1, new int[]{5,0,4,10}, quiet);
        check("unsupported rx", "wwww", -1, txs, new int[]{-1,-1,-1,-1});
        check("fresh window", "www-wwww", -1, new int[]{0,3,5,5,10,12,15,15}, quiet, 7);
        check("resume", "wwwwww", 2, new int[]{0,3,5,7,10,10}, quiet, 5);
        if (failed != 0) throw new AssertionError(failed + " failed");
        System.out.println("11 NetLog sample continuity cases passed");
    }
""" + sample + "}"
with tempfile.TemporaryDirectory() as work:
    java = Path(work) / "Replay.java"
    java.write_text(host)
    subprocess.run(["java", "-XX:ActiveProcessorCount=1", "-Xmx192m", str(java)], check=True)
