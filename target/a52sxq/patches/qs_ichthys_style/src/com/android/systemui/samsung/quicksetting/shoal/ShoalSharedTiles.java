package com.android.systemui.samsung.quicksetting.shoal;

import android.graphics.Canvas;
import android.graphics.ColorFilter;
import android.graphics.PixelFormat;
import android.graphics.drawable.Drawable;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewParent;

import java.util.ArrayList;

/**
 * During a shade-to-QS drag, matching tile specs share a single rendered surface. Both real
 * views remain in their normal layout and keep their input, state callbacks and accessibility.
 * A drawable on their common ancestor can cross the two independently clipped tile containers.
 */
final class ShoalSharedTiles extends Drawable {
    private static final class Pair {
        ShoalTileView small, large;
        float x, y, w, h;
    }

    private final ArrayList<Pair> pairs = new ArrayList<>();
    private final int[] rowXY = new int[2], gridXY = new int[2], hostXY = new int[2];
    private ViewGroup host;
    private ShoalCollapsedRow row;
    private ShoalGrid grid;
    private float progress;
    private int count;
    private boolean drawing;
    private int rowGeneration, gridGeneration;

    void clear() {
        for (int i = 0; i < count; i++) restore(pairs.get(i));
        count = 0;
        if (host != null) host.getOverlay().remove(this);
        host = null;
        row = null;
        grid = null;
    }

    private static void restore(Pair pair) {
        pair.small.setInSharedLayer(false, null);
        pair.large.setInSharedLayer(false, null);
        pair.small = pair.large = null;
    }

    void update(ShoalCollapsedRow source, ShoalGrid target, float t, float gridOffset) {
        if (source != row || target != grid) {
            clear();
            if (source == null || target == null || !source.isAttachedToWindow() || !target.isAttachedToWindow()) return;
            for (ViewParent p = source.getParent(); p instanceof ViewGroup; p = p.getParent()) {
                for (ViewParent q = target.getParent(); q != null; q = q.getParent()) {
                    if (p == q) { host = (ViewGroup) p; break; }
                }
                if (host != null) break;
            }
            if (host == null) return;
            rowGeneration = gridGeneration = -1;
            row = source;
            grid = target;
            host.getOverlay().add(this);
        }
        if (host == null) return;

        boolean changed = progress != t;
        progress = t;
        if (rowGeneration != source.layoutGeneration || gridGeneration != target.layoutGeneration) {
            matchTiles(source, target);
            rowGeneration = source.layoutGeneration;
            gridGeneration = target.layoutGeneration;
            changed = true;
        }
        host.getLocationInWindow(hostXY);
        source.getLocationInWindow(rowXY);
        target.getLocationInWindow(gridXY);
        float startY = rowXY[1] - row.getTranslationY();
        float endY = gridXY[1] - gridOffset;
        for (int i = 0; i < count; i++) {
            Pair pair = pairs.get(i);
            ShoalTileView small = pair.small, large = pair.large;
            float x = ShoalMotion.lerp(rowXY[0] + small.getLeft(), gridXY[0] + large.getLeft(), t) - hostXY[0];
            float y = ShoalMotion.lerp(startY + small.getTop(), endY + large.getTop(), t) - hostXY[1];
            float w = ShoalMotion.lerp(small.getWidth(), large.getWidth(), t);
            float h = ShoalMotion.lerp(small.getHeight(), large.getHeight(), t);
            changed |= x != pair.x || y != pair.y || w != pair.w || h != pair.h;
            pair.x = x; pair.y = y; pair.w = w; pair.h = h;
        }
        if (changed) {
            setBounds(0, 0, host.getWidth(), host.getHeight());
            invalidateSelf();
        }
    }

    private void matchTiles(ShoalCollapsedRow source, ShoalGrid target) {
        for (int i = 0; i < count; i++) restore(pairs.get(i));
        count = 0;
        // Grid paint order keeps a junction over its neighbouring scooped pills.
        for (int i = 0; i < target.getChildCount(); i++) {
            View v = target.getChildAt(i);
            if (!(v instanceof ShoalTileView) || v.getWidth() == 0 || v.getHeight() == 0) continue;
            ShoalTileView large = (ShoalTileView) v;
            ShoalTileView small = matching(source, large);
            if (small == null || small.getWidth() == 0 || small.getHeight() == 0) continue;
            if (count == pairs.size()) pairs.add(new Pair());
            Pair pair = pairs.get(count++);
            pair.small = small;
            pair.large = large;
            small.setInSharedLayer(true, null);
            large.setInSharedLayer(true, this);
        }
    }

    private static ShoalTileView matching(ShoalCollapsedRow source, ShoalTileView destination) {
        for (int j = 0; j < source.getChildCount(); j++) {
            View v = source.getChildAt(j);
            if (!(v instanceof ShoalTileView)) continue;
            ShoalTileView small = (ShoalTileView) v;
            if (small.tile == destination.tile) return small;
            String spec = small.tile.getTileSpec();
            if (spec != null && spec.equals(destination.tile.getTileSpec())) return small;
        }
        return null;
    }

    void tileChanged() {
        // Drawing can itself change a glyph's bounds. Its current pixels are already being recorded.
        if (!drawing) invalidateSelf();
    }

    @Override public void draw(Canvas c) {
        drawing = true;
        try {
            for (int i = 0; i < count; i++) {
                Pair p = pairs.get(i);
                int save = c.save();
                c.translate(p.x, p.y);
                p.large.drawShared(c, p.w, p.h, progress);
                c.restoreToCount(save);
            }
        } finally {
            drawing = false;
        }
    }

    @Override public void setAlpha(int alpha) {}
    @Override public void setColorFilter(ColorFilter filter) {}
    @Override public int getOpacity() { return PixelFormat.TRANSLUCENT; }
}
