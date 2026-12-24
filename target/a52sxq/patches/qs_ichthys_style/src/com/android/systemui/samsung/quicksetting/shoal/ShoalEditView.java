package com.android.systemui.samsung.quicksetting.shoal;

import android.animation.ValueAnimator;
import android.app.AlertDialog;
import android.content.Context;
import android.database.ContentObserver;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Insets;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.RectF;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.os.Handler;
import android.os.Looper;
import android.provider.Settings;
import android.util.Log;
import android.view.ContextThemeWrapper;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.MotionEvent;
import android.view.VelocityTracker;
import android.view.View;
import android.view.ViewConfiguration;
import android.view.ViewGroup;
import android.view.WindowInsets;
import android.view.accessibility.AccessibilityNodeInfo;
import android.widget.FrameLayout;
import android.widget.HorizontalScrollView;
import android.widget.LinearLayout;
import android.widget.OverScroller;
import android.widget.ScrollView;
import android.widget.TextView;

import com.android.systemui.qs.QSHost;
import com.android.systemui.statusbar.phone.SystemUIDialog;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Locale;
import java.util.Objects;

/**
 * The IchthysOS "Shoal" tile editor (ShoalEditTileGrid.kt ShoalEditTileGrid :395-579) in plain Views, shown over the
 * Shoal panel while editing. Top bar (Done / "Edit tiles" / Undo / Reset), the Expanded | Collapsed tabs, and a pager
 * of the two pages: the expanded panel editable in place over its tray, and the collapsed panel
 * (ShoalEditCollapsedPage.kt). Every edit is one ShoalEditLayout, snapshotted for undo and written through
 * ShoalTileStore; it is shown as "pending" until the stores report it back (or 1500 ms).
 *
 * Drag and drop (DragAndDropState.kt): a tile is picked up by a long press (ViewConfiguration's long-press timeout, as
 * detectDragGesturesAfterLongPress) and followed by tracking the touch at this root view, not by
 * View.startDragAndDrop: once a tile is held, this view takes the rest of the gesture itself (the children get
 * ACTION_CANCEL), so the tiles can be re-laid out, folded away (the tray) or moved between sections without losing
 * the gesture, positions are in one coordinate space (this view's, IchthysOS's "root" coordinates), and no platform
 * drag session or drag-shadow window has to get past Samsung's shade window. Against the shade the editor keeps every
 * gesture to itself from the down on (requestDisallowInterceptTouchEvent to its parents; ShoalPanelView keeps
 * isCollapsible false and the editor's rect in slidableAreas), as ShoalEditScrollLock / the tray's scrollable do.
 */
final class ShoalEditView extends FrameLayout implements QSHost.Callback {
    static final int MOVE = 0, ADD = 1;

    // Keep locale lookups outside tab drawing. Replace once per configuration change.
    private static final class EditorLabels {
        final String done = ShoalPanelLabels.text("Done");
        final String expanded = ShoalPanelLabels.text("Expanded");
        final String collapsed = ShoalPanelLabels.text("Collapsed");
        final String collapsedTiles = ShoalPanelLabels.text("Tiles");
        final String follow = ShoalPanelLabels.text("Follow expanded panel");
        final String hintFollowing = ShoalPanelLabels.text("These are the first tiles of the expanded panel. Add, move or remove one to give this panel tiles of its own.");
        final String collapsedFull = ShoalPanelLabels.text("no free place in the panel");
        final String perRow = ShoalPanelLabels.text("Per row");
        final String rows = ShoalPanelLabels.text("Rows");
        final String perRowFewer = ShoalPanelLabels.text("Fewer tiles per row");
        final String perRowMore = ShoalPanelLabels.text("More tiles per row");
        final String rowsFewer = ShoalPanelLabels.text("Fewer rows");
        final String rowsMore = ShoalPanelLabels.text("More rows");
        final String collapsedTile = ShoalPanelLabels.text("%1$s, collapsed panel, place %2$d");
        final String collapsedSlot = ShoalPanelLabels.text("Collapsed panel, free place");
        final String bigTiles = ShoalPanelLabels.text("Big tiles");
        final String circles = ShoalPanelLabels.text("Circles");
        final String dragToReorder = ShoalPanelLabels.text("drag to reorder");
        final String noBig = ShoalPanelLabels.text("Drop a tile here to make it big");
        final String noCircles = ShoalPanelLabels.text("Drop a tile here to make it a circle");
        final String hintIdle = ShoalPanelLabels.text("Hold a tile to move it. Tap one for its options.");
        final String hintSelected = ShoalPanelLabels.text("%1$s is selected.");
        final String hintSelectedJunctions = ShoalPanelLabels.text("%1$s is selected. The marked junctions can take it.");
        final String hintPick = ShoalPanelLabels.text("Pick a tile below for junction %1$d.");
        final String trayHintPick = ShoalPanelLabels.text("for junction %1$d");
        final String placeJunction = ShoalPanelLabels.text("junction %1$d");
        final String toJunction = ShoalPanelLabels.text("To junction");
        final String available = ShoalPanelLabels.text("Available");
        final String trayHint = ShoalPanelLabels.text("tap to add or drag up");
        final String trayRemove = ShoalPanelLabels.text("drop here to remove");
        final String all = ShoalPanelLabels.text("All");
        final String placeBigLeft = ShoalPanelLabels.text("big tile, row %1$d left");
        final String placeBigRight = ShoalPanelLabels.text("big tile, row %1$d right");
        final String placeCircle = ShoalPanelLabels.text("circle, row %1$d");
        final String placeCollapsed = ShoalPanelLabels.text("collapsed panel, row %1$d");
        final String makeSmall = ShoalPanelLabels.text("Make small");
        final String makeBig = ShoalPanelLabels.text("Make big");
        final String deselect = ShoalPanelLabels.text("Deselect");
    }
    private EditorLabels strings = new EditorLabels();
    private static final String S_COLLAPSED_COUNT = "%1$d/%2$d";

    final ShoalPanelView panel;
    final QSHost host;
    private final int owner;
    private final Context layoutUser;
    ShoalEditParts.Pal pal;
    private final float density;
    private final Handler main = new Handler(Looper.getMainLooper());
    private final ShoalEditTiles source;

    // --- state ---------------------------------------------------------------------------------------------------------
    private List<ShoalEditTiles.Tile> tiles = new ArrayList<>();
    private final HashMap<String, ShoalEditTiles.Tile> bySpec = new HashMap<>();
    /** The expanded panel's tiles in tile list order (EditTileViewModel.isCurrent, in order). */
    private List<String> expandedSpecs = new ArrayList<>();
    /**
     * The stored layout, the last edit shown until the stores report it back (ShoalEditTileGrid.kt:452-466) and the
     * layouts to undo to (InfiniteGridSnapshotViewModel).
     */
    private final ShoalEditHistory history = new ShoalEditHistory();
    // Samsung drops an order equal to the current list, even if an earlier order is in flight.
    // Wait for that specific order before undoing. Never replay after timeout, reset or release.
    private List<String> awaitingOrder;
    private boolean undoQueued;
    private final Runnable pendingTimeout = () -> {
        awaitingOrder = null;
        undoQueued = false;
        history.timedOut();
        render();
    };
    private int columns = ShoalTileRules.QUICK_COLUMNS_DEFAULT, rows = ShoalTileRules.QUICK_ROWS_DEFAULT;
    private boolean released, refreshPosted, layoutLoaded;
    private ContentObserver observer;
    private AlertDialog resetDialog;
    private int insetTop, insetBottom;

    // --- views -------------------------------------------------------------------------------------------------------
    private final LinearLayout column;
    private final LinearLayout topBar;
    private final ShoalEditParts.Pill done, reset;
    private final ShoalEditParts.RoundButton undo;
    private final TextView title;
    private final Tabs tabs;
    private final Pager pager;
    private final ExpandedPage expanded;
    private final CollapsedPage collapsed;

    // --- drag ----------------------------------------------------------------------------------------------------------
    /** A tile being dragged: DragAndDropState.draggedCell / dragType / draggedPosition. */
    private static final class Drag {
        final String spec;
        final int type;
        final Page page;
        final Bitmap shadow;
        final float grabX, grabY;
        float x, y;

        Drag(String spec, int type, Page page, Bitmap shadow, float grabX, float grabY, float x, float y) {
            this.spec = spec;
            this.type = type;
            this.page = page;
            this.shadow = shadow;
            this.grabX = grabX;
            this.grabY = grabY;
            this.x = x;
            this.y = y;
        }
    }

    private Drag drag;
    private boolean childrenCancelled;
    private float lastX, lastY;
    private final Paint shadowPaint = new Paint(Paint.FILTER_BITMAP_FLAG);

    ShoalEditView(Context layoutUser, ShoalPanelView panel, QSHost host, int owner) {
        super(panel.getContext());
        Context context = getContext(); // Keep the shade's window and theme for the view tree.
        this.layoutUser = layoutUser;
        this.panel = panel;
        this.host = host;
        this.owner = owner;
        density = context.getResources().getDisplayMetrics().density;
        pal = ShoalEditParts.Pal.of(panel);
        shownFontScale = context.getResources().getConfiguration().fontScale;
        source = new ShoalEditTiles(layoutUser, host, owner);
        setClickable(true);             // nothing under the editor or above it in the shade gets its touches
        setFocusable(false);
        setWillNotDraw(false);

        column = new LinearLayout(context);
        column.setOrientation(LinearLayout.VERTICAL);
        column.setClipChildren(false);
        int bleed = px(ShoalEditParts.BLEED);
        column.setPadding(bleed, 0, bleed, 0);
        addView(column, new LayoutParams(LayoutParams.MATCH_PARENT, LayoutParams.MATCH_PARENT));

        // --- top bar (ShoalEditTopBar :962-1027): Row(height 56, spacedBy 8, centred), statusBarsPadding
        topBar = new LinearLayout(context);
        topBar.setOrientation(LinearLayout.HORIZONTAL);
        topBar.setGravity(Gravity.CENTER_VERTICAL);
        done = new ShoalEditParts.Pill(context, strings.done, ShoalEditParts.ACCENT, pal, 16f, ShoalEditParts.SEMI_BOLD);
        done.setOnClickListener(v -> ShoalEditor.close(panel));
        done.setTextSize(TypedValue.COMPLEX_UNIT_PX, ShoalEditParts.barSp(context, 16f));
        topBar.addView(done, new LinearLayout.LayoutParams(LinearLayout.LayoutParams.WRAP_CONTENT,
                px(ShoalEditParts.BUTTON)));
        title = new ShoalEditParts.Title(context, ShoalEditParts.display(ShoalEditParts.SEMI_BOLD), pal.onTileOff);
        title.setText(ShoalEditParts.str(context, "qs_edit_tiles", ShoalPanelLabels.text("Edit tiles")));
        title.setPaddingRelative(px(6f), 0, 0, 0);
        LinearLayout.LayoutParams tlp = new LinearLayout.LayoutParams(0, LinearLayout.LayoutParams.MATCH_PARENT, 1f);
        tlp.setMarginStart(px(8f));
        topBar.addView(title, tlp);
        undo = new ShoalEditParts.RoundButton(context, ShoalEditParts.UNDO, androidString("undo", ShoalPanelLabels.text("Undo")), pal);
        undo.setOnClickListener(v -> undo());
        LinearLayout.LayoutParams ulp = new LinearLayout.LayoutParams(px(ShoalEditParts.BUTTON), px(ShoalEditParts.BUTTON));
        ulp.setMarginStart(px(8f));
        topBar.addView(undo, ulp);
        reset = new ShoalEditParts.Pill(context, androidString("reset", ShoalPanelLabels.text("Reset")), ShoalEditParts.OUTLINE, pal, 14f,
                ShoalEditParts.MEDIUM);
        reset.setOnClickListener(v -> showResetDialog());
        reset.setTextSize(TypedValue.COMPLEX_UNIT_PX, ShoalEditParts.barSp(context, 14f));
        LinearLayout.LayoutParams rlp = new LinearLayout.LayoutParams(LinearLayout.LayoutParams.WRAP_CONTENT,
                px(ShoalEditParts.BUTTON));
        rlp.setMarginStart(px(8f));
        topBar.addView(reset, rlp);
        column.addView(topBar, new LinearLayout.LayoutParams(LinearLayout.LayoutParams.MATCH_PARENT,
                px(ShoalEditParts.TOP_BAR_HEIGHT)));

        // --- tabs (ShoalEditPageTabs :586-634), then 6 dp (:526)
        tabs = new Tabs(context);
        column.addView(tabs, new LinearLayout.LayoutParams(LinearLayout.LayoutParams.MATCH_PARENT,
                px(ShoalEditParts.TABS_HEIGHT)));
        View gap = new View(context);
        column.addView(gap, new LinearLayout.LayoutParams(1, px(6f)));

        // --- pager (:527-578): edge to edge (it reaches out by the bleed and the pages pad themselves back in)
        pager = new Pager(context);
        expanded = new ExpandedPage(context);
        collapsed = new CollapsedPage(context);
        pager.addView(expanded);
        pager.addView(collapsed);
        LinearLayout.LayoutParams plp = new LinearLayout.LayoutParams(LinearLayout.LayoutParams.MATCH_PARENT, 0, 1f);
        plp.setMarginStart(-bleed);
        plp.setMarginEnd(-bleed);
        column.addView(pager, plp);
        tabs.onPage = page -> pager.animateTo(page);

        restyle();
        applyInsets(null);
    }

    private int px(float dp) {
        return Math.round(dp * density);
    }

    private static String fmt(String f, Object... a) {
        return String.format(Locale.getDefault(), f, a);
    }

    private String androidString(String name, String fallback) {
        try {
            int id = getResources().getIdentifier(name, "string", "android");
            if (id != 0) return getResources().getString(id);
        } catch (Throwable ignored) {
        }
        return fallback;
    }

    // --- lifecycle -----------------------------------------------------------------------------------------------------

    /** Main thread, right after it is added over the panel. */
    void start() {
        try {
            host.addCallback(this);
        } catch (Throwable t) {
            Log.w(ShoalQs.TAG, "editor: addCallback", t);
        }
        observer = new ContentObserver(main) {
            @Override
            public void onChange(boolean selfChange) {
                refreshSoon();
            }
        };
        try {
            android.content.ContentResolver cr = layoutUser.getContentResolver();
            // every key ShoalTileStore.write puts, k4_shoal_junctions included (a junction-only edit changes nothing else)
            for (String key : ShoalTileRules.EDITOR_SECURE_KEYS) {
                cr.registerContentObserver(Settings.Secure.getUriFor(key), false, observer);
            }
            cr.registerContentObserver(Settings.System.getUriFor(ShoalTileStore.QUICK_ROWS_KEY), false, observer);
        } catch (Throwable t) {
            Log.w(ShoalQs.TAG, "editor: observer", t);
        }
        refresh();
        source.load(this::refreshSoon);
    }

    /** Idempotent. Main thread. */
    void release() {
        if (released) return;
        released = true;
        dropBack();
        main.removeCallbacksAndMessages(null);
        try {
            host.removeCallback(this);
        } catch (Throwable t) {
            Log.w(ShoalQs.TAG, "editor: removeCallback", t);
        }
        if (observer != null) {
            try {
                layoutUser.getContentResolver().unregisterContentObserver(observer);
            } catch (Throwable ignored) {
            }
        }
        if (resetDialog != null) {
            try {
                resetDialog.dismiss();
            } catch (Throwable ignored) {
            }
            resetDialog = null;
        }
        endDrag(false);
        expanded.stopAutoScroll();
        source.release();
    }

    /** QSHost.Callback (any thread). */
    @Override
    public void onTilesChanged() {
        refreshSoon();
    }

    private void refreshSoon() {
        if (Looper.myLooper() != Looper.getMainLooper()) {
            main.post(this::refreshSoon);
            return;
        }
        if (released || refreshPosted) return;
        refreshPosted = true;
        main.post(() -> {
            refreshPosted = false;
            refresh();
        });
    }

    /** Re-reads the tiles and the stores (the stored layout). Main thread. */
    private void refresh() {
        if (released) return;
        if (!ShoalEditor.canEdit(layoutUser, owner)) {
            undoQueued = false;
            return;
        }
        layoutLoaded = false;
        try {
            // Rendering can fall back to defaults. Editing those defaults would overwrite the user's
            // layout. Confirm missing keys and let failures reach the guard below. A successful
            // null read still means unset, including after an upgrade.
            List<String> all = ShoalTileStore.editorSpecs(host);
            Context c = layoutUser;
            android.content.ContentResolver cr = c.getContentResolver();
            String big = ShoalTileStore.readChecked(cr, owner, ShoalTileStore.BIG_KEY);
            String junctions = ShoalTileStore.readChecked(cr, owner, ShoalTileStore.JUNCTIONS_KEY);
            String quick = ShoalTileStore.readChecked(cr, owner, ShoalTileStore.QUICK_KEY);
            String only = ShoalTileStore.readChecked(cr, owner, ShoalTileStore.QUICK_ONLY_KEY);
            ShoalEditLayout next = ShoalEditLayout.decode(all, big, junctions, quick, only);
            expandedSpecs = ShoalTileRules.expandedSpecs(all, only, quick);
            tiles = source.all();
            bySpec.clear();
            for (ShoalEditTiles.Tile t : tiles) bySpec.put(t.spec, t);
            columns = ShoalTileStore.quickColumns(c);
            rows = ShoalTileStore.quickRows(c);
            if (all.equals(awaitingOrder)) awaitingOrder = null;
            awaitStores(history.stored(next) || awaitingOrder != null);
            layoutLoaded = true;
        } catch (Throwable t) {
            Log.e(ShoalQs.TAG, "editor: refresh", t);
        }
        if (layoutLoaded && undoQueued && awaitingOrder == null) {
            undoQueued = false;
            undo();
            return;
        }
        render();
    }

    /** Check the host before mutating undo history. Discard actions based on an unreadable layout. */
    private List<String> beforeEdit() {
        if (released || !ShoalEditor.canEdit(layoutUser, owner)) return null;
        if (layoutLoaded) {
            try {
                return ShoalTileStore.editorSpecs(host);
            } catch (Throwable t) {
                layoutLoaded = false;
                Log.w(ShoalQs.TAG, "editor: tile list unavailable", t);
            }
        }
        refreshSoon();
        return null;
    }

    private void saveShape(boolean columns, int value) {
        if (released || !ShoalEditor.canEdit(layoutUser, owner)) return;
        if (columns) ShoalTileStore.setQuickColumns(layoutUser, value);
        else ShoalTileStore.setQuickRows(layoutUser, value);
    }

    /** LaunchedEffect(stored, pending) (:462-466): the stand-in goes once the stores agree, or after the timeout. */
    private void awaitStores(boolean waiting) {
        main.removeCallbacks(pendingTimeout);
        if (waiting) main.postDelayed(pendingTimeout, ShoalEditParts.PENDING_TIMEOUT_MILLIS);
    }

    ShoalEditLayout committed() {
        return history.committed();
    }

    /** canRemoveTiles (EditModeViewModel.kt:132): the expanded panel keeps at least ShoalTileRules.MIN_TILES tiles. */
    boolean canRemove() {
        return committed().tileSpecs().size() > ShoalTileRules.MIN_TILES;
    }

    /**
     * commit (:468-473) + the caller's onLayout (InfiniteGridLayout.kt:242-257): an edit that changes something is shown
     * at once (pending), what was shown before is kept for undo, and the edit is written.
     */
    void commit(ShoalEditLayout next) {
        List<String> before = beforeEdit();
        if (before == null || next == null || next.equals(history.committed())) return;
        if (!saveLayout(next, before)) return;
        history.commit(next);
        awaitStores(true);
        render();
    }

    private boolean saveLayout(ShoalEditLayout next, List<String> before) {
        List<String> requested = ShoalTileStore.write(layoutUser, host, next, source.allowedSpecs(), before);
        if (requested == null) {
            refresh();
            return false;
        }
        awaitingOrder = requested.equals(before) ? null : requested;
        undoQueued = false;
        return true;
    }

    /** InfiniteGridSnapshotViewModel.undo: the layout from before the last edit is written and shown at once. */
    private void undo() {
        List<String> before = beforeEdit();
        if (before == null) return;
        ShoalEditLayout snap = history.peekUndo();
        if (snap == null) return;
        if (awaitingOrder != null && !awaitingOrder.equals(before)) {
            undoQueued = true;
            render();
            return;
        }
        if (!saveLayout(snap, before)) return;
        history.undo();
        awaitStores(history.pending != null || awaitingOrder != null);
        render();
    }

    /**
     * QSResetDialogDelegate: "Reset all tiles?" with OK / Cancel, as a SystemUI dialog (Theme.SystemUI.Dialog and
     * SystemUIDialog.applyFlags, the window type and flags of every SystemUI dialog). OK clears the undo stack, scrolls
     * to the top (InfiniteGridLayout.kt:189-198), then resets (SizedTilesResetInteractor via ShoalTileStore.reset).
     */
    private void showResetDialog() {
        try {
            if (resetDialog != null) resetDialog.dismiss();
            Context c = getContext();
            int theme = c.getResources().getIdentifier("Theme.SystemUI.Dialog", "style", "com.android.systemui");
            Context themed = theme != 0 ? new ContextThemeWrapper(c, theme) : c;
            AlertDialog d = new AlertDialog.Builder(themed)
                    .setTitle(ShoalEditParts.str(c, "qs_edit_mode_reset_dialog_title", ShoalPanelLabels.text("Reset all tiles?")))
                    .setMessage(ShoalEditParts.str(c, "qs_edit_mode_reset_dialog_content",
                            ShoalPanelLabels.text("All Quick Settings tiles will reset to the device’s original settings")))
                    .setPositiveButton(android.R.string.ok, (dlg, w) -> {
                        List<String> before = beforeEdit();
                        if (before == null) return;
                        if (!ShoalTileStore.reset(layoutUser, host, before)) {
                            refresh();
                            return;
                        }
                        awaitingOrder = null;
                        undoQueued = false;
                        history.reset();
                        main.removeCallbacks(pendingTimeout);
                        expanded.scrollToTop();
                        render();
                    })
                    .setNegativeButton(android.R.string.cancel, null)
                    .create();
            SystemUIDialog.applyFlags(d, false);
            d.setOnDismissListener(x -> {
                if (resetDialog == x) resetDialog = null;
            });
            resetDialog = d;
            d.show();
        } catch (Throwable t) {
            Log.e(ShoalQs.TAG, "editor: reset dialog", t);
        }
    }

    // --- look and insets -----------------------------------------------------------------------------------------------

    private java.util.Locale shownLocale = java.util.Locale.getDefault();
    private float shownFontScale;

    /** A locale or font size change reloads the tile names (EditModeViewModel.kt:109-174 onAnyConfigurationChange). */
    @Override
    protected void onConfigurationChanged(android.content.res.Configuration c) {
        super.onConfigurationChanged(c);
        try {
            java.util.Locale l = c.getLocales().isEmpty() ? java.util.Locale.getDefault() : c.getLocales().get(0);
            if (l.equals(shownLocale) && c.fontScale == shownFontScale) return;
            shownLocale = l;
            shownFontScale = c.fontScale;
            if (released) return;
            strings = new EditorLabels();
            done.setText(strings.done);
            undo.setContentDescription(androidString("undo", ShoalPanelLabels.text("Undo")));
            reset.setText(androidString("reset", ShoalPanelLabels.text("Reset")));
            tabs.invalidate();
            expanded.available.title.setText(strings.available);
            collapsed.available.title.setText(strings.available);
            expanded.options.relabel();
            collapsed.options.relabel();
            collapsed.follow.setText(strings.follow);
            collapsed.perRow.relabel(strings.perRow, strings.perRowFewer, strings.perRowMore);
            collapsed.rowsStepper.relabel(strings.rows, strings.rowsFewer, strings.rowsMore);
            // Refresh the immutable empty-state captions on the next render.
            expanded.noBig = expanded.noCircles = null;
            collapsed.slots.clear();
            title.setText(ShoalEditParts.str(getContext(), "qs_edit_tiles", ShoalPanelLabels.text("Edit tiles")));
            source.relabel();
            refresh();
            source.load(this::refreshSoon);
        } catch (Throwable t) {
            Log.w(ShoalQs.TAG, "editor: configuration", t);
        }
    }

    /** The panel's palette changed (night mode, theme). */
    void restyle() {
        pal = ShoalEditParts.Pal.of(panel);
        setBackgroundColor(pal.ink);
        done.restyle(pal);
        reset.restyle(pal);
        undo.restyle(pal);
        title.setTextColor(pal.onTileOff);
        tabs.invalidate();
        expanded.restyle();
        collapsed.restyle();
        render();
        reportNavSurface(isAttachedToWindow());
    }

    /** Tells the navigation buttons' owner what lies under them (ShoalNavBar). */
    private void reportNavSurface(boolean attached) {
        Object bar = ShoalDialogs.dependency("com.android.systemui.statusbar.phone.LightBarController");
        if (bar == null) return;
        try {
            bar.getClass().getMethod("k4SetPanelSurface", int.class)
                    .invoke(bar, ShoalNavBar.surface(attached, insetBottom, pal.ink));
        } catch (Throwable t) {
            Log.w(ShoalQs.TAG, "editor: navigation bar", t);
        }
    }

    @Override
    public WindowInsets onApplyWindowInsets(WindowInsets insets) {
        applyInsets(insets);
        return super.onApplyWindowInsets(insets);
    }

    @Override
    protected void onAttachedToWindow() {
        super.onAttachedToWindow();
        applyInsets(null);
        reportNavSurface(true);
        // PC/EditMode.kt:33 BackHandler { stopEditing() }: back leaves the editor only, the shade stays
        try {
            android.window.OnBackInvokedDispatcher d = findOnBackInvokedDispatcher();
            if (d != null) {
                d.registerOnBackInvokedCallback(android.window.OnBackInvokedDispatcher.PRIORITY_OVERLAY, back);
                backDispatcher = d;
            }
        } catch (Throwable t) {
            Log.w(ShoalQs.TAG, "editor: back callback", t);
        }
    }

    private android.window.OnBackInvokedDispatcher backDispatcher;
    private final android.window.OnBackInvokedCallback back = this::onBack;

    private void onBack() {
        try {
            if (resetDialog != null) {
                resetDialog.dismiss();
                return;
            }
            if (!released) ShoalEditor.close(panel);
        } catch (Throwable t) {
            Log.e(ShoalQs.TAG, "editor: back", t);
        }
    }

    private void dropBack() {
        try {
            if (backDispatcher != null) backDispatcher.unregisterOnBackInvokedCallback(back);
        } catch (Throwable ignored) {
        }
        backDispatcher = null;
    }

    @Override
    protected void onDetachedFromWindow() {
        dropBack();
        reportNavSurface(false);
        super.onDetachedFromWindow();
    }

    /** The back key, for a shade window that hands keys to the focused view rather than to the back callbacks. */
    @Override
    public boolean dispatchKeyEvent(android.view.KeyEvent e) {
        if (e.getKeyCode() == android.view.KeyEvent.KEYCODE_BACK && !released) {
            if (e.getAction() == android.view.KeyEvent.ACTION_UP && !e.isCanceled()) onBack();
            return true;
        }
        return super.dispatchKeyEvent(e);
    }

    // == GEOMETRY ==
    private int lastWindowTop = Integer.MIN_VALUE, lastHeight = -1;

    /** The window position is only known after layout: re-check the bar clearance when it changes (settles at once). */
    @Override
    protected void onLayout(boolean changed, int left, int top, int right, int bottom) {
        super.onLayout(changed, left, top, right, bottom);
        int wt = ShoalPanelView.windowTop(this), h = bottom - top;
        if (wt != lastWindowTop || h != lastHeight) {
            lastWindowTop = wt;
            lastHeight = h;
            post(() -> {
                try {
                    applyInsets(null);
                } catch (Throwable t) {
                    Log.w(ShoalQs.TAG, "editor insets", t);
                }
            });
        }
    }
    // == /GEOMETRY ==

    /** statusBarsPadding on the top bar (:518) and navigationBarsPadding in the trays (:1460). */
    private void applyInsets(WindowInsets wi) {
        if (wi == null) wi = getRootWindowInsets();
        int top = 0, bottom = 0;
        if (wi != null) {
            Insets s = wi.getInsetsIgnoringVisibility(WindowInsets.Type.statusBars());
            Insets n = wi.getInsetsIgnoringVisibility(WindowInsets.Type.navigationBars());
            top = s.top;
            bottom = n.bottom;
        }
        if (top == 0) {
            int id = getResources().getIdentifier("status_bar_height", "dimen", "android");
            if (id != 0) top = getResources().getDimensionPixelSize(id);
        }
        // == GEOMETRY == statusBarsPadding only pads what the status bar still covers: Samsung's Quick Settings root
        // (and so this editor) already starts below its status row, where the full inset put the top bar ~87 px low
        top = ShoalLayout.insetOverlap(top, ShoalPanelView.windowTop(this));
        if (getHeight() > 0 && getRootView() != null && getRootView() != this) {
            bottom = ShoalLayout.insetOverlap(bottom,
                    getRootView().getHeight() - (ShoalPanelView.windowTop(this) + getHeight()));
        }
        // == /GEOMETRY ==
        if (top != insetTop || bottom != insetBottom) {
            insetTop = top;
            insetBottom = bottom;
            column.setPadding(column.getPaddingLeft(), top, column.getPaddingRight(), 0);
            expanded.tray.setPadding(0, 0, 0, bottom);
            collapsed.tray.setPadding(0, 0, 0, bottom);
            if (isAttachedToWindow()) reportNavSurface(true);
        }
    }

    // --- render --------------------------------------------------------------------------------------------------------

    private void render() {
        if (released) return;
        undo.setEnabled(!undoQueued && history.canUndo());
        expanded.render();
        collapsed.render();
    }

    // --- touch and drag ----------------------------------------------------------------------------------------------

    @Override
    public boolean dispatchTouchEvent(MotionEvent ev) {
        if (released) return false;         // fading out after Done / back: the panel under it takes the touches
        lastX = ev.getX();
        lastY = ev.getY();
        int action = ev.getActionMasked();
        if (action == MotionEvent.ACTION_DOWN && !layoutLoaded) refresh();
        // ShoalEditScrollLock: no gesture on the editor travels further up (shade collapse, split-panel slide)
        if (getParent() != null) getParent().requestDisallowInterceptTouchEvent(true);
        if (drag == null) return super.dispatchTouchEvent(ev);
        if (!childrenCancelled) {
            // the held tile and its scroll containers let go; the gesture is the editor's from here on
            childrenCancelled = true;
            MotionEvent cancel = MotionEvent.obtain(ev);
            cancel.setAction(MotionEvent.ACTION_CANCEL);
            super.dispatchTouchEvent(cancel);
            cancel.recycle();
        }
        if (action == MotionEvent.ACTION_MOVE) {
            moveDrag(ev.getX(), ev.getY());
        } else if (action == MotionEvent.ACTION_UP || action == MotionEvent.ACTION_CANCEL) {
            // DragAndDropState.kt:197-217: a drop and a drag that ends without one both finish with onDrop
            moveDrag(ev.getX(), ev.getY());
            endDrag(true);
        }
        return true;
    }

    /**
     * dragAndDropTileSource's onDragStart (DragAndDropState.kt:252-271): from a tile's long press. The shadow is the
     * tile as it looks, opaque (View.DRAG_FLAG_OPAQUE), held where the finger took it.
     */
    void beginDrag(View v, String spec, int type, Page page) {
        if (drag != null || released) return;
        if (v instanceof ShoalEditTileView) ((ShoalEditTileView) v).setState(false, false);
        if (v instanceof ShoalEditJunctionView) ((ShoalEditJunctionView) v).bind(bySpec.get(spec), false, false, false);
        Bitmap shadow = null;
        try {
            if (v.getWidth() > 0 && v.getHeight() > 0) {
                shadow = Bitmap.createBitmap(v.getWidth(), v.getHeight(), Bitmap.Config.ARGB_8888);
                v.draw(new Canvas(shadow));
            }
        } catch (Throwable t) {
            Log.w(ShoalQs.TAG, "editor: drag shadow", t);
        }
        RectF b = ShoalEditParts.boundsIn(v, this);
        drag = new Drag(spec, type, page, shadow, lastX - b.left, lastY - b.top, lastX, lastY);
        childrenCancelled = false;
        if (type == MOVE) page.onDragStart();
        else page.onAddDragStart();
        pager.cancelSwipe();
        page.hover(lastX, lastY);
        render();
        invalidate();
    }

    private void moveDrag(float x, float y) {
        if (drag == null) return;
        drag.x = x;
        drag.y = y;
        drag.page.hover(x, y);
        invalidate();
    }

    private void endDrag(boolean drop) {
        Drag d = drag;
        if (d == null) return;
        if (drop) d.page.drop();
        drag = null;
        d.page.dragEnded();
        render();
        invalidate();
    }

    boolean isMoving(Page page, String spec) {
        return drag != null && drag.page == page && drag.spec.equals(spec);
    }

    Drag dragOf(Page page) {
        return drag != null && drag.page == page ? drag : null;
    }

    @Override
    protected void dispatchDraw(Canvas c) {
        super.dispatchDraw(c);
        Drag d = drag;
        if (d != null && d.shadow != null) c.drawBitmap(d.shadow, d.x - d.grabX, d.y - d.grabY, shadowPaint);
    }

    // ===================================================================================================================
    // the tabs (ShoalEditPageTabs :586-634)
    // ===================================================================================================================

    private final class Tabs extends View {
        java.util.function.IntConsumer onPage;
        int page;
        private final Paint border = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint fillPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final android.text.TextPaint tp = new android.text.TextPaint(Paint.ANTI_ALIAS_FLAG);
        private final RectF r = new RectF();

        Tabs(Context c) {
            super(c);
            border.setStyle(Paint.Style.STROKE);
            border.setStrokeWidth(Math.max(1, px(1f)));
            tp.setTextSize(android.util.TypedValue.applyDimension(android.util.TypedValue.COMPLEX_UNIT_SP, 12f,
                    c.getResources().getDisplayMetrics()));
            setClickable(true);
            setFocusable(true);
        }

        void setPage(int p) {
            if (page == p) return;
            page = p;
            invalidate();
            try {
                sendTabEvent(p, android.view.accessibility.AccessibilityEvent.TYPE_VIEW_SELECTED);
            } catch (Throwable ignored) {
            }
        }

        private int indexAt(float x) {
            boolean rtl = getLayoutDirection() == LAYOUT_DIRECTION_RTL;
            int half = x < getWidth() / 2f ? 0 : 1;
            return rtl ? 1 - half : half;
        }

        @Override
        public boolean onTouchEvent(MotionEvent e) {
            // a Compose clickable: no touch sound (SETG:614)
            if (e.getActionMasked() == MotionEvent.ACTION_UP && onPage != null) onPage.accept(indexAt(e.getX()));
            return true;
        }

        // --- accessibility: two tab nodes (SETG:608-615 Role.Tab, selected, each its own click) ----------------------

        private int hovered = -1;

        private final android.view.accessibility.AccessibilityNodeProvider provider =
                new android.view.accessibility.AccessibilityNodeProvider() {
            @Override
            public AccessibilityNodeInfo createAccessibilityNodeInfo(int id) {
                try {
                    if (id == View.NO_ID) {
                        AccessibilityNodeInfo root = AccessibilityNodeInfo.obtain(Tabs.this);
                        onInitializeAccessibilityNodeInfo(root);
                        root.addChild(Tabs.this, 0);
                        root.addChild(Tabs.this, 1);
                        root.setCollectionInfo(AccessibilityNodeInfo.CollectionInfo.obtain(1, 2, false,
                                AccessibilityNodeInfo.CollectionInfo.SELECTION_MODE_SINGLE));
                        return root;
                    }
                    if (id != 0 && id != 1) return null;
                    AccessibilityNodeInfo n = AccessibilityNodeInfo.obtain(Tabs.this, id);
                    n.setPackageName(getContext().getPackageName());
                    n.setClassName("android.widget.Button");
                    n.setParent(Tabs.this);
                    n.setText(id == 0 ? strings.expanded : strings.collapsed);
                    n.setSelected(id == page);
                    n.setClickable(true);
                    n.setEnabled(true);
                    n.setFocusable(true);
                    n.setVisibleToUser(isShown());
                    n.getExtras().putCharSequence("AccessibilityNodeInfo.roleDescription", ShoalPanelLabels.text("Tab"));
                    n.setCollectionItemInfo(AccessibilityNodeInfo.CollectionItemInfo.obtain(0, 1, id, 1, false,
                            id == page));
                    if (id != page) n.addAction(AccessibilityNodeInfo.AccessibilityAction.ACTION_CLICK);
                    n.addAction(hovered == id ? AccessibilityNodeInfo.AccessibilityAction.ACTION_CLEAR_ACCESSIBILITY_FOCUS
                            : AccessibilityNodeInfo.AccessibilityAction.ACTION_ACCESSIBILITY_FOCUS);
                    n.setAccessibilityFocused(hovered == id);
                    android.graphics.Rect r = tabRect(id);
                    n.setBoundsInParent(r);
                    int[] loc = new int[2];
                    getLocationOnScreen(loc);
                    r.offset(loc[0], loc[1]);
                    n.setBoundsInScreen(r);
                    return n;
                } catch (Throwable t) {
                    Log.w(ShoalQs.TAG, "editor tabs: node", t);
                    return null;
                }
            }

            @Override
            public boolean performAction(int id, int action, android.os.Bundle args) {
                if (id == View.NO_ID) return performAccessibilityAction(action, args);
                if (id != 0 && id != 1) return false;
                switch (action) {
                    case AccessibilityNodeInfo.ACTION_CLICK:
                        if (onPage != null) onPage.accept(id);
                        sendTabEvent(id, android.view.accessibility.AccessibilityEvent.TYPE_VIEW_CLICKED);
                        return true;
                    case AccessibilityNodeInfo.ACTION_ACCESSIBILITY_FOCUS:
                        hovered = id;
                        invalidate();
                        sendTabEvent(id, android.view.accessibility.AccessibilityEvent.TYPE_VIEW_ACCESSIBILITY_FOCUSED);
                        return true;
                    case AccessibilityNodeInfo.ACTION_CLEAR_ACCESSIBILITY_FOCUS:
                        if (hovered == id) hovered = -1;
                        sendTabEvent(id,
                                android.view.accessibility.AccessibilityEvent.TYPE_VIEW_ACCESSIBILITY_FOCUS_CLEARED);
                        return true;
                    default:
                        return false;
                }
            }
        };

        @Override
        public android.view.accessibility.AccessibilityNodeProvider getAccessibilityNodeProvider() {
            return provider;
        }

        /** Touch exploration over the two tabs (ExploreByTouchHelper's hover handling). */
        @Override
        public boolean dispatchHoverEvent(MotionEvent e) {
            try {
                android.view.accessibility.AccessibilityManager am =
                        getContext().getSystemService(android.view.accessibility.AccessibilityManager.class);
                if (am == null || !am.isTouchExplorationEnabled()) return super.dispatchHoverEvent(e);
                int a = e.getActionMasked();
                if (a == MotionEvent.ACTION_HOVER_ENTER || a == MotionEvent.ACTION_HOVER_MOVE) {
                    int id = indexAt(e.getX());
                    if (id != hovered) {
                        int old = hovered;
                        hovered = id;
                        if (old >= 0) sendTabEvent(old, android.view.accessibility.AccessibilityEvent.TYPE_VIEW_HOVER_EXIT);
                        sendTabEvent(id, android.view.accessibility.AccessibilityEvent.TYPE_VIEW_HOVER_ENTER);
                    }
                    return true;
                }
                if (a == MotionEvent.ACTION_HOVER_EXIT && hovered >= 0) {
                    sendTabEvent(hovered, android.view.accessibility.AccessibilityEvent.TYPE_VIEW_HOVER_EXIT);
                    hovered = -1;
                    return true;
                }
            } catch (Throwable t) {
                Log.w(ShoalQs.TAG, "editor tabs: hover", t);
            }
            return super.dispatchHoverEvent(e);
        }

        private void sendTabEvent(int id, int type) {
            try {
                android.view.ViewParent p = getParent();
                if (p == null) return;
                android.view.accessibility.AccessibilityEvent ev = android.view.accessibility.AccessibilityEvent.obtain(type);
                ev.setPackageName(getContext().getPackageName());
                ev.setClassName("android.widget.Button");
                ev.getText().add(id == 0 ? strings.expanded : strings.collapsed);
                ev.setSource(this, id);
                p.requestSendAccessibilityEvent(this, ev);
            } catch (Throwable t) {
                Log.w(ShoalQs.TAG, "editor tabs: event", t);
            }
        }

        /** The tab's rect in this view (the drawn halves, RTL mirrored). */
        private android.graphics.Rect tabRect(int id) {
            boolean rtl = getLayoutDirection() == LAYOUT_DIRECTION_RTL;
            int half = getWidth() / 2;
            int slot = rtl ? 1 - id : id;
            return new android.graphics.Rect(slot * half, 0, slot == 0 ? half : getWidth(), getHeight());
        }

        @Override
        protected void onDraw(Canvas c) {
            float w = getWidth(), h = getHeight();
            float half = border.getStrokeWidth() / 2f;
            border.setColor(pal.hairline);
            r.set(half, half, w - half, h - half);
            // SETG:598-605: a hairline outline only
            c.drawRoundRect(r, h / 2f, h / 2f, border);
            float in = px(ShoalEditParts.TABS_INSET);
            float iw = (w - 2 * in) / 2f;
            boolean rtl = getLayoutDirection() == LAYOUT_DIRECTION_RTL;
            String[] labels = {strings.expanded, strings.collapsed};
            for (int i = 0; i < 2; i++) {
                int slot = rtl ? 1 - i : i;
                float l = in + slot * iw;
                r.set(l, in, l + iw, h - in);
                boolean sel = i == page;
                if (sel) {
                    fillPaint.setColor(pal.accent);
                    c.drawRoundRect(r, r.height() / 2f, r.height() / 2f, fillPaint);
                }
                tp.setColor(sel ? pal.onAccent : pal.label);
                tp.setTypeface(ShoalEditParts.text(sel ? ShoalEditParts.SEMI_BOLD : ShoalEditParts.MEDIUM));
                CharSequence s = android.text.TextUtils.ellipsize(labels[i], tp, iw, android.text.TextUtils.TruncateAt.END);
                float tw = tp.measureText(s, 0, s.length());
                Paint.FontMetrics fm = tp.getFontMetrics();
                c.drawText(s, 0, s.length(), r.centerX() - tw / 2f, r.centerY() - (fm.ascent + fm.descent) / 2f, tp);
            }
        }

        @Override
        public void onInitializeAccessibilityNodeInfo(AccessibilityNodeInfo info) {
            super.onInitializeAccessibilityNodeInfo(info);
            info.setClassName("android.widget.TabWidget");
        }
    }

    // ===================================================================================================================
    // the pager (HorizontalPager :527-539): two full-width pages, swiped or picked by the tabs; both stay built
    // ===================================================================================================================

    private final class Pager extends ViewGroup {
        private float position;     // 0 = expanded, 1 = collapsed
        private ValueAnimator anim;
        private final int slop;
        private final float minFling;
        private float downX, downY, lastTouchX;
        private boolean swiping, decided;
        private VelocityTracker vt;

        Pager(Context c) {
            super(c);
            ViewConfiguration vc = ViewConfiguration.get(c);
            slop = vc.getScaledTouchSlop();
            // PagerDefaults snapVelocityThreshold (MinFlingVelocityDp = 400 dp/s)
            minFling = 400f * density;
            setClipChildren(true);
        }

        int current() {
            return Math.round(position);
        }

        @Override
        protected void onMeasure(int ws, int hs) {
            int w = MeasureSpec.getSize(ws), h = MeasureSpec.getSize(hs);
            for (int i = 0; i < getChildCount(); i++) {
                getChildAt(i).measure(MeasureSpec.makeMeasureSpec(w, MeasureSpec.EXACTLY),
                        MeasureSpec.makeMeasureSpec(h, MeasureSpec.EXACTLY));
            }
            setMeasuredDimension(w, h);
        }

        @Override
        protected void onLayout(boolean changed, int l, int t, int r, int b) {
            int w = r - l;
            boolean rtl = getLayoutDirection() == LAYOUT_DIRECTION_RTL;
            for (int i = 0; i < getChildCount(); i++) {
                int x = (rtl ? -i : i) * w;
                getChildAt(i).layout(x, 0, x + w, b - t);
            }
            apply();
        }

        private void apply() {
            boolean rtl = getLayoutDirection() == LAYOUT_DIRECTION_RTL;
            setScrollX(Math.round((rtl ? -position : position) * getWidth()));
            tabs.setPage(current());
        }

        /** animateScrollToPage with the pager's default spring. */
        void animateTo(int page) {
            if (drag != null) return;
            settle(page);
        }

        private void settle(int page) {
            if (anim != null) anim.cancel();
            float from = position;
            float to = Math.max(0, Math.min(page, getChildCount() - 1));
            anim = ValueAnimator.ofFloat(from, to);
            anim.setDuration(ShoalEditParts.SPRING_MS);
            anim.setInterpolator(ShoalEditParts.SPRING);
            anim.addUpdateListener(a -> {
                position = (float) a.getAnimatedValue();
                apply();
            });
            anim.start();
        }

        void cancelSwipe() {
            swiping = false;
            decided = false;
            if (vt != null) {
                vt.recycle();
                vt = null;
            }
            if (Math.abs(position - Math.round(position)) > 0.001f) settle(Math.round(position));
        }

        @Override
        public boolean onInterceptTouchEvent(MotionEvent e) {
            // userScrollEnabled = no tile is being dragged on either page (:538)
            if (drag != null) return false;
            switch (e.getActionMasked()) {
                case MotionEvent.ACTION_DOWN:
                    downX = lastTouchX = e.getX();
                    downY = e.getY();
                    swiping = false;
                    decided = false;
                    track(e, true);
                    if (anim != null && anim.isRunning()) {
                        anim.cancel();
                        swiping = true;
                        decided = true;
                        return true;
                    }
                    return false;
                case MotionEvent.ACTION_MOVE:
                    track(e, false);
                    if (!decided) {
                        float dx = Math.abs(e.getX() - downX), dy = Math.abs(e.getY() - downY);
                        if (dx > slop && dx > dy && inSideways(this, downX + getScrollX(), downY)) {
                            // ShoalEditScrollLock: a row that scrolls sideways (the chips) keeps the swipe, even at
                            // its end; it never turns the page
                            decided = true;
                        } else if (dx > slop && dx > dy) {
                            decided = true;
                            swiping = true;
                            lastTouchX = e.getX();
                            getParent().requestDisallowInterceptTouchEvent(true);
                        } else if (dy > slop) {
                            decided = true;
                        }
                    }
                    return swiping;
                default:
                    return false;
            }
        }

        @Override
        public boolean onTouchEvent(MotionEvent e) {
            if (drag != null) return false;
            track(e, e.getActionMasked() == MotionEvent.ACTION_DOWN);
            switch (e.getActionMasked()) {
                case MotionEvent.ACTION_DOWN:
                    downX = lastTouchX = e.getX();
                    return true;
                case MotionEvent.ACTION_MOVE: {
                    float dx = e.getX() - lastTouchX;
                    lastTouchX = e.getX();
                    if (!swiping && Math.abs(e.getX() - downX) > slop) swiping = true;
                    if (!swiping) return true;
                    boolean rtl = getLayoutDirection() == LAYOUT_DIRECTION_RTL;
                    float d = (rtl ? dx : -dx) / Math.max(1, getWidth());
                    position = Math.max(0f, Math.min(getChildCount() - 1, position + d));
                    apply();
                    return true;
                }
                case MotionEvent.ACTION_UP:
                case MotionEvent.ACTION_CANCEL: {
                    float v = 0f;
                    if (vt != null) {
                        vt.computeCurrentVelocity(1000);
                        v = vt.getXVelocity();
                        if (getLayoutDirection() == LAYOUT_DIRECTION_RTL) v = -v;
                    }
                    int target;
                    if (Math.abs(v) > minFling) {
                        target = v < 0 ? (int) Math.ceil(position) : (int) Math.floor(position);
                    } else {
                        target = Math.round(position);
                    }
                    swiping = false;
                    decided = false;
                    if (vt != null) {
                        vt.recycle();
                        vt = null;
                    }
                    settle(target);
                    return true;
                }
                default:
                    return true;
            }
        }

        /** Whether (x, y), in {@code g}'s content coordinates, is over a visible HorizontalScrollView inside it. */
        private boolean inSideways(ViewGroup g, float x, float y) {
            for (int i = g.getChildCount() - 1; i >= 0; i--) {
                View c = g.getChildAt(i);
                if (c.getVisibility() != VISIBLE) continue;
                float cx = x - c.getLeft() - c.getTranslationX(), cy = y - c.getTop() - c.getTranslationY();
                if (cx < 0 || cy < 0 || cx >= c.getWidth() || cy >= c.getHeight()) continue;
                if (c instanceof HorizontalScrollView) return true;
                if (c instanceof ViewGroup && inSideways((ViewGroup) c, cx + c.getScrollX(), cy + c.getScrollY())) {
                    return true;
                }
            }
            return false;
        }

        private void track(MotionEvent e, boolean reset) {
            if (vt == null || reset) {
                if (vt != null) vt.recycle();
                vt = VelocityTracker.obtain();
            }
            vt.addMovement(e);
        }
    }

    // ===================================================================================================================
    // a page: the part that scrolls (weight 1) over the tray pinned to the bottom
    // ===================================================================================================================

    abstract class Page extends LinearLayout {
        final ScrollView scroll;
        final LinearLayout content;
        final Tray tray;
        String selected;

        Page(Context c) {
            super(c);
            setOrientation(VERTICAL);
            setClipChildren(false);
            scroll = new ScrollView(c);
            scroll.setVerticalScrollBarEnabled(false);
            scroll.setOverScrollMode(OVER_SCROLL_NEVER);
            scroll.setClipChildren(false);
            content = new LinearLayout(c);
            content.setOrientation(VERTICAL);
            content.setClipChildren(false);
            content.setClipToPadding(false);
            // .padding(top = 4.dp, bottom = 24.dp) (:734), the page padded back in by the bleed (:530-531)
            int bleed = px(ShoalEditParts.BLEED);
            content.setPadding(bleed, px(4f), bleed, px(24f));
            scroll.addView(content, new ScrollView.LayoutParams(ScrollView.LayoutParams.MATCH_PARENT,
                    ScrollView.LayoutParams.WRAP_CONTENT));
            addView(scroll, new LayoutParams(LayoutParams.MATCH_PARENT, 0, 1f));
            // == COLORS ==
            // The tray is a translucent frosted container now, no longer an opaque slab hiding what scrolls under
            // it: the scrolling part stops drawing at its own bottom (= the tray's top, also while the tray's height
            // animates). Drawing only; the other three sides stay unclipped for lifted / dragged tiles.
            scroll.addOnLayoutChangeListener((v, l, t, r, b, ol, ot, or, ob) -> {
                int big = 1 << 14;
                android.graphics.Rect clip = new android.graphics.Rect(-big, -big, (r - l) + big, b - t);
                if (!clip.equals(v.getClipBounds())) v.setClipBounds(clip);
            });
            // == /COLORS ==
            tray = new Tray(c);
            // A rounded frosted card inset like the panel's other containers (the shade clips anything nearer the
            // screen edge than the content margin, which squared the edge-to-edge tray's corners off and left its
            // rows touching the clip); the rows keep their own BLEED padding inside the card.
            LayoutParams tlp = new LayoutParams(LayoutParams.MATCH_PARENT, LayoutParams.WRAP_CONTENT);
            tlp.setMarginStart(px(ShoalEditParts.BLEED));
            tlp.setMarginEnd(px(ShoalEditParts.BLEED));
            addView(tray, tlp);
        }

        void add(View v, int height, int topGapDp) {
            LayoutParams lp = new LayoutParams(LayoutParams.MATCH_PARENT, height);
            lp.topMargin = px(topGapDp);
            content.addView(v, lp);
        }

        abstract void render();

        abstract void restyle();

        /** DragAndDropState.onMoved + the page's hover, at (x, y) in the editor's coordinates. */
        abstract void hover(float x, float y);

        /** onDrop: commit what the drag shows. */
        abstract void drop();

        /** state.onDrop(): the drag's transient state is cleared. */
        abstract void dragEnded();

        /** A drag out of the tray started (dragAndDropTileSource with onStarted = {} on the base page). */
        void onAddDragStart() {}

        /** The page's onDragStart: a drag clears the selection. */
        void onDragStart() {
            selected = null;
        }

        void onTileClick(String spec) {
            selected = spec != null && spec.equals(selected) ? null : spec;
            render();
        }

        RectF bounds(View v) {
            return ShoalEditParts.boundsIn(v, ShoalEditView.this);
        }

        /** The view for {@code spec} in {@code views}, made if missing. */
        ShoalEditTileView tileView(HashMap<String, ShoalEditTileView> views, String spec, int kind) {
            ShoalEditTileView v = views.get(spec);
            ShoalEditTiles.Tile t = bySpec.get(spec);
            if (t == null) {
                t = new ShoalEditTiles.Tile(spec);
                bySpec.put(spec, t);
            }
            if (v == null || v.tile != t) {
                v = new ShoalEditTileView(getContext(), kind, t, pal);
                final ShoalEditTileView view = v;
                if (kind == ShoalEditTileView.TRAY) {
                    v.setOnClickListener(x -> onTrayClick(spec));
                    v.setOnLongClickListener(x -> {
                        beginDrag(view, spec, ADD, this);
                        return true;
                    });
                } else {
                    v.setOnClickListener(x -> onTileClick(spec));
                    v.setOnLongClickListener(x -> {
                        beginDrag(view, spec, MOVE, this);
                        return true;
                    });
                }
                views.put(spec, v);
            }
            v.syncTile();
            return v;
        }

        abstract void onTrayClick(String spec);
    }

    // ===================================================================================================================
    // the tray (ShoalEditTraySurface :1408-1469 + ShoalEditAvailable :1471-1584 + the options :1635-1847)
    // ===================================================================================================================

    /**
     * A recessed sheet with round top corners pinned under the page: Track fill, a 1 dp hairline along the top edge and
     * round the two corners only, navigation bar padding, its height animated (animateContentSize).
     */
    final class Tray extends FrameLayout {
        final ScrollView body;
        private final Paint surface = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint edge = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Path path = new Path();
        private int shownHeight = -1, targetHeight = -1;
        private ValueAnimator sizeAnim;

        Tray(Context c) {
            super(c);
            setWillNotDraw(false);
            setClipChildren(true);
            setClickable(true);     // .scrollable(vertical) on the tray: a drag on it goes nowhere else
            body = new ScrollView(c);
            body.setOverScrollMode(OVER_SCROLL_NEVER);
            addView(body, new LayoutParams(LayoutParams.MATCH_PARENT, LayoutParams.WRAP_CONTENT));
            edge.setStyle(Paint.Style.STROKE);
            edge.setStrokeWidth(Math.max(1, px(1f)));
        }

        @Override
        protected void onMeasure(int ws, int hs) {
            // The weighted tile list needs a usable drag target between its two 48 dp edge zones.
            // Split very short pages evenly after the navigation inset. Keep the tray pinned.
            int limit = Integer.MAX_VALUE;
            if (MeasureSpec.getMode(hs) != MeasureSpec.UNSPECIFIED) {
                int page = MeasureSpec.getSize(hs);
                int usable = Math.max(0, page - getPaddingTop() - getPaddingBottom());
                limit = page - Math.min(px(112f), usable / 2);
                hs = MeasureSpec.makeMeasureSpec(limit, MeasureSpec.AT_MOST);
            }
            super.onMeasure(ws, hs);
            // Keep the category chips pinned when the normal capped grid fits. Otherwise scroll
            // the entire tray (including the chips) and give the inner grid its full height.
            // Recompute the normal height even when returning from a compact landscape layout.
            View child = body.getChildAt(0);
            if (child instanceof Available) {
                CappedScroll grid = ((Available) child).gridScroll;
                if (grid.getVisibility() == VISIBLE) {
                    int normal = child.getMeasuredHeight() - Math.max(0, grid.getMeasuredHeight() - grid.max);
                    boolean expand = normal > body.getMeasuredHeight();
                    if (expand != grid.expanded) {
                        grid.expanded = expand;
                        grid.forceLayout();
                        child.forceLayout();
                        body.forceLayout();
                        super.onMeasure(ws, hs);
                    }
                }
            }
            int natural = getMeasuredHeight();
            if (targetHeight < 0 || !isLaidOut()) {
                targetHeight = shownHeight = natural;
            } else if (natural != targetHeight) {
                targetHeight = natural;
                final int from = shownHeight, to = natural;
                if (sizeAnim != null) sizeAnim.cancel();
                sizeAnim = ValueAnimator.ofFloat(0f, 1f);
                sizeAnim.setDuration(ShoalEditParts.SPRING_MS);
                sizeAnim.setInterpolator(ShoalEditParts.SPRING);
                sizeAnim.addUpdateListener(a -> {
                    shownHeight = Math.round(from + (to - from) * (float) a.getAnimatedValue());
                    requestLayout();
                });
                sizeAnim.start();
            }
            setMeasuredDimension(getMeasuredWidth(), Math.min(shownHeight, limit));
        }

        @Override
        protected void onLayout(boolean changed, int l, int t, int r, int b) {
            // content placed at the top (animateContentSize clips it to the animated size)
            for (int i = 0; i < getChildCount(); i++) {
                View v = getChildAt(i);
                v.layout(0, getPaddingTop(), r - l, getPaddingTop() + v.getMeasuredHeight());
            }
        }

        @Override
        protected void onDraw(Canvas c) {
            float w = getWidth(), h = getHeight();
            float radius = px(ShoalEditParts.TRAY_RADIUS);
            surface.setColor(pal.track);
            path.reset();
            path.addRoundRect(new RectF(0, 0, w, h + radius), new float[] {radius, radius, radius, radius, 0, 0, 0, 0},
                    Path.Direction.CW);
            c.drawPath(path, surface);
            edge.setColor(pal.hairline);
            float half = edge.getStrokeWidth() / 2f;
            path.reset();
            path.moveTo(half, radius);
            path.arcTo(new RectF(half, half, 2 * radius, 2 * radius), 180f, 90f, false);
            path.lineTo(w - radius, half);
            path.arcTo(new RectF(w - 2 * radius, half, w - half, 2 * radius), 270f, 90f, false);
            c.drawPath(path, edge);
        }

        void show(View v) {
            if (body.getChildCount() == 1 && body.getChildAt(0) == v) return;
            body.scrollTo(0, 0);
            body.removeAllViews();
            body.addView(v, new ScrollView.LayoutParams(LayoutParams.MATCH_PARENT, LayoutParams.WRAP_CONTENT));
        }
    }

    /** ShoalEditAvailable: handle, title row with count and hint, category chips, five columns of tiles. */
    final class Available extends LinearLayout {
        final Page page;
        int category = -1;          // -1 = All
        private final View handle;
        private final GradientDrawable handleBg = new GradientDrawable();
        private final TextView title, count, hint;
        private final HorizontalScrollView chipsScroll;
        private final LinearLayout chips;
        private final CappedScroll gridScroll;
        private final ShoalEditBoxes.TrayGrid grid;
        final HashMap<String, ShoalEditTileView> views = new HashMap<>();

        Available(Context c, Page page) {
            super(c);
            this.page = page;
            setOrientation(VERTICAL);
            int bleed = px(ShoalEditParts.BLEED);
            handle = new View(c);
            handleBg.setCornerRadius(10000f);
            handle.setBackground(handleBg);
            LayoutParams hl = new LayoutParams(px(36f), px(4f));
            hl.gravity = Gravity.CENTER_HORIZONTAL;
            addView(handle, hl);
            LinearLayout row = new LinearLayout(c);
            row.setOrientation(HORIZONTAL);
            row.setGravity(Gravity.CENTER_VERTICAL);
            row.setPadding(bleed, 0, bleed, 0);
            title = ShoalEditParts.text(c, ShoalEditParts.display(ShoalEditParts.SEMI_BOLD), 15f, pal.onTileOff, 1);
            title.setText(strings.available);
            row.addView(title);
            count = ShoalEditParts.text(c, ShoalEditParts.mono(ShoalEditParts.NORMAL), 11f, pal.accentText, 1);
            LayoutParams cl = new LayoutParams(LayoutParams.WRAP_CONTENT, LayoutParams.WRAP_CONTENT);
            cl.setMarginStart(px(8f));
            row.addView(count, cl);
            View spacer = new View(c);
            LayoutParams sl = new LayoutParams(0, 1, 0f);
            row.addView(spacer, sl);
            hint = ShoalEditParts.text(c, ShoalEditParts.mono(ShoalEditParts.NORMAL), 11f, pal.muted, 3);
            // the hint takes what the title leaves, on a second line where one is not enough
            hint.setGravity(Gravity.END | Gravity.CENTER_VERTICAL);
            LayoutParams hl2 = new LayoutParams(0, LayoutParams.WRAP_CONTENT, 1f);
            hl2.setMarginStart(px(12f));
            row.addView(hint, hl2);
            LayoutParams rl = new LayoutParams(LayoutParams.MATCH_PARENT, LayoutParams.WRAP_CONTENT);
            rl.topMargin = px(12f);
            addView(row, rl);
            chipsScroll = new HorizontalScrollView(c);
            chipsScroll.setHorizontalScrollBarEnabled(false);
            chipsScroll.setOverScrollMode(OVER_SCROLL_NEVER);
            chips = new LinearLayout(c);
            chips.setOrientation(HORIZONTAL);
            // the chips are one row of equal pills: a label's script or weight must not move its pill
            chips.setBaselineAligned(false);
            chips.setPadding(bleed, 0, bleed, 0);
            chipsScroll.addView(chips, new FrameLayout.LayoutParams(FrameLayout.LayoutParams.WRAP_CONTENT,
                    px(ShoalEditParts.CHIP_HEIGHT)));
            LayoutParams chl = new LayoutParams(LayoutParams.MATCH_PARENT, px(ShoalEditParts.CHIP_HEIGHT));
            chl.topMargin = px(12f);
            addView(chipsScroll, chl);
            gridScroll = new CappedScroll(c, px(ShoalEditParts.TRAY_GRID_MAX_HEIGHT));
            grid = new ShoalEditBoxes.TrayGrid(c);
            grid.setPadding(bleed, 0, bleed, 0);
            gridScroll.addView(grid, new ScrollView.LayoutParams(ScrollView.LayoutParams.MATCH_PARENT,
                    ScrollView.LayoutParams.WRAP_CONTENT));
            LayoutParams gl = new LayoutParams(LayoutParams.MATCH_PARENT, LayoutParams.WRAP_CONTENT);
            gl.topMargin = px(12f);
            addView(gridScroll, gl);
        }

        void bind(List<ShoalEditTiles.Tile> available, boolean folded, String hintText, boolean hintMarked) {
            // In landscape the page is short, and a tray with no tile in it has nothing under its title to filter or
            // show: it ends there, as while folded, and leaves the height to the tiles. Portrait keeps IchthysOS's tray.
            boolean bare = folded || available.isEmpty() && getResources().getConfiguration().orientation
                    == android.content.res.Configuration.ORIENTATION_LANDSCAPE;
            // padding(top = 8, bottom = if (folded) 12 else 22) (:1505)
            setPadding(0, px(8f), 0, px(bare ? 12f : 22f));
            handleBg.setColor(pal.dotInactive);
            title.setTextColor(pal.onTileOff);
            count.setTextColor(pal.accentText);
            count.setText(String.valueOf(available.size()));
            hint.setText(hintText);
            hint.setTextColor(hintMarked ? pal.accentText : pal.muted);
            chipsScroll.setVisibility(bare ? GONE : VISIBLE);
            gridScroll.setVisibility(bare ? GONE : VISIBLE);
            if (bare) return;
            // groupAndSort; a category that ran out of tiles falls back to All (:1491-1499)
            List<List<ShoalEditTiles.Tile>> grouped = ShoalTileRules.groupAndSort(available);
            int shownCategory = category >= 0 && !grouped.get(category).isEmpty() ? category : -1;
            ArrayList<ShoalEditTiles.Tile> shown = new ArrayList<>();
            if (shownCategory < 0) {
                for (List<ShoalEditTiles.Tile> g : grouped) shown.addAll(g);
            } else {
                shown.addAll(grouped.get(shownCategory));
            }
            chips.removeAllViews();
            addChip(ShoalEditParts.str(getContext(), "ichthys_qs_edit_category_all", strings.all), shownCategory < 0, -1, true);
            for (int i = 0; i < grouped.size(); i++) {
                if (grouped.get(i).isEmpty()) continue;
                addChip(ShoalEditParts.str(getContext(), ShoalTileRules.CATEGORY_LABEL_RES[i],
                        ShoalPanelLabels.text(ShoalTileRules.CATEGORY_LABEL_EN[i])), shownCategory == i, i, false);
            }
            ArrayList<View> tileViews = new ArrayList<>();
            java.util.HashSet<String> keep = new java.util.HashSet<>();
            String addFormat = ShoalEditParts.str(getContext(), "accessibility_qs_edit_named_tile_add_action",
                    ShoalPanelLabels.text("Add %1$s to the last position"));
            for (ShoalEditTiles.Tile t : shown) {
                ShoalEditTileView v = page.tileView(views, t.spec, ShoalEditTileView.TRAY);
                v.restyle(pal);
                v.description = t.label.toString();
                final String clickLabel = fmt(addFormat, t.label);
                v.setAccessibilityDelegate(new View.AccessibilityDelegate() {
                    @Override
                    public void onInitializeAccessibilityNodeInfo(View host, AccessibilityNodeInfo info) {
                        super.onInitializeAccessibilityNodeInfo(host, info);
                        info.addAction(new AccessibilityNodeInfo.AccessibilityAction(
                                AccessibilityNodeInfo.ACTION_CLICK, clickLabel));
                    }
                });
                tileViews.add(v);
                keep.add(t.spec);
            }
            views.keySet().retainAll(keep);
            ArrayList<CharSequence> names = new ArrayList<>();
            for (ShoalEditTiles.Tile t : available) names.add(t.label);
            grid.setNames(names);
            grid.setChildren(tileViews);
        }

        private void addChip(String label, boolean selected, int value, boolean first) {
            ShoalEditParts.Chip chip = new ShoalEditParts.Chip(getContext(), label);
            chip.apply(selected, pal);
            chip.setOnClickListener(v -> {
                category = value;
                page.render();
            });
            LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(LinearLayout.LayoutParams.WRAP_CONTENT,
                    px(ShoalEditParts.CHIP_HEIGHT));
            if (!first) lp.setMarginStart(px(6f));
            chips.addView(chip, lp);
        }
    }

    /** A ScrollView no taller than {@code max} (heightIn(max = TRAY_GRID_MAX_HEIGHT)). */
    private static final class CappedScroll extends ScrollView {
        private final int max;
        private boolean expanded;

        CappedScroll(Context c, int max) {
            super(c);
            this.max = max;
            setVerticalScrollBarEnabled(false);
            setOverScrollMode(OVER_SCROLL_NEVER);
        }

        @Override
        protected void onMeasure(int ws, int hs) {
            super.onMeasure(ws, expanded ? MeasureSpec.makeMeasureSpec(0, MeasureSpec.UNSPECIFIED)
                    : MeasureSpec.makeMeasureSpec(max, MeasureSpec.AT_MOST));
        }
    }

    /** The head of a tile's options (ShoalEditOptionsHeader :1748-1804) and the folded tray (:1806-1847). */
    final class Options extends LinearLayout {
        private final IconRing ring;
        private final TextView name, place;
        private final ShoalEditParts.RoundButton deselect;
        final LinearLayout actions;
        private final LinearLayout folded;
        private final TextView foldedLabel, foldedCount;
        private final GradientDrawable foldedBg = new GradientDrawable();
        private final View chevron;

        Options(Context c, Runnable onDeselect) {
            super(c);
            setOrientation(VERTICAL);
            int bleed = px(ShoalEditParts.BLEED);
            // padding(top = 14, bottom = 18), spacedBy(14) (:1673-1676), the bleed (:1379)
            setPadding(bleed, px(14f), bleed, px(18f));
            LinearLayout head = new LinearLayout(c);
            head.setOrientation(HORIZONTAL);
            head.setGravity(Gravity.CENTER_VERTICAL);
            ring = new IconRing(c);
            head.addView(ring, new LayoutParams(px(40f), px(40f)));
            LinearLayout texts = new LinearLayout(c);
            texts.setOrientation(VERTICAL);
            name = ShoalEditParts.text(c, ShoalEditParts.text(ShoalEditParts.SEMI_BOLD), 15f, pal.onTileOff, 1);
            texts.addView(name);
            place = ShoalEditParts.text(c, ShoalEditParts.mono(ShoalEditParts.NORMAL), 11f, pal.muted, 1);
            LayoutParams pl = new LayoutParams(LayoutParams.WRAP_CONTENT, LayoutParams.WRAP_CONTENT);
            pl.topMargin = px(2f);
            texts.addView(place, pl);
            LayoutParams tl = new LayoutParams(0, LayoutParams.WRAP_CONTENT, 1f);
            tl.setMarginStart(px(12f));
            head.addView(texts, tl);
            deselect = new ShoalEditParts.RoundButton(c, ShoalEditParts.CLOSE, strings.deselect, pal);
            deselect.setOnClickListener(v -> onDeselect.run());
            LayoutParams dl = new LayoutParams(px(ShoalEditParts.BUTTON), px(ShoalEditParts.BUTTON));
            dl.setMarginStart(px(12f));
            head.addView(deselect, dl);
            addView(head);
            actions = new LinearLayout(c);
            actions.setOrientation(HORIZONTAL);
            LayoutParams al = new LayoutParams(LayoutParams.MATCH_PARENT, px(ShoalEditParts.ACTION_HEIGHT));
            al.topMargin = px(14f);
            addView(actions, al);
            // ShoalEditFoldedTray: ACTION_HEIGHT pill with a hairline, padding 16, spacedBy 8
            folded = new LinearLayout(c);
            folded.setOrientation(HORIZONTAL);
            folded.setGravity(Gravity.CENTER_VERTICAL);
            folded.setPadding(px(16f), 0, px(16f), 0);
            foldedBg.setCornerRadius(10000f);
            folded.setBackground(foldedBg);
            folded.setClickable(true);
            folded.setOnClickListener(v -> onDeselect.run());
            foldedLabel = ShoalEditParts.text(c, ShoalEditParts.text(ShoalEditParts.SEMI_BOLD), 13f, pal.label, 1);
            foldedLabel.setText(strings.available);
            folded.addView(foldedLabel);
            foldedCount = ShoalEditParts.text(c, ShoalEditParts.mono(ShoalEditParts.NORMAL), 11f, pal.accentText, 1);
            LayoutParams fcl = new LayoutParams(LayoutParams.WRAP_CONTENT, LayoutParams.WRAP_CONTENT);
            fcl.setMarginStart(px(8f));
            folded.addView(foldedCount, fcl);
            View sp = new View(c);
            LayoutParams spl = new LayoutParams(0, 1, 1f);
            spl.setMarginStart(px(8f));
            folded.addView(sp, spl);
            chevron = new GlyphView(c, ShoalEditParts.CHEVRON_UP);
            LayoutParams chl = new LayoutParams(px(16f), px(16f));
            chl.setMarginStart(px(8f));
            folded.addView(chevron, chl);
            LayoutParams fl = new LayoutParams(LayoutParams.MATCH_PARENT, px(ShoalEditParts.ACTION_HEIGHT));
            fl.topMargin = px(14f);
            addView(folded, fl);
        }

        void relabel() {
            foldedLabel.setText(strings.available);
            deselect.setContentDescription(strings.deselect);
        }

        void bind(ShoalEditTiles.Tile tile, String placeText, int availableCount) {
            ring.bind(tile);
            name.setText(tile.label);
            name.setTextColor(pal.onTileOff);
            place.setText(placeText);
            place.setTextColor(pal.muted);
            deselect.restyle(pal);
            foldedBg.setColor(0);              // SETG:1817-1826: a hairline outline only
            foldedBg.setStroke(Math.max(1, px(1f)), pal.hairline);
            foldedLabel.setTextColor(pal.label);
            foldedCount.setTextColor(pal.accentText);
            foldedCount.setText(String.valueOf(availableCount));
            chevron.invalidate();
        }

        /** The action buttons, each weight 1, ACTION_HEIGHT high, 8 dp apart (:1685-1686). */
        void setActions(View... buttons) {
            actions.removeAllViews();
            for (int i = 0; i < buttons.length; i++) {
                LayoutParams lp = new LayoutParams(0, LayoutParams.MATCH_PARENT, 1f);
                if (i > 0) lp.setMarginStart(px(8f));
                actions.addView(buttons[i], lp);
            }
        }
    }

    /** 40 dp circle with a 1.5 dp mark ring, the tile's 20 dp icon in the mark colour (:1759-1771). */
    private final class IconRing extends View {
        private final Paint p = new Paint(Paint.ANTI_ALIAS_FLAG);
        private Drawable icon;

        IconRing(Context c) {
            super(c);
            p.setStyle(Paint.Style.STROKE);
            p.setStrokeWidth(1.5f * density);
        }

        void bind(ShoalEditTiles.Tile t) {
            icon = null;
            if (t.icon != null) {
                Drawable.ConstantState cs = t.icon.getConstantState();
                icon = (cs != null ? cs.newDrawable(getResources()) : t.icon).mutate();
            }
            invalidate();
        }

        @Override
        protected void onDraw(Canvas c) {
            p.setColor(pal.accentGraphic);
            float w = getWidth(), h = getHeight();
            c.drawCircle(w / 2f, h / 2f, Math.min(w, h) / 2f - p.getStrokeWidth() / 2f, p);
            if (icon != null) {
                // == GEOMETRY == the glyph at IchthysOS's size, centred by its own box (ShoalIcons.place)
                ShoalIcons.paint(c, icon, w / 2f, h / 2f, px(ShoalPanelView.ICON), density, pal.accentGraphic);
                // == /GEOMETRY ==
            }
        }
    }

    /** A 16 dp line glyph in Label (ShoalEditGlyph). */
    private final class GlyphView extends View {
        private final int glyph;

        GlyphView(Context c, int glyph) {
            super(c);
            this.glyph = glyph;
        }

        @Override
        protected void onDraw(Canvas c) {
            ShoalEditParts.glyph(c, getContext(), glyph, 0, 0, Math.min(getWidth(), getHeight()), pal.label);
        }
    }

    /** ShoalEditSectionLabel (:1033-1053): uppercase label 0.08 em, count in the accent text colour, hint at the end. */
    private final class SectionLabel extends LinearLayout {
        final TextView label, count, hint;

        SectionLabel(Context c) {
            super(c);
            setOrientation(HORIZONTAL);
            setGravity(Gravity.CENTER_VERTICAL);
            label = ShoalEditParts.text(c, ShoalEditParts.mono(ShoalEditParts.NORMAL), 11f, pal.muted, 1);
            ShoalEditParts.tracking(label, 0.08f);
            addView(label);
            count = ShoalEditParts.text(c, ShoalEditParts.mono(ShoalEditParts.NORMAL), 11f, pal.accentText, 1);
            LayoutParams cl = new LayoutParams(LayoutParams.WRAP_CONTENT, LayoutParams.WRAP_CONTENT);
            cl.setMarginStart(px(8f));
            addView(count, cl);
            // the hint takes the rest of the row and wraps there: at large sizes it has no room for one line
            hint = ShoalEditParts.text(c, ShoalEditParts.mono(ShoalEditParts.NORMAL), 11f, pal.muted, 4);
            hint.setGravity(Gravity.END);
            LayoutParams hl = new LayoutParams(0, LayoutParams.WRAP_CONTENT, 1f);
            hl.setMarginStart(px(16f));
            addView(hint, hl);
            setBaselineAligned(false);
            setMinimumHeight(px(ShoalEditParts.SECTION_LABEL_HEIGHT));
        }

        void bind(String text, String number, int numberColor, String hintText) {
            label.setText(text.toUpperCase(Locale.getDefault()));
            label.setTextColor(pal.muted);
            count.setText(number);
            count.setTextColor(numberColor);
            hint.setText(hintText != null ? hintText : "");
            hint.setVisibility(hintText != null ? VISIBLE : GONE);
            hint.setTextColor(pal.muted);
        }
    }

    private TextView hintText(Context c) {
        TextView t = ShoalEditParts.text(c, ShoalEditParts.mono(ShoalEditParts.NORMAL), 11.5f, pal.muted, 20);
        t.setSingleLine(false);
        t.setEllipsize(null);
        ShoalEditParts.lineHeight(t, 17f);
        return t;
    }

    // ===================================================================================================================
    // the expanded page (ShoalEditExpandedPage :636-885) and its drop targets (ShoalEditState :223-385)
    // ===================================================================================================================

    private static final int T_BIG = 0, T_CIRCLE = 1, T_TRAY = 2, T_JUNCTION = 3;

    private final class ExpandedPage extends Page {
        private final SectionLabel bigLabel, circleLabel;
        private final ShoalEditBoxes.WideBox wideBox;
        private final ShoalEditBoxes.HoneyBox honeyBox;
        private final TextView hint;
        private final HashMap<String, ShoalEditTileView> wideViews = new HashMap<>(), circleViews = new HashMap<>();
        private final HashMap<Integer, ShoalEditJunctionView> junctionViews = new HashMap<>();
        /** The free junction waiting for a tile from the tray, if one was tapped (ShoalEditState.pickSlot). */
        Integer pickSlot;
        private ShoalEditBoxes.Empty noBig, noCircles;
        private final Available available;
        private final Options options;
        /** What dropping the dragged tile now would give (ShoalEditState.preview). */
        ShoalEditLayout preview;
        /** The current target (kind, index) or null. */
        private int[] target;
        private ValueAnimator autoScroll;
        private Integer autoScrollTarget;

        ExpandedPage(Context c) {
            super(c);
            bigLabel = new SectionLabel(c);
            add(bigLabel, LayoutParams.WRAP_CONTENT, 0);
            wideBox = new ShoalEditBoxes.WideBox(c);
            add(wideBox, LayoutParams.WRAP_CONTENT, 4);
            circleLabel = new SectionLabel(c);
            add(circleLabel, LayoutParams.WRAP_CONTENT, 14);
            honeyBox = new ShoalEditBoxes.HoneyBox(c);
            add(honeyBox, LayoutParams.WRAP_CONTENT, 4);
            hint = hintText(c);
            add(hint, LayoutParams.WRAP_CONTENT, 18);
            available = new Available(c, this);
            options = new Options(c, () -> {
                selected = null;
                render();
            });
            // ShoalEditAutoScroll's snapshotFlow on the scroll value: re-hover while the tiles move under the finger
            scroll.setOnScrollChangeListener((v, x, y, ox, oy) -> {
                Drag d = dragOf(this);
                if (d != null) hover(d.x, d.y);
            });
        }

        @Override
        void restyle() {
            for (ShoalEditTileView v : wideViews.values()) v.restyle(pal);
            for (ShoalEditTileView v : circleViews.values()) v.restyle(pal);
            for (ShoalEditTileView v : available.views.values()) v.restyle(pal);
            for (ShoalEditJunctionView v : junctionViews.values()) v.restyle(pal);
            if (noBig != null) noBig.restyle(pal);
            if (noCircles != null) noCircles.restyle(pal);
        }

        void scrollToTop() {
            scroll.smoothScrollTo(0, 0);
        }

        @Override
        void render() {
            ShoalEditLayout committed = committed();
            // LaunchedEffect(committed) (:672-682): a selection that left the layout goes, and so does a picked junction
            // that no longer exists or got a tile
            if (selected != null && !committed.contains(selected)) selected = null;
            if (pickSlot != null && (pickSlot >= committed.junctionCount() || committed.junctionTile(pickSlot) != null)) {
                pickSlot = null;
            }
            ShoalEditLayout layout = preview != null ? preview : committed;
            Drag d = dragOf(this);
            java.util.Set<Integer> marked = selected == null ? new java.util.HashSet<>()
                    : committed.junctionsFor(selected);

            bigLabel.bind(strings.bigTiles, String.valueOf(layout.big.size()), pal.accentText, strings.dragToReorder);
            ArrayList<View> wides = new ArrayList<>();
            if (layout.big.isEmpty()) {
                if (noBig == null) noBig = new ShoalEditBoxes.Empty(getContext(), strings.noBig, pal);
                wides.add(noBig);
                wideViews.clear();
            } else {
                java.util.HashSet<String> keep = new java.util.HashSet<>(layout.big);
                wideViews.keySet().retainAll(keep);
                int junctions = layout.junctionCount();
                for (int i = 0; i < layout.big.size(); i++) {
                    String spec = layout.big.get(i);
                    ShoalEditTileView v = tileView(wideViews, spec, ShoalEditTileView.WIDE);
                    v.setState(spec.equals(selected), isMoving(this, spec));
                    // in the editor every junction is drawn, free or not, so every corner next to one is scooped
                    int row = i / 2;
                    int above = ShoalEditLayout.below(row - 1), below = ShoalEditLayout.below(row);
                    v.setScoops(above >= 0 && above < junctions, below >= 0 && below < junctions, i % 2 == 0);
                    wides.add(v);
                }
                junctionViews.keySet().removeIf(k -> k >= junctions);
                for (int slot = 0; slot < junctions; slot++) {
                    ShoalEditJunctionView jv = junctionView(slot);
                    String spec = layout.junctionTile(slot);
                    ShoalEditTiles.Tile t = spec != null ? bySpec.get(spec) : null;
                    jv.bind(t, spec != null && spec.equals(selected), marked.contains(slot)
                            || (pickSlot != null && pickSlot == slot), spec != null && isMoving(this, spec));
                    wides.add(jv);
                }
            }
            wideBox.setChildren(wides);

            List<String> circles = layout.shownCircles();
            circleLabel.bind(strings.circles, String.valueOf(circles.size()), pal.accentText, null);
            ArrayList<View> cs = new ArrayList<>();
            if (circles.isEmpty()) {
                if (noCircles == null) noCircles = new ShoalEditBoxes.Empty(getContext(), strings.noCircles, pal);
                cs.add(noCircles);
                circleViews.clear();
            } else {
                java.util.HashSet<String> keep = new java.util.HashSet<>(circles);
                circleViews.keySet().retainAll(keep);
                for (String spec : circles) {
                    ShoalEditTileView v = tileView(circleViews, spec, ShoalEditTileView.CIRCLE);
                    v.setState(spec.equals(selected), isMoving(this, spec));
                    cs.add(v);
                }
            }
            honeyBox.setChildren(cs);

            // the hint (:846-870)
            ShoalEditTiles.Tile sel = selected != null ? bySpec.get(selected) : null;
            hint.setTextColor(pal.muted);
            if (pickSlot != null) hint.setText(fmt(strings.hintPick, pickSlot + 1));
            else if (sel != null && !marked.isEmpty()) hint.setText(fmt(strings.hintSelectedJunctions, sel.label));
            else if (sel != null) hint.setText(fmt(strings.hintSelected, sel.label));
            else hint.setText(strings.hintIdle);

            // the tray (ShoalEditTray :1346-1406): every tile not in the expanded panel
            ArrayList<ShoalEditTiles.Tile> avail = new ArrayList<>();
            for (ShoalEditTiles.Tile t : tiles) if (!committed.contains(t.spec)) avail.add(t);
            boolean dragging = d != null;
            if (sel != null && !dragging) {
                bindOptions(committed, sel, avail.size());
                tray.show(options);
            } else {
                String h;
                if (dragging && d.type == MOVE && removable(d)) h = strings.trayRemove;
                else if (dragging) h = "";
                else if (pickSlot != null) h = fmt(strings.trayHintPick, pickSlot + 1);
                else h = strings.trayHint;
                if (tray.body.getChildAt(0) != available) available.category = -1;   // ShoalEditAvailable re-enters
                available.bind(avail, dragging, h, pickSlot != null && !dragging);
                tray.show(available);
            }
            tray.invalidate();
        }

        private ShoalEditJunctionView junctionView(int slot) {
            ShoalEditJunctionView v = junctionViews.get(slot);
            if (v == null) {
                v = new ShoalEditJunctionView(getContext(), slot, pal);
                final ShoalEditJunctionView view = v;
                v.setOnClickListener(x -> onJunctionClick(slot));
                v.setOnLongClickListener(x -> {
                    String spec = committed().junctionTile(slot);
                    if (spec == null) return false;
                    beginDrag(view, spec, MOVE, this);
                    return true;
                });
                junctionViews.put(slot, v);
            }
            return v;
        }

        @Override
        void onTileClick(String spec) {
            pickSlot = null;
            super.onTileClick(spec);
        }

        /** onJunctionClick (:688-700). */
        private void onJunctionClick(int slot) {
            ShoalEditLayout c = committed();
            String tile = c.junctionTile(slot);
            if (selected != null && !selected.equals(tile)) {
                // tap then tap: the selected tile goes to the junction, swapping with what is there
                ShoalEditLayout next = c.toJunction(selected, slot);
                if (next != null) commit(next);
                else if (tile != null) onTileClick(tile);
            } else if (tile != null) {
                onTileClick(tile);
            } else {
                pickSlot = pickSlot != null && pickSlot == slot ? null : slot;
                render();
            }
        }

        @Override
        void onDragStart() {
            super.onDragStart();
            pickSlot = null;        // ShoalEditState.onStarted (:267-273)
        }

        @Override
        void onAddDragStart() {
            pickSlot = null;        // a drag from the tray too (:708 onStarted), the selection stays
        }

        private boolean removable(Drag d) {
            // isDraggedCellRemovable (:237-239): a tile from the tray goes back to it; a panel tile only while the
            // panel keeps more than the minimum (EditModeViewModel.kt:132, :144-148)
            ShoalEditTiles.Tile t = bySpec.get(d.spec);
            return d.type == ADD || (t != null && t.removable && canRemove());
        }

        /** ShoalEditOptions (:1639-1746). */
        private void bindOptions(ShoalEditLayout layout, ShoalEditTiles.Tile tile, int availableCount) {
            String spec = tile.spec;
            ShoalEditLayout.Place place = layout.placeOf(spec);
            String placeText = "";
            if (place != null && place.kind == ShoalEditLayout.BIG) {
                placeText = fmt(place.index % 2 == 0 ? strings.placeBigLeft : strings.placeBigRight, place.index / 2 + 1);
            } else if (place != null && place.kind == ShoalEditLayout.JUNCTION) {
                placeText = fmt(strings.placeJunction, place.index + 1);
            } else if (place != null && place.kind == ShoalEditLayout.CIRCLE) {
                placeText = fmt(strings.placeCircle,
                        ShoalEditLayout.honeycombRowOf(place.index, layout.shownCircles().size()) + 1);
            }
            options.bind(tile, placeText, availableCount);
            ShoalEditParts.Pill remove = new ShoalEditParts.Pill(getContext(),
                    ShoalEditParts.str(getContext(), "qs_customize_remove", ShoalPanelLabels.text("Remove")), ShoalEditParts.OUTLINE, pal);
            remove.setEnabled(tile.removable && canRemove());
            remove.setOnClickListener(v -> {
                if (canRemove()) commit(committed().remove(spec));
            });
            if (place != null && place.kind == ShoalEditLayout.JUNCTION) {
                // :1687-1703: Make big / Make small / Remove
                ShoalEditParts.Pill big = new ShoalEditParts.Pill(getContext(), strings.makeBig, ShoalEditParts.TILE, pal);
                big.setOnClickListener(v -> commit(committed().toBig(spec)));
                ShoalEditParts.Pill small = new ShoalEditParts.Pill(getContext(), strings.makeSmall, ShoalEditParts.TILE, pal);
                small.setOnClickListener(v -> commit(committed().toCircle(spec, 0)));
                options.setActions(big, small, remove);
                return;
            }
            boolean isBig = place != null && place.kind == ShoalEditLayout.BIG;
            // a tile changing size lands at the end of the big tiles / the front of the circles (:1711-1715)
            ShoalEditParts.Pill size = new ShoalEditParts.Pill(getContext(), isBig ? strings.makeSmall : strings.makeBig,
                    ShoalEditParts.TILE, pal);
            size.setOnClickListener(v -> commit(isBig ? committed().toCircle(spec, 0) : committed().toBig(spec)));
            int free = layout.freeJunctionFor(spec);
            ShoalEditParts.Pill toJunction = new ShoalEditParts.Pill(getContext(), strings.toJunction, ShoalEditParts.ACCENT,
                    pal);
            toJunction.setEnabled(free >= 0);
            toJunction.setOnClickListener(v -> {
                int slot = committed().freeJunctionFor(spec);
                if (slot >= 0) commit(committed().toJunction(spec, slot));
            });
            options.setActions(size, toJunction, remove);
        }

        @Override
        void onTrayClick(String spec) {
            // :701-707: to the picked junction, else appended as a circle
            Integer slot = pickSlot;
            pickSlot = null;
            ShoalEditLayout next = slot != null ? committed().toJunction(spec, slot) : null;
            commit(next != null ? next : committed().toCircle(spec));
            render();
        }

        // --- drop targets -------------------------------------------------------------------------------------------

        @Override
        void hover(float x, float y) {
            Drag d = dragOf(this);
            if (d == null) return;
            ShoalEditLayout committed = committed();
            int[] next = targetAt(x, y, d.spec, committed);
            updateAutoScroll(y);
            if (java.util.Arrays.equals(next, target)) return;
            target = next;
            // (null over the tile's own place or junction: it stays where it is)
            preview = next == null ? null : committed.dropOn(d.spec,
                    next[0] == T_BIG ? ShoalEditLayout.BIG : next[0] == T_JUNCTION ? ShoalEditLayout.JUNCTION
                            : next[0] == T_CIRCLE ? ShoalEditLayout.CIRCLE : ShoalEditLayout.TRAY,
                    next[1], d.type == MOVE && removable(d));
            render();
        }

        /** ShoalEditState.targetAt (:319-384). */
        private int[] targetAt(float x, float y, String spec, ShoalEditLayout committed) {
            if (tray.isAttachedToWindow() && bounds(tray).contains(x, y)) return new int[] {T_TRAY, 0};
            if (!wideBox.isAttachedToWindow() || !honeyBox.isAttachedToWindow()) return null;
            ShoalEditLayout shown = preview != null ? preview : committed;
            RectF wide = bounds(wideBox), circles = bounds(honeyBox);
            float lx = x - wide.left, ly = y - wide.top;
            int gap = wideBox.gap();
            int rowPitch = wideBox.rowHeight() + gap;
            boolean rtl = getLayoutDirection() == LAYOUT_DIRECTION_RTL;
            // junctions first: they sit on top of the big tiles' corners (:339-352)
            float reach = 26f * density;    // ShoalEdit.JUNCTION_REACH (:200)
            for (int slot = 0; slot < shown.junctionCount(); slot++) {
                float[] c = wideBox.junctionCentre(slot);
                if (Math.hypot(lx - c[0], ly - c[1]) > reach) continue;
                ShoalEditLayout.Place own = committed.placeOf(spec);
                if (new ShoalEditLayout.Place(ShoalEditLayout.JUNCTION, slot).equals(own)
                        || committed.toJunction(spec, slot) != null) {
                    return new int[] {T_JUNCTION, slot};
                }
            }
            // above the middle of the gap between the two sections is the big tiles' side (:354-361)
            float boundary = (wide.bottom + circles.top) / 2f;
            if (y < boundary) {
                int row = Math.max(0, (int) Math.floor((ly + gap / 2f) / rowPitch));
                boolean onStartSide = (lx < wide.width() / 2f) != rtl;
                return new int[] {T_BIG, row * 2 + (onStartSide ? 0 : 1)};
            }
            List<String> shownCircles = shown.shownCircles();
            int positions = honeyBox.positions();
            if (honeyBox.geometry == null || positions == 0 || shownCircles.isEmpty()) return new int[] {T_CIRCLE, 0};
            float cx = x - circles.left, cy = y - circles.top;
            float half = honeyBox.geometry[0] / 2f;
            int nearest = 0;
            float best = Float.MAX_VALUE;
            for (int i = 0; i < Math.min(shownCircles.size(), positions); i++) {
                float dx = cx - (honeyBox.cellLeft(i) + half), dy = cy - (honeyBox.cellTop(i) + half);
                float dist = (float) Math.hypot(dx, dy);
                if (dist < best) {
                    nearest = i;
                    best = dist;
                }
            }
            // a tile that is already a circle takes the cell it is over; one from elsewhere goes before or after
            boolean after = !shownCircles.contains(spec) && cx > honeyBox.cellLeft(nearest) + half;
            return new int[] {T_CIRCLE, after ? nearest + 1 : nearest};
        }

        /** ShoalEditAutoScroll (:904-950): scroll while the drag is near the top or bottom of the scrolling part. */
        private void updateAutoScroll(float y) {
            RectF viewport = bounds(scroll);
            float zone = Math.min(ShoalEditParts.AUTO_SCROLL_ZONE * density, viewport.height() / 3f);
            int max = Math.max(0, content.getHeight() - scroll.getHeight());
            Integer to = null;
            if (y < viewport.top + zone) to = 0;
            else if (y > viewport.bottom - zone && y <= viewport.bottom) to = max;
            if (Objects.equals(to, autoScrollTarget)) return;
            autoScrollTarget = to;
            if (autoScroll != null) autoScroll.cancel();
            autoScroll = null;
            if (to == null) return;
            int from = scroll.getScrollY();
            int distance = Math.abs(to - from);
            if (distance == 0) return;
            autoScroll = ValueAnimator.ofInt(from, to);
            autoScroll.setDuration((long) distance * ShoalEditParts.AUTO_SCROLL_MILLIS_PER_PIXEL);
            autoScroll.setInterpolator(new android.view.animation.LinearInterpolator());
            autoScroll.addUpdateListener(a -> scroll.scrollTo(0, (int) a.getAnimatedValue()));
            autoScroll.start();
        }

        void stopAutoScroll() {
            if (autoScroll != null) autoScroll.cancel();
            autoScroll = null;
            autoScrollTarget = null;
        }

        @Override
        void drop() {
            commit(preview);
        }

        @Override
        void dragEnded() {
            preview = null;
            target = null;
            stopAutoScroll();
        }
    }

    // ===================================================================================================================
    // the collapsed page (ShoalEditCollapsedPage.kt)
    // ===================================================================================================================

    /** Keep each group whole. A weighted spacer alone cannot absorb negative space at large fonts. */
    private final class ControlPair extends ViewGroup {
        private final View first, last;
        private final int gap;
        private boolean stacked;

        ControlPair(Context c, View first, View last, int gap) {
            super(c);
            this.first = first;
            this.last = last;
            this.gap = gap;
            addView(first, LayoutParams.WRAP_CONTENT, LayoutParams.WRAP_CONTENT);
            addView(last, LayoutParams.WRAP_CONTENT, LayoutParams.WRAP_CONTENT);
        }

        @Override
        protected void onMeasure(int ws, int hs) {
            measureChild(first, ws, hs);
            measureChild(last, ws, hs);
            int needed = first.getMeasuredWidth() + gap + last.getMeasuredWidth();
            int width = resolveSize(needed, ws);
            stacked = needed > width;
            int a = first.getMeasuredHeight(), b = last.getMeasuredHeight();
            setMeasuredDimension(width, resolveSize(stacked ? a + px(8) + b : Math.max(a, b), hs));
        }

        @Override
        protected void onLayout(boolean changed, int l, int t, int r, int b) {
            boolean rtl = getLayoutDirection() == LAYOUT_DIRECTION_RTL;
            int aw = first.getMeasuredWidth(), ah = first.getMeasuredHeight();
            int bw = last.getMeasuredWidth(), bh = last.getMeasuredHeight();
            int ax = rtl ? r - l - aw : 0, bx = rtl ? 0 : r - l - bw;
            int ay = stacked ? 0 : (b - t - ah) / 2;
            int by = stacked ? ah + px(8) : (b - t - bh) / 2;
            first.layout(ax, ay, ax + aw, ay + ah);
            last.layout(bx, by, bx + bw, by + bh);
        }
    }

    private final class CollapsedPage extends Page {
        private final TextView label, count;
        private final ShoalEditParts.Chip follow;
        private final Stepper perRow, rowsStepper;
        private final ShoalEditBoxes.CollapsedBox box;
        private final TextView hint;
        private final HashMap<String, ShoalEditTileView> views = new HashMap<>();
        private final ArrayList<ShoalEditBoxes.Slot> slots = new ArrayList<>();
        private final Available available;
        private final Options options;
        /** The panel's tiles if the dragged tile were dropped now (ShoalCollapsedEditState.preview). */
        List<String> preview;
        private int[] target;
        private List<String> current = new ArrayList<>();

        CollapsedPage(Context c) {
            super(c);
            // Header (:290-321): keep the label and count together when Follow moves down.
            LinearLayout header = new LinearLayout(c);
            header.setOrientation(HORIZONTAL);
            header.setGravity(Gravity.CENTER_VERTICAL);
            label = ShoalEditParts.text(c, ShoalEditParts.mono(ShoalEditParts.NORMAL), 11f, pal.muted, 1);
            ShoalEditParts.tracking(label, 0.08f);
            header.addView(label, new LinearLayout.LayoutParams(LayoutParams.WRAP_CONTENT,
                    LayoutParams.WRAP_CONTENT, 1f));
            count = ShoalEditParts.text(c, ShoalEditParts.mono(ShoalEditParts.NORMAL), 11f, pal.accent, 1);
            LinearLayout.LayoutParams cl = new LinearLayout.LayoutParams(LayoutParams.WRAP_CONTENT,
                    LayoutParams.WRAP_CONTENT);
            cl.setMarginStart(px(8f));
            header.addView(count, cl);
            follow = new ShoalEditParts.Chip(c, strings.follow);
            follow.setMinimumHeight(px(ShoalEditParts.CHIP_HEIGHT));
            follow.setSingleLine(false);
            follow.setMaxLines(2);
            follow.setEllipsize(android.text.TextUtils.TruncateAt.END);
            follow.setOnClickListener(v -> onFollow(!follow.chosen));
            add(new ControlPair(c, header, follow, px(8)), LayoutParams.WRAP_CONTENT, 0);
            // Steppers (:322-350): per row at the start, rows at the end.
            perRow = new Stepper(c, strings.perRow, strings.perRowFewer, strings.perRowMore,
                    v -> saveShape(true, v));
            rowsStepper = new Stepper(c, strings.rows, strings.rowsFewer, strings.rowsMore,
                    v -> saveShape(false, v));
            add(new ControlPair(c, perRow, rowsStepper, 0), LayoutParams.WRAP_CONTENT, 8);
            box = new ShoalEditBoxes.CollapsedBox(c);
            add(box, LayoutParams.WRAP_CONTENT, 14);
            hint = hintText(c);
            add(hint, LayoutParams.WRAP_CONTENT, 18);
            available = new Available(c, this);
            options = new Options(c, () -> {
                selected = null;
                render();
            });
        }

        @Override
        void restyle() {
            for (ShoalEditTileView v : views.values()) v.restyle(pal);
            for (ShoalEditTileView v : available.views.values()) v.restyle(pal);
            for (ShoalEditBoxes.Slot s : slots) s.restyle(pal);
            perRow.restyle();
            rowsStepper.restyle();
        }

        private int capacity() {
            return columns * rows;
        }

        /** The panel's tiles of the committed layout, no more than fit (ShoalEditTileGrid.kt:475-489). */
        private List<String> collapsedTiles() {
            ShoalEditLayout c = committed();
            List<String> order = c.equals(history.stored) ? expandedSpecs : c.tileSpecs();
            List<String> all = c.collapsedOr(order, capacity());
            return new ArrayList<>(all.subList(0, Math.min(all.size(), capacity())));
        }

        private void onCollapsed(List<String> picked) {
            commit(committed().withCollapsed(picked));
        }

        /** onFollow (:566-572): following = no tiles of its own; not following starts from the ones shown now. */
        private void onFollow(boolean on) {
            commit(committed().withCollapsed(on ? new ArrayList<>() : collapsedTiles()));
        }

        @Override
        void render() {
            ShoalEditLayout committed = committed();
            current = collapsedTiles();
            boolean following = committed.collapsed.isEmpty();
            int capacity = capacity();
            List<String> shown = preview != null ? preview : current;
            if (selected != null && !current.contains(selected)) selected = null;     // :254-257
            Drag d = dragOf(this);

            label.setText(strings.collapsedTiles.toUpperCase(Locale.getDefault()));
            label.setTextColor(pal.muted);
            count.setText(fmt(S_COLLAPSED_COUNT, shown.size(), capacity));
            count.setTextColor(pal.accent);
            follow.apply(following, pal);
            perRow.bind(columns, ShoalTileStore.QUICK_COLUMNS_MIN, ShoalTileStore.QUICK_COLUMNS_MAX);
            rowsStepper.bind(rows, ShoalTileStore.QUICK_ROWS_MIN, ShoalTileStore.QUICK_ROWS_MAX);

            box.columns = columns;
            ArrayList<View> kids = new ArrayList<>();
            java.util.HashSet<String> keep = new java.util.HashSet<>(shown);
            views.keySet().retainAll(keep);
            for (int i = 0; i < shown.size(); i++) {
                String spec = shown.get(i);
                ShoalEditTileView v = tileView(views, spec, ShoalEditTileView.CIRCLE);
                v.setState(spec.equals(selected), isMoving(this, spec));
                v.description = fmt(strings.collapsedTile, v.tile.label, i + 1);
                kids.add(v);
            }
            int free = Math.max(0, capacity - shown.size());
            while (slots.size() < free) slots.add(new ShoalEditBoxes.Slot(getContext(), pal, strings.collapsedSlot));
            for (int i = 0; i < free; i++) kids.add(slots.get(i));
            box.setChildren(kids);

            ShoalEditTiles.Tile sel = selected != null ? bySpec.get(selected) : null;
            hint.setTextColor(pal.muted);
            if (sel != null) hint.setText(fmt(strings.hintSelected, sel.label));
            else if (following) hint.setText(strings.hintFollowing);
            else hint.setText(strings.hintIdle);

            // the tray (:404-411): every tile not in the collapsed panel, whether or not the expanded panel has it (one
            // that it has not becomes a collapsed-only tile, k4_shoal_quick_only_tiles)
            java.util.HashSet<String> inPanel = new java.util.HashSet<>(current);
            ArrayList<ShoalEditTiles.Tile> avail = new ArrayList<>();
            for (ShoalEditTiles.Tile t : tiles) {
                if (!inPanel.contains(t.spec)) avail.add(t);
            }
            boolean dragging = d != null;
            boolean canRemove = current.size() > 1;                 // :414-416
            if (sel != null && !dragging) {
                int idx = Math.max(0, current.indexOf(sel.spec));
                options.bind(sel, fmt(strings.placeCollapsed, idx / Math.max(1, columns) + 1), avail.size());
                ShoalEditParts.Pill remove = new ShoalEditParts.Pill(getContext(),
                        ShoalEditParts.str(getContext(), "qs_customize_remove", ShoalPanelLabels.text("Remove")), ShoalEditParts.OUTLINE, pal);
                remove.setEnabled(canRemove);
                final String spec = sel.spec;
                remove.setOnClickListener(v -> {
                    ArrayList<String> next = new ArrayList<>(current);
                    next.remove(spec);
                    onCollapsed(next);
                });
                options.setActions(remove);
                tray.show(options);
            } else {
                boolean full = current.size() >= capacity;
                String h;
                if (dragging && d.type == MOVE && canRemove) h = strings.trayRemove;
                else if (dragging) h = "";
                else if (full) h = strings.collapsedFull;
                else h = strings.trayHint;
                if (tray.body.getChildAt(0) != available) available.category = -1;
                available.bind(avail, dragging, h, full && !dragging);
                tray.show(available);
            }
            tray.invalidate();
        }

        @Override
        void onTrayClick(String spec) {
            // :262-265
            List<String> panelTiles = collapsedTiles();
            if (panelTiles.size() < capacity() && !panelTiles.contains(spec)) {
                ArrayList<String> next = new ArrayList<>(panelTiles);
                next.add(spec);
                onCollapsed(next);
            }
        }

        @Override
        void hover(float x, float y) {
            Drag d = dragOf(this);
            if (d == null) return;
            int[] next = targetAt(x, y);
            if (java.util.Arrays.equals(next, target)) return;
            target = next;
            List<String> p = null;
            if (next != null && next[0] == T_CIRCLE) {
                p = ShoalEditLayout.collapsedPlace(current, d.spec, next[1], capacity());
            } else if (next != null) {
                p = ShoalEditLayout.collapsedToTray(current, d.spec, d.type == MOVE);
            }
            preview = p != null && !p.equals(current) ? p : null;
            render();
        }

        /** ShoalCollapsedEditState.targetAt (:202-218). */
        private int[] targetAt(float x, float y) {
            if (tray.isAttachedToWindow() && bounds(tray).contains(x, y)) return new int[] {T_TRAY, 0};
            // anywhere over the page above the tray counts for the place nearest to it
            if (!bounds(scroll).contains(x, y)) return null;
            if (!box.isAttachedToWindow() || box.pitch <= 0f) return null;
            RectF rb = bounds(box);
            float lx = x - rb.left, ly = y - rb.top;
            int cols = Math.max(1, box.columns);
            int column = Math.max(0, Math.min(cols - 1, (int) Math.floor((lx + box.spacing / 2f) / box.pitch)));
            int row = Math.max(0, (int) Math.floor(ly / Math.max(1, box.rowPitch)));
            boolean rtl = getLayoutDirection() == LAYOUT_DIRECTION_RTL;
            int fromStart = rtl ? cols - 1 - column : column;
            return new int[] {T_CIRCLE, row * cols + fromStart};
        }

        @Override
        void drop() {
            if (preview != null) onCollapsed(preview);
        }

        @Override
        void dragEnded() {
            preview = null;
            target = null;
        }
    }

    /** ShoalEditStepper (ShoalEditCollapsedPage.kt:504-558): LABEL  (-)  n  (+), spacedBy 6. */
    private final class Stepper extends LinearLayout {
        private final TextView label, value;
        private final ShoalEditParts.RoundButton minus, plus;
        private int v, min, max;

        Stepper(Context c, String text, String fewer, String more, java.util.function.IntConsumer onValue) {
            super(c);
            setOrientation(HORIZONTAL);
            setGravity(Gravity.CENTER_VERTICAL);
            label = ShoalEditParts.text(c, ShoalEditParts.mono(ShoalEditParts.NORMAL), 11f, pal.muted, 1);
            ShoalEditParts.tracking(label, 0.08f);
            label.setText(text.toUpperCase(Locale.getDefault()));
            // If even one stepper is wider than the viewport, shrink its caption before the buttons.
            addView(label, new LayoutParams(LayoutParams.WRAP_CONTENT, LayoutParams.WRAP_CONTENT, 1f));
            minus = new ShoalEditParts.RoundButton(c, ShoalEditParts.MINUS, fewer, pal);
            minus.setOnClickListener(x -> onValue.accept(v - 1));
            LayoutParams ml = new LayoutParams(px(ShoalEditParts.BUTTON), px(ShoalEditParts.BUTTON));
            ml.setMarginStart(px(6f));
            addView(minus, ml);
            value = ShoalEditParts.text(c, ShoalEditParts.mono(ShoalEditParts.MEDIUM), 13f, pal.onTileOff, 1);
            value.setGravity(Gravity.CENTER);
            LayoutParams vl = new LayoutParams(px(ShoalEditParts.STEPPER_VALUE_WIDTH), LayoutParams.WRAP_CONTENT);
            vl.setMarginStart(px(6f));
            addView(value, vl);
            plus = new ShoalEditParts.RoundButton(c, ShoalEditParts.PLUS, more, pal);
            plus.setOnClickListener(x -> onValue.accept(v + 1));
            LayoutParams pl = new LayoutParams(px(ShoalEditParts.BUTTON), px(ShoalEditParts.BUTTON));
            pl.setMarginStart(px(6f));
            addView(plus, pl);
        }

        void relabel(String text, String fewer, String more) {
            label.setText(text.toUpperCase(Locale.getDefault()));
            minus.setContentDescription(fewer);
            plus.setContentDescription(more);
        }

        void bind(int value, int min, int max) {
            v = value;
            this.min = min;
            this.max = max;
            this.value.setText(String.valueOf(value));
            this.value.setTextColor(pal.onTileOff);
            label.setTextColor(pal.muted);
            minus.setEnabled(value > min);
            plus.setEnabled(value < max);
        }

        void restyle() {
            minus.restyle(pal);
            plus.restyle(pal);
        }
    }
}
