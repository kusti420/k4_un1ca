#!/usr/bin/env bash
# Replay handler completion with deterministic interleavings at each bounded join.
set -euo pipefail
cd "$(dirname "$0")/.."
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
{
cat <<'JAVA'
class Finish {
    static final String TAG = "test";
    static class Log { static void w(String tag, String message, Throwable failure) {} }
    static class Thread {
        boolean alive;
        Runnable action;
        static Thread currentThread() { return null; }
        void join(long ms) throws InterruptedException { if (action != null) action.run(); }
        boolean isAlive() { return alive; }
    }
    Thread mWorker, mDrain = new Thread();
    Object mPlayer;
    Class<?> mPlayerClass;
    boolean mDone, mCancelled, mOffline, mStop, success;
    int mTrack, mWritten=60, mExpected=61, mStartMs, mEndMs=1000, mScale=2, mFps=30, calls, releases;
    String mError, reason;
    Finish mMuxer=this, mEncoder=this, mSurface=this, mThread=this, mListener=this;
    void stop() {}
    void signalEndOfInputStream() {}
    void release() { releases++; }
    void quitSafely() {}
    void releaseWakeLock() {}
    void onFinished(Finish export, boolean ok, String detail) {
        calls++;
        success=ok;
        reason=detail;
    }
JAVA
sed -n '/^    private static void releaseCodec(/,/^    }$/p' SlowMoExport.java | sed 's/MediaCodec/Finish/g'
sed -n '/^    private void finish(/,/^    }/p' SlowMoExport.java | sed '/Log.i(TAG,/,+1d'
cat <<'JAVA'
    void check(String expected) {
        finish(true,null);
        finish(true,null);
        if (calls!=1 || releases!=3 || !mDone || success!=(expected==null)
                || !java.util.Objects.equals(reason,expected))
            throw new AssertionError("expected "+expected+" got ok="+success+" detail="+reason);
    }
    public static void main(String[] args) {
        new Finish().check(null);
        Finish late=new Finish();
        late.mDrain.action=()->late.mError="encoder: writeAudio failed";
        late.check("encoder: writeAudio failed");
        Finish stalled=new Finish();
        stalled.mDrain.alive=true;
        stalled.check("encoder drain timeout");
        Finish cancelled=new Finish();
        cancelled.mDrain.action=()->cancelled.mCancelled=true;
        cancelled.check("cancelled");
        for (int i=0;i<3;i++) {
            Finish offline=new Finish();
            offline.mOffline=true;
            offline.mWritten=61;
            offline.mWorker=new Thread();
            if (i==1) offline.mWorker.action=()->offline.mError="offline render failed";
            if (i==2) offline.mWorker.alive=true;
            offline.check(i==0 ? null : i==1 ? "offline render failed" : "offline render timeout");
        }
        Finish failed=new Finish();
        failed.mError="secondary";
        failed.finish(false,"original");
        failed.check("original");
    }
}
JAVA
} >"$work/Finish.java"
java -XX:ActiveProcessorCount=1 "$work/Finish.java"
# The packaged handler must reconcile the completed writes after both joins.
sed -n '/^\.method private blacklist finish(/,/^\.end method/p' save_smali/SlowMoExport.smali |
    awk '/Thread;->join\(/ { joins++; joined=NR }
         /Thread;->isAlive\(/ { checks++; checked=NR }
         /->mError:/ { error=NR }
         /->mDone:Z/ && /iput/ { done=NR }
         END { exit !(joins==2 && checks==2 && joined<checked && checked<error && error<done) }'
echo 'Gallery slow motion: 8 completion interleavings and packaged drain checks passed'
