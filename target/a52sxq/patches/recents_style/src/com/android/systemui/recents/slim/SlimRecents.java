package com.android.systemui.recents.slim;

import android.app.ActivityManager;
import android.app.KeyguardManager;
import android.content.Context;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemProperties;
import android.util.Log;

import com.android.systemui.recents.Recents;

/**
 * Entry point of the optional Slim Recents panel (patch recents_style). Recents.toggleRecentApps(), where SystemUI
 * handles the Recents key, asks {@link #toggle} first: true = the panel took the key, false = Samsung's code runs
 * as before (One UI Home's recents through the launcher proxy).
 *
 * Thread: on One UI 9 CommandQueue.toggleRecentApps posts the callbacks to Dependency.NAVBAR_BG_HANDLER
 * (BasicRune.NAVBAR_PERFORMANCE_TUNING), a background thread; AOSP's path is CommandQueue.H on the main looper. So the
 * decision is taken on whatever thread calls (a property read and two binder calls) and the panel itself is always
 * toggled on the main thread.
 *
 * False whenever persist.sys.recents_style is not "slim", and for the rest
 * of this SystemUI process once anything in the panel has thrown. Every false is logged with its reason.
 */
public final class SlimRecents {
    private static final String TAG = "SlimRecents";

    private static final Handler sMain = new Handler(Looper.getMainLooper());
    /** Main thread only. */
    private static SlimPanel sPanel;
    /**
     * The panel is up, or a press asked for it and the main thread has not run that yet. Written by the deciding
     * thread at once (so a second press right behind the first one, on the same background thread, already sees
     * it) and by the main thread whenever the panel opens or starts to close.
     */
    private static volatile boolean sOpen;
    private static volatile boolean sBroken;
    /** The open panel shows the "unpin" message instead of the cards: the next press only closes it. */
    private static volatile boolean sRestricted;
    private static volatile Object sRecents;

    /** ACTION_CLOSE_SYSTEM_DIALOGS reason of the Recents key (RecentController.SYSTEM_DIALOG_REASON_RECENT_APPS). */
    static final String REASON_RECENTS = "recentapps";
    /** strings.xml slim_recent_keyguard / slim_recent_pinned. */
    static final String KEYGUARD = "Unlock your device to view recents", PINNED = "Unpin the screen to view recents";
    /** The message of the restricted panel the last press asked for. */
    private static volatile String sMessage;

    private static final int OPEN = 1, PREVIOUS = 2, CLOSE = 3, OPEN_RESTRICTED = 4;

    private SlimRecents() {}

    private static boolean no(String why) {
        Log.d(TAG, "toggle: One UI recents (" + why + ")");
        return false;
    }

    public static boolean toggle(Recents recents) {
        try {
            if (sBroken) return no("the panel failed earlier in this SystemUI process");
            String style = SystemProperties.get(SlimLogic.PROP, "");
            if (!SlimLogic.enabled(style)) {
                if (sOpen) post(null, CLOSE);
                return no(SlimLogic.PROP + "=\"" + style + "\"");
            }
            if (recents == null || recents.mContext == null) return no("no context");
            final Context c = recents.mContext;
            sRecents = recents;
            if (sOpen && sRestricted) {
                // the original would try the previous app here, which the lock screen / lock task refuses anyway
                sOpen = false;
                Log.d(TAG, "toggle: the \"" + sMessage + "\" panel closes");
                post(c, CLOSE);
                return true;
            }
            if (SlimLogic.press(sOpen) == SlimLogic.PRESS_PREVIOUS) {
                // RecentController.toggle on an open panel: openLastAppPanelToggle + hideRecents
                sOpen = false;
                Log.d(TAG, "toggle: previous app, panel closes (thread " + Thread.currentThread().getName() + ")");
                post(c, PREVIOUS);
                return true;
            }
            // RecentController.showRecents: on the lock screen "Unlock your device to view recents", while an app is
            // pinned "Unpin the screen to view recents" (pinning wins), instead of the cards. Over a plain lock
            // screen the message lies under the keyguard window and goes with the first touch (ACTION_OUTSIDE);
            // over an app shown on the lock screen it is seen.
            KeyguardManager km = c.getSystemService(KeyguardManager.class);
            ActivityManager am = c.getSystemService(ActivityManager.class);
            if (km == null || am == null) return no("no KeyguardManager / ActivityManager");
            int pinned = am.getLockTaskModeState();
            String message = pinned != ActivityManager.LOCK_TASK_MODE_NONE ? PINNED : km.isKeyguardLocked() ? KEYGUARD : null;
            sRestricted = message != null;
            sMessage = message;
            sOpen = true;
            Log.d(TAG, "toggle: panel opens" + (message != null ? " with \"" + message + "\" (lock task state " + pinned
                    + ")" : "") + " (thread " + Thread.currentThread().getName() + ")");
            post(c, sRestricted ? OPEN_RESTRICTED : OPEN);
            return true;
        } catch (Throwable t) {
            broken(t);
            post(null, CLOSE);
            return false;
        }
    }

    /**
     * Recents.preloadRecentApps (customize.sh hook): the Recents button was touched (NavigationBar's touch-down). As
     * RecentController.preloadRecentApps, the task list starts loading now, so the press that follows finds it
     * loaded (or nearly) and the panel opens with it. Any thread; nothing while the switch is off.
     */
    public static void preload(Recents recents) {
        try {
            if (sBroken || sOpen || recents == null || recents.mContext == null) return;
            if (!SlimLogic.enabled(SystemProperties.get(SlimLogic.PROP, ""))) return;
            final Context c = recents.mContext;
            sRecents = recents;
            sMain.post(new Runnable() {
                @Override
                public void run() {
                    try {
                        if (sBroken) return;
                        if (sPanel == null) sPanel = new SlimPanel(c, sRecents);
                        sPanel.preload();
                    } catch (Throwable t) {
                        broken(t);
                    }
                }
            });
        } catch (Throwable t) {
            broken(t);
        }
    }

    /**
     * Recents.start (customize.sh hook): SystemUI is starting. While the switch is on, the panel warms up once
     * SystemUI has settled (window context, settings, observers, one task list: labels and icons cached), so the
     * first press is not a cold one. Main thread.
     */
    public static void started(final Recents recents) {
        try {
            if (recents == null || recents.mContext == null) return;
            final Context c = recents.mContext;
            sMain.postDelayed(new Runnable() {
                @Override
                public void run() {
                    try {
                        if (sBroken || !SlimLogic.enabled(SystemProperties.get(SlimLogic.PROP, ""))) return;
                        sRecents = recents;
                        if (sPanel == null) sPanel = new SlimPanel(c, recents);
                        sPanel.warmUp();
                    } catch (Throwable t) {
                        broken(t);
                    }
                }
            }, SlimLogic.WARM_UP_DELAY_MS);
        } catch (Throwable t) {
            Log.w(TAG, "warm-up", t);
        }
    }

    /** Runs the action on the main thread (now when already there), in the order the presses came. */
    private static void post(final Context c, final int action) {
        Runnable r = new Runnable() {
            @Override
            public void run() {
                try {
                    if (action != CLOSE && !sBroken) {
                        if (sPanel == null) sPanel = new SlimPanel(c, sRecents);
                        if (action == OPEN) sPanel.open((String) null);
                        else if (action == OPEN_RESTRICTED) sPanel.open(sMessage != null ? sMessage : PINNED);
                        else sPanel.previous();
                    } else if (sPanel != null) {
                        sPanel.hide(false);
                    }
                } catch (Throwable t) {
                    broken(t);
                    try {
                        if (sPanel != null) sPanel.hide(false);
                    } catch (Throwable ignored) {
                        // nothing left to do
                    }
                }
            }
        };
        if (Looper.myLooper() == Looper.getMainLooper()) r.run();
        else sMain.post(r);
    }

    /** SlimPanel: the panel opened / started to close. Main thread. */
    static void showing(boolean showing) {
        sOpen = showing;
    }

    /** Something in the panel threw: One UI's recents take the key until SystemUI restarts. */
    static void broken(Throwable t) {
        sBroken = true;
        Log.e(TAG, "Slim recents disabled until SystemUI restarts", t);
    }
}
