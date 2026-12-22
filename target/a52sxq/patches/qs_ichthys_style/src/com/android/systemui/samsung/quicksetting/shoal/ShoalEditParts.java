package com.android.systemui.samsung.quicksetting.shoal;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.DashPathEffect;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.RectF;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.text.TextUtils;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.View;
import android.widget.TextView;

/**
 * The small pieces of the Shoal tile editor (IchthysOS ShoalEditTileGrid.kt "region pieces", lines 1861-2092): the
 * constants of the ShoalEdit object, the palette and type, the pill / round buttons, chips, glyphs, dashed strokes and
 * the spring the editor animates with. Plain Views; everything on the main thread.
 */
final class ShoalEditParts {
    private ShoalEditParts() {}

    // --- ShoalEdit (ShoalEditTileGrid.kt:167-210), dp unless noted -------------------------------------------------
    static final float TOP_BAR_HEIGHT = 56f;          // :168
    static final float BUTTON = 36f;                  // :170
    static final float TABS_HEIGHT = 34f;             // :172
    static final float TABS_INSET = 3f;               // :173
    static final float SECTION_LABEL_HEIGHT = 26f;    // :174
    static final float ACTION_HEIGHT = 44f;           // :176
    static final float CHIP_HEIGHT = 30f;             // :177
    static final float TRAY_RADIUS = 22f;             // :178
    static final float TRAY_ITEM_WIDTH = 62f;         // :180
    static final int TRAY_COLUMNS = 5;                // :182
    static final float TRAY_GRID_MAX_HEIGHT = 212f;   // :184
    static final float COLLAPSED_CELL_SPACING = 4f;   // :186
    static final float COLLAPSED_MIN_GAP = 6f;        // :188
    static final float COLLAPSED_ROW_GAP = 8f;        // :190
    static final float STEPPER_VALUE_WIDTH = 20f;     // :192
    static final float SELECTION_STROKE = 2f;         // :194
    static final float SELECTION_GAP = 2f;            // :195
    static final float DASH_STROKE = 1.5f;            // :196
    static final float DASH_ON = 4f;                  // :197
    static final float DASH_OFF = 3f;                 // :198
    static final float AUTO_SCROLL_ZONE = 48f;        // :202
    static final int AUTO_SCROLL_MILLIS_PER_PIXEL = 2; // :203
    static final long PENDING_TIMEOUT_MILLIS = 1500L; // :205
    static final float DISABLED_ALPHA = 0.38f;        // :206
    static final float MARK_FILL_ALPHA = 0.14f;       // :208
    static final float FREE_SLOT_ALPHA = 0.6f;        // :209
    /** overlay_qs_layout_horizontal_padding (SystemUI res/values/shade_dimens.xml:55), the editor's "bleed". */
    static final float BLEED = 16f;
    /** ShoalQs.COLLAPSED_CIRCLE (ShoalTileGrid.kt:118). */
    static final float COLLAPSED_CIRCLE = 40f;

    // --- the editor's spring ---------------------------------------------------------------------------------------
    /**
     * Spring.StiffnessMediumLow (400) with the default DampingRatioNoBouncy: animatePlacement (ShoalEditTileGrid.kt:2087),
     * animateContentSize's default spec (the tray, :1459) and the pager's default snap / animateScrollToPage spec.
     * Critically damped: x(t) = 1 - (1 + wt) e^(-wt), w = sqrt(400) = 20 / s; within 0.1 % at wt = 9.23, 462 ms.
     */
    static final double SPRING_W = 20.0;
    static final long SPRING_MS = 462L;

    static final android.animation.TimeInterpolator SPRING = f -> {
        if (f <= 0f) return 0f;
        if (f >= 1f) return 1f;
        double wt = SPRING_W * f * (SPRING_MS / 1000.0);
        return (float) (1.0 - (1.0 + wt) * Math.exp(-wt));
    };

    // --- palette (ShoalQsTheme.kt:53-123 roles, mapped by ShoalPanelView.loadColors) -------------------------------

    /** The editor's colours, read from the panel's palette. */
    static final class Pal {
        int ink, track, hairline, tileOff, onTileOff, label, muted, dotInactive;
        int accent, onAccent, accentText, accentGraphic;

        // == COLORS ==
        /**
         * One UI's edit mode on the panel's ShoalTheme (ONEUI_COLORS.md): no ground (the shade blur), frosted container
         * surfaces, inactive circles as in the panel with the edit-mode glyph / text colours (qs_edit_tile_icon_available,
         * qs_edit_content_text_color, qs_edit_content_sub_text_color, qs_edit_tile_available_label_color), and the
         * active-tile pair (qs_tile_round_background_on + qs_tile_icon_on_dim_tint_color) wherever IchthysOS used its
         * accent (Done, the selected tab / chip, selection rings, marks, counts).
         */
        static Pal of(ShoalPanelView p) {
            ShoalTheme t = p.theme;
            Pal c = new Pal();
            c.ink = t.ink;                      // the mode-following ground (ShoalTheme.followMode)
            c.track = t.container;              // the frosted container (the tray, the folded rows)
            c.hairline = t.containerBorder;
            c.tileOff = t.tileInactiveFill;
            c.onTileOff = t.editText;
            c.label = t.editLabel;
            c.muted = t.editMuted;
            c.dotInactive = t.dotInactive;
            c.accent = t.tileActiveFill;
            c.onAccent = t.tileActiveContent;
            c.accentText = t.tileActiveFill;
            c.accentGraphic = t.tileActiveFill;
            return c;
        }
        // == /COLORS ==
    }

    // --- type (ShoalQsTheme.kt:265-292: display Syne, mono JetBrains Mono, text Instrument Sans) -------------------

    private static Typeface sDisplay, sMono, sText;

    /** The named family if the system has it, else {@code fallback} (One UI ships none of Shoal's three). */
    private static Typeface family(String name, Typeface fallback) {
        Typeface plain = Typeface.create((String) null, Typeface.NORMAL);
        Typeface t = Typeface.create(name, Typeface.NORMAL);
        return t != null && t != plain ? t : fallback;
    }

    static Typeface display(int weight) {
        if (sDisplay == null) sDisplay = family("syne", Typeface.DEFAULT);
        return Typeface.create(sDisplay, weight, false);
    }

    static Typeface mono(int weight) {
        if (sMono == null) sMono = family("jetbrains-mono", Typeface.MONOSPACE);
        return Typeface.create(sMono, weight, false);
    }

    static Typeface text(int weight) {
        if (sText == null) sText = family("instrument-sans", Typeface.DEFAULT);
        return Typeface.create(sText, weight, false);
    }

    static final int MEDIUM = 500, SEMI_BOLD = 600, NORMAL = 400;

    // --- units -----------------------------------------------------------------------------------------------------

    static float dp(Context c, float v) {
        return v * c.getResources().getDisplayMetrics().density;
    }

    static int px(Context c, float v) {
        return Math.round(dp(c, v));
    }

    /** A one-line (or {@code lines}-line) label in the given face, size in sp, colour. */
    static TextView text(Context c, Typeface face, float sp, int color, int lines) {
        TextView t = new TextView(c);
        t.setTypeface(face);
        t.setTextSize(TypedValue.COMPLEX_UNIT_SP, sp);
        t.setTextColor(color);
        t.setIncludeFontPadding(false);
        t.setMaxLines(lines);
        t.setEllipsize(TextUtils.TruncateAt.END);
        if (lines == 1) t.setSingleLine(true);
        return t;
    }

    /** letterSpacing in em (the section labels' 0.08 em, ShoalEditTileGrid.kt:1047). */
    static void tracking(TextView t, float em) {
        t.setLetterSpacing(em);
    }

    /** TextStyle.lineHeight in sp. */
    static void lineHeight(TextView t, float sp) {
        float px = TypedValue.applyDimension(TypedValue.COMPLEX_UNIT_SP, sp, t.getResources().getDisplayMetrics());
        Paint.FontMetricsInt fm = t.getPaint().getFontMetricsInt();
        t.setLineSpacing(px - (fm.descent - fm.ascent), 1f);
    }

    /** A SystemUI string by name (the IchthysOS ids exist in Samsung's SystemUI too), else the English one. */
    static String str(Context c, String name, String fallback) {
        try {
            int id = c.getResources().getIdentifier(name, "string", "com.android.systemui");
            if (id != 0) return c.getString(id);
        } catch (Throwable ignored) {
        }
        return fallback;
    }

    // --- dashed stroke (ShoalEditTileGrid.kt:2038-2046) -----------------------------------------------------------

    static Paint dashed(Context c, int color) {
        Paint p = new Paint(Paint.ANTI_ALIAS_FLAG);
        p.setStyle(Paint.Style.STROKE);
        p.setStrokeWidth(dp(c, DASH_STROKE));
        p.setPathEffect(new DashPathEffect(new float[] {dp(c, DASH_ON), dp(c, DASH_OFF)}, 0f));
        p.setColor(color);
        return p;
    }

    // --- pill button (ShoalEditButton, ShoalEditTileGrid.kt:1863-1922) ---------------------------------------------

    static final int ACCENT = 0, TILE = 1, OUTLINE = 2;

    /** A fully rounded button in one of the three Shoal surfaces. */
    static final class Pill extends TextView {
        final int style;
        private final GradientDrawable bg = new GradientDrawable();

        Pill(Context c, String label, int style, Pal pal, float horizontalPaddingDp, int weight) {
            super(c);
            this.style = style;
            setText(label);
            setTypeface(text(weight));
            setTextSize(TypedValue.COMPLEX_UNIT_SP, 13f);
            setIncludeFontPadding(false);
            setSingleLine(true);
            setEllipsize(TextUtils.TruncateAt.END);
            setGravity(Gravity.CENTER);
            int h = px(c, horizontalPaddingDp);
            setPadding(h, 0, h, 0);
            bg.setShape(GradientDrawable.RECTANGLE);
            bg.setCornerRadius(10000f);
            setBackground(bg);
            setClickable(true);
            setFocusable(true);
            restyle(pal);
        }

        Pill(Context c, String label, int style, Pal pal) {
            this(c, label, style, pal, 8f, SEMI_BOLD);
        }

        void restyle(Pal pal) {
            if (style == ACCENT) {
                bg.setColor(pal.accent);
                bg.setStroke(0, 0);
                setTextColor(pal.onAccent);
            } else if (style == TILE) {
                bg.setColor(pal.tileOff);
                bg.setStroke(0, 0);
                setTextColor(pal.onTileOff);
            } else {
                // == COLORS ==
                // One UI has no bare outlined button on the shade: a secondary button is a frosted container
                // (like the shade's "Notification settings" / "Clear") with the container hairline.
                bg.setColor(pal.track);
                bg.setStroke(Math.max(1, px(getContext(), 1f)), pal.hairline);
                setTextColor(pal.label);
                // == /COLORS ==
            }
        }

        @Override
        public void setEnabled(boolean enabled) {
            super.setEnabled(enabled);
            setAlpha(enabled ? 1f : DISABLED_ALPHA);
        }

        @Override
        public CharSequence getAccessibilityClassName() {
            return android.widget.Button.class.getName();
        }
    }

    // --- glyphs (ShoalEditGlyph, ShoalEditTileGrid.kt:1995-2036) and the Undo icon -----------------------------------

    static final int PLUS = 0, MINUS = 1, CLOSE = 2, CHEVRON_UP = 3, UNDO = 4;

    /**
     * Draws a glyph in a box of {@code size} px whose top-left is (x, y): the 16 dp line glyphs (1.8 dp round strokes at
     * the fractions of ShoalEditGlyph) or the 18 dp Undo icon.
     */
    static void glyph(Canvas cv, Context c, int glyph, float x, float y, float size, int color) {
        Paint p = new Paint(Paint.ANTI_ALIAS_FLAG);
        p.setColor(color);
        if (glyph == UNDO) {
            boolean rtl = c.getResources().getConfiguration().getLayoutDirection() == View.LAYOUT_DIRECTION_RTL;
            drawUndo(cv, x, y, size, p, rtl);
            return;
        }
        p.setStyle(Paint.Style.STROKE);
        p.setStrokeWidth(dp(c, 1.8f));
        p.setStrokeCap(Paint.Cap.ROUND);
        float[][] lines;
        switch (glyph) {
            case PLUS: lines = new float[][] {{0.5f, 0.2f, 0.5f, 0.8f}, {0.2f, 0.5f, 0.8f, 0.5f}}; break;
            case MINUS: lines = new float[][] {{0.2f, 0.5f, 0.8f, 0.5f}}; break;
            case CLOSE: lines = new float[][] {{0.25f, 0.25f, 0.75f, 0.75f}, {0.75f, 0.25f, 0.25f, 0.75f}}; break;
            default: lines = new float[][] {{0.25f, 0.62f, 0.5f, 0.38f}, {0.5f, 0.38f, 0.75f, 0.62f}}; break;
        }
        for (float[] l : lines) cv.drawLine(x + size * l[0], y + size * l[1], x + size * l[2], y + size * l[3], p);
    }

    /**
     * com.android.systemui.common.ui.icons.Undo (SystemUI pods/common/ui/icons/src/api/Undo.kt:25-79): 960 x 960
     * viewport, filled, autoMirror (mirrored in right-to-left).
     */
    private static void drawUndo(Canvas cv, float x, float y, float size, Paint p, boolean rtl) {
        p.setStyle(Paint.Style.FILL);
        Path path = new Path();
        path.moveTo(320f, 760f);
        path.quadTo(303f, 760f, 291.5f, 748.5f);
        path.quadTo(280f, 737f, 280f, 720f);
        path.quadTo(280f, 703f, 291.5f, 691.5f);
        path.quadTo(303f, 680f, 320f, 680f);
        path.lineTo(564f, 680f);
        path.quadTo(627f, 680f, 673.5f, 640f);
        path.quadTo(720f, 600f, 720f, 540f);
        path.quadTo(720f, 480f, 673.5f, 440f);
        path.quadTo(627f, 400f, 564f, 400f);
        path.lineTo(312f, 400f);
        path.lineTo(388f, 476f);
        path.quadTo(399f, 487f, 399f, 504f);
        path.quadTo(399f, 521f, 388f, 532f);
        path.quadTo(377f, 543f, 360f, 543f);
        path.quadTo(343f, 543f, 332f, 532f);
        path.lineTo(188f, 388f);
        path.quadTo(182f, 382f, 179.5f, 375f);
        path.quadTo(177f, 368f, 177f, 360f);
        path.quadTo(177f, 352f, 179.5f, 345f);
        path.quadTo(182f, 338f, 188f, 332f);
        path.lineTo(332f, 188f);
        path.quadTo(343f, 177f, 360f, 177f);
        path.quadTo(377f, 177f, 388f, 188f);
        path.quadTo(399f, 199f, 399f, 216f);
        path.quadTo(399f, 233f, 388f, 244f);
        path.lineTo(312f, 320f);
        path.lineTo(564f, 320f);
        path.quadTo(661f, 320f, 730.5f, 383f);
        path.quadTo(800f, 446f, 800f, 540f);
        path.quadTo(800f, 634f, 730.5f, 697f);
        path.quadTo(661f, 760f, 564f, 760f);
        path.lineTo(320f, 760f);
        path.close();
        int save = cv.save();
        cv.translate(x, y);
        cv.scale(size / 960f, size / 960f);
        if (rtl) cv.scale(-1f, 1f, 480f, 480f);
        cv.drawPath(path, p);
        cv.restoreToCount(save);
    }

    /** ShoalEditRoundButton (ShoalEditTileGrid.kt:1961-1983): 36 dp, 1 dp hairline ring, a glyph in the middle. */
    static final class RoundButton extends View {
        private final int glyph;
        private final Paint ring = new Paint(Paint.ANTI_ALIAS_FLAG);
        private int glyphColor;

        RoundButton(Context c, int glyph, String description, Pal pal) {
            super(c);
            this.glyph = glyph;
            ring.setStyle(Paint.Style.STROKE);
            ring.setStrokeWidth(Math.max(1, px(c, 1f)));
            setContentDescription(description);
            setClickable(true);
            setFocusable(true);
            restyle(pal);
        }

        // == COLORS ==
        /** The frosted container fill under the ring (One UI has no bare outlined button on the shade). */
        private final Paint ground = new Paint(Paint.ANTI_ALIAS_FLAG);

        void restyle(Pal pal) {
            ring.setColor(pal.hairline);
            ground.setColor(pal.track);
            glyphColor = pal.label;
            invalidate();
        }
        // == /COLORS ==

        @Override
        public void setEnabled(boolean enabled) {
            super.setEnabled(enabled);
            setAlpha(enabled ? 1f : DISABLED_ALPHA);
        }

        @Override
        protected void onDraw(Canvas cv) {
            float w = getWidth(), h = getHeight();
            float half = ring.getStrokeWidth() / 2f;
            cv.drawCircle(w / 2f, h / 2f, Math.min(w, h) / 2f - half, ground);     // == COLORS ==
            cv.drawCircle(w / 2f, h / 2f, Math.min(w, h) / 2f - half, ring);
            // the Undo vector at 18 dp (ShoalEditVectorGlyph :1991), the line glyphs at 16 dp (:2006)
            float size = dp(getContext(), glyph == UNDO ? 18f : 16f);
            glyph(cv, getContext(), glyph, (w - size) / 2f, (h - size) / 2f, size, glyphColor);
        }

        @Override
        public CharSequence getAccessibilityClassName() {
            return android.widget.Button.class.getName();
        }
    }

    // --- chip (ShoalEditChip, ShoalEditTileGrid.kt:1924-1959) --------------------------------------------------------

    static final class Chip extends TextView {
        private final GradientDrawable bg = new GradientDrawable();
        boolean chosen;

        Chip(Context c, String label) {
            super(c);
            setText(label);
            setTextSize(TypedValue.COMPLEX_UNIT_SP, 12f);
            setIncludeFontPadding(false);
            setSingleLine(true);
            setGravity(Gravity.CENTER);
            int h = px(c, 12f);
            setPadding(h, 0, h, 0);
            bg.setShape(GradientDrawable.RECTANGLE);
            bg.setCornerRadius(10000f);
            setBackground(bg);
            setClickable(true);
            setFocusable(true);
        }

        /** SETG:1941-1942: Role.Tab with its selected state. */
        @Override
        public void onInitializeAccessibilityNodeInfo(android.view.accessibility.AccessibilityNodeInfo info) {
            super.onInitializeAccessibilityNodeInfo(info);
            try {
                info.setClassName("android.widget.Button");
                info.setSelected(chosen);
                info.getExtras().putCharSequence("AccessibilityNodeInfo.roleDescription", ShoalPanelLabels.text("Tab"));
            } catch (Throwable ignored) {
            }
        }

        void apply(boolean selected, Pal pal) {
            chosen = selected;
            setSelected(selected);
            if (selected) {
                bg.setColor(pal.accent);
                bg.setStroke(0, 0);
                setTextColor(pal.onAccent);
                setTypeface(text(SEMI_BOLD));
            } else {
                bg.setColor(pal.track);         // == COLORS == frosted container, as the One UI secondary buttons
                bg.setStroke(Math.max(1, px(getContext(), 1f)), pal.hairline);
                setTextColor(pal.label);
                setTypeface(text(MEDIUM));
            }
        }
    }

    /** A plain spacer of {@code dp} height (or width). */
    static View space(Context c) {
        return new View(c);
    }

    /** A RectF of a view's bounds in {@code root}'s coordinates (translations included). */
    static RectF boundsIn(View v, View root) {
        int[] a = new int[2], b = new int[2];
        v.getLocationInWindow(a);
        root.getLocationInWindow(b);
        float l = a[0] - b[0], t = a[1] - b[1];
        return new RectF(l, t, l + v.getWidth(), t + v.getHeight());
    }
}
