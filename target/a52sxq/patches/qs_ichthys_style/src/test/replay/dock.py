"""Replay the dock's real show, drag and settle methods with a stepped animator."""
from pathlib import Path
import subprocess
import sys

dock = Path(sys.argv[1])
source = dock.read_text()
out = Path(sys.argv[2]) / "dock"
out.mkdir(exist_ok=True)


def span(start, end):
    assert source.count(start) == 1, start
    i = source.index(start)
    return source[i:source.index(end, i)]


probe = """package com.android.systemui.samsung.quicksetting.shoal;
import java.util.*;
import java.util.function.Consumer;
class DockReplay {
    boolean beside, inRow; int besideHeight(){return 0;} int fullLines=40; static final float ROW_BUTTON=48;
    static final int GONE=8, INVISIBLE=4, VISIBLE=0;
    static final float HEIGHT=60, DISABLED_ALPHA=.4f;
    static final float PROGRESS_HEIGHT=2, HAIRLINE=1;
    static class Lines { int bottom; void setPadding(int l,int t,int r,int b){bottom=b;} }
    final Lines texts=new Lines();
    static class Label { int getLineHeight(){return 20;} }
    final Label title=new Label(), artist=new Label();
    static final long APPEAR_MS=300;
    boolean reserve;
    float density=1, translation, panelAlpha=.6f;
    int touchSlop=4, visibility=GONE;
    static class ViewGroup { static class LayoutParams { int height=60; } }
    final ViewGroup.LayoutParams lp = new ViewGroup.LayoutParams();
    ViewGroup.LayoutParams getLayoutParams(){return lp;}
    void setLayoutParams(ViewGroup.LayoutParams p){}
    static class Panel { boolean open=true; void onMain(Runnable r){r.run();} void syncFit(){} boolean onScreen(){return open;} }
    final Panel panel=new Panel();
    boolean isAttachedToWindow(){return true;}
    boolean isLaidOut(){return true;}
    int getHeight(){return lp.height;}
    int getWidth(){return 100;}
    int px(float dp){return (int)dp;}
    int getVisibility(){return visibility;}
    void setVisibility(int v){visibility=v;}
    void setTranslationX(float x){translation=x;}
    void setAlpha(float a){panelAlpha=a;}
    float getAlpha(){return panelAlpha;}
    void setPressed(boolean pressed){}
    void invalidate(){}
    DockReplay getParent(){return this;}
    void requestDisallowInterceptTouchEvent(boolean disallow){}
    void guarded(Runnable r){r.run();}
    static class View {
        float alpha=1;
        void setAlpha(float a){alpha=a;}
        boolean isEnabled(){return true;}
        void setBitmap(Object b){}
    }
    static class GlyphButton extends View { boolean isEnabled(){return false;} }
    final View art=new View(), disabled=new GlyphButton(), ground=new View();
    void sizeArt(int h){} // the cover's size: render/PanelCheck
    int getChildCount(){return 2;}
    View getChildAt(int i){return i==0?art:disabled;}
    static class MediaController {
        Object getSessionToken(){return this;}
    }
    final MediaController first=new MediaController(), second=new MediaController();
    MediaController shown=first;
    Map<Object,Object> dismissed=new HashMap<>();
    void followDismissed(){} // its end listeners: dismissed.py
    boolean playing;
    boolean dismissable(){return shown!=null && !playing;}
    void pick(){
        if(dismissed.containsKey(shown)) shown=second;
        disabled.alpha=DISABLED_ALPHA; // bind reapplies slot usability
        show(shown!=null);
    }
    static class DecelerateInterpolator { DecelerateInterpolator(float f){} }
    static class Animator {}
    static class AnimatorListenerAdapter { public void onAnimationEnd(Animator a){} }
    static class ValueAnimator extends Animator {
        boolean done;
        float from,to,value;
        Consumer<ValueAnimator> update;
        AnimatorListenerAdapter listener;
        static ValueAnimator ofFloat(float from,float to){
            ValueAnimator a=new ValueAnimator(); a.from=from; a.to=to; return a;
        }
        void setDuration(long d){}
        void setInterpolator(Object i){}
        void addUpdateListener(Consumer<ValueAnimator> u){update=u;}
        void addListener(AnimatorListenerAdapter l){listener=l;}
        Object getAnimatedValue(){return value;}
        void start(){frame(0);}
        void frame(float f){
            if(done)return;
            value=from+(to-from)*f;
            update.accept(this);
            if(f==1)cancel();
        }
        // Android also delivers onAnimationEnd after cancel.
        void cancel(){if(!done){done=true; listener.onAnimationEnd(this);}}
    }
    static class MotionEvent {
        static final int ACTION_DOWN=0,ACTION_UP=1,ACTION_MOVE=2,ACTION_CANCEL=3;
        int action,x;
        MotionEvent(int a,int x){action=a;this.x=x;}
        int getActionMasked(){return action;}
        int getX(){return x;}
        int getY(){return 0;}
    }
    static class VelocityTracker {
        static VelocityTracker obtain(){return new VelocityTracker();}
        void recycle(){}
        void addMovement(MotionEvent e){}
        void computeCurrentVelocity(int units){}
        float getXVelocity(){return 0;}
    }
""" + span("// appear / disappear", "// Foreground user ownership") + \
    span("private void show(boolean on)", "private boolean dismissable()") + \
    span("private boolean swipe(MotionEvent", "// --- actions") + """
    static int failures;
    void check(boolean ok,String name){
        if(!ok){System.err.println("FAIL "+name); failures++;}
    }
    void drag(int distance){
        swipe(new MotionEvent(0,0),true);
        swipe(new MotionEvent(2,10),true);
        swipe(new MotionEvent(2,10+distance),false);
        swipe(new MotionEvent(1,10+distance),false);
        slide.frame(.5f);
    }
    void replay(){
        pick();
        ValueAnimator entry=appear;
        entry.frame(.5f);
        pick(); pick();
        check(appear==entry && lp.height==30 && art.alpha==.5f,"B6 repeat bind during entry");
        appear.frame(1);
        show(false);
        ValueAnimator exit=appear;
        exit.frame(.5f);
        show(false);
        check(appear==exit && art.alpha==.5f,"B6 repeat hide");
        appear.frame(1);
        check(visibility==GONE && lp.height==60,"hidden");
        reserve=true;
        pick();
        drag(20);
        check(translation==10,"spring in progress");
        ValueAnimator spring=slide;
        check(!swipe(new MotionEvent(0,10),true) && !swipe(new MotionEvent(1,10),false),"tap still delivered");
        spring.frame(1);
        check(translation==0 && art.alpha==1 && ground.alpha==255,"B7 spring interrupted by tap");
        drag(65);
        slide.frame(1);
        check(shown==second && dismissed.containsKey(first) && visibility==VISIBLE && translation==0
                && art.alpha==1 && ground.alpha==255,"B8 reserved paused successor");
        check(panelAlpha==.6f && disabled.alpha==DISABLED_ALPHA,"panel fade and disabled button");
        playing=true;
        drag(-80);
        check(translation==-8,"playing resistance");
        slide.frame(1);
        check(translation==0 && !dismissed.containsKey(second),"playing spring");
    }
    void sizes(){
        panel.open=false;
        pick();
        check(appear==null && lp.height==60 && visibility==VISIBLE,"in place before the panel shows");
        setFull(48);
        check(texts.bottom==3,"lines and the progress line at 48");
        check(lp.height==48,"smaller step");
        panel.open=true;
        show(false);
        appear.frame(.5f);
        check(lp.height==24,"leaves from its present height");
        show(true);
        appear.frame(.5f);
        check(textHeight()==43,"two lines and the progress line");
        setFull(60);
        check(texts.bottom==0,"lines and the progress line at 60");
        check(lp.height==30,"a new step while it grows");
        appear.frame(1);
        check(lp.height==60 && visibility==VISIBLE,"arrives at the new step");
    }
    void interruptedDismiss(){
        reserve=true;
        pick();
        drag(-60);
        swipe(new MotionEvent(0,0),true);
        check(shown==first && dismissed.isEmpty() && translation==0 && art.alpha==1,"cancelled dismissal");
        drag(60);
        playing=true;
        slide.frame(1);
        check(shown==first && dismissed.isEmpty() && translation==0 && art.alpha==1,"resumed playback");
        playing=false;
        drag(60);
        shown=second;
        pick();
        slide.frame(1);
        check(shown==second && dismissed.isEmpty() && translation==0 && art.alpha==1,"replacement session");
    }
    void unreserved(){
        pick();
        appear.frame(1);
        drag(60);
        slide.frame(1);
        check(shown==second && appear!=null && art.alpha==0,"successor animates");
        appear.frame(1);
        check(translation==0 && art.alpha==1 && disabled.alpha==DISABLED_ALPHA,"successor fully shown");
        show(false);
        appear.frame(.5f);
        reserve=true;
        show(false);
        check(appear==null && visibility==INVISIBLE && lp.height==60,"reserve during exit");
    }
    public static void main(String[] args){
        new DockReplay().replay();
        new DockReplay().interruptedDismiss();
        new DockReplay().unreserved();
        new DockReplay().sizes();
        if(failures!=0) throw new AssertionError(failures);
        System.out.println("Dock B6-B8 transition replay passed");
    }
}
"""
java = out / "DockReplay.java"
java.write_text(probe.replace("android.animation.", ""))
subprocess.run(["javac", "-d", out, java, dock.with_name("ShoalMediaMath.java")], check=True)
subprocess.run(["java", "-cp", out, "com.android.systemui.samsung.quicksetting.shoal.DockReplay"], check=True)


# Replay the real observer lifetime against queued notifications from the previous opening.
listeners = out / "ShoalMediaDock.java"
listeners.write_text("""
class ShoalMediaDock {
 static class Context {static int RECEIVER_NOT_EXPORTED;}
 static class ContentObserver {ContentObserver(Object e){} void onChange(boolean a){}}
 static class MediaSessionManager {}
 static class IntentFilter {IntentFilter(String a){}}
 static class Intent {}
 static class BroadcastReceiver {void onReceive(Context c,Intent i){}}
 static class ShoalQs {static String TAG;}
 static class Log {
     static void w(String a,String b){throw new AssertionError(b);}
     static void w(String a,String b,Throwable c){throw new AssertionError(c);}
 }
 // ShoalUser.Watch for one user: a new observer per bind, stale notifications dropped (user-settings.py covers switches)
 static class ShoalUser {
  static final String[] NONE={};
  static class Watch {
   final ShoalMediaDock cr; final Runnable changed; final String[] keys; ContentObserver observer;
   Watch(ShoalMediaDock base,Object h,Runnable changed,String[] secure,String[] system){cr=base;this.changed=changed;keys=secure;}
   boolean bind(){
    if(observer!=null)return false;
    observer=new ContentObserver(null){void onChange(boolean self){if(this==observer)changed.run();}};
    for(String k:keys)cr.registerContentObserver(k,false,observer);
    return true;
   }
   void close(){if(observer!=null)cr.unregisterContentObserver(observer);observer=null;}
  }
 }
 boolean listening; ShoalUser.Watch settings; BroadcastReceiver userSwitch;
 MediaSessionManager msm; Object main;
 String SETTING_RESERVE,SETTING_CUSTOM;
 int reg,unreg,rec,unrec,refresh;
 void guarded(Runnable r){r.run();}
 int backend, current, reads, picks;
 void readSettings(){ reads++; current=backend; }
 void pick(){ picks++; }
 void restyle(){}
 void cancelRetry(){}
 void stopSessions(){}
 void clearMedia(){}
 void refresh(){refresh++;}
 ShoalMediaDock getContext(){return this;}
 ShoalMediaDock getContentResolver(){return this;}
 MediaSessionManager getSystemService(Class<?> c){return new MediaSessionManager();}
 void registerContentObserver(String k,boolean b,ContentObserver o){reg++; backend++;}
 void unregisterContentObserver(ContentObserver o){unreg++;}
 void registerReceiver(BroadcastReceiver r,IntentFilter f,int b){rec++;}
 void unregisterReceiver(BroadcastReceiver r){unrec++;}

 static void check(boolean ok, String reason) {
     if (!ok) throw new AssertionError(reason);
 }
 public static void main(String[] args) {
     ShoalMediaDock m=new ShoalMediaDock();
     m.setListening(true);
     ContentObserver old=m.settings.observer;
     BroadcastReceiver prior=m.userSwitch;
     boolean snapshot=m.current==2;
     m.setListening(false);
     int reads=m.reads;
     old.onChange(false);
     prior.onReceive(null,null);
     boolean closed=m.reads==reads && m.refresh==1 && m.picks==0;
     m.setListening(true);
     check(m.settings.observer==old && m.userSwitch==prior && m.reg==2 && m.rec==1,"a reopen registered again");
     m.release();
     reads=m.reads;
     old.onChange(false);
     prior.onReceive(null,null);
     closed&=m.reads==reads;
     m.setListening(true);
     reads=m.reads;
     int refreshes=m.refresh, picks=m.picks;
     old.onChange(false);
     prior.onReceive(null,null);
     boolean reopened=m.reads==reads && m.refresh==refreshes && m.picks==picks;
     picks=m.picks; refreshes=m.refresh;
     m.backend=7;
     m.settings.observer.onChange(false);
     m.userSwitch.onReceive(null,null);
     check(m.current==7 && m.picks==picks+1 && m.refresh==refreshes+1,"active observer or switch lost");
     m.release();
     check(m.reg==4 && m.unreg==2 && m.rec==2 && m.unrec==2,"unbalanced registrations");
     check(snapshot && closed && reopened,
         "registered snapshot="+snapshot+" stale dropped when closed="+closed+" reopened="+reopened);
     System.out.println("Dock listener lifetime replay passed");
 }
""" + span("    void setListening(boolean on)", "    // No onDetachedFromWindow:") + "}")
subprocess.run(["javac", "-d", out, listeners], check=True)
subprocess.run(["java", "-cp", out, "ShoalMediaDock"], check=True)
