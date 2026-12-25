package com.android.systemui.samsung.quicksetting.shoal;

import android.content.Context;
import android.content.Intent;
import android.content.res.Resources;
import android.os.Vibrator;
import android.util.Log;
import android.view.HapticFeedbackConstants;
import android.view.View;

import com.android.systemui.Dependency;
import com.android.systemui.animation.ActivityTransitionAnimator;
import com.android.systemui.animation.Expandable;
import com.android.systemui.plugins.ActivityStarter;
import com.android.systemui.plugins.qs.DetailAdapter;
import com.android.systemui.plugins.qs.QSTile;
import com.android.systemui.qs.tileimpl.QSTileImpl;
import com.android.systemui.samsung.quicksetting.ui.details.DetailComposeRune;

import java.lang.reflect.Method;
import java.util.List;

/**
 * What a Shoal tile does when it is tapped or held, following Samsung's One UI 9 Compose tile (QuickTileKt):
 * <ul>
 * <li>A tile "has details" when it has a DetailAdapter or its spec is in DetailComposeRune.tilesList (Samsung opens
 * its Compose detail popup for those, via QuickSettingSceneViewModel.transitionToDetailScene).</li>
 * <li>That popup lives in Samsung's Quick Settings scene, which does not run in Shoal mode, and the legacy
 * SQSTileImpl.secondaryClick -> SCallback.onShowDetail route has no listener (only the old View panel's
 * SecQSDetailController registers one). So "open details" first opens IchthysOS's in-shade dialog for the tile
 * (ShoalDialogs: Internet, Bluetooth, Modes, Night Light, Extra dim), and only for other tiles the screen the detail
 * popup's Settings button leads to, through ActivityStarter, which dismisses the keyguard and collapses the shade.</li>
 * </ul>
 * Everything is guarded: a failure logs under ShoalQs and never leaves SystemUI.
 */
final class ShoalTileActions {
    /** Expandable.activityTransitionController's cuj, as QSTileImpl.handleLongClick passes it. */
    private static final int CUJ_QS_TILE = 0x20;
    /** Samsung's long-press vibration (QuickSettingSceneViewModel.doHapticFeedback, non-DC-motor branch). */
    private static final int SEP_HAPTIC_LONG_PRESS = 0x21;

    private static Method sVibrationIndex;
    private static boolean sVibrationIndexLooked;
    private static int sDcMotor = -1;

    private ShoalTileActions() {}

    // --- kinds ---------------------------------------------------------------------------------------------------

    /** Samsung's test for "label tap / long press opens the detail popup". */
    static boolean hasDetails(QSTile tile) {
        try {
            if (tile.getDetailAdapter() != null) return true;
        } catch (Throwable t) {
            Log.w(ShoalQs.TAG, "getDetailAdapter", t);
        }
        // Accessibility role queries can run outside the gesture handlers.
        String spec;
        try {
            spec = tile.getTileSpec();
        } catch (Throwable t) {
            Log.w(ShoalQs.TAG, "detail spec unavailable", t);
            return false;
        }
        if (spec == null) return false;
        try {
            List<?> list = DetailComposeRune.tilesList;
            if (list != null) return list.contains(spec);
        } catch (Throwable t) {
            Log.w(ShoalQs.TAG, "DetailComposeRune", t);
        }
        // DetailComposeRune.tilesList as of One UI 9
        return spec.equals("Wifi") || spec.equals("Bluetooth") || spec.equals("Flashlight")
                || spec.equals("RotationLock") || spec.equals("ScreenPrivacy");
    }

    // --- actions -------------------------------------------------------------------------------------------------

    /** Toggle (Samsung's icon tap / one-cell tap). */
    static void click(View v, QSTile tile) {
        try {
            Log.d(ShoalQs.TAG, "click " + tile.getTileSpec());
            tile.click(expandable(v));
        } catch (Throwable t) {
            Log.e(ShoalQs.TAG, "click failed", t);
        }
    }

    /** Samsung's label tap on a wide tile without details: the tile's own secondary click (mobile data, etc.). */
    static void secondaryClick(View v, QSTile tile) {
        try {
            Log.d(ShoalQs.TAG, "secondary click " + tile.getTileSpec());
            tile.secondaryClick(expandable(v));
        } catch (Throwable t) {
            Log.e(ShoalQs.TAG, "secondary click failed", t);
        }
    }

    /**
     * Details of a tile that has them. Like Samsung: a tile whose details are unavailable right now (e.g. the
     * flashlight while the camera holds it) gets doDetailUnavailableAction (its toast) instead. Otherwise the screen
     * behind the detail popup: the DetailAdapter's settings intent first, then the tile's long-click intent.
     * A physical hold can fall back to a plugin's own long press. The accessibility Details action
     * only opens details or settings. Never turn a failed launch into a toggle.
     */
    static boolean openDetails(View v, QSTile tile, boolean accessibility) {
        String spec = tile.getTileSpec();
        try {
            if (!tile.isDetailAvailable()) {
                Log.d(ShoalQs.TAG, "details unavailable " + spec);
                tile.doDetailUnavailableAction();
                return true;        // Samsung's message (a toast) is what opened
            }
        } catch (Throwable t) {
            Log.w(ShoalQs.TAG, "isDetailAvailable: " + spec, t);
            if (accessibility) return false;
        }
        // IchthysOS's in-shade dialogs first (ShoalDialogs), then the screen behind One UI's detail popup
        if (ShoalDialogs.longPress(v, tile)) return true;
        Intent intent = adapterIntent(tile);
        if (intent == null) intent = longClickIntent(tile);
        if (intent == null) intent = knownSettings(spec);
        if (intent != null && start(v, tile, intent, "details")) return true;
        return !accessibility && longClickFallback(v, tile);
    }

    /** Long press: the tile's settings (Samsung's QSTileImpl.handleLongClick), through ActivityStarter. */
    static boolean openSettings(View v, QSTile tile) {
        // IchthysOS's in-shade dialogs (Do not disturb, Eye comfort, Extra dim, ...) before the settings screen
        if (ShoalDialogs.longPress(v, tile)) return true;
        Intent intent = longClickIntent(tile);
        if (intent == null) intent = adapterIntent(tile);
        if (intent == null) intent = knownSettings(tile.getTileSpec());
        if (intent != null && start(v, tile, intent, "settings")) return true;
        return longClickFallback(v, tile);
    }

    /**
     * Samsung's Wi-Fi / Bluetooth tiles reach their list only through the Compose detail popup, which Shoal does not
     * run, and they expose no long-click intent. So the panel would have no way to the network / device list. Fall
     * back to the system settings screen for the detail tiles whose action is a well-known one.
     */
    private static Intent knownSettings(String spec) {
        if (spec == null) return null;
        String action;
        switch (spec) {
            case "Wifi": action = android.provider.Settings.ACTION_WIFI_SETTINGS; break;
            case "Bluetooth": action = android.provider.Settings.ACTION_BLUETOOTH_SETTINGS; break;
            default: return null;
        }
        return new Intent(action).addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
    }

    /**
     * No intent we can read (a tile that is not a QSTileImpl, or one without a settings screen): hand the long press to
     * the tile. For a tile with details that would end in SQSTileImpl's dead showDetail route, so it is not done there.
     */
    private static boolean longClickFallback(View v, QSTile tile) {
        String spec = tile.getTileSpec();
        if (tile instanceof QSTileImpl && hasDetails(tile)) {
            Log.w(ShoalQs.TAG, "long click: " + spec + " has neither a settings intent nor a usable detail");
            return false;
        }
        try {
            Log.d(ShoalQs.TAG, "long click " + spec);
            tile.longClick(expandable(v));
            return true;
        } catch (Throwable t) {
            Log.e(ShoalQs.TAG, "long click failed: " + spec, t);
            return false;
        }
    }

    private static Intent longClickIntent(QSTile tile) {
        if (!(tile instanceof QSTileImpl)) return null;
        try {
            return ((QSTileImpl) tile).getLongClickIntent();
        } catch (Throwable t) {
            Log.w(ShoalQs.TAG, "getLongClickIntent", t);
            return null;
        }
    }

    private static Intent adapterIntent(QSTile tile) {
        try {
            DetailAdapter a = tile.getDetailAdapter();
            return a != null ? a.getSettingsIntent() : null;
        } catch (Throwable t) {
            Log.w(ShoalQs.TAG, "detail settings intent", t);
            return null;
        }
    }

    /** The tile's ActivityStarter, else SystemUI's (Dependency); null when neither can be reached. */
    static ActivityStarter starter(QSTile tile) {
        ActivityStarter starter = null;
        try {
            if (tile instanceof QSTileImpl) starter = ((QSTileImpl) tile).mActivityStarter;
        } catch (Throwable t) {
            Log.w(ShoalQs.TAG, "tile activity starter", t);
        }
        if (starter == null) {
            try {
                Dependency d = Dependency.sDependency;
                Object o = d != null ? d.getDependencyInner(ActivityStarter.class) : null;
                if (o instanceof ActivityStarter) starter = (ActivityStarter) o;
            } catch (Throwable t) {
                Log.w(ShoalQs.TAG, "Dependency ActivityStarter", t);
            }
        }
        return starter;
    }

    /** {@link #start} for callers outside this class (ShoalDialogs). */
    static boolean startIntent(View v, QSTile tile, Intent intent, String why) {
        return start(v, tile, intent, why);
    }

    /** As QSTileImpl.handleLongClick: postStartActivityDismissingKeyguard (dismissShade = true) with the launch animation. */
    private static boolean start(View v, QSTile tile, Intent intent, String why) {
        ActivityStarter starter = starter(tile);
        if (starter == null) {
            Log.e(ShoalQs.TAG, why + ": no ActivityStarter");
            return false;
        }
        ActivityTransitionAnimator.Controller controller = null;
        try {
            Expandable e = expandable(v);
            if (e != null) controller = e.activityTransitionController(Integer.valueOf(CUJ_QS_TILE));
        } catch (Throwable t) {
            Log.w(ShoalQs.TAG, "launch animation unavailable: " + why, t);
        }
        try {
            Log.d(ShoalQs.TAG, why + " -> " + intent);
            starter.postStartActivityDismissingKeyguard(intent, 0, controller);
            return true;
        } catch (Throwable t) {
            Log.e(ShoalQs.TAG, why + " start failed", t);
            return false;
        }
    }

    static Expandable expandable(View v) {
        try {
            // The Expandable Samsung's Compose tile hands over is tied to its composable; for a View the same class
            // has the fromView factory (needs a LaunchableView, which ShoalTileView is).
            return Expandable.Companion.fromView(v);
        } catch (Throwable t) {
            Log.w(ShoalQs.TAG, "Expandable.fromView", t);
            return null;
        }
    }

    // --- feedback ------------------------------------------------------------------------------------------------

    /**
     * Samsung's long-press haptic (QuickSettingSceneViewModel.doHapticFeedback): LONG_PRESS on a DC-motor device,
     * otherwise SEP vibration index 0x21. Both SEP calls go through reflection (android.jar has neither).
     */
    static void longPressHaptic(View v) {
        try {
            int constant = HapticFeedbackConstants.LONG_PRESS;
            if (!dcMotor(v.getContext())) {
                Method m = vibrationIndex();
                if (m != null) constant = (Integer) m.invoke(null, SEP_HAPTIC_LONG_PRESS);
            }
            v.performHapticFeedback(constant);
        } catch (Throwable t) {
            try {
                v.performHapticFeedback(HapticFeedbackConstants.LONG_PRESS);
            } catch (Throwable ignored) {
            }
        }
    }

    /**
     * A short tick of the panel. A DC motor (type 1) has no effect for any constant but LONG_PRESS and 50132: the server
     * (HapticFeedbackVibrationProvider) drops the rest. LONG_PRESS is there the tap One UI uses for keys and buttons
     * (index 100), as long as the touch vibration intensity asks for, and silent with touch feedback off.
     */
    static void tick(View v, int constant) {
        v.performHapticFeedback(dcMotor(v.getContext()) ? HapticFeedbackConstants.LONG_PRESS : constant);
    }

    private static synchronized Method vibrationIndex() {
        if (!sVibrationIndexLooked) {
            sVibrationIndexLooked = true;
            try {
                sVibrationIndex = HapticFeedbackConstants.class.getMethod("semGetVibrationIndex", int.class);
            } catch (Throwable t) {
                Log.w(ShoalQs.TAG, "no semGetVibrationIndex", t);
            }
        }
        return sVibrationIndex;
    }

    static synchronized boolean dcMotor(Context c) {
        if (sDcMotor < 0) {
            sDcMotor = 0;
            try {
                Object vib = c.getSystemService(Context.VIBRATOR_SERVICE);
                if (vib instanceof Vibrator) {
                    Object type = Vibrator.class.getMethod("semGetSupportedVibrationType").invoke(vib);
                    if (type instanceof Integer && (Integer) type == 1) sDcMotor = 1;
                }
            } catch (Throwable t) {
                Log.w(ShoalQs.TAG, "semGetSupportedVibrationType", t);
            }
        }
        return sDcMotor == 1;
    }

    // --- accessibility -------------------------------------------------------------------------------------------

    /**
     * "On" / "Off" / "Unavailable" the way SystemUI words it: QSTile.State.getStateText with the tile's
     * tile_states_&lt;spec&gt; array (tile_states_default when the tile has none). Empty for non-boolean active tiles.
     */
    static CharSequence stateText(Context c, QSTile tile, QSTile.State s) {
        if (s == null) return null;
        try {
            Resources res = c.getResources();
            String pkg = c.getPackageName();
            int id = 0;
            String spec = tile.getTileSpec();
            if (spec != null && spec.indexOf('(') < 0 && spec.indexOf('/') < 0) {
                id = res.getIdentifier("tile_states_" + spec, "array", pkg);
            }
            if (id == 0) id = res.getIdentifier("tile_states_default", "array", pkg);
            if (id == 0) return null;
            return s.getStateText(id, res);
        } catch (Throwable t) {
            return null;
        }
    }
}
