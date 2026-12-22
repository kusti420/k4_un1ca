package com.android.systemui.samsung.quicksetting.shoal;

import android.content.ContentResolver;
import android.content.Context;
import android.content.res.Configuration;
import android.database.ContentObserver;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.provider.Settings;
import android.util.Log;
import android.view.View;
import android.view.ViewGroup;

import com.android.systemui.plugins.qs.QSTile;
import com.android.systemui.qs.QSHost;

import java.util.ArrayList;
import java.util.Collection;
import java.util.IdentityHashMap;
import java.util.List;

/**
 * The Shoal collapsed panel: IchthysOS QuickQuickSettings in the Shoal style (QuickQuickSettings.kt:45-124) — rows
 * of {@link ShoalCollapsedTiles#columns} equal cells {@link #SPACING} apart, each {@link #CELL_HEIGHT} tall with a
 * {@link #CIRCLE} circle tile (ShoalTileView, SHAPE_CIRCLE) centred in it. Which tiles: {@link ShoalCollapsedTiles}.
 * The tiles' palette, main-thread hop and actions are the expanded Shoal panel's (the live ShoalPanelView), so the
 * row is only ever built next to one. Everything here runs on the main thread unless said otherwise.
 */
final class ShoalCollapsedRow extends ViewGroup implements QSHost.Callback {
    // IchthysOS metrics (dp)
    /** ShoalQs.COLLAPSED_CIRCLE (ShoalTileGrid.kt:123). */
    static final float CIRCLE = 40f;
    /** CollapsedCellHeight (QuickQuickSettings.kt:124). */
    static final float CELL_HEIGHT = 44f;
    /** VerticalSpannedGrid columnSpacing / rowSpacing (QuickQuickSettings.kt:70-71). */
    static final float SPACING = 4f;
    /** qs_horizontal_margin = notification_side_paddings_single (dimens.xml:314,719) + notification_panel_margin_horizontal 0 (dimens.xml:627). */
    static final float SIDE_MARGIN = 16f;
    /** qqsLayoutPaddingBottom (ShadeScene.kt:387). */
    static final float BOTTOM_PADDING = 16f;

    private final ShoalPanelView panel;
    private final QSHost host;
    private final float density;
    private final Handler main = new Handler(Looper.getMainLooper());
    private final ArrayList<ShoalTileView> tiles = new ArrayList<>();
    private final ContentObserver observer;

    private boolean started;
    private ContentResolver layoutResolver;
    private String lastPicks;
    private int layoutUserId = -1;
    private boolean listening;
    /** Shade showing (the collapsed panel is on screen at all); false until the shade says otherwise. */
    private boolean shown;
    /** Quick Settings expansion, 0 = collapsed panel, 1 = Quick Settings fully open. */
    private float expansion;
    private int columns = ShoalCollapsedTiles.COLUMNS_DEFAULT;
    private int rows = ShoalCollapsedTiles.ROWS_DEFAULT;
    /** onVisibilityAggregated: this row and all its ancestors visible and attached. */
    private boolean aggregatedVisible;
    private final int[] loc = new int[2];

    ShoalCollapsedRow(Context context, ShoalPanelView panel, QSHost host) {
        super(context);
        this.panel = panel;
        this.host = host;
        density = context.getResources().getDisplayMetrics().density;
        observer = new ContentObserver(main) {
            @Override
            public void onChange(boolean selfChange) {
                panel.onMain(ShoalCollapsedRow.this::rebuild);
            }
        };
        setClipChildren(false);
        setClipToPadding(false);
        setFocusable(false);
    }

    private int px(float dp) {
        return Math.round(dp * density);
    }

    // --- lifecycle ---------------------------------------------------------------------------------------------------

    void start() {
        if (started) return;
        started = true;
        host.addCallback(this);
        rebuild();
        apply();
    }

    // == COLORS ==
    /** The panel's palette changed: recolour the circles (ShoalCollapsed.restyle). */
    void restyle() {
        for (int i = 0; i < tiles.size(); i++) tiles.get(i).restyle();
    }
    // == /COLORS ==

    /** Idempotent. */
    void release() {
        if (!started) return;
        started = false;
        try {
            host.removeCallback(this);
        } catch (Throwable t) {
            Log.w(ShoalQs.TAG, "collapsed: removeCallback", t);
        }
        bindLayout(null);
        forgetLayout();
        for (int i = 0; i < tiles.size(); i++) drop(tiles.get(i), true);
        tiles.clear();
        listening = false;
        removeAllViews();
        Log.i(ShoalQs.TAG, "collapsed: released");
    }

    private void drop(ShoalTileView v, boolean stopListening) {
        v.released = true;
        try {
            v.tile.removeCallback(v);
            if (stopListening && listening) v.tile.setListening(this, false);
        } catch (Throwable t) {
            Log.w(ShoalQs.TAG, "collapsed: tile drop", t);
        }
    }

    // --- tiles -------------------------------------------------------------------------------------------------------

    @Override
    public void onTilesChanged() {
        panel.onMain(this::rebuild);
    }

    private void bindLayout(ContentResolver cr) {
        if (layoutResolver == cr) return;
        try {
            if (layoutResolver != null) layoutResolver.unregisterContentObserver(observer);
        } catch (Throwable t) {
            Log.w(ShoalQs.TAG, "collapsed: unregister observer", t);
        }
        layoutResolver = null;
        if (cr == null) return;
        try {
            cr.registerContentObserver(Settings.Secure.getUriFor(ShoalCollapsedTiles.KEY_TILES), false, observer);
            cr.registerContentObserver(Settings.Secure.getUriFor(ShoalCollapsedTiles.KEY_COLUMNS), false, observer);
            cr.registerContentObserver(Settings.System.getUriFor(ShoalCollapsedTiles.KEY_ROWS), false, observer);
            layoutResolver = cr;
        } catch (Throwable t) {
            // Registration can stop after any of the three keys. Retry the whole set.
            ShoalGridKeys.unwatch(cr, observer);
            panel.retryTiles();
            Log.w(ShoalQs.TAG, "collapsed: settings observer", t);
        }
    }

    private void forgetLayout() {
        lastPicks = null;
        layoutUserId = -1;
        columns = ShoalCollapsedTiles.COLUMNS_DEFAULT;
        rows = ShoalCollapsedTiles.ROWS_DEFAULT;
    }

    private static int dimension(String value) {
        if (value != null) try {
            return Integer.parseInt(value);
        } catch (NumberFormatException ignored) {
            // Keep Settings.getInt's default for a malformed stored number.
        }
        return ShoalCollapsedTiles.UNSET;
    }

    private void readLayout(ContentResolver cr) {
        int user = panel.tileUser;
        if (layoutUserId != user) forgetLayout();
        try {
            String picks = ShoalTileStore.readChecked(cr, user, ShoalCollapsedTiles.KEY_TILES);
            int width = dimension(ShoalTileStore.readChecked(cr, user, ShoalCollapsedTiles.KEY_COLUMNS));
            // Row count is in System, not Secure. Confirm a null read for this foreground user.
            String height = Settings.System.getString(cr, ShoalCollapsedTiles.KEY_ROWS);
            if (height == null) {
                Bundle args = new Bundle();
                args.putInt("_user", user);
                Bundle result = cr.call(Settings.System.CONTENT_URI, "GET_system", ShoalCollapsedTiles.KEY_ROWS, args);
                if (result == null || !result.containsKey("value")) throw new IllegalStateException("Rows unavailable");
                height = (String) result.get("value");
            }
            lastPicks = picks;
            columns = ShoalCollapsedTiles.columns(width);
            rows = ShoalCollapsedTiles.rows(dimension(height));
            layoutUserId = user;
        } catch (Throwable t) {
            // Reuse only the same user's complete layout, filtered against the current host below.
            panel.retryTiles();
            Log.w(ShoalQs.TAG, "collapsed: settings read", t);
        }
    }

    void retireTiles() {
        forgetLayout();
        for (int i = 0; i < tiles.size(); i++) tiles.get(i).retire();
    }

    private void rebuild() {
        if (!started) return;
        Context layoutUser = panel.tileContext();
        if (layoutUser == null) return;
        ArrayList<QSTile> current = new ArrayList<>();
        ArrayList<String> specs = new ArrayList<>();
        try {
            Collection<?> c = host.getTiles();
            if (c != null) {
                for (Object o : c) {
                    if (!(o instanceof QSTile)) continue;
                    QSTile tile = (QSTile) o;
                    String spec = tile.getTileSpec();
                    if (spec == null || specs.contains(spec)) continue;
                    current.add(tile);
                    specs.add(spec);
                }
            }
        } catch (Throwable t) {
            panel.retryTiles();
            Log.e(ShoalQs.TAG, "collapsed: getTiles failed", t);
            return;
        }
        ContentResolver cr = layoutUser.getContentResolver();
        bindLayout(cr);
        readLayout(cr);
        List<String> picked = ShoalCollapsedTiles.decode(lastPicks);
        int[] chosen = ShoalCollapsedTiles.select(picked, specs, columns, rows);

        IdentityHashMap<QSTile, ShoalTileView> old = new IdentityHashMap<>();
        for (int i = 0; i < tiles.size(); i++) old.put(tiles.get(i).tile, tiles.get(i));
        ArrayList<ShoalTileView> next = new ArrayList<>(chosen.length);
        for (int i = 0; i < chosen.length; i++) {
            QSTile tile = current.get(chosen[i]);
            ShoalTileView v = old.remove(tile);
            boolean replacing = v != null && v.released;
            if (v != null && v.released) {
                if (!v.canReplace()) {
                    next.add(v);
                    continue;
                }
                drop(v, false);
                v = null;
            }
            if (v == null) {
                v = new ShoalTileView(getContext(), panel, tile, false, replacing);
                v.onShade = true;
                if (!v.canReplace()) {
                    v.retire();
                    next.add(v);
                    continue;
                }
                try {
                    QSTile.State s = v.initialState();
                    if (s != null) v.apply(s.copy());
                } catch (Throwable t) {
                    // A reused view never runs setup again. Subscribe even if the first snapshot failed.
                    Log.w(ShoalQs.TAG, "collapsed: initial tile state", t);
                }
                try {
                    tile.addCallback(v);
                    if (listening) tile.setListening(this, true);
                } catch (Throwable t) {
                    Log.w(ShoalQs.TAG, "collapsed: tile setup " + tile.getTileSpec(), t);
                }
            }
            next.add(v);
        }
        for (ShoalTileView v : old.values()) drop(v, true);
        tiles.clear();
        tiles.addAll(next);
        removeAllViews();
        for (int i = 0; i < next.size(); i++) addView(next.get(i));
        requestLayout();
        Log.i(ShoalQs.TAG, "collapsed: tiles=" + next.size() + " columns=" + columns + " rows=" + rows
                + (picked.isEmpty() ? " (automatic)" : " (picked " + picked.size() + ")"));
    }

    // --- shade -------------------------------------------------------------------------------------------------------

    /** Quick Settings expansion, 0 = only the collapsed panel, 1 = Quick Settings fully open. */
    void setExpansion(float f) {
        if (f == expansion) return;
        expansion = f;
        apply();
    }

    /** Whether the shade (and with it the collapsed panel) is on screen. */
    void setShown(boolean on) {
        if (on == shown) return;
        shown = on;
        apply();
    }

    // == MOTION ==
    /** Raw shade fraction (SecQSPanelComposeAdapter.qqsExpansionFraction), from ShoalPanelView.syncExpansion. */
    private float shade = 1f;
    /** Samsung's open progress of its collapsed tiles at {@link #shade} (ShoalMotion.openProgress), 1 = at rest. */
    private float open = 1f;
    private float yDiff = -1f;
    private float revealTop, revealPanelHeight;
    private int revealRowHeight;
    private com.android.systemui.shade.NotificationPanelViewController npvc;
    private boolean npvcLooked;

    /** The shade fraction changed (0 = closed, 1 = down). */
    void setShade(float s) {
        if (s == shade) return;
        shade = s;
        apply();
    }

    /** Capture layout at the start of a pull so a changing max shade height cannot reverse it. */
    private float openProgress() {
        if (com.android.systemui.qs.animator.QsAnimatorState.state == 1) return open;
        if (shade <= 0f || shade >= 1f) {
            revealPanelHeight = 0f;
            return ShoalMotion.clean(shade);
        }
        if (!(revealPanelHeight > 0f) || revealRowHeight != getHeight()) {
            if (getHeight() == 0 || !isAttachedToWindow()) return ShoalMotion.travel(shade);
            int id = getResources().getIdentifier("qs_open_anim_y_diff", "dimen", getContext().getPackageName());
            yDiff = id != 0 ? getResources().getDimensionPixelSize(id) : px(12f);
            com.android.systemui.shade.NotificationPanelViewController controller = npvc();
            revealPanelHeight = controller == null ? 0f : controller.getMaxPanelHeight();
            if (!(revealPanelHeight > 0f)) revealPanelHeight = getRootView().getHeight();
            revealRowHeight = getHeight();
            revealTop = relativeTop();
        }
        return ShoalMotion.rowReveal(shade, revealTop, revealRowHeight, yDiff, revealPanelHeight);
    }

    /** LegacyQsOpenAnimator.getRelativePositionInt (:164): the tops up to NotificationsQuickSettingsContainer. */
    private int relativeTop() {
        int y = 0;
        View v = this;
        while (v != null && !"com.android.systemui.shade.NotificationsQuickSettingsContainer".equals(v.getClass().getName())) {
            y += v.getTop();
            android.view.ViewParent parent = v.getParent();
            v = parent instanceof View ? (View) parent : null;
        }
        return y;
    }

    /** Dependency -> SecPanelSplitHelper.quickSettingsControllerImpl.mPanelViewControllerLazy, looked up once. */
    private com.android.systemui.shade.NotificationPanelViewController npvc() {
        if (npvcLooked) return npvc;
        npvcLooked = true;
        try {
            com.android.systemui.Dependency d = com.android.systemui.Dependency.sDependency;
            Object o = d != null ? d.getDependencyInner(com.android.systemui.shade.SecPanelSplitHelper.class) : null;
            if (o instanceof com.android.systemui.shade.SecPanelSplitHelper) {
                com.android.systemui.shade.QuickSettingsControllerImpl q =
                        ((com.android.systemui.shade.SecPanelSplitHelper) o).quickSettingsControllerImpl;
                Object n = q != null && q.mPanelViewControllerLazy != null ? q.mPanelViewControllerLazy.get() : null;
                if (n instanceof com.android.systemui.shade.NotificationPanelViewController) {
                    npvc = (com.android.systemui.shade.NotificationPanelViewController) n;
                }
            }
        } catch (Throwable t) {
            Log.w(ShoalQs.TAG, "collapsed: NotificationPanelViewController", t);
        }
        if (npvc == null) Log.w(ShoalQs.TAG, "collapsed: no NotificationPanelViewController, the row ignores the shade");
        return npvc;
    }
    // == /MOTION ==

    /**
     * The row's alpha and position: the Quick Settings handover (ShoalCollapsedTiles.alphaFor, travel with the grid
     * anchor) times Samsung's own collapsed-tile curve with the shade (openProgress). They listen while the collapsed
     * panel is visible (QSFragmentCompose.kt:729-737, TileListener.kt:29-47), by the Quick Settings side only, so a
     * shade that opens and closes does not restart them on every step.
     */
    private void apply() {
        if (!started) return;
        float qs = ShoalCollapsedTiles.alphaFor(expansion);
        try {
            open = openProgress();
        } catch (Throwable t) {
            open = 1f;
        }
        float a = qs * open;
        setAlpha(a);
        float travel = expansion > 0f ? ShoalMotion.travel(expansion) * gridTravel() : 0f;
        setTranslationY(travel - (yDiff > 0f ? yDiff : 0f) * (1f - open));
        int visibility = a > 0f ? VISIBLE : INVISIBLE;      // alpha 0 would still take touches
        if (getVisibility() != visibility) setVisibility(visibility);
        setListening(shown && qs > 0f && aggregatedVisible);
    }

    /**
     * IchthysOS anchoredTranslate(QqsTileElementMatcher, GridAnchor) (FromShadeToQuickSettingsTransition.kt:80,
     * FromQuickQuickSettingsToQuickSettings.kt:40): the collapsed tiles travel with the grid anchor, from the top of the
     * collapsed row (QuickQuickSettings.kt:63) to the top of Quick Settings' tile grid (QuickSettingsContent.kt:115),
     * linearly in the progress. Here: from this row's top to the Shoal panel's pager top, both on screen without the
     * translations the two views are given for the transition. 0 when either is not laid out.
     */
    private float gridTravel() {
        try {
            float g = panel.gridTravel();      // the same distance the panel's tiles travel the other way
            return Float.isNaN(g) ? 0f : g;
        } catch (Throwable t) {
            return 0f;
        }
    }

    /** Top on screen without this row's own translation; NaN while not laid out. */
    float untranslatedTop() {
        if (getHeight() == 0 || !isAttachedToWindow()) return Float.NaN;
        getLocationOnScreen(loc);
        return loc[1] - getTranslationY();
    }

    /**
     * Samsung hides the collapsed panel (or an ancestor) in split mode, under disable flags and from
     * LegacyQsExpandAnimator: tiles stop listening while the row cannot be seen at all.
     */
    @Override
    public void onVisibilityAggregated(boolean isVisible) {
        super.onVisibilityAggregated(isVisible);
        if (aggregatedVisible == isVisible) return;
        aggregatedVisible = isVisible;
        panel.onMain(this::apply);
    }

    private void setListening(boolean on) {
        if (listening == on) return;
        listening = on;
        for (int i = 0; i < tiles.size(); i++) {
            try {
                if (!on || !tiles.get(i).released) tiles.get(i).tile.setListening(this, on);
            } catch (Throwable t) {
                Log.w(ShoalQs.TAG, "collapsed: setListening", t);
            }
        }
    }

    @Override
    protected void onConfigurationChanged(Configuration newConfig) {
        super.onConfigurationChanged(newConfig);
        // after the panel has reloaded its palette (it does so in its own onConfigurationChanged, via onMain)
        main.post(() -> panel.onMain(() -> {
            for (int i = 0; i < tiles.size(); i++) tiles.get(i).restyle();
            rebuild();
        }));
    }

    // --- layout ------------------------------------------------------------------------------------------------------

    /** Rows actually used by the tiles shown. */
    private int usedRows() {
        int n = getChildCount();
        return n == 0 ? 0 : (n + columns - 1) / columns;
    }

    /** Height of the row block: rows of CELL_HEIGHT, SPACING apart, plus BOTTOM_PADDING; 0 without tiles. */
    int contentHeight() {
        int r = usedRows();
        return r == 0 ? 0 : r * px(CELL_HEIGHT) + (r - 1) * px(SPACING) + px(BOTTOM_PADDING);
    }

    @Override
    protected void onMeasure(int widthSpec, int heightSpec) {
        int width = MeasureSpec.getSize(widthSpec);
        int circle = MeasureSpec.makeMeasureSpec(px(CIRCLE), MeasureSpec.EXACTLY);
        for (int i = 0; i < getChildCount(); i++) {
            View c = getChildAt(i);
            c.measure(circle, circle);
            if (c instanceof ShoalTileView) {
                ((ShoalTileView) c).setShape(ShoalTileView.SHAPE_CIRCLE, Float.NaN, Float.NaN, 0f, 0f);
            }
        }
        setMeasuredDimension(width, resolveSize(contentHeight(), heightSpec));
    }

    int layoutGeneration;

    @Override
    protected void onLayout(boolean changed, int l, int t, int r, int b) {
        layoutGeneration++;
        int side = px(SIDE_MARGIN);
        int inner = Math.max(0, (r - l) - 2 * side);
        int[] cells = ShoalCollapsedTiles.cells(inner, columns, px(SPACING));
        int cell = cells[columns];
        int cellH = px(CELL_HEIGHT), gap = px(SPACING);
        boolean rtl = getLayoutDirection() == LAYOUT_DIRECTION_RTL;
        for (int i = 0; i < getChildCount(); i++) {
            View c = getChildAt(i);
            int col = i % columns, row = i / columns;
            int cellLeft = side + cells[rtl ? columns - 1 - col : col];
            int x = cellLeft + (cell - c.getMeasuredWidth()) / 2;
            int y = row * (cellH + gap) + (cellH - c.getMeasuredHeight()) / 2;
            c.layout(x, y, x + c.getMeasuredWidth(), y + c.getMeasuredHeight());
        }
    }

    @Override
    public boolean hasOverlappingRendering() {
        return false;
    }
}
