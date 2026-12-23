package com.android.systemui.samsung.quicksetting.shoal;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.RectF;
import android.view.View;

/**
 * IchthysOS Shoal page indicator (PaginatedGridLayout.kt:275-291 FooterBar PagerDots): an 18 x 6 dp pill for the
 * current page in the accent guarded as a mark on the ink (accent.shoalGraphic()), 6 dp dots for the others in
 * ShoalQsColors.DotInactive (ichthys_outline), 6 dp apart; the pill's width follows the swipe. A tap goes to the next
 * page (and from the last back to the first), as clickToCyclePages. (The notes host's pin + dots indicator,
 * IchthysNotesHost.kt:292-338, belongs to the notes page, which this port does not have; with the notes page off
 * IchthysOS shows exactly these FooterBar dots.)
 */
final class ShoalPageDots extends View {
    static final float DOT = 6f;
    static final float ACTIVE_WIDTH = 18f;
    static final float SPACE = 6f;
    private static final float SPACE_MIN = 3f;

    private final Paint active = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint inactive = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final RectF r = new RectF();
    private final float density;
    private int count;
    /** Page position, fractional while swiping. */
    private float position;

    ShoalPageDots(Context context) {
        super(context);
        density = context.getResources().getDisplayMetrics().density;
        // PagerDots.kt:214-243: "Page x of n" with page left / right actions
        setImportantForAccessibility(IMPORTANT_FOR_ACCESSIBILITY_YES);
    }

    /** Moves the pager to a page (accessibility page left / right); null = no actions. */
    java.util.function.IntConsumer pageTo;

    private int page() {
        return Math.max(0, Math.min(Math.round(position), Math.max(count - 1, 0)));
    }

    @Override
    public void onInitializeAccessibilityNodeInfo(android.view.accessibility.AccessibilityNodeInfo info) {
        super.onInitializeAccessibilityNodeInfo(info);
        if (count <= 0) return;
        info.setStateDescription(ShoalPanelLabels.format("Page %1$s of %2$s", page() + 1, count));
        if (pageTo != null) {
            if (page() > 0) {
                info.addAction(new android.view.accessibility.AccessibilityNodeInfo.AccessibilityAction(
                        android.R.id.accessibilityActionPageLeft, ShoalPanelLabels.text("Page left")));
            }
            if (page() < count - 1) {
                info.addAction(new android.view.accessibility.AccessibilityNodeInfo.AccessibilityAction(
                        android.R.id.accessibilityActionPageRight, ShoalPanelLabels.text("Page right")));
            }
        }
    }

    @Override
    public boolean performAccessibilityAction(int action, android.os.Bundle args) {
        if (pageTo != null && action == android.R.id.accessibilityActionPageLeft && page() > 0) {
            pageTo.accept(page() - 1);
            return true;
        }
        if (pageTo != null && action == android.R.id.accessibilityActionPageRight && page() < count - 1) {
            pageTo.accept(page() + 1);
            return true;
        }
        return super.performAccessibilityAction(action, args);
    }

    /** The old single-colour entry point: the active colour only (the inactive one stays the theme's). */
    void setColor(int activeColor) {
        setColors(activeColor, inactive.getColor());
    }

    /** ShoalTheme.dotActive / dotInactive. */
    void setColors(int activeColor, int inactiveColor) {
        active.setColor(activeColor);
        inactive.setColor(inactiveColor);
        invalidate();
    }

    int naturalWidth() {
        return count <= 0 ? 0 : Math.round(((count - 1) * (DOT + SPACE) + ACTIVE_WIDTH) * density);
    }

    void setCount(int n) {
        if (count == n) return;
        count = n;
        requestLayout();
        invalidate();
    }

    void setPosition(float p) {
        if (position == p) return;
        position = p;
        invalidate();
    }

    @Override
    protected void onMeasure(int widthSpec, int heightSpec) {
        int w = naturalWidth();
        int h = Math.round(DOT * density);
        setMeasuredDimension(resolveSize(w + getPaddingLeft() + getPaddingRight(), widthSpec),
                resolveSize(h + getPaddingTop() + getPaddingBottom(), heightSpec));
    }

    /**
     * The space between marks in {@code width} px: {@code full} where the row has room; in a narrower one (the side
     * column's gap, ShoalHeader.Footer) the spaces close up first, to half, so that the dots keep their size.
     */
    static float spacing(float width, float marks, int gaps, float full) {
        return Math.max(full * SPACE_MIN / SPACE, Math.min(full, (width - marks) / gaps));
    }

    /** What is left to scale down when the closest spacing is still too wide: 1 = full size. */
    private float fit() {
        float marks = ((count - 1) * DOT + ACTIVE_WIDTH) * density;
        float space = spacing(getWidth(), marks, count, SPACE * density);
        return Math.min(1f, getWidth() / (marks + (count - 1) * space + (space < SPACE * density ? space : 0)));
    }

    /** The drawn diameter of a dot in dp. */
    float drawnDot() {
        return DOT * fit();
    }

    @Override
    protected void onDraw(Canvas c) {
        if (count <= 1) return;
        float dot = DOT * density, extra = (ACTIVE_WIDTH - DOT) * density;
        float space = spacing(getWidth(), count * dot + extra, count, SPACE * density);
        float total = (count - 1) * (dot + space) + dot + extra;
        boolean rtl = getLayoutDirection() == LAYOUT_DIRECTION_RTL;
        float x = (getWidth() - total) / 2f;
        float top = (getHeight() - dot) / 2f;
        float p = Math.max(0f, Math.min(position, count - 1));
        float fit = fit();
        c.scale(fit, fit, getWidth() / 2f, getHeight() / 2f);
        for (int k = 0; k < count; k++) {
            int i = rtl ? count - 1 - k : k;
            float on = Math.max(0f, 1f - Math.abs(p - i));        // 1 on the current page, 0 one page away
            float w = dot + extra * on;
            r.set(x, top, x + w, top + dot);
            c.drawRoundRect(r, dot / 2f, dot / 2f, on > 0.5f ? active : inactive);
            x += w + space;
        }
    }
}
