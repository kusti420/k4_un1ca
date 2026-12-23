package com.android.systemui.volume.oneui;

import android.content.Context;
import android.content.res.Configuration;
import android.content.res.Resources;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.PorterDuff;
import android.graphics.PorterDuffColorFilter;
import android.graphics.RectF;
import android.graphics.Typeface;
import android.graphics.drawable.Drawable;
import android.os.Bundle;
import android.util.PathParser;
import android.util.TypedValue;
import android.view.HapticFeedbackConstants;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewConfiguration;
import android.view.accessibility.AccessibilityNodeInfo;

/**
 * Port of IchthysOS sliders/ui/OneUiVolumeSlider.kt: the "One UI" style volume slider (volume_panel_style = 1), an
 * original re-implementation of the One UI 6 (A52s A528BXXU5FWK4) volume pill. The Compose tree
 *   Box(fillMaxSize) { Box(alpha, clip(pill), background(expanded track), border(stroke), gestures, semantics) {
 *       fill (bottom-anchored, fillMaxHeight(animatedFraction)); "more" glyph (collapsed); step number; stream icon } }
 * becomes this one View (the inner Box; the outer one only carries the binder's onTouchEvent modifier). Drawing follows
 * Compose's order: clip, background, content (fill, dots, number, icon), then the border on top (BorderModifierNode
 * draws after drawContent). Sizes convert as Compose does: Dp.roundToPx() = round(dp x density), the border width
 * ceil(dp x density), sp through TypedValue (the same FontScaleConverter). Gestures follow Compose's detectors:
 * the squish holds while any pointer is down; detectTapGestures fires on an up inside the bounds when no drag consumed
 * the pointer; detectDragGestures starts past the touch slop with the post-slop offset as the first delta.
 *
 * - a 36 x 210 dp pill. The host View supplies the size, the cross-window blur, the black a30 foreground and the
 *   12 dp elevation (VolumeDialogSlidersViewBinder.applyOneUiPill); this draws the 1 dp #0dffffff track stroke, the
 *   fill and the glyphs,
 * - the fill is a flat-topped, bottom-anchored cut of the pill, fixed colours #f2ffffff (light) / #40fafafa (dark),
 * - stream icon inside the bottom of the pill and the "more" (expand) glyph inside the top, #252525 / #fafafa,
 * - relative drag (a tap never changes the level), tap the icon to mute/unmute, horizontal swipe of 30 dp dismisses
 *   (toward the edge) or expands (toward the centre),
 * - "squish": the pill scales to 1.07 while touched and pulses to 0.95 on key-driven changes; programmatic level
 *   changes spring (stiffness 450, damping 1).
 */
final class OneUiVolumeSlider extends View {
    interface Callbacks {
        void onValueChanged(float value);

        void onValueChangeFinished(float value);

        void onDragStarted();

        void onDragFinished();

        void onExpandClicked();

        void onSwipeDismiss();

        /** The binder's modifier.pointerInput { viewModel.onTouchEvent(awaitPointerEvent()) } (Press/Move/Release). */
        void onTouch(int type, float x, float y);
    }

    /** OneUiVolumeSpecs: One UI 6 volume pill values. Colours are fixed, never Monet. */
    static final class Specs {
        static final class Palette {
            final int fill;
            final int glyph;
            final int trackStrokeColor;
            final int expandedTrack;
            final int expandedStrokeColor;

            Palette(int fill, int glyph, int trackStrokeColor, int expandedTrack, int expandedStrokeColor) {
                this.fill = fill;
                this.glyph = glyph;
                this.trackStrokeColor = trackStrokeColor;
                this.expandedTrack = expandedTrack;
                this.expandedStrokeColor = expandedStrokeColor;
            }
        }

        static final Palette LIGHT = new Palette(0xF2FFFFFF, 0xFF252525, 0x0DFFFFFF, 0x14000000, 0x4DCCCCCC);
        static final Palette DARK = new Palette(0x40FAFAFA, 0xFFFAFAFA, 0x0DFFFFFF, 0x40000000, 0x2ECCCCCC);

        /** Pill track: 36 x 210 dp, fully rounded. */
        static final float TRACK_WIDTH = 36f;
        static final float TRACK_HEIGHT = 210f;
        static final float ELEVATION = 12f;
        static final float TRACK_STROKE = 1f;
        static final float EXPANDED_STROKE = 0.75f;
        /** Glyph boxes are 36 dp with 4 dp padding: a 28 dp glyph, 4 dp in from the pill ends. */
        static final float GLYPH_SIZE = 28f;
        static final float GLYPH_INSET = 4f;
        static final float AFFORDANCE_BOX = 36f;
        static final float DOT_SIZE = 3.5f;
        static final float DOT_SPACING = 3f;
        static final float SWIPE_DISTANCE = 30f;
        static final float DISABLED_ALPHA = 0.7f;
        /** VolumeSliderDimensions.OneUi.iconSize */
        static final float ICON_SIZE = 28f;
        /** OneUiStepNumber: 13.sp, FontWeight.SemiBold */
        static final float NUMBER_SIZE_SP = 13f;
    }

    static final int TOUCH_START = VolumeDialogOverscrollViewModel.TOUCH_START;
    static final int TOUCH_MOVE = VolumeDialogOverscrollViewModel.TOUCH_MOVE;
    static final int TOUCH_END = VolumeDialogOverscrollViewModel.TOUCH_END;

    // parameters (set by VolumeDialogSliderViewBinder)
    private Callbacks callbacks;
    private VolumeDialogSliderStateModel state;
    private boolean expanded;
    private boolean panelOnLeft;
    private View host = this;

    // animation state
    private final Springs.ComposeAnimatable fill;
    private final Springs.ComposeAnimatable squish;
    private boolean dragging;
    private boolean touched;
    private float lastSeenValue = Float.NaN;
    private float restoreValue = Float.NaN;
    /** The key-pulse LaunchedEffect: 0 none, 1 animating to 0.95, 2 in delay(100), 3 animating back to 1. */
    private int pulsePhase;
    private boolean squishOwnedByPulse;
    private final Runnable pulseReturn = () -> OneUiVolume.safe(() -> {
        if (pulsePhase != 2) return;
        pulsePhase = 3;
        squishOwnedByPulse = true;
        OneUiVolumeSlider.this.squish.animateTo(1f, 1f, 450f, () -> pulsePhase = 0);
    });

    // drawing
    private final Paint fillPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint strokePaint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint glyphPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint textPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint.FontMetricsInt stepMetrics = new Paint.FontMetricsInt();
    private String stepText;
    private int textStep;
    private java.util.Locale textLocale;
    private final Path clip = new Path();
    private final RectF rect = new RectF();
    private Path[][] glyphPaths;
    private Drawable zenIcon;
    private boolean zenIconLoaded;

    OneUiVolumeSlider(Context context) {
        super(context);
        fill = new Springs.ComposeAnimatable(0f, v -> invalidate());
        squish = new Springs.ComposeAnimatable(1f, v -> {
            host.setScaleX(v);
            host.setScaleY(v);
        });
        setImportantForAccessibility(IMPORTANT_FOR_ACCESSIBILITY_YES);
        textPaint.setTypeface(numberTypeface());
    }

    // ---------------------------------------------------------------------------------------------- binding

    void setCallbacks(Callbacks c) {
        callbacks = c;
    }

    private void beginLevelDrag(Gesture g) {
        dragging = true;
        g.hapticUser = VolumeUserSettings.hapticUser(getContext().getContentResolver());
        callbacks.onDragStarted();
    }

    void setPanelOnLeft(boolean onLeft) {
        panelOnLeft = onLeft;
    }

    /**
     * findSquishHost: the main slider container (it owns the pill's blur, tint and shadow, so they scale together);
     * floating rows have no such ancestor and scale the slider itself (their ComposeView).
     */
    void setSquishHost(View squishHost) {
        host = squishHost == null ? this : squishHost;
    }

    void setExpanded(boolean e) {
        // Expansion availability can change while the slider remains collapsed.
        expanded = e;
        invalidate();
    }

    /** A new composition (new slider component): all remembered state starts over. */
    void reset() {
        fill.stop();
        squish.snapTo(1f);
        removeCallbacks(pulseReturn);
        pulsePhase = 0;
        dragging = false;
        touched = false;
        state = null;
        lastSeenValue = Float.NaN;
        restoreValue = Float.NaN;
        gesture = null;
    }

    void setState(VolumeDialogSliderStateModel s) {
        VolumeDialogSliderStateModel old = state;
        state = s;
        float target = OneUiSliderMath.fraction(s.value, s.rangeStart, s.rangeEnd);
        if (old == null) {
            // first composition: animateFloatAsState starts at its target, the remembered values at the state
            fill.snapTo(target);
            lastSeenValue = s.value;
            // With no remembered level, unmute to the first audible step instead of maximum.
            restoreValue = s.rangeStart;
        } else {
            if (old.routeGeneration != s.routeGeneration && gesture != null) cancelGesture();
            if (old.routeGeneration != s.routeGeneration || !java.util.Objects.equals(old.label, s.label)) {
                restoreValue = s.rangeStart;
            }
            if (old.value != s.value) onValueEffect(s.value);
            // One UI sets the progress directly while dragging and springs it (stiffness 450, damping 1) for every
            // other change (keys, other apps, mute).
            if (OneUiSliderMath.fraction(old.value, old.rangeStart, old.rangeEnd) != target
                    || (fill.isRunning() && dragging)) {
                if (dragging) {
                    fill.snapTo(target);
                } else {
                    fill.animateTo(target, 1f, 450f, null);
                }
            }
        }
        setAlpha(s.isDisabled ? Specs.DISABLED_ALPHA : 1f);
        if (s.isDisabled && gesture != null) cancelGesture();
        setContentDescription(s.label);
        String hint = stateHint(s);
        int hintId = hint == null ? 0
                : getResources().getIdentifier(hint, "string", getContext().getPackageName());
        setStateDescription(hintId == 0 ? null : getResources().getString(hintId));
        invalidate();
    }

    /** SystemUI's word for what a bare level does not say to TalkBack: vibrate, or muted. Null = the level. */
    static String stateHint(VolumeDialogSliderStateModel s) {
        if (s.icon == VolumeDialogSliderIconProvider.IC_VOLUME_RINGER_VIBRATE) return "volume_panel_hint_vibrate";
        return s.value <= 0f ? "volume_panel_hint_muted" : null;
    }

    /** LaunchedEffect(state.value): the 0.95 key pulse on an external change while collapsed. */
    private void onValueEffect(float value) {
        // the effect restarts: its previous run is cancelled
        removeCallbacks(pulseReturn);
        if (pulsePhase == 1 || pulsePhase == 3) {
            if (squishOwnedByPulse) squish.stop();
        }
        pulsePhase = 0;
        boolean changedExternally = !dragging && !touched && value != lastSeenValue;
        lastSeenValue = value;
        if (changedExternally && !expanded) {
            pulsePhase = 1;
            squishOwnedByPulse = true;
            squish.animateTo(0.95f, 1f, 500f, () -> {
                pulsePhase = 2;
                postDelayed(pulseReturn, 100);
            });
        }
    }

    /** LaunchedEffect(touched): 1.07 while touched (stiffness 300), back to 1 (stiffness 200). */
    private void setTouched(boolean t) {
        if (touched == t) return;
        touched = t;
        squishOwnedByPulse = false;
        if (pulsePhase == 1 || pulsePhase == 3) pulsePhase = 0;   // the pulse's animateTo is interrupted
        squish.animateTo(t ? 1.07f : 1f, 1f, t ? 300f : 200f, null);
    }

    @Override
    protected void onDetachedFromWindow() {
        super.onDetachedFromWindow();
        fill.stop();
        squish.stop();
        removeCallbacks(pulseReturn);
    }

    // ---------------------------------------------------------------------------------------------- units

    private float density() {
        return getResources().getDisplayMetrics().density;
    }

    /** Dp.roundToPx() */
    private int px(float dp) {
        return Math.round(dp * density());
    }

    /** Dp.toPx() */
    private float pxF(float dp) {
        return dp * density();
    }

    private boolean night() {
        return (getResources().getConfiguration().uiMode & Configuration.UI_MODE_NIGHT_MASK)
                == Configuration.UI_MODE_NIGHT_YES;
    }

    /**
     * The step number's face: MaterialTheme bodyLarge (PlatformTheme: FontFamily(DeviceFontFamilyName(
     * config_bodyFontFamily) Medium + Regular)) at FontWeight.SemiBold: Compose matches the Medium font and
     * synthesizes the weight (Typeface.create(typeface, 600, false)).
     */
    private static Typeface numberTypeface() {
        String family = "sans-serif";
        try {
            Resources sys = Resources.getSystem();
            int id = sys.getIdentifier("config_bodyFontFamily", "string", "android");
            if (id != 0) {
                String name = sys.getString(id);
                if (name != null && !name.isEmpty()) family = name;
            }
        } catch (RuntimeException ignored) {
        }
        Typeface base = Typeface.create(family, Typeface.NORMAL);
        Typeface medium = Typeface.create(base, 500, false);
        return Typeface.create(medium, 600, false);
    }

    // ---------------------------------------------------------------------------------------------- drawing

    @Override
    protected void onSizeChanged(int w, int h, int oldw, int oldh) {
        super.onSizeChanged(w, h, oldw, oldh);
        clip.rewind();
        float radius = Math.min(w, h) / 2f;
        clip.addRoundRect(0, 0, w, h, radius, radius, Path.Direction.CW);
    }

    @Override
    protected void onDraw(Canvas canvas) {
        OneUiVolume.safe(() -> drawPill(canvas));
    }

    private void drawPill(Canvas canvas) {
        VolumeDialogSliderStateModel s = state;
        if (s == null) return;   // collectAsStateWithLifecycle(null) ?: return
        int w = getWidth();
        int h = getHeight();
        if (w <= 0 || h <= 0) return;
        Specs.Palette colors = night() ? Specs.DARK : Specs.LIGHT;
        float radius = Math.min(w, h) / 2f;   // RoundedCornerShape(percent = 50)

        int save = canvas.save();
        canvas.clipPath(clip);

        // .background(if (expanded) colors.expandedTrack else Color.Transparent)
        if (expanded) {
            fillPaint.setColor(colors.expandedTrack);
            canvas.drawRect(0, 0, w, h, fillPaint);
        }

        // The fill: a flat-topped, bottom-anchored cut of the pill (the parent clip keeps the rounded bottom).
        int fillHeight = Math.round(h * OneUiSliderMath.coerceIn(fill.value(), 0f, 1f));
        if (fillHeight > 0) {
            fillPaint.setColor(colors.fill);
            canvas.drawRect(0, h - fillHeight, w, h, fillPaint);
        }

        if (!expanded && OneUiExpandState.canExpand()) drawMoreGlyph(canvas, w, colors.glyph);
        // IchthysOS: the current volume step, under the "more" glyph (owner request; stock One UI 6 shows none).
        drawStepNumber(canvas, w, Math.round(s.value * 10), colors.glyph,
                expanded ? Specs.GLYPH_INSET : Specs.GLYPH_INSET + Specs.GLYPH_SIZE);
        drawBottomIcon(canvas, w, h, s.icon, colors.glyph);

        // .border(width, color, pillShape), drawn over the content
        float strokeWidth = Math.min((float) Math.ceil(pxF(expanded ? Specs.EXPANDED_STROKE : Specs.TRACK_STROKE)),
                (float) Math.ceil(Math.min(w, h) / 2f));
        float halfStroke = strokeWidth / 2f;
        strokePaint.setColor(expanded ? colors.expandedStrokeColor : colors.trackStrokeColor);
        if (strokeWidth * 2 > Math.min(w, h)) {
            strokePaint.setStyle(Paint.Style.FILL);
            rect.set(0, 0, w, h);
            canvas.drawRoundRect(rect, radius, radius, strokePaint);
        } else if (radius < halfStroke) {
            strokePaint.setStyle(Paint.Style.FILL);
            int inner = canvas.save();
            canvas.clipOutRect(strokeWidth, strokeWidth, w - strokeWidth, h - strokeWidth);
            rect.set(0, 0, w, h);
            canvas.drawRoundRect(rect, radius, radius, strokePaint);
            canvas.restoreToCount(inner);
        } else {
            strokePaint.setStyle(Paint.Style.STROKE);
            strokePaint.setStrokeWidth(strokeWidth);
            rect.set(halfStroke, halfStroke, w - halfStroke, h - halfStroke);
            float r = Math.max(0f, radius - halfStroke);
            canvas.drawRoundRect(rect, r, r, strokePaint);
        }
        canvas.restoreToCount(save);
    }

    /** The "more" (expand) glyph inside the top of the pill: 3 dots in a 28 dp box 4 dp below the pill top. */
    private void drawMoreGlyph(Canvas canvas, int w, int color) {
        int box = px(Specs.GLYPH_SIZE);
        int boxX = Math.round((w - box) / 2f);
        int boxY = px(Specs.GLYPH_INSET);
        int dot = px(Specs.DOT_SIZE);
        int gap = px(Specs.DOT_SPACING);   // Arrangement.spacedBy
        int rowW = dot * 3 + gap * 2;
        int rowX = boxX + Math.round((box - rowW) / 2f);
        int rowY = boxY + Math.round((box - dot) / 2f);
        glyphPaint.setStyle(Paint.Style.FILL);
        glyphPaint.setColor(color);
        for (int i = 0; i < 3; i++) {
            float cx = rowX + i * (dot + gap) + dot / 2f;
            canvas.drawCircle(cx, rowY + dot / 2f, dot / 2f, glyphPaint);
        }
    }

    /** IchthysOS: the numeric volume step, centred near the top of the pill (Text, align TopCenter, padding top). */
    private void drawStepNumber(Canvas canvas, int w, int step, int color, float topInsetDp) {
        java.util.Locale locale = getResources().getConfiguration().getLocales().get(0);
        if (stepText == null || textStep != step || !locale.equals(textLocale)) {
            stepText = OneUiSliderMath.stepLabel(step, locale);
            textStep = step;
            textLocale = locale;
        }
        String text = stepText;
        textPaint.setColor(color);
        textPaint.setTextSize(TypedValue.applyDimension(TypedValue.COMPLEX_UNIT_SP, Specs.NUMBER_SIZE_SP,
                getResources().getDisplayMetrics()));
        float width = textPaint.measureText(text);
        if (width > w * 0.9f) textPaint.setTextSize(textPaint.getTextSize() * w * 0.9f / width);
        textPaint.getFontMetricsInt(stepMetrics);
        int textWidth = (int) Math.ceil(textPaint.measureText(text));
        int x = Math.round((w - textWidth) / 2f);
        int top = px(topInsetDp);
        canvas.drawText(text, x, top - stepMetrics.ascent, textPaint);
    }

    /** The stream icon inside the bottom of the pill: a 28 dp glyph 4 dp above the pill bottom. */
    private void drawBottomIcon(Canvas canvas, int w, int h, int iconRes, int color) {
        int size = Math.min(w, px(Specs.ICON_SIZE));
        int x = Math.round((w - size) / 2f);
        int y = h - px(Specs.GLYPH_INSET) - size;
        // Custom Options: swap EVERY stock AOSP stream glyph for its One UI-family counterpart. Anything without an
        // original (a Zen mode's own icon) keeps the stock icon, tinted.
        int glyph = VolumeDialogSliderIconProvider.oneUiStreamIconRes(iconRes);
        if (glyph < 0) {
            Drawable d = zenIcon();
            if (d != null) {
                d.setBounds(x, y, x + size, y + size);
                d.setColorFilter(new PorterDuffColorFilter(color, PorterDuff.Mode.SRC_IN));
                d.draw(canvas);
                return;
            }
            glyph = OneUiVolumeGlyphs.SYSTEM;
        }
        drawGlyph(canvas, glyph, x, y, size, color);
    }

    private Drawable zenIcon() {
        if (!zenIconLoaded) {
            zenIconLoaded = true;
            Resources sys = Resources.getSystem();
            for (String name : new String[] {"ic_zen_mode_type_special_dnd", "ic_zen_24dp"}) {
                int id = sys.getIdentifier(name, "drawable", "android");
                if (id == 0) continue;
                try {
                    zenIcon = getContext().getDrawable(id).mutate();
                    break;
                } catch (RuntimeException ignored) {
                }
            }
        }
        return zenIcon;
    }

    private void drawGlyph(Canvas canvas, int glyph, int x, int y, int size, int color) {
        if (glyphPaths == null) {
            glyphPaths = new Path[OneUiVolumeGlyphs.COUNT][];
        }
        OneUiVolumeGlyphs.Op[] ops = OneUiVolumeGlyphs.GLYPHS[glyph];
        if (glyphPaths[glyph] == null) {
            Path[] paths = new Path[ops.length];
            for (int i = 0; i < ops.length; i++) paths[i] = PathParser.createPathFromPathData(ops[i].pathData);
            glyphPaths[glyph] = paths;
        }
        float scale = size / OneUiVolumeGlyphs.VIEWPORT;
        int save = canvas.save();
        canvas.translate(x, y);
        canvas.scale(scale, scale);
        glyphPaint.setColor(color);
        for (int i = 0; i < ops.length; i++) {
            OneUiVolumeGlyphs.Op op = ops[i];
            Path p = glyphPaths[glyph][i];
            if (op.fill) {
                glyphPaint.setStyle(Paint.Style.FILL);
                canvas.drawPath(p, glyphPaint);
            }
            if (op.stroke) {
                glyphPaint.setStyle(Paint.Style.STROKE);
                glyphPaint.setStrokeWidth(op.strokeWidth);
                glyphPaint.setStrokeCap(op.cap == 1 ? Paint.Cap.ROUND : op.cap == 2 ? Paint.Cap.SQUARE : Paint.Cap.BUTT);
                glyphPaint.setStrokeJoin(op.join == 1 ? Paint.Join.ROUND : op.join == 2 ? Paint.Join.BEVEL
                        : Paint.Join.MITER);
                glyphPaint.setStrokeMiter(4f);
                canvas.drawPath(p, glyphPaint);
            }
        }
        canvas.restoreToCount(save);
    }

    // ---------------------------------------------------------------------------------------------- gestures

    /** One gesture (awaitEachGesture of the three pointerInput detectors). */
    private static final class Gesture {
        int pointerId;
        float lastX;
        float lastY;
        // detectTapGestures
        boolean tapAlive = true;
        float upX;
        float upY;
        // detectDragGestures
        float slopX;
        float slopY;
        boolean dragStarted;
        int hapticUser = -1;
        float startValue;
        float latestValue;
        float totalX;
        float totalY;
        int mode;   // 0 undecided, 1 level drag, 2 horizontal swipe
        boolean swipeFired;
    }

    private Gesture gesture;

    @Override
    public boolean onTouchEvent(MotionEvent event) {
        OneUiVolume.safe(() -> handleTouch(event));
        return true;
    }

    private void handleTouch(MotionEvent event) {
        VolumeDialogSliderStateModel s = state;
        int action = event.getActionMasked();
        if (callbacks == null) {   // not bound (between two slider components)
            gesture = null;
            return;
        }
        // the binder's modifier (outer Box): every pointer event of the gesture
        if (callbacks != null) {
            int type = action == MotionEvent.ACTION_DOWN ? TOUCH_START
                    : action == MotionEvent.ACTION_UP || action == MotionEvent.ACTION_CANCEL ? TOUCH_END
                    : action == MotionEvent.ACTION_MOVE ? TOUCH_MOVE : -1;
            if (type >= 0) callbacks.onTouch(type, event.getX(0), event.getY(0));
        }
        // Expansion and dismissal stay usable even if this particular stream is blocked.
        if (s == null) {
            if (gesture != null && (action == MotionEvent.ACTION_UP || action == MotionEvent.ACTION_CANCEL)) {
                cancelGesture();
            }
            return;
        }
        switch (action) {
            case MotionEvent.ACTION_DOWN: {
                Gesture g = new Gesture();
                g.pointerId = event.getPointerId(0);
                g.lastX = event.getX();
                g.lastY = event.getY();
                gesture = g;
                setTouched(true);
                break;
            }
            case MotionEvent.ACTION_MOVE: {
                Gesture g = gesture;
                if (g == null) break;
                int index = event.findPointerIndex(g.pointerId);
                if (index < 0) break;
                float x = event.getX(index);
                float y = event.getY(index);
                float dx = x - g.lastX;
                float dy = y - g.lastY;
                g.lastX = x;
                g.lastY = y;
                if (!g.dragStarted) {
                    g.slopX += dx;
                    g.slopY += dy;
                    float distance = (float) Math.hypot(g.slopX, g.slopY);
                    float touchSlop = ViewConfiguration.get(getContext()).getScaledTouchSlop();
                    if (distance >= touchSlop) {
                        // TouchSlopDetector.calculatePostSlopOffset: total - total / |total| x slop
                        float overX = g.slopX - g.slopX / distance * touchSlop;
                        float overY = g.slopY - g.slopY / distance * touchSlop;
                        g.dragStarted = true;
                        g.tapAlive = false;   // the drag consumed the change
                        onDragStart(g);
                        onDrag(g, overX, overY);
                    } else if (x < 0 || x > getWidth() || y < 0 || y > getHeight()) {
                        g.tapAlive = false;   // waitForUpOrCancellation: out of bounds
                    }
                } else {
                    onDrag(g, dx, dy);
                }
                break;
            }
            case MotionEvent.ACTION_POINTER_UP: {
                Gesture g = gesture;
                if (g == null) break;
                int up = event.getActionIndex();
                if (event.getPointerId(up) == g.pointerId) {
                    // the gesture follows another pointer that is still down
                    int next = up == 0 ? 1 : 0;
                    g.pointerId = event.getPointerId(next);
                    g.lastX = event.getX(next);
                    g.lastY = event.getY(next);
                }
                break;
            }
            case MotionEvent.ACTION_UP: {
                Gesture g = gesture;
                gesture = null;
                if (g != null) {
                    float x = event.getX();
                    float y = event.getY();
                    if (g.dragStarted) {
                        onDragEnd(g);
                    } else if (g.tapAlive && x >= 0 && x <= getWidth() && y >= 0 && y <= getHeight()) {
                        onTap(y);
                    }
                }
                setTouched(false);
                break;
            }
            case MotionEvent.ACTION_CANCEL:
                cancelGesture();
                break;
            default:
                break;
        }
    }

    private void cancelGesture() {
        Gesture g = gesture;
        gesture = null;
        if (g != null && g.dragStarted) onDragCancel(g);
        setTouched(false);
    }

    /** detectTapGestures { offset -> ... } */
    private void onTap(float y) {
        float topAreaPx = pxF(Specs.AFFORDANCE_BOX);
        if (y <= topAreaPx) {
            // The "more" button only fires for a tap inside it.
            callbacks.onExpandClicked();
        } else if (!state.isDisabled && y >= getHeight() - topAreaPx) {
            toggleMute();
        }
        // A tap on the rest of the pill never changes the level.
    }

    /** Tap the stream icon to mute / restore, like One UI. */
    private void toggleMute() {
        VolumeDialogSliderStateModel s = state;
        float[] r = OneUiSliderMath.toggleMute(s.value, s.rangeStart, s.rangeEnd, restoreValue);
        restoreValue = r[0];
        callbacks.onValueChanged(r[1]);
        callbacks.onValueChangeFinished(r[1]);
    }

    private void onDragStart(Gesture g) {
        g.startValue = state.value;
        g.latestValue = state.value;
        g.totalX = 0f;
        g.totalY = 0f;
        g.mode = 0;
        g.swipeFired = false;
    }

    private void onDrag(Gesture g, float dragX, float dragY) {
        VolumeDialogSliderStateModel s = state;
        g.totalX += dragX;
        g.totalY += dragY;
        if (g.mode == 0) {
            g.mode = OneUiSliderMath.dragMode(g.totalX, g.totalY);
            if (g.mode == 1 && s.isDisabled) g.mode = -1;
            if (g.mode == 1) {
                beginLevelDrag(g);
            }
        }
        if (g.mode == 1) {
            // Relative drag: the finger moves the level by the distance travelled, measured along the pill, from
            // wherever it started.
            float value = OneUiSliderMath.dragValue(g.startValue, g.totalY, getHeight(), s.rangeStart, s.rangeEnd);
            if (value != g.latestValue) {
                g.latestValue = value;
                if (g.hapticUser >= 0 && g.hapticUser == VolumeUserSettings.current()) {
                    performHapticFeedback(HapticFeedbackConstants.CLOCK_TICK);
                }
                callbacks.onValueChanged(value);
            }
        } else if (g.mode == 2 && !g.swipeFired && Math.abs(g.totalX) > pxF(Specs.SWIPE_DISTANCE)) {
            g.swipeFired = true;
            if (OneUiSliderMath.towardEdge(g.totalX, panelOnLeft)) {
                callbacks.onSwipeDismiss();
            } else {
                callbacks.onExpandClicked();
            }
        }
    }

    private void onDragEnd(Gesture g) {
        if (g.mode == 1) {
            callbacks.onValueChangeFinished(g.latestValue);
            dragging = false;
            callbacks.onDragFinished();
        }
    }

    private void onDragCancel(Gesture g) {
        if (g.mode == 1) {
            dragging = false;
            callbacks.onDragFinished();
        }
    }

    // ---------------------------------------------------------------------------------------------- semantics

    @Override
    public void onInitializeAccessibilityNodeInfo(AccessibilityNodeInfo info) {
        super.onInitializeAccessibilityNodeInfo(info);
        VolumeDialogSliderStateModel s = state;
        if (s == null) return;
        info.setContentDescription(s.label);
        if (OneUiExpandState.canExpand()) {
            info.addAction(expanded ? AccessibilityNodeInfo.AccessibilityAction.ACTION_COLLAPSE
                    : AccessibilityNodeInfo.AccessibilityAction.ACTION_EXPAND);
        }
        if (s.isDisabled) {
            info.setEnabled(OneUiExpandState.canExpand());
            return;
        }
        info.setClassName("android.widget.SeekBar");
        if (s.rangeEnd > s.rangeStart) {
            String name = s.value > s.rangeStart ? "volume_panel_hint_mute" : "volume_panel_hint_unmute";
            int id = getResources().getIdentifier(name, "string", getContext().getPackageName());
            info.setClickable(true);
            info.addAction(new AccessibilityNodeInfo.AccessibilityAction(AccessibilityNodeInfo.ACTION_CLICK,
                    id == 0 ? null : getResources().getString(id, s.label)));
        }
        info.setRangeInfo(AccessibilityNodeInfo.RangeInfo.obtain(AccessibilityNodeInfo.RangeInfo.RANGE_TYPE_FLOAT,
                s.rangeStart, s.rangeEnd, s.value));
        if (s.value < Math.max(s.rangeEnd, s.rangeStart)) {
            info.addAction(AccessibilityNodeInfo.AccessibilityAction.ACTION_SCROLL_FORWARD);
        }
        if (s.value > Math.min(s.rangeStart, s.rangeEnd)) {
            info.addAction(AccessibilityNodeInfo.AccessibilityAction.ACTION_SCROLL_BACKWARD);
        }
        info.addAction(AccessibilityNodeInfo.AccessibilityAction.ACTION_SET_PROGRESS);
    }

    @Override
    public boolean performAccessibilityAction(int action, Bundle arguments) {
        // View owns accessibility focus even when policy blocks volume changes.
        if (action == AccessibilityNodeInfo.ACTION_ACCESSIBILITY_FOCUS
                || action == AccessibilityNodeInfo.ACTION_CLEAR_ACCESSIBILITY_FOCUS) {
            return super.performAccessibilityAction(action, arguments);
        }
        VolumeDialogSliderStateModel s = state;
        if (s != null && callbacks != null) {
            if (performPanelAction(s, expanded, action, callbacks::onExpandClicked, this::toggleMute)) return true;
            if (s.isDisabled) return false;
            if (action == android.R.id.accessibilityActionSetProgress) {
                if (arguments == null || !arguments.containsKey(AccessibilityNodeInfo.ACTION_ARGUMENT_PROGRESS_VALUE)) {
                    return false;
                }
                setProgress(arguments.getFloat(AccessibilityNodeInfo.ACTION_ARGUMENT_PROGRESS_VALUE));
                return true;
            }
            if (action == AccessibilityNodeInfo.ACTION_SCROLL_FORWARD
                    || action == AccessibilityNodeInfo.ACTION_SCROLL_BACKWARD) {
                setProgress(OneUiSliderMath.a11yScrollTarget(s.value, s.rangeStart, s.rangeEnd,
                        action == AccessibilityNodeInfo.ACTION_SCROLL_FORWARD));
                return true;
            }
        }
        return super.performAccessibilityAction(action, arguments);
    }

    static boolean performPanelAction(VolumeDialogSliderStateModel s, boolean expanded, int action,
            Runnable toggleExpansion, Runnable toggleMute) {
        if (OneUiExpandState.canExpand() && action == (expanded
                ? AccessibilityNodeInfo.ACTION_COLLAPSE : AccessibilityNodeInfo.ACTION_EXPAND)) {
            OneUiVolume.safe(toggleExpansion);
            return true;
        }
        if (!s.isDisabled && action == AccessibilityNodeInfo.ACTION_CLICK && s.rangeEnd > s.rangeStart) {
            OneUiVolume.safe(toggleMute);
            return true;
        }
        return false;
    }

    /** semantics { setProgress { target -> onValueChanged(target.coerceIn(min, max)); true } } */
    private void setProgress(float target) {
        VolumeDialogSliderStateModel s = state;
        OneUiVolume.safe(() -> callbacks.onValueChanged(OneUiSliderMath.coerceIn(target, s.rangeStart, s.rangeEnd)));
    }
}
