"""Replay Notes touch routing with Android's nearest caret and point-span semantics."""
from pathlib import Path
import subprocess
import tempfile

src = Path(__file__).resolve().parents[2] / "com/android/systemui/samsung/quicksetting/shoal"
page = (src / "ShoalNotesPage.java").read_text()
start = page.index("    private static boolean spanTouch(")
method = page[start:page.index("\n    }", start) + 6]

probe = """
class Touch {
    static int clicks, cases, failures;
    static class MotionEvent {
        static final int ACTION_DOWN = 0, ACTION_UP = 1;
        int action, x, y;
        MotionEvent(int a, int x, int y) { action=a; this.x=x; this.y=y; }
        int getActionMasked() { return action; }
        float getX() { return x; }
        float getY() { return y; }
    }
    static class ClickableSpan {
        void onClick(TextView v) { clicks++; }
    }
    static class Spanned implements CharSequence {
        String body = "a".repeat(30) + (char)10 + "https://a.b";
        int start = 31, end = 42;
        public int length() { return body.length(); }
        public char charAt(int i) { return body.charAt(i); }
        public CharSequence subSequence(int i,int j) { return body.subSequence(i,j); }
        ClickableSpan[] getSpans(int i, int j, Class<?> type) {
            // SpannableStringInternal includes both endpoints for a zero-width query.
            if (i != j || type != ClickableSpan.class) throw new AssertionError();
            return start <= i && end >= i ? new ClickableSpan[]{new ClickableSpan()} : new ClickableSpan[0];
        }
    }
    static class Layout {
        boolean rtl;
        int getHeight() { return 40; }
        int getLineForVertical(int y) { return y < 20 ? 0 : 1; }
        float getLineLeft(int line) { return line == 1 && rtl ? 190 : 0; }
        float getLineRight(int line) { return line == 1 && !rtl ? 110 : 300; }
        int getOffsetForHorizontal(int line, float x) {
            // 30 cells then newline, 11 cells on the last line. Clamp to nearest caret.
            float distance = line == 1 && rtl ? 300 - x : x;
            int caret = Math.max(0, Math.round(distance / 10));
            return line == 0 ? Math.min(30, caret) : 31 + Math.min(11, caret);
        }
    }
    static class TextView {
        Layout layout = new Layout();
        CharSequence text = new Spanned();
        Layout getLayout() { return layout; }
        CharSequence getText() { return text; }
        int getTotalPaddingLeft() { return 19; }
        int getTotalPaddingTop() { return 11; }
        int getScrollX() { return 7; }
        int getScrollY() { return 5; }
    }
""" + method + """
    static void tap(TextView v, int x, int y, boolean expected) {
        cases++;
        clicks = 0;
        // Body coordinates to view coordinates with nonzero padding and scroll.
        boolean down = spanTouch(v, new MotionEvent(0, x+12, y+6));
        boolean moved = spanTouch(v, new MotionEvent(2, x+12, y+6));
        int early = clicks;
        boolean up = spanTouch(v, new MotionEvent(1, x+12, y+6));
        if (down != expected || moved || early != 0 || up != expected || clicks != (expected ? 1 : 0)) {
            failures++;
            System.err.println("case " + cases + " x=" + x + " y=" + y + " down=" + down
                    + " up=" + up + " clicks=" + clicks);
        }
    }
    public static void main(String[] args) {
        TextView v = new TextView();
        tap(v,250,30,false);
        tap(v,50,30,true);
        tap(v,109,21,true);
        tap(v,111,30,false);
        tap(v,-1,30,false);
        tap(v,50,41,false);
        tap(v,50,19,false);
        v.layout.rtl = true;
        tap(v,50,30,false);
        tap(v,189,30,false);
        tap(v,191,21,true);
        tap(v,250,30,true);
        tap(v,301,30,false);
        Spanned s = (Spanned)v.text;
        s.start = 0; s.end = 11;
        tap(v,50,-1,false);
        tap(v,50,1,true);
        v.text = "plain";
        tap(v,50,1,false);
        v.text = s;
        v.layout = null;
        tap(v,50,1,false);
        if (failures != 0) throw new AssertionError(failures + "/" + cases + " bad taps");
        System.out.println("Notes span routing: " + cases + " taps passed");
    }
}
"""
with tempfile.TemporaryDirectory() as tmp:
    path = Path(tmp) / "Touch.java"
    path.write_text(probe)
    subprocess.run(["java", str(path)], check=True)
