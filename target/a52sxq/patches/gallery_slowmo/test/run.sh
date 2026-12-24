#!/usr/bin/env bash
# Run the real finish decision without Android codecs or a display.
set -euo pipefail
cd "$(dirname "$0")/.."
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
{
    cat <<'JAVA'
class Completion {
    static boolean accept(boolean mOffline, int mExpected, int mWritten, boolean stopOk, int mEndMs, int mFps) {
        int mStartMs=1000, mScale=4;
        String detail=null;
JAVA
    sed -n '/^    private void finish(/,$p' SlowMoExport.java | sed -n '/^        int expected = /,/^        if (stopOk /p'
    cat <<'JAVA'
        return stopOk;
    }
    public static void main(String[] args) {
        for (int fps : new int[]{24,30}) {
            int frames=(int)Math.floor(60 * 4 * (fps == 24 ? 23.976 : 29.97));
            if (!accept(false,0,frames,true,61000,fps) || accept(false,0,frames-1,true,61000,fps))
                throw new AssertionError("fractional cadence at " + fps);
        }
        if (accept(false,1,0,true,1001,30) || !accept(false,1,1,true,1001,30)) throw new AssertionError("sub-frame clip");
        for (boolean offline : new boolean[]{false,true}) {
            int required=offline ? 237 : 239;
            for (int n : new int[]{180,0,119,120,required-1,required,required+1,required+2})
                for (boolean stopped : new boolean[]{true,false})
                    if (accept(offline,237,n,stopped,3000,30) != (stopped && n>=required))
                        throw new AssertionError("offline="+offline+" frames="+n+" stopped="+stopped);
        }
    }
}
JAVA
} > "$work/Completion.java"
java -XX:ActiveProcessorCount=1 "$work/Completion.java"
# The ROM consumes smali. Require a direct comparison with the expected count.
sed -n '/^\.method private blacklist finish(/,/^\.end method/p' save_smali/SlowMoExport.smali | grep -F "const-wide/16 v4, 0x3e9" >/dev/null
sed -n '/^\.method private blacklist finish(/,/^\.end method/p' save_smali/SlowMoExport.smali |
    sed '/^$/d' | grep -A1 -- '->mWritten:I' | grep -E '^    if-ge v2, v1, :cond_' >/dev/null
bash test/drain.sh
bash test/fallback.sh
bash test/audio.sh
bash test/eos.sh
bash test/codec.sh
bash test/unmap.sh
echo 'Gallery slow motion: 38 completion cases and packaged frame guard checked'
bash test/budget.sh
