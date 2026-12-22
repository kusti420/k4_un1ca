package com.android.systemui.samsung.quicksetting.shoal;

import android.content.Context;
import android.view.MotionEvent;
import android.view.VelocityTracker;
import android.view.View;
import android.view.ViewConfiguration;
import android.view.ViewGroup;
import android.view.ViewParent;
import android.view.accessibility.AccessibilityNodeInfo;
import android.view.animation.DecelerateInterpolator;
import android.widget.OverScroller;

/**
 * The Shoal tile pages side by side, one page per child (each a ShoalGrid), swiped horizontally with a snap to the
 * nearest page. As tall as its tallest page, so the sheet does not change height between pages. Only a drag that is
 * clearly horizontal is taken (and only then is requestDisallowInterceptTouchEvent sent up); a vertical one is left
 * to the scroll view and to the shade's pull-to-close. Keeping the split panel from sliding on a page swipe is
 * ShoalPanelView's job (slidableAreas, see syncPagerAreas). With one page it takes no touches at all.
 */
final class ShoalPager extends ViewGroup {
    interface Listener {
        /** The page position changed (fractional while swiping), or the settled page did. */
        void onPagePosition(float position, int page);
    }

    private static final int SNAP_MS = 260;
    private static final float EDGE_RESISTANCE = 0.35f;
    /** PaginatedGridLayout.kt:195/238 pageSpacing InterPageSpacing (16 dp) while there is more than one page. */
    static final float PAGE_SPACING = 16f;

    private final OverScroller scroller;
    private final int touchSlop, minFling;
    private VelocityTracker velocity;
    private Listener listener;
    private int page;
    private float downX, downY, lastX;
    private boolean dragging, vertical;

    ShoalPager(Context context) {
        super(context);
        scroller = new OverScroller(context, new DecelerateInterpolator(1.6f));
        ViewConfiguration vc = ViewConfiguration.get(context);
        touchSlop = vc.getScaledTouchSlop();
        minFling = vc.getScaledMinimumFlingVelocity() * 4;
        setClipChildren(true);
        setClipToPadding(true);
    }

    void setListener(Listener l) {
        listener = l;
    }

    int pageCount() {
        return getChildCount();
    }

    int currentPage() {
        return page;
    }

    // --- layout ----------------------------------------------------------------------------------------------------

    @Override
    protected void onMeasure(int widthSpec, int heightSpec) {
        int width = MeasureSpec.getSize(widthSpec);
        int child = MeasureSpec.makeMeasureSpec(width, MeasureSpec.EXACTLY);
        int free = MeasureSpec.makeMeasureSpec(0, MeasureSpec.UNSPECIFIED);
        int h = 0;
        for (int i = 0; i < getChildCount(); i++) {
            View c = getChildAt(i);
            c.measure(child, free);
            h = Math.max(h, c.getMeasuredHeight());
        }
        setMeasuredDimension(width, h);
    }

    /** Page width plus the spacing between pages (none with a single page). */
    private int stride() {
        int gap = getChildCount() > 1 ? Math.round(PAGE_SPACING * getResources().getDisplayMetrics().density) : 0;
        return getWidth() + gap;
    }

    /** Left edge of page i inside the strip; pages run right to left in RTL. */
    private int pageX(int i) {
        int n = getChildCount();
        boolean rtl = getLayoutDirection() == LAYOUT_DIRECTION_RTL;
        return (rtl ? n - 1 - i : i) * stride();
    }

    @Override
    protected void onLayout(boolean changed, int l, int t, int r, int b) {
        int w = r - l;
        for (int i = 0; i < getChildCount(); i++) {
            View c = getChildAt(i);
            int x = pageX(i);
            c.layout(x, 0, x + w, c.getMeasuredHeight());
        }
        page = clampPage(page);
        if (!dragging && scroller.isFinished()) scrollTo(pageX(page), 0);
        notifyPosition();
    }

    private int clampPage(int p) {
        return Math.max(0, Math.min(p, getChildCount() - 1));
    }

    /** Page position from the scroll offset (0 = first page), in reading order. */
    private float position() {
        int w = stride(), n = getChildCount();
        if (getWidth() <= 0 || n <= 1) return 0f;
        float x = getScrollX() / (float) w;
        boolean rtl = getLayoutDirection() == LAYOUT_DIRECTION_RTL;
        return rtl ? n - 1 - x : x;
    }

    private void notifyPosition() {
        if (listener != null) listener.onPagePosition(position(), page);
    }

    // --- paging ----------------------------------------------------------------------------------------------------

    /** Goes to page p (clamped); animated or at once. */
    void setPage(int p, boolean animate) {
        p = clampPage(p);
        page = p;
        int target = getChildCount() > 0 ? pageX(p) : 0;
        if (!scroller.isFinished()) scroller.abortAnimation();
        if (animate && getWidth() > 0 && getScrollX() != target) {
            scroller.startScroll(getScrollX(), 0, target - getScrollX(), 0, SNAP_MS);
            postInvalidateOnAnimation();
        } else {
            scrollTo(target, 0);
        }
        notifyPosition();
    }

    @Override
    public void computeScroll() {
        if (scroller.computeScrollOffset()) {
            scrollTo(scroller.getCurrX(), 0);
            notifyPosition();
            postInvalidateOnAnimation();
        }
    }

    @Override
    public boolean shouldDelayChildPressedState() {
        return getChildCount() > 1;
    }

    // --- touch -----------------------------------------------------------------------------------------------------

    @Override
    public boolean onInterceptTouchEvent(MotionEvent e) {
        if (getChildCount() <= 1) return false;
        switch (e.getActionMasked()) {
            case MotionEvent.ACTION_DOWN:
                downX = lastX = e.getX();
                downY = e.getY();
                dragging = false;
                vertical = false;
                track(e, true);
                if (!scroller.isFinished()) {
                    // catching a settling page: take it at once, as a pager does
                    scroller.abortAnimation();
                    startDrag();
                }
                return dragging;
            case MotionEvent.ACTION_MOVE:
                track(e, false);
                if (!dragging && !vertical) classify(e);
                return dragging;
            case MotionEvent.ACTION_UP:
            case MotionEvent.ACTION_CANCEL:
                endTracking();
                dragging = false;
                return false;
            default:
                return dragging;
        }
    }

    /** Starts a drag once the finger has clearly gone sideways; a clearly vertical start rules this gesture out. */
    private void classify(MotionEvent e) {
        float dx = Math.abs(e.getX() - downX), dy = Math.abs(e.getY() - downY);
        if (dy > touchSlop && dy >= dx) {
            vertical = true;
        } else if (dx > touchSlop && dx > dy * 1.2f) {
            startDrag();
            lastX = e.getX();
        }
    }

    private void startDrag() {
        dragging = true;
        ViewParent p = getParent();
        if (p != null) p.requestDisallowInterceptTouchEvent(true);
    }

    @Override
    public boolean onTouchEvent(MotionEvent e) {
        if (getChildCount() <= 1) return false;
        switch (e.getActionMasked()) {
            case MotionEvent.ACTION_DOWN:
                // a down on the page itself (between tiles): follow it, as a pager does
                downX = lastX = e.getX();
                downY = e.getY();
                vertical = false;
                track(e, true);
                if (!scroller.isFinished()) {
                    scroller.abortAnimation();
                    startDrag();
                }
                return true;
            case MotionEvent.ACTION_MOVE:
                track(e, false);
                if (!dragging) {
                    if (vertical) return false;
                    classify(e);
                    if (!dragging) return !vertical;
                }
                drag(lastX - e.getX());
                lastX = e.getX();
                return true;
            case MotionEvent.ACTION_UP:
                if (dragging) {
                    float vx = 0f;
                    if (velocity != null) {
                        velocity.computeCurrentVelocity(1000);
                        vx = velocity.getXVelocity();
                    }
                    settle(vx);
                }
                dragging = false;
                endTracking();
                return true;
            case MotionEvent.ACTION_CANCEL:
                if (dragging) settle(0f);
                dragging = false;
                endTracking();
                return true;
            default:
                return true;
        }
    }

    /** Moves the strip by dx px (positive = towards higher scrollX), with resistance past the first / last page. */
    private void drag(float dx) {
        int min = Math.min(pageX(0), pageX(getChildCount() - 1));
        int max = Math.max(pageX(0), pageX(getChildCount() - 1));
        float x = getScrollX() + dx;
        if (x < min || x > max) x = getScrollX() + dx * EDGE_RESISTANCE;
        int lim = getWidth() / 4;
        x = Math.max(min - lim, Math.min(x, max + lim));
        scrollTo(Math.round(x), 0);
        notifyPosition();
    }

    /** Snaps to the page the finger flung towards, or to the nearest one. vx in px/s. */
    private void settle(float vx) {
        float pos = position();
        boolean rtl = getLayoutDirection() == LAYOUT_DIRECTION_RTL;
        float forward = rtl ? vx : -vx;                // > 0: towards the next page in reading order
        int target;
        if (Math.abs(vx) > minFling) {
            target = forward > 0 ? (int) Math.floor(pos) + 1 : (int) Math.ceil(pos) - 1;
            // never more than one page per fling from where the drag began
            target = Math.max(page - 1, Math.min(target, page + 1));
        } else {
            target = Math.round(pos);
        }
        setPage(target, true);
    }

    private void track(MotionEvent e, boolean reset) {
        if (velocity == null) velocity = VelocityTracker.obtain();
        else if (reset) velocity.clear();
        velocity.addMovement(e);
    }

    private void endTracking() {
        if (velocity != null) {
            velocity.recycle();
            velocity = null;
        }
    }

    // --- accessibility -----------------------------------------------------------------------------------------------

    @Override
    public void onInitializeAccessibilityNodeInfo(AccessibilityNodeInfo info) {
        super.onInitializeAccessibilityNodeInfo(info);
        info.setScrollable(getChildCount() > 1);
        if (page < getChildCount() - 1) info.addAction(AccessibilityNodeInfo.AccessibilityAction.ACTION_SCROLL_FORWARD);
        if (page > 0) info.addAction(AccessibilityNodeInfo.AccessibilityAction.ACTION_SCROLL_BACKWARD);
    }

    @Override
    public boolean performAccessibilityAction(int action, android.os.Bundle args) {
        if (action == AccessibilityNodeInfo.ACTION_SCROLL_FORWARD && page < getChildCount() - 1) {
            setPage(page + 1, true);
            return true;
        }
        if (action == AccessibilityNodeInfo.ACTION_SCROLL_BACKWARD && page > 0) {
            setPage(page - 1, true);
            return true;
        }
        return super.performAccessibilityAction(action, args);
    }

    @Override
    public CharSequence getAccessibilityClassName() {
        return "android.widget.HorizontalScrollView";
    }

    @Override
    public boolean hasOverlappingRendering() {
        return false;
    }
}
