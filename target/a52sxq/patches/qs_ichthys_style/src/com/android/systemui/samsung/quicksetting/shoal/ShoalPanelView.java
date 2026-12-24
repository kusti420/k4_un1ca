package com.android.systemui.samsung.quicksetting.shoal;

import android.content.Context;
import android.content.pm.ActivityInfo;
import android.content.res.Configuration;
import android.graphics.Color;
import android.graphics.Insets;
import android.graphics.drawable.GradientDrawable;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemProperties;
import android.util.Log;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewTreeObserver;
import android.view.WindowInsets;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.ScrollView;

import androidx.compose.ui.geometry.Rect;

import com.android.systemui.Dependency;
import com.android.systemui.blur.ColoredBGHelper;
import com.android.systemui.blur.domain.interactor.ColoredBackgroundInteractor;
import com.android.systemui.plugins.qs.QSTile;
import com.android.systemui.qs.animator.QsAnimatorState;
import com.android.systemui.qs.QSHost;
import com.android.systemui.samsung.quicksetting.SecQSPanelComposeAdapter;
import com.android.systemui.shade.SecPanelSplitHelper;
import com.android.systemui.shade.data.repository.ShadeRepository;
import com.android.systemui.shade.data.repository.ShadeRepositoryImpl;
import com.android.systemui.util.kotlin.JavaAdapterKt;

import java.util.ArrayList;
import java.util.Collection;
import java.util.IdentityHashMap;

import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.Job;
import kotlinx.coroutines.flow.ReadonlyStateFlow;

/**
 * The Shoal quick settings panel: the brightness slider above the tiles, on one dark sheet. The tiles are in pages
 * (ShoalPager, one ShoalGrid per page, ShoalPages.split), swiped sideways, with page dots and an Edit entry that opens
 * Samsung's tile editor (ShoalEditor). Sits in
 * SecQSPanelComposeRoot in place of Samsung's ComposeView. Tiles come from QSHost; expansion, pull-to-close and the
 * split slide stay Samsung's and are reached through SecQSPanelComposeAdapter. Everything here runs on the main
 * thread unless said otherwise.
 */
final class ShoalPanelView extends FrameLayout implements QSHost.Callback {
    // IchthysOS ShoalQs metrics (dp / sp), ShoalTileGrid.kt
    /** Honeycomb circle diameter; also the touch target. */
    static final float CELL = 48f;
    /** Gap between circles in a row and between wide tiles (WIDE_GAP). */
    static final float GAP = 8f;
    /** How far each lower honeycomb row rises into the one above. */
    static final float OVERLAP = 6.5f;
    /** Glyph in a circle (CIRCLE_ICON) and in a wide tile (WIDE_ICON). */
    static final float ICON = 20f;
    static final float WIDE_HEIGHT = ShoalFit.WIDE;
    static final float WIDE_RADIUS = 22f;
    static final float WIDE_PADDING = 14f;
    static final float WIDE_ICON_TARGET = 36f;
    static final float WIDE_ICON_TEXT_GAP = 6f;
    static final float WIDE_LABEL_SIZE = 14f;           // sp, SemiBold
    static final float WIDE_LABEL_LINE_HEIGHT = 17f;    // sp
    static final float WIDE_SUBTITLE_SIZE = 12f;        // sp, Normal, 80 % of the content colour
    static final float WIDE_SUBTITLE_LINE_HEIGHT = 14f; // sp
    /** Vertical space between the wide tiles and the honeycomb (and below the brightness slider). */
    static final float SECTION_GAP = ShoalFit.SECTION_GAP;
    /** Junction tile: a JUNCTION circle in a scoop JUNCTION_MOAT wider all round, glyph JUNCTION_ICON. */
    static final float JUNCTION = 40f;
    static final float JUNCTION_MOAT = 3f;
    static final float JUNCTION_SCOOP = JUNCTION + 2 * JUNCTION_MOAT;
    static final float JUNCTION_ICON = 18f;
    /** The Shoal panel is 384 dp wide; wider screens (landscape) centre a sheet of that content width. */
    static final float MAX_CONTENT_WIDTH = 384f;

    /**
     * The content's width cap in px: none in landscape, where IchthysOS stretches the wide tiles and the slider across
     * the panel (ShoalTileGrid.kt:193, :244, :277-292: margin 0 + 16 dp, no values-land override) and only the
     * honeycomb stays centred; MAX_CONTENT_WIDTH otherwise (a phone's portrait width never reaches it).
     */
    static int contentCapPx(Context c) {
        try {
            if (c.getResources().getConfiguration().orientation == Configuration.ORIENTATION_LANDSCAPE) {
                return Integer.MAX_VALUE;
            }
        } catch (Throwable ignored) {
        }
        return Math.round(MAX_CONTENT_WIDTH * c.getResources().getDisplayMetrics().density);
    }
    /** A Shoal panel on its own (ShoalBrightnessSlider ownPanel): ink ground, hairline, ichthys_radius, 14 dp. */
    static final float SHEET_PADDING = 14f;
    static final float SHEET_RADIUS = 22f;
    /** ichthys_hairline_width. */
    static final float HAIRLINE = 1f;
    /** Press ripple: the content colour at the Material pressed state-layer opacity. */
    static final float RIPPLE_ALPHA = 0.12f;
    // == GEOMETRY ==
    /**
     * The sheet's own margin from the screen edge: QuickSettingsScene.kt:398-399/527 notification_panel_margin_horizontal,
     * 0 dp (dimens.xml:627). The 16 dp content margin (CONTENT_SIDE) is all inside the sheet.
     */
    private static final float SIDE_MARGIN = 0f;
    // == /GEOMETRY ==
    // == GRID ==
    // Big tiles and junction slots come from Settings.Secure (ShoalGridKeys), not properties.
    // == /GRID ==

    /** Our entry in SecQSPanelComposeAdapter.collapsibleAreas (Samsung's own scene uses "LandscapeHeader"). */
    private static final String AREA_KEY = "ShoalPanel";
    /** Prefix for our per-tile entries in SecQSPanelComposeAdapter.nonCollapsibleAreas. */
    private static final String TILE_AREA_PREFIX = "ShoalTile";
    /**
     * Our entry in SecQSPanelComposeAdapter.slidableAreas. Samsung keys each slider by its own id (the brightness bar
     * item's id, "SeekBar", "MediaPlayer", "MultiSIMPreferredBar") and puts its window rect there while it is laid
     * out, removing it on dispose; a drag that goes down in a rect along the rect's long side does not slide the split
     * panel (PanelSlideEventHandler) or start the shade's collapse (TouchHandler, isInSlidableAreaWithDelta).
     */
    private static final String SLIDER_AREA_KEY = "ShoalBrightness";
    /**
     * Prefix for our page-swipe entries in SecQSPanelComposeAdapter.slidableAreas (only while there is more than one
     * page). isInSlidableAreaWithDelta counts a drag as a slider drag only along a rect's LONG side (strictly), so the
     * pager's rect goes in as horizontal bands, each strictly wider than tall: a sideways swipe on the tiles is a page
     * swipe (no split slide, no collapse), a vertical drag still pulls the panel closed. PanelSlideEventHandler blocks
     * the split slide for any gesture that goes down in a slidable rect.
     */
    private static final String PAGER_AREA_PREFIX = "ShoalPager";

    // == CHROME ==
    /** Every Shoal colour role (ShoalTheme: IchthysOS ichthys_* tokens on One UI's palette, ShoalContrast guards). */
    final ShoalTheme theme = new ShoalTheme();
    /**
     * The roles the tile / edit / media views read, filled from {@link #theme} by loadColors: colorActive = the Shoal
     * accent, colorOnActive = black / white on it, colorOff = ichthys_tile, colorOnOff = ichthys_text, colorInk /
     * colorCard / colorHairline / colorOutline / colorMuted = ichthys_ink / card / hairline / outline / muted,
     * colorAccent / colorAccentFill / colorAccentDim = ichthys_accent / accent_fill / accent_dim, colorAccentGraphic =
     * the brightness track's guarded accent.
     */
    int colorActive, colorOnActive, colorOff, colorOnOff;
    int colorInk, colorCard, colorHairline, colorOutline, colorMuted;
    int colorAccent, colorAccentFill, colorAccentDim, colorAccentGraphic;
    boolean night;
    /** QuickSettingsScene.kt:437-541: the fixed header, the scrolling tiles, then the dock and the footer actions. */
    private final ShoalColumn column;
    private final ShoalHeader.Footer footerActions;
    private final ShoalHeader header;
    /** ShoalMediaDock.kt:159 TopGap. */
    private static final float DOCK_TOP_GAP = 8f;
    /**
     * Content side margin from the screen edge: QuickSettingsScene.kt:398-399/527 notification_panel_margin_horizontal
     * (0 dp, dimens.xml:627) + QuickSettingsContent.kt:186 qs_horizontal_margin (16 dp, dimens.xml:719 -> 314); the
     * dock (QuickSettingsScene.kt:485-486) and the footer actions (FooterActions.kt:217, 16 dp) share it.
     */
    private static final float CONTENT_SIDE = 16f;
    /** ShadeHeader.kt:434 ShoalHeaderHorizontalPadding: the header's side margin from the screen edge. */
    private static final float HEADER_SIDE = 20f;
    /**
     * Header bottom to the brightness row: QuickSettingsScene.kt:523 Spacer 16 + QuickSettingsContent.kt:94-97
     * qs_brightness_margin_top 8 (dimens.xml:708), less the 14 dp the ringer pill hangs below the header's 8 dp bottom
     * padding (ShadeHeader.kt:606 drop 22 - :610 padding 8), which ShoalHeader lays out inside itself.
     */
    private static final float HEADER_TO_BRIGHTNESS = 16f + 8f - (22f - 8f);
    /**
     * Brightness block to the tiles: qs_brightness_margin_top 8 (its bottom padding, QuickSettingsContent.kt:94-97) +
     * QuickSettingsContent.kt:177 spacedBy overlay_qs_layout_vertical_padding 4 (shade_dimens.xml:56).
     */
    private static final float BRIGHTNESS_TO_TILES = ShoalFit.TILES_GAP;
    // == /CHROME ==

    private final QSHost host;
    private final SecQSPanelComposeAdapter adapter;
    private final CoroutineScope scope;
    private final Handler main = new Handler(Looper.getMainLooper());
    private final ScrollView scroll;
    private final LinearLayout sheet;
    private final GradientDrawable sheetGround = new GradientDrawable();
    private final ShoalBrightnessSlider brightness;
    /**
     * The tiles: one ShoalGrid per page (ShoalPages.split), side by side in the pager. Page 0 holds the pills. With
     * one page the edit cell is that page's last circle; with more, the footer row has the dots and an edit button.
     */
    private final ShoalPager pager;
    private final ShoalPageDots dots;
    private final ShoalEditButton editCell, footerEdit;
    /** Where Edit is, set by layoutPages (ShoalLayout.editInGrid): the grid's last circle, else the footer button. */
    private boolean editInGrid;
    /** Settings.System qs_footer_show_edit as last read (ShoalEditor.available), at every rebuild. */
    private boolean editorAvailable;
    /** Media dock below the tiles (ShoalMediaDock). */
    private final ShoalMediaDock mediaDock;
    private final ArrayList<ShoalTileView> tiles = new ArrayList<>();
    // == GRID ==
    /** Watches ShoalGridKeys.BIG / JUNCTIONS while started; null otherwise. */
    private android.database.ContentObserver gridKeysObserver;
    private android.content.ContentResolver gridResolver;
    // == /GRID ==
    private final int topGap;
    private final float density;
    private final int[] loc = new int[2];

    private boolean started;
    int tileUser = -1;
    private boolean listening;
    private Job expansionJob, shadeJob, detailJob, legacyDetailJob;
    private float areaL, areaT, areaR, areaB;
    private boolean areaSet;
    /** How many TILE_AREA_PREFIX keys we last put in nonCollapsibleAreas, so stale ones are cleared. */
    private int tileAreaCount;
    private final int[] tileLoc = new int[2];
    private boolean sliderAreaSet;
    private final android.graphics.Rect sliderRect = new android.graphics.Rect();
    /** How many PAGER_AREA_PREFIX keys we last put in slidableAreas. */
    private int pagerAreaCount;
    private final android.graphics.Rect pagerRect = new android.graphics.Rect();

    ShoalPanelView(Context context, QSHost host, SecQSPanelComposeAdapter adapter, CoroutineScope scope) {
        super(context);
        builtFor.updateFrom(context.getResources().getConfiguration());
        this.host = host;
        this.adapter = adapter;
        this.scope = scope;
        density = context.getResources().getDisplayMetrics().density;
        // == GRID ==
        // (the wide-count / junction-count properties are gone: rebuildTiles reads ShoalGridKeys)
        // == /GRID ==
        // == GEOMETRY ==
        // QuickSettingsScene.kt:437-441: the Shoal column starts right at the top of the scene (no gap above it)
        topGap = clamp(SystemProperties.getInt(ShoalQs.PROP_TOP, 0), 0, 400);
        // == /GEOMETRY ==

        // == CHROME ==
        // QuickSettingsScene.kt:437-541 (Shoal, notes page off): one column on the ink sheet: the header, fixed
        // (ShadeHeader.kt ShoalShadeHeader); the scrolling content (QuickSettingsContent.kt: brightness block, then the
        // tiles with PaginatedGridLayout's FooterBar under them while there are pages); the docked media strip
        // (ShoalMediaDock.kt DockedHost); the footer actions (FooterActions.kt: Settings, Power at the end).
        // The sheet keeps the ink ground + hairline + ichthys_radius of a Shoal panel (ShoalBrightnessSlider.kt:153-160
        // ownPanel) inside Samsung's shade; it runs to the bottom of the screen so the footer sits there.
        column = new ShoalColumn(context);
        column.setOrientation(LinearLayout.VERTICAL);
        sheetGround.setShape(GradientDrawable.RECTANGLE);
        sheetGround.setCornerRadius(px(SHEET_RADIUS));
        column.setBackground(sheetGround);
        int inSheet = px(CONTENT_SIDE - SIDE_MARGIN);          // the sheet itself is SIDE_MARGIN in from the screen
        header = ShoalHeader.create(context, this);
        if (header != null) {
            header.setPadding(px(HEADER_SIDE - SIDE_MARGIN), 0, px(HEADER_SIDE - SIDE_MARGIN), 0);
            column.addView(header, new LinearLayout.LayoutParams(
                    LinearLayout.LayoutParams.MATCH_PARENT, LinearLayout.LayoutParams.WRAP_CONTENT));
        }
        scroll = new ScrollView(context);
        scroll.setVerticalScrollBarEnabled(false);
        scroll.setOverScrollMode(OVER_SCROLL_NEVER);
        scroll.setClipToPadding(true);
        sheet = new LinearLayout(context);
        sheet.setOrientation(LinearLayout.VERTICAL);
        sheet.setPadding(inSheet, 0, inSheet, 0);
        brightness = new ShoalBrightnessSlider(context, this);
        LinearLayout.LayoutParams blp = new LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT, px(ShoalBrightnessSlider.BLOCK_HEIGHT));
        blp.gravity = Gravity.CENTER_HORIZONTAL;
        blp.topMargin = px(header != null ? HEADER_TO_BRIGHTNESS : BRIGHTNESS_TO_TILES);
        blp.bottomMargin = px(BRIGHTNESS_TO_TILES);
        sheet.addView(brightness, blp);
        brightness.addOnLayoutChangeListener((v, l, t, r, b, ol, ot, or, ob) -> onMain(this::syncCollapsible));
        // the tiles: the pager (pages of ShoalGrid), with page dots and Edit in the footer row while there are pages
        pager = new ShoalPager(context);
        sheet.addView(pager, new LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT, LinearLayout.LayoutParams.WRAP_CONTENT));
        pager.addOnLayoutChangeListener((v, l, t, r, b, ol, ot, or, ob) -> onMain(this::syncCollapsible));
        dots = new ShoalPageDots(context);
        dots.setOnClickListener(v -> pager.setPage((pager.currentPage() + 1) % Math.max(1, pager.pageCount()), true));
        dots.pageTo = p -> pager.setPage(p, true);
        editorAvailable = ShoalEditor.available(context);
        editCell = new ShoalEditButton(context, this);
        footerEdit = new ShoalEditButton(context, this);
        // == GRID ==
        footerEdit.compact = true;          // EditModeButton(compact = true) in the footer row
        footerEdit.restyle();
        // == /GRID ==
        footerEdit.setVisibility(editorAvailable ? VISIBLE : GONE);
        pager.setListener((position, page) -> {
            dots.setPosition(position);
            syncNotesIndicator();       // == NOTES ==
        });
        scroll.addView(sheet, new LayoutParams(LayoutParams.MATCH_PARENT, LayoutParams.WRAP_CONTENT));
        // == NOTES == the notes page left of the tile content (ShoalNotesHost); null = failed, the plain scroll view
        ShoalNotesHost nh = null;
        ShoalNotesPage np = null;
        ShoalNotesHost.Indicator ni = null;
        try {
            np = new ShoalNotesPage(context, this);
            np.setPadding(inSheet, 0, inSheet, 0);
            nh = new ShoalNotesHost(context, this, np, scroll);
            ni = new ShoalNotesHost.Indicator(context, this);
            ni.host = nh;
            nh.listener = this::onNotesFraction;
        } catch (Throwable t) {
            Log.e(ShoalQs.TAG, "notes: page unavailable", t);
            nh = null;
            np = null;
            ni = null;
        }
        notesHost = nh;
        notesPage = np;
        notesIndicator = ni;
        if (notesHost != null) {
            column.addView(notesHost, new LinearLayout.LayoutParams(LinearLayout.LayoutParams.MATCH_PARENT, 0, 1f));
            notesHost.addOnLayoutChangeListener((v, l, t, r, b, ol, ot, or, ob) -> onMain(this::syncCollapsible));
        } else {
            column.addView(scroll, new LinearLayout.LayoutParams(LinearLayout.LayoutParams.MATCH_PARENT, 0, 1f));
        }
        // == /NOTES ==
        scroll.setOnScrollChangeListener((v, x, y, oldX, oldY) -> onMain(this::syncCollapsible));
        // --- media dock (ShoalMediaDock): the active session docked under the scrolling part, GONE while nothing
        // plays. Follows setListening(); its buttons are plain clickable views, never in collapsibleAreas.
        mediaDock = new ShoalMediaDock(context, this);
        LinearLayout.LayoutParams mlp = new LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT, px(ShoalMediaDock.HEIGHT));
        mlp.topMargin = px(DOCK_TOP_GAP);
        mlp.leftMargin = mlp.rightMargin = inSheet;
        column.addView(mediaDock, mlp);
        // --- end media dock
        // the footer row (ShoalHeader.Footer): Edit, the page dots or the notes indicator, Settings and Power. It is fixed
        // chrome: inside the scroll a page taller than the room cut the Edit circle, and a row of its own cost the tiles
        // room that is needed while music plays.
        footerActions = ShoalHeader.createFooter(context, this, inSheet, footerEdit, dots, notesIndicator);
        column.addView(footerActions, new LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT, LinearLayout.LayoutParams.WRAP_CONTENT));
        column.parts(header, brightness, notesHost != null ? notesHost : scroll, mediaDock, footerActions);
        // the sizes of the scrolling part follow the room it has (ShoalFit); a layout pass may not ask for another one
        column.addOnLayoutChangeListener((v, l, t, r, b, ol, ot, or, ob) -> {
            if (r - l != or - ol || b - t != ob - ot) post(() -> guarded(this::syncFit));
        });
        for (View v : new View[] {header, footerActions}) {
            if (v != null) v.addOnLayoutChangeListener((w, l, t, r, b, ol, ot, or, ob) -> {
                // the header also when the weather or the date left or took the pill's room on the clock's line
                if (b - t != ob - ot || w == header && column.side() <= 0 && header.pillFits(innerWidth()) != pillFits)
                    post(() -> guarded(this::syncFit));
            });
        }
        column.addOnLayoutChangeListener((v, l, t, r, b, ol, ot, or, ob) -> onMain(this::syncCollapsible));
        sheet.addOnLayoutChangeListener((v, l, t, r, b, ol, ot, or, ob) -> onMain(this::syncCollapsible));
        addView(column, new LayoutParams(LayoutParams.MATCH_PARENT, LayoutParams.MATCH_PARENT));
        addOnLayoutChangeListener((v, l, t, r, b, ol, ot, or, ob) -> onMain(this::syncCollapsible));
        // == /CHROME ==
        setFocusable(false);
        loadColors();
        applyInsets(null);
    }

    private static int clamp(int v, int lo, int hi) {
        return v < lo ? lo : Math.min(v, hi);
    }

    static int withAlpha(int color, float factor) {
        return Color.argb(Math.round(Color.alpha(color) * factor), Color.red(color), Color.green(color), Color.blue(color));
    }

    private int px(float dp) {
        return Math.round(dp * density);
    }

    /**
     * Runs r on the main thread, now if already there. Nothing r throws gets out: these are callbacks from Samsung's
     * coroutines, the tile host and the view tree, and an exception there would take SystemUI down.
     */
    void onMain(Runnable r) {
        if (Looper.myLooper() == Looper.getMainLooper()) guarded(r); else main.post(() -> guarded(r));
    }

    private static void guarded(Runnable r) {
        try {
            r.run();
        } catch (Throwable t) {
            Log.e(ShoalQs.TAG, "callback failed", t);
        }
    }

    // --- look ------------------------------------------------------------------------------------------------------

    // == CHROME ==
    /**
     * ShoalQsColorsStartable: the palette (ShoalTheme) re-read on start and on every night-mode / theme change (One
     * UI's palette reaches the system_* roles as a fabricated overlay, i.e. a configuration change).
     */
    private void loadColors() {
        theme.load(getContext());
        night = theme.night;
        colorActive = theme.tileActiveFill;
        colorOnActive = theme.tileActiveContent;
        colorOff = theme.tileInactiveFill;
        colorOnOff = theme.tileInactiveContent;
        colorInk = theme.ink;
        colorCard = theme.card;
        colorHairline = theme.hairline;
        colorOutline = theme.outline;
        colorMuted = theme.muted;
        colorAccent = theme.accent;
        colorAccentFill = theme.accentFill;
        colorAccentDim = theme.accentDim;
        colorAccentGraphic = theme.brightnessAccentGraphic;
        // == COLORS ==
        // Samsung's panel draws no ground: its content floats on the shade's window blur (ONEUI_COLORS.md section 6).
        // theme.ink is a translucent day / night ground (ShoalTheme.followMode); no outline.
        sheetGround.setColor(theme.ink);
        sheetGround.setStroke(0, 0);
        // == /COLORS ==
        brightness.restyle();
        if (header != null) header.restyle();
        footerActions.restyle();
        if (dots != null) {
            dots.setColors(theme.dotActive, theme.dotInactive);
            editCell.restyle();
            footerEdit.restyle();
        }
        mediaDock.restyle();
        // == COLORS ==
        ShoalCollapsed.restyle();           // the collapsed row's tiles read this palette too
        // == /COLORS ==
    }
    // == /CHROME ==

    // == COLORS ==
    /** Samsung's container colour flow (ColoredBGHelper.coloredBackgroundInteractor.backgroundColor), while started. */
    private Job containerJob;

    /**
     * Follows Samsung's frosted container colour exactly as its tile box does (QuickSettingSceneViewModel.backgroundColor
     * = ColoredBackgroundInteractor.backgroundColor): wallpaper-seed tinted, re-emitted on wallpaper colour, theme,
     * night mode and blur-setting changes, which do not all arrive here as a configuration change.
     */
    private void startContainerColor() {
        try {
            Dependency d = Dependency.sDependency;
            Object o = d != null ? d.getDependencyInner(ColoredBGHelper.class) : null;
            ColoredBackgroundInteractor i = o instanceof ColoredBGHelper
                    ? ((ColoredBGHelper) o).coloredBackgroundInteractor : null;
            if (i == null || i.backgroundColor == null) {
                Log.w(ShoalQs.TAG, "colors: no ColoredBackgroundInteractor, container from the resource rule");
                return;
            }
            Object now = i.backgroundColor.getValue();
            if (now instanceof Integer) theme.liveContainer = (Integer) now;
            containerJob = JavaAdapterKt.collectFlow(scope, i.backgroundColor, v -> onMain(() -> {
                if (!(v instanceof Integer) || v.equals(theme.liveContainer)) return;
                theme.liveContainer = (Integer) v;
                restyleAll();
            }));
        } catch (Throwable t) {
            Log.w(ShoalQs.TAG, "colors: container colour flow", t);
        }
    }

    /** loadColors + every tile and the editor: a theme / night-mode / container-colour change. Main thread. */
    private void restyleAll() {
        restyleStanding();
        if (player != null) ShoalMediaPlayer.close(this);      // rebuilt in the new colours on the next tap
    }

    /** Everything that takes the new colours where it stands. */
    private void restyleStanding() {
        loadColors();
        // == NOTES ==
        if (notesPage != null) {
            notesPage.restyle();
            notesIndicator.invalidate();
        }
        // == /NOTES ==
        for (int i = 0; i < tiles.size(); i++) tiles.get(i).restyle();
        if (editor != null) editor.restyle();
        if (popup != null) popup.restyle();
    }
    // == /COLORS ==

    /** The configuration the views were last styled for. */
    private final Configuration builtFor = new Configuration();
    private static final int GEOMETRY_ONLY = ActivityInfo.CONFIG_ORIENTATION | ActivityInfo.CONFIG_SCREEN_SIZE
            | ActivityInfo.CONFIG_SMALLEST_SCREEN_SIZE | ActivityInfo.CONFIG_SCREEN_LAYOUT
            | 0x20000000;       // CONFIG_WINDOW_CONFIGURATION, hidden

    @Override
    protected void onConfigurationChanged(Configuration newConfig) {
        super.onConfigurationChanged(newConfig);
        // Never change a ViewGroup's children while it is dispatching configuration.
        post(this::refreshDensity);
        post(() -> guarded(this::syncFit));     // the text size: the room may be the same, what must fit in it is not
        // == COLORS ==
        // Night mode or a Galaxy Theme (an overlay change is a configuration change): Samsung's panel recomposes and
        // its ResourceColorPicker re-reads the same resources; here ShoalTheme re-reads them by name.
        // A rotation or a resize changes no look: the large player stays open. It is closed, to be rebuilt on the next
        // tap, by anything else (night mode, theme, font, language).
        onMain((builtFor.updateFrom(newConfig) & ~GEOMETRY_ONLY) != 0 ? this::restyleAll : this::restyleStanding);
        // == /COLORS ==
    }

    @Override
    public WindowInsets onApplyWindowInsets(WindowInsets insets) {
        onMain(() -> applyInsets(insets));
        return super.onApplyWindowInsets(insets);
    }

    private void applyInsets(WindowInsets wi) {
        if (wi == null) wi = getRootWindowInsets();
        int top = 0, bottom = 0;
        if (wi != null) {
            Insets i = wi.getInsetsIgnoringVisibility(WindowInsets.Type.systemBars() | WindowInsets.Type.displayCutout());
            top = i.top;
            bottom = i.bottom;
        }
        if (top == 0) {
            int id = getResources().getIdentifier("status_bar_height", "dimen", "android");
            if (id != 0) top = getResources().getDimensionPixelSize(id);
        }
        // == GEOMETRY ==
        // QuickSettingsScene.kt:437-441: one full-height column, padded only by the navigation bar at the bottom; its
        // top is the scene's top. Samsung's root already starts below its own status row, so the status inset is only
        // kept where the panel actually reaches under the status bar (it used to be added again on top of the root's
        // offset, plus a 24 dp gap: the sheet started ~155 px too low).
        // The navigation bar inset is padding inside the column (QuickSettingsScene.kt:440 padding(navBarInsets)), so
        // the ground runs to the screen's bottom edge as the scene's does and the footer sits just above the bar.
        int side = px(SIDE_MARGIN);
        // QuickSettingsScene.kt:396-406: the display cutout's side padding (landscape), unless it is centred
        int cutL = 0, cutR = 0;
        if (wi != null) {
            try {
                Insets ci = wi.getInsetsIgnoringVisibility(WindowInsets.Type.displayCutout());
                cutL = ci.left;
                cutR = ci.right;
            } catch (Throwable ignored) {
            }
        }
        int wt = windowTop(this);
        int topMargin = ShoalLayout.insetOverlap(top, wt) + px(topGap);
        View rootView = getRootView();
        if (rootView != null && rootView != this && getHeight() > 0) {
            bottom = ShoalLayout.insetOverlap(bottom, rootView.getHeight() - (wt + getHeight()));
        }
        LayoutParams clp = (LayoutParams) column.getLayoutParams();
        if (clp != null && (clp.leftMargin != side + cutL || clp.topMargin != topMargin
                || clp.rightMargin != side + cutR || clp.bottomMargin != side)) {
            clp.setMargins(side + cutL, topMargin, side + cutR, side);
            column.setLayoutParams(clp);
        }
        if (column.getPaddingBottom() != bottom) {
            column.setPadding(column.getPaddingLeft(), column.getPaddingTop(), column.getPaddingRight(), bottom);
        }
        // == /GEOMETRY ==
    }

    // == GEOMETRY ==
    /**
     * Where {@code v}'s layout box starts in its window: the parents' layout tops (less their scroll), without any
     * translation, so Samsung's expansion animators and our own slide-in do not move the answer.
     */
    static int windowTop(View v) {
        int y = 0;
        View cur = v;
        while (cur != null) {
            y += cur.getTop();
            android.view.ViewParent p = cur.getParent();
            if (!(p instanceof View)) break;
            cur = (View) p;
            y -= cur.getScrollY();
        }
        return y;
    }

    /**
     * The panel moved or resized in its window (only known after a layout pass): re-check the status / navigation bar
     * clearance. applyInsets only touches the column when a value changes, so this settles after one pass.
     */
    private int lastWindowTop = Integer.MIN_VALUE, lastHeight = -1;

    @Override
    protected void onLayout(boolean changed, int left, int top, int right, int bottom) {
        super.onLayout(changed, left, top, right, bottom);
        int wt = windowTop(this), h = bottom - top;
        if (wt != lastWindowTop || h != lastHeight) {
            lastWindowTop = wt;
            lastHeight = h;
            post(() -> guarded(() -> applyInsets(null)));
        }
        // the large player stands on the dock's line, and the dock moves with the panel's shape
        if (player != null) post(() -> guarded(() -> {
            if (player != null) player.standOnDock();
        }));
    }
    // == /GEOMETRY ==

    @Override
    public boolean hasOverlappingRendering() {
        return false;
    }

    // --- lifecycle -------------------------------------------------------------------------------------------------

    @Override
    protected void onAttachedToWindow() {
        super.onAttachedToWindow();
        if (ShoalLayout.replaceTree(density, getResources().getDisplayMetrics().density))
            post(this::refreshDensity);
        onMain(this::start);        // no-op after ShoalQs.attach, which starts the panel before adding it
        onMain(() -> applyInsets(null));     // the root insets are only known once attached
        getViewTreeObserver().addOnPreDrawListener(preDraw);
    }

    @Override
    protected void onDetachedFromWindow() {
        getViewTreeObserver().removeOnPreDrawListener(preDraw);
        onMain(this::release);
        super.onDetachedFromWindow();
    }

    // Tiles, grid, sliders, text, media and notes all bind dp to pixels at construction.
    // Replace their common owner once. A queued event from an old tree cannot replace a newer one.
    private void refreshDensity() {
        onMain(() -> {
            if (ShoalQs.livePanel != this || !started || !isAttachedToWindow()
                    || !ShoalLayout.replaceTree(density, getResources().getDisplayMetrics().density)
                    || !(getParent() instanceof FrameLayout)) return;
            FrameLayout root = (FrameLayout) getParent();
            ShoalPanelView next = new ShoalPanelView(getContext(), host, adapter, scope);
            int page = pager.currentPage();
            try {
                // Keep the original listeners, drafts and tiles alive until a successor has attached.
                next.start();
                root.addView(next, root.indexOfChild(this), new FrameLayout.LayoutParams(
                        LayoutParams.MATCH_PARENT, LayoutParams.MATCH_PARENT));
                next.pager.setPage(page, false);
            } catch (Throwable failure) {
                Log.e(ShoalQs.TAG, "density change: keeping previous panel", failure);
                try {
                    root.removeView(next);
                    next.release();
                } finally {
                    ShoalEditor.register(this, host);
                    syncCollapsible();
                }
                return;
            }
            ShoalQs.livePanel = next;
            root.removeView(this);  // onDetachedFromWindow releases the old tree and its shared hit areas
            ShoalCollapsed.onPanelChanged();
            next.syncCollapsible();
            next.requestApplyInsets();
        });
    }

    private final ShoalSharedTiles sharedTiles = new ShoalSharedTiles();

    private void syncSharedTiles() {
        if (!started || !(appliedE > 0f && appliedE < 1f) || appliedS < 1f || SecPanelSplitHelper.isEnabled
                || QsAnimatorState.state != 0 || editor != null || editT > 0f || mirror > 0f || player != null
                || popup != null || boolOf(adapter.detailVisible.getValue()) || boolOf(adapter.legacyDetailVisible.getValue())
                || scroll.getScrollY() != 0 || (notesHost != null && notesHost.fraction() > 0f)) {
            sharedTiles.clear();
            return;
        }
        View page = pager.getChildAt(pager.currentPage());
        if (page instanceof ShoalGrid) {
            sharedTiles.update(ShoalCollapsed.rowForMotion(), (ShoalGrid) page, ShoalMotion.travel(appliedE),
                    scroll.getTranslationY());
        } else {
            sharedTiles.clear();
        }
    }

    private final Runnable expansionSync = this::syncExpansion;
    private final Runnable sharedTilesSync = this::syncSharedTiles;
    private final ViewTreeObserver.OnPreDrawListener preDraw = () -> {
        // QSHostAdapter reads a local StateFlow. Keep foreground/context validation off the frame path.
        if (started && tileUser >= 0 && tileUser != hostUser()) {
            try {
                updateTileUser(-1);
            } catch (Throwable t) {
                Log.w(ShoalQs.TAG, "retire tiles", t);
            }
        }
        guarded(expansionSync);
        guarded(sharedTilesSync);
        return true;
    };

    void start() {
        if (started) return;
        started = true;
        applyInsets(null);
        // == EDITOR ==
        ShoalEditor.register(this, host);
        // == /EDITOR ==
        try {
            getContext().registerReceiver(tileRetry, new android.content.IntentFilter("android.intent.action.USER_SWITCHED"),
                    Context.RECEIVER_NOT_EXPORTED);
            watchingTileUser = true;
        } catch (Throwable t) {
            Log.w(ShoalQs.TAG, "tile user receiver", t);
        }
        host.addCallback(this);
        rebuildTiles();
        watchSliderPlace(true);
        // == COLORS ==
        startContainerColor();
        restyleAll();                       // a theme may have changed while the panel was detached
        // == /COLORS ==
        // == MOTION ==
        motionLog = Log.isLoggable(ShoalQs.TAG, Log.DEBUG);
        shadeRepo = findShadeRepository();
        shadeLatched = false;
        appliedE = appliedS = appliedShade = -1f;
        syncExpansion();
        expansionJob = JavaAdapterKt.collectFlow(scope, adapter.expansionFraction, v -> onMain(this::syncExpansion));
        shadeJob = JavaAdapterKt.collectFlow(scope, adapter.qqsExpansionFraction, v -> onMain(this::syncExpansion));
        // == /MOTION ==
        detailJob = JavaAdapterKt.collectFlow(scope, adapter.detailVisible, v -> onMain(this::syncCollapsible));
        legacyDetailJob = JavaAdapterKt.collectFlow(scope, adapter.legacyDetailVisible,
                v -> onMain(this::syncCollapsible));
    }

    /** Idempotent: SecQSPanelCompose.onViewDetached and our own detach both end here. */
    void release() {
        sharedTiles.clear();
        if (!started) return;
        started = false;
        try {
            mediaDock.release();    // media dock: drop the session listener and controller callbacks; first, nothing else ends them
        } catch (Throwable t) {
            Log.w(ShoalQs.TAG, "media dock release", t);
        }
        cancelTileRetry();
        if (watchingTileUser) {
            watchingTileUser = false;
            try {
                getContext().unregisterReceiver(tileRetry);
            } catch (Throwable t) {
                Log.w(ShoalQs.TAG, "tile user unregister", t);
            }
        }
        ShoalMediaPlayer.close(this);
        // == EDITOR ==
        ShoalEditor.close(this);
        ShoalEditor.unregister(this);
        finishEditFade();
        // == /EDITOR ==
        ShoalFlashlightPopup.close(this);
        try {
            host.removeCallback(this);
        } catch (Throwable t) {
            Log.w(ShoalQs.TAG, "removeCallback", t);
        }
        // == GRID ==
        bindGrid(null);
        // == /GRID ==
        watchSliderPlace(false);
        cancel(expansionJob);
        cancel(shadeJob);
        cancel(detailJob);
        cancel(legacyDetailJob);
        expansionJob = shadeJob = detailJob = legacyDetailJob = null;
        shadeRepo = null;
        // == COLORS ==
        cancel(containerJob);
        containerJob = null;
        // == /COLORS ==
        for (int i = 0; i < tiles.size(); i++) {
            ShoalTileView v = tiles.get(i);
            v.released = true;
            try {
                v.tile.removeCallback(v);
                if (listening) v.tile.setListening(this, false);
            } catch (Throwable t) {
                Log.w(ShoalQs.TAG, "tile release", t);
            }
        }
        listening = false;
        try {
            brightness.release();
        } catch (Throwable t) {
            Log.w(ShoalQs.TAG, "brightness release", t);
        }
        // == NOTES ==
        try {
            if (notesPage != null) notesPage.release();
            watchNotesPref(false);
            ShoalNotesInput.setActive(false);
        } catch (Throwable t) {
            Log.w(ShoalQs.TAG, "notes release", t);
        }
        // == /NOTES ==
        clearSliderArea();
        clearPagerAreas();
        tiles.clear();
        for (int i = 0; i < pager.getChildCount(); i++) ((ViewGroup) pager.getChildAt(i)).removeAllViews();
        pager.removeAllViews();
        settleFit();
        adapter.collapsibleAreas.remove(AREA_KEY);
        clearTileAreas();
        areaSet = false;
        if (Boolean.TRUE.equals(adapter._isCollapsible.getValue())) adapter._isCollapsible.setValue(Boolean.FALSE);
        Log.i(ShoalQs.TAG, "released");
    }

    private static void cancel(Job job) {
        if (job == null) return;
        try {
            job.cancel(null);
        } catch (Throwable t) {
            Log.w(ShoalQs.TAG, "job cancel", t);
        }
    }

    private static float floatOf(Object v) {
        return v instanceof Number ? ((Number) v).floatValue() : 0f;
    }

    private static boolean boolOf(Object v) {
        return Boolean.TRUE.equals(v);
    }

    // --- tiles -----------------------------------------------------------------------------------------------------

    // == CHROME ==
    /** The host's tile with this spec (the brightness row's Night Light pill uses Eye comfort's), else null. */
    QSTile findTile(String spec) {
        try {
            Collection<?> c = host.getTiles();
            if (c != null) {
                for (Object o : c) {
                    if (o instanceof QSTile && spec.equals(((QSTile) o).getTileSpec())) return (QSTile) o;
                }
            }
        } catch (Throwable t) {
            Log.w(ShoalQs.TAG, "findTile " + spec, t);
        }
        return null;
    }
    // == /CHROME ==

    /** QSHost.Callback, from whichever thread the host uses. */
    @Override
    public void onTilesChanged() {
        onMain(this::rebuildTiles);
    }

    private void bindGrid(android.content.ContentResolver next) {
        if (gridResolver == next && (next == null || gridKeysObserver != null)) return;
        ShoalGridKeys.unwatch(gridResolver, gridKeysObserver);
        gridResolver = next;
        gridKeysObserver = next == null ? null : ShoalGridKeys.watch(next, () -> onMain(this::rebuildTiles));
        if (next != null && gridKeysObserver == null) retryTiles();
    }

    private boolean watchingTileUser;
    private final TileBoundary tileRetry = new TileBoundary();
    private int retryDelay = 250;

    private final class TileBoundary extends android.content.BroadcastReceiver implements Runnable {
        @Override public void onReceive(Context c, android.content.Intent intent) {
            if (watchingTileUser) onMain(this);
        }

        @Override public void run() {
            if (!started) return;
            guarded(ShoalPanelView.this::bindUser);
            onTilesChanged();
            ShoalCollapsedRow row = ShoalCollapsed.rowForMotion();
            if (row != null && ShoalQs.livePanel == ShoalPanelView.this) row.onTilesChanged();
            // Both rebuilds run inline on main. A fresh outage should start at the initial delay.
            if (!main.hasCallbacks(tileRetry)) retryDelay = 250;
        }
    }

    private int hostUser() {
        try {
            return host.getUserId();
        } catch (Throwable t) {
            return -1;
        }
    }

    private void cancelTileRetry() {
        main.removeCallbacks(tileRetry);
        retryDelay = 250;
    }

    void retryTiles() {
        if (!started || main.hasCallbacks(tileRetry)) return;
        main.postDelayed(tileRetry, retryDelay);
        retryDelay = Math.min(30000, retryDelay * 2);
    }

    private void retireTiles() {
        for (int i = 0; i < tiles.size(); i++) tiles.get(i).retire();
        ShoalCollapsedRow row = ShoalCollapsed.rowForMotion();
        if (row != null && ShoalQs.livePanel == this) row.retireTiles();
    }

    private void updateTileUser(int id) {
        if (tileUser != id) {
            int old = tileUser;
            tileUser = id;
            if (old >= 0) {
                cancelTileRetry();
                retryTiles();   // the other row may receive no host change for identical tile specs
                retireTiles();
            }
        }
        if (id < 0) retryTiles();
    }

    Context tileContext() {
        Context c = ShoalEditor.layoutContext(host);
        int id = -1;
        if (c != null) try {
            id = ShoalEditor.userOf(c);
        } catch (Throwable ignored) {
        }
        updateTileUser(id);
        return id >= 0 ? c : null;
    }

    private void rebuildTiles() {
        if (!started) return;
        Context layoutUser = tileContext();
        if (layoutUser == null) return;
        ShoalFlashlightPopup.close(this);       // its tile view may not survive the rebuild
        ArrayList<QSTile> now = new ArrayList<>();
        try {
            Collection<?> c = host.getTiles();
            if (c != null) {
                for (Object o : c) if (o instanceof QSTile) now.add((QSTile) o);
            }
        } catch (Throwable t) {
            retryTiles();
            Log.e(ShoalQs.TAG, "getTiles failed", t);
            return;
        }
        IdentityHashMap<QSTile, ShoalTileView> old = new IdentityHashMap<>();
        for (int i = 0; i < tiles.size(); i++) old.put(tiles.get(i).tile, tiles.get(i));
        IdentityHashMap<QSTile, Boolean> kept = new IdentityHashMap<>();
        // == GRID ==
        // IchthysOS ShoalJunctions shoalPages / shoalLayout over the tile specs: which tiles are wide comes from the
        // big-tile key (default Wifi, Bluetooth, MobileData), junction tiles from the slot key.
        ArrayList<QSTile> unique = new ArrayList<>(now.size());
        for (int i = 0; i < now.size(); i++) if (kept.put(now.get(i), Boolean.TRUE) == null) unique.add(now.get(i));
        bindGrid(layoutUser.getContentResolver());
        // == EDITOR == the collapsed-only tiles are in the tile list for the collapsed row only (IconTilesInteractor)
        try {
            java.util.List<String> all = ShoalGridKeys.specs(unique);
            java.util.List<String> expanded = ShoalTileStore.expandedSpecs(gridResolver, tileUser, all);
            if (expanded.size() != all.size()) {
                ArrayList<QSTile> shown = new ArrayList<>(expanded.size());
                for (int i = 0; i < unique.size(); i++) if (expanded.contains(all.get(i))) shown.add(unique.get(i));
                unique = shown;
                kept.clear();               // a tile that left the panel stops listening for it below
                for (int i = 0; i < unique.size(); i++) kept.put(unique.get(i), Boolean.TRUE);
            }
        } catch (Throwable t) {
            retryTiles();
            Log.w(ShoalQs.TAG, "collapsed-only tiles", t);
        }
        // == /EDITOR ==
        java.util.List<String> specs = ShoalGridKeys.specs(unique);
        java.util.List<ShoalJunctions.Page> arrangement;
        try {
            arrangement = ShoalGridKeys.arrange(gridResolver, tileUser, specs);
        } catch (Throwable t) {
            retryTiles();
            Log.w(ShoalQs.TAG, "grid layout unavailable", t);
            arrangement = ShoalGridKeys.arrange(null, tileUser, specs);
        }
        boolean[] isWide = new boolean[unique.size()];
        for (ShoalJunctions.Page p : arrangement) for (int w : p.wide) isWide[w] = true;
        ArrayList<ShoalTileView> next = new ArrayList<>(unique.size());
        ArrayList<ShoalTileView> dropped = new ArrayList<>();
        for (int i = 0; i < unique.size(); i++) {
            QSTile tile = unique.get(i);
            boolean wide = isWide[i];
        // == /GRID ==
            ShoalTileView v = old.remove(tile);
            boolean replacing = v != null && v.released;
            if (v != null && v.released && !v.canReplace()) {
                next.add(v);
                continue;
            }
            if (v != null && (v.released || v.wide != wide)) {
                dropped.add(v);
                v = null;
            }
            if (v == null) {
                v = new ShoalTileView(getContext(), this, tile, wide, replacing);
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
                    Log.w(ShoalQs.TAG, "initial tile state", t);
                }
                try {
                    tile.addCallback(v);
                    if (listening) tile.setListening(this, true);     // same owner: no-op if it already listens
                } catch (Throwable t) {
                    Log.w(ShoalQs.TAG, "tile setup: " + tile.getTileSpec(), t);
                }
            }
            next.add(v);
        }
        dropped.addAll(old.values());
        for (int i = 0; i < dropped.size(); i++) {
            ShoalTileView v = dropped.get(i);
            v.released = true;
            try {
                v.tile.removeCallback(v);
                if (listening && !kept.containsKey(v.tile)) v.tile.setListening(this, false);
            } catch (Throwable t) {
                Log.w(ShoalQs.TAG, "tile drop", t);
            }
        }
        tiles.clear();
        tiles.addAll(next);
        // == GRID ==
        int pages = layoutPages(next, arrangement);
        int wide = 0, junctionTiles = 0;
        for (ShoalJunctions.Page p : arrangement) {
            wide += p.wide.length;
            junctionTiles += p.junctionTiles.length;
        }
        Log.i(ShoalQs.TAG, "tiles=" + next.size() + " wide=" + wide + " junctions=" + junctionTiles + " pages=" + pages
                + " listening=" + listening);
        // == /GRID ==
    }

    // == GRID ==
    /**
     * The one owner of the page controls in the footer row. With the Edit cell in the grid (editInGrid) the row
     * holds only the notes indicator; on the notes page the Edit button fades out with the tiles.
     */
    private void syncPageControls() {
        int pages = pager.getChildCount();
        boolean notes = notesOn();
        float away = notes ? notesHost.fraction() : 0f;
        dots.setVisibility(pages > 1 && !notes ? VISIBLE : GONE);
        if (notesIndicator != null) notesIndicator.setVisibility(notes ? VISIBLE : GONE);
        footerEdit.setVisibility(editInGrid || !editorAvailable ? GONE : away >= 1f ? INVISIBLE : VISIBLE);
        footerEdit.setAlpha(1f - away);
    }

    // == FIT ==
    /**
     * The heights of everything between the header and the footer row (ShoalFit). syncFit is the only one to choose the
     * step and applyFit the only one to hand it out. It is chosen again on events: the room or the header changed, the
     * tiles were laid out on pages, the slider was placed, the dock took or gave back its place. With the panel open
     * the sizes move as long as the dock does; before it shows they are simply set.
     */
    private int fitStep = ShoalFit.NORMAL;
    /** The slider's gap under the header in the side column (dp). */
    private static final float SIDE_SLIDER_GAP = 8f;
    private boolean sliderAtBottom;
    private ShoalFit fit;
    private android.animation.ValueAnimator fitAnim;
    /** A finger is on the panel: nothing may move under it, so a new step waits until it is up. */
    private boolean fingerDown, fitWaits;

    void syncFit() {
        if (!started) return;       // released: the arrangement stands as it is, start() chooses again
        int height = column.getHeight() - column.getPaddingTop() - column.getPaddingBottom()
                - stackedHeader() - footerActions.getHeight();
        int width = scroll.getWidth() - sheet.getPaddingLeft() - sheet.getPaddingRight();
        if (column.side() > 0) width += column.side();             // the stacked width, whichever we stand in now
        if (height <= 0 || width <= 0 || footerActions.getHeight() <= 0) return;     // the layout listeners come back
        if (fingerDown) {
            fitWaits = true;
            return;
        }
        ShoalFit.Room room = new ShoalFit.Room();
        room.height = height;
        room.sliderShown = brightness.getVisibility() != GONE;
        room.sliderLabel = px(ShoalBrightnessSlider.ROW_HEIGHT);
        room.sliderEdge = sliderEdge();
        room.sliderBelow = sliderBelow();
        room.tilesTop = tilesTop();
        room.dockShown = mediaDock.takesRoom();
        room.dockGap = px(DOCK_TOP_GAP);
        room.dockText = mediaDock.textHeight();
        room.pages = new int[pager.getChildCount()][];
        for (int i = 0; i < room.pages.length; i++) room.pages[i] = ((ShoalGrid) pager.getChildAt(i)).fitPage(width);
        room.circle = px(CELL);
        room.textFitsSmallTile = ShoalTileView.textFits(getContext(), ShoalFit.of(ShoalFit.SMALL_TILES, density).wide);
        int[] two = chooseBeside(room, width);
        boolean inRow = two == null && dockInRow(room);
        room.dockShown &= !inRow;
        int pillRow = two == null ? pillRow(room) : 0;
        room.height += pillRow;
        int step = two != null ? two[0] : ShoalFit.choose(room, density), perRow = two != null ? two[1] : 0;
        standBeside(perRow, inRow, pillRow > 0);
        if (step == fitStep && fit != null && fit.perRow == perRow) return;
        Log.i(ShoalQs.TAG, "fit: step=" + step + " room=" + room.height + " dock=" + room.dockShown + " inRow=" + inRow
                + " pillRow=" + pillRow);
        fitStep = step;
        ShoalFit from = fit, to = ShoalFit.of(step, density).beside(perRow);
        cancelFit();
        if (from == null || !onScreen()) {
            applyFit(to);
            return;
        }
        android.animation.ValueAnimator a = android.animation.ValueAnimator.ofFloat(0f, 1f);
        a.setDuration(ShoalMediaDock.APPEAR_MS);
        a.setInterpolator(new android.view.animation.DecelerateInterpolator(1.5f));
        a.addUpdateListener(v -> guarded(() -> {
            if (fitAnim == v) applyFit(ShoalFit.between(from, to, (Float) v.getAnimatedValue()));
        }));
        fitAnim = a;
        a.start();
    }

    /** Anything of the panel shows: a change of size is a movement then. */
    boolean onScreen() {
        return listening && isShown() && contentAlphaNow() > 0f;
    }

    private void cancelFit() {
        android.animation.ValueAnimator a = fitAnim;
        fitAnim = null;
        if (a != null) a.cancel();
    }

    /** Stopped on the way to a step: be there, since syncFit takes the chosen step for the one that shows. */
    private void settleFit() {
        if (fitAnim == null) return;
        cancelFit();
        applyFit(ShoalFit.of(fitStep, density).beside(column.side() > 0 && fit != null ? fit.perRow : 0));
    }

    private void applyFit(ShoalFit f) {
        fit = f;
        brightness.setFit(f.labelGap, f.slider);
        applySliderMargins();
        for (int i = 0; i < pager.getChildCount(); i++) ((ShoalGrid) pager.getChildAt(i)).setFit(f);
        mediaDock.setFull(f.dock);
    }

    /** The slider's gap on its far side from the tiles: under the header, or above the bottom of the scrolling part. */
    private int sliderEdge() {
        return px(header != null || sliderBelow() ? HEADER_TO_BRIGHTNESS : BRIGHTNESS_TO_TILES);
    }

    private boolean sliderBelow() {
        int at = sheet.indexOfChild(brightness);      // -1: it stands in the side column
        return at >= 0 ? at > sheet.indexOfChild(pager) : sliderAtBottom;
    }

    /** Above the tiles when no slider is between them and the header: the gap the slider has under the ringer pill. */
    private int tilesTop() {
        boolean sliderAbove = brightness.getVisibility() != GONE && !sliderBelow();
        return header != null && !sliderAbove ? px(HEADER_TO_BRIGHTNESS) : 0;
    }

    /** The gaps around the slider, and the one above the tiles that stands in for it. */
    private void applySliderMargins() {
        if (column.side() > 0) {
            applySideMargins();
            return;
        }
        ViewGroup.MarginLayoutParams tl = (ViewGroup.MarginLayoutParams) pager.getLayoutParams();
        if (tl.topMargin != tilesTop()) {
            tl.topMargin = tilesTop();
            pager.setLayoutParams(tl);
        }
        ViewGroup.LayoutParams lp = brightness.getLayoutParams();
        if (!(lp instanceof LinearLayout.LayoutParams)) return;
        LinearLayout.LayoutParams l = (LinearLayout.LayoutParams) lp;
        int tiles = fit != null ? fit.tilesGap : px(BRIGHTNESS_TO_TILES), edge = sliderEdge();
        int top = sliderBelow() ? tiles : edge, bottom = sliderBelow() ? edge : tiles;
        if (l.topMargin == top && l.bottomMargin == bottom) return;
        l.topMargin = top;
        l.bottomMargin = bottom;
        brightness.setLayoutParams(l);
    }

    /**
     * A fit is held only while a child has the gesture: until its UP or CANCEL (also sent when a parent takes the
     * gesture over) or until the panel closes. A DOWN that no child took releases at once: Android sends this view
     * nothing more of that gesture, which stays with the parent.
     */
    @Override
    public boolean dispatchTouchEvent(android.view.MotionEvent e) {
        int action = e.getActionMasked();
        if (action == android.view.MotionEvent.ACTION_DOWN) fingerDown = true;
        boolean taken = false;
        try {
            taken = super.dispatchTouchEvent(e);
            return taken;
        } finally {
            if (action == android.view.MotionEvent.ACTION_UP || action == android.view.MotionEvent.ACTION_CANCEL
                    || action == android.view.MotionEvent.ACTION_DOWN && !taken) fingerUp();
        }
    }

    private void fingerUp() {
        fingerDown = false;
        if (!fitWaits) return;
        fitWaits = false;
        post(() -> guarded(this::syncFit));
    }
    // == /FIT ==

    // == BESIDE == the two columns of landscape (ShoalColumn places them)
    /** {step, circles per row} for two columns, or null: stacked (portrait, or the side column does not fit). */
    private int[] chooseBeside(ShoalFit.Room stacked, int width) {
        int height = column.getHeight() - column.getPaddingTop() - column.getPaddingBottom();
        if (!ShoalFit.wideEnough(column.getWidth(), column.getHeight(), density)) return null;
        ShoalFit.Room room = new ShoalFit.Room();
        room.height = height;
        room.tileInset = 2 * column.inset();
        room.sliderShown = stacked.sliderShown;
        room.sliderLabel = stacked.sliderLabel;
        room.sliderEdge = px(SIDE_SLIDER_GAP);
        room.dockShown = stacked.dockShown;
        room.dockGap = stacked.dockGap;
        room.dockText = mediaDock.besideHeight();
        room.textFitsSmallTile = stacked.textFitsSmallTile;
        room.sideFixed = column.sideFixed(px(ShoalFit.SIDE));
        room.pages = new int[pager.getChildCount()][];
        int[] out = null;
        for (int perRow : ShoalFit.CIRCLES_BESIDE) {
            for (int i = 0; i < room.pages.length; i++) {
                if (!((ShoalGrid) pager.getChildAt(i)).namesFit(width - px(ShoalFit.SIDE), perRow,
                        ShoalFit.of(ShoalFit.NORMAL, density).sectionGap)) return out;
            }
            for (int i = 0; i < room.pages.length; i++) room.pages[i] = ((ShoalGrid) pager.getChildAt(i)).fitBeside(perRow);
            int step = ShoalFit.chooseBeside(room, density);
            if (step < 0) return null;
            out = new int[] {step, perRow};
            if (ShoalFit.of(step, density).besideTiles(room) <= height - room.tileInset) break;
        }
        return out;
    }

    /**
     * Stacked: the player goes into the footer row when under the tiles it would leave no full row of them at any step,
     * and the row has at least the width for it that the side column gives it. A player that is leaving stays where it is.
     */
    private boolean dockInRow(ShoalFit.Room stacked) {
        if (!stacked.dockShown) return column.dockInRow() && mediaDock.getVisibility() == VISIBLE;
        return ShoalFit.firstRowStep(stacked, density) < 0
                && footerActions.dockPlace(column.getWidth() - column.getPaddingLeft() - column.getPaddingRight())[1]
                        >= px(ShoalFit.SIDE - CONTENT_SIDE);
    }

    private int innerWidth() {
        return column.getWidth() - column.getPaddingLeft() - column.getPaddingRight();
    }

    /** The header's height stacked with the sound pill below the date, whichever way it stands now. */
    private int stackedHeader() {
        return header != null ? header.heightWith(innerWidth(), false) : 0;
    }

    /** The header has room for the sound pill on the clock's line, as syncFit last saw it. */
    private boolean pillFits;

    /**
     * Stacked in a landscape panel that shows no full row of tiles at any step, not even with the player in the footer
     * row: the sound pill stands beside the clock. Returns the height that gives the tiles, 0 where it stays below.
     */
    private int pillRow(ShoalFit.Room stacked) {
        if (header == null) return 0;
        int w = innerWidth();
        pillFits = header.pillFits(w);
        if (!pillFits || column.getWidth() <= column.getHeight() || ShoalFit.firstRowStep(stacked, density) >= 0) return 0;
        return header.heightWith(w, false) - header.heightWith(w, true);
    }

    private boolean nameWaits;

    /** A big tile got another name: whether two columns have room for it is chosen again, once for all of them. */
    void nameChanged() {
        if (nameWaits) return;
        nameWaits = true;
        post(() -> {
            nameWaits = false;
            guarded(this::syncFit);
        });
    }

    /** The two-column arrangement of a landscape sheet is the one in use. */
    boolean beside() {
        return fit != null && fit.perRow > 0;
    }

    /** Moves the slider between the sheet and the side column and hands the column its shape. */
    private void standBeside(int perRow, boolean dockInRow, boolean pillBeside) {
        boolean beside = perRow > 0, low = sliderAtBottom;
        boolean inColumn = brightness.getParent() == column;
        if (beside != inColumn) {
            ((ViewGroup) brightness.getParent()).removeView(brightness);
            if (beside) {
                column.addView(brightness, column.sliderIndex(), ShoalColumn.sliderParams(
                        px(CONTENT_SIDE - SIDE_MARGIN), getLayoutDirection() == LAYOUT_DIRECTION_RTL));
            } else {
                sheet.addView(brightness, low ? sheet.getChildCount() : 0, new LinearLayout.LayoutParams(
                        LinearLayout.LayoutParams.MATCH_PARENT, LinearLayout.LayoutParams.WRAP_CONTENT));
            }
        }
        LinearLayout.LayoutParams dlp = (LinearLayout.LayoutParams) mediaDock.getLayoutParams();
        int inSheet = px(CONTENT_SIDE - SIDE_MARGIN);
        boolean rtl = getLayoutDirection() == LAYOUT_DIRECTION_RTL;
        int left = beside && rtl ? 0 : inSheet, right = beside && !rtl ? 0 : inSheet;
        if (dlp.leftMargin != left || dlp.rightMargin != right) {
            dlp.leftMargin = left;
            dlp.rightMargin = right;
            mediaDock.setLayoutParams(dlp);
        }
        if (header != null) header.setPillBeside(pillBeside);
        mediaDock.setForm(beside, dockInRow);
        column.setDockInRow(dockInRow);
        column.setSide(beside ? px(ShoalFit.SIDE) : 0, low);
        brightness.setTranslationY(0f);
        if (beside != inColumn) {
            applySliderMargins();
            syncCollapsible();
        }
    }

    /** Two columns: no gap above the tiles, the slider keeps its distance from what it stands against. */
    private void applySideMargins() {
        ViewGroup.MarginLayoutParams tl = (ViewGroup.MarginLayoutParams) pager.getLayoutParams();
        if (tl.topMargin != 0) {
            tl.topMargin = 0;
            pager.setLayoutParams(tl);
        }
        LinearLayout.LayoutParams l = (LinearLayout.LayoutParams) brightness.getLayoutParams();
        int gap = px(SIDE_SLIDER_GAP), top = sliderAtBottom ? 0 : gap, bottom = sliderAtBottom ? gap : 0;
        if (l.topMargin == top && l.bottomMargin == bottom) return;
        l.topMargin = top;
        l.bottomMargin = bottom;
        brightness.setLayoutParams(l);
    }
    // == /BESIDE ==

    /**
     * Puts the tile views on pages (ShoalJunctions.arrange: up to 10 big tiles, the junction tiles of their junctions
     * and 17 circles a page), one ShoalGrid per page, reusing the page grids. The edit button is the honeycomb's next
     * free cell (IchthysOS PaginatedGridLayout.kt:129-141 editInGrid, ShoalTileGrid.kt:238-263) on a single page whose
     * rows have room for it, else the footer row's (ShoalLayout.editInGrid). Returns the page count.
     */
    private int layoutPages(ArrayList<ShoalTileView> views, java.util.List<ShoalJunctions.Page> arrangement) {
        int pages = arrangement.size();
        for (int i = 0; i < pager.getChildCount(); i++) ((ViewGroup) pager.getChildAt(i)).removeAllViews();
        while (pager.getChildCount() > pages) pager.removeViewAt(pager.getChildCount() - 1);
        while (pager.getChildCount() < pages) {
            ShoalGrid added = new ShoalGrid(getContext());
            if (fit != null) added.setFit(fit);
            pager.addView(added, new ViewGroup.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));
        }
        for (int p = 0; p < pages; p++) {
            ShoalGrid g = (ShoalGrid) pager.getChildAt(p);
            ShoalJunctions.Page s = arrangement.get(p);
            g.setStructure(s.wide.length, s.junctionAt);
            for (int i : s.wide) g.addView(views.get(i));
            for (int i : s.junctionTiles) g.addView(views.get(i));
            for (int i : s.circles) g.addView(views.get(i));
        }
        // == EDITOR == both Edit entries follow qs_footer_show_edit (EditModeButton.kt:97-99, :390)
        editorAvailable = ShoalEditor.available(getContext());
        // == /EDITOR ==
        editInGrid = editorAvailable && ShoalLayout.editInGrid(pages, pages == 1 ? arrangement.get(0).circles.length : 0);
        if (editInGrid) ((ShoalGrid) pager.getChildAt(0)).addView(editCell);
        // == /GRID ==
        dots.setCount(pages);
        syncPageControls();
        // == NOTES ==
        syncNotesIndicator();
        // == /NOTES ==
        pager.setPage(pager.currentPage(), false);          // clamped to the new count
        if (pages <= 1) clearPagerAreas();
        syncFit();
        return pages;
    }

    private void setListening(boolean on) {
        if (listening == on) return;
        listening = on;
        if (!on) fingerUp();            // a closed panel gets no more events for the touch that closed it
        // == EDITOR == the Edit button's first-run tooltip (ShoalEditTooltip)
        try {
            if (editorAvailable) ShoalEditTooltip.panelListening(this, on, editInGrid ? editCell : footerEdit);
            else ShoalEditTooltip.dismiss(false);
        } catch (Throwable t) {
            Log.w(ShoalQs.TAG, "edit tooltip", t);
        }
        // == /EDITOR ==
        try {
            brightness.setListening(on);
        } catch (Throwable t) {
            Log.w(ShoalQs.TAG, "brightness setListening", t);
        }
        try {
            mediaDock.setListening(on);     // media dock: sessions are watched only while the panel is open
        } catch (Throwable t) {
            Log.w(ShoalQs.TAG, "media dock setListening", t);
        }
        // == NOTES ==
        try {
            if (notesPage != null) {
                if (on) watchNotesPref(true);
                notesPage.setListening(on && notesOn());
            }
        } catch (Throwable t) {
            Log.w(ShoalQs.TAG, "notes setListening", t);
        }
        // == /NOTES ==
        for (int i = 0; i < tiles.size(); i++) {
            try {
                if (!on || !tiles.get(i).released) tiles.get(i).tile.setListening(this, on);
            } catch (Throwable t) {
                Log.w(ShoalQs.TAG, "setListening", t);
            }
        }
        Log.d(ShoalQs.TAG, "listening=" + on);
    }

    // --- Samsung's shade ---------------------------------------------------------------------------------------------

    // == MOTION ==
    /** The e and s last applied (ShoalMotion); -1 = nothing applied yet. */
    private float appliedE = -1f, appliedS = -1f;
    /** The raw shade fraction last handed to the collapsed row; -1 = none yet. */
    private float appliedShade = -1f;
    /** Samsung's ShadeRepositoryImpl (qsExpansion, legacyExpandImmediate), or null when it could not be reached. */
    private ShadeRepositoryImpl shadeRepo;
    /** The shade fraction is being followed (see readShade). */
    private boolean shadeLatched;
    /** setprop log.tag.ShoalQs DEBUG (read on start and whenever Quick Settings starts to open): one line per step. */
    private boolean motionLog;

    /**
     * The Quick Settings expansion e. Samsung's own QS reads SecQSPanelComposeAdapter.expansionFraction:
     * QuickSettingsControllerImpl.updateExpansion (smali :7581, run on every drag / fling step) calls
     * QS.setQsExpansion (:7663) -> QSImpl.setQsExpansion (:1889) -> SecQSImplAnimatorManager.setQsExpansionPosition
     * (QSImpl :2127) -> LegacyQsExpandAnimator.setQsExpansionPosition (:1664), which writes it (:1698) — except while the
     * notification stack is overscrolled (QsAnimatorState.expandedByNotiOverScroll, :1683: it returns first), so a
     * Quick Settings pull on the notifications would not move it until the release. Then, in together mode (in split
     * mode SecPanelSplitHelper / PanelSplitOpenAnimator own expansionFraction), the same value is read where
     * updateExpansion stores it unfiltered: ShadeRepositoryImpl.qsExpansion (QuickSettingsControllerImpl :7883).
     */
    private float readExpansion() {
        float e = floatOf(adapter.expansionFraction.getValue());
        ShadeRepositoryImpl r = shadeRepo;
        if (r != null && QsAnimatorState.expandedByNotiOverScroll && !SecPanelSplitHelper.isEnabled) {
            Object v = r.qsExpansion.getValue();
            if (v instanceof Number) e = ((Number) v).floatValue();
        }
        return e;
    }

    /**
     * The shade expansion s: SecQSPanelComposeAdapter.qqsExpansionFraction, which QsTransitionAnimator
     * .onPanelExpansionChanged (smali :697-704) sets from every ShadeExpansionChangeEvent (SecQSImplAnimatorManager is
     * the ShadeExpansionStateManager listener, :235, and hands it to every animator, QsTransitionAnimator among them).
     * Followed only while Quick Settings opens or closes WITH the shade, i.e. in Samsung's expand-immediate mode
     * (ShadeRepositoryImpl.legacyExpandImmediate: set by NotificationPanelViewController.collapse(FZ) when Quick
     * Settings is open, smali :4192/:4214, and by expandToQs :5874; QuickSettingsControllerImpl.isExpandImmediate :4402
     * reads it). Samsung routes the shade fraction to its Quick Settings root the same way and only then
     * (LegacyQsExpandAnimator.onPanelExpansionChanged :1223 -> setPanelImmediatePosition :1544). Otherwise 1: during a
     * swipe between the collapsed shade and Quick Settings the shade's max height switches with the QS expanded state
     * (NotificationPanelViewController.getMaxPanelHeight :7344 branches on QuickSettingsControllerImpl.getExpanded), so
     * the fraction may dip for a frame there. The flag is cleared when the shade's motion ends (notifyExpandingFinished
     * :9190), possibly before the last frame of a collapse, so once followed below 1 the fraction stays followed until
     * it is back at 1 or Quick Settings is closed (e = 0).
     */
    private float readShade(float e) {
        ShadeRepositoryImpl r = shadeRepo;
        boolean immediate = r != null && Boolean.TRUE.equals(r.legacyExpandImmediate.getValue());
        Object v = adapter.qqsExpansionFraction.getValue();
        float s = v instanceof Number ? ShoalMotion.clean(((Number) v).floatValue()) : 1f;
        if (immediate && s < 1f) shadeLatched = true;
        else if (!immediate && (s >= 1f || e <= 0f)) shadeLatched = false;
        return immediate || shadeLatched ? s : 1f;
    }

    private ShadeRepositoryImpl findShadeRepository() {
        try {
            Dependency d = Dependency.sDependency;
            Object o = d != null ? d.getDependencyInner(ShadeRepository.class) : null;
            if (o instanceof ShadeRepositoryImpl) return (ShadeRepositoryImpl) o;
            Log.w(ShoalQs.TAG, "motion: no ShadeRepositoryImpl, the panel follows the QS expansion only");
        } catch (Throwable t) {
            Log.w(ShoalQs.TAG, "motion: ShadeRepository", t);
        }
        return null;
    }

    /** Reads e and s and applies them when either changed; flows, layout and every pre-draw end here. Main thread. */
    void syncExpansion() {
        if (!started) return;
        float e = ShoalMotion.clean(readExpansion());
        float s = readShade(e);
        // the collapsed row follows the shade on every step, as Samsung's own collapsed tiles do (ShoalCollapsedRow
        // .openProgress), whether or not Quick Settings moves with it
        Object raw = adapter.qqsExpansionFraction.getValue();
        float shade = raw instanceof Number ? ShoalMotion.clean(((Number) raw).floatValue()) : 1f;
        if (shade != appliedShade) {
            if (shade > 0f && !(appliedShade > 0f)) motionLog = Log.isLoggable(ShoalQs.TAG, Log.DEBUG);   // per pull
            appliedShade = shade;
            ShoalCollapsed.setShade(shade);
            if (motionLog) Log.d(ShoalQs.TAG, "motion shade=" + shade + " row=" + ShoalCollapsed.rowState());
        }
        if (e == appliedE && s == appliedS) return;
        if (e > 0f && !(appliedE > 0f)) motionLog = Log.isLoggable(ShoalQs.TAG, Log.DEBUG);    // re-read per opening
        appliedE = e;
        appliedS = s;
        applyExpansion(e, s);
    }

    /** The e last applied (0 before the first), for the collapsed row. */
    float expansion() {
        return appliedE < 0f ? 0f : appliedE;
    }

    /** The raw shade fraction last handed to the collapsed row (1 before the first). */
    float shadeFraction() {
        return appliedShade < 0f ? 1f : appliedShade;
    }

    /**
     * Fade each layer once. The scroll view composites overlapping tiles and junctions together.
     * Keep the panel at alpha 1 because its hasOverlappingRendering returns false and would
     * modulate each child separately.
     * State (listening, first page, editor) follows e > 0, not the alpha: a half swipe that comes back keeps the page.
     */
    private void applyExpansion(float e, float s) {
        float content = ShoalMotion.contentAlpha(e, s);
        float head = ShoalMotion.headerAlpha(e, s);
        float travel = gridTravel();
        float contentY = ShoalMotion.contentY(e, s, travel, px(ShoalMotion.CONTENT_TRAVEL_DP));
        if (getAlpha() != 1f) setAlpha(1f);
        if (getTranslationY() != 0f) setTranslationY(0f);
        // Fade only the sheet. The column alpha belongs to the editor crossfade.
        sheetGround.setAlpha(Math.round(255f * content));
        scroll.setAlpha(content);
        scroll.setTranslationY(contentY);
        // beside the tiles the slider is outside the scrolling part and follows it here
        boolean aside = brightness.getParent() == column;
        brightness.setAlpha(aside ? content : 1f);
        brightness.setTranslationY(aside ? contentY : 0f);
        if (header != null) {
            header.setAlpha(head);
            header.setTranslationY(ShoalMotion.headerY(e, s, px(ShoalMotion.HEADER_TRAVEL_DP)));
        }
        float footerY = (1f - Math.min(ShoalMotion.travel(e), ShoalMotion.travel(s))) * px(18f);
        mediaDock.setAlpha(content);
        mediaDock.setTranslationY(footerY);
        footerActions.setAlpha(content);
        footerActions.setTranslationY(footerY);
        // == EDITOR ==
        if (editor != null) editor.setAlpha(content);
        // == /EDITOR ==
        if (popup != null) popup.setAlpha(content);
        boolean visible = ShoalMotion.visible(e, s);
        int visibility = visible ? VISIBLE : INVISIBLE;      // alpha 0 would still take touches
        if (getVisibility() != visibility) setVisibility(visibility);
        boolean open = e > 0f;
        if (!open && pager.currentPage() != 0) pager.setPage(0, false);     // a new open starts on the first page
        // == EDITOR == edit ends with the shade (posted: this may run inside a pre-draw pass, not the place to remove
        // views)
        if (!open) ShoalEditor.cancelUnlock(this);
        if (!open && editor != null) {
            main.post(() -> guarded(() -> {
                if (started && appliedE <= 0f && editor != null) ShoalEditor.close(this);
            }));
        }
        // == /EDITOR ==
        // == FLASHLIGHT == the popup ends with the shade too
        if (!open && popup != null) {
            main.post(() -> guarded(() -> {
                if (appliedE <= 0f) ShoalFlashlightPopup.close(this);
            }));
        }
        // == /FLASHLIGHT ==
        setListening(open);
        ShoalCollapsed.setExpansion(e);     // the collapsed row, in the same frame
        if (motionLog) {
            Log.d(ShoalQs.TAG, "motion e=" + e + " s=" + s + " content=" + content + " header=" + head
                    + " contentY=" + contentY + " travel=" + travel + " visible=" + visible);
        }
        syncCollapsible();
    }

    /**
     * The grid anchor's travel (px) between the collapsed row and this panel's tile pages (IchthysOS GridAnchor,
     * QuickSettingsContent.kt:114-116 in Quick Settings, QuickQuickSettings.kt:63 in the shade): the pager's top less
     * the row's, both on screen without the translations given to them for the transition. NaN while either is not
     * laid out (no row in split mode). Shared by both ends so they meet at every e.
     */
    float gridTravel() {
        float row = ShoalCollapsed.rowTop();
        if (Float.isNaN(row) || pager.getHeight() == 0 || !pager.isAttachedToWindow()) return Float.NaN;
        pager.getLocationOnScreen(loc);
        float grid = loc[1] - scroll.getTranslationY() - getTranslationY();
        return Math.max(0f, grid - row);
    }
    // == /MOTION ==

    // == FOLLOW == not motion: what the features since 9.3.168 hang on the panel's expansion. The 9.3.168 motion
    // (the == MOTION == sections) is left exactly as it was; applyExpansion ends with syncCollapsible(), which runs
    // followExpansion() first, so everything here follows the values just applied, in the same frame.
    private boolean following;

    private void followExpansion() {
        if (following) return;              // the notes page's listener comes back through syncCollapsible
        following = true;
        try {
            follow();
        } finally {
            following = false;
        }
    }

    private void follow() {
        if (mirror > 0f) applyMirror();     // applyExpansion put the plain alphas back
        float content = contentAlphaNow();
        boolean open = appliedE > 0f;
        // the media player fades with the content and closes with the shade (ShoalMediaDock.kt:249-255: it closes on
        // scene transitions); posted, as this may run inside a pre-draw pass
        if (player != null) {
            if (player.getAlpha() != content) player.setAlpha(content);
            if (!open) main.post(() -> guarded(() -> {
                if (appliedE <= 0f) ShoalMediaPlayer.close(this);
            }));
        }
        // == NOTES == the notes page and its indicator fade and slide with the tile content (applyExpansion's
        // scroll.setAlpha / setTranslationY); every open lands on the tiles (an "Unlock to read" just now: on the notes
        // page)
        if (notesPage != null) {
            float y = scroll.getTranslationY();
            if (notesPage.getAlpha() != content) notesPage.setAlpha(content);
            if (notesPage.getTranslationY() != y) notesPage.setTranslationY(y);
        }
        if (notesHost != null) {
            if (!open && notesHost.fraction() > 0f) notesHost.showNotes(false, false);
            if (open && !(appliedOpen) && notesOn() && ShoalNotesPage.consumeOpenNotes()) notesHost.showNotes(true, true);
            appliedOpen = open;
            notesShowing(open);
        }
        // == /NOTES ==
        // == EDITOR == the edit cross-fade on top of the content alpha (applyExpansion set the editor to the content
        // alpha), and edit ends as soon as Quick Settings is no longer fully expanded (QSFragmentCompose.kt:381-387),
        // not only with the shade (posted: this may run inside a pre-draw pass, not the place to remove views)
        if (editor != null || editFadingOut != null || editFade != null || editT > 0f) applyEditFade();
        if (editor != null && ShoalEditor.leavesEditing(appliedE)) {
            main.post(() -> guarded(() -> {
                if (started && editor != null && ShoalEditor.leavesEditing(appliedE)) ShoalEditor.close(this);
            }));
        }
        // == /EDITOR ==
    }

    // --- brightness mirror (BrightnessSliderViewModel.showMirror, QuickSettingsScene.kt:162-190) ---------------------

    /** 0 = the panel as it is, 1 = only the brightness track shows. */
    private float mirror;
    private boolean mirrorOn;
    private android.animation.ValueAnimator mirrorAnim;
    /** animateFloatAsState's default spring (no bounce) settles in about this long. */
    private static final long MIRROR_MS = 250L;

    /**
     * While the brightness is dragged everything but the slider's track fades out (the header, the tiles, the dots,
     * the media dock, the footer, the slider's own label row and pills), and back when the drag ends. One UI's
     * notification stack below is Samsung's and is left as it is.
     */
    void setBrightnessMirror(boolean on) {
        if (on == mirrorOn) return;
        mirrorOn = on;
        try {
            if (mirrorAnim != null) mirrorAnim.cancel();
            mirrorAnim = android.animation.ValueAnimator.ofFloat(mirror, on ? 1f : 0f);
            mirrorAnim.setDuration(MIRROR_MS);
            mirrorAnim.setInterpolator(new android.view.animation.DecelerateInterpolator(1.5f));
            mirrorAnim.addUpdateListener(a -> guarded(() -> {
                mirror = (Float) a.getAnimatedValue();
                applyMirror();
            }));
            mirrorAnim.start();
        } catch (Throwable t) {
            Log.w(ShoalQs.TAG, "brightness mirror", t);
            mirror = on ? 1f : 0f;
            applyMirror();
        }
    }

    private void applyMirror() {
        float k = 1f - mirror;
        for (int i = 0; i < sheet.getChildCount(); i++) {
            View c = sheet.getChildAt(i);
            if (c != brightness) c.setAlpha(k);
        }
        brightness.setRowAlpha(k);
        float content = contentAlphaNow();
        if (header != null) header.setAlpha(headerAlphaNow() * k);
        mediaDock.setAlpha(content * k);
        footerActions.setAlpha(content * k);
    }

    /** The content's alpha as last applied (the brightness slider takes no touches below 0.5). */
    float contentAlphaNow() {
        return scroll.getAlpha();           // applyExpansion: scroll.setAlpha(content)
    }

    /** The header's alpha as applyExpansion last set it (ShoalMotion.headerAlpha of the applied e and s). */
    private float headerAlphaNow() {
        return appliedE < 0f ? 1f : ShoalMotion.headerAlpha(appliedE, appliedS);
    }

    /** The width the content column takes inside {@code avail} px (the tile grid's). */
    int contentWidthPx(int avail) {
        return Math.min(avail, contentCapPx(getContext()));
    }
    // == /FOLLOW ==

    // == NOTES ===========================================================================================================
    private final ShoalNotesHost notesHost;
    private final ShoalNotesPage notesPage;
    private final ShoalNotesHost.Indicator notesIndicator;
    private boolean appliedOpen;
    private ShoalUser.Watch notesPrefWatch;
    private boolean notesPref = true;

    /** crDroid "Notes page" (Settings.System qs_notes_page, default on; IchthysOS reads it live). */
    boolean notesOn() {
        return notesHost != null && notesPref;
    }

    private void readNotesPref() {
        try {
            notesPref = ShoalUser.systemInt(getContext(), ShoalNotesPage.PREF_PAGE, 1) != 0;
        } catch (Throwable t) {
            notesPref = true;
        }
        if (notesHost == null) return;
        if (!notesPref && notesHost.fraction() > 0f) notesHost.showNotes(false, false);
        syncPageControls();
        if (notesPage != null) notesPage.setListening(listening && notesPref);
        syncNotesIndicator();
    }

    private void watchNotesPref(boolean on) {
        try {
            if (on) {
                if (notesPrefWatch == null) {
                    // kept until release(); a change while closed is read by the next open
                    notesPrefWatch = new ShoalUser.Watch(getContext(), main, () -> guarded(() -> {
                        if (listening) readNotesPref();
                    }), ShoalUser.NONE, new String[]{ShoalNotesPage.PREF_PAGE});
                }
                notesPrefWatch.bind();      // registers again only for another foreground user
                readNotesPref();
            } else if (notesPrefWatch != null) {
                notesPrefWatch.close();
                notesPrefWatch = null;
            }
        } catch (Throwable t) {
            Log.w(ShoalQs.TAG, "notes: page switch", t);
        }
    }

    private void syncNotesIndicator() {
        if (notesIndicator == null) return;
        notesIndicator.set(pager.pageCount(), pager.currentPage(), notesHost.onNotes());
    }

    /** The pager swiped (ShoalNotesHost.Listener): the ringer pill fades out with it, the page knows it shows. */
    private void onNotesFraction(float f) {
        guarded(() -> {
            if (header != null) header.setNotesFraction(f);
            syncPageControls();
            syncNotesIndicator();
            notesShowing(appliedE > 0f);
            syncCollapsible();
        });
    }

    private void notesShowing(boolean open) {
        if (notesPage != null) notesPage.setShowing(open && notesOn() && notesHost.onNotes());
    }

    /** The current tile page (the notes swipe starts only from the first). */
    int tilePage() {
        return pager.currentPage();
    }

    /** A down at (x, y) in {@code host}'s coordinates on the brightness block: its sideways drags never page. */
    boolean keepsHorizontalDrags(View host, float x, float y) {
        try {
            if (brightness.getVisibility() != VISIBLE) return false;
            int[] a = new int[2], b = new int[2];
            host.getLocationInWindow(a);
            brightness.getLocationInWindow(b);
            float wx = a[0] + x, wy = a[1] + y;
            return wx >= b[0] && wx < b[0] + brightness.getWidth() && wy >= b[1] && wy < b[1] + brightness.getHeight();
        } catch (Throwable t) {
            return false;
        }
    }

    /** "Unlock to read" came back: show the notes page. */
    void showNotesPage(boolean on) {
        if (notesOn()) notesHost.showNotes(on, true);
    }
    // == /NOTES ==========================================================================================================

    // --- brightness slider place (crDroid qs_show_brightness_slider / qs_brightness_slider_position) -----------------

    /** LineageSettings.Secure there (Settings.Secure here): 0 never, 1 when expanded (default), 2 always. */
    static final String SLIDER_SHOW = "qs_show_brightness_slider";
    /** 0 top (default), 1 bottom (QuickSettingsContent.kt:65-72). */
    static final String SLIDER_POSITION = "qs_brightness_slider_position";
    private ShoalUser.Watch sliderPlaceWatch;

    private void watchSliderPlace(boolean on) {
        try {
            if (on && sliderPlaceWatch == null) {
                // the accent switch (ShoalTheme.ACCENT_KEY) applies live too
                sliderPlaceWatch = new ShoalUser.Watch(getContext(), main, () -> {
                    guarded(this::placeSlider);
                    guarded(this::restyleAll);
                    guarded(this::syncEditButton);
                }, new String[]{SLIDER_SHOW, SLIDER_POSITION, ShoalTheme.ACCENT_KEY},
                        new String[]{ShoalEditor.SHOW_EDIT});
                sliderPlaceWatch.bind();
                placeSlider();
            } else if (!on && sliderPlaceWatch != null) {
                sliderPlaceWatch.close();
                sliderPlaceWatch = null;
            }
        } catch (Throwable t) {
            Log.w(ShoalQs.TAG, "slider place observer", t);
        }
    }

    /** qs_footer_show_edit applies live, too: the Edit cell is part of the page layout. */
    private void syncEditButton() {
        if (editorAvailable != ShoalEditor.available(getContext())) rebuildTiles();
    }

    /** After a user switch: the settings and their observers move to the new foreground user. */
    private void bindUser() {
        if (sliderPlaceWatch != null) {
            if (sliderPlaceWatch.bind()) {
                guarded(this::placeSlider);
                guarded(this::restyleAll);
            }
            if (!sliderPlaceWatch.bound()) retryTiles();
        }
        if (notesPrefWatch != null) {
            if (notesPrefWatch.bind()) guarded(this::readNotesPref);
            if (!notesPrefWatch.bound()) retryTiles();
        }
    }

    /**
     * QuickSettingsContent.kt:65-75: "never" hides the slider, the position puts it above the tiles (default) or below
     * them (after the page dots). "Always" also shows it in the collapsed shade in the reference; here it is the same
     * as "when expanded" (see the report: the collapsed shade's slider is not ported).
     */
    private void placeSlider() {
        int show = 1, pos = 0;
        try {
            show = ShoalUser.secureInt(getContext(), SLIDER_SHOW, 1);
            pos = ShoalUser.secureInt(getContext(), SLIDER_POSITION, 0);
        } catch (Throwable ignored) {
        }
        boolean visible = show != 0 && brightness.available();
        int vis = visible ? VISIBLE : GONE;
        if (brightness.getVisibility() != vis) brightness.setVisibility(vis);
        sliderAtBottom = pos == 1;
        int want = pos == 1 ? sheet.getChildCount() - 1 : 0;
        int at = sheet.indexOfChild(brightness);
        if (at >= 0 && at != want) {
            ViewGroup.LayoutParams lp = brightness.getLayoutParams();
            sheet.removeView(brightness);
            sheet.addView(brightness, pos == 1 ? sheet.getChildCount() : 0, lp);
        }
        applySliderMargins();       // visibility and place both decide the gap above the tiles
        syncFit();
        syncCollapsible();
    }

    /**
     * Pull-to-close. With Quick Settings fully open NotificationPanelViewController / QuickSettingsControllerImpl only
     * run their normal intercept logic while the adapter's isCollapsible is true (Samsung's tile grid sets it when it
     * cannot scroll), and a touch that goes down inside a collapsibleAreas rect takes the normal down path; with
     * isCollapsible false such a touch is taken away from the panel at once. So: while the sheet cannot scroll further
     * down (and no detail is open) the whole panel is a collapsible area and isCollapsible is true; otherwise the area
     * is removed and isCollapsible is false, and the scroll view keeps the drag.
     * The tiles themselves go in nonCollapsibleAreas (see syncTileAreas) so a tap on a tile is not swallowed by the
     * collapse drag. The brightness slider's rect goes in slidableAreas (see syncSliderArea).
     */
    private void syncCollapsible() {
        if (!started) return;
        followExpansion();                  // == FOLLOW ==
        if (getVisibility() != VISIBLE) {
            // Panel closed: own no areas so a touch elsewhere is never taken by a stale Shoal rect.
            if (areaSet) {
                adapter.collapsibleAreas.remove(AREA_KEY);
                areaSet = false;
            }
            clearTileAreas();
            clearSliderArea();
            clearPagerAreas();
            // == EDITOR ==
            clearEditorArea();
            // == /EDITOR ==
            if (boolOf(adapter._isCollapsible.getValue())) adapter._isCollapsible.setValue(Boolean.FALSE);
            return;
        }
        boolean detail = boolOf(adapter.detailVisible.getValue()) || boolOf(adapter.legacyDetailVisible.getValue());
        if (detail) {
            // Samsung's detail code owns isCollapsible while a detail is up
            if (areaSet) {
                adapter.collapsibleAreas.remove(AREA_KEY);
                areaSet = false;
            }
            clearTileAreas();
            clearSliderArea();
            clearPagerAreas();
            return;
        }
        // == EDITOR ==
        // (the flashlight popup holds the panel the same way: nothing under it scrolls, slides or collapses)
        View overlay = editor != null ? editor : popup != null ? popup : player;
        if (overlay != null) {
            syncEditorAreas(overlay);
            return;
        }
        clearEditorArea();
        // == /EDITOR ==
        // Samsung's own panel puts nothing of the tile grid in collapsibleAreas (only the landscape header) or
        // nonCollapsibleAreas (only the tile box expand button): with isCollapsible true a down on a tile goes through
        // TouchHandler's normal intercept, which leaves a tap to the view and takes a real drag for the collapse. A
        // collapsible rect over the tiles made TouchHandler take every down, so taps never reached the tiles.
        boolean want = !scroll.canScrollVertically(1);
        if (areaSet) {
            adapter.collapsibleAreas.remove(AREA_KEY);
            areaSet = false;
        }
        if (boolOf(adapter._isCollapsible.getValue()) != want) {
            adapter._isCollapsible.setValue(Boolean.valueOf(want));
            Log.d(ShoalQs.TAG, "collapsible=" + want);
        }
        clearTileAreas();
        syncSliderArea();
        syncPagerAreas();
    }

    // Compose rectangles are immutable. Check the actual map so a cleared or
    // replaced entry is restored even if the panel geometry hasn't moved.
    private void putSlidableArea(String key, int left, int top, int right, int bottom) {
        Object current = adapter.slidableAreas.get(key);
        if (current instanceof Rect) {
            Rect r = (Rect) current;
            if (r.left == left && r.top == top && r.right == right && r.bottom == bottom) return;
        }
        adapter.slidableAreas.put(key, new Rect(left, top, right, bottom));
    }

    private static String pagerAreaKey(int index) {
        switch (index) {
            case 0: return PAGER_AREA_PREFIX + "0";
            case 1: return PAGER_AREA_PREFIX + "1";
            case 2: return PAGER_AREA_PREFIX + "2";
            case 3: return PAGER_AREA_PREFIX + "3";
            default: return PAGER_AREA_PREFIX + index;
        }
    }

    /**
     * The slider's visible window rect (clipped by the scroll view, moved by the open animation's translation) in
     * slidableAreas, so a horizontal drag on it sets the brightness instead of sliding the split panel. Never in
     * collapsibleAreas: TouchHandler checks those first and would take every down.
     */
    private void syncSliderArea() {
        if (brightness.getVisibility() == VISIBLE && brightness.isAttachedToWindow() && brightness.getWidth() > 0
                && brightness.getGlobalVisibleRect(sliderRect) && !sliderRect.isEmpty()) {
            putSlidableArea(SLIDER_AREA_KEY, sliderRect.left, sliderRect.top, sliderRect.right, sliderRect.bottom);
            sliderAreaSet = true;
        } else {
            clearSliderArea();
        }
    }

    private void clearSliderArea() {
        if (!sliderAreaSet) return;
        adapter.slidableAreas.remove(SLIDER_AREA_KEY);
        sliderAreaSet = false;
    }

    /**
     * Page swipes: the pager's visible window rect in slidableAreas while there is more than one page, cut into
     * horizontal bands that are each strictly wider than tall (see PAGER_AREA_PREFIX), so a sideways drag on the tiles
     * turns the page and neither slides the split panel nor collapses the shade, while a vertical drag still collapses.
     * Never in collapsibleAreas (a collapsible rect over the tiles made TouchHandler take every down).
     */
    private void syncPagerAreas() {
        int put = 0;
        // == NOTES == with the notes page the whole page host swipes (pages or not)
        View swiped = notesOn() ? notesHost : pager;
        if ((pager.pageCount() > 1 || swiped != pager) && swiped.isAttachedToWindow() && swiped.getWidth() > 0
                && swiped.getGlobalVisibleRect(pagerRect) && !pagerRect.isEmpty()) {
            int w = pagerRect.width();
            int band = Math.max(1, (w - 1) / 2);                 // height < width, strictly
            for (int top = pagerRect.top; top < pagerRect.bottom; top += band) {
                int bottom = Math.min(top + band, pagerRect.bottom);
                putSlidableArea(pagerAreaKey(put), pagerRect.left, top, pagerRect.right, bottom);
                put++;
            }
        }
        for (int i = put; i < pagerAreaCount; i++) adapter.slidableAreas.remove(pagerAreaKey(i));
        pagerAreaCount = put;
    }

    private void clearPagerAreas() {
        for (int i = 0; i < pagerAreaCount; i++) adapter.slidableAreas.remove(pagerAreaKey(i));
        pagerAreaCount = 0;
    }

    /**
     * The tiles must stay tappable even while the whole panel is a collapsible area: Samsung's TouchHandler lets a down
     * inside a nonCollapsibleAreas rect take the normal path to the view (so the tile gets its click) and only starts a
     * collapse drag for a down that is collapsible and NOT non-collapsible. So every visible tile's window rect goes in
     * nonCollapsibleAreas; the gaps between and below the tiles stay collapsible and still pull the panel closed.
     */
    private void syncTileAreas() {
        ShoalGrid grid = (ShoalGrid) pager.getChildAt(pager.currentPage());
        int n = grid != null ? grid.getChildCount() : 0;
        getLocationInWindow(loc);
        float clipTop = loc[1] - getTranslationY();
        float clipBottom = clipTop + getHeight();
        int put = 0;
        for (int i = 0; i < n; i++) {
            View child = grid.getChildAt(i);
            int cw = child.getWidth(), ch = child.getHeight();
            if (cw <= 0 || ch <= 0) continue;
            child.getLocationInWindow(tileLoc);
            float ct = tileLoc[1] - getTranslationY();
            float cb = ct + ch;
            if (cb <= clipTop || ct >= clipBottom) continue;   // scrolled out of the panel
            adapter.nonCollapsibleAreas.put(TILE_AREA_PREFIX + put, new Rect(tileLoc[0], ct, tileLoc[0] + cw, cb));
            put++;
        }
        for (int i = put; i < tileAreaCount; i++) adapter.nonCollapsibleAreas.remove(TILE_AREA_PREFIX + i);
        tileAreaCount = put;
    }

    private void clearTileAreas() {
        for (int i = 0; i < tileAreaCount; i++) adapter.nonCollapsibleAreas.remove(TILE_AREA_PREFIX + i);
        tileAreaCount = 0;
    }

    // == EDITOR ==
    /** The tile editor shown over the panel (ShoalEditor), or null. */
    ShoalEditView editor;
    private static final String EDITOR_AREA_KEY = "ShoalEditor";
    private boolean editorAreaSet;
    private final android.graphics.Rect editorRect = new android.graphics.Rect();

    /**
     * Shows the editor over the sheet, edge to edge (IchthysOS edit mode replaces the panel's content). The sheet is
     * hidden so neither it nor its areas take touches.
     */
    void showEditor(ShoalEditView v) {
        if (editor != null) return;
        ShoalFlashlightPopup.close(this);
        ShoalMediaPlayer.close(this);
        finishEditFade();
        editor = v;
        addView(v, new LayoutParams(LayoutParams.MATCH_PARENT, LayoutParams.MATCH_PARENT));
        v.addOnLayoutChangeListener((x, l, t, r, b, ol, ot, or, ob) -> onMain(this::syncCollapsible));
        // ToEditMode.kt: the panel fades out over the first half of 500 ms, the editor in over the second; once it is
        // in, the panel under it is hidden (the editor has no opaque ground: it floats on the shade blur like the panel)
        fadeEdit(1f, () -> {
            if (editor != v) return;
            scroll.setVisibility(INVISIBLE);
            column.setVisibility(INVISIBLE);
        });
        syncCollapsible();
    }

    void hideEditor() {
        ShoalEditView v = editor;
        if (v == null) return;
        editor = null;
        editFadingOut = v;
        scroll.setVisibility(VISIBLE);
        column.setVisibility(VISIBLE);
        // the reverse: the editor out over the first half, the panel back in over the second
        fadeEdit(0f, () -> {
            if (editFadingOut != v) return;
            removeView(v);
            editFadingOut = null;
        });
        clearEditorArea();
        syncCollapsible();
    }

    /** The edit cross-fade (0 = the panel, 1 = the editor), QuickSettingsScene.kt:202-209 / ToEditMode.kt. */
    private float editT;
    private android.animation.ValueAnimator editFade;
    private ShoalEditView editFadingOut;
    static final long EDIT_FADE_MS = ShoalEditMotion.FADE_MS;

    private void fadeEdit(float to, Runnable end) {
        try {
            if (editFade != null) editFade.cancel();
            android.animation.ValueAnimator a = android.animation.ValueAnimator.ofFloat(editT, to);
            a.setDuration(Math.round(EDIT_FADE_MS * Math.abs(to - editT)));
            a.setInterpolator(null);            // linear: the scene transition's fractionRange halves
            a.addUpdateListener(x -> guarded(() -> {
                editT = (Float) x.getAnimatedValue();
                applyEditFade();
            }));
            a.addListener(new android.animation.AnimatorListenerAdapter() {
                private boolean cancelled;

                @Override
                public void onAnimationCancel(android.animation.Animator x) {
                    cancelled = true;
                }

                @Override
                public void onAnimationEnd(android.animation.Animator x) {
                    if (editFade == x) editFade = null;
                    if (!cancelled) guarded(end);
                }
            });
            editFade = a;
            a.start();
        } catch (Throwable t) {
            Log.w(ShoalQs.TAG, "editor fade", t);
            editT = to;
            applyEditFade();
            guarded(end);
        }
    }

    /** Screen off or a user switch must not leave the outgoing editor visible during its fade. */
    void clearEditTransition() {
        if (editFadingOut == null) return;
        finishEditFade();
        column.setAlpha(1f);
    }

    /** Ends a running cross-fade at once (release, a new editor). */
    private void finishEditFade() {
        if (editFade != null) {
            editFade.cancel();
            editFade = null;
        }
        if (editFadingOut != null) {
            removeView(editFadingOut);
            editFadingOut = null;
        }
        editT = editor != null ? 1f : 0f;
        if (editor == null) {
            scroll.setVisibility(VISIBLE);
            column.setVisibility(VISIBLE);
        }
        applyEditFade();
    }

    private void applyEditFade() {
        float panelAlpha = ShoalEditMotion.panelAlpha(editT), editorAlpha = ShoalEditMotion.editorAlpha(editT);
        // (only while editing or fading: the flashlight popup dims the column on its own otherwise)
        if (editT > 0f || editFade != null) column.setAlpha(panelAlpha);
        ShoalEditView v = editor != null ? editor : editFadingOut;
        if (v != null) v.setAlpha(contentAlphaNow() * editorAlpha);
    }

    /**
     * While editing nothing of the editor pulls the shade closed or slides the split panel (IchthysOS
     * ShoalEditScrollLock): isCollapsible stays false (the shade's intercept does not run with Quick Settings open),
     * none of the sheet's areas are kept, and the editor's window rect is in slidableAreas (PanelSlideEventHandler
     * leaves a gesture that goes down in a slidable rect alone).
     */
    private void syncEditorAreas(View v) {
        if (areaSet) {
            adapter.collapsibleAreas.remove(AREA_KEY);
            areaSet = false;
        }
        clearTileAreas();
        clearSliderArea();
        clearPagerAreas();
        if (boolOf(adapter._isCollapsible.getValue())) adapter._isCollapsible.setValue(Boolean.FALSE);
        if (v.isAttachedToWindow() && v.getWidth() > 0 && v.getGlobalVisibleRect(editorRect) && !editorRect.isEmpty()) {
            putSlidableArea(EDITOR_AREA_KEY, editorRect.left, editorRect.top, editorRect.right, editorRect.bottom);
            editorAreaSet = true;
        } else {
            clearEditorArea();
        }
    }

    private void clearEditorArea() {
        if (!editorAreaSet) return;
        adapter.slidableAreas.remove(EDITOR_AREA_KEY);
        editorAreaSet = false;
    }
    // == /EDITOR ==

    // --- media dock full player (ShoalMediaPlayer) ---------------------------------------------------------------------
    ShoalMediaPlayer player;

    /** Over the tiles and the strip, in the panel's tree (the shade stays as it is). */
    void showPlayer(ShoalMediaPlayer v) {
        if (player != null) return;
        ShoalFlashlightPopup.close(this);
        player = v;
        v.setAlpha(scroll.getAlpha());
        addView(v, new LayoutParams(LayoutParams.MATCH_PARENT, LayoutParams.MATCH_PARENT));
        v.addOnLayoutChangeListener((x, l, t, r, b, ol, ot, or, ob) -> onMain(this::syncCollapsible));
        syncCollapsible();
    }

    void hidePlayer() {
        ShoalMediaPlayer v = player;
        if (v == null) return;
        player = null;
        removeView(v);
        clearEditorArea();
        syncCollapsible();
    }

    /** The dock's horizontal inset in the panel (the player lines up with it). */
    int dockSidePx() {
        return px(CONTENT_SIDE);
    }

    /** From the panel's bottom to the dock's bottom (the player sits on the dock's line). */
    int playerBottomPx() {
        try {
            if (mediaDock.getVisibility() == VISIBLE && mediaDock.getHeight() > 0) {
                int[] a = new int[2], b = new int[2];
                mediaDock.getLocationInWindow(a);
                getLocationInWindow(b);
                return Math.max(0, b[1] + getHeight() - (a[1] + mediaDock.getHeight()));
            }
        } catch (Throwable ignored) {
        }
        return footerActions.getHeight();
    }

    // == FLASHLIGHT ==
    /** The flashlight strength popup shown over the panel (ShoalFlashlightPopup), or null. */
    ShoalFlashlightPopup popup;
    /** What stays of the panel behind the popup (One UI's detail popups sit on a dimmed, blurred panel). */
    private static final float POPUP_DIM = 0.35f;
    private static final float POPUP_BLUR = 14f;
    private static final long POPUP_FADE_MS = 150L;

    /**
     * Shows the popup over the whole panel, in the panel's view tree (no window: the shade stays as it is). The column
     * under it is dimmed and blurred and takes no touches (the popup is on top and clickable everywhere).
     */
    void showPopup(ShoalFlashlightPopup v) {
        if (popup != null) return;
        popup = v;
        v.setAlpha(scroll.getAlpha());
        addView(v, new LayoutParams(LayoutParams.MATCH_PARENT, LayoutParams.MATCH_PARENT));
        column.animate().cancel();
        column.animate().alpha(POPUP_DIM).setDuration(POPUP_FADE_MS).start();
        try {
            column.setRenderEffect(android.graphics.RenderEffect.createBlurEffect(
                    px(POPUP_BLUR), px(POPUP_BLUR), android.graphics.Shader.TileMode.CLAMP));
        } catch (Throwable t) {
            Log.w(ShoalQs.TAG, "flashlight: no blur behind the popup", t);
        }
        v.addOnLayoutChangeListener((x, l, t, r, b, ol, ot, or, ob) -> onMain(this::syncCollapsible));
        syncCollapsible();
    }

    void hidePopup() {
        ShoalFlashlightPopup v = popup;
        if (v == null) return;
        popup = null;
        removeView(v);
        column.animate().cancel();
        column.setAlpha(1f);
        try {
            column.setRenderEffect(null);
        } catch (Throwable t) {
            Log.w(ShoalQs.TAG, "flashlight: blur removal", t);
        }
        clearEditorArea();
        syncCollapsible();
    }

    /** The span of the panel a popup card may use: below the column's top inset, above the navigation bar inset. */
    int overlayTop() {
        return column.getTop();
    }

    int overlayBottom() {
        return column.getBottom() - column.getPaddingBottom();
    }
    // == /FLASHLIGHT ==
}
