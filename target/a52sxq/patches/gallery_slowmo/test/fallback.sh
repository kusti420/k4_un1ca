#!/usr/bin/env bash
# Replay the real capture hooks with a controllable Handler and no media stack.
set -euo pipefail
cd "$(dirname "$0")/.."
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
{
    sed -n '/^import java\./p; /^public final class SlowMoCapture/,/^    \/\/ test of the glue/p' SlowMoCapture.java |
        sed 's/android.os.IBinder/Object/g; s/"android.os.ServiceManager"/"SlowMoCapture$ServiceManager"/g; s/"android.os.SystemProperties"/"SlowMoCapture$SystemProperties"/g'
    cat <<'JAVA'
    static class SystemProperties { public static int getInt(String k,int d){ return d; } }
    static class ServiceManager { public static Object checkService(String s){ return new Object(); } }
    static class SlowMoRouter {
        static boolean featureBoolean(String s){ return true; }
        static int neuralEngineState(Object o){ return 1; }
    }
    static class Log { static String last=""; static void i(String k,String s){ last=s; } static void w(String k,String s){} }
    static class OsConstants { static final int SEEK_SET=0; }
    static class Os {
        static int clears;
        static void ftruncate(FileDescriptor fd,long n){ clears++; }
        static void lseek(FileDescriptor fd,long n,int mode){}
    }
    static class Handler {
        int mode, done;
        Runnable pending;
        int obtainMessage(int n){ return n; }
        void sendMessage(int n){ if(n==7) done++; }
        boolean post(Runnable r){
            if(mode==1) return false;
            if(mode==2) throw new IllegalStateException();
            pending=r; return true;
        }
    }
    static class Wrapper { int starts; public void startCapture(){ starts++; } }
    static class Capture { Wrapper mWrapper=new Wrapper(); Handler mEventHandler=new Handler(); }
    static class Config {
        public int getStartTime(){ return 0; }
        public int getEndTime(){ return 2000; }
        public float getSpeedRate(){ return .25f; }
    }
    static SlowMoCapture begin(Capture c) {
        source(c,new FileDescriptor()); output(c,new FileDescriptor());
        parameter(c,1012,89); startEnd(c,0,2000); dynamicViewing(c,List.of(new Config()));
        if(!startCapture(c)||!ours(c)) throw new AssertionError("start");
        return of(c,false);
    }
    static void fail(SlowMoCapture s) {
        int n=Os.clears;
        if(!s.mExport.offline) throw new AssertionError("offline");
        s.onFinished(s.mExport,false,"offline failure");
        if(s.mExport==null||s.mExport.offline||!s.mExport.started) throw new AssertionError("retry");
        s.onFinished(s.mExport,false,"playback failure");
        if(Os.clears!=n+2) throw new AssertionError("output");
    }
    static String errors="";
    static void check(boolean ok,String message){ if(!ok) errors+=" "+message; }
    // Gallery constructs SemMediaCapture on the service main looper. Cancel runs
    // stopCapture -> reset -> release on its separate progress HandlerThread.
    // Let the posted stock fallback run between stop and reset, or before stop.
    static void cancelRace(boolean beforeStop) throws Exception {
        Capture c=new Capture(); fail(begin(c));
        Runnable task=c.mEventHandler.pending;
        Wrapper wrapper=c.mWrapper;
        java.util.concurrent.CountDownLatch stopped=new java.util.concurrent.CountDownLatch(1);
        java.util.concurrent.CountDownLatch drained=new java.util.concurrent.CountDownLatch(1);
        boolean[] intercepted={false};
        Thread progress=new Thread(() -> {
            intercepted[0]=stopCapture(c);
            stopped.countDown();
            try { drained.await(); } catch(InterruptedException e){ throw new AssertionError(e); }
            c.mEventHandler.pending=null; // reset removes messages
            release(c);
            c.mWrapper=null;
        });
        progress.setDaemon(true);
        if(beforeStop) task.run();
        progress.start();
        try {
            if(!stopped.await(5,java.util.concurrent.TimeUnit.SECONDS)) throw new AssertionError("stop hung");
            if(!beforeStop) task.run();
        } finally { drained.countDown(); }
        progress.join(5000);
        check(!progress.isAlive()&&of(c,false)==null&&c.mWrapper==null,"release");
        check(intercepted[0]!=beforeStop,"stop-ownership");
        check(wrapper.starts==(beforeStop?1:0),"stock-start-after-stop");
    }
    // A muxer can finish successfully while Gallery cancels, including after
    // release. Only an export that won the race may announce completion.
    static void completionRace(boolean playback,int mode) throws Exception {
        Capture c=new Capture();
        SlowMoCapture s=begin(c);
        if(playback) s.onFinished(s.mExport,false,"offline failure");
        SlowMoExport e=s.mExport;
        int clears=Os.clears;
        if(mode==1||mode==2) check(stopCapture(c),"stop");
        if(mode==2||mode==3) release(c);
        if(mode==4){
            Thread progress=new Thread(() -> stopCapture(c));
            progress.setDaemon(true);
            progress.start();
            s.onFinished(e,true,"done");
            progress.join(5000);
            check(!progress.isAlive(),"cancel-hung");
        } else s.onFinished(e,true,"done");
        if(mode==0) check(stopCapture(c)&&!e.cancelled,"stop-after-success");
        if(mode>0&&mode<4) check(e.cancelled,"cancel-before-success");
        s.onFinished(e,false,"stale error");
        s.onFinished(e,true,"duplicate");
        check(c.mEventHandler.done==(e.cancelled?0:1),"completion-after-cancel-"+mode);
        check(s.mFinished&&s.mCapture==null&&s.mExport==null,"terminal");
        check(Os.clears==clears&&c.mEventHandler.pending==null&&c.mWrapper.starts==0,"final-output");
        release(c);
    }
    public static void main(String[] args) throws Exception {
        Capture stock=new Capture();
        source(stock,new FileDescriptor());
        check(!startCapture(stock)&&!stopCapture(stock)&&!ours(stock),"stock-only");
        release(stock);
        cancelRace(false);
        cancelRace(true);
        for(int mode=0;mode<=4;mode++){
            completionRace(false,mode);
            completionRace(true,mode);
        }
        for(int mode=0;mode<3;mode++) {
            Capture c=new Capture(); c.mEventHandler.mode=mode;
            SlowMoCapture s=begin(c); fail(s);
            if(mode==0){
                check(c.mWrapper.starts==0,"early");
                c.mEventHandler.pending.run();
                check(c.mWrapper.starts==1,"stock");
            } else check(c.mEventHandler.pending==null&&c.mWrapper.starts==0,"refused-start");
            check(s.mCapture==null,"retained-mode-"+mode);
            if(mode!=0) {
                c.mEventHandler.mode=0;
                fail(begin(c)); c.mEventHandler.pending.run();
                check(c.mWrapper.starts==1,"retry-after-rejection");
            }
            release(c);
        }
        Capture c=new Capture(); SlowMoCapture s=begin(c); fail(s);
        Runnable stale=c.mEventHandler.pending;
        release(c); stale.run();
        check(c.mWrapper.starts==0&&of(c,false)==null,"released");
        s=begin(c); fail(s); stale=c.mEventHandler.pending;
        check(stopCapture(c),"pending-stop");
        s=begin(c); fail(s); stale.run();
        check(c.mWrapper.starts==0,"stale-retry");
        c.mEventHandler.pending.run();
        check(c.mWrapper.starts==1,"fresh-retry");
        release(c);
        c=new Capture(); c.mEventHandler=null; fail(begin(c));
        check(c.mWrapper.starts==1,"no-handler"); release(c);
        c=new Capture(); s=begin(c);
        s.onFinished(s.mExport,true,"done");
        check(c.mEventHandler.done==1&&c.mWrapper.starts==0&&progress(c)==1f,"success"); release(c);
        c=new Capture(); s=begin(c); stopCapture(c);
        int before=Os.clears;
        check(s.mExport.cancelled,"cancel"); s.onFinished(s.mExport,false,"cancelled");
        check(Os.clears==before+1&&c.mEventHandler.done==0,"partial-output");
        check(s.mCapture==null&&c.mEventHandler.pending==null&&c.mWrapper.starts==0,"cancelled"); release(c);
        // Gallery's section object lost a member: the stock export runs and the log says why.
        c=new Capture(); source(c,new FileDescriptor()); output(c,new FileDescriptor()); parameter(c,1012,89); startEnd(c,0,2000);
        Log.last=""; dynamicViewing(c,List.of(new Object()));
        check(!startCapture(c)&&Log.last.startsWith("save: stock path (the slow section cannot be read: java.lang.NoSuchMethodException"),"unreadable-section-silent"); release(c);
        if(!errors.isEmpty()) throw new AssertionError(errors);
    }
}
class SlowMoExport {
    static final String FILM_PROPERTY="film";
    interface Listener { void onFinished(SlowMoExport e,boolean ok,String detail); }
    boolean offline,started,cancelled;
    SlowMoExport(Object... args){ offline=(boolean)args[args.length-1]; }
    void start(){ started=true; }
    boolean isOffline(){ return offline; }
    void cancel(){ cancelled=true; }
    float getProgress(){ return 0; }
}
JAVA
} >"$work/SlowMoCapture.java"
java -XX:ActiveProcessorCount=1 "$work/SlowMoCapture.java"
# The packaged helper must include both sides of the cancellation handshake.
capture=save_smali/SlowMoCapture.smali
task='save_smali/SlowMoCapture$Fallback.smali'
sed -n '/^\.method .* stop()Z$/,/^\.end method/p' "$capture" | grep -F 'SlowMoCapture$Fallback;->capture:' >/dev/null
sed -n '/^\.method .* fallback(Ljava\/lang\/Object;)V$/,/^\.end method/p' "$capture" | sed '/^$/d' |
    grep -A1 -F 'Handler;->post(Ljava/lang/Runnable;)Z' | grep -F 'move-result ' >/dev/null
sed -n '/^\.method .* run()V$/,/^\.end method/p' "$task" | grep -F 'pending(Lcom/samsung/android/media/slowmo/SlowMoCapture;)Lcom/samsung/android/media/slowmo/SlowMoCapture$Fallback;' >/dev/null
# A previous generated helper checked cancellation only after the success return.
sed -n '/^\.method .* onFinished(/,/^\.end method/p' "$capture" |
    awk '/SlowMoCapture;->mCancelled:Z/{checked=1} /Handler;->sendMessage\(/{guarded=checked} END{exit !guarded}'
