package com.android.systemui.samsung.quicksetting.shoal;

import android.content.Context;
import android.content.res.ColorStateList;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.DashPathEffect;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.drawable.GradientDrawable;
import android.graphics.drawable.InsetDrawable;
import android.graphics.drawable.RippleDrawable;
import android.view.View;

/**
 * The Shoal edit button, IchthysOS EditModeButton.kt (Shoal branch, :169-235; commit 8ecf960522bb "edit button in the
 * honeycomb, no footer row"):
 * <ul>
 * <li>In the honeycomb (single page; ShoalTileGrid.kt:238-263 LocalShoalTrailingCircle): it is given the whole cell and
 * draws a 44 dp circle centred in it, filled with the accent at alpha 0.14 inside a dashed accent ring (1.5 dp
 * stroke, 4 dp dash, 3 dp gap), the Edit glyph 20 dp in the accent.</li>
 * <li>{@link #compact} (the footer row, several pages): a 44 dp circle in Track with a 1 dp Hairline border, the glyph
 * 20 dp in the accent.</li>
 * </ul>
 * A tap opens the editor (EditModeButtonViewModel.onButtonClick; here ShoalEditor.open).
 */
final class ShoalEditButton extends View {
    /** EditModeButton.kt:172 the in-grid circle. */
    static final float SIZE = 44f;
    /** The footer-row circle: as Settings and Power beside it (EditModeButton.kt:172 has 32 dp in a pager row). */
    static final float COMPACT_SIZE = 44f;
    /** EditModeButton.kt:233 glyph sizes. */
    static final float ICON = 20f, COMPACT_ICON = 20f;
    /** EditModeButton.kt:192 accent.copy(alpha = 0.14f). */
    static final float FILL_ALPHA = 0.14f;
    /** EditModeButton.kt:202, :212-213 ring stroke and dashes. */
    static final float RING = 1.5f, DASH = 4f, DASH_GAP = 3f;
    /** EditModeButton.kt:197 compact border. */
    static final float BORDER = 1f;
    /** Material 3 pressed state layer opacity (the IconButton ripple). */
    private static final float PRESSED_ALPHA = 0.10f;

    /** The pager-row variant (EditModeButton compact = true). Set once, before it is shown. */
    boolean compact;

    private final ShoalPanelView panel;
    private final Paint fill = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint ring = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint ink = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Path glyph = editGlyph();
    private final GradientDrawable rippleMask = new GradientDrawable();
    private final RippleDrawable ripple;
    private final float density;

    ShoalEditButton(Context context, ShoalPanelView panel) {
        super(context);
        this.panel = panel;
        density = context.getResources().getDisplayMetrics().density;
        ink.setStyle(Paint.Style.FILL);
        fill.setStyle(Paint.Style.FILL);
        ring.setStyle(Paint.Style.STROKE);
        rippleMask.setShape(GradientDrawable.OVAL);
        rippleMask.setColor(0xFFFFFFFF);
        ripple = new RippleDrawable(ColorStateList.valueOf(0), null, rippleMask);
        setForeground(ripple);
        setClickable(true);
        setFocusable(true);
        setContentDescription(string("accessibility_quick_settings_edit", "Edit"));
        // EditModeButton.kt:182-183: a plain IconButton (no haptic); EditModeButtonViewModel: false taps ignored
        setOnClickListener(v -> {
            ShoalEditTooltip.dismiss(true);
            if (ShoalEditor.falseTap()) return;
            panel.onMain(() -> ShoalEditor.open(panel));
        });
        restyle();
    }

    void restyle() {
        // == COLORS ==
        // One UI has no accent here: Samsung's edit button is a header glyph in sec_qs_header_tint_color. The grid
        // cell is an inactive circle (qs_tile_round_background_off) with a dashed qs_tile_sub_label ring; the compact
        // one a frosted container with its hairline. Ripple: sec_qs_ripple_background.
        ShoalTheme t = panel.theme;
        ink.setColor(t.editGlyph);
        if (compact) {
            fill.setColor(t.editCompactFill);
            ring.setColor(t.editCompactRing);
            ring.setStrokeWidth(BORDER * density);
            ring.setPathEffect(null);
        } else {
            fill.setColor(t.editFill);
            ring.setColor(t.editRing);
            ring.setStrokeWidth(RING * density);
            ring.setPathEffect(new DashPathEffect(new float[] {DASH * density, DASH_GAP * density}, 0f));
        }
        ripple.setColor(ColorStateList.valueOf(t.buttonRipple));
        // == /COLORS ==
        invalidate();
    }

    /** The circle's diameter: SIZE (or COMPACT_SIZE), never more than the room given. */
    private float diameter() {
        float d = (compact ? COMPACT_SIZE : SIZE) * density;
        return Math.min(d, Math.min(getWidth(), getHeight()));
    }

    @Override
    protected void onSizeChanged(int w, int h, int ow, int oh) {
        super.onSizeChanged(w, h, ow, oh);
        float d = (compact ? COMPACT_SIZE : SIZE) * density;
        d = Math.min(d, Math.min(w, h));
        // the ripple stays on the drawn circle, not the whole cell
        int insetX = Math.max(0, Math.round((w - d) / 2f)), insetY = Math.max(0, Math.round((h - d) / 2f));
        ripple.setDrawableByLayerId(android.R.id.mask, new InsetDrawable(rippleMask, insetX, insetY, insetX, insetY));
        ripple.setHotspotBounds(insetX, insetY, w - insetX, h - insetY);
    }

    @Override
    protected void onDraw(Canvas c) {
        float w = getWidth(), h = getHeight();
        float d = diameter();
        if (d <= 0f) return;
        float cx = w / 2f, cy = h / 2f;
        c.drawCircle(cx, cy, d / 2f, fill);
        // compact: Modifier.border (stroke inside the circle); in grid: drawCircle(radius = (minDimension - w) / 2)
        float stroke = ring.getStrokeWidth();
        c.drawCircle(cx, cy, (d - stroke) / 2f, ring);
        float size = (compact ? COMPACT_ICON : ICON) * density;
        float s = size / EDIT_VIEWPORT;
        int save = c.save();
        c.translate(cx - size / 2f, cy - size / 2f);
        c.scale(s, s);
        c.drawPath(glyph, ink);
        c.restoreToCount(save);
    }

    @Override
    public CharSequence getAccessibilityClassName() {
        return android.widget.Button.class.getName();
    }

    private CharSequence string(String name, String fallback) {
        try {
            int id = getResources().getIdentifier(name, "string", getContext().getPackageName());
            if (id != 0) return getResources().getString(id);
        } catch (Throwable ignored) {
        }
        return fallback;
    }

    // --- the Edit glyph ----------------------------------------------------------------------------------------------

    /** Edit.kt:37-39 viewport. */
    private static final float EDIT_VIEWPORT = 960f;

    /** SystemUI common/ui/icons Edit (pods/common/ui/icons/src/api/Edit.kt:53-79), command for command. */
    private static Path editGlyph() {
        G g = new G();
        g.moveTo(160f, 840f);
        g.quadRel(-17f, 0f, -28.5f, -11.5f);
        g.reflQuadTo(120f, 800f);
        g.vRel(-97f);
        g.quadRel(0f, -16f, 6f, -30.5f);
        g.reflQuadRel(17f, -25.5f);
        g.lineRel(505f, -504f);
        g.quadRel(12f, -11f, 26.5f, -17f);
        g.reflQuadRel(30.5f, -6f);
        g.quadRel(16f, 0f, 31f, 6f);
        g.reflQuadRel(26f, 18f);
        g.lineRel(55f, 56f);
        g.quadRel(12f, 11f, 17.5f, 26f);
        g.reflQuadRel(5.5f, 30f);
        g.quadRel(0f, 16f, -5.5f, 30.5f);
        g.reflQuadTo(817f, 313f);
        g.lineTo(313f, 817f);
        g.quadRel(-11f, 11f, -25.5f, 17f);
        g.reflQuadRel(-30.5f, 6f);
        g.hRel(-97f);
        g.close();
        g.moveRel(544f, -528f);
        g.lineRel(56f, -56f);
        g.lineRel(-56f, -56f);
        g.lineRel(-56f, 56f);
        g.lineRel(56f, 56f);
        g.close();
        return g.path;
    }

    /** Compose PathBuilder semantics for the commands Edit.kt uses (reflective quads mirror the last control point). */
    private static final class G {
        final Path path = new Path();
        float x, y, sx, sy, cx, cy;
        boolean lastQuad;

        void moveTo(float ax, float ay) {
            path.moveTo(ax, ay);
            x = sx = ax;
            y = sy = ay;
            lastQuad = false;
        }

        void moveRel(float dx, float dy) {
            moveTo(x + dx, y + dy);
        }

        void lineTo(float ax, float ay) {
            path.lineTo(ax, ay);
            x = ax;
            y = ay;
            lastQuad = false;
        }

        void lineRel(float dx, float dy) {
            lineTo(x + dx, y + dy);
        }

        void vRel(float dy) {
            lineTo(x, y + dy);
        }

        void hRel(float dx) {
            lineTo(x + dx, y);
        }

        void quadTo(float c1x, float c1y, float ax, float ay) {
            path.quadTo(c1x, c1y, ax, ay);
            cx = c1x;
            cy = c1y;
            x = ax;
            y = ay;
            lastQuad = true;
        }

        void quadRel(float c1x, float c1y, float dx, float dy) {
            quadTo(x + c1x, y + c1y, x + dx, y + dy);
        }

        void reflQuadTo(float ax, float ay) {
            float c1x = lastQuad ? 2 * x - cx : x, c1y = lastQuad ? 2 * y - cy : y;
            quadTo(c1x, c1y, ax, ay);
        }

        void reflQuadRel(float dx, float dy) {
            reflQuadTo(x + dx, y + dy);
        }

        void close() {
            path.close();
            x = sx;
            y = sy;
            lastQuad = false;
        }
    }
}
