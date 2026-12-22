package com.android.systemui.samsung.quicksetting.shoal;

import android.app.ActivityManager;
import android.content.BroadcastReceiver;
import android.content.ContentResolver;
import android.content.Intent;
import android.content.IntentFilter;
import android.content.Context;
import android.database.ContentObserver;
import android.net.Uri;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import android.os.SystemProperties;
import android.provider.Settings;
import android.util.Log;

/**
 * Keeps Samsung's shade in "together" mode (Settings.Secure split_quick_panel = 0) while the Shoal panel is attached:
 * the Shoal collapsed row lives in the together-mode panel (SecQuickQSPanel is GONE in separate mode) and the expanded
 * panel has only been used on the together path. The Settings switch writes 0 when it turns the panel on; this puts
 * it back when something changes it afterwards, and once at every attach.
 * <p>
 * Who can change it with Shoal on (read from the decoded SystemUI / SecSettings, One UI 9):
 * <ul>
 * <li>Samsung's own panel settings screen (QuickSettingSceneViewModel.setSplitMode) is not reachable: it is a scene of
 * the Compose panel Shoal replaces. Its outside entry point, PanelSettingsLaunchActivity (exported, action
 * com.android.systemui.qs.customize.SEARCH_PANEL_SETTINGS, the Settings search result "Quick panel settings"), still
 * runs: it opens the shade and calls SecQSPanelComposeAdapter.goToPanelSettingScene, which emits into a flow only the
 * Compose scene's view model collects, so the shade opens on Shoal and nothing else happens.</li>
 * <li>"Reset all settings" (QSPanelHost: QsResetSettingsManager appliers -> SettingsHelper.setPanelSplit(true)), Smart
 * Switch restore (QuickSettingBackUpRestoreInteractor), anything with WRITE_SECURE_SETTINGS (Good Lock QuickStar,
 * adb). These are what this class answers.</li>
 * <li>SecSettings has no other reference to the key than the Shoal switch.</li>
 * </ul>
 * PREV follows each user's own split setting. Settings toggles the global style from the owner account.
 * An inactive user's backup is restored when that user next returns to the Samsung panel. Main thread only.
 */
final class ShoalSplit {
    static final String SPLIT = "split_quick_panel";
    /** The Settings switch's copy of SPLIT from before the panel was turned on ("default" = it was unset). */
    static final String PREV = "k4_shoal_prev_split";
    private static final int OWNER = 0, USER_ALL = -1;
    /** Lets a writer finish what it is doing (the Settings switch turning the panel off writes the key, then restarts us). */
    private static final long SETTLE_MS = 300L;

    private ShoalSplit() {}

    private static ContentResolver resolver;
    private static ContentObserver observer;
    private static Handler handler;
    private static ShoalSplitRules rules;
    private static int rulesUser = -1;
    private static final Runnable CHECK = ShoalSplit::check;

    // Called once from watchStyle, including on the Samsung path after a style restart.
    static void watchUsers(Context app, boolean enabled) {
        try {
            app.registerReceiver(new BroadcastReceiver() {
                @Override
                public void onReceive(Context context, Intent intent) {
                    if (enabled) {
                        schedule(0);
                    } else {
                        restoreCurrent(context.getContentResolver());
                    }
                }
            }, new IntentFilter("android.intent.action.USER_SWITCHED"), Context.RECEIVER_NOT_EXPORTED);
        } catch (Throwable t) {
            Log.w(ShoalQs.TAG, "could not watch shade user", t);
        }
        if (!enabled) restore(app.getContentResolver());
    }

    /** The Shoal panel was attached. */
    static void start(Context context) {
        stop();
        try {
            resolver = context.getApplicationContext().getContentResolver();
            handler = new Handler(Looper.getMainLooper());
            rulesUser = -1;
            observer = new ContentObserver(handler) {
                @Override
                public void onChange(boolean selfChange) {
                    schedule(SETTLE_MS);
                }
            };
            Uri uri = Settings.Secure.getUriFor(SPLIT);
            try {
                ContentResolver.class.getMethod("registerContentObserver", Uri.class, boolean.class,
                        ContentObserver.class, int.class).invoke(resolver, uri, false, observer, USER_ALL);
            } catch (Throwable t) {
                resolver.registerContentObserver(uri, false, observer);
            }
            schedule(0);
        } catch (Throwable t) {
            Log.w(ShoalQs.TAG, "shade mode keeper not running", t);
        }
    }

    /** The Shoal panel was removed. */
    static void stop() {
        try {
            if (handler != null) handler.removeCallbacks(CHECK);
            if (resolver != null && observer != null) resolver.unregisterContentObserver(observer);
        } catch (Throwable t) {
            Log.w(ShoalQs.TAG, "shade mode keeper stop", t);
        }
        observer = null;
        resolver = null;
        handler = null;
        rules = null;
    }

    private static void schedule(long delay) {
        if (handler == null) return;
        handler.removeCallbacks(CHECK);
        handler.postDelayed(CHECK, delay);
    }

    private static void check() {
        try {
            if (resolver == null || ShoalQs.livePanel == null) return;
            // being turned off (the switch clears the property first): the value now written is the user's
            if (!ShoalQs.STYLE_ON.equals(SystemProperties.get(ShoalQs.PROP_STYLE, "")) || ShoalGuard.forcedOff(resolver)) return;
            int user = currentUser();
            if (user != rulesUser) {
                rules = new ShoalSplitRules();
                rulesUser = user;
            }
            String now = get(resolver, SPLIT, user);
            if (!ShoalSplitRules.isSplit(now)) return;
            long t = SystemClock.elapsedRealtime();
            if (!rules.mayCorrect(t)) {
                Log.w(ShoalQs.TAG, SPLIT + " keeps being changed to " + now + ": leaving it for "
                        + ShoalSplitRules.REST_MS / 1000 + " s");
                schedule(ShoalSplitRules.REST_MS + SETTLE_MS);
                return;
            }
            // Never replace a separate layout unless its restore value has been saved.
            String backup = now == null ? "default" : now;
            if (!put(resolver, PREV, backup, user) || !backup.equals(get(resolver, PREV, user))) return;
            if (!put(resolver, SPLIT, "0", user)) return;
            Log.i(ShoalQs.TAG, SPLIT + " was " + now + " with the IchthysOS quick panel on: put back to 0");
        } catch (Throwable t) {
            Log.w(ShoalQs.TAG, "shade mode keeper", t);
        }
    }

    /** Crash recovery must restore the owner's backup even if a different user is active. */
    static void restore(ContentResolver cr) {
        restoreCurrent(cr);
        restoreUser(cr, OWNER);
    }

    private static void restoreCurrent(ContentResolver cr) {
        try {
            int user = currentUser();
            if (user != OWNER) restoreUser(cr, user);
        } catch (Throwable t) {
            Log.w(ShoalQs.TAG, "could not resolve shade user", t);
        }
    }

    private static void restoreUser(ContentResolver cr, int user) {
        try {
            String prev = get(cr, PREV, user);
            if (prev == null) return;
            String current = get(cr, SPLIT, user);
            // Shoal only forces 0. A confirmed reset or split mode belongs to Samsung.
            String restored = ShoalSplitRules.isSplit(current) ? current : ShoalSplitRules.restored(prev);
            if (!java.util.Objects.equals(current, restored) && !put(cr, SPLIT, restored, user)) return;
            // A stale backup would overwrite the user's next choice on a later startup.
            // Retry one dropped deletion only while both values still match this restore.
            for (int attempt = 0; attempt < 2; attempt++) {
                if (!java.util.Objects.equals(restored, get(cr, SPLIT, user)) || !prev.equals(get(cr, PREV, user))) return;
                put(cr, PREV, null, user);
            }
        } catch (Throwable t) {
            Log.w(ShoalQs.TAG, "could not restore shade mode", t);
        }
    }

    // Resolve once per operation. USER_CURRENT could switch between a read and a write.
    // The resolver belongs to SystemUI, so falling back to it could change the owner's settings.
    private static int currentUser() throws ReflectiveOperationException {
        int user = (Integer) ActivityManager.class.getMethod("getCurrentUser").invoke(null);
        if (user < 0) throw new IllegalStateException("unknown current user");
        return user;
    }

    // getStringForUser collapses provider failure and reset to null. Only a
    // successful GET_secure with a null value confirms Samsung's default.
    private static String get(ContentResolver cr, String key, int user) {
        Bundle args = new Bundle();
        args.putInt("_user", user);
        Bundle result = cr.call(Settings.Secure.CONTENT_URI, "GET_secure", key, args);
        if (result == null || !result.containsKey("value")) {
            throw new IllegalStateException("Shade setting unavailable: " + key);
        }
        Object value = result.get("value");
        if (value != null && !(value instanceof String)) {
            throw new IllegalStateException("Invalid shade setting: " + key);
        }
        return (String) value;
    }

    private static boolean put(ContentResolver cr, String key, String value, int user) throws ReflectiveOperationException {
        return Boolean.TRUE.equals(Settings.Secure.class.getMethod("putStringForUser", ContentResolver.class, String.class,
                String.class, int.class).invoke(null, cr, key, value, user));
    }
}
