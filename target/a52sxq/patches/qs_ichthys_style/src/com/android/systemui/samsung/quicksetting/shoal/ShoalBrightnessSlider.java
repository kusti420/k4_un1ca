package com.android.systemui.samsung.quicksetting.shoal;

import android.content.BroadcastReceiver;
import android.content.ContentResolver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.database.ContentObserver;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.drawable.Drawable;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import android.os.UserManager;
import android.provider.Settings;
import android.util.Log;
import android.util.TypedValue;
import android.view.Display;
import android.view.MotionEvent;
import android.view.VelocityTracker;
import android.view.View;
import android.view.ViewConfiguration;
import android.view.ViewParent;
import android.view.accessibility.AccessibilityNodeInfo;
import android.widget.FrameLayout;

import com.android.systemui.animation.LaunchableView;
import com.android.systemui.plugins.ActivityStarter;
import com.android.systemui.plugins.qs.QSTile;

import java.util.Collections;

/**
 * The Shoal brightness block (IchthysOS ShoalBrightnessSlider.kt + BrightnessSlider.kt as plain Views), :200-472:
 * <ul>
 * <li>a label row: "Brightness", the value in the mono face, then the glyph pills: Night Light (One UI's Eye comfort
 * shield: tap toggles the master, "Scheduled" while scheduled, long press its dialog), the auto-brightness floor
 * ("NN%" while on, usable only in auto mode) and auto brightness; the floor and auto pills follow crDroid's
 * qs_show_auto_brightness (Settings.Secure, unset = on);</li>
 * <li>a 56 dp track (card surface + hairline; corners by crDroid's qs_brightness_slider_shape) filled with the accent
 * fill to the current level, the part below the floor in the dimmer tint with the 4 dp floor bar inside, and an
 * accent sun at its start.</li>
 * </ul>
 * The level is IchthysOS's gamma-space position (ShoalBrightnessMath), so the % and the fill read as IchthysOS shows
 * them. A horizontal drag or a tap on the track sets the brightness through {@link ShoalBrightnessController}; one
 * that starts within 32 dp of the floor bar moves the floor instead (written once, at the end: Settings.System
 * auto_brightness_min_floor, linear, which the services.jar patch of this module enforces). While the floor shows the
 * value never goes below it. While dragging: the slider haptics (ShoalSliderHaptics) and the brightness mirror (the
 * rest of the panel fades out, ShoalPanelView.setBrightnessMirror). A vertical drag is left to the scroll view /
 * Samsung's shade. Touches are ignored while the panel's content is below half alpha (QuickSettingsContent.kt:76-100).
 */
final class ShoalBrightnessSlider extends FrameLayout implements ShoalBrightnessController.Listener {
    /** ShoalBrightnessSlider.kt:585 TrackHeight. */
    static final float HEIGHT = 56f;
    /** ShoalBrightnessSlider.kt:739 the 28 dp pills: the label row's height. */
    static final float ROW_HEIGHT = 28f;
    /** ShoalBrightnessSlider.kt:586 LabelRowGap (Column spacedBy). */
    static final float ROW_GAP = 10f;
    /** The whole block: label row, gap, track. */
    static final float BLOCK_HEIGHT = ROW_HEIGHT + ROW_GAP + HEIGHT;
    /** ShoalBrightnessSlider.kt:205 the row's horizontal padding. */
    private static final float ROW_PAD = 4f;
    /** ShoalBrightnessSlider.kt:213-214, 218, 224: label 13 sp Medium, 8 dp, value 12.5 sp mono. */
    private static final float LABEL_SP = 13f;
    private static final float LABEL_GAP = 8f;
    private static final float VALUE_SP = 12.5f;
    /** ShoalBrightnessSlider.kt:262/283 between the pills. */
    private static final float PILL_GAP = 6f;
    private static final float SUN_START = 18f;
    private static final float SUN_SIZE = 18f;
    /** ShoalBrightnessSlider.kt:592-593 MarkerInset 7, MarkerWidth 4. */
    private static final float MARKER_INSET = 7f, MARKER_WIDTH = 4f;
    private static final float A11Y_STEP = 0.1f;
    /** BrightnessSliderViewModel.kt:105-110: one "unable to adjust" toast at a time (Toast.LENGTH_SHORT). */
    private static final long TOAST_MS = 2000L;
    /** Samsung's Eye comfort shield tile (SPolicyModule ProvideBlueLightFilterTileConfigFactory "BlueLightFilter"). */
    static final String NIGHT_TILE = "BlueLightFilter";
    /** IchthysOS / crDroid keys (Settings.System, except the Secure ones noted). */
    static final String FLOOR = "auto_brightness_min_floor", FLOOR_ENABLED = "auto_brightness_min_floor_enabled";
    static final String SHOW_AUTO = "qs_show_auto_brightness";        // Secure (LineageSettings.Secure there)
    static final String SHAPE = "qs_brightness_slider_shape";

    private final ShoalPanelView panel;
    private final ShoalBrightnessController controller;
    private final ShoalSliderHaptics haptics;
    private final float density;
    private final int touchSlop;
    private final Handler main = new Handler(Looper.getMainLooper());
    private final Paint trackPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint fillPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint belowPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint markerPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint sunPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint hairlinePaint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint labelPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint valuePaint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint.FontMetrics rowMetrics = new Paint.FontMetrics();
    private int lastLabelPercent = -1;
    private String labelPercentText;
    private float rowSpace;
    private final float[] fillBounds = new float[2];
    private final float[] sunRays = new float[32];
    private float rayX, rayY, raySize = -1f;
    private final Path trackPath = new Path();
    private final Path fillRect = new Path();
    private final Path fillPath = new Path();
    private final RectF rect = new RectF();
    private CharSequence label, title, autoLabel;
    private java.util.Locale labelLocale;
    private final Pill night, floorPill, auto;

    /** The slider level, 0..1 in gamma space. */
    private float level;
    /** The floor's level (gamma space), and whether it is on. */
    private float floorLevel;
    private boolean floorEnabled;
    private boolean known;          // a first BrightnessInfo has arrived
    private boolean overridden;     // an app window holds the brightness (toast, no change)
    private boolean dragging, draggingFloor, floorPreview;
    private float floorDragBaseline; // display level before this gesture takes temporary control
    private boolean gaveUp;         // this gesture went vertical: neither drag nor tap
    private boolean inRow;          // this gesture went down on the label row (beside the pills)
    private float downX, downY;
    private boolean autoMode;
    private boolean showAuto = true;
    private int shape = ShoalBrightnessMath.SHAPE_DEFAULT;
    private boolean restrictedNow;
    private boolean listening;
    private QSTile nightTile;
    private int nightMode = ShoalSteps.MODE_OFF;
    private boolean nightTinted;
    private ContentObserver observer;
    private ShoalDialogs.DialogUser user;
    private BroadcastReceiver userReceiver;
    private VelocityTracker velocity;
    private long lastToast;
    /** The label row's alpha (the brightness mirror leaves the track alone). */
    private float rowAlpha = 1f;

    ShoalBrightnessSlider(Context context, ShoalPanelView panel) {
        super(context);
        this.panel = panel;
        density = context.getResources().getDisplayMetrics().density;
        touchSlop = ViewConfiguration.get(context).getScaledTouchSlop();
        int display = Display.DEFAULT_DISPLAY;
        try {
            Display d = context.getDisplay();
            if (d != null) display = d.getDisplayId();
        } catch (Throwable ignored) {
            // not a visual context: the default display, as Samsung's repository on the phone
        }
        controller = new ShoalBrightnessController(context, display);
        controller.setListener(this);
        haptics = new ShoalSliderHaptics(this);
        sunPaint.setStrokeCap(Paint.Cap.ROUND);
        labelPaint.setTypeface(ShoalTheme.text(500));
        valuePaint.setTypeface(ShoalTheme.mono(400));
        setWillNotDraw(false);
        setClipChildren(false);
        // ShoalBrightnessSlider.kt:231-304: Night Light (outlined), the floor (outlined, "NN%"), auto (accent-filled)
        night = new Pill(context, Pill.NIGHT, false);
        night.setOnClickListener(v -> onNight(false));
        night.setOnLongClickListener(v -> onNight(true));
        night.setVisibility(GONE);
        floorPill = new Pill(context, Pill.FLOOR, false);
        floorPill.setOnClickListener(v -> toggleFloor());
        auto = new Pill(context, Pill.AUTO, true);
        auto.setOnClickListener(v -> toggleAuto());
        addView(night, new LayoutParams(LayoutParams.WRAP_CONTENT, LayoutParams.WRAP_CONTENT));
        addView(floorPill, new LayoutParams(LayoutParams.WRAP_CONTENT, LayoutParams.WRAP_CONTENT));
        addView(auto, new LayoutParams(LayoutParams.WRAP_CONTENT, LayoutParams.WRAP_CONTENT));
        setFocusable(true);
        setClickable(false);
        setVisibility(controller.available ? VISIBLE : GONE);
        restyle();
    }

    // The panel survives configuration changes. Refresh the stock names and the spoken state together.
    private void refreshLabels() {
        java.util.Locale locale = java.util.Locale.getDefault();
        if (locale.equals(labelLocale)) return;
        boolean changed = labelLocale != null;
        labelLocale = locale;
        Context context = getContext();
        label = string(context, "accessibility_brightness", ShoalBrightnessLabels.text("Display brightness"));
        title = string(context, "quick_settings_brightness_dialog_title", ShoalBrightnessLabels.text("Brightness"));
        // One UI's own name for auto brightness (IchthysOS ichthys_accessibility_auto_brightness_on/off are not here)
        autoLabel = string(context, "sec_brightness_auto_brightness_title", ShoalBrightnessLabels.text("Adaptive brightness"));
        setContentDescription(label);
        if (changed) applyNight();
    }

    private static CharSequence string(Context c, String name, String fallback) {
        try {
            int id = c.getResources().getIdentifier(name, "string", c.getPackageName());
            if (id != 0) return c.getResources().getString(id);
        } catch (Throwable ignored) {
            // the fallback
        }
        return fallback;
    }

    boolean available() {
        return controller.available;
    }

    private float dp(float v) {
        return v * density;
    }

    private float sp(float v) {
        return TypedValue.applyDimension(TypedValue.COMPLEX_UNIT_SP, v, getResources().getDisplayMetrics());
    }

    private float trackTop() {
        return Math.round(dp(ROW_HEIGHT + ROW_GAP));
    }

    private boolean showFloor() {
        return ShoalBrightnessMath.showFloor(floorEnabled, autoMode) && showAuto;
    }

    /** The brightness mirror (ShoalPanelView): the label row and pills fade with the rest of the panel. */
    void setRowAlpha(float a) {
        if (a == rowAlpha) return;
        rowAlpha = a;
        night.setAlpha(a);
        floorPill.setAlpha(a);
        auto.setAlpha(a);
        invalidate();
    }

    // --- lifecycle (main thread, from ShoalPanelView) ---------------------------------------------------------------

    /** Panel open (expansion > 0): read the brightness, the modes and Night Light now and follow them. */
    void setListening(boolean on) {
        if (!on) finishDrag();
        else controller.setListener(this);      // again after a release (panel detached and attached again)
        controller.setListening(on);
        if (listening == on) return;
        listening = on;
        if (on) {
            watch(true);
        } else {
            watch(false);
            bindNight(null);
        }
    }

    void release() {
        finishDrag();
        controller.release();
        listening = false;
        watch(false);
        bindNight(null);
    }

    /** A drag must never end on a temporary brightness: commit what it last set. */
    private void finishDrag() {
        if (draggingFloor) {
            draggingFloor = false;
            try {
                writeFloor();
            } finally {
                if (floorPreview) {
                    floorPreview = false;
                    controller.clearTemporary();
                }
            }
        }
        if (dragging) {
            dragging = false;
            if (sameUser()) controller.commit(level, user, autoMode);
            else controller.clearTemporary();
        }
        gaveUp = true;          // a finger still down after this must not start another drag
        panel.setBrightnessMirror(false);
        if (velocity != null) {
            velocity.recycle();
            velocity = null;
        }
    }

    /** ShoalBrightnessController.Listener, main thread. A drag in progress keeps its own value. */
    @Override
    public void onBrightness(float l, boolean overriddenByWindow) {
        known = true;
        overridden = overriddenByWindow;
        if (!dragging && l != level) {
            level = l;
            updateState();
        }
        readFloor();            // the display bounds may have changed: the floor's level follows them
        invalidate();
    }

    // --- settings: auto mode, the floor, the pill and shape switches, Eye comfort ---------------------------------

    private boolean sameUser() {
        return user != null && user.active();
    }

    private void watch(boolean on) {
        if (on) {
            userReceiver = new BroadcastReceiver() {
                @Override
                public void onReceive(Context c, Intent i) {
                    if (listening && userReceiver == this) rebindUser();
                }
            };
            try {
                getContext().registerReceiver(userReceiver, new IntentFilter("android.intent.action.USER_SWITCHED"),
                        Context.RECEIVER_NOT_EXPORTED);
            } catch (Throwable t) {
                userReceiver = null;
                Log.w(ShoalQs.TAG, "brightness: user receiver", t);
            }
            rebindUser();
        } else {
            stopObserving();
            try {
                if (userReceiver != null) getContext().unregisterReceiver(userReceiver);
            } catch (Throwable t) {
                Log.w(ShoalQs.TAG, "brightness: user receiver off", t);
            }
            userReceiver = null;
        }
    }

    private void stopObserving() {
        if (user != null) {
            // A posted click belongs to the account that pressed the pill.
            for (Pill pill : new Pill[]{auto, floorPill, night}) {
                pill.cancelPendingInputEvents();
                pill.setPressed(false);
            }
        }
        try {
            if (observer != null) user.context.getContentResolver().unregisterContentObserver(observer);
        } catch (Throwable t) {
            Log.w(ShoalQs.TAG, "brightness: observer off", t);
        }
        observer = null;
        user = null;
    }

    /** Settings and observers must follow the foreground account, even while the panel stays open. */
    private void rebindUser() {
        if (user != null) {
            // Do not finish the old user's gesture by committing to the new display session.
            if (dragging || floorPreview) controller.clearTemporary();
            dragging = draggingFloor = floorPreview = false;
            finishDrag();
        }
        // While collapsed we miss user switches and window overrides. Require a fresh
        // display snapshot even when stopObserving() already cleared the previous user.
        known = false;
        controller.refreshForUser();
        stopObserving();
        user = ShoalDialogs.DialogUser.capture(getContext());
        autoMode = showAuto = floorEnabled = nightTinted = false;
        nightMode = ShoalSteps.MODE_OFF;
        floorLevel = 0f;
        restrictedNow = true;
        if (!sameUser()) {
            user = null;
            bindNight(null);
            updatePills();
            invalidate();
            return;
        }
        restricted();
        try {
            ContentResolver cr = user.context.getContentResolver();
            observer = new ContentObserver(main) {
                @Override
                public void onChange(boolean selfChange) {
                    if (observer == this && sameUser()) readSettings();
                }
            };
            cr.registerContentObserver(Settings.System.getUriFor(Settings.System.SCREEN_BRIGHTNESS_MODE), false,
                    observer);
            cr.registerContentObserver(Settings.System.getUriFor(FLOOR), false, observer);
            cr.registerContentObserver(Settings.System.getUriFor(FLOOR_ENABLED), false, observer);
            cr.registerContentObserver(Settings.System.getUriFor(SHAPE), false, observer);
            cr.registerContentObserver(Settings.Secure.getUriFor(SHOW_AUTO), false, observer);
            cr.registerContentObserver(Settings.System.getUriFor(ShoalColorDialogs.EC_ON), false, observer);
            cr.registerContentObserver(Settings.System.getUriFor(ShoalColorDialogs.EC_SCHEDULED), false, observer);
            cr.registerContentObserver(Settings.System.getUriFor(ShoalColorDialogs.EC_TYPE), false, observer);
        } catch (Throwable t) {
            Log.w(ShoalQs.TAG, "brightness: settings observer", t);
        }
        readSettings();
        bindNight(panel.findTile(NIGHT_TILE));
    }

    private void readSettings() {
        ContentResolver cr = user.context.getContentResolver();
        try {
            autoMode = automatic(cr);
            showAuto = Settings.Secure.getInt(cr, SHOW_AUTO, 1) != 0;
            int sh = Settings.System.getInt(cr, SHAPE, ShoalBrightnessMath.SHAPE_DEFAULT);
            if (sh != shape) {
                shape = sh;
                rebuildTrack();
            }
            nightMode = ShoalColorDialogs.eyeComfortMode(cr);
            nightTinted = ShoalColorDialogs.eyeComfortOn(cr);
        } catch (Throwable t) {
            Log.w(ShoalQs.TAG, "brightness: settings", t);
        }
        readFloor();
        applyNight();
        updatePills();
        requestLayout();
        invalidate();
    }

    private void readFloor() {
        if (draggingFloor || user == null) return;
        try {
            ContentResolver cr = user.context.getContentResolver();
            floorEnabled = Settings.System.getInt(cr, FLOOR_ENABLED, 0) != 0;
            float linear = Settings.System.getFloat(cr, FLOOR, 0f);
            float l = controller.levelOf(linear);
            if (l == l) floorLevel = l;
        } catch (Throwable t) {
            Log.w(ShoalQs.TAG, "brightness: floor", t);
        }
        updatePills();
    }

    /** onFloorFinished (BrightnessSlider.kt:686-699): written once, at the end of the drag, linear. */
    private void writeFloor() {
        try {
            if (!sameUser()) return;
            // A collapse still finishes an active drag. A policy or mode change can revoke the floor mid-drag.
            ContentResolver cr = user.context.getContentResolver();
            if (restricted() || !automatic(cr) || Settings.System.getInt(cr, FLOOR_ENABLED, 0) == 0) return;
            float linear = controller.linearOf(floorLevel);
            if (!Float.isNaN(linear) && !Settings.System.putFloat(cr, FLOOR, linear)) {
                Log.w(ShoalQs.TAG, "brightness: floor write rejected");
            }
        } catch (Throwable t) {
            Log.e(ShoalQs.TAG, "brightness: floor write", t);
        } finally {
            refreshModes();
        }
    }

    private static boolean automatic(ContentResolver cr) {
        return Settings.System.getInt(cr, Settings.System.SCREEN_BRIGHTNESS_MODE,
                Settings.System.SCREEN_BRIGHTNESS_MODE_MANUAL) == Settings.System.SCREEN_BRIGHTNESS_MODE_AUTOMATIC;
    }

    // Child clicks and accessibility actions need the same transition gate as a tap on the track.
    private boolean acceptsInput() {
        return listening && controller.available && panel.contentAlphaNow() >= 0.5f && sameUser();
    }

    private boolean canToggle() {
        return acceptsInput() && rowAlpha >= 0.5f && showAuto && !restricted();
    }

    // A provider can reject a write without throwing or notifying observers. Only speak the stored mode.
    private void refreshModes() {
        if (!sameUser()) return;
        try {
            autoMode = automatic(user.context.getContentResolver());
        } catch (Throwable t) {
            Log.w(ShoalQs.TAG, "brightness: auto read", t);
        }
        readFloor();
        if (draggingFloor) updatePills();
        invalidate();
    }

    private void toggleAuto() {
        if (!canToggle()) return;
        try {
            if (!Settings.System.putInt(user.context.getContentResolver(), Settings.System.SCREEN_BRIGHTNESS_MODE,
                    autoMode ? Settings.System.SCREEN_BRIGHTNESS_MODE_MANUAL
                            : Settings.System.SCREEN_BRIGHTNESS_MODE_AUTOMATIC)) {
                Log.w(ShoalQs.TAG, "brightness: auto toggle rejected");
            }
        } catch (Throwable t) {
            Log.e(ShoalQs.TAG, "brightness: auto toggle", t);
        } finally {
            refreshModes();
        }
    }

    private void toggleFloor() {
        if (!canToggle() || !autoMode) return;
        try {
            ContentResolver cr = user.context.getContentResolver();
            if (!automatic(cr)) return; // the mode observer may still be queued
            // The first tap sets a usable minimum. Re-enabling restores even an explicitly saved 0%.
            if (!floorEnabled && Settings.System.getString(cr, FLOOR) == null) {
                if (!known) return;
                float initial = controller.linearOf(level);
                if (Float.isNaN(initial) || !Settings.System.putFloat(cr, FLOOR, initial)
                        || Settings.System.getString(cr, FLOOR) == null) return;
            }
            if (!sameUser()) return;
            if (!Settings.System.putInt(cr, FLOOR_ENABLED, floorEnabled ? 0 : 1)) {
                Log.w(ShoalQs.TAG, "brightness: floor toggle rejected");
            }
        } catch (Throwable t) {
            Log.e(ShoalQs.TAG, "brightness: floor toggle", t);
        } finally {
            refreshModes();
        }
    }

    // --- Night Light = One UI's Eye comfort shield ------------------------------------------------------------------

    private final QSTile.Callback nightCallback = new QSTile.Callback() {
        @Override
        public void onStateChanged(QSTile.State s) {
            QSTile.State copy = null;
            try {
                copy = s != null ? s.copy() : null;
            } catch (Throwable t) {
                Log.w(ShoalQs.TAG, "brightness: night state", t);
            }
            final QSTile.State c = copy;
            panel.onMain(() -> nightIcon(c));
        }
    };

    /** The tile when it is in the user's tiles (for its glyph and its click's checks); the pill works without it. */
    private void bindNight(QSTile tile) {
        if (tile == nightTile) {
            applyNight();
            return;
        }
        try {
            if (nightTile != null) nightTile.removeCallback(nightCallback);
        } catch (Throwable t) {
            Log.w(ShoalQs.TAG, "brightness: night unbind", t);
        }
        nightTile = tile;
        QSTile.State s = null;
        try {
            if (tile != null) {
                tile.addCallback(nightCallback);
                s = tile.getState();
                if (s != null) s = s.copy();
            }
        } catch (Throwable t) {
            Log.w(ShoalQs.TAG, "brightness: night bind", t);
        }
        nightIcon(s);
        applyNight();
    }

    private void nightIcon(QSTile.State s) {
        if (s == null) return;
        try {
            QSTile.Icon ic = s.iconSupplier != null ? (QSTile.Icon) s.iconSupplier.get() : null;
            if (ic == null) ic = s.icon;
            Drawable d = ic != null ? ShoalIcons.own(ic.getDrawable(getContext()), getResources()) : null;
            if (d != null) night.icon = d.mutate();
        } catch (Throwable t) {
            Log.w(ShoalQs.TAG, "brightness: night icon", t);
        }
        night.invalidate();
    }

    /** ShoalBrightnessSlider.kt:232-262: shown while there is a Night Light; lit whenever it is not off. */
    private void applyNight() {
        boolean there = user != null && (nightTile != null || ShoalColorDialogs.eyeComfortAvailable(user.context));
        if (!there) {
            night.setVisibility(GONE);
            return;
        }
        night.active = nightMode != ShoalSteps.MODE_OFF;
        night.iconLit = nightTinted;
        String nightText = ShoalSteps.nightPillText(nightMode);
        night.text = nightText == null ? null : ShoalBrightnessLabels.text(nightText);
        CharSequence name = nightTile != null && nightTile.getTileLabel() != null ? nightTile.getTileLabel()
                : string(getContext(), "quick_settings_eyecomfortshield_detail_title", ShoalBrightnessLabels.text("Eye comfort shield"));
        String st = nightMode == ShoalSteps.MODE_SCHEDULED
                ? ShoalBrightnessLabels.text("Scheduled")
                : nightMode == ShoalSteps.MODE_ON ? ShoalBrightnessLabels.text("On") : ShoalBrightnessLabels.text("Off");
        night.setContentDescription(name + ", " + st);
        if (night.getVisibility() != VISIBLE) night.setVisibility(VISIBLE);
        night.requestLayout();
        night.invalidate();
    }

    private boolean onNight(boolean longPress) {
        if (!acceptsInput() || rowAlpha < 0.5f) return false;
        try {
            if (longPress) {
                if (ShoalColorDialogs.nightLight(night, nightTile)
                        && ShoalHaptics.tileHaptics(getContext())) {
                    ShoalTileActions.longPressHaptic(night);
                }
            } else {
                // Keep the saved Samsung mode on both edges.
                ShoalColorDialogs.eyeComfortSetMode(night, nightTile, nightMode == ShoalSteps.MODE_OFF ? ShoalSteps.MODE_ON : ShoalSteps.MODE_OFF, user, null);
            }
        } catch (Throwable th) {
            Log.e(ShoalQs.TAG, "brightness: night " + (longPress ? "long " : "") + "click", th);
        }
        return true;
    }

    // --- look -------------------------------------------------------------------------------------------------------

    /** Colours: ShoalTheme brightness* (ShoalBrightnessSlider.kt:517-555 rememberShoalBrightnessColors). */
    void restyle() {
        refreshLabels();
        ShoalTheme t = panel.theme;
        trackPaint.setColor(t.brightnessTrack);
        fillPaint.setColor(t.brightnessFill);
        belowPaint.setColor(t.brightnessBelowFloor);
        markerPaint.setColor(t.brightnessAccentGraphic);
        hairlinePaint.setStyle(Paint.Style.STROKE);
        hairlinePaint.setStrokeWidth(Math.max(1f, dp(ShoalPanelView.HAIRLINE)));
        hairlinePaint.setColor(t.brightnessHairline);
        labelPaint.setColor(t.brightnessLabel);
        valuePaint.setColor(t.brightnessValue);
        updatePills();
        invalidate();
    }

    private boolean enabledForUser() {
        return controller.available && !restrictedNow;
    }

    private void updatePills() {
        boolean enabled = enabledForUser();
        auto.active = autoMode;
        auto.enabledLook = enabled;
        auto.setEnabled(enabled);
        auto.setContentDescription(autoLabel + ", " + (autoMode ? ShoalBrightnessLabels.text("On") : ShoalBrightnessLabels.text("Off")));
        auto.setSelected(autoMode);
        floorPill.active = floorEnabled;
        floorPill.text = floorEnabled ? ShoalBrightnessMath.percent(floorLevel) + "%" : null;
        boolean floorUsable = enabled && autoMode;
        floorPill.enabledLook = floorUsable;
        floorPill.setEnabled(floorUsable);
        floorPill.setContentDescription(floorEnabled
                ? ShoalBrightnessLabels.text("Minimum brightness on")
                : ShoalBrightnessLabels.text("Minimum brightness off"));
        int vis = showAuto ? VISIBLE : GONE;
        if (auto.getVisibility() != vis) auto.setVisibility(vis);
        if (floorPill.getVisibility() != vis) floorPill.setVisibility(vis);
        night.enabledLook = true;
        night.requestLayout();
        floorPill.requestLayout();
        night.invalidate();
        floorPill.invalidate();
        auto.invalidate();
    }

    private static float rowFit(float space, float width) {
        return width <= space ? 1f : Math.max(0f, space) / width;
    }

    // Keep every icon at its natural width. Split the remaining row between
    // pill annotations and the title with the current brightness percentage.
    private static float pillExtraScale(float width, float extra, float label) {
        return rowFit(Math.max(width - label, width * 0.45f), extra);
    }

    private void fitRowHeight(Paint paint, float size) {
        paint.setTextSize(size);
        paint.getFontMetrics(rowMetrics);
        float extent = rowMetrics.descent - rowMetrics.ascent;
        if (extent > dp(ROW_HEIGHT)) paint.setTextSize(size * dp(ROW_HEIGHT) / extent);
    }

    @Override
    protected void onMeasure(int widthSpec, int heightSpec) {
        // the same content width as the tile grid (ShoalGrid centres at most the panel's content width)
        int w = Math.min(MeasureSpec.getSize(widthSpec), panel.contentWidthPx(MeasureSpec.getSize(widthSpec)));
        int ph = MeasureSpec.makeMeasureSpec(Math.round(dp(ROW_HEIGHT)), MeasureSpec.EXACTLY);
        int pw = MeasureSpec.makeMeasureSpec(w, MeasureSpec.AT_MOST);
        night.measure(pw, ph);
        floorPill.measure(pw, ph);
        auto.measure(pw, ph);
        fitRowHeight(labelPaint, sp(LABEL_SP));
        fitRowHeight(valuePaint, sp(VALUE_SP));
        setMeasuredDimension(w, Math.round(dp(BLOCK_HEIGHT)));
    }

    @Override
    protected void onLayout(boolean changed, int l, int t, int r, int b) {
        int w = r - l;
        int rh = Math.round(dp(ROW_HEIGHT));
        boolean rtl = rtl();
        int x = w - Math.round(dp(ROW_PAD));
        int gap = Math.round(dp(PILL_GAP));
        Pill[] order = {auto, floorPill, night};    // from the end: auto last, the floor, Night Light first
        int base = Math.round(dp(Pill.PAD * 2 + Pill.ICON));
        int extra = 0, room = x - Math.round(dp(ROW_PAD));
        for (Pill p : order) {
            if (p.getVisibility() == GONE) continue;
            room -= base + gap;
            extra += p.getMeasuredWidth() - base;
        }
        float labelWidth = labelPaint.measureText(title.toString()) + dp(LABEL_GAP) + valuePaint.measureText("100%");
        float scale = pillExtraScale(room, extra, labelWidth);
        for (Pill p : order) {
            if (p.getVisibility() == GONE) continue;
            int pw = base + (int) ((p.getMeasuredWidth() - base) * scale);
            int left = rtl ? w - x : x - pw;
            p.layout(left, (rh - p.getMeasuredHeight()) / 2, left + pw, (rh + p.getMeasuredHeight()) / 2);
            x -= pw + gap;
        }
        rowSpace = Math.max(0, x - dp(ROW_PAD));
    }

    @Override
    protected void onSizeChanged(int w, int h, int ow, int oh) {
        super.onSizeChanged(w, h, ow, oh);
        rebuildTrack();
        try {
            // a drag that starts at the screen edge sets brightness instead of going back
            setSystemGestureExclusionRects(Collections.singletonList(new Rect(0, Math.round(trackTop()), w, h)));
        } catch (Throwable ignored) {
            // cosmetic
        }
    }

    private float corner() {
        return dp(ShoalBrightnessMath.cornerDp(shape, HEIGHT));
    }

    private void rebuildTrack() {
        int w = getWidth();
        float top = trackTop(), th = dp(HEIGHT), c = corner();
        trackPath.reset();
        if (w > 0) trackPath.addRoundRect(0f, top, w, top + th, c, c, Path.Direction.CW);
        invalidate();
    }

    /** The knob stops (ShoalBrightnessSlider.kt:367-372): max(corner, MarkerInset + MarkerWidth / 2). */
    private float edge() {
        return Math.max(corner(), dp(MARKER_INSET + MARKER_WIDTH / 2f));
    }

    private boolean rtl() {
        return getLayoutDirection() == LAYOUT_DIRECTION_RTL;
    }

    @Override
    protected void onDraw(Canvas canvas) {
        try {
            drawLabelRow(canvas, getWidth());
            drawTrack(canvas, getWidth(), trackTop(), dp(HEIGHT));
        } catch (Throwable t) {
            Log.e(ShoalQs.TAG, "brightness: draw", t);
        }
    }

    /** ShoalBrightnessSlider.kt:204-227: "Brightness", 8 dp, "NN%" (the value in the mono face), centred on the row. */
    private void drawLabelRow(Canvas canvas, int w) {
        if (rowAlpha <= 0f) return;
        float rh = dp(ROW_HEIGHT);
        boolean rtl = rtl();
        int percent = ShoalBrightnessMath.percent(level);
        if (percent != lastLabelPercent) {
            labelPercentText = percent + "%";
            lastLabelPercent = percent;
        }
        String pct = labelPercentText;
        String t = title.toString();
        int la = labelPaint.getAlpha(), va = valuePaint.getAlpha();
        labelPaint.setAlpha(Math.round(ShoalColor.alpha(panel.theme.brightnessLabel) * rowAlpha));
        valuePaint.setAlpha(Math.round(ShoalColor.alpha(panel.theme.brightnessValue) * rowAlpha));
        float lw = labelPaint.measureText(t), vw = valuePaint.measureText(pct);
        labelPaint.getFontMetrics(rowMetrics);
        float lb = rh / 2f - (rowMetrics.ascent + rowMetrics.descent) / 2f;
        valuePaint.getFontMetrics(rowMetrics);
        float vb = rh / 2f - (rowMetrics.ascent + rowMetrics.descent) / 2f;
        float x = dp(ROW_PAD);
        int save = canvas.save();
        try {
            canvas.scale(rowFit(rowSpace, lw + dp(LABEL_GAP) + vw), 1f, rtl ? w - x : x, 0f);
            if (rtl) {
                canvas.drawText(t, w - x - lw, lb, labelPaint);
                canvas.drawText(pct, w - x - lw - dp(LABEL_GAP) - vw, vb, valuePaint);
            } else {
                canvas.drawText(t, x, lb, labelPaint);
                canvas.drawText(pct, x + lw + dp(LABEL_GAP), vb, valuePaint);
            }
        } finally {
            canvas.restoreToCount(save);
            labelPaint.setAlpha(la);
            valuePaint.setAlpha(va);
        }
    }

    /**
     * ShoalBrightnessSlider.kt:598-681 drawShoalTrack; alpha 0.5 while not enabled (:468, enabled = not restricted,
     * BrightnessSlider.kt:631). An app's window override keeps full alpha there (a tap shows a toast).
     */
    private void drawTrack(Canvas canvas, int w, float top, float h) {
        if (w <= 0 || h <= 0) return;
        boolean rtl = rtl();
        int a = enabledForUser() ? 255 : 128;
        ShoalTheme th = panel.theme;
        trackPaint.setAlpha(Math.round(a * (ShoalColor.alpha(th.brightnessTrack) / 255f)));
        fillPaint.setAlpha(Math.round(a * (ShoalColor.alpha(th.brightnessFill) / 255f)));
        canvas.drawPath(trackPath, trackPaint);
        float e = edge();
        float[] f = fillBounds;
        ShoalTrack.fill(level, w, e, rtl, f);
        canvas.save();
        canvas.clipPath(trackPath);
        if (f[1] > f[0]) canvas.drawRect(f[0], top, f[1], top + h, fillPaint);
        // the region below the floor (dimmer tint, from the start edge to the bar) and the bar itself (:631-666)
        if (showFloor()) {
            float cx = ShoalBrightnessMath.floorX(floorLevel, w, e, rtl);
            float mw = dp(MARKER_WIDTH), inset = dp(MARKER_INSET);
            float stop = Math.max(corner(), inset + mw / 2f);
            cx = Math.max(stop, Math.min(cx, Math.max(stop, w - stop)));
            float bl = rtl ? cx : 0f, br = rtl ? w : cx;
            belowPaint.setAlpha(Math.round(a * (ShoalColor.alpha(th.brightnessBelowFloor) / 255f)));
            if (br > bl) canvas.drawRect(bl, top, br, top + h, belowPaint);
            markerPaint.setAlpha(Math.round(a * (ShoalColor.alpha(th.brightnessAccentGraphic) / 255f)));
            rect.set(cx - mw / 2f, top + inset, cx + mw / 2f, top + h - inset);
            canvas.drawRoundRect(rect, mw / 2f, mw / 2f, markerPaint);
        }
        canvas.restore();
        float sun = dp(SUN_SIZE);
        float cx = rtl ? w - dp(SUN_START) - sun / 2f : dp(SUN_START) + sun / 2f;
        // == COLORS ==
        // animated_brightness_sun_icon_color is dark: Samsung's glyph always sits on the light fill. Where the Shoal
        // fill does not reach the sun yet (lowest levels) it is drawn in the label colour on the translucent track.
        // With IchthysOS's accent (ShoalTheme.useAccent) the sun is the guarded accent graphic everywhere (:678).
        boolean onFill = f[1] > f[0] && cx >= f[0] && cx <= f[1];
        drawSun(canvas, cx, top + h / 2f, sun, th.useAccent || onFill ? th.brightnessAccentGraphic : th.brightnessLabel, a);
        // == /COLORS ==
        float hw = hairlinePaint.getStrokeWidth() / 2f;
        float c = Math.max(corner() - hw, 0f);
        canvas.drawRoundRect(hw, top + hw, w - hw, top + h - hw, c, c, hairlinePaint);
    }

    /** ShoalBrightnessSlider.kt:683-702 drawSun. */
    private void drawSun(Canvas canvas, float cx, float cy, float size, int color, int alpha) {
        sunPaint.setColor(color);
        sunPaint.setAlpha(Math.round(alpha * (ShoalColor.alpha(color) / 255f)));
        sunPaint.setStyle(Paint.Style.FILL);
        canvas.drawCircle(cx, cy, size * 0.2f, sunPaint);
        sunPaint.setStyle(Paint.Style.STROKE);
        sunPaint.setStrokeWidth(size * 0.1f);
        // A drag changes the tint, but the rays move only with the track geometry.
        if (cx != rayX || cy != rayY || size != raySize) {
            float r1 = size * 0.34f, r2 = size * 0.48f;
            for (int i = 0; i < 8; i++) {
                double an = i * Math.PI / 4.0;
                float dx = (float) Math.cos(an), dy = (float) Math.sin(an);
                sunRays[4 * i] = cx + dx * r1;
                sunRays[4 * i + 1] = cy + dy * r1;
                sunRays[4 * i + 2] = cx + dx * r2;
                sunRays[4 * i + 3] = cy + dy * r2;
            }
            rayX = cx;
            rayY = cy;
            raySize = size;
        }
        canvas.drawLines(sunRays, sunPaint);
    }

    @Override
    public boolean hasOverlappingRendering() {
        return false;
    }

    // --- input ------------------------------------------------------------------------------------------------------

    /**
     * ShoalBrightnessSlider.kt:357/418-421 + BrightnessSlider.kt:641-646: a tap or drag while an app window holds the
     * brightness shows the framework's brightness_unable_adjust_msg, at most one at a time
     * (BrightnessSliderViewModel.isToastActive).
     */
    private void showOverrideToast() {
        long now = SystemClock.uptimeMillis();
        if (now - lastToast < TOAST_MS) return;
        lastToast = now;
        try {
            int id = getResources().getIdentifier("brightness_unable_adjust_msg", "string", "android");
            if (id == 0) {
                Log.i(ShoalQs.TAG, "brightness: overridden by the top app (no framework string)");
                return;
            }
            android.widget.Toast.makeText(getContext(), id, android.widget.Toast.LENGTH_SHORT).show();
        } catch (Throwable t) {
            Log.w(ShoalQs.TAG, "brightness: override toast", t);
        }
    }

    /** onRestrictedClick (BrightnessSlider.kt:631-637): the admin support details for the brightness restriction. */
    private void showAdminSupport() {
        try {
            Intent i = new Intent("android.settings.SHOW_ADMIN_SUPPORT_DETAILS")
                    .putExtra("android.app.extra.RESTRICTION", UserManager.DISALLOW_CONFIG_BRIGHTNESS)
                    .addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
            ActivityStarter s = ShoalTileActions.starter(null);
            if (s != null) s.postStartActivityDismissingKeyguard(i, 0);
        } catch (Throwable t) {
            Log.w(ShoalQs.TAG, "brightness: admin support", t);
        }
    }

    /** Reads DISALLOW_CONFIG_BRIGHTNESS now; {@link #restrictedNow} keeps it for drawing. */
    private boolean restricted() {
        boolean r;
        try {
            UserManager um = user.context.getSystemService(UserManager.class);
            r = um == null || um.hasUserRestriction(UserManager.DISALLOW_CONFIG_BRIGHTNESS);
        } catch (Throwable t) {
            Log.w(ShoalQs.TAG, "brightness: restriction check", t);
            r = true;
        }
        if (r != restrictedNow) {
            restrictedNow = r;
            updatePills();
            invalidate();
        }
        return r;
    }

    /** The checks before any change: policy (admin dialog), an app's window brightness (toast). */
    private boolean canChange() {
        if (!known || !acceptsInput()) return false;
        if (restricted()) {
            showAdminSupport();
            return false;
        }
        if (overridden) {
            showOverrideToast();
            return false;
        }
        return true;
    }

    private void setLevel(float l, boolean temporary, boolean commit) {
        l = ShoalBrightnessMath.clampToFloor(ShoalBrightnessMath.clamp01(l), floorLevel, showFloor());
        if (l != level) {
            level = l;
            updateState();
            invalidate();
        }
        // A floor drag can first preview (or resume above baseline) before a queued user switch arrives.
        // Keep the original account and require automatic mode for every floor preview.
        if (temporary) controller.setTemporary(level, user, draggingFloor || autoMode);
        if (commit) controller.commit(level, user, autoMode);
    }

    private void moveFloor(float next) {
        floorLevel = next;
        if (next > floorDragBaseline) {
            floorPreview = true;
            setLevel(next, true, false);
        } else if (floorPreview) {
            floorPreview = false;
            setLevel(floorDragBaseline, false, false);
            controller.clearTemporary();
        }
        updatePills();
        invalidate();
    }

    @Override
    public boolean onTouchEvent(MotionEvent e) {
        try {
            return touch(e);
        } catch (Throwable t) {
            Log.e(ShoalQs.TAG, "brightness: touch", t);
            return false;
        }
    }

    private float fracAt(float x) {
        return ShoalTrack.fracAt(x, getWidth(), edge(), rtl());
    }

    /** Drag velocity in slider progress per second (SliderDragVelocityProvider). */
    private float progressVelocity() {
        if (velocity == null) return 0f;
        velocity.computeCurrentVelocity(1000);
        float span = Math.max(getWidth() - 2f * edge(), 1f);
        return velocity.getXVelocity() / span;
    }

    private boolean touch(MotionEvent e) {
        if (velocity != null) velocity.addMovement(e);
        switch (e.getActionMasked()) {
            case MotionEvent.ACTION_DOWN:
                dragging = draggingFloor = false;
                gaveUp = false;
                downX = e.getX();
                downY = e.getY();
                inRow = downY < trackTop();
                // mid-transition (content alpha < 0.5) the slider takes no taps (QuickSettingsContent.kt:76-100)
                if (!acceptsInput()) return false;
                if (!known) controller.refresh();
                if (velocity == null) velocity = VelocityTracker.obtain();
                velocity.addMovement(e);
                return true;            // to see the moves; a parent still takes a vertical drag
            case MotionEvent.ACTION_MOVE:
                if (inRow) {
                    // the label row keeps a sideways drag (sets nothing), a vertical one goes to the parent
                    float dx = Math.abs(e.getX() - downX), dy = Math.abs(e.getY() - downY);
                    if (!gaveUp && dx > touchSlop && dx > dy) {
                        gaveUp = true;
                        ViewParent p = getParent();
                        if (p != null) p.requestDisallowInterceptTouchEvent(true);
                    }
                    return true;
                }
                if (draggingFloor) {
                    float f = fracAt(e.getX());
                    if (f != floorLevel) moveFloor(f);
                } else if (dragging) {
                    float l = fracAt(e.getX());
                    if (l != level) {
                        setLevel(l, true, false);
                        haptics.onProgress(level, progressVelocity());
                    }
                } else if (!gaveUp) {
                    float dx = Math.abs(e.getX() - downX), dy = Math.abs(e.getY() - downY);
                    if (dx > touchSlop && dx > dy) {
                        boolean onFloor = showFloor() && ShoalBrightnessMath.grabsFloor(downX, floorLevel, getWidth(),
                                edge(), rtl(), dp(ShoalBrightnessMath.FLOOR_GRAB_DP));
                        if (!onFloor && !canChange()) {
                            gaveUp = true;
                            return true;
                        }
                        if (onFloor && (!acceptsInput() || restricted() || !known)) {
                            gaveUp = true;
                            return true;
                        }
                        ViewParent p = getParent();
                        if (p != null) p.requestDisallowInterceptTouchEvent(true);
                        if (onFloor) {
                            draggingFloor = true;
                            floorDragBaseline = level;
                            moveFloor(fracAt(e.getX()));
                        } else {
                            dragging = true;
                            haptics.start();
                            panel.setBrightnessMirror(true);
                            setLevel(fracAt(e.getX()), true, false);
                            haptics.onProgress(level, progressVelocity());
                        }
                    } else if (dy > touchSlop) {
                        gaveUp = true;
                    }
                }
                return true;
            case MotionEvent.ACTION_UP:
                if (inRow) return true;
                if (draggingFloor || dragging) {
                    finishDrag();
                } else if (!gaveUp) {
                    boolean onFloor = showFloor() && ShoalBrightnessMath.grabsFloor(e.getX(), floorLevel, getWidth(),
                            edge(), rtl(), dp(ShoalBrightnessMath.FLOOR_GRAB_DP));
                    // a tap on the floor bar does nothing (:357-366); elsewhere the slider jumps there
                    if (!onFloor && canChange()) setLevel(fracAt(e.getX()), true, true);
                }
                if (velocity != null) {
                    velocity.recycle();
                    velocity = null;
                }
                return true;
            case MotionEvent.ACTION_CANCEL:
                finishDrag();
                return true;
            default:
                return true;
        }
    }

    // --- accessibility ----------------------------------------------------------------------------------------------

    private void updateState() {
        setStateDescription(ShoalBrightnessMath.percent(level) + "%");
    }

    @Override
    public CharSequence getAccessibilityClassName() {
        return "android.widget.SeekBar";
    }

    @Override
    public void onInitializeAccessibilityNodeInfo(AccessibilityNodeInfo info) {
        super.onInitializeAccessibilityNodeInfo(info);
        try {
            // ShoalBrightnessSlider.kt:314-332: the range is the gamma space (here as a percent of it)
            info.setRangeInfo(new AccessibilityNodeInfo.RangeInfo(
                    AccessibilityNodeInfo.RangeInfo.RANGE_TYPE_PERCENT, 0f, 100f, level * 100f));
            if (known && !overridden && enabledForUser()) {
                info.addAction(AccessibilityNodeInfo.AccessibilityAction.ACTION_SET_PROGRESS);
                info.addAction(AccessibilityNodeInfo.AccessibilityAction.ACTION_SCROLL_FORWARD);
                info.addAction(AccessibilityNodeInfo.AccessibilityAction.ACTION_SCROLL_BACKWARD);
            }
        } catch (Throwable t) {
            Log.e(ShoalQs.TAG, "brightness: accessibility info", t);
        }
    }

    @Override
    public boolean performAccessibilityAction(int action, Bundle args) {
        try {
            float target;
            if (action == AccessibilityNodeInfo.ACTION_SCROLL_FORWARD) {
                target = level + A11Y_STEP;
            } else if (action == AccessibilityNodeInfo.ACTION_SCROLL_BACKWARD) {
                target = level - A11Y_STEP;
            } else if (action == android.R.id.accessibilityActionSetProgress && args != null) {
                target = args.getFloat(AccessibilityNodeInfo.ACTION_ARGUMENT_PROGRESS_VALUE, level * 100f) / 100f;
            } else {
                return super.performAccessibilityAction(action, args);
            }
            if (!canChange()) return false;
            setLevel(target, true, true);       // clamped to the floor while it shows (:325)
            return true;
        } catch (Throwable t) {
            Log.e(ShoalQs.TAG, "brightness: accessibility action", t);
            return false;
        }
    }

    // --- the pills ---------------------------------------------------------------------------------------------------

    /**
     * ShoalBrightnessSlider.kt:704-769 ShoalPill: 28 dp high, 14 dp corners, 10 dp side padding, a 16 dp glyph and,
     * when there is one, its text 5 dp after it (12 sp mono). Outlined: the guarded accent when active (1.5 dp), else
     * the hairline (1 dp); filled and active: the accent with the on-accent glyph. A disabled pill takes the dimmed
     * tones (ShoalContrast.dimmed) instead of an alpha, the on-accent at 40 %.
     */
    private final class Pill extends View implements LaunchableView {
        static final int NIGHT = 0, FLOOR = 1, AUTO = 2;
        private static final float H = 28f, RADIUS = 14f, PAD = 10f, ICON = 16f, TEXT_GAP = 5f, TEXT_SP = 12f;
        private final int kind;
        private final boolean filled;
        private final Paint fill = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint stroke = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint glyph = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint textPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final RectF r = new RectF();
        private final Paint.FontMetrics metrics = new Paint.FontMetrics();
        Drawable icon;
        String text;
        boolean active, iconLit, enabledLook = true;

        Pill(Context c, int kind, boolean filled) {
            super(c);
            this.kind = kind;
            points = kind == FLOOR ? new float[20] : kind == AUTO ? new float[32] : null;
            this.filled = filled;
            stroke.setStyle(Paint.Style.STROKE);
            glyph.setStrokeCap(Paint.Cap.ROUND);
            textPaint.setTypeface(ShoalTheme.mono(400));
            setClickable(true);
            setFocusable(true);
        }

        @Override
        public void setShouldBlockVisibilityChanges(boolean block) {
            // the launch animation may hide this view; nothing to keep
        }

        @Override
        public CharSequence getAccessibilityClassName() {
            return "android.widget.Button";
        }

        @Override
        protected void onMeasure(int w, int h) {
            fitRowHeight(textPaint, sp(TEXT_SP));
            float tw = text != null ? dp(TEXT_GAP) + textPaint.measureText(text) : 0f;
            setMeasuredDimension(Math.round(dp(PAD * 2 + ICON) + tw), Math.round(dp(H)));
        }

        @Override
        protected void onDraw(Canvas canvas) {
            try {
                ShoalTheme t = panel.theme;
                boolean on = filled && active;
                int content;
                int outline;
                if (on) {
                    content = ShoalColor.withAlpha(t.brightnessOnAccent, enabledLook ? 1f : 0.4f);
                    outline = 0;
                } else if (active) {
                    content = enabledLook ? t.brightnessAccentText : t.brightnessAccentDimmed;
                    outline = content;
                } else {
                    content = enabledLook ? t.brightnessLabel : t.brightnessLabelDimmed;
                    outline = t.brightnessHairline;
                }
                float rad = dp(RADIUS);
                r.set(0, 0, getWidth(), getHeight());
                if (on) {
                    fill.setColor(t.brightnessAccent);
                    canvas.drawRoundRect(r, rad, rad, fill);
                }
                if (ShoalColor.alpha(outline) != 0) {
                    float sw = Math.max(1f, dp(active ? 1.5f : 1f));
                    stroke.setStrokeWidth(sw);
                    stroke.setColor(outline);
                    r.inset(sw / 2f, sw / 2f);
                    canvas.drawRoundRect(r, rad - sw / 2f, rad - sw / 2f, stroke);
                }
                float s = dp(ICON);
                float start = dp(PAD), tp = (getHeight() - s) / 2f;
                boolean rtl = getLayoutDirection() == LAYOUT_DIRECTION_RTL;
                float il = rtl ? getWidth() - start - s : start;
                if (kind == NIGHT) {
                    if (icon != null) {
                        // the tile's own glyph (so the pill and the tile show the same picture); dim while not tinted
                        int c = iconLit || !active ? content : ShoalColor.withAlpha(content, 0.6f);
                        float density = getResources().getDisplayMetrics().density;
                        ShoalIcons.paint(canvas, icon, il + s / 2f, tp + s / 2f, s, density, c);
                    } else {
                        canvas.save();
                        canvas.translate(il, tp);
                        drawMoon(canvas, s, content);
                        canvas.restore();
                    }
                } else {
                    canvas.save();
                    canvas.translate(il, tp);
                    if (kind == FLOOR) drawFloor(canvas, s, content); else drawAuto(canvas, s, content);
                    canvas.restore();
                }
                if (text != null) {
                    textPaint.setColor(content);
                    textPaint.getFontMetrics(metrics);
                    float base = getHeight() / 2f - (metrics.ascent + metrics.descent) / 2f;
                    float tw = textPaint.measureText(text);
                    float tx = rtl ? il - dp(TEXT_GAP) - tw : il + s + dp(TEXT_GAP);
                    float space = getWidth() - dp(2 * PAD + ICON + TEXT_GAP);
                    int save = canvas.save();
                    try {
                        canvas.scale(rowFit(space, tw), 1f, rtl ? tx + tw : tx, base);
                        canvas.drawText(text, tx, base, textPaint);
                    } finally {
                        canvas.restoreToCount(save);
                    }
                }
            } catch (Throwable th) {
                Log.w(ShoalQs.TAG, "brightness: pill draw", th);
            }
        }

        private void line(Canvas c, float u, float x1, float y1, float x2, float y2) {
            c.drawLine(x1 * u, y1 * u, x2 * u, y2 * u, glyph);
        }

        // Each pill has a fixed icon kind. Recompute only when its scale changes.
        private final float[] points;
        private float cachedUnit = Float.NaN;

        private void rays(Canvas c, float u, float cx, float cy, float r1, float r2) {
            if (cachedUnit != u) {
                for (int i = 0; i < points.length; i += 4) {
                    double a = (i / 4 * 45) * Math.PI / 180.0;
                    float dx = (float) Math.cos(a), dy = -(float) Math.sin(a);
                    points[i] = (cx + dx * r1) * u;
                    points[i + 1] = (cy + dy * r1) * u;
                    points[i + 2] = (cx + dx * r2) * u;
                    points[i + 3] = (cy + dy * r2) * u;
                }
                cachedUnit = u;
            }
            c.drawLines(points, glyph);
        }

        /** ShoalBrightnessSlider.kt:812-825 ShoalPillIcon.Auto: a sun with an "A", 1.5 dp round strokes on 16 units. */
        private void drawAuto(Canvas c, float size, int color) {
            float u = size / 16f;
            glyph.setColor(color);
            glyph.setStyle(Paint.Style.STROKE);
            glyph.setStrokeWidth(1.5f * u);
            c.drawCircle(8f * u, 8f * u, 4.6f * u, glyph);
            rays(c, u, 8f, 8f, 6.2f, 7.4f);
            glyph.setStrokeWidth(1.2f * u);
            line(c, u, 6.1f, 10.2f, 8f, 5.6f);
            line(c, u, 8f, 5.6f, 9.9f, 10.2f);
            line(c, u, 6.8f, 8.6f, 9.2f, 8.6f);
        }

        /** ShoalBrightnessSlider.kt:801-811 ShoalPillIcon.Floor: a sun resting on a bar it cannot go below. */
        private void drawFloor(Canvas c, float size, int color) {
            float u = size / 16f;
            glyph.setColor(color);
            glyph.setStyle(Paint.Style.STROKE);
            glyph.setStrokeWidth(1.5f * u);
            c.drawCircle(8f * u, 7.4f * u, 2.6f * u, glyph);
            rays(c, u, 8f, 7.4f, 4.3f, 5.8f);
            glyph.setStrokeWidth(2f * u);
            line(c, u, 2f, 13.6f, 14f, 13.6f);
        }

        /** Without the Eye comfort tile's glyph: a crescent (the Night Light picture). */
        private void drawMoon(Canvas c, float size, int color) {
            float u = size / 16f;
            glyph.setColor(color);
            glyph.setStyle(Paint.Style.STROKE);
            glyph.setStrokeWidth(1.5f * u);
            rect.set(2.5f * u, 2.5f * u, 13.5f * u, 13.5f * u);
            c.drawArc(rect, 70f, 220f, false, glyph);
            rect.set(5.5f * u, 1.5f * u, 15f * u, 11f * u);
            c.drawArc(rect, 110f, 110f, false, glyph);
        }
    }
}
