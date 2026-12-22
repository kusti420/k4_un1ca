package com.android.systemui.samsung.quicksetting.shoal;

import android.content.Context;
import android.content.res.Configuration;
import android.graphics.Typeface;
import android.provider.Settings;
import android.util.Log;

/**
 * The Shoal panel's colours, one role per field, taken from the SAME sources as Samsung's own One UI 9 Quick Settings
 * (see /mnt/B1/OneUi9/scratch/shoal_port/ONEUI_COLORS.md for every file:line):
 *
 * - tiles: ResourceColorPickerImpl / BaseResourceColorPicker (qs_tile_round_background_on / _off / _dim, their
 *   _stroke, qs_tile_icon_on_dim_tint_color, qs_tile_icon_off_tint_color, qs_tile_label, qs_tile_sub_label);
 * - frosted containers: QuickSettingSceneViewModel.backgroundColor = ColoredBackgroundInteractor.backgroundColor (the
 *   wallpaper-tinted, legibility-adjusted fill; ShoalPanelView feeds the live value into {@link #liveContainer}) and
 *   qs_tile_container_bg_border_color;
 * - brightness: BidirectionalBarKt (tw_progress_color_control_activated, white 15 % track, black 6 % outline) and
 *   animated_brightness_sun_icon_color;
 * - header: qs_status_bar_clock_color (SecQuickStatusBarHeader), sec_qs_header_tint_color (SecQuickSettingHeaderKt);
 * - page dots, ripples, edit mode: sec_qs_page_indicator_tint_color(_unselected), sec_qs_ripple_background,
 *   sec_qs_tiles_ripple_background, qs_edit_content_text_color, qs_edit_content_sub_text_color,
 *   qs_edit_tile_available_label_color, qs_edit_tile_icon_available.
 *
 * Every one is read BY NAME from the SystemUI package with Context.getColor, exactly as Samsung's code reads them, so
 * night mode (values-night) and Galaxy Themes (RROs on SystemUI) reach the panel the way they reach Samsung's. A name
 * that is missing (customize.sh aborts the build on that, so only a later SystemUI could do it) falls back to what the
 * panel used before: the Material system_* role it was mapped to.
 *
 * There is no opaque ground any more: like Samsung's panel, the content floats on the shade's window blur, so
 * {@link #ink} is transparent and surfaces are the translucent container colour.
 */
final class ShoalTheme {
    /** ShoalQs.TAG (repeated so src/test compiles this class without the panel). */
    private static final String TAG = "ShoalQs";
    /** Settings.Secure THEME_CUSTOMIZATION_OVERLAY_PACKAGES (hidden constant) and its seed key (ShoalQsTheme.kt:137). */
    private static final String THEME_OVERLAYS = "theme_customization_overlay_packages";
    private static final String SYSTEM_PALETTE = "android.theme.customization.system_palette";
    /** ShoalQsTheme.kt:93 KoiAccent: when no accent can be resolved (Material fallback only). */
    static final int KOI_ACCENT = 0xFFFF6B3D;
    /** ShoalQsTheme.kt:134-136 / ShoalShade.java:60-62: the Shoal type families (absent on One UI, see face()). */
    private static final String FONT_MONO = "jetbrains-mono";
    private static final String FONT_TEXT = "instrument-sans";

    // --- Samsung's colour resources (SystemUI, by name) --------------------------------------------------------------
    static final int ON = 0, OFF = 1, DIM = 2, ON_STROKE = 3, OFF_STROKE = 4, ICON_ON = 5, ICON_OFF = 6, LABEL = 7,
            SUB_LABEL = 8, BASE_WHITE = 9, CONTAINER_RES = 10, CONTAINER_BORDER = 11,
            SLIDER_ON = 12, SUN = 13, CLOCK = 14, HEADER_TINT = 15, RIPPLE = 16, TILES_RIPPLE = 17,
            DOT_ON = 18, DOT_OFF = 19, EDIT_TEXT = 20, EDIT_SUB = 21, EDIT_LABEL = 22, EDIT_ICON = 23;
    /** Indexed by the constants above; customize.sh checks each one against res/values/public.xml. */
    static final String[] NAMES = {
            "qs_tile_round_background_on",              // ON          ResourceColorPickerImpl state 2
            "qs_tile_round_background_off",             // OFF         state 1
            "qs_tile_round_background_dim",             // DIM         state 0
            "qs_tile_round_background_on_stroke",       // ON_STROKE   BaseResourceColorPicker.activeStrokeColor
            "qs_tile_round_background_off_stroke",      // OFF_STROKE  .inactiveStrokeColor
            "qs_tile_icon_on_dim_tint_color",           // ICON_ON     getTileIconColor 2 (0 at half alpha)
            "qs_tile_icon_off_tint_color",              // ICON_OFF    getTileIconColor 1
            "qs_tile_label",                            // LABEL       .tileLabelMainColor
            "qs_tile_sub_label",                        // SUB_LABEL   .tileLabelSubColor
            "sec_qs_base_white_color",                  // BASE_WHITE  .baseWhiteColor
            "qs_tile_container_bg",                     // CONTAINER_RES  ColoredBackgroundRepository.getResourceColor
            "qs_tile_container_bg_border_color",        // CONTAINER_BORDER  tile box / wide tile / bar border
            "tw_progress_color_control_activated",      // SLIDER_ON   BidirectionalBar fill
            "animated_brightness_sun_icon_color",       // SUN         BrightBar icon
            "qs_status_bar_clock_color",                // CLOCK       SecQuickStatusBarHeader clock + date
            "sec_qs_header_tint_color",                 // HEADER_TINT SecQuickSettingHeader buttons
            "sec_qs_ripple_background",                 // RIPPLE      header buttons
            "sec_qs_tiles_ripple_background",           // TILES_RIPPLE
            "sec_qs_page_indicator_tint_color",         // DOT_ON
            "sec_qs_page_indicator_tint_color_unselected", // DOT_OFF
            "qs_edit_content_text_color",               // EDIT_TEXT
            "qs_edit_content_sub_text_color",           // EDIT_SUB
            "qs_edit_tile_available_label_color",       // EDIT_LABEL
            "qs_edit_tile_icon_available",              // EDIT_ICON
    };
    /** BidirectionalBarKt.smali:850-880: Color.White.copy(alpha = 0.15f) track, Color.Black.copy(alpha = 0.06f) outline. */
    static final int SLIDER_TRACK = 0x26FFFFFF;
    static final int SLIDER_OUTLINE = 0x0F000000;
    /** ColoredBackgroundRepository: the stock qs_tile_container_bg, and the alphas it applies. */
    static final int STOCK_CONTAINER = 0x3D000000;
    static final int CONTAINER_ALPHA_STOCK = 0x3D, CONTAINER_ALPHA_THEMED = 0x33;

    /** Samsung's colours as last read (index = the constants above). */
    final int[] qs = new int[NAMES.length];
    /** Which names were missing on the last load (then qs[] holds the Material fallback). */
    final boolean[] missing = new boolean[NAMES.length];
    private int[] ids;
    private String idsPackage;
    /**
     * Samsung's live container colour (ColoredBackgroundInteractor.backgroundColor), fed by ShoalPanelView; null when
     * that flow cannot be reached, then {@link #fallbackContainer} applies ColoredBackgroundRepository's resource rule.
     */
    Integer liveContainer;

    boolean night;

    /**
     * IchthysOS's accent (ShoalQsTheme.kt:185-235 rememberShoalAccent) on the accent roles: active tiles, page dots,
     * clock seconds, the ringer thumb, the edit ring, the brightness and dock accents, each contrast-guarded on the
     * panel ground as IchthysOS's shoalText / shoalGraphic / shoalOnFill (ShoalQsTheme.kt:248-259). The surfaces stay
     * One UI's (the frosted container). Settings.Secure {@link #ACCENT_KEY}, unset = on (IchthysOS); 0 = the One UI
     * active-tile colours everywhere (the port's earlier look).
     */
    static final String ACCENT_KEY = "k4_shoal_accent";
    boolean useAccent;
    /** Opaque RGB from SecPanelBackgroundBinder, zero while the normal window blur is in use. */
    int reducedShade;
    /** The theme seed (system_palette) else system_accent1_400; system_primary_container; system_secondary_container. */
    int seed, seedFill, seedTint;

    // --- the IchthysOS roles the views read, now on Samsung's sources ------------------------------------------------
    /** Transparent: the panel draws no ground, it floats on the shade blur like Samsung's. */
    int ink;
    /** The frosted container fill (live), and the surfaces that take it: card / raised / track. */
    int container, card, raised, track;
    /**
     * The notes composer's open card and what sits on it. IchthysNotesComposer.kt draws the open card on tokens.card =
     * ichthys_card (opaque) with tokens.text / muted / hairline on it; those tokens are IchthysOS's own theme ramp
     * (ShoalPalette.java DARK_ANCHORS / LIGHT_ANCHORS, the default NEUTRAL koi ramp), not One UI's, so they are taken
     * verbatim: dark #0C1013 card, light #FFFFFF card with dark text. One UI's labels are light in both modes and would
     * not read on the light card.
     */
    int notesCard, notesCardText, notesCardMuted, notesCardHairline;
    /** ShoalPalette.java:132-161 (IchthysOS frameworks/base services theming): card, hairline, muted, text rungs. */
    static final int ICHTHYS_CARD_DARK = 0xFF0C1013, ICHTHYS_HAIRLINE_DARK = 0xFF20282D,
            ICHTHYS_MUTED_DARK = 0xFF8B938F, ICHTHYS_TEXT_DARK = 0xFFF2F4F1;
    static final int ICHTHYS_CARD_LIGHT = 0xFFFFFFFF, ICHTHYS_HAIRLINE_LIGHT = 0xFFD5D9D6,
            ICHTHYS_MUTED_LIGHT = 0xFF5E6663, ICHTHYS_TEXT_LIGHT = 0xFF1B2226;
    /** qs_tile_container_bg_border_color: every container / surface hairline. */
    int hairline, containerBorder;
    /** The inactive circle fill. */
    int tile;
    /** The inactive page dot. */
    int outline;
    /** Primary text (qs_tile_label), body text, secondary text (qs_tile_sub_label). */
    int text, body, muted;
    /** "Accent" roles: on One UI that is the active-tile pair (light circle, dark glyph), never a palette colour. */
    int accent, onAccentToken, accentTint, accentFill, accentDim;
    int shoalAccent, onShoalAccent, shoalAccentGraphic, shoalAccentText;

    // --- tiles (ResourceColorPickerImpl) -------------------------------------------------------------------------
    int tileActiveFill, tileActiveContent, tileActiveLabel, tileActiveSub, tileActiveStroke;
    int tileUnavailableFill, tileUnavailableContent, tileUnavailableLabel, tileUnavailableSub, tileUnavailableStroke;
    int tileInactiveFill, tileInactiveContent, tileInactiveLabel, tileInactiveSub, tileInactiveStroke;
    /**
     * The collapsed row's own colours. It lies on Samsung's bare shade, whose luminance can be anything, so no fill alone
     * stands apart: where the fill comes within {@link #STEP} of the shade, its outline still has {@link #LINE}.
     */
    int rowActiveStroke, rowInactiveStroke, rowUnavailableStroke;
    /** Off is the brighter of the two: the panel's white recess would be the loudest tile on the shade by day. */
    int rowInactiveFill, rowUnavailableFill;
    /** sec_qs_tiles_ripple_background (tiles) / sec_qs_ripple_background (buttons). */
    int tileRipple, buttonRipple;

    // --- edit button -------------------------------------------------------------------------------------------------
    int editFill, editRing, editGlyph;
    int editCompactFill, editCompactRing;

    // --- pager dots --------------------------------------------------------------------------------------------------
    int dotActive, dotInactive;

    // --- footer buttons (Samsung's header buttons: sec_qs_header_tint_color glyph) --------------------------------------
    int footerFill, footerRing, footerGlyph;

    // --- brightness block (BidirectionalBar) -------------------------------------------------------------------------
    int brightnessGround, brightnessTrack, brightnessHairline, brightnessLabel, brightnessValue;
    int brightnessAccent, brightnessOnAccent, brightnessFill, brightnessBelowFloor;
    int brightnessAccentText, brightnessAccentDimmed, brightnessLabelDimmed, brightnessAccentGraphic;
    /** The off brightness pills (auto / night): an inactive circle's fill, glyph and stroke. */
    int brightnessPillOff, brightnessPillOffContent, brightnessPillOnStroke, brightnessPillOffStroke;

    // --- media dock (a frosted container like Samsung's media player) -------------------------------------------------
    int dockSurface, dockHairline, dockText, dockMuted, dockAccent, dockOnAccent, dockArtGround, dockAccentMark;

    // --- header ----------------------------------------------------------------------------------------------------
    int headerText, headerMuted, headerAccent, headerOnAccent, headerSeconds, ringerOutline, headerIcon;

    // --- tile editor (Samsung's edit-mode text colours) ---------------------------------------------------------------
    int editText, editMuted, editLabel, editTileIcon;

    /**
     * Re-reads everything (on start, on every configuration change: night mode, a Galaxy Theme / overlay change; and when
     * Samsung's container colour changes). Main thread.
     */
    void load(Context c) {
        night = (c.getResources().getConfiguration().uiMode & Configuration.UI_MODE_NIGHT_MASK)
                == Configuration.UI_MODE_NIGHT_YES;
        String pkg = c.getPackageName();
        if (ids == null || !pkg.equals(idsPackage)) {
            ids = new int[NAMES.length];
            for (int i = 0; i < NAMES.length; i++) ids[i] = c.getResources().getIdentifier(NAMES[i], "color", pkg);
            idsPackage = pkg;
        }
        int[] fallback = null;
        for (int i = 0; i < NAMES.length; i++) {
            int v = 0;
            boolean ok = false;
            if (ids[i] != 0) {
                try {
                    v = c.getColor(ids[i]);
                    ok = true;
                } catch (Throwable t) {
                    Log.w(TAG, "colour " + NAMES[i], t);
                }
            }
            if (!ok) {
                if (fallback == null) fallback = materialFallback(c);
                if (!missing[i]) Log.w(TAG, "SystemUI colour missing, Material fallback: " + NAMES[i]);
                v = fallback[i];
            }
            missing[i] = !ok;
            qs[i] = v;
        }
        try {
            useAccent = Settings.Secure.getInt(c.getContentResolver(), ACCENT_KEY, 1) != 0;
            seed = readAccent(c);
            seedFill = role(c, android.R.color.system_primary_container_dark, android.R.color.system_primary_container_light);
            seedTint = role(c, android.R.color.system_secondary_container_dark,
                    android.R.color.system_secondary_container_light);
        } catch (Throwable t) {
            Log.w(TAG, "accent", t);
            useAccent = false;
        }
        reducedShade = 0;
        if (useAccent) {
            try {
                if (Settings.System.getInt(c.getContentResolver(), "accessibility_reduce_transparency", 0) != 0) {
                    int id = c.getResources().getIdentifier("open_theme_qp_bg_color", "color", pkg);
                    if (id != 0) reducedShade = c.getColor(id) | 0xFF000000;
                }
            } catch (RuntimeException e) {
                Log.w(TAG, "reduced transparency panel color", e);
            }
        }
        derive();
    }

    /**
     * ColoredBackgroundRepository's rule without the wallpaper (used only while the live colour is unknown): the stock
     * resource as it is (Samsung would tint it with the wallpaper seed), a themed one legibility-adjusted at 0x33.
     */
    static int fallbackContainer(int res, boolean night) {
        if (res == STOCK_CONTAINER) return res;
        return ShoalColor.withAlphaByte(ShoalColor.scaleValue(res, night ? 1f / 3f : 0.5f), CONTAINER_ALPHA_THEMED);
    }

    /** Everything that follows from Samsung's colours; host-testable (no Context). */
    void derive() {
        ink = 0;
        container = liveContainer != null ? liveContainer : fallbackContainer(qs[CONTAINER_RES], night);
        card = raised = track = container;
        hairline = containerBorder = qs[CONTAINER_BORDER];
        tile = qs[OFF];
        outline = qs[DOT_OFF];
        text = body = qs[LABEL];
        muted = qs[SUB_LABEL];
        notesCard = night ? ICHTHYS_CARD_DARK : ICHTHYS_CARD_LIGHT;
        notesCardText = night ? ICHTHYS_TEXT_DARK : ICHTHYS_TEXT_LIGHT;
        notesCardMuted = night ? ICHTHYS_MUTED_DARK : ICHTHYS_MUTED_LIGHT;
        notesCardHairline = night ? ICHTHYS_HAIRLINE_DARK : ICHTHYS_HAIRLINE_LIGHT;

        accent = shoalAccent = shoalAccentGraphic = shoalAccentText = qs[ON];
        onAccentToken = onShoalAccent = qs[ICON_ON];
        accentFill = qs[SLIDER_ON];
        accentTint = accentDim = qs[OFF];

        // ResourceColorPickerImpl: circle fill / glyph by state; labels are white on One UI, but an IchthysOS big tile
        // fills the whole pill with the circle colour, so an active one carries its label in the glyph colour.
        tileActiveFill = qs[ON];
        tileActiveContent = qs[ICON_ON];
        tileActiveLabel = qs[ICON_ON];
        tileActiveSub = ShoalColor.withAlpha(qs[ICON_ON], 0.8f);
        tileActiveStroke = qs[ON_STROKE];
        tileInactiveFill = qs[OFF];
        tileInactiveContent = qs[ICON_OFF];
        tileInactiveLabel = qs[LABEL];
        tileInactiveSub = qs[SUB_LABEL];
        tileInactiveStroke = qs[OFF_STROKE];
        tileUnavailableFill = qs[DIM];
        tileUnavailableContent = ShoalColor.withAlpha(qs[ICON_ON], 0.5f);   // getTileIconColor(0): on_dim, alpha / 2
        tileUnavailableLabel = ShoalColor.withAlpha(qs[LABEL], 0.5f);
        tileUnavailableSub = ShoalColor.withAlpha(qs[SUB_LABEL], 0.5f);
        tileUnavailableStroke = 0;                                          // getTileIconStrokeColor(0): transparent
        tileRipple = qs[TILES_RIPPLE];
        buttonRipple = qs[RIPPLE];

        editFill = qs[OFF];
        editRing = qs[SUB_LABEL];
        editGlyph = qs[HEADER_TINT];
        editCompactFill = container;
        editCompactRing = containerBorder;

        dotActive = qs[DOT_ON];
        dotInactive = qs[DOT_OFF];

        footerFill = container;
        footerRing = containerBorder;
        footerGlyph = qs[HEADER_TINT];

        brightnessGround = 0;
        brightnessTrack = SLIDER_TRACK;
        brightnessHairline = SLIDER_OUTLINE;
        brightnessLabel = qs[LABEL];
        brightnessValue = qs[SUB_LABEL];
        brightnessAccent = qs[ON];
        brightnessOnAccent = qs[ICON_ON];
        brightnessFill = qs[SLIDER_ON];
        brightnessBelowFloor = ShoalColor.withAlpha(qs[SLIDER_ON], 0.5f);  // tw_progress_color_control_activated_start
        brightnessAccentText = qs[ON];
        brightnessAccentDimmed = ShoalColor.withAlpha(qs[ON], 0.5f);
        brightnessLabelDimmed = ShoalColor.withAlpha(qs[LABEL], 0.5f);
        brightnessAccentGraphic = qs[SUN];
        brightnessPillOff = qs[OFF];
        brightnessPillOffContent = qs[ICON_OFF];
        brightnessPillOnStroke = qs[ON_STROKE];
        brightnessPillOffStroke = qs[OFF_STROKE];

        dockSurface = container;
        dockHairline = containerBorder;
        dockText = qs[BASE_WHITE];
        dockMuted = qs[SUB_LABEL];
        dockAccent = qs[ON];
        dockOnAccent = qs[ICON_ON];
        dockArtGround = qs[OFF];
        dockAccentMark = qs[ICON_OFF];

        headerText = qs[CLOCK];
        headerMuted = qs[SUB_LABEL];      // ShadeHeader.kt:501-509: the date in the muted colour
        headerSeconds = qs[SUB_LABEL];
        headerAccent = qs[ON];
        headerOnAccent = qs[ICON_ON];
        headerIcon = qs[HEADER_TINT];
        ringerOutline = qs[OFF];

        editText = qs[EDIT_TEXT];
        editMuted = qs[EDIT_SUB];
        editLabel = qs[EDIT_LABEL];
        editTileIcon = qs[EDIT_ICON];
        followMode();
        if (useAccent) deriveAccent();
        rowInactiveFill = night ? tileInactiveFill : container;
        rowUnavailableFill = night ? tileUnavailableFill : tileInactiveFill;
        rowInactiveStroke = ShoalColor.readable(hairline, LINE * STEP, rowInactiveFill);
        rowUnavailableStroke = ShoalColor.readable(hairline, LINE * STEP, rowUnavailableFill);
        rowActiveStroke = ShoalColor.readable(tileActiveFill, LINE * STEP, tileActiveFill);
    }

    /**
     * The panel's surface ladder on IchthysOS's neutral ramp, per mode: ground (ichthys_card), box (containers, the
     * slider track, the editor's tray), tile (an off tile). The ground is translucent, so its luminance is a range
     * ({@link #groundLow} .. {@link #groundHigh}); box and tile are opaque and the tile lies outside that range by at
     * least {@link #STEP}, whatever is behind the shade. src/test ContrastTest sweeps it.
     */
    static final int BOX_DARK = 0xFF1A2125, BOX_LIGHT = 0xFFEDF0EE;
    static final int TILE_DARK = 0xFF333D42, TILE_LIGHT = 0xFFC9CFCC;
    /** Opacity of the panel ground over the shade blur. */
    static final float GROUND_ALPHA = 0.92f;
    /** Luminance steps: neighbouring surfaces, a container's hairline, an outline that alone marks a control. */
    static final double STEP = 1.3, LINE = 2.0, EDGE = 3.0;
    /** The ground over a black and over a white backdrop, and the outline that meets EDGE on every surface. */
    int groundLow, groundHigh, edge;

    /**
     * The surfaces and the text on them follow the system night flag (owner report 9.3.228: "light in dark mode and
     * dark in light mode"). Samsung's qs_tile_* colours are a dark-glass palette: white labels in BOTH modes, the off
     * circle #40000000 by day and #40FFFFFF by night, so on the shade blur the panel came out dark by day and light by
     * night. Ground, containers, circles, text, dots and ripples now come from IchthysOS's own day / night ramp (the
     * notes card already did); the active pill, the accent roles and the brightness fill keep their sources.
     */
    private void followMode() {
        int cardC = night ? ICHTHYS_CARD_DARK : ICHTHYS_CARD_LIGHT;
        int textC = night ? ICHTHYS_TEXT_DARK : ICHTHYS_TEXT_LIGHT;
        int mutedC = night ? ICHTHYS_MUTED_DARK : ICHTHYS_MUTED_LIGHT;
        int lineC = night ? ICHTHYS_HAIRLINE_DARK : ICHTHYS_HAIRLINE_LIGHT;
        int tileC = night ? TILE_DARK : TILE_LIGHT;
        int boxC = night ? BOX_DARK : BOX_LIGHT;
        ink = reducedShade != 0 ? cardC : ShoalColor.withAlpha(cardC, GROUND_ALPHA);
        groundLow = ShoalColor.over(ink, ShoalColor.BLACK);
        groundHigh = ShoalColor.over(ink, ShoalColor.WHITE);
        mutedC = ShoalColor.forText(mutedC, tileC, boxC, groundLow, groundHigh);
        edge = ShoalColor.readable(lineC, EDGE, groundLow, groundHigh, boxC);
        lineC = ShoalColor.readable(lineC, LINE, groundLow, groundHigh, boxC);
        container = card = raised = track = boxC;
        hairline = containerBorder = lineC;
        tile = tileC;
        outline = mutedC;
        text = body = textC;
        muted = mutedC;
        accentTint = accentDim = tileC;

        if (!useAccent) {
            // the One UI active pair, inverted per mode so the pill stands out from the light / dark circles
            tileActiveFill = accent = shoalAccent = shoalAccentGraphic = shoalAccentText = textC;
            tileActiveContent = tileActiveLabel = onAccentToken = onShoalAccent = cardC;
            tileActiveSub = ShoalColor.withAlpha(cardC, 0.8f);
            brightnessAccent = brightnessAccentText = headerAccent = dockAccent = textC;
            brightnessOnAccent = headerOnAccent = dockOnAccent = cardC;
            brightnessAccentDimmed = ShoalColor.withAlpha(textC, 0.5f);
            dotActive = textC;
            brightnessFill = accentFill = ShoalColor.readable(brightnessFill, LINE, boxC);       // white on white by day
            brightnessBelowFloor = ShoalColor.over(ShoalColor.withAlpha(brightnessFill, 0.5f), boxC);
        }
        tileInactiveFill = tileC;
        tileInactiveContent = tileInactiveLabel = textC;
        tileInactiveSub = mutedC;
        tileInactiveStroke = 0;
        // recessed into the ground with an outline, so the state is a shape and not only a shade. The fill stays opaque:
        // the collapsed row has no ground of its own under its tiles.
        tileUnavailableFill = cardC;
        tileUnavailableContent = tileUnavailableLabel = tileUnavailableSub = mutedC;
        tileUnavailableStroke = edge;
        tileRipple = ShoalColor.withAlpha(textC, 0.1f);
        buttonRipple = ShoalColor.withAlpha(textC, 0.2f);

        editFill = tileC;
        editRing = mutedC;
        editGlyph = textC;
        editCompactFill = container;
        editCompactRing = containerBorder;
        dotInactive = edge;
        footerFill = container;
        footerRing = containerBorder;
        footerGlyph = textC;

        brightnessTrack = boxC;
        brightnessHairline = edge;
        brightnessLabel = textC;
        brightnessValue = mutedC;
        brightnessLabelDimmed = ShoalColor.withAlpha(textC, 0.5f);
        brightnessPillOff = tileC;
        brightnessPillOffContent = textC;
        brightnessPillOffStroke = 0;

        dockSurface = container;
        dockHairline = containerBorder;
        dockText = textC;
        dockMuted = mutedC;
        dockArtGround = tileC;
        dockAccentMark = textC;

        headerText = headerIcon = textC;
        headerMuted = headerSeconds = mutedC;
        ringerOutline = edge;

        editText = editLabel = editTileIcon = textC;
        editMuted = mutedC;
    }

    /** The ground the accent is guarded on: the frosted container over the shade (opaque stand-in). */
    int accentGround() {
        return ShoalColor.over(container, night ? 0xFF000000 : 0xFFFFFFFF);
    }

    /** IchthysOS's accent roles over the One UI mapping (see {@link #useAccent}); host-tested (no Context). */
    void deriveAccent() {
        int ground = accentGround();
        int low = groundLow, high = groundHigh;
        // The user's accent as it is, unless it is nearly the panel's own colour (a black seed by night, a white one by
        // day): then "on" would look like the recessed "unavailable", so its tone moves and its hue stays.
        int a = seed | 0xFF000000;
        if (Math.min(ShoalContrast.contrast(a, low), ShoalContrast.contrast(a, high)) < LINE) {
            a = ShoalContrast.forGraphic(a, low, high);
        }
        int onA = ShoalContrast.onFill(a);
        int text = ShoalContrast.forText(a, ground, low, high), graphic = ShoalContrast.forGraphic(a, ground, low, high);
        accent = shoalAccent = a;
        onAccentToken = onShoalAccent = onA;
        shoalAccentGraphic = graphic;
        shoalAccentText = text;
        accentTint = accentDim = seedTint;
        // IG/ShoalTileGrid.kt:402: STATE_ACTIVE -> (accent, shoalOnFill(accent)); the user's accent is kept as it is
        tileActiveFill = a;
        tileActiveContent = tileActiveLabel = onA;
        tileActiveSub = ShoalColor.withAlpha(onA, 0.8f);
        // an accent still close to the panel or to an off tile gets a ring in its own hue, not another fill
        boolean melts = Math.min(ShoalContrast.contrast(a, low), ShoalContrast.contrast(a, high)) < EDGE
                || ShoalContrast.contrast(a, tile) < LINE;
        tileActiveStroke = melts ? ShoalContrast.forGraphic(a, low, high) : 0;
        // EditModeButton.kt:169-235: accent at 14 %, a dashed accent ring, an accent glyph
        editFill = ShoalColor.withAlpha(a, 0.14f);
        editRing = graphic;
        editGlyph = graphic;
        dotActive = a;
        brightnessAccent = a;
        brightnessOnAccent = onA;
        brightnessFill = accentFill = sliderFill(a, seedFill, brightnessTrack);
        brightnessBelowFloor = ShoalContrast.readable(seedTint, STEP, brightnessTrack);
        brightnessAccentText = text;
        // the sun and the floor bar sit on the fill, on the region below the floor, or on the bare track
        brightnessAccentGraphic = ShoalContrast.forGraphic(a, brightnessFill, brightnessBelowFloor, brightnessTrack);
        brightnessAccentDimmed = ShoalContrast.dimmed(text, ground);
        dockAccent = a;
        dockOnAccent = onA;
        dockArtGround = seedFill;
        dockAccentMark = graphic;
        headerAccent = a;
        headerOnAccent = onA;
        headerSeconds = text;           // IchthysHeaderClock.kt:147-152: accent seconds, guarded on the ink
        // the seconds, the outlined pills and the edit cell float on the panel's ground, not on a container
        int worst = ShoalContrast.contrast(text, low) < ShoalContrast.contrast(text, high) ? low : high;
        brightnessAccentDimmed = ShoalContrast.dimmed(text, worst);
        // the same glyph is used on the tinted grid circle and on the compact button
        editRing = editGlyph = ShoalContrast.forGraphic(a, ShoalColor.over(editFill, low),
                ShoalColor.over(editFill, high), editCompactFill);
    }

    /** Material's accent container where it shows on the track, else the palest mix of the accent that does. */
    private static int sliderFill(int accent, int fill, int track) {
        if (ShoalContrast.contrast(fill, track) >= LINE) return fill;
        for (float toTrack = 0.8f; toTrack > 0f; toTrack -= 0.1f) {
            int c = ShoalContrast.blendARGB(accent, track, toTrack);
            if (ShoalContrast.contrast(c, track) >= LINE) return c;
        }
        return ShoalContrast.readable(accent, LINE, track);
    }

    // --- the old Material source, only for a missing name ------------------------------------------------------------

    /** What each name used to be before the panel followed One UI (the ichthys_* aliases of the Material roles). */
    private int[] materialFallback(Context c) {
        int surfaceHighest = role(c, android.R.color.system_surface_container_highest_dark,
                android.R.color.system_surface_container_highest_light);
        int onSurface = role(c, android.R.color.system_on_surface_dark, android.R.color.system_on_surface_light);
        int onSurfaceVariant = role(c, android.R.color.system_on_surface_variant_dark,
                android.R.color.system_on_surface_variant_light);
        int card = role(c, android.R.color.system_surface_container_low_dark,
                android.R.color.system_surface_container_low_light);
        int hairline = role(c, android.R.color.system_outline_variant_dark, android.R.color.system_outline_variant_light);
        int outline = role(c, android.R.color.system_outline_dark, android.R.color.system_outline_light);
        int primary = role(c, android.R.color.system_primary_dark, android.R.color.system_primary_light);
        int primaryContainer = role(c, android.R.color.system_primary_container_dark,
                android.R.color.system_primary_container_light);
        int seed = readAccent(c);
        int[] f = new int[NAMES.length];
        f[ON] = seed;
        f[OFF] = surfaceHighest;
        f[DIM] = ShoalColor.withAlpha(surfaceHighest, 0.55f);
        f[ON_STROKE] = 0;
        f[OFF_STROKE] = 0;
        f[ICON_ON] = ShoalContrast.onFill(seed);
        f[ICON_OFF] = onSurface;
        f[LABEL] = onSurface;
        f[SUB_LABEL] = onSurfaceVariant;
        f[BASE_WHITE] = onSurface;
        f[CONTAINER_RES] = card;
        f[CONTAINER_BORDER] = hairline;
        f[SLIDER_ON] = primaryContainer;
        f[SUN] = primary;
        f[CLOCK] = onSurface;
        f[HEADER_TINT] = onSurface;
        f[RIPPLE] = ShoalColor.withAlpha(onSurface | 0xFF000000, 0.12f);
        f[TILES_RIPPLE] = f[RIPPLE];
        f[DOT_ON] = seed;
        f[DOT_OFF] = outline;
        f[EDIT_TEXT] = onSurface;
        f[EDIT_SUB] = onSurfaceVariant;
        f[EDIT_LABEL] = onSurface;
        f[EDIT_ICON] = onSurface;
        return f;
    }

    private int role(Context c, int dark, int light) {
        return c.getColor(night ? dark : light);
    }

    /**
     * ShoalQsTheme.kt:207-237 readAccent (Material fallback only): the theme seed (system_palette in
     * theme_customization_overlay_packages) as it is, else system_accent1_400, else Koi.
     */
    static int readAccent(Context c) {
        try {
            String json = Settings.Secure.getString(c.getContentResolver(), THEME_OVERLAYS);
            if (json != null && !json.isEmpty()) {
                Integer seed = ShoalColor.parseHex(new org.json.JSONObject(json).optString(SYSTEM_PALETTE, ""));
                if (seed != null) return seed;
            }
        } catch (Throwable t) {
            Log.w(TAG, "theme seed", t);
        }
        try {
            return c.getColor(android.R.color.system_accent1_400);
        } catch (Throwable t) {
            return KOI_ACCENT;
        }
    }

    // --- type -------------------------------------------------------------------------------------------------------

    /**
     * ShoalShade.java:206-209 face(): the named family at a weight. The Shoal families (JetBrains Mono, Instrument Sans)
     * are not fonts of One UI; Typeface.create then answers the default face, which for the mono roles would lose
     * the tabular digits the header and the brightness value are designed around, so an unknown mono family falls
     * back to the system "monospace" family (the default face for the text roles, as IchthysOS itself does).
     */
    static Typeface mono(int weight) {
        return face(FONT_MONO, "monospace", weight);
    }

    static Typeface text(int weight) {
        return face(FONT_TEXT, null, weight);
    }

    private static Typeface face(String family, String fallback, int weight) {
        Typeface base = Typeface.create(family, Typeface.NORMAL);
        if ((base == null || base.equals(Typeface.DEFAULT)) && fallback != null) base = Typeface.create(fallback, Typeface.NORMAL);
        return Typeface.create(base != null ? base : Typeface.DEFAULT, weight, false);
    }
}
