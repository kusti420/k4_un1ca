package com.android.systemui.samsung.quicksetting.shoal;

import android.content.Context;
import android.content.res.Configuration;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.RectF;
import android.graphics.drawable.GradientDrawable;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.text.Layout;
import android.text.TextPaint;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.HapticFeedbackConstants;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewConfiguration;
import android.view.ViewGroup;
import android.view.accessibility.AccessibilityNodeInfo;
import android.widget.LinearLayout;
import android.widget.Switch;
import android.widget.TextView;

/**
 * The rows of IchthysOS's slider dialogs (IchthysSliderDialog.kt) as plain Views, in the panel's palette
 * (ShoalTheme): {@link Segmented} (IchthysSegmentedControl :501-546), {@link PillSlider} (IchthysPillSlider
 * :255-494), a switch row (IchthysSwitchRow) and a link row. Main thread.
 */
final class ShoalDialogKit {
    private ShoalDialogKit() {}

    static float dp(Context c, float v) {
        return v * c.getResources().getDisplayMetrics().density;
    }

    static ShoalTheme theme(Context c) {
        ShoalTheme t = new ShoalTheme();
        try {
            t.load(c);
        } catch (Throwable ignored) {
        }
        return t;
    }

    static TextView text(Context c, CharSequence s, float sp, int color, boolean medium) {
        TextView t = new TextView(c);
        t.setText(s);
        t.setTextSize(TypedValue.COMPLEX_UNIT_SP, sp);
        t.setTextColor(color);
        t.setTypeface(ShoalTheme.text(medium ? 500 : 400));
        return t;
    }

    /** A SystemUI string by name, else the fallback. */
    static CharSequence str(Context c, String name, String fallback) {
        try {
            int id = c.getResources().getIdentifier(name, "string", c.getPackageName());
            if (id != 0) return c.getString(id);
            id = c.getResources().getIdentifier(name, "string", "android");
            if (id != 0) return c.getString(id);
        } catch (Throwable ignored) {
        }
        return fallback;
    }

    // --- segmented control -------------------------------------------------------------------------------------------

    /** Single choice, 48 dp minimum per option, hairline outline, the selected cell filled with the accent (Role.RadioButton cells). */
    static final class Segmented extends LinearLayout {
        interface OnSelect {
            void select(int index);
        }

        private final TextView[] cells;
        private int widest;
        private final ShoalTheme t;
        private int selected = -1;
        OnSelect onSelect;

        Segmented(Context c, ShoalTheme t, CharSequence... labels) {
            super(c);
            this.t = t;
            setOrientation(HORIZONTAL);
            GradientDrawable ground = new GradientDrawable();
            ground.setCornerRadius(dp(c, 12f));
            ground.setStroke(Math.max(1, Math.round(dp(c, 1f))), t.hairline);
            setBackground(ground);
            setClipToOutline(true);
            cells = new TextView[labels.length];
            for (int i = 0; i < labels.length; i++) {
                TextView cell = text(c, labels[i], 13f, t.text, true);
                cell.setGravity(Gravity.CENTER);
                cell.setMinHeight(Math.round(dp(c, 48f)));
                int pad = Math.round(dp(c, 6f));
                cell.setPadding(pad, 0, pad, 0);
                // Reserve the selected weight too, so selecting a mode cannot change the arrangement.
                TextPaint paint = new TextPaint(cell.getPaint());
                float width = Layout.getDesiredWidth(cell.getText(), paint);
                paint.setTypeface(ShoalTheme.text(600));
                width = Math.max(width, Layout.getDesiredWidth(cell.getText(), paint));
                widest = Math.max(widest, (int) Math.ceil(width) + 2 * pad);
                final int index = i;
                cell.setOnClickListener(v -> {
                    if (index == selected) return;
                    if (onSelect != null) onSelect.select(index);
                });
                cell.setAccessibilityDelegate(new AccessibilityDelegate() {
                    @Override
                    public void onInitializeAccessibilityNodeInfo(View host, AccessibilityNodeInfo info) {
                        super.onInitializeAccessibilityNodeInfo(host, info);
                        info.setClassName("android.widget.RadioButton");
                        info.setCheckable(true);
                        info.setChecked(index == selected);
                    }
                });
                cells[i] = cell;
                addView(cell, new LayoutParams(0, LayoutParams.MATCH_PARENT, 1f));
            }
        }

        @Override
        protected void onMeasure(int widthSpec, int heightSpec) {
            int room = MeasureSpec.getSize(widthSpec) - getPaddingLeft() - getPaddingRight();
            boolean stack = MeasureSpec.getMode(widthSpec) != MeasureSpec.UNSPECIFIED
                    && room < cells.length * widest;
            int orientation = stack ? VERTICAL : HORIZONTAL;
            if (getOrientation() != orientation) {
                setOrientation(orientation);
                for (TextView cell : cells) {
                    LayoutParams lp = (LayoutParams) cell.getLayoutParams();
                    lp.width = stack ? LayoutParams.MATCH_PARENT : 0;
                    lp.height = stack ? LayoutParams.WRAP_CONTENT : LayoutParams.MATCH_PARENT;
                    lp.weight = stack ? 0f : 1f;
                }
            }
            super.onMeasure(widthSpec, heightSpec);
        }

        void setSelected(int index) {
            selected = index;
            for (int i = 0; i < cells.length; i++) {
                boolean on = i == index;
                cells[i].setBackgroundColor(on ? t.accent : 0);
                cells[i].setTextColor(on ? t.onAccentToken : t.text);
                cells[i].setTypeface(ShoalTheme.text(on ? 600 : 500));
            }
        }
    }

    // --- pill slider ---------------------------------------------------------------------------------------------------

    /**
     * Label + value row over a 56 dp pill track with the fill and a 4 dp thumb bar inside (inset 7 dp, the value range
     * 16 dp in from the ends); taps and horizontal drags set the value in steps, with a SEGMENT_FREQUENT_TICK haptic
     * per step (thinned to at most 40 over the range, ShoalSteps.tick). Optional captions under the ends.
     */
    static final class PillSlider extends LinearLayout {
        interface Listener {
            /** Before the first change of a gesture (onDragStarted). */
            default void started() {}

            void changed(int value);

            /** At the end of a gesture or an accessibility set (onValueChangeFinished). */
            default void finished(int value) {}
        }

        interface Format {
            CharSequence of(int value);
        }

        private final ShoalTheme t;
        private final TextView valueText;
        private final Track track;
        private final int min, max, step;
        private final Format format;
        private final CharSequence label;
        private int value;
        private boolean enabledSlider = true;
        Listener listener;

        PillSlider(Context c, ShoalTheme t, CharSequence label, int min, int max, int step, Format format,
                CharSequence startCaption, CharSequence endCaption) {
            super(c);
            this.t = t;
            this.min = min;
            this.max = Math.max(max, min + 1);
            this.step = Math.max(step, 1);
            this.format = format;
            this.label = label;
            setOrientation(VERTICAL);
            LinearLayout row = new LinearLayout(c);
            row.setOrientation(HORIZONTAL);
            row.setGravity(Gravity.CENTER_VERTICAL);
            int h = Math.round(dp(c, 4f));
            row.setPadding(h, 0, h, 0);
            TextView name = text(c, label, 14f, t.text, true);
            row.addView(name, new LayoutParams(0, LayoutParams.WRAP_CONTENT, 1f));
            valueText = text(c, "", 13f, t.muted, false);
            valueText.setTypeface(ShoalTheme.mono(400));
            LayoutParams vlp = new LayoutParams(LayoutParams.WRAP_CONTENT, LayoutParams.WRAP_CONTENT);
            vlp.setMarginStart(Math.round(dp(c, 8f)));
            row.addView(valueText, vlp);
            addView(row);
            track = new Track(c);
            LayoutParams tlp = new LayoutParams(LayoutParams.MATCH_PARENT, Math.round(dp(c, 56f)));
            tlp.topMargin = Math.round(dp(c, 10f));
            addView(track, tlp);
            if (startCaption != null || endCaption != null) {
                LinearLayout caps = new LinearLayout(c);
                caps.setOrientation(HORIZONTAL);
                caps.setPadding(h, 0, h, 0);
                TextView s = text(c, startCaption != null ? startCaption : "", 12f, t.muted, false);
                s.setPaddingRelative(0, 0, h, 0);
                caps.addView(s, new LayoutParams(0, LayoutParams.WRAP_CONTENT, 1f));
                TextView e = text(c, endCaption != null ? endCaption : "", 12f, t.muted, false);
                e.setPaddingRelative(h, 0, 0, 0);
                e.setGravity(Gravity.END);
                caps.addView(e, new LayoutParams(0, LayoutParams.WRAP_CONTENT, 1f));
                LayoutParams clp = new LayoutParams(LayoutParams.MATCH_PARENT, LayoutParams.WRAP_CONTENT);
                clp.topMargin = Math.round(dp(c, 10f));
                addView(caps, clp);
            }
            setValue(min);
        }

        int value() {
            return value;
        }

        /** From the outside (a store change); ignored while the user drags. */
        void setValue(int v) {
            if (track.dragging) return;
            value = Math.max(min, Math.min(v, max));
            show();
        }

        void setSliderEnabled(boolean on) {
            enabledSlider = on;
            track.setAlpha(on ? 1f : 0.5f);
        }

        private void show() {
            valueText.setText(format.of(value));
            // on the view, not only in the node: the change is then told to TalkBack
            track.setStateDescription(format.of(value));
            track.invalidate();
        }

        private void update(int v, View from) {
            int nv = ShoalSteps.quantize(v, min, max, step);
            int old = value;
            if (nv == old) return;
            value = nv;
            if (ShoalSteps.tick(old, nv, min, max, step)) {
                try {
                    from.performHapticFeedback(HapticFeedbackConstants.SEGMENT_FREQUENT_TICK);
                } catch (Throwable ignored) {
                }
            }
            show();
            if (listener != null) listener.changed(nv);
        }

        private final class Track extends View {
            private final Paint paint = new Paint(Paint.ANTI_ALIAS_FLAG);
            private final RectF r = new RectF();
            private final float pad, thumbW, inset, hairline;
            private final int slop;
            private float downX, downY;
            private boolean dragging, moved, scrolling;

            Track(Context c) {
                super(c);
                pad = dp(c, 16f);
                thumbW = dp(c, 4f);
                inset = dp(c, 7f);
                hairline = Math.max(1f, dp(c, 1f));
                slop = ViewConfiguration.get(c).getScaledTouchSlop();
                setFocusable(true);
                setContentDescription(label);
            }

            private boolean rtl() {
                return getLayoutDirection() == LAYOUT_DIRECTION_RTL;
            }

            @Override
            protected void onDraw(Canvas canvas) {
                float w = getWidth(), h = getHeight();
                float frac = (value - min) / (float) (max - min);
                float x = ShoalTrack.xOf(frac, w, pad, rtl());
                float radius = h / 2f;
                paint.setStyle(Paint.Style.FILL);
                paint.setColor(t.track);
                r.set(0, 0, w, h);
                canvas.drawRoundRect(r, radius, radius, paint);
                canvas.save();
                android.graphics.Path clip = new android.graphics.Path();
                clip.addRoundRect(r, radius, radius, android.graphics.Path.Direction.CW);
                canvas.clipPath(clip);
                float left = rtl() ? x : 0f, right = rtl() ? w : x;
                if (right > left) {
                    paint.setColor(t.accentFill);
                    canvas.drawRect(left, 0, right, h, paint);
                }
                canvas.restore();
                paint.setColor(t.accent);
                r.set(x - thumbW / 2f, inset, x + thumbW / 2f, h - inset);
                canvas.drawRoundRect(r, thumbW / 2f, thumbW / 2f, paint);
                paint.setStyle(Paint.Style.STROKE);
                paint.setStrokeWidth(hairline);
                paint.setColor(t.hairline);
                r.set(hairline / 2f, hairline / 2f, w - hairline / 2f, h - hairline / 2f);
                canvas.drawRoundRect(r, radius - hairline / 2f, radius - hairline / 2f, paint);
            }

            @Override
            public boolean onTouchEvent(MotionEvent e) {
                if (!enabledSlider) return false;
                switch (e.getActionMasked()) {
                    case MotionEvent.ACTION_DOWN:
                        downX = e.getX();
                        downY = e.getY();
                        moved = scrolling = false;
                        getParent().requestDisallowInterceptTouchEvent(true);
                        return true;
                    case MotionEvent.ACTION_MOVE:
                        if (scrolling) return true;
                        float dx = Math.abs(e.getX() - downX);
                        float dy = Math.abs(e.getY() - downY);
                        // Let a vertical swipe scroll the dialog without previewing or changing the level.
                        if (!moved && dy > slop && dy > dx) {
                            scrolling = true;
                            getParent().requestDisallowInterceptTouchEvent(false);
                            return true;
                        }
                        if (!moved && dx > slop) {
                            moved = dragging = true;
                            if (listener != null) listener.started();
                        }
                        if (moved) update(valueAtX(e.getX()), this);
                        return true;
                    case MotionEvent.ACTION_UP:
                        if (scrolling || (!moved && Math.abs(e.getY() - downY) > slop)) return true;
                        if (!moved) {
                            if (listener != null) listener.started();
                            update(valueAtX(e.getX()), this);
                        }
                        dragging = false;
                        if (listener != null) listener.finished(value);
                        return true;
                    case MotionEvent.ACTION_CANCEL:
                        if (moved && listener != null) listener.finished(value);
                        dragging = false;
                        return true;
                    default:
                        return true;
                }
            }

            private int valueAtX(float x) {
                return ShoalSteps.valueAt(x, getWidth(), pad, rtl(), min, max);
            }

            @Override
            public void onInitializeAccessibilityNodeInfo(AccessibilityNodeInfo info) {
                super.onInitializeAccessibilityNodeInfo(info);
                info.setClassName("android.widget.SeekBar");
                info.setStateDescription(format.of(value));
                info.setRangeInfo(AccessibilityNodeInfo.RangeInfo.obtain(
                        AccessibilityNodeInfo.RangeInfo.RANGE_TYPE_INT, min, max, value));
                if (enabledSlider) {
                    info.addAction(AccessibilityNodeInfo.AccessibilityAction.ACTION_SET_PROGRESS);
                    info.addAction(AccessibilityNodeInfo.AccessibilityAction.ACTION_SCROLL_FORWARD);
                    info.addAction(AccessibilityNodeInfo.AccessibilityAction.ACTION_SCROLL_BACKWARD);
                }
            }

            @Override
            public boolean performAccessibilityAction(int action, Bundle args) {
                if (!enabledSlider) return super.performAccessibilityAction(action, args);
                int target;
                if (action == android.R.id.accessibilityActionSetProgress && args != null) {
                    target = Math.round(args.getFloat(AccessibilityNodeInfo.ACTION_ARGUMENT_PROGRESS_VALUE, value));
                } else if (action == AccessibilityNodeInfo.ACTION_SCROLL_FORWARD) {
                    target = value + step;
                } else if (action == AccessibilityNodeInfo.ACTION_SCROLL_BACKWARD) {
                    target = value - step;
                } else {
                    return super.performAccessibilityAction(action, args);
                }
                if (listener != null) listener.started();
                update(target, this);
                if (listener != null) listener.finished(value);
                return true;
            }
        }
    }

    // --- rows ----------------------------------------------------------------------------------------------------------

    /** Label (+ summary) and a switch; the whole row toggles. */
    static Switch switchRow(LinearLayout parent, ShoalTheme t, CharSequence label, boolean checked,
            android.widget.CompoundButton.OnCheckedChangeListener l) {
        Context c = parent.getContext();
        LinearLayout row = new LinearLayout(c);
        row.setOrientation(LinearLayout.HORIZONTAL);
        row.setGravity(Gravity.CENTER_VERTICAL);
        row.setMinimumHeight(Math.round(dp(c, 48f)));
        int h = Math.round(dp(c, 4f));
        row.setPadding(h, 0, h, 0);
        TextView name = text(c, label, 15f, t.text, true);
        row.addView(name, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
        Switch sw = new Switch(c);
        sw.setChecked(checked);
        sw.setOnCheckedChangeListener(l);
        row.addView(sw);
        row.setOnClickListener(v -> sw.toggle());
        parent.addView(row, new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT,
                ViewGroup.LayoutParams.WRAP_CONTENT));
        return sw;
    }

    /** The dialog theme's background, the card's where the theme names none. */
    private static int ground(Context c, ShoalTheme t) {
        TypedValue v = new TypedValue();
        if (c.getTheme().resolveAttribute(android.R.attr.colorBackgroundFloating, v, true)
                && v.type >= TypedValue.TYPE_FIRST_COLOR_INT && v.type <= TypedValue.TYPE_LAST_COLOR_INT) return v.data;
        return t.notesCard;
    }

    /** A text link (accent, 14 sp medium), e.g. "Schedule settings". */
    static TextView link(LinearLayout parent, ShoalTheme t, CharSequence label, View.OnClickListener l) {
        Context c = parent.getContext();
        // the panel's tile accent is a fill colour: as text on the dialog's ground it needs its readable tone
        // 4.6, so that 4.5 still holds where the window draws a surface tone one step off the theme attribute
        TextView v = text(c, label, 14f, ShoalColor.readable(t.accent, 4.6, ground(c, t), t.notesCard), true);
        v.setMinHeight(Math.round(dp(c, 48f)));
        v.setGravity(Gravity.CENTER_VERTICAL);
        int h = Math.round(dp(c, 4f));
        v.setPadding(h, 0, h, 0);
        v.setOnClickListener(l);
        v.setAccessibilityDelegate(new View.AccessibilityDelegate() {
            @Override
            public void onInitializeAccessibilityNodeInfo(View host, AccessibilityNodeInfo info) {
                super.onInitializeAccessibilityNodeInfo(host, info);
                info.setClassName("android.widget.Button");
            }
        });
        parent.addView(v, new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT,
                ViewGroup.LayoutParams.WRAP_CONTENT));
        return v;
    }

    /**
     * Runs {@code again} when the density, the text size or the language changes under an open dialog: its views
     * hold pixels, text sizes and strings of the old configuration. Posted, as a ViewGroup's children must not change
     * while it dispatches the configuration.
     */
    static void onScreenChange(LinearLayout parent, Runnable again) {
        parent.addView(new View(parent.getContext()) {
            private final Configuration shown = new Configuration(getResources().getConfiguration());

            @Override
            protected void onConfigurationChanged(Configuration now) {
                super.onConfigurationChanged(now);
                if (now.densityDpi == shown.densityDpi && now.fontScale == shown.fontScale
                        && now.getLocales().equals(shown.getLocales())) return;
                shown.setTo(now);
                new Handler(Looper.getMainLooper()).post(again);
            }
        }, new LinearLayout.LayoutParams(0, 0));
    }

    static void gap(LinearLayout parent, float dp) {
        View g = new View(parent.getContext());
        parent.addView(g, new LinearLayout.LayoutParams(1, Math.round(dp(parent.getContext(), dp))));
    }
}
