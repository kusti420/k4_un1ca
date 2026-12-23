package com.android.systemui.samsung.quicksetting.shoal;

import android.animation.ValueAnimator;
import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.RectF;
import android.graphics.drawable.Drawable;
import android.text.Layout;
import android.text.StaticLayout;
import android.text.TextPaint;
import android.text.TextUtils;
import android.util.TypedValue;
import android.view.View;
import android.view.accessibility.AccessibilityNodeInfo;

/**
 * One tile of the editor, drawn as IchthysOS draws it there (ShoalEditTileGrid.kt): a big tile
 * (ShoalEditWideTile :1085-1178: TileOff surface, 36 dp icon box with the 20 dp icon, 6 dp gap, 14 sp SemiBold label,
 * no subtitle), a circle (ShoalEditCircleTile :1180-1238: TileOff circle, 20 dp icon), a tray tile (ShoalEditTrayTile
 * :1586-1633: 62 dp column, 48 dp circle, 6 dp gap, label 10.5 sp / 13 sp mono, two lines) or a circle of the collapsed
 * panel. While it is the tile being dragged ({@link #moving}) it is only the mark of where it would land; when selected
 * the 2 dp accent ring sits 2 dp outside it (drawSelectionRing :2048-2062), so its parent does not clip children.
 * Moves to a new place slide with the editor's spring (animatePlacement :2070-2092).
 */
final class ShoalEditTileView extends View {
    static final int WIDE = 0, CIRCLE = 1, TRAY = 2;

    final int kind;
    final ShoalEditTiles.Tile tile;
    boolean selected, moving;
    String description;

    private ShoalEditParts.Pal pal;
    private final Paint fill = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint ring = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint markFill = new Paint(Paint.ANTI_ALIAS_FLAG);
    private Paint dash;
    private float labelCentre;
    private final TextPaint labelPaint = new TextPaint(Paint.ANTI_ALIAS_FLAG);
    private Drawable icon;
    /** The tile's icon / label this view last took (the catalog fills them in after the view may exist). */
    private Drawable iconSource;
    private CharSequence labelSource;
    private StaticLayout labelLayout;
    private int labelWidth = -1;
    private final RectF r = new RectF();
    private final float density;
    /** Set by the box that holds the tile (ShoalEditParts.Names): 0 = the name as at text size 1.0. */
    private float nameSize;
    /** Tray only: the common size, which gives the row its height. */
    private float rowSize;
    private int nameWidth;
    private float namePad = ShoalPanelView.WIDE_PADDING, nameTarget = ShoalPanelView.WIDE_ICON_TARGET;

    /**
     * ShoalScoopedShape (ShoalTileGrid.kt:328-366) of a big tile: discs of JUNCTION_SCOOP cut out of its inner corners
     * above / below where a junction is; in the editor every junction is drawn, free or not (ShoalEditTileGrid.kt:762-771).
     */
    private boolean scoopAbove, scoopBelow, innerOnEnd;
    private final Path shape = new Path(), scoops = new Path();
    private boolean shapeDirty = true;

    // animatePlacement
    private boolean placed;
    private int lastLeft, lastTop;
    private ValueAnimator slide;

    ShoalEditTileView(Context c, int kind, ShoalEditTiles.Tile tile, ShoalEditParts.Pal pal) {
        super(c);
        this.kind = kind;
        this.tile = tile;
        density = c.getResources().getDisplayMetrics().density;
        ring.setStyle(Paint.Style.STROKE);
        ring.setStrokeWidth(dp(ShoalEditParts.SELECTION_STROKE));
        setClickable(true);
        setFocusable(true);
        // Compose's long press starts the drag without a haptic (detectDragGesturesAfterLongPress)
        setHapticFeedbackEnabled(false);
        if (kind == WIDE) {
            labelPaint.setTypeface(ShoalEditParts.text(ShoalEditParts.SEMI_BOLD));
        } else if (kind == TRAY) {
            labelPaint.setTypeface(ShoalEditParts.mono(ShoalEditParts.NORMAL));
        }
        syncTile();
        if (kind == WIDE) labelCentre = (labelPaint.ascent() + labelPaint.descent()) / 2f;
        restyle(pal);
    }

    private float dp(float v) {
        return v * density;
    }

    private float sp(float v) {
        return TypedValue.applyDimension(TypedValue.COMPLEX_UNIT_SP, v, getResources().getDisplayMetrics());
    }

    void restyle(ShoalEditParts.Pal pal) {
        this.pal = pal;
        fill.setColor(pal.tileOff);
        ring.setColor(pal.accentGraphic);
        markFill.setColor(pal.accentGraphic);
        markFill.setAlpha(Math.round(255 * ShoalEditParts.MARK_FILL_ALPHA));
        dash = ShoalEditParts.dashed(getContext(), pal.accentGraphic);
        labelPaint.setColor(kind == TRAY ? pal.label : pal.onTileOff);
        if (icon != null) icon.setTint(pal.onTileOff);
        labelLayout = null;
        invalidate();
    }

    private float textSize() {
        return nameSize > 0f ? nameSize
                : sp(kind == WIDE ? ShoalEditParts.Names.WIDE_SP : ShoalEditParts.Names.TRAY_SP);
    }

    private boolean applyTextSize() {
        float size = textSize();
        if (size == labelPaint.getTextSize()) return false;
        labelPaint.setTextSize(size);
        if (kind == WIDE) labelCentre = (labelPaint.ascent() + labelPaint.descent()) / 2f;
        labelLayout = null;
        return true;
    }

    /** From the holding box's measure: the size all its names share, and this tile's room for it. */
    void fitName(float size, int width, float pad, float target) {
        if (size == nameSize && width == nameWidth && pad == namePad && target == nameTarget && !applyTextSize()) return;
        nameSize = size;
        nameWidth = width;
        namePad = pad;
        nameTarget = target;
        applyTextSize();
        labelLayout = null;
        forceLayout();
        invalidate();
    }

    /** Takes the tile's icon and label again if they changed. */
    void syncTile() {
        // Both pages retain views across font changes even when the tile label is identical.
        if ((kind == WIDE || kind == TRAY) && applyTextSize()) {
            // the shared size is the box's to choose again
            requestLayout();
            invalidate();
        }
        if (tile.icon != iconSource) {
            iconSource = tile.icon;
            icon = null;
            if (tile.icon != null) {
                Drawable.ConstantState cs = tile.icon.getConstantState();
                icon = (cs != null ? cs.newDrawable(getResources()) : tile.icon).mutate();
                ShoalIcons.finalFrame(icon);
                if (pal != null) icon.setTint(pal.onTileOff);
            }
            invalidate();
        }
        if (tile.label != labelSource) {
            labelSource = tile.label;
            labelLayout = null;
            requestLayout();
            invalidate();
        }
    }

    void setScoops(boolean above, boolean below, boolean innerOnEnd) {
        if (above == scoopAbove && below == scoopBelow && innerOnEnd == this.innerOnEnd) return;
        scoopAbove = above;
        scoopBelow = below;
        this.innerOnEnd = innerOnEnd;
        shapeDirty = true;
        invalidate();
    }

    /** The tile's outline (round rect less the scoops) and the scoops alone, for a w x h tile. */
    private void buildShape(float w, float h) {
        if (!shapeDirty && shapeW == w && shapeH == h) return;
        shapeDirty = false;
        shapeW = w;
        shapeH = h;
        float radius = Math.min(dp(ShoalPanelView.WIDE_RADIUS), Math.min(w, h) / 2f);
        shape.reset();
        r.set(0, 0, w, h);
        shape.addRoundRect(r, radius, radius, Path.Direction.CW);
        scoops.reset();
        if (!scoopAbove && !scoopBelow) return;
        float halfGap = Math.round(dp(ShoalPanelView.GAP)) / 2f;
        float scoopRadius = dp(ShoalPanelView.JUNCTION_SCOOP) / 2f;
        boolean innerOnRight = innerOnEnd == (getLayoutDirection() != LAYOUT_DIRECTION_RTL);
        float cx = innerOnRight ? w + halfGap : -halfGap;
        float fullHeight = Math.round(dp(ShoalPanelView.WIDE_HEIGHT));
        if (scoopAbove) scoops.addCircle(cx, -halfGap, scoopRadius, Path.Direction.CW);
        if (scoopBelow) scoops.addCircle(cx, fullHeight + halfGap, scoopRadius, Path.Direction.CW);
        shape.op(scoops, Path.Op.DIFFERENCE);
    }

    private float shapeW = -1, shapeH = -1;

    void setState(boolean selected, boolean moving) {
        if (this.selected == selected && this.moving == moving) return;
        this.selected = selected;
        this.moving = moving;
        setSelected(selected);
        invalidate();
    }

    /** As fitName for the tray, whose rows keep the height of the common size under a name that shrank. */
    void fitTrayName(float size, float common, int width) {
        if (common != rowSize) {
            rowSize = common;
            forceLayout();
        }
        fitName(size, width, ShoalPanelView.WIDE_PADDING, ShoalPanelView.WIDE_ICON_TARGET);
    }

    /** The circle of a tray tile: 48 dp at the top centre of its 62 dp column. */
    float circleSize() {
        return dp(ShoalPanelView.CELL);
    }

    @Override
    protected void onMeasure(int w, int h) {
        if (kind == TRAY) {
            // circle, 6 dp, two 13 sp lines
            int width = nameSize > 0f ? nameWidth : Math.round(dp(ShoalEditParts.TRAY_ITEM_WIDTH));
            int height = Math.round(circleSize() + dp(6f) + 2 * trayLine(rowSize));
            setMeasuredDimension(resolveSize(width, w), resolveSize(height, h));
            return;
        }
        super.onMeasure(w, h);
    }

    /** The line height of a tray name of this size: 13 sp at the user's size, 0 for that. */
    private float trayLine(float size) {
        return size > 0f ? sp(13f) * size / sp(ShoalEditParts.Names.TRAY_SP) : sp(13f);
    }

    @Override
    protected void onDraw(Canvas c) {
        float w = getWidth(), h = getHeight();
        if (kind == WIDE) {
            float radius = dp(ShoalPanelView.WIDE_RADIUS);
            buildShape(w, h);
            if (moving) {
                // :1105-1117 the place it would land: accent wash and dashed outline of the tile's shape
                c.drawPath(shape, markFill);
                c.drawPath(shape, dash);
                return;
            }
            if (selected) {
                // the ring stops at the scoops instead of running through the junctions (:1131-1141)
                int save = c.save();
                if (!scoops.isEmpty()) c.clipOutPath(scoops);
                ring(c, w, h, radius);
                c.restoreToCount(save);
            }
            c.drawPath(shape, fill);
            float pad = dp(namePad);
            float box = dp(nameTarget);
            float ic = dp(ShoalPanelView.ICON);
            boolean rtl = getLayoutDirection() == LAYOUT_DIRECTION_RTL;
            // icon at the start of its 36 dp box (contentAlignment CenterStart), vertically centred
            float iconLeft = rtl ? w - pad - ic : pad;
            drawIcon(c, iconLeft, (h - ic) / 2f, ic);
            float textStart = pad + box + dp(ShoalPanelView.WIDE_ICON_TEXT_GAP);
            float avail = Math.max(0f, w - textStart - pad);
            if (nameSize > 0f) {
                // large text: the pill's height holds two lines of the name, broken between words
                int lw = Math.max(1, (int) avail);
                if (labelLayout == null || labelWidth != lw) {
                    labelWidth = lw;
                    labelLayout = ShoalEditParts.Names.layout(
                            ShoalEditParts.Names.shorten(tile.label, labelPaint, lw), labelPaint, lw, 0f,
                            Layout.Alignment.ALIGN_NORMAL, rtl);
                }
                int save = c.save();
                c.translate(rtl ? w - textStart - lw : textStart, (h - labelLayout.getHeight()) / 2f);
                labelLayout.draw(c);
                c.restoreToCount(save);
                return;
            }
            CharSequence label = TextUtils.ellipsize(tile.label, labelPaint, avail, TextUtils.TruncateAt.END);
            float base = h / 2f - labelCentre;
            float tx = rtl ? w - textStart - labelPaint.measureText(label, 0, label.length()) : textStart;
            c.drawText(label, 0, label.length(), tx, base, labelPaint);
            return;
        }
        float size = kind == TRAY ? circleSize() : Math.min(w, h);
        float cx = w / 2f, cy = kind == TRAY ? size / 2f : h / 2f;
        float radius = size / 2f;
        if (moving && kind != TRAY) {
            // drawJunctionMark (:2064-2068): accent wash and a dashed ring of the circle
            c.drawCircle(cx, cy, radius, markFill);
            c.drawCircle(cx, cy, radius - dash.getStrokeWidth() / 2f, dash);
            return;
        }
        if (selected && kind != TRAY) ring(c, w, h, radius);
        c.drawCircle(cx, cy, radius, fill);
        float ic = dp(ShoalPanelView.ICON);
        drawIcon(c, cx - ic / 2f, cy - ic / 2f, ic);
        if (kind == TRAY) {
            int lw = Math.max(1, Math.round(w));
            if (labelLayout == null || labelWidth != lw) {
                labelWidth = lw;
                float extra = trayLine(nameSize) - (labelPaint.descent() - labelPaint.ascent());
                labelLayout = nameSize > 0f
                        ? ShoalEditParts.Names.layout(
                                ShoalEditParts.Names.shorten(tile.label, labelPaint, lw), labelPaint, lw, extra,
                                Layout.Alignment.ALIGN_CENTER, false)
                        : StaticLayout.Builder.obtain(tile.label, 0, tile.label.length(), labelPaint, lw)
                                .setAlignment(Layout.Alignment.ALIGN_CENTER)
                                .setMaxLines(2)
                                .setEllipsize(TextUtils.TruncateAt.END)
                                .setIncludePad(false)
                                .setLineSpacing(extra, 1f)
                                .build();
            }
            int save = c.save();
            c.translate(0, size + dp(6f));
            labelLayout.draw(c);
            c.restoreToCount(save);
        }
    }

    /** drawSelectionRing: SELECTION_STROKE wide, SELECTION_GAP outside the tile, corner = tile corner + out. */
    private void ring(Canvas c, float w, float h, float cornerRadius) {
        float out = dp(ShoalEditParts.SELECTION_GAP) + ring.getStrokeWidth() / 2f;
        r.set(-out, -out, w + out, h + out);
        c.drawRoundRect(r, cornerRadius + out, cornerRadius + out, ring);
    }

    private void drawIcon(Canvas c, float x, float y, float size) {
        if (icon == null) return;
        ShoalIcons.paint(c, icon, x + size / 2f, y + size / 2f, size, density,
                pal != null ? pal.onTileOff : 0xffffffff);
    }

    // --- animatePlacement ------------------------------------------------------------------------------------------

    @Override
    protected void onLayout(boolean changed, int left, int top, int right, int bottom) {
        super.onLayout(changed, left, top, right, bottom);
        if (placed && (left != lastLeft || top != lastTop)) {
            // offset back to where it was, then the offset animates away (the first placement does not animate)
            float fromX = getTranslationX() + lastLeft - left;
            float fromY = getTranslationY() + lastTop - top;
            if (slide != null) slide.cancel();
            setTranslationX(fromX);
            setTranslationY(fromY);
            slide = ValueAnimator.ofFloat(1f, 0f);
            slide.setDuration(ShoalEditParts.SPRING_MS);
            slide.setInterpolator(f -> ShoalEditParts.SPRING.getInterpolation(f));
            slide.addUpdateListener(a -> {
                float k = (float) a.getAnimatedValue();
                setTranslationX(fromX * k);
                setTranslationY(fromY * k);
            });
            slide.start();
        }
        placed = true;
        lastLeft = left;
        lastTop = top;
    }

    @Override
    protected void onDetachedFromWindow() {
        if (slide != null) slide.cancel();
        setTranslationX(0f);
        setTranslationY(0f);
        super.onDetachedFromWindow();
    }

    @Override
    public void onInitializeAccessibilityNodeInfo(AccessibilityNodeInfo info) {
        super.onInitializeAccessibilityNodeInfo(info);
        info.setContentDescription(description != null ? description : tile.label);
        info.setSelected(selected);
        info.setClassName(android.widget.Button.class.getName());
    }
}
