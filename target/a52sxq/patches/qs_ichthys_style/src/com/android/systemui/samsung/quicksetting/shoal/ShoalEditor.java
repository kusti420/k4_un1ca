package com.android.systemui.samsung.quicksetting.shoal;

import android.app.ActivityManager;
import android.app.KeyguardManager;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.provider.Settings;
import android.util.Log;

import com.android.systemui.plugins.ActivityStarter;
import com.android.systemui.qs.QSHost;

import java.lang.ref.WeakReference;

/**
 * The Shoal panel's Edit entry: opens the IchthysOS "Shoal" tile editor (ShoalEditView, a port of ShoalEditTileGrid.kt)
 * over the Shoal panel, in the panel's own view tree. It no longer opens Samsung's View-based customizer
 * (QSCMainViewController): that builds Samsung's QQS-only SecQSCustomizerTileAdapter and the shade collapsed under it.
 * Main thread throughout.
 */
final class ShoalEditor {
    private ShoalEditor() {}

    /** The started Shoal panel (ShoalPanelView.start registers it, release forgets it). */
    private static WeakReference<ShoalPanelView> sPanel = new WeakReference<>(null);
    private static QSHost sHost;

    private static WeakReference<ShoalPanelView> pending;
    private static BroadcastReceiver boundary;

    static void register(ShoalPanelView panel, QSHost host) {
        ShoalPanelView old = sPanel.get();
        if (old != null) unregister(old);
        sPanel = new WeakReference<>(panel);
        sHost = host;
    }

    // Install only on the first edit attempt. A failed registration can be retried on the next tap.
    private static void watchBoundary(Context context) {
        if (boundary != null) return;
        BroadcastReceiver receiver = new BroadcastReceiver() {
            @Override public void onReceive(Context c, Intent intent) {
                if (boundary != this) return;
                pending = null;
                ShoalPanelView panel = sPanel.get();
                if (panel == null) return;
                try {
                    close(panel);
                    panel.clearEditTransition();
                } catch (Throwable t) {
                    Log.e(ShoalQs.TAG, "editor: close at lock or user switch", t);
                }
            }
        };
        IntentFilter filter = new IntentFilter(Intent.ACTION_SCREEN_OFF);
        filter.addAction("android.intent.action.USER_SWITCHED");
        context.registerReceiver(receiver, filter, Context.RECEIVER_NOT_EXPORTED);
        boundary = receiver;
    }

    static void unregister(ShoalPanelView panel) {
        if (sPanel.get() != panel) return;
        pending = null;
        sPanel = new WeakReference<>(null);
        sHost = null;
        BroadcastReceiver old = boundary;
        boundary = null;
        try {
            if (old != null) panel.getContext().unregisterReceiver(old);
        } catch (Throwable t) {
            Log.w(ShoalQs.TAG, "editor: unregister lock receiver", t);
        }
    }

    static void cancelUnlock(ShoalPanelView panel) {
        if (sPanel.get() == panel) pending = null;
    }

    /** crDroid Settings.System qs_footer_show_edit (unset = on): EditModeButton.kt:97-99, :390. */
    static final String SHOW_EDIT = "qs_footer_show_edit";

    /** Whether the Edit entries show (both: the grid cell and the pager row's button). */
    static boolean available(Context c) {
        try {
            return Settings.System.getInt(c.getContentResolver(), SHOW_EDIT, 1) != 0;
        } catch (Throwable t) {
            return true;
        }
    }

    /** QSFragmentCompose.kt:381-387 (ShoalEditMotion). */
    static boolean leavesEditing(float expansion) {
        return ShoalEditMotion.leavesEditing(expansion);
    }

    /** EditModeButtonViewModel.onButtonClick: a false tap (FalsingManager.isFalseTap(LOW_PENALTY)) is ignored. */
    static boolean falseTap() {
        try {
            Object f = ShoalDialogs.dependency("com.android.systemui.plugins.FalsingManager");
            if (f == null) return false;
            Object r = Class.forName("com.android.systemui.plugins.FalsingManager").getMethod("isFalseTap", int.class)
                    .invoke(f, 1 /* LOW_PENALTY */);
            return r instanceof Boolean && (Boolean) r;
        } catch (Throwable t) {
            return false;
        }
    }

    private static int currentUser() throws ReflectiveOperationException {
        return (Integer) ActivityManager.class.getMethod("getCurrentUser").invoke(null);
    }

    static int userOf(Context context) throws ReflectiveOperationException {
        return (Integer) Context.class.getMethod("getUserId").invoke(context);
    }

    /** QSHost publishes its user ID and context on separate flows. Never substitute the shade's process context. */
    static Context layoutContext(QSHost host) {
        try {
            int user = host.getUserId();
            Context c = host.getUserContext();
            if (user < 0 || c == null || userOf(c) != user) return null;
            return currentUser() == user ? c : null;
        } catch (Throwable t) {
            Log.w(ShoalQs.TAG, "editor: cannot resolve tile user", t);
            return null;
        }
    }

    static boolean mayWrite(QSHost host, Context context) {
        try {
            return host == sHost && canEdit(context, host.getUserId());
        } catch (Throwable t) {
            return false;
        }
    }

    /** Screen-off and user-switch broadcasts can arrive after a queued tile callback. */
    static boolean canEdit(Context context, int owner) {
        try {
            KeyguardManager km = context.getSystemService(KeyguardManager.class);
            return owner >= 0 && km != null && !km.isKeyguardLocked() && sHost != null
                    && owner == sHost.getUserId() && context == layoutContext(sHost);
        } catch (Throwable t) {
            Log.w(ShoalQs.TAG, "editor: cannot verify active user", t);
            return false;
        }
    }

    /** Keep the shade open during unlock, but never transfer the request to another user or panel. */
    static void open(ShoalPanelView panel) {
        try {
            if (sPanel.get() != panel || sHost == null || panel.editor != null || leavesEditing(panel.expansion())) return;
            pending = null;
            Context context = panel.getContext();
            watchBoundary(context);
            int user = currentUser();
            KeyguardManager km = context.getSystemService(KeyguardManager.class);
            if (user < 0 || km == null) return;
            if (!km.isKeyguardLocked()) {
                if (user == currentUser()) openNow(panel, user);
                return;
            }
            ActivityStarter starter = ShoalTileActions.starter(null);
            if (starter == null) return;
            WeakReference<ShoalPanelView> request = new WeakReference<>(panel);
            pending = request;
            starter.postQSRunnableDismissingKeyguard(() -> {
                if (pending != request) return;
                pending = null;
                try {
                    ShoalPanelView target = request.get();
                    if (target == null || sPanel.get() != target || leavesEditing(target.expansion())) return;
                    KeyguardManager now = target.getContext().getSystemService(KeyguardManager.class);
                    if (now != null && !now.isKeyguardLocked() && user == currentUser()) openNow(target, user);
                } catch (Throwable t) {
                    Log.e(ShoalQs.TAG, "editor: open after unlock", t);
                }
            });
        } catch (Throwable t) {
            pending = null;
            Log.e(ShoalQs.TAG, "editor: open failed", t);
        }
    }

    private static void openNow(ShoalPanelView panel, int user) {
        try {
            QSHost host = sPanel.get() == panel ? sHost : null;
            if (host == null) {
                Log.w(ShoalQs.TAG, "editor: panel not started");
                return;
            }
            Context context = layoutContext(host);
            if (panel.editor != null || context == null || !canEdit(context, user)) return;
            ShoalEditView view = new ShoalEditView(context, panel, host, user);
            panel.showEditor(view);
            view.start();
            Log.i(ShoalQs.TAG, "editor: opened");
        } catch (Throwable t) {
            Log.e(ShoalQs.TAG, "editor: open failed", t);
        }
    }

    /** Done, the shade closing, the panel going away. */
    static void close(ShoalPanelView panel) {
        cancelUnlock(panel);
        try {
            ShoalEditView view = panel.editor;
            if (view == null) return;
            try {
                view.release();
            } finally {
                panel.hideEditor();
            }
            Log.i(ShoalQs.TAG, "editor: closed");
        } catch (Throwable t) {
            Log.e(ShoalQs.TAG, "editor: close failed", t);
        }
    }
}
