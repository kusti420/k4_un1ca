"""Replay the actual sidebar scroll view with a controllable callback queue."""
from pathlib import Path
import subprocess
import tempfile

src = Path(__file__).resolve().parents[2] / "com/android/systemui/recents/slim"
side = (src / "SlimSidebar.java").read_text()
view = side[side.index("    private final class SnapScrollView"):side.rindex("\n}")]
probe = """
package com.android.systemui.recents.slim;
import java.util.ArrayList;
class SnapProbe {
    int mItemHeight = 100;
    static class Context {}
    static class MotionEvent {
        static final int ACTION_DOWN=0, ACTION_UP=1, ACTION_MOVE=2, ACTION_CANCEL=3;
        int action;
        MotionEvent(int a) { action=a; }
        int getActionMasked() { return action; }
    }
    static class ScrollView {
        int y=101, calls, dest;
        boolean child;
        ArrayList<Runnable> queue = new ArrayList<>();
        ScrollView(Context c) {}
        protected void onDetachedFromWindow() {}
        protected void onScrollChanged(int l,int t,int ol,int ot) {}
        public boolean dispatchTouchEvent(MotionEvent e) { return child || onTouchEvent(e); }
        public boolean onTouchEvent(MotionEvent e) { return true; }
        void removeCallbacks(Runnable r) { queue.removeIf(x -> x == r); }
        void postDelayed(Runnable r,int delay) { assert delay == 100; queue.add(r); }
        void smoothScrollTo(int x,int v) { calls++; dest=v; }
        int getScrollY() { return y; }
        void drain() { while (!queue.isEmpty()) queue.remove(0).run(); }
        void send(int action) { assert dispatchTouchEvent(new MotionEvent(action)); }
    }
""" + view + """
    public static void main(String[] args) {
        for (int end : new int[]{1,3}) for (int mode=0;mode<3;mode++) {
            SnapScrollView v=new SnapProbe().new SnapScrollView(new Context());
            v.send(0); v.send(end);
            assert v.queue.size()==1;
            if (mode==2) v.onDetachedFromWindow();
            else { v.child=mode==1; v.send(0); v.child=false; v.send(2); }
            v.y=156; v.drain();
            assert v.calls==0 : "stale snap mode="+mode+" to "+v.dest;
            v.onScrollChanged(0,156,0,155);
            assert v.queue.isEmpty();
            v.send(0); v.send(end);
            v.onScrollChanged(0,156,0,155);
            assert v.queue.size()==1;
            v.drain();
            assert v.calls==1 && v.dest==200;
        }
        System.out.println("Sidebar snap: 6 release, retouch, child and detach cases passed");
    }
}
"""
with tempfile.TemporaryDirectory() as tmp:
    path = Path(tmp) / "SnapProbe.java"
    path.write_text(probe)
    subprocess.run(["javac", "-d", tmp, src / "SlimLogic.java", path], check=True)
    subprocess.run(["java", "-ea", "-cp", tmp, "com.android.systemui.recents.slim.SnapProbe"], check=True)
