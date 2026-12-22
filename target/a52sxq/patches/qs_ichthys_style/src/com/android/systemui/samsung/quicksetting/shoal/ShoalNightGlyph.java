package com.android.systemui.samsung.quicksetting.shoal;

import android.graphics.Canvas;
import android.graphics.ColorFilter;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.PixelFormat;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.drawable.Drawable;

/**
 * The one Eye comfort glyph for the pill, the tile and the editor, in every mode; lit = the filter is on. Samsung's
 * sun (with an "A" when adaptive) reads as the auto-brightness button beside it. Art: IchthysOS SystemUI
 * res/drawable/ic_qs_ichthys_nightlight(_off).xml, 24 x 24: a ring with the night side of the horizon wave filled,
 * the day side shaded while the filter is on. Coloured by the caller (SrcIn layer).
 */
final class ShoalNightGlyph extends Drawable {
    /** Samsung's Eye comfort shield tile. */
    static final String SPEC = "BlueLightFilter";

    static boolean is(String spec) {
        return SPEC.equals(spec);
    }

    final boolean lit;
    private final Paint paint = new Paint(Paint.ANTI_ALIAS_FLAG);

    ShoalNightGlyph(boolean lit) {
        this.lit = lit;
    }

    @Override
    public void draw(Canvas c) {
        Rect b = getBounds();
        int save = c.save();
        c.translate(b.left, b.top);
        c.scale(b.width() / 24f, b.height() / 24f);
        paint.setColor(0xffffffff);
        paint.setStyle(Paint.Style.STROKE);
        paint.setStrokeWidth(1.6f);
        c.drawCircle(12f, 12f, 10.2f, paint);
        paint.setStyle(Paint.Style.FILL);
        RectF disc = new RectF(3.8f, 3.8f, 20.2f, 20.2f);
        Path night = wave();
        night.arcTo(disc, 22.97f, 166.86f);
        night.close();
        c.drawPath(night, paint);
        if (lit) {
            paint.setAlpha(115);                            // fillAlpha 0.45
            Path day = wave();
            day.arcTo(disc, 22.97f, -193.14f);
            day.close();
            c.drawPath(day, paint);
        }
        c.restoreToCount(save);
    }

    private static Path wave() {
        Path p = new Path();
        p.moveTo(3.92f, 10.6f);
        p.cubicTo(7.5f, 9.2f, 11.5f, 9.6f, 14.2f, 12.2f);
        p.cubicTo(15.9f, 13.8f, 17.6f, 15f, 19.55f, 15.2f);
        return p;
    }

    @Override
    public int getIntrinsicWidth() {
        return 96;
    }

    @Override
    public int getIntrinsicHeight() {
        return 96;
    }

    @Override
    public void setAlpha(int alpha) {
    }

    @Override
    public void setColorFilter(ColorFilter filter) {
        paint.setColorFilter(filter);
    }

    @Override
    public int getOpacity() {
        return PixelFormat.TRANSLUCENT;
    }
}
