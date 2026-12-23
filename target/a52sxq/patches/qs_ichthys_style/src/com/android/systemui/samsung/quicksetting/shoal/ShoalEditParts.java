package com.android.systemui.samsung.quicksetting.shoal;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.DashPathEffect;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.RectF;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.icu.text.BreakIterator;
import android.text.Layout;
import android.text.StaticLayout;
import android.text.TextDirectionHeuristics;
import android.text.TextPaint;
import android.text.TextUtils;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.View;
import android.widget.TextView;

import java.util.Collections;
import java.util.Arrays;
import java.util.ArrayList;
import java.util.List;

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
            // a fill colour: as small text (the counts) it needs its readable tone on the editor's grounds
            c.accentText = ShoalColor.readable(t.tileActiveFill, 4.6, t.notesCard,
                    ShoalColor.over(t.container, t.notesCard));
            return c;
        }
        // == /COLORS ==
    }

    // --- tile names -------------------------------------------------------------------------------------------------

    /**
     * The one place that sizes the editor's tile names, as ShoalTileView.wordScale and ShoalGrid do for the panel: one
     * shared size, the user's at most and never below the size at text size 1.0, at which the longest word fits. At
     * text size 1.0 and below nothing is changed.
     */
    static final class Names {
        /** The tray's columns at large text, when TRAY_COLUMNS do not leave the names clearly larger than at 1.0. */
        static final int LARGE_COLUMNS = 4, LONG_WORD_COLUMNS = 3;
        static final float WIDE_SP = ShoalPanelView.WIDE_LABEL_SIZE, TRAY_SP = 10.5f;
        private static final float CLEARLY_LARGER = 1.25f;
        /** dp between neighbouring tray names, so that two long words do not run together. */
        private static final float TRAY_SPACE = 4f;

        static float spPx(Context c, float v) {
            return TypedValue.applyDimension(TypedValue.COMPLEX_UNIT_SP, v, c.getResources().getDisplayMetrics());
        }

        static boolean large(Context c, float size) {
            return spPx(c, size) > dp(c, size) + .01f;
        }

        /**
         * The next place where Android's line breaker breaks between words. Unlike BreakIterator it does not break
         * after a hyphen inside a word: "One-handed" is one piece.
         */
        private static int next(BreakIterator words, String s) {
            int to = words.next();
            while (to != BreakIterator.DONE && to < s.length() && s.charAt(to - 1) == '-') to = words.next();
            return to;
        }

        /** The widest piece of any name that a line may not be broken inside (a word; in Japanese, a character). */
        private static float widest(TextPaint p, Iterable<? extends CharSequence> names) {
            float widest = 0f;
            BreakIterator words = BreakIterator.getLineInstance();
            for (CharSequence name : names) {
                String s = name.toString();
                words.setText(s);
                int from = words.first();
                for (int to = next(words, s); to != BreakIterator.DONE; from = to, to = next(words, s)) {
                    widest = Math.max(widest, p.measureText(s.substring(from, to).trim()));
                }
            }
            return widest;
        }

        /** The largest size from {@code user} down to {@code least} at which every word fits {@code room} px. */
        private static float fit(TextPaint p, Iterable<? extends CharSequence> names, float room, float user,
                float least) {
            // advances are not proportional to the size (hinting), so each size is measured, a pixel apart
            for (float s = user; s > least; s -= 1f) {
                p.setTextSize(s);
                if (widest(p, names) <= room - 1f) return s;
            }
            return least;
        }

        /** The tray's plan: columns, the common text size (0: the drawing of text size 1.0), a name's width. */
        static final class Tray {
            final int columns, width;
            final float size;
            private final TextPaint paint;
            private final float user, least;

            private Tray(int columns, float size, int width, TextPaint paint, float user, float least) {
                this.columns = columns;
                this.size = size;
                this.width = width;
                this.paint = paint;
                this.user = user;
                this.least = least;
            }

            /** The size of this name: the common one, or its own smaller one, never below the size at 1.0. */
            float sizeOf(CharSequence name) {
                if (size == 0f) return 0f;
                float whole = whole(paint, name, width, user, least);
                return whole == 0f ? least : Math.min(size, whole);
            }
        }

        /** The largest size from {@code user} down to {@code least} that shows the name whole; 0 if none does. */
        private static float whole(TextPaint p, CharSequence name, int width, float user, float least) {
            for (float s = user; ; s -= 1f) {
                s = Math.max(s, least);
                p.setTextSize(s);
                if (widest(p, Collections.singletonList(name)) <= width - 1f && lines(name, p, width, 0f,
                        Layout.Alignment.ALIGN_CENTER, false).build().getLineCount() <= 2) return s;
                if (s == least) return 0f;
            }
        }

        /**
         * The tray {@code inner} px wide with these names. At large text three quarters of the names are whole at the
         * common size, and only the others shrink on their own: one long word does not take the size from all. A column
         * is given up only while that size is less than CLEARLY_LARGER times the one of text size 1.0 (or less than the
         * user's, if that is smaller). A word too long even for the widest cell at 1.0 has no say in either.
         */
        static Tray tray(Context c, List<? extends CharSequence> names, int inner) {
            if (!large(c, TRAY_SP)) return new Tray(TRAY_COLUMNS, 0f, 0, null, 0f, 0f);
            TextPaint p = new TextPaint(Paint.ANTI_ALIAS_FLAG);
            p.setTypeface(mono(NORMAL));
            float user = spPx(c, TRAY_SP), least = dp(c, TRAY_SP);
            p.setTextSize(least);
            float widestCell = inner / LONG_WORD_COLUMNS - px(c, TRAY_SPACE) - 1f;
            List<CharSequence> counted = new ArrayList<>();
            for (CharSequence name : names) {
                if (widest(p, Collections.singletonList(name)) <= widestCell) counted.add(name);
            }
            for (int columns : new int[] {TRAY_COLUMNS, LARGE_COLUMNS, LONG_WORD_COLUMNS}) {
                int width = inner / columns - px(c, TRAY_SPACE);
                float size = user;
                if (!counted.isEmpty()) {
                    float[] whole = new float[counted.size()];
                    for (int i = 0; i < whole.length; i++) whole[i] = whole(p, counted.get(i), width, user, least);
                    Arrays.sort(whole);
                    // the largest size that at least three quarters of them reach
                    size = Math.max(least, whole[whole.length / 4]);
                }
                if (size >= Math.min(user, CLEARLY_LARGER * least) || columns == LONG_WORD_COLUMNS) {
                    return new Tray(columns, size, width, p, user, least);
                }
            }
            throw new IllegalStateException();   // the last column count always returns
        }

        /** A tray name with each word that is wider than the line shortened, so that no rest of it wraps alone. */
        static CharSequence shorten(CharSequence name, TextPaint p, int width) {
            String s = name.toString();
            BreakIterator words = BreakIterator.getLineInstance();
            words.setText(s);
            StringBuilder out = new StringBuilder();
            int from = words.first();
            for (int to = next(words, s); to != BreakIterator.DONE; from = to, to = next(words, s)) {
                String piece = s.substring(from, to), word = piece.trim();
                if (p.measureText(word) <= width - 1f) out.append(piece);
                else out.append(TextUtils.ellipsize(word, p, width - 1f, TextUtils.TruncateAt.END))
                        .append(piece.substring(piece.indexOf(word) + word.length()));
            }
            return out;
        }

        /**
         * Big tiles {@code width} px wide with these names: {text size, padding, icon box}, the last two in dp. Size 0
         * means the drawing of text size 1.0. The height limit and the narrow tile's insets are ShoalTileView's.
         */
        static float[] wide(Context c, List<? extends CharSequence> names, int width) {
            float pad = ShoalPanelView.WIDE_PADDING, target = ShoalPanelView.WIDE_ICON_TARGET;
            if (!large(c, WIDE_SP)) return new float[] {0f, pad, target};
            if (width < dp(c, ShoalTileView.NARROW)) {
                pad = ShoalTileView.NARROW_PAD;
                target = ShoalTileView.NARROW_TARGET;
            }
            // both of the panel's lines must fit the pill (ShoalTileView.heightFit, 5 dp inset)
            float heightFit = Math.min(1f, dp(c, ShoalPanelView.WIDE_HEIGHT - 10f)
                    / (spPx(c, ShoalPanelView.WIDE_LABEL_LINE_HEIGHT)
                            + spPx(c, ShoalPanelView.WIDE_SUBTITLE_LINE_HEIGHT)));
            float user = heightFit * spPx(c, WIDE_SP);
            float room = width - 2 * px(c, pad) - px(c, target) - px(c, ShoalPanelView.WIDE_ICON_TEXT_GAP);
            TextPaint p = new TextPaint(Paint.ANTI_ALIAS_FLAG);
            p.setTypeface(text(SEMI_BOLD));
            // a word that fits at no size is shortened, and has no say in the size of the others
            float least = Math.min(user, dp(c, WIDE_SP));
            p.setTextSize(least);
            List<CharSequence> counted = new ArrayList<>();
            for (CharSequence name : names) {
                if (widest(p, Collections.singletonList(name)) <= room - 1f) counted.add(name);
            }
            return new float[] {fit(p, counted, room, user, least), pad, target};
        }

        /** Two lines, then an ellipsis at a word's end. Only a word wider than the line is broken. */
        static StaticLayout layout(CharSequence name, TextPaint p, int width, float extra, Layout.Alignment align,
                boolean rtl) {
            StaticLayout full = lines(name, p, width, extra, align, rtl).build();
            if (full.getLineCount() <= 2) return full;
            String s = name.toString();
            BreakIterator words = BreakIterator.getLineInstance();
            words.setText(s);
            words.last();
            for (int k = words.previous(); k > 0 && k != BreakIterator.DONE; k = words.previous()) {
                String cut = s.substring(0, k).trim() + "\u2026";
                StaticLayout l = lines(cut, p, width, extra, align, rtl).build();
                if (l.getLineCount() == 1 || l.getLineCount() == 2 && wordEnd(cut, l.getLineEnd(0))) return l;
            }
            // not even the first word fits two lines
            return lines(name, p, width, extra, align, rtl).setMaxLines(2)
                    .setEllipsize(TextUtils.TruncateAt.END).build();
        }

        private static boolean wordEnd(String s, int at) {
            BreakIterator words = BreakIterator.getLineInstance();
            words.setText(s);
            return words.isBoundary(at);
        }

        private static StaticLayout.Builder lines(CharSequence s, TextPaint p, int width, float extra,
                Layout.Alignment align, boolean rtl) {
            return StaticLayout.Builder.obtain(s, 0, s.length(), p, Math.max(1, width))
                    .setAlignment(align)
                    .setTextDirection(rtl ? TextDirectionHeuristics.RTL : TextDirectionHeuristics.FIRSTSTRONG_LTR)
                    .setIncludePad(false)
                    .setLineSpacing(extra, 1f);
        }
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

    /** Sp text in the editor's top bar stops growing here, as One UI's own title bars do. */
    static float barSp(Context c, float sp) {
        return sp * Math.min(1.3f, c.getResources().getConfiguration().fontScale)
                * c.getResources().getDisplayMetrics().density;
    }

    /**
     * The top bar's title: two lines between the buttons, and smaller text (down to 10 dp) rather than a word broken or
     * cut off.
     */
    static final class Title extends TextView {
        Title(Context c, Typeface face, int color) {
            super(c);
            setTypeface(face);
            setTextColor(color);
            setIncludeFontPadding(false);
            setMaxLines(2);
            setEllipsize(TextUtils.TruncateAt.END);
            setGravity(Gravity.CENTER_VERTICAL);
            setBreakStrategy(android.text.Layout.BREAK_STRATEGY_SIMPLE);
            setHyphenationFrequency(android.text.Layout.HYPHENATION_FREQUENCY_NONE);
        }

        @Override
        protected void onMeasure(int w, int h) {
            int room = View.MeasureSpec.getSize(w) - getCompoundPaddingLeft() - getCompoundPaddingRight();
            String words = getText().toString();
            float min = px(getContext(), 10f);
            float size = Math.max(min, barSp(getContext(), 16f));
            TextPaint paint = new TextPaint(getPaint());
            for (; size > min; size--) {
                paint.setTextSize(size);
                boolean fits = StaticLayout.Builder.obtain(words, 0, words.length(), paint, Math.max(1, room))
                        .setBreakStrategy(android.text.Layout.BREAK_STRATEGY_SIMPLE).build().getLineCount() <= 2;
                for (String word : words.split(" ")) fits &= paint.measureText(word) <= room;
                if (fits) break;
            }
            if (size != getTextSize()) setTextSize(TypedValue.COMPLEX_UNIT_PX, size);
            super.onMeasure(w, h);
        }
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

        /**
         * TextView centres its line box only while the box fits and pins a taller one to the top: the Arabic fallback
         * font's box at large text is taller than the chip, so its glyphs sat low. Centre that box too.
         */
        @Override
        protected void onDraw(android.graphics.Canvas canvas) {
            android.text.Layout l = getLayout();
            int over = l == null ? 0 : l.getHeight() - (getHeight() - getCompoundPaddingTop() - getCompoundPaddingBottom());
            int save = canvas.save();
            if (over > 0) canvas.translate(0, -(over / 2));
            super.onDraw(canvas);
            canvas.restoreToCount(save);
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
