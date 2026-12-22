"""Replay both manual marker taps, queued service delivery and real file writes."""
from pathlib import Path
import subprocess
import tempfile

src = Path(__file__).resolve().parents[1] / "app/src/org/ichthys/abyss"


def part(cls, start, end=None):
    text = (src / (cls + ".java")).read_text()
    i = text.index(start)
    return text[i:text.index(end, i) if end else None]


code = """
import java.io.*;
import java.util.*;
import java.text.SimpleDateFormat;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
class R { static class string {
    static int zzz_net_marked=1, zzz_net_tile_marked=2, zzz_net_turn_on=3, zzzzzz_net_mark_failed=4;
}}
class Intent {
    String action;
    boolean tile;
    Intent(Context c, Class<?> cls) {}
    Intent setAction(String s) {action=s; return this;}
    String getAction() {return action;}
    Intent putExtra(String key, boolean b) {tile=b; return this;}
    boolean getBooleanExtra(String key, boolean fallback) {return tile;}
}
class Toast {
    static int LENGTH_SHORT;
    static List<Integer> shown = new ArrayList<>();
    static Toast makeText(Context c, int id, int duration) {shown.add(id); return new Toast();}
    void show() {}
}
class Context {
    static Intent queued;
    static int reject;
    Object startForegroundService(Intent i) {
        if (reject==1) return null;
        if (reject==2) throw new IllegalStateException();
        return queued=i;
    }
    int getString(int n) {return n;}
    void toast(int id) {Toast.shown.add(id);}
}
class Log {static void i(String tag,String msg) {}}
class Screen extends Context {
    Screen ui=this;
    void postDelayed(Runnable r,int ms) {}
    void refresh() {}
    void tap() {
""" + part("NetLogActivity", "            if (!NetLog.isOn(this))", "        }));") + """
    }
}
class MarkTile extends Context {
    void tap() {
""" + part("MarkTile", '        Log.i("K4MARK"', "        Intent i =") + """
    }
}
class NetLog {
    static final String TAG="tag";
    static boolean on=true;
    static boolean isOn(Context c) { return on; }
    static File dir(Context c) { return root; }
    static File root;
    static final long TEXT_CAP=1000;
""" + part("NetLog", "    static String now(", "    static long size(") + """
}
class NetLogService extends Context {
    static final int START_NOT_STICKY=2, START_STICKY=1, STOP_FOREGROUND_REMOVE=1;
    void foreground() {}
    void stopForeground(int x) {}
    void stopSelf() {}
    void start() {}
    String state() {return "state";}
""" + part("NetLogService", "    static final String ACTION_MARK", "    @Override") + part(
    "NetLogService", "    public int onStartCommand", "    private void foreground") + part(
    "NetLogService", "    // ---- marks", "    /** Radio, Wi-Fi") + part(
    "NetLogService", "    static void requestMark").rsplit("}", 1)[0] + """
    public static void main(String[] args) throws Exception {
        List<String> failures=new ArrayList<>();
        for (boolean tile:new boolean[]{false,true})
        for (String mode:"ok off invalid stale capped noSnapshot noLine missing denied".split(" ")) {
            NetLogService s=new NetLogService();
            File root=NetLog.root=new File(mode+tile);
            if (mode.equals("invalid")) root.createNewFile(); else root.mkdir();
            s.dir=NetLog.begin(s);
            File line=new File(root,"stalls.log"), marks=new File(root,"marks");
            if (mode.equals("noLine")) line.mkdir();
            if (mode.equals("noSnapshot")) marks.createNewFile();
            if (mode.equals("capped")) {
                marks.mkdir();
                for(int n=0;n<201;n++) new File(marks,""+n).createNewFile();
            }
            if (mode.equals("stale")) {
                NetLog.root=new File(root.getPath());
                NetLog.begin(s);
            }
            NetLog.on=true;
            queued=null;
            reject=mode.equals("missing")?1:mode.equals("denied")?2:0;
            Toast.shown.clear();
            try {
                if (tile) new MarkTile().tap(); else new Screen().tap();
                if (reject==0) {
                    if (!Toast.shown.isEmpty()) failures.add(mode+" premature "+Toast.shown);
                    if (mode.equals("off")) NetLog.on=false;
                    s.onStartCommand(Objects.requireNonNull(queued),0,1);
                }
                boolean saved=Set.of("ok","capped","noSnapshot").contains(mode);
                int expected=saved?(tile?2:1):mode.equals("off")?3:4;
                if (!Toast.shown.equals(List.of(expected))) failures.add(mode+" result "+Toast.shown);
                if (saved!=(line.isFile() && Files.readString(line.toPath()).startsWith("=== MARK ")))
                    failures.add(mode+" line");
                if (Set.of("ok","noLine").contains(mode) && marks.list().length!=1) failures.add("missing snapshot");
                if (mode.equals("capped") && marks.list().length!=201) failures.add("cap");
                Toast.shown.clear();
                s.mark("STALL","auto");
                if (!Toast.shown.isEmpty()) failures.add("automatic stall toast");
            } catch (Exception e) {failures.add(mode+" "+e);}
        }
        if (!failures.isEmpty()) throw new AssertionError(failures);
        System.out.println("18 manual mark deliveries and silent automatic stall controls passed");
    }
}
"""
with tempfile.TemporaryDirectory() as work:
    path = Path(work) / "NetLogService.java"
    path.write_text(code)
    subprocess.run(["javac", path.name], cwd=work, check=True, timeout=30)
    subprocess.run(["java", path.stem], cwd=work, check=True, timeout=30)
