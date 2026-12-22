package com.android.systemui.samsung.quicksetting.shoal;

import android.os.SystemProperties;
import android.util.Log;
import android.view.View;
import android.widget.FrameLayout;

import com.android.systemui.Dependency;
import com.android.systemui.qs.QSHost;
import com.android.systemui.samsung.quicksetting.SecQSPanelCompose;
import com.android.systemui.samsung.quicksetting.ui.SecQuickSettingScene;
import com.android.systemui.samsung.quicksetting.view.SecQSPanelComposeRoot;
import com.android.systemui.statusbar.phone.CentralSurfaces;
import com.android.systemui.statusbar.phone.CentralSurfacesCommandQueueCallbacks;
import com.android.systemui.statusbar.phone.CentralSurfacesImpl;

/**
 * Entry points called from SecQSPanelCompose (patch qs_ichthys_style). The IchthysOS "Shoal" quick settings panel
 * replaces Samsung's Compose panel while persist.sys.qs_panel_style is "shoal"; the property is read when the panel view
 * is attached, so a change needs a SystemUI restart. ShoalGuard turns the panel off by itself when SystemUI keeps dying
 * with it on (Settings.Global k4_shoal_forced_off).
 */
public final class ShoalQs {
    static final String TAG = "ShoalQs";
    static final String PROP_STYLE = "persist.sys.qs_panel_style";
    /**
     * PROP_STYLE values: on = "shoal"; off is written as an explicit "off" (the Settings switch, ShoalGuard). Every
     * reader compares to STYLE_ON, so "off", "" and unset are all off.
     */
    static final String STYLE_ON = "shoal", STYLE_OFF = "off";
    /** How many leading tiles are wide pills (0-8, default 4). */
    static final String PROP_WIDE = "persist.sys.qs_panel_wide";
    /** Extra space above the sheet in dp (0-400, default 0: IchthysOS QuickSettingsScene has none). */
    static final String PROP_TOP = "persist.sys.qs_panel_top";

    private ShoalQs() {}

    /** Whether the Shoal panel was wanted when SystemUI started (the first attach); null until then. */
    private static Boolean shoalAtStart;
    /** Settings.Global key the K4 Settings switch bumps after writing PROP_STYLE (see ShoalQsStyleController). */
    static final String RESTART_KEY = "k4_qs_style_restart";

    private static android.content.Context application() throws Exception {
        Object app = Class.forName("android.app.ActivityThread").getMethod("currentApplication").invoke(null);
        return app instanceof android.content.Context ? (android.content.Context) app : null;
    }

    /**
     * The panel is wanted while PROP_STYLE is "shoal" and the crash guard has not turned it off (ShoalGuard; its
     * counting runs once per process, here, before anything of the panel is built).
     */
    private static boolean wanted(android.content.Context app) {
        if (!STYLE_ON.equals(SystemProperties.get(PROP_STYLE, ""))) return false;
        return app == null || ShoalGuard.begin(app);
    }

    /**
     * K4_UN1CA Settings > UI settings > "IchthysOS quick panel" writes PROP_STYLE and then bumps Settings.Global
     * RESTART_KEY. The panel is chosen once, when SecQSPanelCompose is attached (at SystemUI start), so a change restarts
     * SystemUI (persistent: init brings it straight back) and the new style is attached. A Settings ContentObserver is
     * used because SystemProperties.addChangeCallback does not fire for a plain setprop from another process, and
     * ActivityManager.forceStopPackage refuses a persistent process. The restart is announced to the crash guard, which
     * would otherwise take a quick off/on for an early death.
     */
    private static synchronized void watchStyle(android.content.Context app, boolean want) {
        if (shoalAtStart != null) return;
        shoalAtStart = want;
        // the collapsed shade's clock (ShoalCollapsedClock) is chosen when the collapsed row is attached, too
        final boolean clockAtStart = ShoalCollapsedClock.enabled();
        if (app == null) return;
        ShoalSplit.watchUsers(app, want);
        try {
            final android.content.ContentResolver cr = app.getContentResolver();
            cr.registerContentObserver(android.provider.Settings.Global.getUriFor(RESTART_KEY), false,
                    new android.database.ContentObserver(new android.os.Handler(android.os.Looper.getMainLooper())) {
                        @Override
                        public void onChange(boolean selfChange) {
                            try {
                                String now = SystemProperties.get(PROP_STYLE, "");
                                boolean wantNow = STYLE_ON.equals(now) && !ShoalGuard.forcedOff(cr);
                                boolean clockChanged = wantNow && clockAtStart != ShoalCollapsedClock.enabled();
                                if (shoalAtStart != wantNow || clockChanged) {
                                    Log.i(TAG, "style changed to \"" + now + "\"" + (clockChanged ? " (clock)" : "")
                                            + ": restarting SystemUI");
                                    ShoalGuard.deliberate();
                                    android.os.Process.killProcess(android.os.Process.myPid());
                                }
                            } catch (Throwable t) {
                                Log.e(TAG, "style watch", t);
                            }
                        }
                    });
        } catch (Throwable t) {
            Log.e(TAG, "could not watch the style switch", t);
        }
    }

    /**
     * From SecQSPanelCompose.attachComposeView(), before anything else. True: the Shoal panel was added to the root
     * and the caller must not build its ComposeView. False (style off, turned off by the crash guard, or anything went
     * wrong): nothing was changed and Samsung's panel is built for this run.
     */
    public static boolean attach(SecQSPanelCompose controller) {
        try {
            android.content.Context app = null;
            try {
                app = application();
            } catch (Throwable t) {
                Log.e(TAG, "no application context: no style switch watch, no crash guard", t);
            }
            boolean want = wanted(app);
            watchStyle(app, want);
            return want && attachPanel(controller);
        } catch (Throwable t) {
            try {
                Log.e(TAG, "attach failed, Samsung panel stays", t);
            } catch (Throwable ignored) {
            }
            return false;
        }
    }

    private static boolean attachPanel(SecQSPanelCompose controller) {
        SecQSPanelComposeRoot root = null;
        ShoalPanelView panel = null;
        try {
            root = controller.view;
            if (root == null || controller.composeAdapter == null || controller.scope == null) {
                Log.w(TAG, "attach: controller not ready, Samsung panel stays");
                return false;
            }
            removePanels(root);
            QSHost host = findHost(controller);
            if (host == null) {
                Log.w(TAG, "attach: no QSHost, Samsung panel stays");
                return false;
            }
            panel = new ShoalPanelView(root.getContext(), host, controller.composeAdapter, controller.scope);
            panel.start();                          // here, so that a failure still falls back to Samsung's panel
            root.setVisibility(View.VISIBLE);       // as attachComposeView does
            root.addView(panel, new FrameLayout.LayoutParams(
                    FrameLayout.LayoutParams.MATCH_PARENT, FrameLayout.LayoutParams.MATCH_PARENT));
            setLive(panel, host, controller);       // == COLLAPSED ==
            Object hostObject = host;       // (javac >= 18 would call getClass() through the interface)
            Log.i(TAG, "attached to root " + root.hashCode() + " host=" + hostObject.getClass().getName());
            return true;
        } catch (Throwable t) {
            Log.e(TAG, "attach failed, Samsung panel stays", t);
            try {
                if (panel != null) panel.release();
                if (root != null) removePanels(root);
            } catch (Throwable ignored) {
            }
            return false;
        }
    }

    /** From SecQSPanelCompose.onViewDetached(). Does nothing when no Shoal panel is in the root. */
    public static void detach(SecQSPanelCompose controller) {
        try {
            SecQSPanelComposeRoot root = controller.view;
            if (root != null) removePanels(root);
        } catch (Throwable t) {
            Log.e(TAG, "detach failed", t);
        }
    }

    private static void removePanels(SecQSPanelComposeRoot root) {
        for (int i = root.getChildCount() - 1; i >= 0; i--) {
            View child = root.getChildAt(i);
            if (child instanceof ShoalPanelView) {
                if (child == livePanel) setLive(null, null, null);
                ((ShoalPanelView) child).release();
                root.removeViewAt(i);
            }
        }
    }

    // == COLLAPSED == the Shoal collapsed row (ShoalCollapsed) needs the attached panel: its tiles take the panel's
    // palette and main-thread hop (ShoalTileView). Main thread only.
    /** The attached Shoal panel, its host, adapter and scope; all null while Samsung's panel is attached. */
    static ShoalPanelView livePanel;
    static QSHost liveHost;
    static com.android.systemui.samsung.quicksetting.SecQSPanelComposeAdapter liveAdapter;
    static kotlinx.coroutines.CoroutineScope liveScope;

    private static void setLive(ShoalPanelView panel, QSHost host, SecQSPanelCompose controller) {
        livePanel = panel;
        liveHost = host;
        liveAdapter = controller != null ? controller.composeAdapter : null;
        liveScope = controller != null ? controller.scope : null;
        try {
            if (panel != null) ShoalSplit.start(panel.getContext()); else ShoalSplit.stop();
        } catch (Throwable t) {
            Log.e(TAG, "shade mode keeper", t);
        }
        try {
            ShoalCollapsed.onPanelChanged();
        } catch (Throwable t) {
            Log.e(TAG, "collapsed panel change", t);
        }
    }
    // == END COLLAPSED ==

    /**
     * The QSHost every consumer in SystemUI shares (qSHostAdapterProvider). SecQSPanelCompose holds none; its scene
     * provider would build Samsung's whole Quick Settings view-model graph just to read viewModel.qsHost. The already
     * running CentralSurfaces (Dependency) keeps the same host in its command-queue callbacks, so that is asked first.
     */
    private static QSHost findHost(SecQSPanelCompose controller) {
        try {
            Dependency dependency = Dependency.sDependency;
            Object cs = dependency != null ? dependency.getDependencyInner(CentralSurfaces.class) : null;
            if (cs instanceof CentralSurfacesImpl) {
                CentralSurfacesImpl impl = (CentralSurfacesImpl) cs;
                CentralSurfacesCommandQueueCallbacks callbacks = impl.mCommandQueueCallbacks;
                if (callbacks == null && impl.mCommandQueueCallbacksLazy != null) {
                    callbacks = (CentralSurfacesCommandQueueCallbacks) impl.mCommandQueueCallbacksLazy.get();
                }
                if (callbacks != null && callbacks.mQSHost != null) return callbacks.mQSHost;
            }
            Log.w(TAG, "no QSHost through CentralSurfaces (" + cs + ")");
        } catch (Throwable t) {
            Log.w(TAG, "QSHost through CentralSurfaces failed", t);
        }
        try {
            Object scene = controller.qsSceneProvider != null ? controller.qsSceneProvider.get() : null;
            if (scene instanceof SecQuickSettingScene && ((SecQuickSettingScene) scene).viewModel != null) {
                Log.w(TAG, "QSHost from the scene view model (heavy fallback)");
                return ((SecQuickSettingScene) scene).viewModel.qsHost;
            }
        } catch (Throwable t) {
            Log.w(TAG, "QSHost through the scene failed", t);
        }
        return null;
    }
}
