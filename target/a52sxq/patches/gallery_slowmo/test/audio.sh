#!/usr/bin/env bash
# Drive the actual track selection and audio writer with both codec callback orders.
set -euo pipefail
cd "$(dirname "$0")/.."
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
{
cat <<'JAVA'
import java.nio.ByteBuffer;
import java.util.ArrayList;
class Audio {
    static class MediaCodec {
        static final int INFO_OUTPUT_FORMAT_CHANGED = -2;
        static class BufferInfo { void set(int o, int n, long pts, int flags) {} }
    }
    boolean mAudio, mStop, mDone, mCancelled, early;
    int mode, starts, tracks, writes, mTrack, mAudioNext, mAudioTrack = -1;
    Object mAudioFormat;
    String mAudioNote;
    ArrayList<ByteBuffer> mAudioData = new ArrayList<>();
    ArrayList<long[]> mAudioInfo = new ArrayList<>();
    Audio mDrain = this, mEncoder = this;
    class Muxer {
        int addTrack(Object f) { return tracks++; }
        void start() {}
        void writeSampleData(int track, ByteBuffer b, MediaCodec.BufferInfo i) {
            if (track != 1) throw new AssertionError();
            writes++;
        }
    }
    Muxer mMuxer = new Muxer();
    Object getOutputFormat() { return "video"; }
    void start() { starts++; if (early) format(); }
    void prepareAudio() {
        if (mode == 2) return;
        mAudioFormat = "aac";
        mAudioData.add(ByteBuffer.allocate(1));
        mAudioInfo.add(new long[]{0,0});
        if (mode == 3) throw new IllegalStateException();
        mCancelled = mode == 4;
        mStop = mode == 5;
        mDone = mode == 6;
    }
    void format() {
        int i = MediaCodec.INFO_OUTPUT_FORMAT_CHANGED;
        do {
JAVA
sed -n '/if (i == MediaCodec.INFO_OUTPUT_FORMAT_CHANGED)/p' SlowMoExport.java
echo '        } while (false); }'
sed -n '/private void writeAudio(/,/^    }/p' SlowMoExport.java
echo '    void launch() {'
sed -n '/private void beginOffline(/,/mWorker.start()/ { /mDrain.start()/p; }' SlowMoExport.java
sed -n '/mExpected = expected;/,/\/\/ pass 2:/ { /mExpected = expected;/d; p; }' SlowMoExport.java
cat <<'JAVA'
    }
    void check(int scenario, boolean immediate) {
        mode = scenario;
        early = immediate;
        mAudio = mode != 1;
        launch();
        if (!early && starts == 1) format();
        writeAudio(0);
        int expected = mode == 0 ? 1 : 0;
        int drains = mode >= 4 ? 0 : 1;
        if (starts != drains || tracks != drains + expected || writes != expected)
            throw new AssertionError("mode=" + mode + " immediate=" + early +
                " starts=" + starts + " tracks=" + tracks + " audio writes=" + writes);
    }
    public static void main(String[] args) {
        for (int i = 0; i <= 6; i++) {
            new Audio().check(i, true);
            new Audio().check(i, false);
        }
    }
}
JAVA
} > "$work/Audio.java"
java -XX:ActiveProcessorCount=1 "$work/Audio.java"
for method in beginOffline renderOffline begin; do
    sed -n "/^\.method private blacklist $method(/,/^\.end method/p" save_smali/SlowMoExport.smali |
        awk -v method="$method" '
            /->mWorker:/ { worker = NR }
            /->mDrain:/ { drain = NR }
            /->prepareAudio\(/ { audio = NR }
            /Ljava\/lang\/Thread;->start\(/ { starts++; start = NR }
            END {
                if (starts != 1) exit 1
                if (method == "beginOffline") exit !(worker && worker < start)
                exit !(audio && audio < drain && drain < start)
            }'
done
echo 'Gallery slow motion: 14 audio cases and packaged thread ordering checked'
