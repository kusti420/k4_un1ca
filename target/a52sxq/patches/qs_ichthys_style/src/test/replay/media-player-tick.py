"""The full media player redraws only while something moves, from the state its callbacks delivered.

The real ticker, page bind, callback and seek touch code run against a fake session that hands out its position as
the system does (MediaSessionRecord.getPlaybackState extrapolates playing, fast forward and rewind), on a fake clock.
What is shown is compared with what reading the session at that instant would show (the earlier code did that).
"""
from pathlib import Path
import re
import subprocess
import sys
import tempfile

if not __debug__:
    raise RuntimeError("run without -O")

ROOT = Path(__file__).resolve().parents[2] / 'com/android/systemui/samsung/quicksetting/shoal'
SRC = (Path(sys.argv[1]) if len(sys.argv) > 1 else ROOT / 'ShoalMediaPlayer.java').read_text()


def block(text, head, required=True):
    """The whole declaration that starts with the line matching head, or '' when it is optional and absent."""
    match = re.search(r'^([ ]*)' + head + r'[^\n]*?(?:\{[^\n]*\}|\{\n.*?^\1\}\;?)[ ]*$', text, re.M | re.S)
    assert match or not required, head
    return match.group() + '\n' if match else ''


page = SRC[SRC.index('    private final class Page extends LinearLayout {'):]
seek = page[page.index('        private final class Seek extends View {'):]
ticker = ''.join(block(SRC, r'private void ' + n + r'\(\)', n == 'tick') for n in ('wake', 'tick'))
ticker += block(SRC, r'void release\(\)')
ticker_fields = ''.join(re.findall(r'^    private boolean ticking;\n', SRC, re.M))
opened = ''.join(line + '\n' for line in block(SRC, r'private void enter\(\)').splitlines()
                 if re.search(r'main\.post\(ticker\)|wake\(\)', line))

page_fields = ''.join(re.findall(
    r'^        private (?:PlaybackState playback|long duration|boolean stale|boolean due|boolean heard)\b[^\n]*\n',
    page, re.M))
members = block(page, r'private UserHandle owner\(\)') + block(page, r'private final MediaController\.Callback cb')
members += block(page, r'void release\(\)') + block(page, r'void bind\(\)') + block(page, r'void tickProgress\(\)')
for head in (r'private void lose\(\)', r'private void keep\(', r'private boolean advancing\(\)', r'boolean moving\(\)',
             r'private void show\(TextView'):
    members += block(page, head, False)
register = re.search(r'^            try \{\n                controller\.registerCallback\(cb, main\);\n.*?^            \}\n',
                     page, re.M | re.S).group()
touch = block(seek, r'public boolean onTouchEvent') + block(seek, r'private void redraw\(\)', False)

FIXTURE = r'''
import java.util.*;

public class TickReplay {
    static long now = 100000, reads, userCalls, refreshes;
    static final class SystemClock { static long elapsedRealtime() { return now; } }
    static final class Log { static void w(String a, String b, Throwable t) {} }
    static final class ShoalQs { static final String TAG = "t"; }
    static final class Handler {
        final ArrayList<Runnable> run = new ArrayList<>();
        final ArrayList<Long> at = new ArrayList<>();
        void post(Runnable r) { postDelayed(r, 0); }
        void postDelayed(Runnable r, long d) { run.add(r); at.add(now + d); }
        void removeCallbacks(Runnable r) {
            for (int i = run.size() - 1; i >= 0; i--) if (run.get(i) == r) { run.remove(i); at.remove(i); }
        }
        void advance(long ms) {
            long end = now + ms;
            while (true) {
                int best = -1;
                for (int i = 0; i < at.size(); i++) if (at.get(i) <= end && (best < 0 || at.get(i) < at.get(best))) best = i;
                if (best < 0) break;
                now = at.remove(best);
                run.remove(best).run();
            }
            now = end;
        }
    }
    static final class PlaybackState {
        static final int STATE_NONE = 0, STATE_STOPPED = 1, STATE_PAUSED = 2, STATE_PLAYING = 3,
                STATE_FAST_FORWARDING = 4, STATE_REWINDING = 5, STATE_BUFFERING = 6;
        static final long ACTION_SEEK_TO = 256;
        final int state; final long position, updated; final float speed; final long actions;
        PlaybackState(int s, long p, long u, float v, long a) { state = s; position = p; updated = u; speed = v; actions = a; }
        int getState() { return state; }
        long getPosition() { return position; }
        long getLastPositionUpdateTime() { return updated; }
        float getPlaybackSpeed() { return speed; }
        long getActions() { return actions; }
    }
    static final class MediaMetadata {
        static final String METADATA_KEY_DURATION = "d";
        final String title; final long duration;
        MediaMetadata(String t, long d) { title = t; duration = d; }
        long getLong(String k) { return duration; }
    }
    static final class UserHandle {}
    static final class MediaController {
        static abstract class Callback {
            public void onPlaybackStateChanged(PlaybackState s) {}
            public void onMetadataChanged(MediaMetadata m) {}
        }
        static final class TransportControls { long sought = -1; void seekTo(long to) { sought = to; } }
        final TransportControls controls = new TransportControls();
        PlaybackState raw; MediaMetadata meta; boolean refuse;
        final ArrayList<Callback> callbacks = new ArrayList<>();
        Handler handler;
        void registerCallback(Callback c, Handler h) { if (refuse) throw new IllegalStateException(); callbacks.add(c); handler = h; }
        void unregisterCallback(Callback c) { callbacks.remove(c); }
        TransportControls getTransportControls() { return controls; }
        String getPackageName() { return "app"; }
        MediaMetadata getMetadata() { reads++; return meta; }
        PlaybackState getPlaybackState() { reads++; return served(); }
        /** MediaSessionRecord.getPlaybackState. */
        PlaybackState served() {
            PlaybackState s = raw;
            if (s == null || s.state < 3 || s.state > 5 || s.updated <= 0) return s;
            long p = (long) (s.speed * (float) (now - s.updated)) + s.position;
            long d = meta != null ? meta.duration : -1;
            if (d >= 0 && p > d) p = d; else if (p < 0) p = 0;
            return new PlaybackState(s.state, p, now, s.speed, s.actions);
        }
        void state(int state, long position, float speed) {
            raw = new PlaybackState(state, position, now, speed, PlaybackState.ACTION_SEEK_TO);
            for (Callback c : callbacks) handler.post(() -> c.onPlaybackStateChanged(raw));
        }
        void track(String title, long duration) {
            meta = new MediaMetadata(title, duration);
            for (Callback c : callbacks) handler.post(() -> c.onMetadataChanged(meta));
        }
    }
    static final class Context {}
    static class View {
        static final int VISIBLE = 0, INVISIBLE = 4;
        static final class Parent { void requestDisallowInterceptTouchEvent(boolean b) {} }
        Parent getParent() { return new Parent(); }
        int getWidth() { return 1000; }
        void invalidate() {}
        public boolean onTouchEvent(MotionEvent e) { return false; }
    }
    static final class MotionEvent {
        static final int ACTION_DOWN = 0, ACTION_UP = 1, ACTION_MOVE = 2, ACTION_CANCEL = 3;
        final int action; final float x;
        MotionEvent(int a, float x) { action = a; this.x = x; }
        int getActionMasked() { return action; }
        float getX() { return x; }
    }
    static final class ShoalTrack { static float fracAt(float x, int w, float e, boolean r) { return x / w; } }
    static final class TextUtils {
        static boolean equals(CharSequence a, CharSequence b) { return String.valueOf(a).equals(String.valueOf(b)); }
    }
    static final class TextView {
        CharSequence text = ""; int sets;
        CharSequence getText() { return text; }
        void setText(CharSequence t) { text = t; sets++; }
    }
    static final class ShoalPanelView { ShoalMediaPlayer player; }
    static final class Bitmap {}
    static final class ShoalMediaDock {
        static final int G_PAUSE = 1, G_PLAY = 2, G_PREV = 3, G_NEXT = 4;
        static class GlyphButton { void setGlyph(int g) {} void setBuffering(boolean b) {} void setContentDescription(String s) {} }
        static class ArtView { void setBitmap(Bitmap b) {} }
        static class Slots {
            final int[] kinds = new int[2];
            static Slots of(Context c, MediaController m, PlaybackState p, boolean x) { return new Slots(); }
            void apply(GlyphButton b, int g, int i, String s) {}
        }
        boolean owns = true;
        UserHandle ownerFor(MediaController c) { userCalls++; return owns ? new UserHandle() : null; }
        static void guarded(Runnable r) { r.run(); }
        static CharSequence titleOf(MediaController c) { return c.meta != null ? c.meta.title : null; }
        static CharSequence subtitleOf(Context x, MediaController c, MediaMetadata m) { return ""; }
        static CharSequence appLabel(Context x, String p) { return p; }
        static Bitmap artOf(MediaMetadata m) { return null; }
        static int stateOf(MediaController c) { return c.raw != null ? c.raw.state : 0; }
        static boolean isPlaying(int s) { return s >= 3; }
        static boolean isBuffering(int s) { return s == 6; }
    }

    static class ShoalMediaPlayer {
        final ShoalPanelView panel = new ShoalPanelView();
        final ShoalMediaDock dock = new ShoalMediaDock();
        final Handler main = new Handler();
        final ArrayList<Page> pages = new ArrayList<>();
        static final int VISIBLE = 0, INVISIBLE = 4;
        boolean closing;
        final Runnable ticker = this::tick;
''' + ticker_fields + ticker + '''
        void enter() {
''' + opened + r'''        }

        class Page {
            final MediaController controller;
            boolean released;
            final Context context = new Context();
            final TextView title = new TextView(), artist = new TextView(), app = new TextView(),
                    elapsed = new TextView(), total = new TextView();
            final ShoalMediaDock.ArtView art = new ShoalMediaDock.ArtView();
            final ShoalMediaDock.GlyphButton c0 = new ShoalMediaDock.GlyphButton(), prev = new ShoalMediaDock.GlyphButton(),
                    play = new ShoalMediaDock.GlyphButton(), next = new ShoalMediaDock.GlyphButton(),
                    c1 = new ShoalMediaDock.GlyphButton();
            final Seek seek = new Seek();
            long shownAt;
''' + page_fields + members + r'''
            Page(MediaController mc) {
                controller = mc;
''' + register + r'''            }
            Context getContext() { return context; }
            String str(String n, String f) { return f; }
            void customSlot(ShoalMediaDock.Slots s, ShoalMediaDock.GlyphButton b, int i) {}

            /** What reading the session now shows: fraction, elapsed, total. */
            String truth() {
                long d = controller.meta != null ? controller.meta.duration : 0;
                PlaybackState p = controller.served();
                long pos = p == null ? 0 : ShoalMediaMath.position(p.position, p.updated, p.speed,
                        p.state == PlaybackState.STATE_PLAYING, now, d);
                return ShoalMediaMath.fraction(pos, d) + " " + (d > 0 ? ShoalMediaMath.clock(pos) : "") + " "
                        + (d > 0 ? ShoalMediaMath.clock(d) : "") + " " + (d > 0 ? VISIBLE : INVISIBLE);
            }
            String shown() { return seek.fraction + " " + elapsed.text + " " + total.text + " " + seek.visibility; }

            class Seek extends View {
                float fraction = Float.NaN;
                long duration;
                boolean seekable, dragging;
                int visibility;
                float edge() { return 0; }
                /** Only a progress refresh sets this: compare right then. */
                void setVisibility(int v) {
                    visibility = v;
                    refreshes++;
                    shownAt = now;
                    check(shown().equals(truth()), "shown " + shown() + " but the session has " + truth());
                }
''' + touch + r'''            }
        }

        Page add(MediaController c) { Page p = new Page(c); pages.add(p); p.bind(); return p; }
    }

    static void check(boolean ok, String label) { if (!ok) throw new AssertionError(label); }

    static ShoalMediaPlayer player;
    static ShoalMediaPlayer open(MediaController... sessions) {
        ShoalMediaPlayer p = new ShoalMediaPlayer();
        for (MediaController c : sessions) p.pages.add(p.new Page(c));
        p.panel.player = p;
        for (ShoalMediaPlayer.Page page : p.pages) page.bind();
        p.enter();
        return player = p;
    }
    static MediaController session(int state, long position, long duration) {
        MediaController c = new MediaController();
        c.meta = new MediaMetadata("one", duration);
        c.raw = new PlaybackState(state, position, now, state == 2 ? 0f : 1f, PlaybackState.ACTION_SEEK_TO);
        return c;
    }
    /** Every 250 ms: a moving page was refreshed in that time (and each refresh matched the session). */
    static void follows(ShoalMediaPlayer.Page page, long ms, String label) {
        player.main.advance(0);
        for (long t = 0; t < ms; t += 250) {
            player.main.advance(250);
            check(now - page.shownAt <= 250, label + ": frozen for " + (now - page.shownAt) + " ms");
        }
    }
    /** Nothing moves: after the last change, no refresh, no binder call, and the page is still right. */
    static void idle(ShoalMediaPlayer.Page page, String label) {
        player.main.advance(500);
        long r = refreshes, b = reads, u = userCalls;
        int sets = page.elapsed.sets + page.total.sets;
        player.main.advance(5000);
        check(refreshes == r && reads == b && userCalls == u,
                label + ": " + (refreshes - r) + " refreshes, " + (reads - b) + " session reads, " + (userCalls - u) + " user asks in 5 s");
        check(sets == page.elapsed.sets + page.total.sets && page.shown().equals(page.truth()), label + ": " + page.shown());
    }
    static String rate(ShoalMediaPlayer.Page page) {
        player.main.advance(1000);
        long r = reads, u = userCalls, s = page.elapsed.sets + page.total.sets;
        player.main.advance(10000);
        return (reads - r) / 10.0 + " session reads, " + (userCalls - u) / 10.0 + " user asks, "
                + (page.elapsed.sets + page.total.sets - s) / 10.0 + " setText per second";
    }
    static boolean touch(ShoalMediaPlayer.Page page, int action, float x) {
        return page.seek.onTouchEvent(new MotionEvent(action, x));
    }

    public static void main(String[] args) {
        MediaController a = session(2, 30000, 200000);
        ShoalMediaPlayer p = open(a);
        ShoalMediaPlayer.Page one = p.pages.get(0);
        System.out.println("  paused page: " + rate(one));
        a.state(3, 30000, 1f);
        System.out.println("  playing page: " + rate(one));
        a.state(2, 30000, 0f);
        idle(one, "paused");

        a.state(3, 30000, 1f);
        follows(one, 3000, "play");
        a.state(3, 120000, 1f);
        follows(one, 2000, "seek by the app");
        a.state(3, 120000, 2f);
        follows(one, 2000, "speed change");
        a.state(4, 130000, 8f);
        follows(one, 2000, "fast forward");
        a.state(5, 130000, -4f);
        follows(one, 2000, "rewind");
        a.track("two", 90000);
        a.state(3, 0, 1f);
        follows(one, 2000, "track change");
        a.track("two", 400000);
        follows(one, 1000, "duration change");
        a.state(6, 5000, 1f);
        idle(one, "buffering");
        a.state(3, 5000, 1f);
        follows(one, 1000, "after buffering");
        a.state(1, 0, 0f);
        idle(one, "stopped");
        a.track("live", 0);
        a.state(3, 0, 1f);
        idle(one, "no duration");
        a.track("three", 300000);
        follows(one, 1000, "duration arrives");
        a.state(2, 60000, 0f);
        idle(one, "pause");

        // drag on a paused page: released, the app has not answered yet, the session's position comes back
        check(touch(one, 0, 700) && touch(one, 2, 800), "drag refused");
        player.main.advance(1000);
        check(one.seek.fraction == 0.8f && one.elapsed.text.equals("4:00"), "drag was overwritten: " + one.shown());
        check(touch(one, 1, 800) && a.controls.sought == 240000, "seek on release");
        player.main.advance(250);
        check(one.shown().equals(one.truth()), "released drag left on a paused page: " + one.shown());
        a.state(2, a.controls.sought, 0f);
        idle(one, "seek applied");
        touch(one, 0, 100);
        touch(one, 3, 100);
        idle(one, "cancelled drag");
        touch(one, 0, 100);
        one.seek.seekable = false;          // a bind during the drag
        touch(one, 2, 150);
        player.main.advance(250);
        check(!one.seek.dragging && one.shown().equals(one.truth()), "lost drag left on the bar: " + one.shown());

        // drag while playing: the finger owns the bar
        a.state(3, 60000, 1f);
        follows(one, 1000, "play again");
        touch(one, 0, 500);
        player.main.advance(1000);
        check(one.seek.fraction == 0.5f, "tick moved a dragged bar");
        touch(one, 1, 500);
        follows(one, 1000, "after drag");

        // not the media owner for a moment (user switch): nothing is read or shown, then the current state
        p.dock.owns = false;
        String before = one.shown();
        long b = reads;
        a.state(3, 250000, 1f);
        player.main.advance(2000);
        check(one.shown().equals(before) && reads == b, "read or shown for another user");
        p.dock.owns = true;
        follows(one, 1000, "owner back");
        p.dock.owns = false;
        a.state(2, 10000, 0f);
        player.main.advance(1000);
        p.dock.owns = true;
        player.main.advance(250);
        check(one.shown().equals(one.truth()), "change missed while not owner: " + one.shown());
        idle(one, "paused after switch");

        // two pages: the paused one is left alone while the other plays; ending the playing one stops the ticker
        MediaController c = session(3, 1000, 100000);
        ShoalMediaPlayer.Page two = p.add(c);
        long sets = one.elapsed.sets, at = one.shownAt;
        follows(two, 2000, "second page");
        check(one.shownAt == at && one.elapsed.sets == sets, "paused neighbour refreshed");
        two.release();
        p.pages.remove(two);
        idle(one, "session ended");
        check(c.callbacks.isEmpty(), "callback left registered");

        // no callback: the page keeps reading the session
        MediaController deaf = new MediaController();
        deaf.refuse = true;
        deaf.meta = new MediaMetadata("x", 100000);
        deaf.raw = new PlaybackState(2, 1000, now, 0f, 0);
        ShoalMediaPlayer.Page three = open(deaf).pages.get(0);
        deaf.raw = new PlaybackState(3, 2000, now, 1f, 0);      // nothing tells the page
        follows(three, 2000, "no callback");

        a = session(3, 1000, 100000);
        p = open(a);
        player.main.advance(1000);
        p.release();
        long r = refreshes;
        a.state(3, 1000, 1f);
        player.main.advance(2000);
        check(refreshes == r && p.main.run.isEmpty(), "ticks after release");
        System.out.println("PASS media player tick: idle when nothing moves, shows what the session has");
    }
}
'''

with tempfile.TemporaryDirectory() as tmp:
    source = Path(tmp) / 'TickReplay.java'
    math = Path(tmp) / 'ShoalMediaMath.java'
    math.write_text((ROOT / 'ShoalMediaMath.java').read_text().replace('package com.android.systemui.samsung.quicksetting.shoal;', ''))

    def run(code, quiet=False):
        source.write_text(code)
        subprocess.run(['javac', '-nowarn', '-d', tmp, str(source), str(math)], check=True)
        return subprocess.run(['java', '-cp', tmp, 'TickReplay'], capture_output=quiet, text=True).returncode

    if run(FIXTURE):
        sys.exit('FAIL media player tick')
    # a planted missed restart has to be seen
    for lost, what in (('            if (moving()) wake();\n', 'the restart from bind'),
                       ('                due = true;\n                wake();\n', 'the restart after a drag'),
                       ('            stale = true;\n            wake();\n', 'the restart after a dropped change')):
        assert FIXTURE.count(lost) == 1, what
        if not run(FIXTURE.replace(lost, ''), quiet=True):
            sys.exit('FAIL media player tick: not noticed: ' + what)
    print('PASS media player tick: planted missed restarts are caught')
