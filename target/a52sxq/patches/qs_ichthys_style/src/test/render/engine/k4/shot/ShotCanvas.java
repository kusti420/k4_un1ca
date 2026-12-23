package k4.shot;

import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Matrix;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.text.MeasuredText;

import java.util.ArrayList;
import java.util.List;

/** An ordinary software canvas that also remembers every text drawn on it: where the ink is and what clipped it. */
public final class ShotCanvas extends Canvas {
    public static final class Text {
        public String text;
        /** The ink in screen px, and the part of the screen it was allowed to touch. */
        public final RectF ink = new RectF();
        public final Rect clip = new Rect();
        public float size, scaleX;
        /** Horizontal over vertical scale: below 1 the letters are squeezed. */
        public float squeeze = 1f;
        public int color;

        @Override public String toString() {
            return "\"" + text + "\" " + Math.round(ink.left) + "," + Math.round(ink.top) + "-" + Math.round(ink.right) + ","
                    + Math.round(ink.bottom);
        }
    }

    public final List<Text> texts = new ArrayList<>();
    private int depth;

    public ShotCanvas(Bitmap b) { super(b); }

    private void note(CharSequence all, int start, int end, float x, float y, Paint p) {
        String s = all.subSequence(start, end).toString();
        if (depth > 0 || s.trim().isEmpty() || p.getAlpha() == 0) return;
        Text t = new Text();
        t.text = s;
        Rect box = new Rect();
        p.getTextBounds(s, 0, s.length(), box);
        float w = p.measureText(s);
        float left = p.getTextAlign() == Paint.Align.RIGHT ? x - w : p.getTextAlign() == Paint.Align.CENTER ? x - w / 2f : x;
        t.ink.set(left + box.left, y + box.top, left + box.right, y + box.bottom);
        Matrix m = new Matrix();
        getMatrix(m);
        m.mapRect(t.ink);
        float[] v = new float[9];
        m.getValues(v);
        t.scaleX = v[Matrix.MSCALE_X];
        if (v[Matrix.MSCALE_Y] != 0f) t.squeeze = Math.abs(v[Matrix.MSCALE_X] / v[Matrix.MSCALE_Y]) * p.getTextScaleX();
        t.size = p.getTextSize() * v[Matrix.MSCALE_Y];
        t.color = p.getColor();
        RectF c = new RectF(getClipBounds());
        m.mapRect(c);
        c.round(t.clip);
        texts.add(t);
    }

    @Override public void drawText(String s, float x, float y, Paint p) {
        note(s, 0, s.length(), x, y, p);
        depth++; try { super.drawText(s, x, y, p); } finally { depth--; }
    }
    @Override public void drawText(String s, int a, int b, float x, float y, Paint p) {
        note(s, a, b, x, y, p);
        depth++; try { super.drawText(s, a, b, x, y, p); } finally { depth--; }
    }
    @Override public void drawText(CharSequence s, int a, int b, float x, float y, Paint p) {
        note(s, a, b, x, y, p);
        depth++; try { super.drawText(s, a, b, x, y, p); } finally { depth--; }
    }
    @Override public void drawText(char[] s, int i, int n, float x, float y, Paint p) {
        note(new String(s, i, n), 0, n, x, y, p);
        depth++; try { super.drawText(s, i, n, x, y, p); } finally { depth--; }
    }
    @Override public void drawTextRun(char[] s, int i, int n, int ci, int cn, float x, float y, boolean rtl, Paint p) {
        note(new String(s, i, n), 0, n, x, y, p);
        depth++; try { super.drawTextRun(s, i, n, ci, cn, x, y, rtl, p); } finally { depth--; }
    }
    @Override public void drawTextRun(CharSequence s, int a, int b, int ca, int cb, float x, float y, boolean rtl, Paint p) {
        note(s, a, b, x, y, p);
        depth++; try { super.drawTextRun(s, a, b, ca, cb, x, y, rtl, p); } finally { depth--; }
    }
    @Override public void drawTextRun(MeasuredText s, int a, int b, int ca, int cb, float x, float y, boolean rtl, Paint p) {
        depth++; try { super.drawTextRun(s, a, b, ca, cb, x, y, rtl, p); } finally { depth--; }
    }
}
