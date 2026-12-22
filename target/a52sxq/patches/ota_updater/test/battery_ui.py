"""Run MainActivity's install UI with deterministic battery changes and a reboot spy."""
from pathlib import Path
import hashlib
import subprocess
import sys
import tempfile

module = Path(sys.argv[1]) if len(sys.argv) > 1 else Path(__file__).resolve().parents[1]
src = (module / "src/com/android/systemupdater/MainActivity.java").read_text()
print("MainActivity sha256", hashlib.sha256(src.encode()).hexdigest(), flush=True)
methods = src[src.index("    private void confirmInstall"):src.index("    /** FotaMenuProvider")]
fixture = r"""
import java.io.IOException;
class Replay {
    interface Click { void run(int x, int y); }
    Click click;
    Runnable later;
    String title;
    int waits, calls;
    boolean rejectAtQueue;
    static class AlertDialog {
        Replay ui;
        AlertDialog(Replay ui) { this.ui=ui; }
        static class Builder {
            Replay ui;
            Builder(Replay ui) { this.ui=ui; }
            Builder setTitle(String s) { ui.title=s; return this; }
            Builder setMessage(String s) { return this; }
            Builder setPositiveButton(String s, Click c) { ui.click=c; return this; }
            Builder setNegativeButton(String s, Click c) { return this; }
            Builder setView(int v) { return this; }
            Builder setCancelable(boolean v) { return this; }
            AlertDialog create() { return new AlertDialog(ui); }
            void show() {}
        }
        void show() { ui.waits++; }
        void dismiss() { ui.waits--; }
        void setCanceledOnTouchOutside(boolean b) {}
    }
    static class BatteryManager {
        static int BATTERY_PROPERTY_CAPACITY=1;
        int level;
        boolean plugged;
        int getIntProperty(int k) { return level; }
        boolean isCharging() { return plugged; }
    }
    BatteryManager b=new BatteryManager();
    BatteryManager getSystemService(Class<?> c) { return b; }
    static class InstallPower { static int MIN_PERCENT=30; }
    static class Ota {
        static class Meta { String version="v"; }
        static class LowBatteryException extends IOException {}
        static class Reason { String text(Replay r) { return ""; } }
        static Reason installFailure(Exception e) { return new Reason(); }
        static boolean installPowerOk(Replay r) { return r.b.level>=30 || r.b.plugged; }
        static void installAndReboot(Replay r, Meta accepted) throws LowBatteryException {
            if (accepted!=r.shown || r.waits!=1) throw new AssertionError("offer or wait changed");
            r.calls++;
            if (r.rejectAtQueue) throw new LowBatteryException();
        }
    }
    Replay main=this;
    Ota.Meta shown=new Ota.Meta(), meta=shown;
    void postDelayed(Runnable r,int ms) {
        if (ms!=400 || later!=null) throw new AssertionError("delay");
        later=r;
    }
    int res(String s,String t) { return 1; }
    String str(String s,Object...a) { return s; }
    static int failed, total;
    void run(String name,int level,boolean start,boolean tap,boolean end,boolean reject) {
        total++;
        b.level=level; b.plugged=start; rejectAtQueue=reject;
        confirmInstall();
        boolean prompt=level>=30 || start;
        boolean schedule=prompt && (level>=30 || tap);
        boolean request=schedule && (level>=30 || end);
        boolean ok=(click!=null)==prompt && (later==null) && waits==0 && calls==0;
        meta=new Ota.Meta(); // A refresh cannot substitute the accepted offer.
        b.plugged=tap;
        if (click!=null) click.run(0,0);
        ok &= (later!=null)==schedule && waits==(schedule?1:0) && calls==0;
        b.plugged=end;
        if (later!=null) later.run();
        ok &= calls==(request?1:0);
        if (!request || reject)
            ok &= waits==0 && "STR_COMMON_LOW_BATTERY".equals(title) && click==null;
        if (!ok) failed++;
        System.out.println(name+" calls="+calls+" waits="+waits+" title="+title+" ok="+ok);
    }
    public static void main(String[] args) {
        new Replay().run("initial",5,false,false,false,false);
        new Replay().run("unplug-before-tap",5,true,false,false,false);
        new Replay().run("replug-after-tap",5,true,false,true,false);
        new Replay().run("unplug-during-delay",5,true,true,false,false);
        new Replay().run("charging",5,true,true,true,false);
        new Replay().run("threshold",30,false,false,false,false);
        new Replay().run("below-threshold",29,false,false,false,false);
        new Replay().run("queue-rejected",5,true,true,true,true);
        System.out.println("Battery UI "+total+" cases, "+failed+" failures");
        if (failed!=0) System.exit(1);
    }
"""
with tempfile.TemporaryDirectory() as d:
    p = Path(d) / "Replay.java"
    p.write_text(fixture + methods + "}\n")
    sys.exit(subprocess.run(["java", "-XX:ActiveProcessorCount=1", "-Xmx96m", str(p)], timeout=30).returncode)
