package com.android.systemui.samsung.quicksetting.shoal;

import android.content.Context;
import android.view.View;
import android.view.ViewGroup;
import android.widget.LinearLayout;

/**
 * The panel's column. Stacked (side 0) it is a plain vertical LinearLayout. In two columns (ShoalFit.wideEnough:
 * landscape) the header, the slider, the player and the footer row stand in a column {@code side} px wide at the start
 * edge, and the scrolling part takes the rest at full height. The children stay the same views in the same order; only
 * where they are measured and placed differs. Stacked in a landscape panel too low for that, the player can stand in the
 * footer row ({@link #dockInRow}), so that it takes no height from the tiles. ShoalPanelView.syncFit decides both.
 */
final class ShoalColumn extends LinearLayout {
    /** The side column's width in px, 0 = stacked. */
    private int side;
    private View header, slider, dock, footer, main;
    private boolean sliderLow;
    /** Stacked, the player in the footer row between the page dots and Settings. */
    private boolean dockInRow;

    ShoalColumn(Context context) {
        super(context);
    }

    int side() {
        return side;
    }

    void parts(View header, View slider, View main, View dock, View footer) {
        this.header = header;
        this.slider = slider;
        this.main = main;
        this.dock = dock;
        this.footer = footer;
    }

    void setSide(int width, boolean sliderBelow) {
        if (side == width && sliderLow == sliderBelow) return;
        side = width;
        footerBeside(width > 0);
        sliderLow = sliderBelow;
        requestLayout();
    }

    boolean dockInRow() {
        return dockInRow;
    }

    void setDockInRow(boolean on) {
        if (dockInRow == on) return;
        dockInRow = on;
        requestLayout();
    }

    /** The player is there and in the footer row: the row makes room for it. */
    private boolean rowHasDock() {
        boolean has = dockInRow && side <= 0 && inSide(dock) && footer instanceof ShoalHeader.Footer;
        if (footer instanceof ShoalHeader.Footer && ((ShoalHeader.Footer) footer).withDock != has) {
            ((ShoalHeader.Footer) footer).withDock = has;
            footer.requestLayout();
        }
        return has;
    }

    private void measureRow(int widthSpec, int heightSpec) {
        int w = MeasureSpec.getSize(widthSpec), h = MeasureSpec.getSize(heightSpec);
        int inner = w - getPaddingLeft() - getPaddingRight(), left = h - getPaddingTop() - getPaddingBottom();
        for (View v : new View[] {header, footer}) {
            if (v == null || v.getVisibility() == GONE) continue;
            v.measure(exactly(inner), free());
            left -= v.getMeasuredHeight();
        }
        dock.measure(exactly(((ShoalHeader.Footer) footer).dockPlace(inner)[1]), exactly(dock.getLayoutParams().height));
        main.measure(exactly(inner), exactly(left));
        setMeasuredDimension(w, h);
    }

    private void layoutRow(int w, int h) {
        ShoalHeader.Footer row = (ShoalHeader.Footer) footer;
        int x = getPaddingLeft(), top = getPaddingTop(), inner = w - x - getPaddingRight();
        if (header != null && header.getVisibility() != GONE) {
            place(header, x, top);
            top += header.getMeasuredHeight();
        }
        place(main, x, top);
        int y = h - getPaddingBottom() - row.getMeasuredHeight(), start = row.dockPlace(inner)[0];
        place(row, x, y);
        place(dock, x + (getLayoutDirection() == LAYOUT_DIRECTION_RTL ? inner - start - dock.getMeasuredWidth() : start),
                y + row.centreY() - dock.getMeasuredHeight() / 2);
    }

    /** Beside the side column the tiles keep the content's side margin from the top and bottom edge, scrolled too. */
    int inset() {
        return Math.round(16f * getResources().getDisplayMetrics().density);
    }

    /** The height of the header and the footer row at {@code width}. */
    int sideFixed(int width) {
        footerBeside(true);
        int h = 0;
        for (View v : new View[] {header, footer}) {
            if (v == null || v.getVisibility() == GONE) continue;
            v.measure(exactly(width), MeasureSpec.makeMeasureSpec(0, MeasureSpec.UNSPECIFIED));
            h += v.getMeasuredHeight();
        }
        footerBeside(side > 0);
        return h;
    }

    private void footerBeside(boolean on) {
        if (footer instanceof ShoalHeader.Footer && ((ShoalHeader.Footer) footer).beside != on) {
            ((ShoalHeader.Footer) footer).beside = on;
            footer.requestLayout();
        }
    }

    private static int exactly(int px) {
        return MeasureSpec.makeMeasureSpec(Math.max(0, px), MeasureSpec.EXACTLY);
    }

    private static int free() {
        return MeasureSpec.makeMeasureSpec(0, MeasureSpec.UNSPECIFIED);
    }

    private boolean inSide(View v) {
        return v != null && v.getParent() == this && v.getVisibility() != GONE;
    }

    private static int width(View v, int side) {
        MarginLayoutParams lp = (MarginLayoutParams) v.getLayoutParams();
        return side - lp.leftMargin - lp.rightMargin;
    }

    @Override
    protected void onMeasure(int widthSpec, int heightSpec) {
        if (rowHasDock()) {
            measureRow(widthSpec, heightSpec);
            return;
        }
        if (side <= 0) {
            super.onMeasure(widthSpec, heightSpec);
            return;
        }
        int w = MeasureSpec.getSize(widthSpec), h = MeasureSpec.getSize(heightSpec);
        int inner = h - getPaddingTop() - getPaddingBottom();
        footerBeside(true);
        sideFixed(side);
        if (inSide(slider)) slider.measure(exactly(width(slider, side)), free());
        if (inSide(dock)) dock.measure(exactly(width(dock, side)), exactly(dock.getLayoutParams().height));
        main.measure(exactly(w - getPaddingLeft() - getPaddingRight() - side), exactly(inner - 2 * inset()));
        setMeasuredDimension(w, h);
    }

    @Override
    protected void onLayout(boolean changed, int l, int t, int r, int b) {
        if (rowHasDock()) {
            layoutRow(r - l, b - t);
            return;
        }
        if (side <= 0) {
            super.onLayout(changed, l, t, r, b);
            return;
        }
        boolean rtl = getLayoutDirection() == LAYOUT_DIRECTION_RTL;
        int start = getPaddingLeft(), end = r - l - getPaddingRight();
        int x = rtl ? end - side : start;
        int top = getPaddingTop(), bottom = b - t - getPaddingBottom();
        place(main, rtl ? start : start + side, top + inset());
        if (header != null && header.getVisibility() != GONE) {
            place(header, x, top);
            top += header.getMeasuredHeight();
        }
        if (footer.getVisibility() != GONE) {
            bottom -= footer.getMeasuredHeight();
            place(footer, x, bottom);
        }
        if (inSide(dock)) {
            MarginLayoutParams lp = (MarginLayoutParams) dock.getLayoutParams();
            bottom -= dock.getMeasuredHeight() + lp.bottomMargin;
            place(dock, x + lp.leftMargin, bottom);
            bottom -= lp.topMargin;
        }
        if (inSide(slider)) {
            MarginLayoutParams lp = (MarginLayoutParams) slider.getLayoutParams();
            int y = sliderLow ? bottom - lp.bottomMargin - slider.getMeasuredHeight() : top + lp.topMargin;
            place(slider, x + lp.leftMargin, y);
        }
    }

    private static void place(View v, int x, int y) {
        v.layout(x, y, x + v.getMeasuredWidth(), y + v.getMeasuredHeight());
    }

    /** Where the brightness slider goes among this column's children: right before the scrolling part. */
    int sliderIndex() {
        return indexOfChild(main);
    }

    static ViewGroup.LayoutParams sliderParams(int startMargin, boolean rtl) {
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT, LinearLayout.LayoutParams.WRAP_CONTENT);
        if (rtl) lp.rightMargin = startMargin; else lp.leftMargin = startMargin;
        return lp;
    }
}
