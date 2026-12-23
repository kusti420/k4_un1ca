package com.android.systemui.samsung.quicksetting.shoal;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.RectF;
import android.text.TextPaint;
import android.text.TextUtils;
import android.util.TypedValue;
import android.view.View;
import android.view.ViewGroup;
import android.view.accessibility.AccessibilityNodeInfo;

import java.util.ArrayList;
import java.util.HashSet;
import java.util.List;

/**
 * The editor's tile containers: the big tiles two per row (ShoalWideLayout as the editor uses it,
 * ShoalEditTileGrid.kt:744-803), the honeycomb (HoneycombLayout, :815-844), the collapsed panel's rows
 * (ShoalCollapsedLayout, ShoalEditCollapsedPage.kt:560-597) and the tray's five columns (LazyVerticalGrid,
 * ShoalEditTileGrid.kt:1566-1582), plus the dashed stand-ins for an empty section (:1055-1083) and a free place of the
 * collapsed panel (ShoalEditCollapsedPage.kt:599-615). Children are reordered without being detached from the window
 * (detachViewFromParent / attachViewToParent), so a tile keeps its place for the slide of animatePlacement.
 */
final class ShoalEditBoxes {
    private ShoalEditBoxes() {}

    /** A container whose children are set as a list, keeping the views that stay. */
    abstract static class Box extends ViewGroup {
        final float density;

        Box(Context c) {
            super(c);
            density = c.getResources().getDisplayMetrics().density;
            setClipChildren(false);
            setClipToPadding(false);
        }

        int px(float dp) {
            return Math.round(dp * density);
        }

        /** Makes {@code views} the children, in this order. */
        void setChildren(List<? extends View> views) {
            ArrayList<View> old = new ArrayList<>();
            for (int i = 0; i < getChildCount(); i++) old.add(getChildAt(i));
            if (old.equals(views)) {
                requestLayout();
                return;
            }
            HashSet<View> keep = new HashSet<>(views);
            detachAllViewsFromParent();
            for (View v : old) if (!keep.contains(v)) removeDetachedView(v, false);
            HashSet<View> was = new HashSet<>(old);
            for (int i = 0; i < views.size(); i++) {
                View v = views.get(i);
                LayoutParams lp = v.getLayoutParams() != null ? v.getLayoutParams() : generateDefaultLayoutParams();
                if (was.contains(v)) {
                    attachViewToParent(v, i, lp);
                } else {
                    addViewInLayout(v, i, lp, true);
                }
            }
            requestLayout();
            invalidate();
        }

        @Override
        protected LayoutParams generateDefaultLayoutParams() {
            return new LayoutParams(LayoutParams.WRAP_CONTENT, LayoutParams.WRAP_CONTENT);
        }

        @Override
        public boolean shouldDelayChildPressedState() {
            return false;
        }
    }

    /**
     * The big tiles, two per row, WIDE_GAP apart, WIDE_HEIGHT high (ShoalWideLayout); or the empty stand-in. The
     * junction slots (ShoalEditJunctionView) come after the big tiles, so they draw and take touches above the scooped
     * corners, each centred where four tiles meet (ShoalEditState.targetAt :340-344: x = the middle of the column
     * gutter, y = (row + 1) * rowHeight + row * gap + gap / 2 with row = ShoalJunctions.rowAbove(slot)), JUNCTION_SCOOP
     * square.
     */
    static final class WideBox extends Box {
        WideBox(Context c) {
            super(c);
        }

        /** Centre {x, y} of junction {@code slot} in this box. */
        float[] junctionCentre(int slot) {
            int w = getWidth();
            int tw = Math.max(1, (w - gap()) / 2);
            float gutter = tw + gap() / 2f;
            boolean rtl = getLayoutDirection() == LAYOUT_DIRECTION_RTL;
            int row = ShoalEditLayout.rowAbove(slot);
            return new float[] {rtl ? w - gutter : gutter, (row + 1) * rowHeight() + row * gap() + gap() / 2f};
        }

        int gap() {
            return px(ShoalPanelView.GAP);
        }

        int rowHeight() {
            return px(ShoalPanelView.WIDE_HEIGHT);
        }

        @Override
        protected void onMeasure(int ws, int hs) {
            int w = MeasureSpec.getSize(ws);
            int n = getChildCount();
            if (n == 1 && getChildAt(0) instanceof Empty) {
                getChildAt(0).measure(MeasureSpec.makeMeasureSpec(w, MeasureSpec.EXACTLY),
                        MeasureSpec.makeMeasureSpec(rowHeight(), MeasureSpec.EXACTLY));
                setMeasuredDimension(w, rowHeight());
                return;
            }
            int tw = Math.max(1, (w - gap()) / 2);
            int scoop = px(ShoalPanelView.JUNCTION_SCOOP);
            List<CharSequence> names = new ArrayList<>();
            for (int i = 0; i < n; i++) {
                View v = getChildAt(i);
                if (v instanceof ShoalEditTileView) names.add(((ShoalEditTileView) v).tile.label);
            }
            float[] name = ShoalEditParts.Names.wide(getContext(), names, tw);
            int wide = 0;
            for (int i = 0; i < n; i++) {
                View v = getChildAt(i);
                if (v instanceof ShoalEditJunctionView) {
                    v.measure(MeasureSpec.makeMeasureSpec(scoop, MeasureSpec.EXACTLY),
                            MeasureSpec.makeMeasureSpec(scoop, MeasureSpec.EXACTLY));
                } else {
                    wide++;
                    if (v instanceof ShoalEditTileView) ((ShoalEditTileView) v).fitName(name[0], 0, name[1], name[2]);
                    v.measure(MeasureSpec.makeMeasureSpec(tw, MeasureSpec.EXACTLY),
                            MeasureSpec.makeMeasureSpec(rowHeight(), MeasureSpec.EXACTLY));
                }
            }
            int rows = (wide + 1) / 2;
            setMeasuredDimension(w, rows == 0 ? 0 : rows * rowHeight() + (rows - 1) * gap());
        }

        @Override
        protected void onLayout(boolean changed, int l, int t, int r, int b) {
            int n = getChildCount();
            if (n == 1 && getChildAt(0) instanceof Empty) {
                getChildAt(0).layout(0, 0, r - l, rowHeight());
                return;
            }
            int w = r - l;
            int tw = Math.max(1, (w - gap()) / 2);
            boolean rtl = getLayoutDirection() == LAYOUT_DIRECTION_RTL;
            int scoop = px(ShoalPanelView.JUNCTION_SCOOP);
            int i = 0;
            for (int k = 0; k < n; k++) {
                View v = getChildAt(k);
                if (v instanceof ShoalEditJunctionView) {
                    float[] c = junctionCentre(((ShoalEditJunctionView) v).slot);
                    int x = Math.round(c[0] - scoop / 2f), y = Math.round(c[1] - scoop / 2f);
                    v.layout(x, y, x + scoop, y + scoop);
                    continue;
                }
                int col = rtl ? 1 - i % 2 : i % 2;
                int x = col * (tw + gap());
                int y = (i / 2) * (rowHeight() + gap());
                v.layout(x, y, x + tw, y + rowHeight());
                i++;
            }
        }
    }

    /** The circles in the honeycomb (ShoalLayout, the panel's honeycomb maths); or the empty stand-in. */
    static final class HoneyBox extends Box {
        /** {cell, height, x0, y0, ...} of the last measure (ShoalLayout.honeycomb), or null. */
        int[] geometry;

        HoneyBox(Context c) {
            super(c);
        }

        @Override
        protected void onMeasure(int ws, int hs) {
            int w = MeasureSpec.getSize(ws);
            int n = getChildCount();
            if (n == 1 && getChildAt(0) instanceof Empty) {
                geometry = null;
                int h = px(ShoalPanelView.CELL);
                getChildAt(0).measure(MeasureSpec.makeMeasureSpec(w, MeasureSpec.EXACTLY),
                        MeasureSpec.makeMeasureSpec(h, MeasureSpec.EXACTLY));
                setMeasuredDimension(w, h);
                return;
            }
            if (n == 0) {
                geometry = null;
                setMeasuredDimension(w, 0);
                return;
            }
            geometry = ShoalLayout.honeycomb(ShoalLayout.rows(n), n, w, ShoalPanelView.CELL * density,
                    px(ShoalPanelView.GAP), ShoalPanelView.OVERLAP * density);
            int cell = MeasureSpec.makeMeasureSpec(geometry[0], MeasureSpec.EXACTLY);
            for (int i = 0; i < n; i++) getChildAt(i).measure(cell, cell);
            setMeasuredDimension(w, geometry[1]);
        }

        @Override
        protected void onLayout(boolean changed, int l, int t, int r, int b) {
            int n = getChildCount();
            if (n == 1 && getChildAt(0) instanceof Empty) {
                getChildAt(0).layout(0, 0, r - l, b - t);
                return;
            }
            int[] g = geometry;
            if (g == null) return;
            boolean rtl = getLayoutDirection() == LAYOUT_DIRECTION_RTL;
            int w = r - l;
            for (int i = 0; i < n; i++) {
                int k = 2 + 2 * i;
                if (k + 1 >= g.length) break;
                int x = rtl ? w - g[k] - g[0] : g[k];
                getChildAt(i).layout(x, g[k + 1], x + g[0], g[k + 1] + g[0]);
            }
        }

        /** Centre x of cell i in this box's coordinates (mirrored in right-to-left), or NaN. */
        float cellLeft(int i) {
            int[] g = geometry;
            if (g == null || 3 + 2 * i >= g.length) return Float.NaN;
            boolean rtl = getLayoutDirection() == LAYOUT_DIRECTION_RTL;
            return rtl ? getWidth() - g[2 + 2 * i] - g[0] : g[2 + 2 * i];
        }

        float cellTop(int i) {
            int[] g = geometry;
            return g == null || 3 + 2 * i >= g.length ? Float.NaN : g[3 + 2 * i];
        }

        int positions() {
            return geometry == null ? 0 : (geometry.length - 2) / 2;
        }
    }

    /**
     * The collapsed panel's places in rows of {@link #columns}: equal cells COLLAPSED_CELL_SPACING apart, each with its
     * circle in the middle, COLLAPSED_CIRCLE across or less where cells leave under COLLAPSED_MIN_GAP between two.
     */
    static final class CollapsedBox extends Box {
        int columns = ShoalTileRules.QUICK_COLUMNS_DEFAULT;
        float pitch;
        int spacing, rowPitch;
        private float cellWidth;
        private int circle;

        CollapsedBox(Context c) {
            super(c);
        }

        @Override
        protected void onMeasure(int ws, int hs) {
            int width = MeasureSpec.getSize(ws);
            int perRow = Math.max(1, columns);
            spacing = px(ShoalEditParts.COLLAPSED_CELL_SPACING);
            cellWidth = (float) (width - spacing * (perRow - 1)) / perRow;
            pitch = cellWidth + spacing;
            circle = Math.max(0, Math.min(px(ShoalEditParts.COLLAPSED_CIRCLE),
                    (int) (pitch - ShoalEditParts.COLLAPSED_MIN_GAP * density)));
            int rowGap = px(ShoalEditParts.COLLAPSED_ROW_GAP);
            rowPitch = circle + rowGap;
            int n = getChildCount();
            int spec = MeasureSpec.makeMeasureSpec(circle, MeasureSpec.EXACTLY);
            for (int i = 0; i < n; i++) getChildAt(i).measure(spec, spec);
            int rows = (n + perRow - 1) / perRow;
            setMeasuredDimension(width, Math.max(0, rows * rowPitch - rowGap));
        }

        @Override
        protected void onLayout(boolean changed, int l, int t, int r, int b) {
            int perRow = Math.max(1, columns);
            boolean rtl = getLayoutDirection() == LAYOUT_DIRECTION_RTL;
            int w = r - l;
            for (int i = 0; i < getChildCount(); i++) {
                int x = Math.round((i % perRow) * pitch + (cellWidth - circle) / 2f);
                if (rtl) x = w - x - circle;            // placeRelative
                int y = (i / perRow) * rowPitch;
                getChildAt(i).layout(x, y, x + circle, y + circle);
            }
        }
    }

    /** The tray's tiles: TRAY_COLUMNS fixed columns, each tile at the top centre of its cell, rows 10 dp apart. */
    static final class TrayGrid extends Box {
        /** Every available tile's name, shown or not: a category chip must not change the columns or the size. */
        private List<CharSequence> names = new ArrayList<>();
        private int columns = ShoalEditParts.TRAY_COLUMNS;

        TrayGrid(Context c) {
            super(c);
        }

        void setNames(List<CharSequence> all) {
            names = all;
            requestLayout();
        }

        @Override
        protected void onMeasure(int ws, int hs) {
            int width = MeasureSpec.getSize(ws);
            int n = getChildCount();
            int rowH = 0;
            // from every name, not from the tiles shown: a size changes neither with scrolling nor with a category chip
            ShoalEditParts.Names.Tray plan = ShoalEditParts.Names.tray(getContext(), names,
                    width - getPaddingLeft() - getPaddingRight());
            columns = plan.columns;
            for (int i = 0; i < n; i++) {
                View v = getChildAt(i);
                if (v instanceof ShoalEditTileView) {
                    ShoalEditTileView tile = (ShoalEditTileView) v;
                    tile.fitTrayName(plan.sizeOf(tile.tile.label), plan.size, plan.width);
                }
                v.measure(MeasureSpec.makeMeasureSpec(0, MeasureSpec.UNSPECIFIED),
                        MeasureSpec.makeMeasureSpec(0, MeasureSpec.UNSPECIFIED));
                rowH = Math.max(rowH, v.getMeasuredHeight());
            }
            int rows = (n + columns - 1) / columns;
            int gap = px(10f);
            setMeasuredDimension(width, rows == 0 ? 0
                    : getPaddingTop() + getPaddingBottom() + rows * rowH + (rows - 1) * gap);
        }

        @Override
        protected void onLayout(boolean changed, int l, int t, int r, int b) {
            int n = getChildCount();
            int inner = (r - l) - getPaddingLeft() - getPaddingRight();
            float cell = inner / (float) columns;
            int gap = px(10f);
            int rowH = 0;
            for (int i = 0; i < n; i++) rowH = Math.max(rowH, getChildAt(i).getMeasuredHeight());
            boolean rtl = getLayoutDirection() == LAYOUT_DIRECTION_RTL;
            for (int i = 0; i < n; i++) {
                View v = getChildAt(i);
                int col = i % columns;
                if (rtl) col = columns - 1 - col;
                int x = Math.round(getPaddingLeft() + col * cell + (cell - v.getMeasuredWidth()) / 2f);
                int y = getPaddingTop() + (i / columns) * (rowH + gap);
                v.layout(x, y, x + v.getMeasuredWidth(), y + v.getMeasuredHeight());
            }
        }
    }

    /**
     * ShoalEditEmptySection: a dashed round rect (WIDE_RADIUS less the stroke inset) in Muted at FREE_SLOT_ALPHA, with
     * a centred 11 sp mono Muted text; it is there so there is still something to drop on.
     */
    static final class Empty extends View {
        private final String text;
        private Paint dash;
        private final TextPaint tp = new TextPaint(Paint.ANTI_ALIAS_FLAG);
        private final RectF r = new RectF();

        Empty(Context c, String text, ShoalEditParts.Pal pal) {
            super(c);
            this.text = text;
            tp.setTypeface(ShoalEditParts.mono(ShoalEditParts.NORMAL));
            tp.setTextSize(TypedValue.applyDimension(TypedValue.COMPLEX_UNIT_SP, 11f, c.getResources().getDisplayMetrics()));
            restyle(pal);
        }

        void restyle(ShoalEditParts.Pal pal) {
            dash = ShoalEditParts.dashed(getContext(), pal.muted);
            dash.setAlpha(Math.round(255 * ShoalEditParts.FREE_SLOT_ALPHA));
            tp.setColor(pal.muted);
            invalidate();
        }

        @Override
        protected void onDraw(Canvas c) {
            float in = dash.getStrokeWidth() / 2f;
            float radius = ShoalPanelView.WIDE_RADIUS * getResources().getDisplayMetrics().density - in;
            r.set(in, in, getWidth() - in, getHeight() - in);
            c.drawRoundRect(r, radius, radius, dash);
            CharSequence s = TextUtils.ellipsize(text, tp, getWidth(), TextUtils.TruncateAt.END);
            float x = (getWidth() - tp.measureText(s, 0, s.length())) / 2f;
            Paint.FontMetrics fm = tp.getFontMetrics();
            c.drawText(s, 0, s.length(), x, getHeight() / 2f - (fm.ascent + fm.descent) / 2f, tp);
        }
    }

    /** ShoalEditCollapsedSlot: a free place of the collapsed panel, a dashed circle in Muted at FREE_SLOT_ALPHA. */
    static final class Slot extends View {
        private Paint dash;
        private final String description;

        Slot(Context c, ShoalEditParts.Pal pal, String description) {
            super(c);
            this.description = description;
            restyle(pal);
        }

        void restyle(ShoalEditParts.Pal pal) {
            dash = ShoalEditParts.dashed(getContext(), pal.muted);
            dash.setAlpha(Math.round(255 * ShoalEditParts.FREE_SLOT_ALPHA));
            invalidate();
        }

        @Override
        protected void onDraw(Canvas c) {
            float s = Math.min(getWidth(), getHeight());
            c.drawCircle(getWidth() / 2f, getHeight() / 2f, s / 2f - dash.getStrokeWidth() / 2f, dash);
        }

        @Override
        public void onInitializeAccessibilityNodeInfo(AccessibilityNodeInfo info) {
            super.onInitializeAccessibilityNodeInfo(info);
            info.setContentDescription(description);
        }
    }
}
