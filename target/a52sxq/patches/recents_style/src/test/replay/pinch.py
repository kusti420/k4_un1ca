"""Replay the panel's real dispatch and completion code. The detector ends
synchronously on CANCEL or POINTER_UP and has no separate cancellation callback."""
from pathlib import Path
import tempfile
import subprocess

src = Path(__file__).resolve().parents[2] / "com/android/systemui/recents/slim"
panel = (src / "SlimPanel.java").read_text()
scroll = panel[panel.index("private final class ListScroll"):panel.index("/** How far the view is")]
finish = panel[panel.index("private void pinchEnded("):panel.index("private static Animator fade(")]
test = """
package com.android.systemui.recents.slim;
import java.util.*;

class Pinch {
    static class Context {}
    static String TAG = "";
    static class Log { static void d(String tag,String message) {} }
    static class MotionEvent {
        static final int ACTION_DOWN=0, ACTION_UP=1, ACTION_MOVE=2, ACTION_CANCEL=3,
                ACTION_POINTER_DOWN=5, ACTION_POINTER_UP=6, FLAG_CANCELED=32;
        int action, flags;
        float factor;
        MotionEvent(int a, float f) { action=a; factor=f; }
        static MotionEvent obtain(MotionEvent e){ return new MotionEvent(e.action,e.factor); }
        int getActionMasked(){return action;}
        int getFlags(){return flags;}
        void setAction(int a){action=a;}
        void recycle(){}
    }
    static class ScaleGestureDetector {
        static class SimpleOnScaleGestureListener {
            public boolean onScaleBegin(ScaleGestureDetector d){return true;}
            public boolean onScale(ScaleGestureDetector d){return false;}
            public void onScaleEnd(ScaleGestureDetector d){}
        }
        SimpleOnScaleGestureListener listener;
        boolean active;
        float factor;
        ScaleGestureDetector(Context c, SimpleOnScaleGestureListener l){ listener=l; }
        boolean isInProgress(){return active;}
        float getScaleFactor(){return factor;}
        void onTouchEvent(MotionEvent e) {
            if (e.action==5) active=listener.onScaleBegin(this);
            if (active && e.action==2) { factor=e.factor; listener.onScale(this); }
            if (active && (e.action==0 || e.action==1 || e.action==3 || e.action==6)) {
                listener.onScaleEnd(this);
                active=false;
            }
        }
    }
    static class View {
        static final int VISIBLE=0,GONE=8;
        int visibility=GONE;
        float value=1f;
        void setVisibility(int v){visibility=v;}
        void setAlpha(float a){value=a;}
        float getAlpha(){return value;}
        View animate(){return this;}
        View alpha(float a){setAlpha(a);return this;}
        View setDuration(int ms){return this;}
        void start(){}
    }
    static class ScrollView extends View {
        ScrollView(Context c){}
        public boolean dispatchTouchEvent(MotionEvent ev){return true;}
    }
    static class Animator {}
    static class AnimatorListenerAdapter {public void onAnimationEnd(Animator a){}}
    class AnimatorSet {
        void playTogether(List<Animator> a){}
        void addListener(AnimatorListenerAdapter l){listener=l;}
        void start(){if (!delay) listener.onAnimationEnd(null);}
    }
    AnimatorListenerAdapter listener;
    Animator fade(View v,float a,float b,int ms){v.setAlpha(b);return new Animator();}
    boolean mUserScrolled,mShowing=true,mAdded=true,mRestricted,delay,keep,eligible=true;
    View mContent=new View(),mWarning=new View(),mEmpty=new View();
    ListScroll mScroll=new ListScroll(new Context());
    int clears;
    boolean clearAll(String why){clears++;return true;}
    boolean hasClearable(){return eligible;}
    boolean hasProtectedTask(){return keep;}
    void updateEmpty(){}
    void fail(Throwable t){throw new AssertionError(t);}
""" + scroll + "}\n" + finish + """
    void send(int action,float factor){mScroll.dispatchTouchEvent(new MotionEvent(action,factor));}
    void begin(float factor){send(0,1);send(5,1);send(2,factor);}
    static int errors;
    static void check(boolean ok,String name){if(!ok){errors++; System.out.println("FAIL "+name);}}
    public static void main(String[] args) {
        for(boolean pointer : new boolean[]{false,true}) for(boolean keep : new boolean[]{false,true})
        for(float factor : new float[]{0.5f,0.9f}) for(int end : new int[]{3,1}) {
            Pinch p=new Pinch();
            String id="pointerUp="+pointer+" keep="+keep+" scale="+factor+" end="+end;
            p.keep=keep;
            p.begin(factor);
            check((p.mWarning.visibility==0)==(factor==0.5f),"warning "+id);
            if(pointer) p.send(6,1);
            check(p.clears==0 && p.listener==null,"premature fade "+id);
            p.send(end,1);
            check(p.clears==(factor==0.5f && end==1?1:0),"clear "+id);
            check(p.mWarning.visibility==8 && p.mWarning.value==1 && p.mContent.value==1
                    && p.mScroll.value==1,"visual reset "+id);
            if(end==3) {
                check(p.listener==null && p.mEmpty.visibility==8,"cancel fade "+id);
                p.begin(0.5f); p.send(1,1);
                check(p.clears==1,"next valid pinch "+id);
            }
        }
        Pinch p=new Pinch();
        p.begin(.5f);
        MotionEvent palm=new MotionEvent(6,1); palm.flags=MotionEvent.FLAG_CANCELED;
        p.mScroll.dispatchTouchEvent(palm);
        check(p.mWarning.visibility==8 && p.mContent.value==1,"palm warning reset");
        p.send(5,1); p.send(2,.5f); p.send(1,1);
        check(p.clears==0 && p.mWarning.visibility==8,"palm canceled pointer");
        p=new Pinch(); p.begin(.5f); p.send(6,1); p.send(0,1); p.send(1,1);
        check(p.clears==0 && p.mWarning.visibility==8,"interrupted stream");
        p=new Pinch(); p.eligible=false; p.begin(.5f); p.send(1,1);
        check(p.clears==0,"protected only");
        p=new Pinch(); p.begin(.5f); ListScroll old=p.mScroll;
        p.mScroll=p.new ListScroll(new Context());
        old.dispatchTouchEvent(new MotionEvent(1,1));
        check(p.clears==0,"stale list release");
        p=new Pinch(); p.begin(.5f); p.mShowing=false; p.send(1,1);
        check(p.clears==0,"hidden panel");
        p=new Pinch(); p.delay=true; p.begin(.5f); p.send(1,1);
        p.mContent=new View(); p.listener.onAnimationEnd(null);
        check(p.clears==0,"replacement during fade");
        if(errors!=0) throw new AssertionError(errors+" pinch failures");
        System.out.println("PASS pinch cancellation, pointer up, intentional release, protected and replaced panels");
    }
}
"""
with tempfile.TemporaryDirectory() as work:
    path = Path(work) / "Pinch.java"
    path.write_text(test)
    subprocess.run(["javac", "--release", "11", "-d", work, src / "SlimLogic.java", path], check=True)
    subprocess.run(["java", "-cp", work, "com.android.systemui.recents.slim.Pinch"], check=True)
