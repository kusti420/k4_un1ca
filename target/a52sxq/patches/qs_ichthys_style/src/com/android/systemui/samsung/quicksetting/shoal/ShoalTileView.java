package com.android.systemui.samsung.quicksetting.shoal;

import android.animation.ValueAnimator;
import android.content.Context;
import android.content.res.ColorStateList;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.Typeface;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.os.Bundle;
import android.graphics.drawable.RippleDrawable;
import android.text.TextPaint;
import android.text.TextUtils;
import android.graphics.PorterDuff;
import android.graphics.PorterDuffXfermode;
import android.graphics.drawable.Animatable;
import android.graphics.drawable.AnimatedVectorDrawable;
import android.util.Log;
import android.util.TypedValue;
import android.view.MotionEvent;
import android.view.HapticFeedbackConstants;
import android.view.SoundEffectConstants;
import android.view.View;
import android.view.accessibility.AccessibilityEvent;
import android.view.accessibility.AccessibilityNodeInfo;

import com.airbnb.lottie.LottieDrawable;
import com.android.systemui.animation.LaunchableView;
import com.android.systemui.plugins.qs.QSTile;
import com.android.systemui.qs.external.CustomTile;
import com.android.systemui.qs.tileimpl.QSTileImpl;

/**
 * One Shoal tile, drawn as IchthysOS ShoalWideTile / ShoalCircleTile draw theirs: a wide pill (icon + label +
 * subtitle), an icon-only honeycomb circle, or a junction tile (a smaller circle with a moat, in the scoop where four
 * pills meet). Always a filled surface: accent + black / white glyph when active, ichthys_tile + ichthys_text when off,
 * both faded when unavailable; colour changes animate in Oklab on animateColorAsState's spring; a press is a bounded
 * ripple in the content colour. The background stays a GradientDrawable so that Samsung's launch / dialog animations
 * (Expandable.fromView) find a shape and colour.
 */
final class ShoalTileView extends View implements LaunchableView, QSTile.Callback {
    private static final int STATE_UNAVAILABLE = 0;
    private static final int STATE_ACTIVE = 2;

    /** The least space (dp) above and below a wide pill's two lines. */
    private static final float WIDE_TEXT_INSET = 5f;

    static final int SHAPE_WIDE = 0;
    static final int SHAPE_CIRCLE = 1;
    static final int SHAPE_JUNCTION = 2;

    final QSTile tile;
    final boolean wide;
    /** Set on the main thread when the panel lets go of the tile; state updates still in flight are dropped. */
    boolean released;
    /** In the collapsed row, on the bare shade: ShoalTheme's row outlines. Set before the first state. */
    boolean onShade;
    private final int owner;
    private final boolean replacing;

    private final ShoalPanelView panel;
    private final GradientDrawable bg = new GradientDrawable();
    private final GradientDrawable rippleMask = new GradientDrawable();
    private final RippleDrawable ripple;
    private final TextPaint labelPaint = new TextPaint(Paint.ANTI_ALIAS_FLAG);
    private final TextPaint subPaint = new TextPaint(Paint.ANTI_ALIAS_FLAG);
    private final Path clip = new Path();
    private final Paint edgePaint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final float density;

    private QSTile.State state;
    private Object iconKey;
    private Drawable icon;
    private CharSequence label = "";
    private CharSequence sub = "";
    private CharSequence labelFit, subFit;
    private int fitWidth = -1;
    /** The label took the second line. */
    boolean wrapped;
    private final float[] textCentres = new float[2];
    // Follow the text size: sizeText.
    private float labelCentre, subCentre, labelHeight, subHeight;
    /** Shrinks both lines together where large text would not fit the pill's fixed height; 1 at normal sizes. */
    private float textFit;
    /** textFit from the pill's height alone. The grid may ask for less (setTextScale). */
    private final float heightFit;
    private int contentColor;
    private float downX = -1f;
    private boolean blockVisibility;
    private int lastVisibility;

    // shape, set by ShoalGrid on every measure
    private int shape;
    private float scoopAboveY = Float.NaN, scoopBelowY = Float.NaN, scoopX, scoopRadius;
    private boolean clipDirty = true;
    private boolean inSharedLayer;
    private ShoalSharedTiles sharedRenderer;
    private final GradientDrawable sharedBackground = new GradientDrawable();
    private final Path sharedClip = new Path(), sharedOutline = new Path();

    void setInSharedLayer(boolean active, ShoalSharedTiles renderer) {
        if (active == inSharedLayer && renderer == sharedRenderer) return;
        inSharedLayer = active;
        sharedRenderer = renderer;
        invalidate();
    }

    private void invalidateContent() {
        if (sharedRenderer != null) sharedRenderer.tileChanged();
        else if (!inSharedLayer) invalidate();
    }

    @Override public void invalidateDrawable(Drawable who) {
        if (who == icon && inSharedLayer) {
            invalidateContent();
        } else {
            super.invalidateDrawable(who);
        }
    }

    /** Draw one surface from the 40 dp collapsed circle to the real destination outline. */
    void drawShared(Canvas canvas, float width, float height, float t) {
        int w = Math.round(width), h = Math.round(height);
        // ShoalSharedTiles.draw saves and restores the canvas around each tile, including its clips.
        if (shape == SHAPE_JUNCTION) {
            float radius = Math.max(0f, Math.min(w, h) / 2f - t * dp(ShoalPanelView.JUNCTION_MOAT));
            sharedClip.reset();
            sharedClip.addCircle(w / 2f, h / 2f, radius, Path.Direction.CW);
            canvas.clipPath(sharedClip);
        } else if (shape == SHAPE_WIDE && (!Float.isNaN(scoopAboveY) || !Float.isNaN(scoopBelowY))) {
            sharedClip.reset();
            float x = w * scoopX / getWidth();
            if (!Float.isNaN(scoopAboveY)) sharedClip.addCircle(x, h * scoopAboveY / getHeight(), t * scoopRadius, Path.Direction.CW);
            if (!Float.isNaN(scoopBelowY)) sharedClip.addCircle(x, h * scoopBelowY / getHeight(), t * scoopRadius, Path.Direction.CW);
            canvas.clipOutPath(sharedClip);
        }
        sharedBackground.setBounds(0, 0, w, h);
        float corner = wide ? ShoalMotion.lerp(h / 2f, dp(ShoalPanelView.WIDE_RADIUS), t) : h / 2f;
        sharedBackground.setCornerRadius(corner);
        int st = state != null ? state.state : 1;
        int rowFill = fillFor(st, true);
        if (rowFill != fillFor(st, false)) {
            sharedBackground.setColor(ShoalContrast.blendARGB(rowFill, current[FILL], Math.max(0f, Math.min(1f, t))));
        }
        sharedBackground.draw(canvas);
        canvas.clipRect(0, 0, w, h);
        if (shape == SHAPE_JUNCTION) {
            drawCutEdge(canvas, sharedClip);
        } else if (scoopedWide() && ShoalColor.alpha(current[STROKE]) != 0) {
            // a scoop that is still small lies partly outside the rounded corner
            sharedOutline.reset();
            sharedOutline.addRoundRect(0f, 0f, w, h, corner, corner, Path.Direction.CW);
            int save = canvas.save();
            canvas.clipPath(sharedOutline);
            drawCutEdge(canvas, sharedClip);
            canvas.restoreToCount(save);
        }
        drawRowOutline(canvas, w, h, corner, t);
        drawContent(canvas, w, h, t);
    }

    /** The collapsed row's outline, handed over to the panel's ground as the tile travels onto it. */
    private void drawRowOutline(Canvas canvas, int w, int h, float corner, float t) {
        int c = strokeFor(state != null ? state.state : 1, true);
        if (t >= 1f || c == current[STROKE]) return;
        float width = strokePx(), in = width / 2f + (shape == SHAPE_JUNCTION ? t * dp(ShoalPanelView.JUNCTION_MOAT) : 0f);
        edgePaint.setColor(ShoalColor.withAlpha(c, 1f - Math.max(0f, t)));
        edgePaint.setStrokeWidth(width);
        canvas.drawRoundRect(in, in, w - in, h - in, corner - in, corner - in, edgePaint);
    }

    private int fillFor(int st, boolean row) {
        ShoalTheme th = panel.theme;
        if (st == STATE_ACTIVE) return th.tileActiveFill;
        if (st == STATE_UNAVAILABLE) return row ? th.rowUnavailableFill : th.tileUnavailableFill;
        return row ? th.rowInactiveFill : th.tileInactiveFill;
    }

    private int strokeFor(int st, boolean row) {
        ShoalTheme th = panel.theme;
        if (st == STATE_ACTIVE) return row ? th.rowActiveStroke : th.tileActiveStroke;
        if (st == STATE_UNAVAILABLE) return row ? th.rowUnavailableStroke : th.tileUnavailableStroke;
        return row ? th.rowInactiveStroke : th.tileInactiveStroke;
    }

    private boolean scoopedWide() {
        return shape == SHAPE_WIDE && (!Float.isNaN(scoopAboveY) || !Float.isNaN(scoopBelowY));
    }

    /** The outline along a junction's circle or a pill's scoops, which the background's own stroke does not follow. */
    private void drawCutEdge(Canvas canvas, Path cut) {
        if (ShoalColor.alpha(current[STROKE]) == 0) return;
        edgePaint.setColor(current[STROKE]);
        edgePaint.setStrokeWidth(2f * strokePx());      // half of it lies outside the clip
        canvas.drawPath(cut, edgePaint);
    }

    private int strokePx() {
        return Math.max(1, Math.round(dp(1.5f)));
    }

    // colour animation (animateColorAsState)
    private int fillColor;
    private boolean shownState;
    private ValueAnimator anim;

    ShoalTileView(Context context, ShoalPanelView panel, QSTile tile, boolean wide, boolean replacing) {
        super(context);
        this.panel = panel;
        this.tile = tile;
        this.owner = panel.tileUser;
        this.replacing = replacing;
        this.wide = wide;
        density = context.getResources().getDisplayMetrics().density;
        shape = wide ? SHAPE_WIDE : SHAPE_CIRCLE;
        bg.setShape(GradientDrawable.RECTANGLE);
        rippleMask.setShape(GradientDrawable.RECTANGLE);
        rippleMask.setColor(0xFFFFFFFF);
        edgePaint.setStyle(Paint.Style.STROKE);
        applyCorners();
        setBackground(bg);
        ripple = new RippleDrawable(ColorStateList.valueOf(0), null, rippleMask);
        setForeground(ripple);
        // (a lower tile is only used where the text fits it as it is: textFits)
        heightFit = Math.min(1f, dp(ShoalPanelView.WIDE_HEIGHT - 2 * WIDE_TEXT_INSET)
                / (sp(ShoalPanelView.WIDE_LABEL_LINE_HEIGHT) + sp(ShoalPanelView.WIDE_SUBTITLE_LINE_HEIGHT)));
        labelPaint.setTypeface(textFace(600));
        subPaint.setTypeface(textFace(400));
        sizeText(heightFit);
        setClickable(true);
        setLongClickable(true);
        setFocusable(true);
    }

    private void sizeText(float fit) {
        textFit = fit;
        labelPaint.setTextSize(textFit * sp(ShoalPanelView.WIDE_LABEL_SIZE));
        subPaint.setTextSize(textFit * sp(ShoalPanelView.WIDE_SUBTITLE_SIZE));
        float labelAscent = labelPaint.ascent(), labelDescent = labelPaint.descent();
        float subAscent = subPaint.ascent(), subDescent = subPaint.descent();
        labelCentre = (labelAscent + labelDescent) / 2f;
        subCentre = (subAscent + subDescent) / 2f;
        labelHeight = labelDescent - labelAscent;
        subHeight = subDescent - subAscent;
        fitWidth = -1;
    }

    /**
     * The text scale at which the longest word of this narrow tile's label fits a tile {@code width} px wide: at most
     * 1 (the user's size), and never below the label's size at text size 1.0. ShoalGrid gives all its big tiles the
     * smallest of these, so that they keep one size.
     */
    float wordScale(int width) {
        float avail = narrowRoom(width);
        float size = heightFit * sp(ShoalPanelView.WIDE_LABEL_SIZE);
        float least = Math.min(size, dp(ShoalPanelView.WIDE_LABEL_SIZE));
        String[] words = label.toString().split(" ");
        TextPaint p = new TextPaint(labelPaint);
        // Advances are not proportional to the size (hinting), so each size is measured, a pixel apart.
        for (float s = size; s > least; s -= 1f) {
            p.setTextSize(s);
            float widest = 0f;
            for (String word : words) widest = Math.max(widest, p.measureText(word));
            if (widest <= avail - 1f) return s / size;
        }
        return least / size;
    }

    /** Whether a narrow tile {@code width} px wide shows its name: the longest word whole, or at least half of it. */
    boolean nameFits(int width) {
        float avail = narrowRoom(width), widest = 0f;
        TextPaint p = new TextPaint(labelPaint);
        p.setTextSize(Math.min(sp(ShoalPanelView.WIDE_LABEL_SIZE), dp(ShoalPanelView.WIDE_LABEL_SIZE)));
        for (String word : label.toString().split(" ")) widest = Math.max(widest, p.measureText(word));
        return widest <= avail || avail - p.measureText("\u2026") >= widest / 2f;
    }

    /** What a narrow tile leaves for its label. */
    private float narrowRoom(int width) {
        return width - 2 * Math.round(dp(NARROW_PAD)) - Math.round(dp(NARROW_TARGET))
                - Math.round(dp(ShoalPanelView.WIDE_ICON_TEXT_GAP));
    }

    /** Set by ShoalGrid on every measure: 1, or the scale its narrow tiles share. */
    void setTextScale(float scale) {
        if (heightFit * scale == textFit) return;
        sizeText(heightFit * scale);
        invalidateContent();
    }

    /** Whether the two lines of a big tile fit {@code height} px at the current text size, with the usual inset. */
    static boolean textFits(Context c, int height) {
        android.util.DisplayMetrics dm = c.getResources().getDisplayMetrics();
        float lines = android.util.TypedValue.applyDimension(android.util.TypedValue.COMPLEX_UNIT_SP,
                ShoalPanelView.WIDE_LABEL_LINE_HEIGHT, dm) + android.util.TypedValue.applyDimension(
                android.util.TypedValue.COMPLEX_UNIT_SP, ShoalPanelView.WIDE_SUBTITLE_LINE_HEIGHT, dm);
        return lines <= height - 2 * WIDE_TEXT_INSET * dm.density;
    }

    private static Typeface sTextFamily;

    /**
     * Shoal's text face is Instrument Sans (ichthys_font_text). One UI has no such family, so unless one is installed
     * the system sans (SamsungOne, or the user's font style) is used, at Shoal's weights.
     */
    private static Typeface textFace(int weight) {
        if (sTextFamily == null) {
            Typeface fallback = Typeface.create((String) null, Typeface.NORMAL);
            Typeface instrument = Typeface.create("instrument-sans", Typeface.NORMAL);
            sTextFamily = instrument != null && instrument != fallback ? instrument : Typeface.DEFAULT;
        }
        return Typeface.create(sTextFamily, weight, false);
    }

    private float dp(float v) {
        return v * density;
    }

    /** sp as Compose resolves it (TextStyle fontSize / lineHeight in sp, with the platform's font scale curve). */
    private float sp(float v) {
        return TypedValue.applyDimension(TypedValue.COMPLEX_UNIT_SP, v, getResources().getDisplayMetrics());
    }

    /**
     * From ShoalGrid's measure. {@code aboveY} / {@code belowY}: centres of the scoops cut out of this wide tile's
     * inner corners at {@code x} (NaN for none), {@code radius} their radius; all in this view's coordinates.
     */
    void setShape(int newShape, float aboveY, float belowY, float x, float radius) {
        if (newShape == shape && same(aboveY, scoopAboveY) && same(belowY, scoopBelowY) && x == scoopX
                && radius == scoopRadius) {
            return;
        }
        shape = newShape;
        scoopAboveY = aboveY;
        scoopBelowY = belowY;
        scoopX = x;
        scoopRadius = radius;
        clipDirty = true;
        applyCorners();
        invalidateContent();
    }

    private static boolean same(float a, float b) {
        return Float.isNaN(a) ? Float.isNaN(b) : a == b;
    }

    private void applyCorners() {
        float r = shape == SHAPE_WIDE ? dp(ShoalPanelView.WIDE_RADIUS) : dp(ShoalPanelView.CELL);
        bg.setCornerRadius(r);
        rippleMask.setCornerRadius(r);
    }

    @Override
    protected void onSizeChanged(int w, int h, int ow, int oh) {
        super.onSizeChanged(w, h, ow, oh);
        clipDirty = true;
    }

    // --- tile state ------------------------------------------------------------------------------------------------

    // Retire the callback object too. A previously posted copy must never target the next owner.
    void retire() {
        released = true;
        state = null;
        tapAt = -1L;
        label = sub = "";
        labelFit = subFit = null;
        fitWidth = -1;
        iconKey = null;
        setIcon(null);
        setEnabled(false);
        setContentDescription(null);
        setStateDescription(null);
        invalidateContent();
    }

    boolean canReplace() {
        // A fresh panel may see the previous user's host list. Samsung creates each
        // CustomTile for a fixed user context. Even the first bind must match that user.
        // Built-ins start with an atomic user of zero, so check them only on a switch.
        try {
            if (tile instanceof CustomTile) {
                if (((CustomTile) tile).getUser() == panel.tileUser) return true;
            } else if (owner == panel.tileUser || !(tile instanceof QSTileImpl)
                    || tile.getCurrentTileUser() == panel.tileUser) {
                return true;
            }
        } catch (Throwable ignored) {
        }
        panel.retryTiles();
        return false;
    }

    QSTile.State initialState() {
        // Styling can read the fallback label, so it too must wait for the owner check.
        restyle();
        if (!replacing) return tile.getState();
        // Never seed from the previous owner's mutable state. The worker refresh precedes addCallback's replay.
        tile.refreshState();
        return null;
    }

    /** QSTile.Callback: runs on the tile's background handler with the tile's live state object. */
    @Override
    public void onStateChanged(QSTile.State s) {
        if (s == null) return;
        final QSTile.State copy;
        try {
            copy = s.copy();
        } catch (Throwable t) {
            Log.w(ShoalQs.TAG, "state copy failed", t);
            return;
        }
        if (copy == null) return;
        panel.onMain(() -> apply(copy));
    }

    /** A tap waiting for its state (toggle haptics): the active state before it and when it was. */
    private boolean tapWasActive;
    private long tapAt = -1L;

    /** Main thread. */
    void apply(QSTile.State s) {
        if (released || s == null) return;
        // TileHapticsViewModel: SWITCH_ON / SWITCH_OFF when the tap flipped the tile (qs_tile_haptic)
        if (tapAt >= 0L) {
            int h = ShoalSteps.toggleHaptic(tapWasActive, s.state, android.os.SystemClock.uptimeMillis() - tapAt);
            if (h != ShoalSteps.HAPTIC_NONE || s.state != (state != null ? state.state : -1)) tapAt = -1L;
            if (h != ShoalSteps.HAPTIC_NONE && ShoalHaptics.tileHaptics(getContext())) {
                try {
                    ShoalTileActions.tick(this, h == ShoalSteps.HAPTIC_SWITCH_ON ? HapticFeedbackConstants.TOGGLE_ON
                            : HapticFeedbackConstants.TOGGLE_OFF);
                } catch (Throwable ignored) {
                }
            }
        }
        // the first state a tile shows snaps; later changes animate like animateColorAsState
        boolean animate = shownState && isAttachedToWindow() && isShown();
        state = s;
        shownState = true;
        QSTile.Icon ic = null;
        try {
            if (s.iconSupplier != null) ic = (QSTile.Icon) s.iconSupplier.get();
        } catch (Throwable t) {
            Log.w(ShoalQs.TAG, "icon supplier failed", t);
        }
        if (ic == null) ic = s.icon;
        if (ShoalNightGlyph.is(tile.getTileSpec())) {
            Boolean lit = s.state == STATE_ACTIVE;      // keyed by it: Samsung's Icon need not change with the state
            if (icon == null || !lit.equals(iconKey)) {
                setIcon(new ShoalNightGlyph(lit));
                iconKey = lit;
            }
        } else if (ic == null) {
            setIcon(null);
            iconKey = null;
            String spec = nullIconLogged ? null : diagnosticSpec();
            if (isCustomSpec(spec)) {
                nullIconLogged = true;
                Log.i(ShoalQs.TAG, "custom icon " + spec + " none: supplier="
                        + (s.iconSupplier != null) + " state.icon=null state=" + s.state);
            }
        } else if (icon == null || !ic.equals(iconKey)) {
            Drawable d = null;
            try {
                d = ShoalIcons.own(ic.getDrawable(getContext()), getResources());
            } catch (Throwable t) {
                Log.w(ShoalQs.TAG, "icon load failed", t);
            }
            setIcon(d != null ? d.mutate() : null);
            iconKey = ic;
            // K4 diagnostic (blank third-party tile glyphs on the daily, 2026-12-09): what a custom tile's icon is
            String spec = diagnosticSpec();
            boolean custom = isCustomSpec(spec);
            // Ordinary tiles never need a draw log. Retry an unavailable spec on draw.
            iconLogPending = custom || spec == null || spec.isEmpty();
            if (custom) {
                Log.i(ShoalQs.TAG, "custom icon " + spec + " key=" + ic.getClass().getName()
                        + " drawable=" + (d != null ? d.getClass().getName() + " " + d.getIntrinsicWidth() + "x"
                        + d.getIntrinsicHeight() + " alpha=" + d.getAlpha() + " visible=" + d.isVisible() : "null")
                        + " state=" + s.state + " label=" + s.label);
            }
            if (icon != null) startIcon(icon, animate);
        }
        restyle(animate);
    }

    /** Colours, texts and accessibility from the current state and the panel's palette, at once. Main thread. */
    void restyle() {
        restyle(false);
    }

    private void restyle(boolean animate) {
        if (released) return;
        QSTile.State s = state;
        int st = s != null ? s.state : 1;
        // == COLORS ==
        // ResourceColorPickerImpl by state: circle fill, glyph, stroke; qs_tile_label / qs_tile_sub_label (on an active
        // big tile, whose whole pill is the light "on" colour, the label takes the glyph colour).
        ShoalTheme th = panel.theme;
        int[] c = target;
        if (st == STATE_ACTIVE) {
            c[CONTENT] = th.tileActiveContent;
            c[LABEL] = th.tileActiveLabel;
            c[SUB] = th.tileActiveSub;
        } else if (st == STATE_UNAVAILABLE) {
            c[CONTENT] = th.tileUnavailableContent;
            c[LABEL] = th.tileUnavailableLabel;
            c[SUB] = th.tileUnavailableSub;
        } else {
            c[CONTENT] = th.tileInactiveContent;
            c[LABEL] = th.tileInactiveLabel;
            c[SUB] = th.tileInactiveSub;
        }
        c[FILL] = fillFor(st, onShade);
        c[STROKE] = strokeFor(st, onShade);
        ripple.setColor(ColorStateList.valueOf(th.tileRipple));
        animateTo(animate);
        // == /COLORS ==

        CharSequence l = s != null ? s.label : null;
        if (TextUtils.isEmpty(l) && (s != null || !replacing)) {
            try {
                l = tile.getTileLabel();
            } catch (Throwable t) {
                l = null;
            }
        }
        CharSequence was = label;
        label = l != null ? ShoalIcons.oneLine(l) : "";
        if (wide && !TextUtils.equals(was, label)) {
            if (panel.beside()) requestLayout();     // wordScale
            panel.nameChanged();
        }
        sub = s != null && s.secondaryLabel != null ? ShoalIcons.oneLine(s.secondaryLabel) : "";
        fitWidth = -1;

        // A tile without a long-click action has none at all (ShoalTileGrid.kt:514-523, :661-678 takeIf): then a held
        // press ends in a plain tap, as combinedClickable does without onLongClick.
        setLongClickable(longClickAction() != LONG_NONE);

        CharSequence cd = s != null && !TextUtils.isEmpty(s.contentDescription) ? s.contentDescription : label;
        setContentDescription(cd);
        CharSequence sd = s != null ? s.stateDescription : null;
        if (TextUtils.isEmpty(sd)) sd = sub;
        setStateDescription(TextUtils.isEmpty(sd) ? null : sd);
        invalidateContent();
    }

    // == COLORS ==
    /** Indices of the animated colours: circle / pill fill, glyph, label, secondary label, outline. */
    private static final int FILL = 0, CONTENT = 1, LABEL = 2, SUB = 3, STROKE = 4, COLORS = 5;
    private final int[] target = new int[COLORS], toColors = new int[COLORS], fromColors = new int[COLORS],
            current = new int[COLORS], mixed = new int[COLORS];

    /** Animates (animateColorAsState, as Samsung's tiles do) or jumps to {@link #target}. */
    private void animateTo(boolean animate) {
        if (anim != null && anim.isRunning()) {
            if (animate && java.util.Arrays.equals(target, toColors)) return;      // already heading there
            anim.cancel();
        }
        System.arraycopy(target, 0, toColors, 0, COLORS);
        if (!animate || java.util.Arrays.equals(target, current)) {
            setColors(toColors);
            return;
        }
        System.arraycopy(current, 0, fromColors, 0, COLORS);
        if (anim == null) {
            anim = ValueAnimator.ofFloat(0f, 1f);
            anim.setDuration(ShoalColor.SPRING_DURATION_MS);
            anim.setInterpolator(ShoalColor::spring);
            anim.addUpdateListener(a -> {
                float f = (Float) a.getAnimatedValue();
                for (int i = 0; i < COLORS; i++) mixed[i] = ShoalColor.lerp(fromColors[i], toColors[i], f);
                setColors(mixed);
            });
        }
        anim.start();
    }

    private void setColors(int[] c) {
        if (c != current) System.arraycopy(c, 0, current, 0, COLORS);
        fillColor = c[FILL];
        contentColor = c[CONTENT];
        bg.setColor(c[FILL]);
        sharedBackground.setColor(c[FILL]);
        // the outline of an unavailable tile, or of an accent that would melt into the panel (ShoalTheme)
        int stroke = ShoalColor.alpha(c[STROKE]) == 0 ? 0 : strokePx();
        sharedBackground.setStroke(stroke, c[STROKE]);
        bg.setStroke(stroke, c[STROKE]);
        labelPaint.setColor(c[LABEL]);
        subPaint.setColor(c[SUB]);
        // the icon is tinted when drawn (drawIcon), as ColorFilter.tint does in SmallTileContent
        invalidateContent();
    }

    @Override
    protected void onDetachedFromWindow() {
        if (anim != null && anim.isRunning()) {
            anim.cancel();
            setColors(toColors);
        }
        super.onDetachedFromWindow();
    }
    // == /COLORS ==

    @Override
    public CharSequence getAccessibilityClassName() {
        // Tile.kt:571-576: an icon-only dual-target tile is a Switch; otherwise the tile's own role
        if (!wide && dualTarget()) return "android.widget.Switch";
        QSTile.State s = state;
        return s != null && s.expandedAccessibilityClassName != null
                ? s.expandedAccessibilityClassName : "android.widget.Button";
    }

    // --- drawing ---------------------------------------------------------------------------------------------------

    /**
     * Background, content and ripple all go through the tile's real outline: a junction tile is the JUNCTION circle
     * inside its scoop-sized bounds (the moat is ground), a scooped wide tile has the discs around its junctions cut
     * out of its corners (ShoalScoopedShape).
     */
    @Override
    public void draw(Canvas canvas) {
        if (inSharedLayer) return;
        int w = getWidth(), h = getHeight();
        boolean scooped = shape == SHAPE_WIDE && (!Float.isNaN(scoopAboveY) || !Float.isNaN(scoopBelowY));
        if (shape != SHAPE_JUNCTION && !scooped) {
            super.draw(canvas);
            return;
        }
        if (clipDirty) {
            clip.reset();
            if (shape == SHAPE_JUNCTION) {
                float r = Math.max(0f, Math.min(w, h) / 2f - dp(ShoalPanelView.JUNCTION_MOAT));
                clip.addCircle(w / 2f, h / 2f, r, Path.Direction.CW);
            } else {
                if (!Float.isNaN(scoopAboveY)) clip.addCircle(scoopX, scoopAboveY, scoopRadius, Path.Direction.CW);
                if (!Float.isNaN(scoopBelowY)) clip.addCircle(scoopX, scoopBelowY, scoopRadius, Path.Direction.CW);
            }
            clipDirty = false;
        }
        int save = canvas.save();
        if (shape == SHAPE_JUNCTION) canvas.clipPath(clip); else canvas.clipOutPath(clip);
        super.draw(canvas);
        drawCutEdge(canvas, clip);
        canvas.restoreToCount(save);
    }

    @Override
    protected void onDraw(Canvas canvas) {
        drawContent(canvas, getWidth(), getHeight(), 1f);
    }

    private void drawContent(Canvas canvas, int w, int h, float progress) {
        // CIRCLE_ICON / WIDE_ICON 20 dp, JUNCTION_ICON 18 dp (ShoalTileGrid.kt:121, :131, :152, :229, :581)
        float glyph = shape == SHAPE_JUNCTION ? ShoalMotion.lerp(ShoalPanelView.ICON, ShoalPanelView.JUNCTION_ICON, progress) : ShoalPanelView.ICON;
        int iconSize = Math.min(Math.round(dp(glyph)), Math.min(w, h));
        if (wide) {
            // ShoalWideTile (:524-616): Row padding(horizontal = 14 dp), CenterVertically; a 36 dp icon target with
            // the 20 dp glyph CenterStart; Spacer 6 dp; Column(weight 1, Center) of label over subtitle
            boolean rtl = getLayoutDirection() == LAYOUT_DIRECTION_RTL;
            int pad = Math.round(dp(widePad()));
            int target = Math.round(dp(wideTarget()));
            int lead = pad + target + Math.round(dp(ShoalPanelView.WIDE_ICON_TEXT_GAP));
            float iconCx = rtl ? w - pad - iconSize / 2f : pad + iconSize / 2f;
            drawIcon(canvas, ShoalMotion.lerp(w / 2f, iconCx, progress), h / 2f, iconSize, target);
            int textLeft = rtl ? pad : lead;
            int textRight = rtl ? w - lead : w - pad;
            // Ellipsize once at the final width; the moving right edge reveals the label.
            int avail = getWidth() - pad - lead;
            if (avail <= 0 || textRight <= textLeft) return;
            float reveal = ShoalMotion.ramp(progress, .36f, .90f);
            if (reveal == 0f) return;
            int textSave = canvas.save();
            // A glyph may reach past its advance width (Arabic does, at either end): the icon gap and the tile's own
            // padding are free for it.
            int over = Math.round(dp(ShoalPanelView.WIDE_ICON_TEXT_GAP));
            canvas.clipRect(textLeft - over, 0, textRight + over, h);
            int labelAlpha = labelPaint.getAlpha(), subAlpha = subPaint.getAlpha();
            labelPaint.setAlpha(Math.round(labelAlpha * reveal));
            subPaint.setAlpha(Math.round(subAlpha * reveal));
            if (fitWidth != avail) {
                // maxLines 1, TextOverflow.Ellipsis (:597-598, :611-612)
                labelFit = TextUtils.ellipsize(label, labelPaint, avail, TextUtils.TruncateAt.END);
                CharSequence second = sub;
                wrapped = false;
                // a narrow tile without a second line of its own gives a long label that line, cut at a space
                if (narrow() && TextUtils.isEmpty(sub) && !labelFit.toString().contentEquals(label)) {
                    int cut = labelPaint.breakText(label, 0, label.length(), true, avail, null);
                    int space = TextUtils.lastIndexOf(label, ' ', cut);
                    if (space > 0) {
                        labelFit = label.subSequence(0, space);
                        second = label.subSequence(space + 1, label.length());
                        wrapped = true;
                    }
                }
                subFit = TextUtils.ellipsize(second, wrapped ? labelPaint : subPaint, avail, TextUtils.TruncateAt.END);
                fitWidth = avail;
            }
            labelPaint.setTextAlign(rtl ? Paint.Align.RIGHT : Paint.Align.LEFT);
            subPaint.setTextAlign(rtl ? Paint.Align.RIGHT : Paint.Align.LEFT);
            float x = rtl ? textRight : textLeft;
            // 17 / 14 sp lines with LineHeightStyle(Center, Trim.Both) (:392-393), the Column centred (:585)
            float[] c = textCentres;
            ShoalLayout.textCentres(c, h, textFit * sp(ShoalPanelView.WIDE_LABEL_LINE_HEIGHT), labelHeight,
                    TextUtils.isEmpty(sub) && !wrapped ? Float.NaN : textFit * sp(ShoalPanelView.WIDE_SUBTITLE_LINE_HEIGHT),
                    subHeight);
            canvas.drawText(labelFit, 0, labelFit.length(), x, c[0] - labelCentre, labelPaint);
            if (wrapped) {
                canvas.drawText(subFit, 0, subFit.length(), x, c[1] - labelCentre, labelPaint);
            } else if (!TextUtils.isEmpty(sub)) {
                canvas.drawText(subFit, 0, subFit.length(), x, c[1] - subCentre, subPaint);
            }
            labelPaint.setAlpha(labelAlpha);
            subPaint.setAlpha(subAlpha);
            canvas.restoreToCount(textSave);
        } else {
            drawIcon(canvas, w / 2f, h / 2f, iconSize, Math.min(w, h));
        }
    }

    /**
     * SmallTileContent (CommonTile.kt:431-502): the icon at {@code size} x {@code size} centred on (cx, cy), tinted
     * with the content colour (ColorFilter.tint, SrcIn), through ShoalIcons.paint: Samsung's art (42 / 46 / 672 dp
     * canvases that its glyph fills unevenly) is drawn by its measured glyph box at IchthysOS's glyph size, and the
     * drawable gets bounds at the origin with the canvas moved instead (Samsung's Lottie icons, Wi-Fi and auto rotate,
     * scale bounds.left / top with the composition). The tint is a SrcIn layer (LottieDrawable.setColorFilter does
     * nothing).
     */
    // == GEOMETRY ==
    /** The glyph box last measured for this tile's icon (ShoalIcons.glyphBox), or null. */
    private float[] lastGlyphBox;
    private String lastIconFault;
    // == /GEOMETRY ==

    private void drawIcon(Canvas canvas, float cx, float cy, int size, int room) {
        Drawable d = icon;
        if (d != null) {
            // == GEOMETRY == the glyph, not the art's canvas, is sized and centred (ShoalIcons.place); the canvas may
            // legitimately reach past the tile, the glyph never past the room. Until a new (animating) icon can be
            // measured it is drawn at the box of the icon it replaced, so a toggle does not resize the glyph.
            float[] box = ShoalIcons.glyphBox(d);
            if (box != null) lastGlyphBox = box;
            // K4 diagnostic: a wrapped icon whose drawable another holder changed (see ShoalIcons.own); one line per
            // distinct fault per tile view
            // and anything else that makes a loaded icon paint nothing: measured empty (glyphBox draws it into a
            // probe bitmap), no size, a transparent content colour
            String fault = d.getBounds().width() > 0 ? ShoalIcons.disturbed(d) : null;
            if (fault == null) {
                boolean empty = box == null && !(d instanceof Animatable);
                if (empty || size <= 0 || room <= 0 || (contentColor >>> 24) == 0 || d.getIntrinsicWidth() <= 0) {
                    fault = "paints nothing: measuredEmpty=" + empty + " size=" + size + " room=" + room + " color=#"
                            + Integer.toHexString(contentColor) + " drawable=" + d.getClass().getName() + " "
                            + d.getIntrinsicWidth() + "x" + d.getIntrinsicHeight() + " alpha=" + d.getAlpha()
                            + " lastBox=" + java.util.Arrays.toString(lastGlyphBox);
                }
            }
            if (fault != null && !fault.equals(lastIconFault)) {
                Log.w(ShoalQs.TAG, "icon disturbed " + diagnosticSpec() + ": " + fault);
            }
            lastIconFault = fault;
            ShoalIcons.paint(canvas, d, cx, cy, Math.min(size, room), density, contentColor, lastGlyphBox);
            if (iconLogPending) {
                String spec = diagnosticSpec();
                if (spec != null && !spec.isEmpty()) iconLogPending = false;
                if (isCustomSpec(spec)) {
                    Log.i(ShoalQs.TAG, "custom icon drawn " + spec + " at " + cx + "," + cy + " size=" + size
                            + " room=" + room + " color=#" + Integer.toHexString(contentColor) + " box="
                            + java.util.Arrays.toString(lastGlyphBox) + " measured=" + java.util.Arrays.toString(box)
                            + " w=" + getWidth() + " h=" + getHeight());
                }
            }
            // == /GEOMETRY ==
        } else {
            String fault = "no icon: label=" + label.length() + " state=" + (state != null ? state.state : -1);
            if (!fault.equals(lastIconFault)) Log.w(ShoalQs.TAG, "icon disturbed " + diagnosticSpec() + ": " + fault);
            lastIconFault = fault;
        }
        if (d == null && label.length() > 0) {
            // no icon yet (or it failed to load): the label's first letter keeps the tile recognisable
            labelPaint.setTextAlign(Paint.Align.CENTER);
            canvas.drawText(label, 0, 1, cx, cy - labelCentre, labelPaint);
        }
    }

    private boolean iconLogPending, nullIconLogged;

    private String diagnosticSpec() {
        try {
            return tile.getTileSpec();
        } catch (Throwable t) {
            return null;
        }
    }

    private static boolean isCustomSpec(String spec) {
        return spec != null && spec.startsWith("custom(") && !spec.startsWith("custom(com.samsung")
                && !spec.startsWith("custom(com.sec");
    }

    private void setIcon(Drawable d) {
        if (icon == d) return;
        if (icon != null) {
            icon.setCallback(null);
            if (icon instanceof Animatable) {
                try {
                    ((Animatable) icon).stop();
                } catch (Throwable ignored) {
                }
            }
        }
        icon = d;
        if (d != null) d.setCallback(this);     // animated icons invalidate through verifyDrawable
        invalidateContent();
    }

    /**
     * CommonTile.kt:455-489: an animated icon shows its end state when it is first shown (shouldSkipInitialAnimation:
     * AnimatedVectorDrawable.forceAnimationOnUI + stop) and animates when a state change brings a new one.
     */
    private void startIcon(Drawable d, boolean animate) {
        if (!(d instanceof Animatable)) return;
        try {
            if (d instanceof LottieDrawable) {
                if (animate) ((LottieDrawable) d).start();
                else ((LottieDrawable) d).setProgress(1f);
                return;
            }
            if (d instanceof AnimatedVectorDrawable) forceAnimationOnUi((AnimatedVectorDrawable) d);
            ((Animatable) d).start();
            if (!animate) ((Animatable) d).stop();
        } catch (Throwable t) {
            Log.w(ShoalQs.TAG, "icon animation", t);
        }
    }

    private static java.lang.reflect.Method sForceOnUi;
    private static boolean sForceOnUiLooked;

    /** AnimatedVectorDrawable.forceAnimationOnUI (hidden): stop() then ends on the final frame at once. */
    private static void forceAnimationOnUi(AnimatedVectorDrawable d) {
        if (!sForceOnUiLooked) {
            sForceOnUiLooked = true;
            try {
                sForceOnUi = AnimatedVectorDrawable.class.getMethod("forceAnimationOnUI");
            } catch (Throwable t) {
                Log.w(ShoalQs.TAG, "no AnimatedVectorDrawable.forceAnimationOnUI", t);
            }
        }
        if (sForceOnUi == null) return;
        try {
            sForceOnUi.invoke(d);
        } catch (Throwable t) {
            Log.w(ShoalQs.TAG, "forceAnimationOnUI", t);
        }
    }

    @Override
    protected void drawableStateChanged() {
        super.drawableStateChanged();
        invalidate();
    }

    @Override
    protected boolean verifyDrawable(Drawable who) {
        return who == icon || super.verifyDrawable(who);
    }

    // --- input -----------------------------------------------------------------------------------------------------

    // IchthysOS ShoalWideTile / ShoalCircleTile (ShoalTileGrid.kt:503-578, :646-716), in Samsung's calls. "Dual
    // target" (TileUiState.handlesToggleClick) is, on One UI, a tile with details (ShoalTileActions.hasDetails:
    // Samsung's DetailComposeRune list / DetailAdapter, e.g. Wi-Fi, Bluetooth, Flashlight): its toggle is
    // QSTile.click and its details are what AOSP's mainClick opens.
    //   wide, tap anywhere                        -> click (toggle), per owner preference
    //   circle, dual, tap                          -> click (toggle)                              :696-697
    //   circle, not dual, tap                      -> click                                       :699-702
    //   wide / circle, dual, available, long press -> details                                     :669-676
    //   wide / circle otherwise, long press        -> settings, only while state.handlesLongClick :514-523, :678
    //   unavailable tile, tap                      -> nothing (handlesMainClick = state != UNAVAILABLE) :529, :695
    //   accessibility click                        -> as a tap on the icon; details / settings are separate actions

    private static final int LONG_NONE = 0, LONG_DETAILS = 1, LONG_SETTINGS = 2, LONG_POPUP = 3;

    private boolean dualTarget() {
        return ShoalTileActions.hasDetails(tile);
    }

    /** TileUiState.handlesMainClick: state != STATE_UNAVAILABLE. */
    private boolean handlesMainClick() {
        QSTile.State s = state;
        return s == null || s.state != STATE_UNAVAILABLE;
    }

    /** What a long press does (ShoalTileGrid.kt:514-523 wide, :661-678 circle). */
    private int longClickAction() {
        // == FLASHLIGHT == wide or circle, in any state: the strength popup (ShoalFlashlightPopup, which shows
        // Samsung's own message while the torch cannot be used)
        if (ShoalFlashlightPopup.isFlashlight(tile)) return LONG_POPUP;
        // == /FLASHLIGHT ==
        return stockLongClickAction();
    }

    private int stockLongClickAction() {
        QSTile.State s = state;
        boolean handlesSettings = s == null || s.handlesLongClick;       // TileUiState.handlesSettingsClick
        if (dualTarget() && handlesMainClick()) return LONG_DETAILS;      // big tiles too: the tap only toggles
        return handlesSettings ? LONG_SETTINGS : LONG_NONE;
    }

    /** Custom accessibility action id for "open details" on a wide pill (outside the platform's action id range). */
    private static final int A11Y_ACTION_DETAILS = 0x7E5A0001;

    @Override
    public boolean onTouchEvent(MotionEvent event) {
        int action = event.getActionMasked();
        if (action == MotionEvent.ACTION_DOWN) downX = event.getX();
        boolean handled = super.onTouchEvent(event);
        if (action == MotionEvent.ACTION_CANCEL) downX = -1f;     // a drag the shade took: no stale position
        return handled;
    }

    /**
     * Big tiles under 150 dp beside the circles in two columns: less room around the glyph, so more of the label shows.
     * The stacked sheet keeps its look, however narrow a small or zoomed screen makes its tiles.
     */
    private boolean narrow() {
        return panel.beside() && getWidth() < dp(NARROW);
    }

    /** dp: a big tile under NARROW wide in two columns, its padding and its icon's room. */
    static final float NARROW = 150f, NARROW_PAD = 10f, NARROW_TARGET = 22f;

    private float widePad() {
        return narrow() ? NARROW_PAD : ShoalPanelView.WIDE_PADDING;
    }

    private float wideTarget() {
        return narrow() ? NARROW_TARGET : ShoalPanelView.WIDE_ICON_TARGET;
    }

    private boolean onIcon(float x) {
        float zone = dp(widePad() + wideTarget());
        return getLayoutDirection() == LAYOUT_DIRECTION_RTL ? x >= getWidth() - zone : x <= zone;
    }

    /** Tap (or accessibility click, which comes without a down position). */
    @Override
    public boolean performClick() {
        if (released) return false;
        float x = downX;
        downX = -1f;
        try {
            super.performClick();       // accessibility event (no listener, so no sound from View)
            // no click sound: IchthysOS's tile clickable plays none (Tile.kt:553-570)
        } catch (Throwable t) {
            Log.w(ShoalQs.TAG, "click feedback", t);
        }
        try {
            if (!handlesMainClick()) {
                Log.d(ShoalQs.TAG, "tap on unavailable " + diagnosticSpec() + ": ignored");
            } else {
                // Owner 2026-11-22: every tile toggles on a tap, wherever it is tapped (no icon / label split on the
                // big tiles); menus (details, else settings) are on the long press.
                // a plain (not dual target) pill toggles wherever it is tapped; its settings are on the long press.
                // (Samsung's label tap, secondaryClick, opened a settings screen on tiles like Extra dim.)
                tapWasActive = state != null && state.state == STATE_ACTIVE;
                tapAt = android.os.SystemClock.uptimeMillis();
                if (!ShoalDialogs.cycleTap(this, tile)) ShoalTileActions.click(this, tile);
            }
        } catch (Throwable t) {
            Log.e(ShoalQs.TAG, "click failed", t);
        }
        return true;
    }

    @Override
    public boolean performLongClick() {
        if (released) return false;
        longClick();
        return true;
    }

    @Override
    public boolean performLongClick(float x, float y) {
        if (released) return false;
        longClick();
        return true;
    }

    private void longClick() {
        downX = -1f;
        try {
            sendAccessibilityEvent(AccessibilityEvent.TYPE_VIEW_LONG_CLICKED);
            int what = longClickAction();
            if (what == LONG_NONE) return;
            // The long-press haptic only once something opened (TileHapticsViewModel.kt:75-84: LONG_PRESS when a
            // dialog / activity launch has started), not on a hold that ends in nothing.
            boolean opened;
            // == FLASHLIGHT ==
            if (what == LONG_POPUP) {
                opened = ShoalFlashlightPopup.open(panel, this, tile);
                // the collapsed row (the panel is not showing, so there is nowhere for the card): One UI's own
                // flashlight detail (FlashlightDetailAdapter: on / off and the strength) in a dialog over the shade,
                // as IchthysOS opens its flashlight dialog from QuickQuickSettings too
                if (!opened) opened = ShoalDetailDialog.show(this, tile);
                if (!opened) {
                    // a torch without strength levels: what a long press did before
                    what = stockLongClickAction();
                    if (what == LONG_DETAILS) opened = ShoalTileActions.openDetails(this, tile, false);
                    else if (what == LONG_SETTINGS) opened = ShoalTileActions.openSettings(this, tile);
                }
                if (opened && ShoalHaptics.tileHaptics(getContext())) ShoalTileActions.longPressHaptic(this);
                return;
            }
            // == /FLASHLIGHT ==
            if (what == LONG_DETAILS) opened = ShoalTileActions.openDetails(this, tile, false);
            else opened = ShoalTileActions.openSettings(this, tile);
            if (opened && ShoalHaptics.tileHaptics(getContext())) ShoalTileActions.longPressHaptic(this);
        } catch (Throwable t) {
            Log.e(ShoalQs.TAG, "long click failed", t);
        }
    }

    // --- accessibility -----------------------------------------------------------------------------------------------

    @Override
    public void onInitializeAccessibilityNodeInfo(AccessibilityNodeInfo info) {
        super.onInitializeAccessibilityNodeInfo(info);
        if (released) return;
        try {
            QSTile.State s = state;
            int st = s != null ? s.state : 1;
            // state: the tile's own description, else "On"/"Off"/"Unavailable" plus the subtitle
            CharSequence sd = s != null ? s.stateDescription : null;
            if (TextUtils.isEmpty(sd)) {
                CharSequence onOff = ShoalTileActions.stateText(getContext(), tile, s);
                CharSequence sub = s != null ? s.secondaryLabel : null;
                if (TextUtils.isEmpty(onOff)) sd = sub;
                else if (TextUtils.isEmpty(sub) || TextUtils.equals(onOff, sub)) sd = onOff;
                else sd = TextUtils.concat(onOff, ", ", sub);
            }
            if (!TextUtils.isEmpty(sd)) info.setStateDescription(sd);
            if ("android.widget.Switch".equals(String.valueOf(getAccessibilityClassName()))
                    && st != STATE_UNAVAILABLE) {
                info.setCheckable(true);
                info.setChecked(st == STATE_ACTIVE);
            }
            boolean details = ShoalTileActions.hasDetails(tile);
            info.addAction(new AccessibilityNodeInfo.AccessibilityAction(
                    AccessibilityNodeInfo.ACTION_LONG_CLICK,
                    !wide && details
                            ? string("accessibility_long_click_tile_details", "Open more details")
                            : string("accessibility_long_click_tile", "Open settings")));
            if (wide && details) {
                info.addAction(new AccessibilityNodeInfo.AccessibilityAction(A11Y_ACTION_DETAILS,
                        string("accessibility_long_click_tile_details", "Open more details")));
            }
        } catch (Throwable t) {
            Log.w(ShoalQs.TAG, "accessibility info", t);
        }
    }

    @Override
    public boolean performAccessibilityAction(int action, Bundle arguments) {
        if (released) return false;
        if (action == A11Y_ACTION_DETAILS) {
            try {
                // Recheck the advertised action in case the tile changed since the node was read.
                return wide && ShoalTileActions.hasDetails(tile) && ShoalTileActions.openDetails(this, tile, true);
            } catch (Throwable t) {
                Log.e(ShoalQs.TAG, "accessibility details", t);
                return false;
            }
        }
        return super.performAccessibilityAction(action, arguments);
    }

    /** A SystemUI string by name (the patch ships no resources), with an English fallback. */
    private CharSequence string(String name, String fallback) {
        try {
            int id = getResources().getIdentifier(name, "string", getContext().getPackageName());
            if (id != 0) return getResources().getString(id);
        } catch (Throwable ignored) {
        }
        return fallback;
    }

    // --- LaunchableView (as LaunchableViewDelegate) ----------------------------------------------------------------

    @Override
    public void setShouldBlockVisibilityChanges(boolean block) {
        if (block == blockVisibility) return;
        blockVisibility = block;
        if (block) {
            lastVisibility = getVisibility();
        } else {
            super.setVisibility(lastVisibility);
        }
    }

    @Override
    public void setVisibility(int visibility) {
        if (blockVisibility) {
            lastVisibility = visibility;
            return;
        }
        super.setVisibility(visibility);
    }
}
