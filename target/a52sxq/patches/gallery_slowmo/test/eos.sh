#!/usr/bin/env bash
# A nonempty output prefix is not EOS. Replay prepareAudio at both callers.
set -euo pipefail
cd "$(dirname "$0")/.."
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
{
cat <<'JAVA'
import java.nio.ByteBuffer;
import java.util.ArrayList;
class Eos {
    static final String TAG = "test";
    static class Log { static void w(String tag, String message, Throwable failure) {} }
    static int mode, opened, released;
    static class SystemClock { static long now; static long elapsedRealtime(){return now+=500;} }
    static class MediaFormat {
        static final String KEY_MIME="mime", KEY_SAMPLE_RATE="rate", KEY_CHANNEL_COUNT="ch",
            KEY_PCM_ENCODING="pcm", KEY_AAC_PROFILE="profile", KEY_BIT_RATE="rate",
            KEY_MAX_INPUT_SIZE="size", MIMETYPE_AUDIO_AAC="audio/aac";
        static MediaFormat createAudioFormat(String mime,int rate,int ch){return new MediaFormat();}
        String getString(String k){return MIMETYPE_AUDIO_AAC;}
        int getInteger(String k){return k.equals(KEY_SAMPLE_RATE)?8000:1;}
        boolean containsKey(String k){return false;}
        void setInteger(String k,int value){}
    }
    static class MediaCodecInfo { static class CodecProfileLevel { static final int AACObjectLC=2; } }
    static class MediaExtractor {
        static final int SEEK_TO_PREVIOUS_SYNC=0;
        void setDataSource(int in,int offset,int length){}
        int getTrackCount(){return mode==3?0:1;}
        MediaFormat getTrackFormat(int i){return new MediaFormat();}
        void selectTrack(int i){}
        void seekTo(long t,int s){}
        int reads;
        int readSampleData(ByteBuffer b,int offset){return reads++==0?4:-1;}
        long getSampleTime(){return reads==1?0:-1;}
        void advance(){}
        void release(){}
    }
    static class MediaCodec {
        static final int BUFFER_FLAG_END_OF_STREAM=4, BUFFER_FLAG_CODEC_CONFIG=2,
            BUFFER_FLAG_KEY_FRAME=1, INFO_OUTPUT_FORMAT_CHANGED=-2, CONFIGURE_FLAG_ENCODE=1;
        static class BufferInfo { int flags,size,offset; long presentationTimeUs; }
        static MediaCodec createDecoderByType(String s){return new MediaCodec(false);}
        static MediaCodec createEncoderByType(String s){return new MediaCodec(true);}
        boolean encoder;
        int calls;
        MediaCodec(boolean e){encoder=e;opened++;}
        void configure(MediaFormat f,Object a,Object b,int flags){}
        void start(){}
        void stop(){}
        void release(){released++;}
        MediaFormat getOutputFormat(){return new MediaFormat();}
        int dequeueInputBuffer(long timeout){return 0;}
        void queueInputBuffer(int i,int offset,int size,long pts,int flags){}
        ByteBuffer getInputBuffer(int i){return ByteBuffer.allocate(8192);}
        ByteBuffer getOutputBuffer(int i){return ByteBuffer.allocate(3200);}
        void releaseOutputBuffer(int i,boolean render){}
        int dequeueOutputBuffer(BufferInfo info,long timeout){
            if(++calls==1) return INFO_OUTPUT_FORMAT_CHANGED;
            boolean stall=mode==(encoder?2:1);
            if(calls>2 && stall) return -1;
            info.size=calls==2 ? (encoder?4:3200) : 0;
            info.flags=stall || (mode==4 && calls==2) ? 0 : BUFFER_FLAG_END_OF_STREAM;
            return 0;
        }
    }
    static class TimeStretch { static short[] stretch(short[] in,int ch,int rate,double factor){return in;} }
    int mIn,mInOffset,mInLength,mStartMs,mEndMs=1000,mRate=1,mExpected=30,mFrameUs=33333;
    boolean mAudio=true;
    MediaFormat mAudioFormat;
    ArrayList<ByteBuffer> mAudioData=new ArrayList<>();
    ArrayList<long[]> mAudioInfo=new ArrayList<>();
    String mAudioNote="";
JAVA
sed -n '/private void prepareAudio(/,/^    }$/p; /private static void releaseCodec(/,/^    }$/p' SlowMoExport.java |
    sed 's/android.media.AudioFormat.ENCODING_PCM_16BIT/2/'
echo '    void launch(boolean offline){ if(offline){'
grep 'if (mAudio) try { prepareAudio();' SlowMoExport.java | tail -1
echo '    }else{'
grep 'if (mAudio) try { prepareAudio();' SlowMoExport.java | head -1
cat <<'JAVA'
    }}
    public static void main(String[] args) {
        int failures=0;
        for(boolean offline:new boolean[]{false,true}) for(mode=0;mode<=4;mode++){
            opened=released=0;
            Eos e=new Eos();
            e.launch(offline);
            boolean valid=mode==0||mode==4;
            int samples=valid?1:0;
            String detail=mode==1?"audio decoder timeout":mode==2?"audio encoder timeout":
                    mode==3?"no audio track":"1 AAC frames";
            if((e.mAudioFormat!=null)!=valid || e.mAudioData.size()!=samples ||
                    e.mAudioInfo.size()!=samples || !e.mAudioNote.contains(detail) ||
                    opened!=released || opened!=(mode==3?0:mode==1?1:2)) {
                System.err.println("offline="+offline+" expected "+detail+" got "+e.mAudioNote);
                failures++;
            }
        }
        if(failures!=0) throw new AssertionError(failures+" audio EOS failures");
    }
}
JAVA
} >"$work/Eos.java"
java -XX:ActiveProcessorCount=1 "$work/Eos.java"
sed -n '/^\.method private blacklist prepareAudio(/,/^\.end method/p' save_smali/SlowMoExport.smali |
    awk '/"audio decoder timeout"/ { stage="decoder" }
         /"audio encoder timeout"/ { stage="encoder" }
         /IllegalStateException;-><init>/ && stage { constructed=stage }
         /throw / && constructed { seen[constructed]++; constructed=stage="" }
         END { exit !(seen["decoder"]==1 && seen["encoder"]==1) }'
echo 'Gallery slow motion: 10 audio EOS controls and packaged timeout paths passed'
