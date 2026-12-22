package com.android.systemui.samsung.quicksetting.shoal;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.RectF;
import android.graphics.drawable.GradientDrawable;
import android.hardware.camera2.CameraManager;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import android.text.TextUtils;
import android.util.Log;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.HapticFeedbackConstants;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewConfiguration;
import android.view.ViewParent;
import android.view.accessibility.AccessibilityNodeInfo;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.TextView;
import android.window.OnBackInvokedCallback;
import android.window.OnBackInvokedDispatcher;

import com.android.systemui.Dependency;
import com.android.systemui.plugins.qs.QSTile;
import com.android.systemui.statusbar.policy.FlashlightController;
import com.android.systemui.statusbar.policy.FlashlightControllerImpl;
import com.android.systemui.statusbar.policy.SecFlashlightControllerImpl;

import java.util.concurrent.LinkedBlockingQueue;
import java.util.concurrent.ThreadPoolExecutor;
import java.util.concurrent.TimeUnit;

/**
 * The flashlight tile's long-press popup: the IchthysOS flashlight strength dialog (FlashlightDialogDelegate.kt:102-126,
 * FlashlightSlider.kt:37-79, opened by FlashlightTileUserActionInteractor.kt:72-89) in the Shoal panel's own view tree,
 * drawn with One UI's Quick Settings colours (ShoalTheme) and the brightness block's track.
 * <ul>
 * <li>Long press turns the torch on if it is off (the tile's own click, so Samsung's checks and toasts apply) and shows
 * a card under the tile: the tile's name with an on/off switch, then a level slider. 0 is "off" (also what the slider
 * shows while the torch is off); any other step turns the torch on at that level, live while dragging.</li>
 * <li>The levels are Samsung's: SecFlashlightControllerImpl.setFlashlightLevel(level, persist), exactly what One UI's
 * own detail (FlashlightDetailAdapter$3) calls: CameraManager.turnOnTorchWithStrengthLevel while dragging, and on
 * release the same with persist, which writes Settings.System "Flashlight_brightness_level" through SettingsHelper.
 * So the level is the one Samsung's panel, the tile's next turn-on and Bixby use.</li>
 * <li>It is not a window: the shade stays open. A tap outside the card, back, or the shade closing dismisses it
 * (IchthysOS: Done / outside tap / back on its dialog).</li>
 * </ul>
 * What is shown and which torch call a tap, a drag or the switch makes is ShoalTorchDrag (host-tested); this class is
 * its views, Samsung's controller and the tile's state.
 * Main thread throughout, except the torch calls (binder calls to the camera service), which run in order on one
 * worker thread. Everything is guarded: a failure logs under ShoalQs and never leaves SystemUI.
 */
final class ShoalFlashlightPopup extends FrameLayout implements QSTile.Callback, ShoalTorchDrag.Host {
    /** Samsung's tile spec (sec_quick_settings_tiles_default). */
    static final String SPEC = "Flashlight";
    private static final int STATE_ACTIVE = 2;              // Tile.STATE_ACTIVE

    private static final float SIDE = 16f;                  // the panel's content inset (ShoalPanelView.CONTENT_SIDE)
    private static final float GAP = 8f;                    // tile to card
    private static final float PAD = 16f;
    private static final float HEADER_HEIGHT = 36f;
    private static final float HEADER_GAP = 8f;
    private static final float TITLE_SP = 16f;
    private static final float WARNING_SP = 12f;
    private static final float WARNING_GAP = 10f;
    private static final float TOGGLE_W = 52f, TOGGLE_H = 28f, TOGGLE_INSET = 4f;
    private static final float TICK = 1.5f;
    /** A tile state that arrives this long after a user action may still be the old one: looked at again afterwards. */
    private static final long HOLD_MS = 700L;

    private final ShoalPanelView panel;
    private final ShoalTileView anchor;
    private final QSTile tile;
    private final Torch torch;
    private final float density;
    private final Handler main = new Handler(Looper.getMainLooper());
    private final LinearLayout card;
    private final GradientDrawable cardGround = new GradientDrawable();
    private final TextView title, warning;
    private final Toggle toggle;
    private final Level slider;
    private final CharSequence name, sliderLabel;
    private final int levels;
    private final int[] locA = new int[2], locB = new int[2];

    /** On / off, the level and the slider gesture. */
    private final ShoalTorchDrag model;
    private long holdUntil;
    /** What the last user action asked for: a tile state that agrees with it is taken at once (see HOLD_MS). */
    private boolean wantOn;
    private boolean released;
    private OnBackInvokedDispatcher backDispatcher;
    private final OnBackInvokedCallback backCallback = this::dismiss;
    private final Runnable resync = this::syncFromTile;

    // --- entry points ------------------------------------------------------------------------------------------------

    static boolean isFlashlight(QSTile tile) {
        try {
            return tile != null && SPEC.equals(tile.getTileSpec());
        } catch (Throwable t) {
            return false;
        }
    }

    /**
     * Opens the popup for {@code tile} under {@code anchor}. False when this device's torch has no strength levels (or
     * Samsung's controller cannot be reached): the caller then does what a long press did before. A torch that cannot
     * be used right now (camera in use, too hot, low battery) gets Samsung's own message instead, as its detail does.
     */
    static boolean open(ShoalPanelView panel, ShoalTileView anchor, QSTile tile) {
        try {
            if (panel == null) return false;
            if (panel.popup != null) return true;
            // the collapsed row's tiles (ShoalCollapsedRow) are outside the panel, which is not showing then: there
            // is nowhere to put the card
            if (!inside(anchor, panel) || panel.getVisibility() != VISIBLE) return false;
            Torch torch = Torch.find(panel.getContext());
            if (torch == null || !torch.controllable()) {
                Log.i(ShoalQs.TAG, "flashlight: no strength levels, no popup");
                return false;
            }
            if (!tile.isDetailAvailable()) {
                Log.d(ShoalQs.TAG, "flashlight: unavailable");
                tile.doDetailUnavailableAction();
                return true;
            }
            ShoalFlashlightPopup p = new ShoalFlashlightPopup(panel.getContext(), panel, anchor, tile, torch);
            panel.showPopup(p);
            p.start();
            Log.i(ShoalQs.TAG, "flashlight: popup opened, level " + p.model.level + "/" + p.levels);
            return true;
        } catch (Throwable t) {
            Log.e(ShoalQs.TAG, "flashlight: open failed", t);
            return false;
        }
    }

    private static boolean inside(View v, View ancestor) {
        for (ViewParent p = v != null ? v.getParent() : null; p != null; p = p.getParent()) {
            if (p == ancestor) return true;
        }
        return false;
    }

    /** Outside tap, back, the shade closing, the tiles changing, the panel going away. */
    static void close(ShoalPanelView panel) {
        try {
            ShoalFlashlightPopup p = panel.popup;
            if (p == null) return;
            p.release();
            panel.hidePopup();
            Log.i(ShoalQs.TAG, "flashlight: popup closed");
        } catch (Throwable t) {
            Log.e(ShoalQs.TAG, "flashlight: close failed", t);
        }
    }

    // --- Samsung's torch ---------------------------------------------------------------------------------------------

    /**
     * Samsung's flashlight controllers, from Dependency (the instance its FlashlightTile holds). Calls go out in order
     * on one worker thread: setFlashlightLevel and setTorchMode are binder calls to the camera service.
     */
    private static final class Torch {
        private static final ThreadPoolExecutor WORKER = new ThreadPoolExecutor(1, 1, 30L, TimeUnit.SECONDS,
                new LinkedBlockingQueue<>(), r -> {
                    Thread t = new Thread(r, "ShoalTorch");
                    t.setDaemon(true);
                    return t;
                });

        static {
            WORKER.allowCoreThreadTimeOut(true);
        }

        private final FlashlightControllerImpl impl;
        private final SecFlashlightControllerImpl sec;
        private final CameraManager camera;

        private Torch(FlashlightControllerImpl impl, SecFlashlightControllerImpl sec, CameraManager camera) {
            this.impl = impl;
            this.sec = sec;
            this.camera = camera;
        }

        static Torch find(Context c) {
            try {
                Dependency d = Dependency.sDependency;
                Object o = d != null ? d.getDependencyInner(FlashlightController.class) : null;
                if (!(o instanceof FlashlightControllerImpl)) {
                    Log.w(ShoalQs.TAG, "flashlight: no FlashlightControllerImpl in Dependency: " + o);
                    return null;
                }
                FlashlightControllerImpl impl = (FlashlightControllerImpl) o;
                SecFlashlightControllerImpl sec = impl.mSecFlashlightController;
                CameraManager camera = c.getSystemService(CameraManager.class);
                if (sec == null || camera == null) {
                    Log.w(ShoalQs.TAG, "flashlight: no SecFlashlightController / CameraManager");
                    return null;
                }
                return new Torch(impl, sec, camera);
            } catch (Throwable t) {
                Log.w(ShoalQs.TAG, "flashlight: controller lookup", t);
                return null;
            }
        }

        /** FLASH_INFO_STRENGTH_MAXIMUM_LEVEL > 1, as Samsung's FlashlightTile.isDetailSupported asks. */
        boolean controllable() {
            try {
                return sec.isTorchStrengthControllable();
            } catch (Throwable t) {
                Log.w(ShoalQs.TAG, "flashlight: isTorchStrengthControllable", t);
                return false;
            }
        }

        int levels() {
            try {
                int[] v = SecFlashlightControllerImpl.FLASHLIGHT_VALUE;
                if (v != null && v.length > 0) return v.length;
            } catch (Throwable t) {
                Log.w(ShoalQs.TAG, "flashlight: FLASHLIGHT_VALUE", t);
            }
            return ShoalTorchLevels.DEFAULT_LEVELS;
        }

        /** Samsung's saved level (1..levels): mFlashlightLevel is the index it keeps from the setting. */
        int savedLevel(int levels) {
            int index = -1;
            try {
                index = sec.mFlashlightLevel;
            } catch (Throwable t) {
                Log.w(ShoalQs.TAG, "flashlight: mFlashlightLevel", t);
            }
            return ShoalTorchLevels.levelOfIndex(index, levels);
        }

        /** Torch on at {@code level}; {@code persist} also saves it (Samsung's slider: on release). */
        void set(int level, boolean persist) {
            WORKER.execute(() -> {
                try {
                    sec.setFlashlightLevel(level, persist);
                } catch (Throwable t) {
                    Log.e(ShoalQs.TAG, "flashlight: setFlashlightLevel(" + level + ", " + persist + ")", t);
                }
            });
        }

        /** Torch off (the saved level stays), in order with the level calls. */
        void off() {
            WORKER.execute(() -> {
                try {
                    String id = impl.ensureCameraID();
                    if (id != null) camera.setTorchMode(id, false);
                } catch (Throwable t) {
                    Log.e(ShoalQs.TAG, "flashlight: setTorchMode(false)", t);
                }
            });
        }
    }

    // --- the view ----------------------------------------------------------------------------------------------------

    private ShoalFlashlightPopup(Context context, ShoalPanelView panel, ShoalTileView anchor, QSTile tile, Torch torch) {
        super(context);
        this.panel = panel;
        this.anchor = anchor;
        this.tile = tile;
        this.torch = torch;
        density = context.getResources().getDisplayMetrics().density;
        levels = torch.levels();
        model = new ShoalTorchDrag(levels, torch.savedLevel(levels), this);
        CharSequence n = null;
        try {
            n = tile.getTileLabel();
        } catch (Throwable t) {
            Log.w(ShoalQs.TAG, "flashlight: tile label", t);
        }
        name = TextUtils.isEmpty(n) ? string(context, "quick_settings_flashlight_label", "Flashlight") : n;
        sliderLabel = string(context, "quick_settings_flashlight_detail_title", "Brightness");

        // the scrim: everything outside the card dismisses
        setClickable(true);
        setSoundEffectsEnabled(false);
        setOnClickListener(v -> dismiss());
        setImportantForAccessibility(IMPORTANT_FOR_ACCESSIBILITY_NO);     // only the card's parts are announced

        card = new LinearLayout(context);
        card.setOrientation(LinearLayout.VERTICAL);
        card.setClickable(true);                // a tap on the card's own ground stays in the card
        card.setSoundEffectsEnabled(false);
        card.setPadding(px(PAD), px(PAD - 4f), px(PAD), px(PAD));
        cardGround.setShape(GradientDrawable.RECTANGLE);
        cardGround.setCornerRadius(px(ShoalPanelView.SHEET_RADIUS));
        card.setBackground(cardGround);
        try {
            card.setAccessibilityPaneTitle(name);
        } catch (Throwable ignored) {
            // cosmetic
        }

        LinearLayout header = new LinearLayout(context);
        header.setOrientation(LinearLayout.HORIZONTAL);
        header.setGravity(Gravity.CENTER_VERTICAL);
        title = new TextView(context);
        title.setText(name);
        title.setSingleLine(true);
        title.setEllipsize(TextUtils.TruncateAt.END);
        title.setTextSize(TypedValue.COMPLEX_UNIT_SP, TITLE_SP);
        title.setTypeface(ShoalTheme.text(600));
        title.setTextAlignment(TEXT_ALIGNMENT_VIEW_START);
        header.addView(title, new LinearLayout.LayoutParams(0, LinearLayout.LayoutParams.WRAP_CONTENT, 1f));
        toggle = new Toggle(context);
        LinearLayout.LayoutParams tlp = new LinearLayout.LayoutParams(px(TOGGLE_W), px(TOGGLE_H));
        tlp.setMarginStart(px(12f));
        header.addView(toggle, tlp);
        card.addView(header, new LinearLayout.LayoutParams(LinearLayout.LayoutParams.MATCH_PARENT, px(HEADER_HEIGHT)));

        slider = new Level(context);
        LinearLayout.LayoutParams slp = new LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT, px(ShoalBrightnessSlider.BLOCK_HEIGHT));
        slp.topMargin = px(HEADER_GAP);
        card.addView(slider, slp);

        // Samsung's own warning for the upper levels (its detail shows it from level 4), in the tile's name
        warning = new TextView(context);
        warning.setTextSize(TypedValue.COMPLEX_UNIT_SP, WARNING_SP);
        warning.setTypeface(ShoalTheme.text(400));
        warning.setTextAlignment(TEXT_ALIGNMENT_VIEW_START);
        CharSequence w = string(context, "quick_settings_flashlight_detail_warning", null);
        if (w != null) {
            try {
                warning.setText(String.format(w.toString(), name));
            } catch (Throwable t) {
                warning.setText(w);
            }
        }
        warning.setVisibility(GONE);
        LinearLayout.LayoutParams wlp = new LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT, LinearLayout.LayoutParams.WRAP_CONTENT);
        wlp.topMargin = px(WARNING_GAP);
        wlp.leftMargin = wlp.rightMargin = px(4f);
        card.addView(warning, wlp);

        addView(card, new LayoutParams(LayoutParams.MATCH_PARENT, LayoutParams.WRAP_CONTENT,
                Gravity.TOP | Gravity.CENTER_HORIZONTAL));
        restyle();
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

    private int px(float dp) {
        return Math.round(dp * density);
    }

    /** One UI's roles (ShoalTheme): the frosted container and its border, the tile label colours. */
    void restyle() {
        ShoalTheme t = panel.theme;
        cardGround.setColor(t.container);
        cardGround.setStroke(Math.max(1, px(ShoalPanelView.HAIRLINE)), t.containerBorder);
        title.setTextColor(t.text);
        warning.setTextColor(t.muted);
        slider.restyle();
        toggle.invalidate();
        slider.invalidate();
    }

    // --- lifecycle ---------------------------------------------------------------------------------------------------

    private void start() {
        applyState(tileState());
        try {
            tile.addCallback(this);
        } catch (Throwable t) {
            Log.w(ShoalQs.TAG, "flashlight: addCallback", t);
        }
        // FlashlightTileUserActionInteractor.kt:78-81: the torch is on before the slider shows. Through the tile's own
        // click, so Samsung's policy / thermal / battery handling decides.
        wantOn = model.on;
        if (!model.on) {
            holdUntil = SystemClock.uptimeMillis() + HOLD_MS;
            wantOn = true;
            ShoalTileActions.click(anchor, tile);
            scheduleResync();
        }
    }

    private void release() {
        if (released) return;
        released = true;
        main.removeCallbacksAndMessages(null);
        try {
            tile.removeCallback(this);
        } catch (Throwable t) {
            Log.w(ShoalQs.TAG, "flashlight: removeCallback", t);
        }
        unregisterBack();
    }

    private void dismiss() {
        close(panel);
    }

    @Override
    protected void onAttachedToWindow() {
        super.onAttachedToWindow();
        // back closes the popup, not the shade (above the shade's own callback); without a dispatcher back closes the
        // shade, and the popup with it
        try {
            OnBackInvokedDispatcher d = findOnBackInvokedDispatcher();
            if (d != null && !released) {
                d.registerOnBackInvokedCallback(OnBackInvokedDispatcher.PRIORITY_OVERLAY, backCallback);
                backDispatcher = d;
            }
        } catch (Throwable t) {
            Log.w(ShoalQs.TAG, "flashlight: back callback", t);
        }
    }

    @Override
    protected void onDetachedFromWindow() {
        unregisterBack();
        super.onDetachedFromWindow();
    }

    private void unregisterBack() {
        OnBackInvokedDispatcher d = backDispatcher;
        backDispatcher = null;
        if (d == null) return;
        try {
            d.unregisterOnBackInvokedCallback(backCallback);
        } catch (Throwable t) {
            Log.w(ShoalQs.TAG, "flashlight: back callback removal", t);
        }
    }

    // --- layout: the card under (or above) its tile ------------------------------------------------------------------

    @Override
    protected void onMeasure(int widthSpec, int heightSpec) {
        int w = MeasureSpec.getSize(widthSpec);
        int cw = Math.max(0, Math.min(w - 2 * px(SIDE), ShoalPanelView.contentCapPx(getContext())));
        LayoutParams lp = (LayoutParams) card.getLayoutParams();
        if (lp.width != cw) lp.width = cw;
        super.onMeasure(widthSpec, heightSpec);
    }

    @Override
    protected void onLayout(boolean changed, int left, int top, int right, int bottom) {
        super.onLayout(changed, left, top, right, bottom);
        try {
            int h = bottom - top;
            int aTop = h / 3, aBottom = h / 3;
            if (anchor != null && anchor.isAttachedToWindow() && anchor.getHeight() > 0) {
                anchor.getLocationInWindow(locA);
                getLocationInWindow(locB);
                aTop = locA[1] - locB[1];
                aBottom = aTop + anchor.getHeight();
            }
            int want = ShoalTorchLevels.cardTop(aTop, aBottom, card.getHeight(),
                    panel.overlayTop() + px(GAP), Math.min(h, panel.overlayBottom()) - px(GAP), px(GAP));
            card.offsetTopAndBottom(want - card.getTop());
        } catch (Throwable t) {
            Log.w(ShoalQs.TAG, "flashlight: placement", t);
        }
    }

    // --- state -------------------------------------------------------------------------------------------------------

    private QSTile.State tileState() {
        try {
            return tile.getState();
        } catch (Throwable t) {
            Log.w(ShoalQs.TAG, "flashlight: getState", t);
            return null;
        }
    }

    /** QSTile.Callback, from the tile's thread. */
    @Override
    public void onStateChanged(QSTile.State s) {
        if (s == null) return;
        final boolean active = s.state == STATE_ACTIVE;
        panel.onMain(() -> {
            if (released) return;
            // right after a user action the tile may still report the state from before it
            if (ShoalTorchLevels.takesState(active, wantOn, SystemClock.uptimeMillis() < holdUntil)) setOn(active);
            else scheduleResync();
        });
    }

    private void scheduleResync() {
        main.removeCallbacks(resync);
        main.postDelayed(resync, Math.max(0L, holdUntil - SystemClock.uptimeMillis()) + 50L);
    }

    private void syncFromTile() {
        if (released) return;
        try {
            if (model.dragging) {
                scheduleResync();
                return;
            }
            applyState(tileState());
        } catch (Throwable t) {
            Log.e(ShoalQs.TAG, "flashlight: sync", t);
        }
    }

    private void applyState(QSTile.State s) {
        setOn(s != null && s.state == STATE_ACTIVE);
    }

    private void setOn(boolean now) {
        model.on = now;
        refresh();
    }

    private int step() {
        return model.step();
    }

    private void refresh() {
        int step = step();
        boolean on = model.on;
        toggle.shown = on;
        toggle.setStateDescription(stateText(on));
        toggle.invalidate();
        slider.setStateDescription(valueText(step));
        slider.invalidate();
        int vis = ShoalTorchLevels.warns(step) && !TextUtils.isEmpty(warning.getText()) ? VISIBLE : GONE;
        if (warning.getVisibility() != vis) warning.setVisibility(vis);
    }

    private CharSequence stateText(boolean active) {
        return string(getContext(), active ? "switch_bar_on" : "switch_bar_off", active ? "On" : "Off");
    }

    private CharSequence valueText(int step) {
        return step <= 0 ? stateText(false) : step + "/" + levels;
    }

    // --- ShoalTorchDrag.Host: what the slider and the switch do ------------------------------------------------------

    /** Samsung's own test for "the torch can be used now"; its message when not. */
    @Override
    public boolean usable() {
        try {
            if (tile.isDetailAvailable()) return true;
            tile.doDetailUnavailableAction();
        } catch (Throwable t) {
            Log.w(ShoalQs.TAG, "flashlight: isDetailAvailable", t);
        }
        return false;
    }

    @Override
    public void set(int level, boolean persist) {
        torch.set(level, persist);
    }

    @Override
    public void off() {
        torch.off();
    }

    @Override
    public void tick() {
        try {
            slider.performHapticFeedback(HapticFeedbackConstants.SEGMENT_FREQUENT_TICK);
        } catch (Throwable ignored) {
            // cosmetic
        }
    }

    @Override
    public void keep() {
        ViewParent p = slider.getParent();
        if (p != null) p.requestDisallowInterceptTouchEvent(true);
    }

    /** The view shows the choice at once; the tile's state confirms it afterwards. */
    @Override
    public void changed() {
        wantOn = model.on;
        if (released) return;           // a drag cut off by the popup closing: the torch call was made, nothing to show
        holdUntil = SystemClock.uptimeMillis() + HOLD_MS;
        refresh();
        scheduleResync();
    }

    // --- the switch --------------------------------------------------------------------------------------------------

    /** One UI's switch in the Quick Settings tile colours: the active / inactive circle fill, its glyph as the thumb. */
    private final class Toggle extends View {
        private final Paint paint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final RectF r = new RectF();
        boolean shown;

        Toggle(Context context) {
            super(context);
            setClickable(true);
            setFocusable(true);
            setContentDescription(name);
            setOnClickListener(v -> {
                try {
                    model.toggle();
                } catch (Throwable t) {
                    Log.e(ShoalQs.TAG, "flashlight: toggle", t);
                }
            });
        }

        @Override
        protected void onDraw(Canvas canvas) {
            try {
                ShoalTheme t = panel.theme;
                float w = getWidth(), h = getHeight();
                paint.setStyle(Paint.Style.FILL);
                paint.setColor(shown ? t.tileActiveFill : t.tileInactiveFill);
                r.set(0f, 0f, w, h);
                canvas.drawRoundRect(r, h / 2f, h / 2f, paint);
                int stroke = shown ? t.tileActiveStroke : t.tileInactiveStroke;
                if (ShoalColor.alpha(stroke) != 0) {
                    float sw = Math.max(1f, ShoalPanelView.HAIRLINE * density);
                    paint.setStyle(Paint.Style.STROKE);
                    paint.setStrokeWidth(sw);
                    paint.setColor(stroke);
                    r.inset(sw / 2f, sw / 2f);
                    canvas.drawRoundRect(r, h / 2f - sw / 2f, h / 2f - sw / 2f, paint);
                }
                float rad = h / 2f - TOGGLE_INSET * density;
                boolean end = shown != (getLayoutDirection() == LAYOUT_DIRECTION_RTL);
                float cx = end ? w - h / 2f : h / 2f;
                paint.setStyle(Paint.Style.FILL);
                paint.setColor(shown ? t.tileActiveContent : t.tileInactiveContent);
                canvas.drawCircle(cx, h / 2f, rad, paint);
            } catch (Throwable t) {
                Log.e(ShoalQs.TAG, "flashlight: toggle draw", t);
            }
        }

        @Override
        public CharSequence getAccessibilityClassName() {
            return "android.widget.Switch";
        }

        @Override
        public void onInitializeAccessibilityNodeInfo(AccessibilityNodeInfo info) {
            super.onInitializeAccessibilityNodeInfo(info);
            info.setCheckable(true);
            info.setChecked(shown);
        }
    }

    // --- the level slider --------------------------------------------------------------------------------------------

    /**
     * The brightness block's look (ShoalBrightnessSlider: label row, then the 56 dp pill with One UI's slider fill) in
     * steps: 0 (off) .. levels, a dot at every step between the ends. A tap jumps, a drag follows the finger.
     */
    private final class Level extends View {
        private final float[] bounds = new float[2];
        private final Paint.FontMetrics metrics = new Paint.FontMetrics();
        private final Paint trackPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint fillPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint hairlinePaint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint tickPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint labelPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint valuePaint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Path trackPath = new Path(), fillRect = new Path(), fillPath = new Path();
        private final int touchSlop;

        Level(Context context) {
            super(context);
            touchSlop = ViewConfiguration.get(context).getScaledTouchSlop();
            labelPaint.setTypeface(ShoalTheme.text(500));
            valuePaint.setTypeface(ShoalTheme.mono(400));
            float scaled = context.getResources().getDisplayMetrics().scaledDensity;
            labelPaint.setTextSize(13f * scaled);
            valuePaint.setTextSize(12.5f * scaled);
            hairlinePaint.setStyle(Paint.Style.STROKE);
            setFocusable(true);
            setContentDescription(sliderLabel);
        }

        void restyle() {
            ShoalTheme t = panel.theme;
            trackPaint.setColor(t.brightnessTrack);
            fillPaint.setColor(t.brightnessFill);
            hairlinePaint.setStrokeWidth(Math.max(1f, ShoalPanelView.HAIRLINE * density));
            hairlinePaint.setColor(t.brightnessHairline);
            labelPaint.setColor(t.brightnessLabel);
            valuePaint.setColor(t.brightnessValue);
        }

        private float trackTop() {
            return (ShoalBrightnessSlider.ROW_HEIGHT + ShoalBrightnessSlider.ROW_GAP) * density;
        }

        private float trackHeight() {
            return ShoalBrightnessSlider.HEIGHT * density;
        }

        private float edge() {
            return trackHeight() / 2f;
        }

        private boolean rtl() {
            return getLayoutDirection() == LAYOUT_DIRECTION_RTL;
        }

        @Override
        protected void onSizeChanged(int w, int h, int ow, int oh) {
            super.onSizeChanged(w, h, ow, oh);
            float top = trackTop(), th = trackHeight();
            trackPath.reset();
            trackPath.addRoundRect(0f, top, w, top + th, th / 2f, th / 2f, Path.Direction.CW);
        }

        @Override
        protected void onDraw(Canvas canvas) {
            try {
                int w = getWidth();
                if (w <= 0) return;
                boolean rtl = rtl();
                int step = step();
                // the label row, as the brightness block's: label, 8 dp, value
                float rh = ShoalBrightnessSlider.ROW_HEIGHT * density, x = 4f * density, gap = 8f * density;
                String l = sliderLabel.toString(), v = valueText(step).toString();
                float lw = labelPaint.measureText(l), vw = valuePaint.measureText(v);
                labelPaint.getFontMetrics(metrics);
                float lb = rh / 2f - (metrics.ascent + metrics.descent) / 2f;
                valuePaint.getFontMetrics(metrics);
                float vb = rh / 2f - (metrics.ascent + metrics.descent) / 2f;
                if (rtl) {
                    canvas.drawText(l, w - x - lw, lb, labelPaint);
                    canvas.drawText(v, w - x - lw - gap - vw, vb, valuePaint);
                } else {
                    canvas.drawText(l, x, lb, labelPaint);
                    canvas.drawText(v, x + lw + gap, vb, valuePaint);
                }
                // the track
                float top = trackTop(), h = trackHeight(), edge = edge();
                canvas.drawPath(trackPath, trackPaint);
                float[] f = bounds;
                ShoalTrack.fill(ShoalTorchLevels.frac(step, levels), w, edge, rtl, f);
                if (f[1] > f[0]) {
                    fillRect.reset();
                    fillRect.addRect(f[0], top, f[1], top + h, Path.Direction.CW);
                    if (fillPath.op(trackPath, fillRect, Path.Op.INTERSECT)) canvas.drawPath(fillPath, fillPaint);
                }
                // a dot per step: dark on the light fill (the brightness sun's colour), the label colour on the track
                ShoalTheme t = panel.theme;
                for (int i = 0; i <= levels; i++) {
                    float tx = ShoalTrack.xOf(ShoalTorchLevels.frac(i, levels), w, edge, rtl);
                    boolean onFill = i < step;
                    if (i == step && step > 0) continue;       // the fill's own edge marks the chosen step
                    tickPaint.setColor(onFill ? t.brightnessAccentGraphic : ShoalColor.withAlpha(t.brightnessLabel, 0.5f));
                    canvas.drawCircle(tx, top + h / 2f, TICK * density, tickPaint);
                }
                float hw = hairlinePaint.getStrokeWidth() / 2f;
                canvas.drawRoundRect(hw, top + hw, w - hw, top + h - hw, h / 2f - hw, h / 2f - hw, hairlinePaint);
            } catch (Throwable t) {
                Log.e(ShoalQs.TAG, "flashlight: slider draw", t);
            }
        }

        @Override
        public boolean onTouchEvent(MotionEvent e) {
            try {
                switch (e.getActionMasked()) {
                    case MotionEvent.ACTION_DOWN:
                        model.down(e.getX(), e.getY(), trackTop());
                        break;
                    case MotionEvent.ACTION_MOVE:
                        model.move(e.getX(), e.getY(), touchSlop, getWidth(), edge(), rtl());
                        break;
                    case MotionEvent.ACTION_UP:
                        model.up(e.getX(), getWidth(), edge(), rtl());
                        break;
                    case MotionEvent.ACTION_CANCEL:
                        model.cancel();
                        break;
                    default:
                        break;
                }
                return true;
            } catch (Throwable t) {
                Log.e(ShoalQs.TAG, "flashlight: slider touch", t);
                return false;
            }
        }

        @Override
        public CharSequence getAccessibilityClassName() {
            return "android.widget.SeekBar";
        }

        @Override
        public void onInitializeAccessibilityNodeInfo(AccessibilityNodeInfo info) {
            super.onInitializeAccessibilityNodeInfo(info);
            try {
                info.setRangeInfo(new AccessibilityNodeInfo.RangeInfo(
                        AccessibilityNodeInfo.RangeInfo.RANGE_TYPE_INT, 0f, levels, step()));
                info.addAction(AccessibilityNodeInfo.AccessibilityAction.ACTION_SCROLL_FORWARD);
                info.addAction(AccessibilityNodeInfo.AccessibilityAction.ACTION_SCROLL_BACKWARD);
                info.addAction(AccessibilityNodeInfo.AccessibilityAction.ACTION_SET_PROGRESS);
            } catch (Throwable t) {
                Log.e(ShoalQs.TAG, "flashlight: accessibility info", t);
            }
        }

        @Override
        public boolean performAccessibilityAction(int action, Bundle args) {
            try {
                int target;
                if (action == AccessibilityNodeInfo.ACTION_SCROLL_FORWARD) {
                    target = step() + 1;
                } else if (action == AccessibilityNodeInfo.ACTION_SCROLL_BACKWARD) {
                    target = step() - 1;
                } else if (action == android.R.id.accessibilityActionSetProgress && args != null) {
                    target = Math.round(args.getFloat(AccessibilityNodeInfo.ACTION_ARGUMENT_PROGRESS_VALUE, step()));
                } else {
                    return super.performAccessibilityAction(action, args);
                }
                if (target > 0 && !usable()) return false;
                model.choose(target, true);
                return true;
            } catch (Throwable t) {
                Log.e(ShoalQs.TAG, "flashlight: accessibility action", t);
                return false;
            }
        }
    }
}
