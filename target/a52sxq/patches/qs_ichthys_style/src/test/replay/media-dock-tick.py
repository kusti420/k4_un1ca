"""The media dock's position ticker asks the session for its metadata only when the metadata changed.

MediaController.getMetadata() is a binder call that carries the cover, and the ticker runs on SystemUI's main thread.
The dock's real bind, ticker and progress code run against a fake session on a fake clock. The progress line is
compared with what reading the session at that instant would show (the earlier code did that).
"""
from pathlib import Path
import re
import subprocess
import sys
import tempfile

if not __debug__:
    raise RuntimeError("run without -O")

ROOT = Path(__file__).resolve().parents[2] / 'com/android/systemui/samsung/quicksetting/shoal'
SRC = (Path(sys.argv[1]) if len(sys.argv) > 1 else ROOT / 'ShoalMediaDock.java').read_text()


def block(head, required=True):
    """The whole declarations that start with a line matching head."""
    found = [m.group() + '\n' for m in
             re.finditer(r'^([ ]*)' + head + r'[^\n]*?(?:\{[^\n]*\}|\{\n.*?^\1\}\;?)[ ]*$', SRC, re.M | re.S)]
    assert found or not required, head
    return ''.join(found)


methods = ''.join(block(n) for n in (r'static CharSequence titleOf\(', r'static Bitmap artOf\(',
                                     r'private static float progressOf\(', r'private void bind\(MediaController c\)',
                                     r'private void updateProgress\(float target\)', r'private void tick\(\)'))
methods += block(r'private static long durationOf\(', False)
fields = ''.join(re.findall(r'^    private float progressFrom[^\n]*\n|^    private long (?:progressAt|duration)\b[^\n]*\n',
                            SRC, re.M))

FIXTURE = r'''package com.android.systemui.samsung.quicksetting.shoal;

class DockTick {
    static long now;
    static final int GONE = 8, VISIBLE = 0;
    static final String G_PAUSE = "pause", G_PLAY = "play", G_PREV = "prev", G_NEXT = "next";
    static class SystemClock {
        static long uptimeMillis() { return now; }
        static long elapsedRealtime() { return now; }
    }
    static class TextUtils { static boolean isEmpty(CharSequence s) { return s == null || s.length() == 0; } }
    static class Bitmap { boolean isRecycled() { return false; } }
    static class MediaMetadata {
        static final String METADATA_KEY_TITLE = "t", METADATA_KEY_DISPLAY_TITLE = "dt", METADATA_KEY_ART = "a",
                METADATA_KEY_ALBUM_ART = "aa", METADATA_KEY_DISPLAY_ICON = "di", METADATA_KEY_DURATION = "d";
        final String title; final long duration;
        MediaMetadata(String t, long d) { title = t; duration = d; }
        CharSequence getText(String k) { return k.equals(METADATA_KEY_TITLE) ? title : null; }
        Bitmap getBitmap(String k) { return null; }
        long getLong(String k) { return duration; }
    }
    static class PlaybackState {
        static final int STATE_PLAYING = 3, ACTION_PAUSE = 2, ACTION_PLAY = 4, ACTION_PLAY_PAUSE = 512;
        final int state; final long position, time; final float speed;
        PlaybackState(int s, long p, long t, float v) { state = s; position = p; time = t; speed = v; }
        int getState() { return state; }
        long getPosition() { return position; }
        long getLastPositionUpdateTime() { return time; }
        float getPlaybackSpeed() { return speed; }
        long getActions() { return 0; }
    }
    static class MediaController {
        MediaMetadata metadata; PlaybackState state; int metadataCalls;
        MediaMetadata getMetadata() { metadataCalls++; return metadata; }
        PlaybackState getPlaybackState() { return state; }
    }
    static class Handler {
        Runnable queued; long due;
        void removeCallbacks(Runnable r) { if (queued == r) queued = null; }
        void postDelayed(Runnable r, long d) { queued = r; due = now + d; }
    }
    static class Label { void setText(CharSequence s) {} void setVisibility(int v) {} }
    static class Art { void setBitmap(Bitmap b) {} }
    static class Button {
        void setGlyph(String g) {} void setBuffering(boolean b) {} void setUsable(boolean b) {}
        void setContentDescription(CharSequence s) {} void setVisibility(int v) {}
    }
    static class Slots {
        Object extra;
        static Slots of(Object ctx, MediaController c, PlaybackState ps, boolean custom) { return new Slots(); }
        void apply(Button b, String g, int i, String d) {}
        void applyCustom(Button b, Object e) {}
    }
    final Handler main = new Handler();
    final Runnable ticker = this::tick;
    final Label title = new Label(), artist = new Label();
    final Art art = new Art();
    final Button playPause = new Button(), prev = new Button(), next = new Button(), extra = new Button();
    boolean listening = true, customButton;
    Object appear;
    MediaController shown;
'''
TAIL = r'''
    Object getContext() { return null; }
    void setContentDescription(CharSequence s) {}
    void show(boolean b) {}
    void invalidate() {}
    boolean ownsMedia() { return true; }
    void clearMedia() {}
    String string(String n, String f) { return f; }
    static CharSequence subtitleOf(Object ctx, MediaController c, MediaMetadata m) { return null; }
    static int stateOf(MediaController c) { return c.state.state; }
    static boolean isPlaying(int s) { return s == 3; }
    static boolean isBuffering(int s) { return s == 6; }

    /** What reading the session now gives. */
    float truth() {
        PlaybackState ps = shown.state;
        long d = shown.metadata.duration;
        if (d <= 0) return Float.NaN;
        return ShoalMediaMath.fraction(ShoalMediaMath.position(ps.position, ps.time, ps.speed,
                ps.state == 3, now, d), d);
    }

    void advance(long ms) {
        long end = now + ms;
        while (main.queued != null && main.due <= end) {
            now = main.due;
            Runnable r = main.queued;
            main.queued = null;
            r.run();
        }
        now = end;
    }

    static void check(boolean ok, String label) { if (!ok) throw new AssertionError(label); }

    /** Runs 10 s, then settles past the last tick: the line is where the session says. */
    void follows(String label) {
        advance(10000);
        float want = truth(), got = progressShown;
        boolean same = want != want ? got != got : Math.abs(want - got) < 0.004f;
        check(same, label + ": line " + got + ", session " + want);
    }

    public static void main(String[] args) {
        DockTick d = new DockTick();
        MediaController c = new MediaController();
        c.metadata = new MediaMetadata("one", 200000);
        c.state = new PlaybackState(3, 0, now, 1f);
        d.shown = c;
        d.bind(c);
        int bindCalls = c.metadataCalls;
        c.metadataCalls = 0;
        d.advance(10000);
        System.out.println("getMetadata: " + bindCalls + " per bind, " + c.metadataCalls + " in 10 s of playback");
        check(bindCalls == 1, "bind reads the metadata " + bindCalls + " times");
        check(c.metadataCalls == 0, "the ticker reads the metadata " + c.metadataCalls + " times in 10 s");
        d.follows("playing");
        c.state = new PlaybackState(3, 150000, now, 2f);
        d.bind(c);
        d.follows("seek and speed");
        c.metadata = new MediaMetadata("two", 90000);
        c.state = new PlaybackState(3, 0, now, 1f);
        d.bind(c);
        d.follows("track change");
        c.metadata = new MediaMetadata("two", 400000);
        d.bind(c);
        d.follows("duration change");
        c.metadata = new MediaMetadata("live", 0);
        d.bind(c);
        d.follows("no duration");
        c.metadata = new MediaMetadata("three", 300000);
        d.bind(c);
        d.follows("duration arrives");
        c.state = new PlaybackState(2, 60000, now, 0f);
        d.bind(c);
        d.follows("paused");
        System.out.println("PASS media dock ticker");
    }
}
'''

with tempfile.TemporaryDirectory() as tmp:
    java = Path(tmp) / 'DockTick.java'
    java.write_text(FIXTURE + fields + methods + TAIL)
    subprocess.run(['javac', '-d', tmp, str(java), str(ROOT / 'ShoalMediaMath.java')], check=True)
    sys.exit(subprocess.run(['java', '-cp', tmp, 'com.android.systemui.samsung.quicksetting.shoal.DockTick']).returncode)
