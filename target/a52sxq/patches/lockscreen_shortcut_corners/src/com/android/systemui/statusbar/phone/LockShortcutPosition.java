/*
 * Position of the two lock screen shortcuts (a52sxq lockscreen_shortcut_corners): near the corners, or where Samsung
 * puts them. The choice is Settings.System sec_ext_lock_shortcut_corners of the current user; only 0 means Samsung.
 *
 * One instance belongs to each KeyguardSecBottomAreaView and watches the setting while that view is attached. STATE
 * is the one copy every reader uses; it only changes in refresh(), which runs when a view is attached and at the start
 * of KeyguardSecBottomAreaView.updateLayout() (a changed setting, a finished user switch). Without an attached view the
 * setting itself is read. Generated into ../smali by ../build.sh.
 */
package com.android.systemui.statusbar.phone;

import android.app.ActivityThread;
import android.content.ContentResolver;
import android.content.Context;
import android.content.res.Resources;
import android.database.ContentObserver;
import android.os.Handler;
import android.os.Looper;
import android.provider.Settings;
import android.util.Log;

import com.android.systemui.facewidget.plugin.PluginFaceWidgetManager;
import com.android.systemui.plugins.keyguardstatusview.PluginKeyguardStatusView;
import com.android.systemui.statusbar.KeyguardShortcutManager;

public final class LockShortcutPosition extends ContentObserver {
    private static final String TAG = "LockShortcutPosition";
    private static final int USER_ALL = -1, USER_CURRENT = -2;
    private static final int UNKNOWN = -1, SAMSUNG = 0, CORNERS = 1;
    /** R.dimen.keyguard_default_shortcut_side_margin; customize.sh compares it with public.xml. */
    private static final int SIDE_MARGIN = 0x7e07058f;
    private static final float SIDE_DP = 10f, BOTTOM_DP = 16f;

    private static volatile int sState = UNKNOWN;
    private static int sWatching;   // main thread

    private final KeyguardSecBottomAreaView mView;
    private boolean mRegistered;
    private int mLaid = UNKNOWN;    // the position this view was last laid out for

    private LockShortcutPosition(KeyguardSecBottomAreaView view) {
        super(new Handler(Looper.getMainLooper()));
        mView = view;
    }

    // Readers (any thread)

    /** The lock screen plugin when it decides the margins, null when we do (then px() answers). */
    public static PluginKeyguardStatusView plugin(PluginFaceWidgetManager manager) {
        return corners() ? null : manager.mFaceWidgetPlugin;
    }

    /** Replaces Resources.getDimensionPixelSize() for the two margins used without the plugin. */
    public static int px(Resources res, int id) {
        if (!corners()) return res.getDimensionPixelSize(id);
        float dp = id == SIDE_MARGIN ? SIDE_DP : BOTTOM_DP;
        return (int) (dp * res.getDisplayMetrics().density + 0.5f);   // as getDimensionPixelSize() rounds
    }

    private static boolean corners() {
        int state = sState;
        if (state == UNKNOWN) state = read(ActivityThread.currentApplication());
        return state != SAMSUNG;
    }

    private static int read(Context context) {
        try {
            ContentResolver resolver = context.getContentResolver();
            return Settings.System.getIntForUser(resolver, "sec_ext_lock_shortcut_corners", CORNERS, USER_CURRENT)
                    == SAMSUNG ? SAMSUNG : CORNERS;
        } catch (RuntimeException e) {
            Log.w(TAG, "setting not readable, keeping the corners", e);
            return CORNERS;
        }
    }

    // Owner (main thread)

    /** End of KeyguardSecBottomAreaView.onAttachedToWindow(). */
    public static void attach(KeyguardSecBottomAreaView view) {
        LockShortcutPosition owner = view.shortcutPosition;
        if (owner == null) view.shortcutPosition = owner = new LockShortcutPosition(view);
        if (owner.mRegistered) return;
        try {
            view.getContext().getContentResolver().registerContentObserver(
                    Settings.System.getUriFor("sec_ext_lock_shortcut_corners"), false, owner, USER_ALL);
        } catch (RuntimeException e) {
            Log.w(TAG, "no observer", e);   // STATE stays UNKNOWN: every layout reads the setting
            return;
        }
        owner.mRegistered = true;
        sWatching++;
        sState = read(view.getContext());
        if (owner.mLaid == UNKNOWN) owner.mLaid = sState;
        else if (owner.mLaid != sState) view.updateLayout();
    }

    /** KeyguardSecBottomAreaView.onDetachedFromWindow(). */
    public static void detach(KeyguardSecBottomAreaView view) {
        LockShortcutPosition owner = view.shortcutPosition;
        if (owner == null || !owner.mRegistered) return;
        owner.mRegistered = false;
        if (--sWatching == 0) sState = UNKNOWN;
        try {
            view.getContext().getContentResolver().unregisterContentObserver(owner);
        } catch (RuntimeException e) {
            Log.w(TAG, "observer not removed", e);
        }
    }

    @Override
    public void onChange(boolean selfChange) {
        if (!mRegistered) return;
        int now = read(mView.getContext());
        if (now != sState || now != mLaid) mView.updateLayout();
    }

    /**
     * KeyguardSecBottomAreaView.updateLayout(), before updateShortcutDimensions(). That method leaves the margins alone
     * while the lock screen is hidden, but the hint text takes its side margin from them: a new position is written here.
     */
    public static void refresh(KeyguardSecBottomAreaView view,
            KeyguardSecBottomAreaView.ConfigurationBasedDimensions dimensions) {
        LockShortcutPosition owner = view.shortcutPosition;
        if (owner == null || !owner.mRegistered) return;
        int now = read(view.getContext());
        sState = now;
        if (owner.mLaid == now) return;
        owner.mLaid = now;
        if (view.isKeyguardVisible) return;
        KeyguardShortcutManager shortcuts = (KeyguardShortcutManager) view.shortcutManager$delegate.getValue();
        if (shortcuts == null) return;
        boolean nowBar = shortcuts.isNowBarVisible;
        PluginFaceWidgetManager manager = shortcuts.getFaceWidgetManager();
        PluginKeyguardStatusView plugin = plugin(manager);
        dimensions.shortcutBottomMargin = shortcuts.getShortcutBottomMargin(nowBar);
        dimensions.shortcutSideMargin = plugin != null ? (int) plugin.getKeyguardShortcutSideMargin(nowBar)
                : px(manager.mSysuiContext.getResources(), SIDE_MARGIN);
    }
}
