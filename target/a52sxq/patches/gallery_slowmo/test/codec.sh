#!/usr/bin/env bash
# Exercise both decoder finally blocks and the finish teardown with failing codecs.
set -euo pipefail
cd "$(dirname "$0")/.."
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
{
cat <<'JAVA'
class CodecCheck {
    static int errors;
    static class MediaCodec {
        int stops, releases, fail;
        MediaCodec(int fail) { this.fail = fail; }
        void stop() { stops++; if ((fail & 1) != 0) throw new IllegalStateException("not started"); }
        void release() { releases++; if ((fail & 2) != 0) throw new IllegalStateException("release"); }
        void check(String role, int expectedStops) {
            if (stops != expectedStops || releases != 1) {
                System.err.println(role+" failure mask "+fail+" stops="+stops+" releases="+releases);
                errors++;
            }
        }
    }
    static final String TAG = "test";
    static class Log { static void w(String tag, String msg, Throwable t) {} }
JAVA
sed -n '/^    private static void releaseCodec(/,/^    }$/p' SlowMoExport.java
cat <<'JAVA'
    static void audio(MediaCodec ex, MediaCodec dec, MediaCodec enc) {
JAVA
sed -n '/private void prepareAudio(/,/^    }$/p' SlowMoExport.java | sed -n '/^        } finally {$/,/^        }$/ { /^            /p; }'
echo '    }'
echo '    static void video(MediaCodec ex, MediaCodec dec) {'
sed -n '/private int decodeSection(/,/^    }$/p' SlowMoExport.java | sed -n '/^        } finally {$/,/^        }$/ { /^            /p; }'
echo '    }'
echo '    static void finish(MediaCodec mMuxer, MediaCodec mEncoder, MediaCodec mSurface, String detail) {'
echo '        boolean stopOk = false; int mTrack = 1;'
sed -n '/^    private void finish(/,/^    }$/p' SlowMoExport.java | sed -n '/try { if (mTrack >= 0)/,/try { if (mSurface != null)/p'
cat <<'JAVA'
        if (!"original".equals(detail) || stopOk) throw new AssertionError("lost export error");
    }
    public static void main(String[] args) {
        for (int mask=0; mask<4; mask++) {
            MediaCodec a=new MediaCodec(0), ad=new MediaCodec(mask), ae=new MediaCodec(mask);
            audio(a,ad,ae);
            a.check("audio extractor",0); ad.check("audio decoder",1); ae.check("audio encoder",1);
            MediaCodec v=new MediaCodec(0), vd=new MediaCodec(mask);
            video(v,vd);
            v.check("video extractor",0); vd.check("video decoder",1);
            MediaCodec mux=new MediaCodec(mask), ve=new MediaCodec(mask), surface=new MediaCodec(0);
            finish(mux,ve,surface,"original");
            mux.check("muxer",1); ve.check("video encoder",1); surface.check("surface",0);
        }
        MediaCodec partial = new MediaCodec(1);
        audio(new MediaCodec(0),partial,null);
        partial.check("audio decoder before encoder created",1);
        video(new MediaCodec(0),null);
        finish(null,null,null,"original");
        if (errors != 0) throw new AssertionError(errors+" teardown failures");
        System.out.println("Codec teardown: 4 roles x 4 stop/release outcomes and partial startup passed");
    }
}
JAVA
} > "$work/CodecCheck.java"
java -XX:ActiveProcessorCount=1 "$work/CodecCheck.java"
# Reject stale packaged teardown even if the Java source passed.
python3 - <<'PY'
from pathlib import Path
import re
smali = Path("save_smali/SlowMoExport.smali").read_text()
for method, minimum in (("prepareAudio", 2), ("decodeSection", 1), ("finish", 1)):
    body, = re.findall(r"^\.method private blacklist " + method + r"\(.*?^\.end method", smali, re.S | re.M)
    if body.count("->releaseCodec(Landroid/media/MediaCodec;)V") < minimum:
        raise SystemExit("missing packaged codec cleanup in " + method)
helper, = re.findall(r"^\.method private static blacklist releaseCodec\(.*?^\.end method", smali, re.S | re.M)
stop = "Landroid/media/MediaCodec;->stop()V"
release = "Landroid/media/MediaCodec;->release()V"
if smali.count(stop) != 1 or smali.count(release) != 1 or ".catchall" not in helper.split(stop)[1].split(release)[0]:
    raise SystemExit("codec release must be independent of stop")
PY
