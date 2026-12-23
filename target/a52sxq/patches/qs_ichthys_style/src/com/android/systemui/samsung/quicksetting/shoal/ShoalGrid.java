package com.android.systemui.samsung.quicksetting.shoal;

import android.content.Context;
import android.view.View;
import android.view.ViewGroup;

/**
 * One page of tiles, as IchthysOS ShoalTileGrid (ShoalTileGrid.kt:155-266) lays it out: a Column with SECTION_GAP
 * between the wide block (ShoalWideLayout, :277-316) and the honeycomb (HoneycombLayout, :943-967).
 * <ul>
 * <li>The first {@link #wideCount} children are the wide tiles, two per row (a lone last tile keeps half the width).
 * <li>The next {@code junctionAt.length} children are the tiles of the OCCUPIED junctions, child k in page-local
 * junction {@code junctionAt[k]} (ShoalJunctions numbering), each a JUNCTION_SCOOP square centred on its junction; they
 * come after the wide tiles so they draw, and take touches, above the scooped corners (:270-275). Only the wide tiles
 * next to an occupied junction are scooped (:184-189, :208-209).
 * <li>The rest are the honeycomb's cells: the circles, then (single page) the edit button as the next free cell
 * (LocalShoalTrailingCircle, :238-263), given the whole cell and drawing itself centred in it.
 * </ul>
 * It sits in the sheet (ShoalPanelView: the ground, its padding, the brightness slider above the tiles), so it has no
 * background or padding of its own.
 */
final class ShoalGrid extends ViewGroup {
    /** Wide tiles at the front of the children. */
    int wideCount;
    /** Page-local junction number of each junction child (the children right after the wide tiles). */
    int[] junctionAt = new int[0];

    private final float density;
    /** The heights now in force (ShoalPanelView.applyFit). */
    private ShoalFit fit;
    private int blockLeft, honeyLeft, honeyWidth, honeyTop, wideWidth, junctions;
    private int[] honey;

    ShoalGrid(Context context) {
        super(context);
        density = context.getResources().getDisplayMetrics().density;
        fit = ShoalFit.of(ShoalFit.NORMAL, density);
    }

    private int px(float dp) {
        return Math.round(dp * density);
    }

    void setFit(ShoalFit f) {
        if (f == fit) return;
        fit = f;
        requestLayout();
    }

    /** {big tiles, height of the circles} for ShoalFit, at a content {@code room} wide. */
    int[] fitPage(int room) {
        int n = getChildCount(), wide = Math.min(wideCount, n), cells = n - wide - Math.min(junctionAt.length, n - wide);
        return new int[] {wide, cells > 0 ? cells(cells, Math.min(room, ShoalPanelView.contentCapPx(getContext())))[1] : 0};
    }

    /** The same beside the big tiles, {@code perRow} circles to a row. */
    int[] fitBeside(int perRow) {
        int n = getChildCount(), wide = Math.min(wideCount, n), cells = n - wide - Math.min(junctionAt.length, n - wide);
        return new int[] {wide, cells > 0 ? besideCells(cells, perRow)[1] : 0};
    }

    /** Whether each big tile can show its name beside {@code perRow} circles to a row, in {@code room} px. */
    boolean namesFit(int room, int perRow, int sectionGap) {
        int n = getChildCount(), wide = Math.min(wideCount, n), cells = n - wide - Math.min(junctionAt.length, n - wide);
        if (wide == 0 || cells == 0) return true;
        int block = room - getPaddingLeft() - getPaddingRight() - besideWidth(perRow) - sectionGap;
        int tile = (block - px(ShoalPanelView.GAP)) / 2;
        for (int i = 0; i < wide; i++) {
            View c = getChildAt(i);
            if (c instanceof ShoalTileView && !((ShoalTileView) c).nameFits(tile)) return false;
        }
        return true;
    }

    private int[] besideCells(int cells, int perRow) {
        return ShoalLayout.honeycomb(ShoalLayout.honeycombRows(cells, perRow), cells, besideWidth(perRow),
                ShoalPanelView.CELL * density, px(ShoalPanelView.GAP), ShoalPanelView.OVERLAP * density, perRow);
    }

    private int besideWidth(int perRow) {
        return perRow * px(ShoalPanelView.CELL) + (perRow - 1) * px(ShoalPanelView.GAP);
    }

    private int[] cells(int cells, int inner) {
        return ShoalLayout.honeycomb(ShoalLayout.rows(cells), cells, inner,
                ShoalPanelView.CELL * density, px(ShoalPanelView.GAP), ShoalPanelView.OVERLAP * density);
    }

    /** Sets what the children are (see the class comment); call before adding them. */
    void setStructure(int wide, int[] junctionNumbers) {
        wideCount = Math.max(0, wide);
        junctionAt = junctionNumbers != null ? junctionNumbers : new int[0];
        requestLayout();
    }

    @Override
    protected void onMeasure(int widthSpec, int heightSpec) {
        int width = MeasureSpec.getSize(widthSpec);
        int room = Math.max(0, width - getPaddingLeft() - getPaddingRight());
        int inner = Math.min(room, ShoalPanelView.contentCapPx(getContext()));      // none in landscape
        int left = getPaddingLeft() + (room - inner) / 2;
        int n = getChildCount();
        int wide = Math.min(wideCount, n);
        junctions = Math.min(junctionAt.length, n - wide);
        int first = wide + junctions;
        int cells = n - first;
        int y = getPaddingTop();
        boolean rtl = getLayoutDirection() == LAYOUT_DIRECTION_RTL;

        // ShoalWideLayout (:283-294): tileWidth = (width - gap) / 2, rows of one height (WIDE_HEIGHT, or ShoalFit's)
        int gap = px(ShoalPanelView.GAP);                 // WIDE_GAP.roundToPx()
        int wideHeight = fit.wide, rowGap = fit.rowGap;
        // two columns (ShoalFit.perRow): the circles stand at the end side of the big tiles instead of under them
        boolean beside = fit.perRow > 0 && wide > 0 && cells > 0;
        int circles = beside ? besideWidth(fit.perRow) : inner;
        int block = beside ? Math.max(0, inner - circles - fit.sectionGap) : inner;
        blockLeft = left + (beside && rtl ? inner - block : 0);
        honeyLeft = left + (beside && !rtl ? inner - circles : 0);
        honeyWidth = circles;
        wideWidth = Math.max(0, (block - gap) / 2);
        float scoopRadius = ShoalPanelView.JUNCTION_SCOOP * density / 2f;   // JUNCTION_SCOOP.toPx() / 2f (:350)
        // large text in narrow tiles: one size for all of them, at which no label's longest word is cut
        float textScale = 1f;
        if (beside && wideWidth < ShoalTileView.NARROW * density) {
            for (int i = 0; i < wide; i++) if (getChildAt(i) instanceof ShoalTileView) {
                textScale = Math.min(textScale, ((ShoalTileView) getChildAt(i)).wordScale(wideWidth));
            }
        }
        int[] occupied = new int[junctions];
        System.arraycopy(junctionAt, 0, occupied, 0, junctions);
        for (int i = 0; i < wide; i++) {
            View c = getChildAt(i);
            c.measure(MeasureSpec.makeMeasureSpec(wideWidth, MeasureSpec.EXACTLY),
                    MeasureSpec.makeMeasureSpec(wideHeight, MeasureSpec.EXACTLY));
            if (c instanceof ShoalTileView) {
                ((ShoalTileView) c).setTextScale(textScale);
                int row = i / 2;
                boolean above = ShoalLayout.scooped(row - 1, occupied);
                boolean below = ShoalLayout.scooped(row, occupied);
                // the first tile of a row meets its junctions with its end-side corners (:210-212, :351)
                boolean innerOnRight = (i % 2 == 0) != rtl;
                float[] s = ShoalLayout.scoopCentres(wideWidth, wideHeight, gap, rowGap, innerOnRight);
                ((ShoalTileView) c).setShape(ShoalTileView.SHAPE_WIDE, above ? s[1] : Float.NaN,
                        below ? s[2] : Float.NaN, s[0], scoopRadius);
            }
        }
        int scoop = px(ShoalPanelView.JUNCTION_SCOOP);
        for (int i = wide; i < first; i++) {
            View c = getChildAt(i);
            c.measure(MeasureSpec.makeMeasureSpec(scoop, MeasureSpec.EXACTLY),
                    MeasureSpec.makeMeasureSpec(scoop, MeasureSpec.EXACTLY));
            if (c instanceof ShoalTileView) {
                ((ShoalTileView) c).setShape(ShoalTileView.SHAPE_JUNCTION, Float.NaN, Float.NaN, 0f, 0f);
            }
        }
        int blockBottom = y;
        if (wide > 0) {
            blockBottom = y + ShoalLayout.wideBlockHeight(wide, wideHeight, rowGap);
            y = blockBottom;
            if (cells > 0) y += fit.sectionGap;      // Column spacedBy(SECTION_GAP) (:182)
        }
        if (beside) y = getPaddingTop();
        honeyTop = y;
        if (cells > 0) {
            honey = beside ? besideCells(cells, fit.perRow) : cells(cells, inner);
            int cell = MeasureSpec.makeMeasureSpec(honey[0], MeasureSpec.EXACTLY);
            for (int i = first; i < n; i++) {
                View c = getChildAt(i);
                c.measure(cell, cell);
                if (c instanceof ShoalTileView) {
                    ((ShoalTileView) c).setShape(ShoalTileView.SHAPE_CIRCLE, Float.NaN, Float.NaN, 0f, 0f);
                }
            }
            y += honey[1];
        } else {
            honey = null;
        }
        if (beside) y = Math.max(y, blockBottom);
        setMeasuredDimension(width, y + getPaddingBottom());
    }

    int layoutGeneration;

    @Override
    protected void onLayout(boolean changed, int l, int t, int r, int b) {
        layoutGeneration++;
        int n = getChildCount();
        int wide = Math.min(wideCount, n);
        int first = Math.min(wide + junctions, n);
        int gap = px(ShoalPanelView.GAP);
        int wideHeight = fit.wide, rowGap = fit.rowGap;
        boolean rtl = getLayoutDirection() == LAYOUT_DIRECTION_RTL;
        for (int i = 0; i < wide; i++) {
            // placeRelative (:297-300): mirrored in right-to-left
            int col = rtl ? 1 - i % 2 : i % 2;
            int x = blockLeft + col * (wideWidth + gap);
            int y = getPaddingTop() + (i / 2) * (wideHeight + rowGap);
            getChildAt(i).layout(x, y, x + wideWidth, y + wideHeight);
        }
        int scoop = px(ShoalPanelView.JUNCTION_SCOOP);
        for (int i = wide; i < first; i++) {
            // the centre the scooped corners are cut around (:304-312; symmetric, so the same in right-to-left)
            float[] c = ShoalLayout.junctionCentre(junctionAt[i - wide], wideWidth, wideHeight, gap, rowGap);
            int x = blockLeft + Math.round(c[0] - scoop / 2f);
            int y = getPaddingTop() + Math.round(c[1] - scoop / 2f);
            getChildAt(i).layout(x, y, x + scoop, y + scoop);
        }
        int[] h = honey;
        if (h == null) return;
        for (int i = first; i < n; i++) {
            int k = 2 + 2 * (i - first);
            if (k + 1 >= h.length) break;
            View c = getChildAt(i);
            // mirrored in right-to-left like the big tiles (and the editor, ShoalEditBoxes.HoneyBox); IchthysOS keeps it
            // left-to-right (:895-896)
            int x = honeyLeft + (rtl ? honeyWidth - h[k] - h[0] : h[k]), y = honeyTop + h[k + 1];
            c.layout(x, y, x + h[0], y + h[0]);
        }
    }

    @Override
    public boolean hasOverlappingRendering() {
        return false;
    }
}
