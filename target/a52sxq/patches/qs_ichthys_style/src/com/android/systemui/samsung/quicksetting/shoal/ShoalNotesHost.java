package com.android.systemui.samsung.quicksetting.shoal;

import android.animation.ValueAnimator;
import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.Rect;
import android.view.MotionEvent;
import android.view.VelocityTracker;
import android.view.View;
import android.view.ViewConfiguration;
import android.view.accessibility.AccessibilityNodeInfo;
import android.view.animation.DecelerateInterpolator;
import android.widget.FrameLayout;

/**
 * IchthysQsNotesPagerHost (IchthysNotesHost.kt) as a plain View: two pages, the notes page and the scrolling tile
 * content (the brightness block and the tile pager), so the header above and the media dock and footer below stay
 * put. Opens on the tiles every time; a swipe right from the first tile page shows the notes (left in RTL), a swipe the
 * other way goes back. A horizontal drag that starts on the brightness block never pages
 * (QuickSettingsContent.kt ichthysKeepsHorizontalDrags); the tile pager keeps its own swipes on its later pages.
 * {@link Indicator} is its page indicator: the pin for the notes page and one dot per tile page.
 */
final class ShoalNotesHost extends FrameLayout {
    interface Listener {
        /** 0 on the tiles, 1 on the notes page, in between while swiping (IchthysNotesPagerProgress). */
        void onNotesFraction(float fraction);
    }

    private static final long SNAP_MS = 300L;

    private final ShoalPanelView panel;
    private final View notes, tiles;
    private final int slop, minFling;
    private float fraction;
    private boolean dragging, decided, keepOff;
    private float downX, downY, startFraction;
    private VelocityTracker velocity;
    private ValueAnimator snap;
    Listener listener;

    ShoalNotesHost(Context c, ShoalPanelView panel, View notes, View tiles) {
        super(c);
        this.panel = panel;
        this.notes = notes;
        this.tiles = tiles;
        ViewConfiguration vc = ViewConfiguration.get(c);
        slop = vc.getScaledTouchSlop();
        minFling = vc.getScaledMinimumFlingVelocity() * 4;
        addView(tiles, new LayoutParams(LayoutParams.MATCH_PARENT, LayoutParams.MATCH_PARENT));
        addView(notes, new LayoutParams(LayoutParams.MATCH_PARENT, LayoutParams.MATCH_PARENT));
        apply();
    }

    private boolean rtl() {
        return getLayoutDirection() == LAYOUT_DIRECTION_RTL;
    }

    float fraction() {
        return fraction;
    }

    boolean onNotes() {
        return fraction >= 0.5f;
    }

    /** Pages there (animated, or at once). */
    void showNotes(boolean on, boolean animate) {
        if (snap != null) snap.cancel();
        float to = on ? 1f : 0f;
        if (!animate || !isLaidOut()) {
            set(to);
            return;
        }
        snap = ValueAnimator.ofFloat(fraction, to);
        snap.setDuration(SNAP_MS);
        snap.setInterpolator(new DecelerateInterpolator(1.6f));
        snap.addUpdateListener(a -> ShoalMediaDock.guarded(() -> set((Float) a.getAnimatedValue())));
        snap.start();
    }

    private void set(float f) {
        f = ShoalNotes.notesFraction(f);
        if (f == fraction) return;
        fraction = f;
        apply();
        if (listener != null) listener.onNotesFraction(f);
    }

    /** The notes page sits one width to the start of the tiles; both move with the fraction. */
    private void apply() {
        float w = getWidth();
        float dir = rtl() ? -1f : 1f;
        tiles.setTranslationX(dir * fraction * w);
        notes.setTranslationX(dir * (fraction - 1f) * w);
        notes.setVisibility(fraction > 0f ? VISIBLE : INVISIBLE);
        tiles.setVisibility(fraction < 1f ? VISIBLE : INVISIBLE);
    }

    @Override
    protected void onSizeChanged(int w, int h, int ow, int oh) {
        super.onSizeChanged(w, h, ow, oh);
        apply();
    }

    // --- the swipe --------------------------------------------------------------------------------------------------

    @Override
    public boolean onInterceptTouchEvent(MotionEvent e) {
        try {
            return track(e, true);
        } catch (Throwable t) {
            return false;
        }
    }

    @Override
    public boolean onTouchEvent(MotionEvent e) {
        try {
            return track(e, false) || dragging;
        } catch (Throwable t) {
            return false;
        }
    }

    private boolean track(MotionEvent e, boolean intercept) {
        switch (e.getActionMasked()) {
            case MotionEvent.ACTION_DOWN:
                downX = e.getX();
                downY = e.getY();
                dragging = decided = false;
                keepOff = panel.keepsHorizontalDrags(this, e.getX(), e.getY());
                if (velocity != null) velocity.recycle();
                velocity = VelocityTracker.obtain();
                velocity.addMovement(e);
                return false;
            case MotionEvent.ACTION_MOVE:
                if (velocity != null) velocity.addMovement(e);
                float dx = e.getX() - downX, dy = e.getY() - downY;
                if (!dragging && !decided && !keepOff) {
                    if (Math.abs(dx) > slop || Math.abs(dy) > slop) {
                        if (ShoalNotes.startsPaging(onNotes(), panel.tilePage(), dx, dy, slop, rtl())) {
                            dragging = true;
                            if (snap != null) snap.cancel();
                            startFraction = fraction;
                            downX = e.getX();
                            getParent().requestDisallowInterceptTouchEvent(true);
                        } else {
                            decided = true;      // vertical, or the tile pager's: leave it to the children
                        }
                    }
                }
                if (dragging) {
                    float w = Math.max(getWidth(), 1);
                    float d = (e.getX() - downX) / w * (rtl() ? -1f : 1f);
                    set(startFraction + d);
                    return true;
                }
                return false;
            case MotionEvent.ACTION_UP:
            case MotionEvent.ACTION_CANCEL:
                if (!dragging) return false;
                dragging = false;
                float v = 0f;
                if (velocity != null) {
                    velocity.computeCurrentVelocity(1000);
                    v = velocity.getXVelocity() * (rtl() ? -1f : 1f);
                    velocity.recycle();
                    velocity = null;
                }
                showNotes(ShoalNotes.settleOnNotes(fraction, v, minFling), true);
                return true;
            default:
                return dragging;
        }
    }

    @Override
    public void onInitializeAccessibilityNodeInfo(AccessibilityNodeInfo info) {
        super.onInitializeAccessibilityNodeInfo(info);
        info.addAction(onNotes() ? AccessibilityNodeInfo.AccessibilityAction.ACTION_SCROLL_FORWARD
                : AccessibilityNodeInfo.AccessibilityAction.ACTION_SCROLL_BACKWARD);
    }

    @Override
    public boolean performAccessibilityAction(int action, android.os.Bundle args) {
        if (action == AccessibilityNodeInfo.ACTION_SCROLL_BACKWARD && !onNotes()) {
            showNotes(true, true);
            return true;
        }
        if (action == AccessibilityNodeInfo.ACTION_SCROLL_FORWARD && onNotes()) {
            showNotes(false, true);
            return true;
        }
        return super.performAccessibilityAction(action, args);
    }

    /**
     * IchthysNotesIndicator, in the footer row: the pin (14 dp, tap = the notes page) then one dot per tile page (6 dp, the
     * current one an 18 dp pill; tap = the tiles), 6 dp apart, centred; the active mark in the accent.
     */
    static final class Indicator extends View {
        private static final float PIN = 14f, DOT = 6f, PILL = 18f, SPACE = 6f;
        private final ShoalPanelView panel;
        private final float density;
        private final Paint p = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Path path = new Path();
        private int pages = 1, page;
        private boolean notesOn;
        ShoalNotesHost host;

        Indicator(Context c, ShoalPanelView panel) {
            super(c);
            this.panel = panel;
            density = c.getResources().getDisplayMetrics().density;
            setClickable(true);
            setContentDescription(ShoalPanelLabels.text("Notes page"));
            setLayoutDirection(LAYOUT_DIRECTION_LTR);       // pin first, then the dots, as drawn
        }

        void set(int pages, int page, boolean notesOn) {
            if (this.pages != Math.max(1, pages)) requestLayout();     // the footer row places it by its width
            this.pages = Math.max(1, pages);
            this.page = page;
            this.notesOn = notesOn;
            invalidate();
        }

        private float px(float dp) {
            return dp * density;
        }

        int naturalWidth() {
            return Math.round(totalWidth());
        }

        private float totalWidth() {
            float w = px(PIN + SPACE);
            for (int i = 0; i < pages; i++) w += (i > 0 ? px(SPACE) : 0) + (!notesOn && i == page ? px(PILL) : px(DOT));
            return w + px(SPACE);
        }

        /** The space between marks as drawn (ShoalPageDots.spacing); the pill's room is kept while notes show. */
        private float space() {
            return ShoalPageDots.spacing(getWidth(), px(PIN + PILL + (pages - 1) * DOT), pages + 1, px(SPACE));
        }

        /** The drawn width before scaling, outer half spaces included. */
        private float drawnWidth() {
            return totalWidth() - (pages + 1) * (px(SPACE) - space());
        }

        private float fit() {
            return Math.min(1f, getWidth() / drawnWidth());
        }

        /** The drawn diameter of a dot in dp. */
        float drawnDot() {
            return DOT * fit();
        }

        @Override
        protected void onDraw(Canvas c) {
            ShoalTheme t = panel.theme;
            float space = space(), fit = fit();
            float x = (getWidth() - drawnWidth()) / 2f + space / 2f, cy = getHeight() / 2f;
            c.scale(fit, fit, getWidth() / 2f, cy);
            ShoalNotesGlyphs.draw(c, ShoalNotesGlyphs.PIN, x, cy - px(PIN) / 2f, px(PIN),
                    notesOn ? t.shoalAccentGraphic : t.dotInactive, p, path);
            x += px(PIN) + space;
            p.setStyle(Paint.Style.FILL);
            for (int i = 0; i < pages; i++) {
                if (i > 0) x += space;
                boolean active = !notesOn && i == page;
                float w = active ? px(PILL) : px(DOT);
                p.setColor(active ? t.shoalAccentGraphic : t.dotInactive);
                c.drawRoundRect(x, cy - px(DOT) / 2f, x + w, cy + px(DOT) / 2f, px(DOT) / 2f, px(DOT) / 2f, p);
                x += w;
            }
        }

        @Override
        public boolean onTouchEvent(MotionEvent e) {
            if (e.getActionMasked() == MotionEvent.ACTION_UP && host != null) {
                float start = (getWidth() - drawnWidth()) / 2f;
                float x = getWidth() / 2f + (e.getX() - getWidth() / 2f) / fit();       // as drawn
                boolean pin = x < start + px(PIN) + space() * 1.5f;
                ShoalMediaDock.guarded(() -> host.showNotes(pin, true));
                super.performClick();       // the accessibility event only
            }
            return true;
        }

        @Override
        public void onInitializeAccessibilityNodeInfo(AccessibilityNodeInfo info) {
            super.onInitializeAccessibilityNodeInfo(info);
            info.setStateDescription(notesOn ? ShoalPanelLabels.text("Notes page") : ShoalPanelLabels.format("Quick settings tiles, page %1$s of %2$s", page + 1, pages));
        }

        /** A double-tap with TalkBack (no position): to the other page. */
        @Override
        public boolean performClick() {
            super.performClick();
            if (host != null) ShoalMediaDock.guarded(() -> host.showNotes(!host.onNotes(), true));
            return true;
        }

        Rect bounds(Rect out) {
            getGlobalVisibleRect(out);
            return out;
        }
    }
}
