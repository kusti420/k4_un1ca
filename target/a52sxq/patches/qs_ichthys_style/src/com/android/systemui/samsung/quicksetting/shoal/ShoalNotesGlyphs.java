package com.android.systemui.samsung.quicksetting.shoal;

import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.RectF;

/**
 * The notes page's line glyphs (IchthysOS ic_ichthys_pin / ic_ichthys_notes_*), drawn on a 24 unit grid with round
 * strokes, so the patch ships no drawables.
 */
final class ShoalNotesGlyphs {
    static final int PIN = 0, LOCK = 1, EYE = 2, COPY = 3, SHARE = 4, TRASH = 5, LIST = 6, TINT = 7, CLIPBOARD = 8,
            CHECK = 9, CLOSE = 10;

    private ShoalNotesGlyphs() {}

    static void draw(Canvas c, int glyph, float x, float y, float size, int color, Paint p, Path path) {
        float u = size / 24f;
        p.setColor(color);
        p.setStyle(Paint.Style.STROKE);
        p.setStrokeCap(Paint.Cap.ROUND);
        p.setStrokeJoin(Paint.Join.ROUND);
        p.setStrokeWidth(1.8f * u);
        path.reset();
        c.save();
        c.translate(x, y);
        RectF r = new RectF();
        switch (glyph) {
            case PIN:
                path.moveTo(9f * u, 3.5f * u);
                path.lineTo(15f * u, 3.5f * u);
                path.moveTo(10f * u, 3.5f * u);
                path.lineTo(10f * u, 9f * u);
                path.lineTo(6.5f * u, 13.5f * u);
                path.lineTo(17.5f * u, 13.5f * u);
                path.lineTo(14f * u, 9f * u);
                path.lineTo(14f * u, 3.5f * u);
                path.moveTo(12f * u, 13.5f * u);
                path.lineTo(12f * u, 20.5f * u);
                c.drawPath(path, p);
                break;
            case LOCK:
                r.set(5f * u, 10.5f * u, 19f * u, 20.5f * u);
                c.drawRoundRect(r, 2.5f * u, 2.5f * u, p);
                path.moveTo(8f * u, 10.5f * u);
                path.lineTo(8f * u, 7.5f * u);
                path.cubicTo(8f * u, 2.5f * u, 16f * u, 2.5f * u, 16f * u, 7.5f * u);
                path.lineTo(16f * u, 10.5f * u);
                c.drawPath(path, p);
                break;
            case EYE:
                path.moveTo(2.5f * u, 12f * u);
                path.cubicTo(6f * u, 5.5f * u, 18f * u, 5.5f * u, 21.5f * u, 12f * u);
                path.cubicTo(18f * u, 18.5f * u, 6f * u, 18.5f * u, 2.5f * u, 12f * u);
                c.drawPath(path, p);
                c.drawCircle(12f * u, 12f * u, 3f * u, p);
                break;
            case COPY:
                r.set(8.5f * u, 8.5f * u, 19.5f * u, 19.5f * u);
                c.drawRoundRect(r, 2.5f * u, 2.5f * u, p);
                path.moveTo(15.5f * u, 8.5f * u);
                path.lineTo(15.5f * u, 6.5f * u);
                path.cubicTo(15.5f * u, 5f * u, 15f * u, 4.5f * u, 13.5f * u, 4.5f * u);
                path.lineTo(6.5f * u, 4.5f * u);
                path.cubicTo(5f * u, 4.5f * u, 4.5f * u, 5f * u, 4.5f * u, 6.5f * u);
                path.lineTo(4.5f * u, 13.5f * u);
                path.cubicTo(4.5f * u, 15f * u, 5f * u, 15.5f * u, 6.5f * u, 15.5f * u);
                path.lineTo(8.5f * u, 15.5f * u);
                c.drawPath(path, p);
                break;
            case SHARE:
                c.drawCircle(17.5f * u, 5.5f * u, 2.5f * u, p);
                c.drawCircle(6.5f * u, 12f * u, 2.5f * u, p);
                c.drawCircle(17.5f * u, 18.5f * u, 2.5f * u, p);
                path.moveTo(8.7f * u, 10.7f * u);
                path.lineTo(15.3f * u, 6.8f * u);
                path.moveTo(8.7f * u, 13.3f * u);
                path.lineTo(15.3f * u, 17.2f * u);
                c.drawPath(path, p);
                break;
            case TRASH:
                path.moveTo(4.5f * u, 6.5f * u);
                path.lineTo(19.5f * u, 6.5f * u);
                path.moveTo(9.5f * u, 6.5f * u);
                path.lineTo(9.5f * u, 4f * u);
                path.lineTo(14.5f * u, 4f * u);
                path.lineTo(14.5f * u, 6.5f * u);
                path.moveTo(6.5f * u, 6.5f * u);
                path.lineTo(7.5f * u, 20f * u);
                path.lineTo(16.5f * u, 20f * u);
                path.lineTo(17.5f * u, 6.5f * u);
                path.moveTo(10f * u, 10.5f * u);
                path.lineTo(10f * u, 16f * u);
                path.moveTo(14f * u, 10.5f * u);
                path.lineTo(14f * u, 16f * u);
                c.drawPath(path, p);
                break;
            case LIST:
                r.set(3.5f * u, 4.5f * u, 8.5f * u, 9.5f * u);
                c.drawRoundRect(r, 1.5f * u, 1.5f * u, p);
                r.set(3.5f * u, 14.5f * u, 8.5f * u, 19.5f * u);
                c.drawRoundRect(r, 1.5f * u, 1.5f * u, p);
                path.moveTo(4.8f * u, 17f * u);
                path.lineTo(5.8f * u, 18f * u);
                path.lineTo(7.4f * u, 15.8f * u);
                path.moveTo(11.5f * u, 7f * u);
                path.lineTo(20.5f * u, 7f * u);
                path.moveTo(11.5f * u, 17f * u);
                path.lineTo(20.5f * u, 17f * u);
                c.drawPath(path, p);
                break;
            case TINT:
                path.moveTo(12f * u, 3.5f * u);
                path.cubicTo(8f * u, 9f * u, 6f * u, 11.5f * u, 6f * u, 14.5f * u);
                path.cubicTo(6f * u, 18f * u, 8.7f * u, 20.5f * u, 12f * u, 20.5f * u);
                path.cubicTo(15.3f * u, 20.5f * u, 18f * u, 18f * u, 18f * u, 14.5f * u);
                path.cubicTo(18f * u, 11.5f * u, 16f * u, 9f * u, 12f * u, 3.5f * u);
                c.drawPath(path, p);
                break;
            case CLIPBOARD:
                r.set(5f * u, 5f * u, 19f * u, 21f * u);
                c.drawRoundRect(r, 2.5f * u, 2.5f * u, p);
                r.set(9f * u, 3f * u, 15f * u, 7f * u);
                c.drawRoundRect(r, 1.5f * u, 1.5f * u, p);
                break;
            case CHECK:
                p.setStrokeWidth(2.4f * u);
                path.moveTo(5f * u, 12.5f * u);
                path.lineTo(10f * u, 17.5f * u);
                path.lineTo(19f * u, 7f * u);
                c.drawPath(path, p);
                break;
            default: // CLOSE
                path.moveTo(6.5f * u, 6.5f * u);
                path.lineTo(17.5f * u, 17.5f * u);
                path.moveTo(17.5f * u, 6.5f * u);
                path.lineTo(6.5f * u, 17.5f * u);
                c.drawPath(path, p);
                break;
        }
        c.restore();
    }
}
