package com.android.systemui.samsung.quicksetting.shoal;

import android.app.Dialog;
import android.app.KeyguardManager;
import android.content.Context;
import android.content.Intent;
import android.os.UserHandle;
import android.os.UserManager;
import android.util.Log;
import android.view.View;

import com.android.systemui.Dependency;
import com.android.systemui.animation.Expandable;
import com.android.systemui.plugins.ActivityStarter;
import com.android.systemui.plugins.qs.QSTile;

import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.util.HashMap;

/**
 * The long-press dialogs IchthysOS opens over the shade (ShoalTileGrid.kt:661-678 circle, :514-523 pill; the shade
 * stays open), on One UI. Owner 2026-11-22: a tap always toggles, so on both the pill and the circle the long press is
 * where these live.
 * <ul>
 * <li>Wi-Fi and mobile data: the AOSP Internet dialog (WifiTileUserActionInteractor.kt:63-72,
 * MobileDataTileUserActionInteractor.kt:70-79), which One UI's SystemUI still builds: InternetDialogManager
 * .create(canConfigMobileData, canConfigWifi, expandable) from the Dagger component (Samsung's own tiles do not keep
 * it).</li>
 * <li>Bluetooth: One UI has no AOSP Bluetooth tile dialog (no BluetoothDetailsContentViewModel), so Samsung's own
 * Bluetooth detail view (SBluetoothTile's BluetoothDetailAdapter, what its legacy detail panel shows) in a SystemUI
 * dialog: {@link ShoalDetailDialog}.</li>
 * <li>Do not disturb: the AOSP Modes dialog (ModesTile.kt:112-117), ModesDialogDelegate.createDialog() from the Dagger
 * component.</li>
 * <li>Eye comfort shield (Night Light) and Extra dim: the IchthysOS slider dialogs (NightLightDialogDelegate,
 * ExtraDimDialogDelegate), which One UI does not have, rebuilt on One UI's own settings: {@link ShoalColorDialogs}.</li>
 * <li>Auto rotate: its settings screen (RotationLockTile.java:130-132).</li>
 * </ul>
 * Locked phone: the network and device lists follow One UI's rule for its own detail popups
 * (QuickSettingSceneViewModel.transitionToDetailScene): with "Lock network and security" on (SettingsHelper
 * .isLockFunctionsEnabled) and a secure keyguard the user cannot skip, the dialog opens after the unlock
 * (ActivityStarter.postQSRunnableDismissingKeyguard, which keeps the shade open); otherwise over the keyguard, as
 * IchthysOS does. Everything is guarded: false = nothing opened, the caller falls back to the old route.
 */
final class ShoalDialogs {
    /** Samsung's tile specs (sec_quick_settings_tiles_stock). */
    static final String WIFI = "Wifi", MOBILE_DATA = "MobileData", BLUETOOTH = "Bluetooth", DND = "Dnd",
            EYE_COMFORT = "BlueLightFilter", EXTRA_DIM = "ReduceBrightColors", ROTATION = "RotationLock";

    private ShoalDialogs() {}

    /** Whether {@link #longPress} has a dialog (or screen) of the reference's for this spec. */
    static boolean handles(String spec) {
        return WIFI.equals(spec) || MOBILE_DATA.equals(spec) || BLUETOOTH.equals(spec) || DND.equals(spec)
                || "dnd".equals(spec) || EYE_COMFORT.equals(spec) || EXTRA_DIM.equals(spec) || ROTATION.equals(spec);
    }

    /** The reference's long press for {@code tile}. True: something opened (or opens after the unlock). */
    static boolean longPress(View v, QSTile tile) {
        String spec;
        try {
            spec = tile.getTileSpec();
        } catch (Throwable t) {
            return false;
        }
        if (spec == null || !handles(spec)) return false;
        try {
            switch (spec) {
                case WIFI:
                case MOBILE_DATA:
                    return gated(v, () -> internet(v));
                case BLUETOOTH:
                    return gated(v, () -> ShoalDetailDialog.show(v, tile));
                case DND:
                case "dnd":
                    return modes(v);
                case EYE_COMFORT:
                    return ShoalColorDialogs.nightLight(v, tile);
                case EXTRA_DIM:
                    return ShoalColorDialogs.extraDim(v, tile);
                case ROTATION:
                    return ShoalTileActions.startIntent(v, tile,
                            new Intent("android.settings.AUTO_ROTATE_SETTINGS").addFlags(Intent.FLAG_ACTIVITY_NEW_TASK),
                            "auto rotate settings");
                default:
                    return false;
            }
        } catch (Throwable t) {
            Log.e(ShoalQs.TAG, "dialog for " + spec + " failed", t);
            return false;
        }
    }

    // --- three-state taps -----------------------------------------------------------------------------------------------

    /** UiModeManager night modes (MODE_NIGHT_AUTO 0, NO 1, YES 2, CUSTOM 3). */
    private static final int NIGHT_AUTO = 0, NIGHT_NO = 1, NIGHT_YES = 2, NIGHT_CUSTOM = 3;
    /** The dark theme's last schedule (UiModeNightTileUserActionInteractor.kt:84-111 remembers it), AUTO until one. */
    // SystemUI survives foreground user changes. Taps run on the main thread.
    private static final HashMap<Integer, Long> sCustomSchedules = new HashMap<>();

    /**
     * The reference's taps that are not a plain toggle: Eye comfort toggles the master. Dark theme cycles Off -> On ->
     * Scheduled -> Off (NightDisplayTileUserActionInteractor.kt:46-52, UiModeNightTileUserActionInteractor.kt:52-70).
     * True: handled here (the caller does not click the tile).
     */
    static boolean cycleTap(View v, QSTile tile) {
        String spec;
        try {
            spec = tile.getTileSpec();
        } catch (Throwable t) {
            return false;
        }
        try {
            if (EYE_COMFORT.equals(spec)) {
                DialogUser user = DialogUser.capture(v.getContext());
                if (user == null) return false;
                int mode = ShoalColorDialogs.eyeComfortMode(user.context.getContentResolver());
                if (!user.active()) return true;
                ShoalColorDialogs.eyeComfortSetMode(v, tile, mode == ShoalSteps.MODE_OFF ? ShoalSteps.MODE_ON : ShoalSteps.MODE_OFF, user, null);
                return true;
            }
            if ("UiModeNight".equals(spec)) {
                // Inactive can still mean blocked. Let Samsung's click explain why, including
                // when a changed tile implementation no longer exposes the guards we know.
                if (!nightChangeAllowed(tile)) return false;
                android.app.UiModeManager um = v.getContext().getSystemService(android.app.UiModeManager.class);
                if (um == null) return false;
                DialogUser user = DialogUser.capture(v.getContext());
                if (user == null) return false;
                int now = um.getNightMode();
                int mode = now == NIGHT_AUTO || now == NIGHT_CUSTOM ? ShoalSteps.MODE_SCHEDULED
                        : now == NIGHT_YES ? ShoalSteps.MODE_ON : ShoalSteps.MODE_OFF;
                if (!user.active()) return true; // do not replay this tap for the new user
                if (now == NIGHT_CUSTOM) sCustomSchedules.put(user.id, user.serial);
                if (now == NIGHT_AUTO) sCustomSchedules.remove(user.id);
                int next = ShoalSteps.nextNightMode(mode);
                um.setNightMode(next == ShoalSteps.MODE_ON ? NIGHT_YES : next == ShoalSteps.MODE_OFF ? NIGHT_NO
                        : Long.valueOf(user.serial).equals(sCustomSchedules.get(user.id)) ? NIGHT_CUSTOM : NIGHT_AUTO);
                return true;
            }
        } catch (Throwable t) {
            Log.w(ShoalQs.TAG, "three-state tap " + spec + ": the tile's own click instead", t);
        }
        return false;
    }

    // --- the dialogs -------------------------------------------------------------------------------------------------

    interface Opener {
        boolean open();
    }

    /** Same Knox settings restriction used by UiModeNightTile and BlueLightFilterTile. */
    private static boolean settingsAllowed(QSTile tile) throws ReflectiveOperationException {
        if (tile != null) {
            QSTile.State state = tile.getState();
            if (state == null || state.state == 0 || state.disabledByPolicy) return false;
        }
        Object monitor = dependency("com.android.systemui.knox.KnoxStateMonitor");
        return monitor != null && Boolean.FALSE.equals(monitor.getClass()
                .getMethod("isBlockedEdmSettingsChange$1").invoke(monitor));
    }

    private static boolean nightChangeAllowed(QSTile tile) throws ReflectiveOperationException {
        Class<?> type = tile.getClass();
        return settingsAllowed(tile)
                && Boolean.FALSE.equals(type.getMethod("isPowerSavingAndTurnOnDarkModeEnabled").invoke(tile))
                && !type.getField("mIsNeedToBlockOnClick").getBoolean(tile)
                && Boolean.TRUE.equals(type.getMethod("canChangeNightMode").invoke(tile));
    }

    private static final int DENIED = 0, READY = 1, UNLOCK = 2;

    // A Shoal schedule write can change the next activation without clicking Samsung's tile.
    // The brightness pill can also exist without a tile. Check before any direct edit.
    private static int eyeAccess(Context scoped, QSTile tile) {
        try {
            if (!settingsAllowed(tile)) return DENIED;
            KeyguardManager km = scoped.getSystemService(KeyguardManager.class);
            if (km == null) return DENIED;
            return km.isKeyguardLocked() && km.isDeviceLocked() && lockFunctions() ? UNLOCK : READY;
        } catch (Throwable t) {
            Log.w(ShoalQs.TAG, "eye comfort access", t);
            return DENIED;
        }
    }

    static boolean eyeReady(DialogUser user, QSTile tile) {
        return user.active() && eyeAccess(user.context, tile) == READY;
    }

    /** SystemUI outlives switches. A removed user's integer ID can later refer to another account. */
    static final class DialogUser {
        final int id;
        final long serial;
        final UserHandle handle;
        final Context context;
        private final UserManager manager;

        private DialogUser(int id, long serial, UserHandle handle, UserManager manager, Context context) {
            this.id = id;
            this.serial = serial;
            this.handle = handle;
            this.manager = manager;
            this.context = context;
        }

        private static int currentUser() throws ReflectiveOperationException {
            return (Integer) android.app.ActivityManager.class.getMethod("getCurrentUser").invoke(null);
        }

        static DialogUser capture(Context c) {
            try {
                int id = currentUser();
                if (id < 0) return null;
                UserHandle handle = (UserHandle) UserHandle.class.getMethod("of", int.class).invoke(null, id);
                UserManager manager = c.getSystemService(UserManager.class);
                long serial = manager.getSerialNumberForUser(handle);
                if (serial < 0) return null;
                Context scoped = (Context) Context.class.getMethod("createContextAsUser", UserHandle.class, int.class)
                        .invoke(c, handle, 0);
                return scoped == null ? null : new DialogUser(id, serial, handle, manager, scoped);
            } catch (Throwable t) {
                Log.w(ShoalQs.TAG, "dialog user", t);
                return null;
            }
        }

        boolean sameAccount() {
            try {
                return serial == manager.getSerialNumberForUser(handle);
            } catch (Throwable t) {
                return false;
            }
        }

        boolean active() {
            try {
                return currentUser() == id && sameAccount();
            } catch (Throwable t) {
                return false;
            }
        }
    }

    interface EyeAction {
        boolean open(DialogUser user);
    }

    static boolean requestEyeChange(DialogUser user, QSTile tile, EyeAction action) {
        if (user == null) return false;
        int access = eyeAccess(user.context, tile);
        if (access == READY) return user.active() && action.open(user);
        if (access != UNLOCK) return false;
        try {
            ActivityStarter starter = ShoalTileActions.starter(tile);
            if (starter == null) return false;
            starter.postQSRunnableDismissingKeyguard(() -> {
                try {
                    if (eyeReady(user, tile)) action.open(user);
                } catch (Throwable t) {
                    Log.w(ShoalQs.TAG, "eye comfort after unlock", t);
                }
            });
            return true;
        } catch (Throwable t) {
            Log.w(ShoalQs.TAG, "eye comfort unlock", t);
            return false;
        }
    }

    /** One UI's lock rule for its network / device popups (see the class comment). */
    private static boolean gated(View v, Opener opener) {
        DialogUser user = DialogUser.capture(v.getContext());
        if (user == null) return false;
        Context c = user.context;
        boolean needsUnlock;
        try {
            KeyguardManager km = c.getSystemService(KeyguardManager.class);
            if (km == null) return false;
            needsUnlock = km.isKeyguardLocked() && km.isDeviceLocked() && lockFunctions();
        } catch (Throwable t) {
            Log.w(ShoalQs.TAG, "dialog: keyguard state", t);
            return false;
        }
        if (!needsUnlock) return user.active() && opener.open();
        ActivityStarter starter = ShoalTileActions.starter(null);
        if (starter == null) return false;
        try {
            starter.postQSRunnableDismissingKeyguard(() -> {
                try {
                    if (!user.active()) return;
                    KeyguardManager km = c.getSystemService(KeyguardManager.class);
                    if (km == null || (km.isKeyguardLocked() && km.isDeviceLocked() && lockFunctions())) return;
                    opener.open();
                } catch (Throwable t) {
                    Log.e(ShoalQs.TAG, "dialog after unlock", t);
                }
            });
            return true;
        } catch (Throwable t) {
            Log.e(ShoalQs.TAG, "dialog: unlock first", t);
            return false;
        }
    }

    /** SettingsHelper.isLockFunctionsEnabled (Settings lock_function_val, One UI's "Lock network and security"). */
    private static boolean lockFunctions() {
        try {
            Object helper = dependency("com.android.systemui.util.SettingsHelper");
            if (helper == null) return true;        // unknown: the safe side
            Object on = Class.forName("com.android.systemui.util.SettingsHelper").getMethod("isLockFunctionsEnabled")
                    .invoke(helper);
            return !(on instanceof Boolean) || (Boolean) on;
        } catch (Throwable t) {
            Log.w(ShoalQs.TAG, "isLockFunctionsEnabled", t);
            return true;
        }
    }

    /** The AOSP Internet dialog (Wi-Fi list, mobile data, airplane mode), above the status bar. */
    private static boolean internet(View v) {
        Object mgr = provided("internetDialogManagerProvider");
        if (mgr == null) return false;
        // Use SystemUI's tracked user, admin status and Wi-Fi service availability.
        Object access = provided("provideAccessPointControllerImplProvider");
        boolean mobile = canConfigure(access, "canConfigMobileData");
        boolean wifi = canConfigure(access, "canConfigWifi");
        try {
            Method create = Class.forName("com.android.systemui.qs.tiles.dialog.InternetDialogManager")
                    .getMethod("create", boolean.class, boolean.class, Expandable.class);
            try {
                create.invoke(mgr, mobile, wifi, ShoalTileActions.expandable(v));
            } catch (Throwable animated) {
                // the launch animation needs a view the animator can ghost; the dialog itself does not
                Log.w(ShoalQs.TAG, "internet dialog from the tile failed, plain show", animated);
                create.invoke(mgr, mobile, wifi, null);
            }
            Log.i(ShoalQs.TAG, "internet dialog");
            return true;
        } catch (Throwable t) {
            Log.e(ShoalQs.TAG, "internet dialog", t);
            return false;
        }
    }

    private static boolean canConfigure(Object controller, String method) {
        if (controller == null) return false;
        try {
            return Boolean.TRUE.equals(controller.getClass().getMethod(method).invoke(controller));
        } catch (Throwable t) {
            Log.w(ShoalQs.TAG, "internet dialog: " + method, t);
            return false;
        }
    }

    /** The AOSP Modes dialog (Do not disturb and the other modes). */
    private static boolean modes(View v) {
        Object delegate = provided("modesDialogDelegateProvider");
        if (delegate == null) return false;
        try {
            Object d = Class.forName("com.android.systemui.statusbar.policy.ui.dialog.ModesDialogDelegate")
                    .getMethod("createDialog").invoke(delegate);
            if (!(d instanceof Dialog)) return false;
            ((Dialog) d).show();
            Log.i(ShoalQs.TAG, "modes dialog");
            return true;
        } catch (Throwable t) {
            Log.e(ShoalQs.TAG, "modes dialog", t);
            return false;
        }
    }

    // --- SystemUI's objects ------------------------------------------------------------------------------------------

    private static final HashMap<String, Field> FIELDS = new HashMap<>();

    /**
     * {@code Provider.get()} of a provider field of SystemUI's Dagger component (DaggerReferenceGlobalRootComponent
     * $ReferenceSysUIComponentImpl, reached as SystemUIAppComponentFactoryBase.systemUIInitializer.getSysUIComponent());
     * the names are checked in customize.sh. Null when anything is missing.
     */
    /** SystemUI's Dagger component, null when it cannot be reached. */
    static Object component() {
        try {
            Object init = Class.forName("com.android.systemui.SystemUIAppComponentFactoryBase")
                    .getField("systemUIInitializer").get(null);
            if (init == null) return null;
            // through the public declaring class (the initializer itself may be a non-public subclass)
            return Class.forName("com.android.systemui.SystemUIInitializer").getMethod("getSysUIComponent").invoke(init);
        } catch (Throwable t) {
            Log.e(ShoalQs.TAG, "SystemUI component", t);
            return null;
        }
    }

    static Object provided(String field) {
        try {
            Object comp = component();
            if (comp == null) return null;
            Field f;
            synchronized (FIELDS) {
                f = FIELDS.get(field);
                if (f == null) {
                    f = comp.getClass().getField(field);
                    FIELDS.put(field, f);
                }
            }
            Object provider = f.get(comp);
            // dagger.internal.Provider extends javax.inject.Provider (an interface call, whatever the class)
            return provider instanceof javax.inject.Provider ? ((javax.inject.Provider<?>) provider).get() : null;
        } catch (Throwable t) {
            Log.e(ShoalQs.TAG, "SystemUI component: " + field, t);
            return null;
        }
    }

    /** Dependency.get(class name), null when absent. */
    static Object dependency(String className) {
        try {
            Dependency d = Dependency.sDependency;
            return d != null ? d.getDependencyInner(Class.forName(className)) : null;
        } catch (Throwable t) {
            Log.w(ShoalQs.TAG, "Dependency " + className, t);
            return null;
        }
    }
}
