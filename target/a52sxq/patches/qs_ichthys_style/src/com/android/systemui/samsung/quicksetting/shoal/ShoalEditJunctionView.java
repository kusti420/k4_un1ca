package com.android.systemui.samsung.quicksetting.shoal;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.drawable.Drawable;
import android.view.View;
import android.view.accessibility.AccessibilityNodeInfo;

/**
 * A junction slot of the editor (ShoalEditJunction, ShoalEditTileGrid.kt:1240-1334). Its bounds are the whole scoop
 * (JUNCTION_SCOOP), like the live junction tile's. With a tile: the JUNCTION circle in TileOff with the 18 dp icon, a
 * 2 dp mark ring in the moat when selected, a dashed one when marked. Free: a dashed Muted circle (FREE_SLOT_ALPHA)
 * with a plus; marked, or the landing place of a drag: the junction mark (accent wash + dashed ring) with the plus in
 * the mark colour.
 */
final class ShoalEditJunctionView extends View {
    final int slot;
    /** The tile in the slot, or null when it is free. */
    ShoalEditTiles.Tile tile;
    boolean selected, marked, moving;

    private ShoalEditParts.Pal pal;
    private final Paint fill = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint ringPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint markFill = new Paint(Paint.ANTI_ALIAS_FLAG);
    private Paint dashMark, dashMuted;
    private Drawable icon;
    private Drawable iconSource;
    private final float density;

    ShoalEditJunctionView(Context c, int slot, ShoalEditParts.Pal pal) {
        super(c);
        this.slot = slot;
        density = c.getResources().getDisplayMetrics().density;
        ringPaint.setStyle(Paint.Style.STROKE);
        ringPaint.setStrokeWidth(ShoalEditParts.SELECTION_STROKE * density);
        setClickable(true);
        setFocusable(true);
        setHapticFeedbackEnabled(false);
        restyle(pal);
    }

    void restyle(ShoalEditParts.Pal pal) {
        this.pal = pal;
        fill.setColor(pal.tileOff);
        ringPaint.setColor(pal.accentGraphic);
        markFill.setColor(pal.accentGraphic);
        markFill.setAlpha(Math.round(255 * ShoalEditParts.MARK_FILL_ALPHA));
        dashMark = ShoalEditParts.dashed(getContext(), pal.accentGraphic);
        dashMuted = ShoalEditParts.dashed(getContext(), pal.muted);
        dashMuted.setAlpha(Math.round(255 * ShoalEditParts.FREE_SLOT_ALPHA));
        if (icon != null) icon.setTint(pal.onTileOff);
        invalidate();
    }

    void bind(ShoalEditTiles.Tile tile, boolean selected, boolean marked, boolean moving) {
        this.tile = tile;
        this.selected = selected;
        this.marked = marked;
        this.moving = moving;
        Drawable src = tile != null ? tile.icon : null;
        if (src != iconSource) {
            iconSource = src;
            icon = null;
            if (src != null) {
                Drawable.ConstantState cs = src.getConstantState();
                icon = (cs != null ? cs.newDrawable(getResources()) : src).mutate();
                ShoalIcons.finalFrame(icon);
                icon.setTint(pal.onTileOff);
            }
        }
        setSelected(selected);
        setLongClickable(tile != null && !moving);
        invalidate();
    }

    @Override
    protected void onDraw(Canvas c) {
        float cx = getWidth() / 2f, cy = getHeight() / 2f;
        float radius = ShoalPanelView.JUNCTION * density / 2f;
        // the moat between the circle and the scooped corners carries the rings
        float moat = radius + ShoalPanelView.JUNCTION_MOAT * density / 2f;
        boolean shown = tile != null && !moving;
        if (shown) {
            c.drawCircle(cx, cy, radius, fill);
            if (selected) {
                c.drawCircle(cx, cy, moat, ringPaint);
            } else if (marked) {
                c.drawCircle(cx, cy, moat, dashMark);
            }
            if (icon != null) {
                float s = ShoalPanelView.JUNCTION_ICON * density;
                ShoalIcons.paint(c, icon, cx, cy, s, density, pal.onTileOff);
            }
            return;
        }
        if (marked || moving) {
            // drawJunctionMark
            c.drawCircle(cx, cy, radius, markFill);
            c.drawCircle(cx, cy, radius - dashMark.getStrokeWidth() / 2f, dashMark);
        } else {
            c.drawCircle(cx, cy, radius - dashMuted.getStrokeWidth() / 2f, dashMuted);
        }
        float g = 16f * density;
        ShoalEditParts.glyph(c, getContext(), ShoalEditParts.PLUS, cx - g / 2f, cy - g / 2f, g,
                marked || moving ? pal.accentGraphic : pal.muted);
    }

    /** ichthys_qs_edit_junction_tile / _empty (ichthys_qs_edit_strings.xml:113-115). */
    @Override
    public void onInitializeAccessibilityNodeInfo(AccessibilityNodeInfo info) {
        super.onInitializeAccessibilityNodeInfo(info);
        boolean shown = tile != null && !moving;
        info.setContentDescription(shown ? ShoalPanelLabels.format("%1$s, junction %2$s", tile.label, slot + 1) : ShoalPanelLabels.format("Junction %1$s, empty", slot + 1));
        info.setSelected(selected);
        info.setClassName(android.widget.Button.class.getName());
    }
}
