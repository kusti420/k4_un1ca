#!/usr/bin/env bash
# Exercise the exporter math with real WSOLA, including the 2% cutoff.
set -euo pipefail
cd "$(dirname "$0")/.."
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
{
cat <<'JAVA'
import com.samsung.android.media.slowmo.TimeStretch;
class Budget {
    static int checks;
    static void run(int delay, int tail, int ch, int rate, int scale) {
        int mExpected = 60 * scale + 1, mStartMs = 0, mEndMs = 2000;
        long mFrameUs = 33333, startUs = 0, bufUs = delay * 1000L;
        float mRate = 1f / scale;
        short[] in = new short[(2000 - delay - tail) * rate / 1000 * ch];
        long leadFrames;
JAVA
sed -n '/^ *leadFrames = Math.round/p; /^ *int inFrames = in.length/,/^ *short\[\] out = TimeStretch.stretch/p' SlowMoExport.java
cat <<'JAVA'
        long target = mExpected * mFrameUs * rate / 1000000L;
        long actual = leadFrames + out.length / ch;
        long expected = tail == 0 ? target : leadFrames + (long)in.length / ch * scale;
        if (leadFrames != Math.round(delay * rate * scale / 1000.0)
                || actual > expected || actual < expected - 1 || out.length % ch != 0)
            throw new AssertionError(delay+"ms lead "+leadFrames+" + "+out.length/ch+" vs "+expected);
        checks++;
    }
    public static void main(String[] args) {
        for (int ch : new int[]{1,2}) for (int scale : new int[]{4,2}) {
            for (int delay : new int[]{0,40,41,300}) run(delay,0,ch,8000,scale);
            run(40,200,ch,8000,scale);
            run(40,0,ch,44100,scale);
        }
        System.out.println("Audio timeline checks "+checks);
    }
}
JAVA
} >"$tmp/Budget.java"
javac -J-XX:ActiveProcessorCount=1 -d "$tmp" TimeStretch.java "$tmp/Budget.java"
java -XX:ActiveProcessorCount=1 -cp "$tmp" Budget
