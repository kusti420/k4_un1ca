package com.android.systemui.recents.slim;

import android.app.ActivityOptions;
import android.content.Context;
import android.content.pm.PackageManager;
import android.os.Bundle;
import android.util.Log;

import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.util.concurrent.Executor;

/**
 * The One UI 9 SystemUI / WMShell entry points behind the card menu and the original's system calls, by reflection on
 * the members customize.sh checks in the decoded SystemUI (a mismatch there ABORTs the build; at runtime every call
 * catches Throwable and reports false, so the panel only loses that one action).
 *
 * - force stop: IActivityManager.forceStopPackage (customize.sh adds FORCE_STOP_PACKAGES to SystemUI's manifest; the
 *   privapp allowlist com.android.systemui.xml already grants it), as RecentController.killAppLongClick;
 * - split screen: WMShell's SplitScreenController.startTasks on the shell main thread, the call behind the launcher's
 *   ISplitScreen.startTasks that IchthysOS uses (SystemUiProxy.startTasks), reached through Samsung's MultiStar facade
 *   (MultiStarManager.sInstance -> mMultiStarSystemFacade.mSplitScreen = SplitScreenController.SplitScreenImpl);
 * - screen pinning: Samsung's pinning prompt (SamsungScreenPinningRequest.showPrompt), what the launcher's
 *   ISystemUiProxy.startScreenPinning runs, reached through Recents.mImpl.mLauncherProxyService;
 * - closeSystemDialogs("recentapps") when the panel opens (RecentController.sendCloseSystemWindows).
 */
final class SlimSystem {
    private static final String TAG = "SlimRecents";

    /** SplitScreenConstants.SPLIT_POSITION_TOP_OR_LEFT and the 50:50 ratio (SNAP_TO_2_50_50) of the original. */
    static final int SPLIT_POSITION_TOP_OR_LEFT = 0;
    static final float SPLIT_RATIO = 0.5f;

    private SlimSystem() {}

    private static Object field(Object o, String name) throws Exception {
        Class<?> c = o.getClass();
        while (c != null) {
            try {
                Field f = c.getDeclaredField(name);
                f.setAccessible(true);
                return f.get(o);
            } catch (NoSuchFieldException e) {
                c = c.getSuperclass();
            }
        }
        throw new NoSuchFieldException(o.getClass().getName() + "." + name);
    }

    private static Object service(String manager) throws Exception {
        return Class.forName(manager).getMethod("getService").invoke(null);
    }

    /**
     * RecentController.killAppLongClick: force stop the package, then remove its task. False (logged) without the
     * permission or when the system refused; the card stays then, as in the original.
     */
    static boolean forceStop(Context c, String pkg, int taskId, int userId, int owner) {
        if (pkg == null || userId < 0) {
            Log.w(TAG, "force stop: missing package or task user");
            return false;
        }
        if (c.checkCallingOrSelfPermission("android.permission.FORCE_STOP_PACKAGES")
                != PackageManager.PERMISSION_GRANTED) {
            Log.e(TAG, "force stop " + pkg + ": SystemUI lacks FORCE_STOP_PACKAGES");
            return false;
        }
        try {
            Object am = service("android.app.ActivityManager");
            Class.forName("android.app.IActivityManager").getMethod("forceStopPackage", String.class, int.class)
                    .invoke(am, pkg, userId);
            Log.d(TAG, "force stop " + pkg + " (task " + taskId + ")");
        } catch (Throwable t) {
            Log.e(TAG, "force stop " + pkg, t);
            return false;
        }
        SlimTasks.remove(taskId, pkg, owner);
        return true;
    }

    /** RecentPanelView.startSplit: taskId1 top/left, taskId2 bottom/right, 50:50. Any thread. */
    static boolean split(int taskId1, int taskId2, int owner) {
        try {
            Class<?> msm = Class.forName("com.samsung.android.systemui.multistar.MultiStarManager");
            Object singleton = msm.getField("sInstance").get(null);
            Object manager = Class.forName("android.util.Singleton").getMethod("get").invoke(singleton);
            Object facade = field(manager, "mMultiStarSystemFacade");
            if (facade == null) throw new IllegalStateException("MultiStar facade not created yet");
            Object impl = field(facade, "mSplitScreen");
            final Object controller = field(impl, "this$0");
            final Method start = controller.getClass().getMethod("startTasks", int.class, Bundle.class, int.class,
                    Bundle.class, int.class, float.class, Class.forName("android.window.RemoteTransition"));
            Executor shell = (Executor) field(controller, "mMainExecutor");
            final int a = taskId1, b = taskId2;
            final Bundle options = ActivityOptions.makeBasic().toBundle();
            shell.execute(new Runnable() {
                @Override
                public void run() {
                    try {
                        // The shell executor may have queued this before a foreground switch.
                        if (owner < 0 || SlimTasks.currentUser() != owner) return;
                        start.invoke(controller, a, options, b, null, SPLIT_POSITION_TOP_OR_LEFT, SPLIT_RATIO, null);
                        Log.d(TAG, "split screen: task " + a + " top/left, task " + b + " bottom/right");
                    } catch (Throwable t) {
                        Log.e(TAG, "SplitScreenController.startTasks " + a + " + " + b, t);
                    }
                }
            });
            return true;
        } catch (Throwable t) {
            Log.e(TAG, "split screen unavailable", t);
            return false;
        }
    }

    /**
     * RecentController.pinApp: Samsung's "pin this app" prompt for the task on screen. Main thread (the prompt is a
     * dialog of SystemUI's).
     */
    static boolean pin(Object recents, int taskId, CharSequence label) {
        try {
            Object impl = field(recents, "mImpl");
            Object proxy = field(impl, "mLauncherProxyService");
            Object request = field(proxy, "mSamsungScreenPinningRequest");
            request.getClass().getMethod("showPrompt", int.class, boolean.class, String.class)
                    .invoke(request, taskId, false, label != null ? label.toString() : null);
            Log.d(TAG, "screen pinning prompt for task " + taskId);
            return true;
        } catch (Throwable t) {
            Log.e(TAG, "screen pinning unavailable for task " + taskId, t);
            return false;
        }
    }

    /**
     * WindowManager.LayoutParams.SEM_EXTENSION_FLAG_CHANGE_DIM_EFFECT_TO_BLUR (samsungFlags 0x40): One UI's server
     * side (DisplayPolicyExt.isUsingBlurEffect) turns a FLAG_DIM_BEHIND dim into a blur when it is set. Nothing sets it
     * for this window today; cleared anyway, with the dim flag, so the window can never get One UI's blur.
     */
    static final int SEM_CHANGE_DIM_TO_BLUR = 0x40;
    private static Method sClearExtension;
    private static boolean sClearExtensionLooked;

    static void noSamsungBlur(android.view.WindowManager.LayoutParams lp) {
        try {
            if (!sClearExtensionLooked) {
                sClearExtensionLooked = true;
                sClearExtension = lp.getClass().getMethod("semClearExtensionFlags", int.class);
            }
            if (sClearExtension != null) sClearExtension.invoke(lp, SEM_CHANGE_DIM_TO_BLUR);
        } catch (Throwable t) {
            Log.w(TAG, "semClearExtensionFlags", t);
        }
    }

    /** RecentController.sendCloseSystemWindows: other system dialogs (shade, power menu) go when the panel opens. */
    static void closeSystemDialogs(String reason) {
        try {
            Object am = service("android.app.ActivityManager");
            Class.forName("android.app.IActivityManager").getMethod("closeSystemDialogs", String.class)
                    .invoke(am, reason);
        } catch (Throwable t) {
            Log.w(TAG, "closeSystemDialogs(" + reason + ")", t);
        }
    }
}
