"""Replay a delayed stop against the production Abyss countdown and a fake main clock."""
from pathlib import Path
import subprocess
import tempfile

src = Path(__file__).resolve().parents[2] / "app/src/org/ichthys/abyss"
activity = (src / "EnterCountdownActivity.java").read_text()


def method(name):
    start = activity.index(name)
    return activity[start:activity.index("\n    }", start)+6]


methods = [method(name) for name in ("protected void onStop()", "private boolean counting()",
           "private void cancel(", "private void tick()", "private void showGoing()")]
if "protected void onPause()" in activity:
    methods.append(method("protected void onPause()"))
creation = method("String state = Enter.state();")
trial = """
class Countdown extends Parent {
    static long now;
    static final long COUNTDOWN_MS = 3000;
    static class SystemClock { static long uptimeMillis() { return now; } }
    static class R { static class string {
        static int countdown_in,countdown_a11y,going,not_owner,not_installed,busy,in_call;
    }}
    static class Enter {
        static final String STATE_OFF="off";
        static boolean running, call;
        static String state() { return STATE_OFF; }
        static boolean inFlight() { return running; }
        static boolean owner(Countdown c) { return true; }
        static boolean inCall(Countdown c) { return call; }
    }
    static class View { static int GONE; }
    static class Log { static void i(String t,String s) {} }
    String TAG="";
    String getString(int n,Object... v) { return ""; }
    int finishes, requests;
    void finish() { finishes++; }
    void fail(String s) { finish(); }
    void await() {}
    void setText(Object o) {}
    void setContentDescription(Object o) {}
    void setVisibility(int n) {}
    Runnable queued,mTick=this::tick;
    void removeCallbacks(Runnable x) { queued=null; }
    void postDelayed(Runnable x,long dt) { queued=x; }
    Countdown mHandler=this,mCount=this,mTitle=this,mHint=this,mButton=this;
    long mDeadline;
    int mShown=-1;
    boolean mGoing;
    void go() { showGoing(); requests++; Enter.running=true; }
    void create() {
""" + creation + "\n".join(methods) + """
    public static void main(String[] args) {
        for (int stop : new int[]{2999,3150,0}) {
            Countdown c=new Countdown();
            now=0;
            c.create();
            for(now=1000;now<3000;now+=1000) c.queued.run();
            Runnable stale=c.queued;
            now=2900;
            c.onPause();
            if(stop==2999) { now=stop; c.onStop(); }
            now=3000;
            stale.run();
            if(stop>3000) { now=stop; c.onStop(); }
            if(c.requests!=0 || c.finishes!=1 || c.queued!=null)
                throw new AssertionError("entry after pause, stop="+stop+" requests="+c.requests);
        }
        now=0;
        Countdown active=new Countdown();
        active.create();
        now=3000;
        active.queued.run();
        active.onPause();
        active.onStop();
        Countdown replacement=new Countdown();
        replacement.create();
        replacement.tick();
        if(active.requests!=1 || active.finishes!=0 || !replacement.mGoing || replacement.requests!=0)
            throw new AssertionError("foreground entry or recreation");
        Enter.running=false;
        Enter.call=true;
        Countdown call=new Countdown();
        call.create();
        if(call.finishes!=1 || call.queued!=null || call.requests!=0) throw new AssertionError("call");
        System.out.println("Countdown pause, delayed stop, foreground, recreation and call passed");
    }
}
class Parent { void onStop() {} void onPause() {} }
"""
with tempfile.TemporaryDirectory() as work:
    java = Path(work) / "Countdown.java"
    java.write_text(trial)
    subprocess.run(["java", "-XX:ActiveProcessorCount=1", java], check=True)
