#!/usr/bin/env bash
# Replay the real full-player change handler with fake controllers and page containers.
set -euo pipefail
src="$(dirname "$0")/../../com/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer.java"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
{
cat <<'JAVA'
import java.util.*;

class ShoalMediaPlayer {
    static final int VISIBLE = 0, GONE = 8;
    static class ViewGroup {
        static class LayoutParams {
            static final int MATCH_PARENT = -1, WRAP_CONTENT = -2;
            LayoutParams(int w, int h) {}
        }
    }
    static class MediaController {
        final String token;
        int controls;
        MediaController(String t) { token = new String(t); }
        String getSessionToken() { return token; }
    }
    static class ShoalPanelView { ShoalMediaPlayer player; }
    static class ShoalMediaDock {
        List<MediaController> active;
        List<MediaController> sessions() { return active; }
        static void guarded(Runnable r) { r.run(); }
    }
    class Page {
        final MediaController controller;
        int releases, binds;
        Page(Object context, MediaController c) { controller = c; bind(); }
        void bind() { if (releases != 0) throw new AssertionError("bind after release"); binds++; }
        void release() { releases++; }
        void play() { controller.controls++; }
    }
    class Pager {
        List<Page> children = new ArrayList<>();
        int current, snaps;
        int currentPage() { return current; }
        void setPage(int i, boolean animate) {
            if (i < 0 || i >= children.size() || animate) throw new AssertionError("invalid snap");
            current = i;
            snaps++;
        }
        void removeView(Page p) { if (!children.remove(p)) throw new AssertionError("missing child"); }
        void addView(Page p, ViewGroup.LayoutParams lp) { children.add(p); }
    }
    class Dots {
        int count, visibility;
        void setVisibility(int v) { visibility = v; }
        void setCount(int n) { count = n; }
    }
    Object getContext() { return this; }
    boolean closing;
    ShoalPanelView panel = new ShoalPanelView();
    ShoalMediaDock dock = new ShoalMediaDock();
    Pager pager = new Pager();
    Dots dots = new Dots();
    ArrayList<Page> pages = new ArrayList<>();
    static void close(ShoalPanelView panel) { panel.player.closing = true; }
JAVA
sed -n '/^    static void sessionsChanged(/,/^    }$/p' "$src"
cat <<'JAVA'
    void change(MediaController... controllers) {
        dock.active = List.of(controllers);
        sessionsChanged(panel);
    }
    void check(boolean ok, String label) { if (!ok) throw new AssertionError(label); }
    void replay() {
        panel.player = this;
        MediaController a = new MediaController("A"), b = new MediaController("B"), c = new MediaController("C");
        Page first = new Page(this,a), second = new Page(this,b);
        pages.add(first); pages.add(second);
        pager.children.addAll(pages);
        pager.current = 1;
        dots.count = 2;
        change(new MediaController("B"), new MediaController("A"));
        check(pager.snaps == 0 && pages.get(1) == second && second.binds == 2, "metadata interrupted swipe");
        change(new MediaController("B"));
        check(pages.equals(List.of(second)) && pages.equals(pager.children), "ended session still visible");
        check(first.releases == 1 && second.releases == 0, "callback lifetime");
        check(!closing && pager.current == 0 && dots.count == 1 && dots.visibility == GONE, "one survivor");
        pages.get(pager.current).play();
        check(b.controls == 1 && a.controls == 0, "wrong control target");
        change(c,b);
        check(pager.children.equals(pages) && pages.size() == 2 && pages.get(pager.current) == second, "join lost selection");
        check(dots.count == 2 && dots.visibility == VISIBLE, "dots missing");
        pager.current = 1;
        Page third = pages.get(1);
        change(b);
        check(third.releases == 1 && pager.current == 0 && pages.equals(List.of(second)), "selected session ended");
        change(a);
        check(second.releases == 1 && pages.size() == 1 && pages.get(0).controller == a, "same count replacement");
        change();
        check(closing, "empty list did not close");
        change(b);
        check(pages.get(0).controller == a, "closing animation changed");
        System.out.println("Player session replay passed");
    }
    public static void main(String[] args) { new ShoalMediaPlayer().replay(); }
}
JAVA
} > "$tmp/ShoalMediaPlayer.java"
javac -d "$tmp" "$tmp/ShoalMediaPlayer.java"
java -cp "$tmp" ShoalMediaPlayer
