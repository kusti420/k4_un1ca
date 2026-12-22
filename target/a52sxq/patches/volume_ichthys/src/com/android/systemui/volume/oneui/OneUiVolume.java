package com.android.systemui.volume.oneui;

import android.app.ActivityThread;
import android.content.Context;
import android.content.pm.PackageManager;
import android.os.PowerManager;
import android.util.Log;
import android.view.accessibility.AccessibilityManager;

import com.android.systemui.plugins.VolumeDialogController;
import com.android.systemui.volume.SamsungVolumeDialogImpl;
import com.android.systemui.volume.UiCombinedState;
import com.samsung.systemui.splugins.volume.VolumeInfraMediator;
import com.samsung.systemui.splugins.volume.VolumePanelState;

/**
 * Entry points of the smali hooks (customize.sh) and the plugin-scope graph (IchthysOS VolumeDialogPlugin /
 * VolumeDialogPluginComponent: callbacks, state, visibility, plugin view model).
 *
 * - init (end of SamsungVolumeDialogImpl.init): builds the graph on One UI's VolumeDialogController.
 * - onShowRequested (start of SamsungVolumeDialogImpl$callbacks$1.onShowRequested, before ACTION_PANEL_SHOW): with the
 *   switch on, the show is this dialog's, unless One UI must keep it (screen not interactive / AOD volume panel /
 *   a VolumeStar plugin: One UI's own path) or One UI would show nothing (its panel still animating, the Quick
 *   Settings volume bar or media output open while media, call or assistant is active: VolumePanelReducer's
 *   ACTION_PANEL_SHOW gate), in which case nothing shows at all.
 * - onPlaySound (start of SamsungVolumeDialogImpl$callbacks$1.onPlaySound): One UI plays the volume-key tone from its
 *   store, and only while its panel shows (VolumePanelReducer: !isShowing && isFromKey = no sound). With this dialog
 *   in charge the store never shows a panel, so the tone follows this dialog's visibility instead.
 * Any exception in this code turns the port off for the rest of the process (One UI's panel takes over again).
 * Switch: the runtime resource overlay com.android.systemui.theme.oneui6volume (K4_UN1CA Settings > UI settings);
 * SystemUI resolves volume_panel_shadow_padding to 36 dp only while it is enabled (stock 15 dp, used by nothing).
 */
public final class OneUiVolume {
    private static final String TAG = "VolumeDialog";
    private static final String SENTINEL = "volume_panel_shadow_padding";
    private static final float SENTINEL_ON_DP = 36f;

    private static Context sContext;
    private static VolumeDialogController sController;
    private static SamsungVolumeDialogImpl sSamsung;
    private static VolumeDialogCallbacksInteractor sCallbacks;
    private static VolumeDialogStateInteractor sState;
    private static VolumeDialogVisibilityInteractor sVisibility;
    private static VolumeDialogPluginViewModel sPlugin;
    private static boolean sFailed;
    private static int sSentinelId = -1;

    private OneUiVolume() {}

    /** SamsungVolumeDialogImpl.init(I, VolumeDialog$Callback), after One UI registered its own callbacks. */
    public static void init(Object samsungVolumeDialogImpl) {
        try {
            if (sCallbacks != null) return;
            SamsungVolumeDialogImpl impl = (SamsungVolumeDialogImpl) samsungVolumeDialogImpl;
            Context context = ActivityThread.currentApplication();
            if (context == null || impl.volumeController == null) return;
            sContext = context;
            sSamsung = impl;
            sController = impl.volumeController;
            sCallbacks = new VolumeDialogCallbacksInteractor(sController);
            sState = new VolumeDialogStateInteractor(sCallbacks, sController);
            sVisibility = new VolumeDialogVisibilityInteractor(sCallbacks, sController, sState,
                    context.getContentResolver(), context.getSystemService(AccessibilityManager.class),
                    OneUiVolume::oneUiSafetyWarningShowing);
            sPlugin = new VolumeDialogPluginViewModel(context, sVisibility);
        } catch (RuntimeException | LinkageError e) {
            fail(e);
        }
    }

    /** true = handled here (One UI's ACTION_PANEL_SHOW is skipped). */
    public static boolean onShowRequested(Object samsungVolumeDialogImpl, int reason, boolean keyguardLocked,
            int lockTaskModeState) {
        try {
            if (!ownsPanel()) return false;
            VolumePanelState s = oneUiStoreState();
            int active = sState.value().activeStream;
            if (s != null && (s.isAnimating() || s.isQpVolumeBarEnabled())) return true;
            if (UiCombinedState.isAnyOpenNow() && (active == SamsungStreams.STREAM_MUSIC
                    || active == SamsungStreams.STREAM_VOICE_CALL || active == SamsungStreams.STREAM_ASSISTANT)) {
                return true;
            }
            sCallbacks.dispatchShowRequested(reason, keyguardLocked, lockTaskModeState);
            return true;
        } catch (RuntimeException | LinkageError e) {
            fail(e);
            return false;
        }
    }

    /** -1 = no tone, 0 / 1 = the isFromKey One UI's store gets. */
    public static int onPlaySound(int stream, boolean fromKey) {
        try {
            if (!fromKey) return 0;
            if (!ownsPanel()) return 1;
            return isDialogVisible() ? 0 : -1;
        } catch (RuntimeException | LinkageError e) {
            fail(e);
            return fromKey ? 1 : 0;
        }
    }

    // Samsung keeps key-tone policy whenever it owns the panel, including VolumeStar and AOD.
    private static boolean ownsPanel() {
        return sCallbacks != null && isOn() && isInteractive()
                && !sController.isVolumeStarEnabled() && !sState.aodEnabled();
    }

    static boolean isOn() {
        if (sFailed || sContext == null) return false;
        try {
            if (sSentinelId == -1) {
                sSentinelId = sContext.getResources().getIdentifier(SENTINEL, "dimen", sContext.getPackageName());
            }
            if (sSentinelId == 0) return false;
            float px = sContext.getResources().getDimension(sSentinelId);
            float density = sContext.getResources().getDisplayMetrics().density;
            return isOnDp(px / density);
        } catch (RuntimeException e) {
            return false;
        }
    }

    /** The overlay's value (36 dp) and not One UI's (15 dp). */
    static boolean isOnDp(float dp) {
        return Math.abs(dp - SENTINEL_ON_DP) < 0.5f;
    }

    static boolean isDialogVisible() {
        return sVisibility != null && (sVisibility.isVisible() || (sPlugin != null && sPlugin.hasDialog()));
    }

    private static boolean isInteractive() {
        PowerManager pm = sContext.getSystemService(PowerManager.class);
        return pm == null || pm.isInteractive();
    }

    static VolumeInfraMediator infraMediator() {
        return sSamsung.volumePanel == null ? null : sSamsung.volumePanel.infraMediator;
    }

    static VolumePanelState oneUiStoreState() {
        try {
            return sSamsung.volumePanel.store.currentState;
        } catch (RuntimeException e) {
            return null;
        }
    }

    private static boolean oneUiSafetyWarningShowing() {
        VolumePanelState s = oneUiStoreState();
        return s != null && s.isShowingVolumeSafetyWarningDialog();
    }

    static VolumeDialogController controller() {
        return sController;
    }

    static VolumeDialogCallbacksInteractor callbacksInteractor() {
        return sCallbacks;
    }

    static VolumeDialogStateInteractor stateInteractor() {
        return sState;
    }

    static VolumeDialogVisibilityInteractor visibilityInteractor() {
        return sVisibility;
    }

    static boolean isTv() {
        return sContext != null && sContext.getPackageManager().hasSystemFeature(PackageManager.FEATURE_LEANBACK);
    }

    /** Runs r; an exception turns the port off for this process instead of crashing SystemUI. */
    static void safe(Runnable r) {
        if (sFailed) return;
        try {
            r.run();
        } catch (RuntimeException | LinkageError e) {
            fail(e);
        }
    }

    static void fail(Throwable t) {
        if (sFailed) return;
        sFailed = true;
        Log.e(TAG, "volume dialog failed, One UI's panel takes over", t);
        try {
            if (sPlugin != null) sPlugin.dismissNow();
            if (sController != null) sController.notifyVisible(false);
        } catch (RuntimeException ignored) {
        }
    }

    static void logError(String what, Throwable t) {
        Log.w(TAG, what, t);
    }
}
