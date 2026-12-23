"""Host dispatcher microbenchmark. Run fair-run 1 1 python3 -B test/bench_events.py.

Measures hot K4Events dispatch time and current-thread heap allocations on
OpenJDK, including history and actual rules in lab.
Android listener delivery, persistence, geometry measurement, IPC, scheduled
tasks, device power and startup costs are outside these numbers. Disabled
geometry calls are synthetic probes; no callback source runs when disabled.
"""
import limits
from pathlib import Path
import subprocess
import sys
import tempfile

sys.dont_write_bytecode = True
from test_events import STUBS

UI = Path(__file__).resolve().parents[1] / "src/ui"
PACKAGE = "com.android.systemui.k4"
PROBE = r"""
import android.content.Context;
import android.os.Handler;
import com.sun.management.ThreadMXBean;
import java.lang.management.ManagementFactory;
import java.util.Arrays;
import java.util.Locale;

class Probe {
    static final int WARMUP=7, SAMPLES=11;
    static volatile int checksum;
    static final ThreadMXBean heap=ManagementFactory.getPlatformMXBean(ThreadMXBean.class);
    static final long tid=Thread.currentThread().getId();
    static long allocated(){
        long bytes=heap.getThreadAllocatedBytes(tid);
        if(bytes<0) throw new IllegalStateException("Host allocation counter unavailable");
        return bytes;
    }
    static final String[] KEYS={"wifi","wifi_network","data","sim","wifi_network","wifi_network",
        "call","call","charging","thermal","battery","thermal","charging","data","data","battery"};
    static final String[] VALUES={"on","connected","connected","present","disconnected","connected",
        "active","idle","on","2","low","1","off","disconnected","connected","normal"};

    // Identical input generation and observable result for control and geometry.
    static long geometry(boolean dispatch,int n,int seed) {
        int count=0;
        long start=System.nanoTime();
        for(int i=0;i<n;i++) {
            boolean bad=((i+seed)&255)==0;
            if(dispatch) K4Events.geometry(bad);
            if(bad) count++;
        }
        checksum=count;
        return System.nanoTime()-start;
    }

    static long mixed(int n,int seed) {
        K4Network.Sink sink=K4Network.live;
        long start=System.nanoTime();
        for(int i=0;i<n;i++) {
            int k=(i+seed)&15;
            sink.event(KEYS[k],VALUES[k]);
        }
        return System.nanoTime()-start;
    }

    static double median(long[] samples,int n) {
        Arrays.sort(samples);
        return (double)samples[SAMPLES/2]/n;
    }

    public static void main(String[] args) {
        boolean enabled=!"off".equals(args[0]);
        boolean lab="lab".equals(args[0]);
        assert lab==K4Catalog.LAB;
        Context c=new Context();
        K4Events.init(c);
        if(enabled && !lab) K4Events.command("start");
        Handler.drain();
        assert K4Events.awake()==enabled;
        assert K4Network.count==(enabled?1:0) && K4Watch.count==K4Network.count;
        if(heap==null || !heap.isThreadAllocatedMemorySupported())
            throw new IllegalStateException("Requires OpenJDK thread allocation accounting");
        if(!heap.isThreadAllocatedMemoryEnabled()) heap.setThreadAllocatedMemoryEnabled(true);
        int n=enabled ? 16384 : 1048576;
        long[] controlBytes=new long[SAMPLES], hookBytes=new long[SAMPLES], mixedBytes=new long[SAMPLES];
        long[] control=new long[SAMPLES], hook=new long[SAMPLES], events=new long[SAMPLES];
        for(int i=-WARMUP;i<SAMPLES;i++) {
            int slot=Math.max(i,0);
            long before=allocated();
            control[slot]=geometry(false,n,i);
            controlBytes[slot]=allocated()-before;
            assert checksum==n/256;
            before=allocated();
            hook[slot]=geometry(true,n,i);
            hookBytes[slot]=allocated()-before;
            assert checksum==n/256;
            if(enabled) {
                before=allocated();
                events[slot]=mixed(n,i);
                mixedBytes[slot]=allocated()-before;
            }
        }
        android.os.Bundle snapshot=K4Events.command("snapshot");
        if(enabled) {
            String history=snapshot.get("events");
            assert history.length()<=32768 && history.contains("\tdata\tdisconnected\t");
            assert snapshot.containsKey("rules")==lab;
            if(lab) assert snapshot.get("rules").contains("\tstatus_icons\t");
            K4Events.geometry(true);
            assert K4Events.command("snapshot").get("events").contains("\tstatus_icons\tbad\t");
        } else assert !snapshot.containsKey("events") && !snapshot.containsKey("rules");
        K4Events.command("clear");
        Handler.drain();
        assert K4Network.count==0 && K4Watch.count==0 && Handler.alarm==null;
        System.out.printf(Locale.ROOT,
            "%s median ns/call (batches=%d x %d): input-only=%.2f geometry=%.2f mixed=%s%n",
            args[0],SAMPLES,n,median(control,n),median(hook,n),
            enabled ? String.format(Locale.ROOT,"%.2f",median(events,n)) : "no listeners");
        System.out.printf(Locale.ROOT,
            "%s median allocated bytes/call input-only=%.2f geometry=%.2f mixed=%s%n",
            args[0],median(controlBytes,n),median(hookBytes,n),
            enabled ? String.format(Locale.ROOT,"%.2f",median(mixedBytes,n)) : "no listeners");
    }
}
"""


def run():
    with tempfile.TemporaryDirectory() as work:
        paths = [UI / "K4Events.java", UI / "K4Rules.java", UI / "K4Baseline.java"]

        def write(name, body):
            package, cls = name.rsplit(".", 1)
            path = Path(work) / (cls + ".java")
            path.write_text(f"package {package};\n{body}")
            paths.append(path)

        for name, body in STUBS.items():
            if name == PACKAGE + ".Mock":
                # Keep the fake framework endpoints only. No stub catalog/rules.
                body = (body[:body.index("class K4Catalog")] +
                        body[body.index("class K4Network"):body.index("class Check")])
                write(PACKAGE + ".Probe", PROBE)
            elif name == "android.os.Handler":
                body = body.replace("if(ms!=20)", "if(ms<1)")
            elif name == "android.os.SystemClock":
                body = "public class SystemClock {public static long elapsedRealtime(){return System.nanoTime()/1000000;}}"
            write(name, body)

        catalog = (UI / "K4Catalog.java").read_text()
        # Only the lab selector changes, in a temporary copy of the real catalog.
        start = catalog.index("static final boolean LAB")
        catalog = (catalog[:start] + 'static final boolean LAB = Boolean.getBoolean("lab")'
                   + catalog[catalog.index(";", start):])
        cat = Path(work) / "K4Catalog.java"
        cat.write_text(catalog)
        limits.run(["javac", "-J-XX:ActiveProcessorCount=1", "-sourcepath", str(UI.parent/"shared"), "-implicit:none", "--release", "11",
                        "-d", work, *paths, cat], check=True)
        for mode in ("off", "on", "lab"):
            limits.run(["java", "-ea", "-XX:ActiveProcessorCount=1", "-XX:+UseSerialGC",
                            "-Xms64m", "-Xmx64m", "-Dlab=" + str(mode == "lab").lower(),
                            "-cp", work, PACKAGE + ".Probe", mode], check=True)


if __name__ == "__main__":
    run()
