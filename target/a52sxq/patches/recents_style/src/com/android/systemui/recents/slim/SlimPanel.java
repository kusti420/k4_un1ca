package com.android.systemui.recents.slim;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.animation.AnimatorSet;
import android.animation.ValueAnimator;
import android.app.ActivityManager;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.content.res.ColorStateList;
import android.content.res.Configuration;
import android.database.ContentObserver;
import android.graphics.Bitmap;
import android.graphics.Insets;
import android.graphics.PixelFormat;
import android.hardware.display.DisplayManager;
import android.net.Uri;
import android.os.Handler;
import android.os.Looper;
import android.provider.Settings;
import android.util.Log;
import android.text.TextUtils;
import android.view.Display;
import android.view.Gravity;
import android.view.KeyEvent;
import android.view.MotionEvent;
import android.view.ScaleGestureDetector;
import android.view.View;
import android.view.WindowInsets;
import android.view.WindowManager;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ProgressBar;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;
import android.window.OnBackInvokedCallback;
import android.window.OnBackInvokedDispatcher;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;

/**
 * The Slim Recents panel (RecentController + RecentPanelView on IchthysOS, res/layout/slim_recent.xml): a window as wide
 * as the panel on one screen edge, the task cards newest at the bottom, the RAM bar on top, and the optional app
 * sidebar window on the other edge. A touch outside, Back, Home, a card or sidebar app, screen off, a density change
 * or a change of one of its settings closes it; rotation does not. Main thread only, except where noted.
 *
 * Every callback catches Throwable and hands it to {@link #fail}: the panel closes and SlimRecents stops using it, so
 * the Recents key goes to One UI's recents again.
 */
final class SlimPanel implements SlimCardView.Host, SlimSidebar.Host {
    private static final String TAG = "SlimRecents";
    /** colors.xml recents_empty_light_color: the empty and lock pictures on the dark panel. */
    private static final int EMPTY_COLOR = 0xFFB3B3B3;
    /** colors.xml recent_foreground_light: the sidebar's default label colour. */
    private static final int FOREGROUND = 0xFFEEEEEE;

    private final Context mApp;
    private final Object mRecents;
    private final Handler mMain = new Handler(Looper.getMainLooper());
    private final SlimTheme mTheme = new SlimTheme();
    /**
     * Card expand states by task identifier (RecentPanelView.mExpandedTaskStates): every task seen in this SystemUI
     * process keeps its entry; only removing the task drops it.
     */
    private final Map<String, Integer> mStates = new HashMap<>();
    /**
     * Background work, split so nothing waits behind something slow: the task list (and the sidebar's apps), the
     * previews (two threads), what the user did (start, remove, force stop), and the synchronous system calls that
     * are never on a critical path (closeSystemDialogs, memory info).
     */
    private final ExecutorService mLoader = executor("SlimRecents-load", 1);
    private final ExecutorService mThumbs = executor("SlimRecents-thumb", 2);
    private final ExecutorService mActions = executor("SlimRecents-act", 1);
    private final ExecutorService mSystem = executor("SlimRecents-sys", 1);
    /** Previews that arrived, applied together once per frame (each one alone relaid the whole list). */
    private final Map<SlimCardView, Bitmap> mPending = new HashMap<>();
    private final Runnable mBatch = new Runnable() {
        @Override
        public void run() {
            try {
                applyPending();
            } catch (Throwable t) {
                fail(t);
            }
        }
    };
    private boolean[] mOwnColors;
    private int mBuilt;

    private Context mCtx;
    private WindowManager mWm;
    private Root mRoot;
    private FrameLayout mSlide;
    private LinearLayout mContent;
    private LinearLayout mList;
    private ListScroll mScroll;
    private ImageView mEmpty;
    private View mWarning;
    private TextView mMemText;
    private ProgressBar mMemBar;
    private SlimSidebar mSidebar;
    private boolean mSidebarAttached;
    private boolean mShowing;
    private boolean mReceiving;
    private boolean mWarmAfterUnlock;
    private boolean mLeft;
    private int mWidth;
    private int mScreenWidth;
    private int mDensityDpi;
    private boolean mUserScrolled;
    /** The soft inner edge (dimens.xml slim_recents_elevation, 20 dp): inside the window's width, as the original's padding. */
    private int mEdge;
    /** Bumped on every load and every hide; the worker's results for an older one are dropped. */
    private volatile int mGeneration;

    private int mMode, mMaxApps, mRadiusDp, mAnimation;
    private boolean mMemClear, mPinning;
    private Set<String> mBlacklist;

    // USER_SWITCHED is protected and sent to all users on a foreground switch.
    private static final String USER_SWITCHED = "android.intent.action.USER_SWITCHED";

    private java.lang.reflect.Method mDeviceLocked;

    private void watchProfileLocks() {
        try {
            Class<?> atm = Class.forName("android.app.ActivityTaskManager");
            android.app.TaskStackListener listener = new android.app.TaskStackListener() {
                @Override
                public void onTaskProfileLocked(ActivityManager.RunningTaskInfo task, int userId) {
                    mMain.post(() -> profileLocked(userId));
                }
            };
            atm.getMethod("registerTaskStackListener", android.app.TaskStackListener.class)
                    .invoke(atm.getMethod("getInstance").invoke(null), listener);
            mDeviceLocked = android.app.KeyguardManager.class.getMethod("isDeviceLocked", int.class);
        } catch (Throwable t) {
            Log.w(TAG, "Cannot monitor profile locks", t);
        }
    }

    private void profileLocked(int userId) {
        // Also invalidate workers holding old cache entries, even while the panel is closed.
        SlimThumbs.retain(new int[0]);
        mPending.clear();
        invalidateTaskSettings();
        forgetLabels(null);
        // Include cards still waiting for a later BuildMore frame.
        for (SlimTasks.Item item : mItems) {
            if (item.userId == userId) redact(item);
        }
        for (SlimCardView card : cards()) {
            if (card.item.userId == userId) {
                redact(card.item);
                card.redact(mTheme);
            } else if (guardCard(card) && mMode != SlimLogic.MODE_DISABLED && !card.hasThumbnail()) {
                loadThumbnail(card, mGeneration);
            }
        }
    }

    private void profileUnlocked() {
        invalidateTaskSettings();
        forgetLabels(null);
        if (mShowing && !mRestricted) load();
    }

    private void redact(SlimTasks.Item item) {
        item.redacted = true;
        item.label = SlimText.get(mCtx, "Content hidden");
        item.icon = null;
        item.color = 0;
        item.media = false;
    }

    private boolean guardCard(SlimCardView card) {
        if (previewAllowed(card.item)) return true;
        if (!card.item.redacted) {
            redact(card.item);
            card.redact(mTheme);
        }
        return false;
    }

    private boolean previewAllowed(SlimTasks.Item item) {
        try {
            android.app.KeyguardManager keyguard = mApp.getSystemService(android.app.KeyguardManager.class);
            android.os.UserManager users = mApp.getSystemService(android.os.UserManager.class);
            if (!item.redacted && item.userId >= 0 && mDeviceLocked != null && users != null
                    && users.isUserUnlocked(android.os.UserHandle.getUserHandleForUid(
                            Math.multiplyExact(item.userId, 100000)))
                    && Boolean.FALSE.equals(mDeviceLocked.invoke(keyguard, item.userId))) return true;
        } catch (Throwable t) {
            Log.w(TAG, "Cannot check profile lock", t);
        }
        SlimThumbs.remove(item.persistentId);
        return false;
    }

    private void profileChanged() {
        hide(false);
        mSettingsStale = true;
        mStates.clear();
        mFavoritesValue = null;
        invalidateTaskSettings();
        forgetLabels(null);
        SlimThumbs.retain(new int[0]);
    }

    private final BroadcastReceiver mReceiver = new BroadcastReceiver() {
        @Override
        public void onReceive(Context context, Intent intent) {
            try {
                if (Intent.ACTION_MANAGED_PROFILE_UNLOCKED.equals(intent.getAction())) {
                    profileUnlocked();
                } else if (Intent.ACTION_USER_UNLOCKED.equals(intent.getAction())) {
                    profileUnlocked();
                    if (mWarmAfterUnlock) {
                        mWarmAfterUnlock = false;
                        mMain.postDelayed(this::warmAfterUnlock, SlimLogic.WARM_UP_DELAY_MS);
                    }
                } else if (USER_SWITCHED.equals(intent.getAction())
                        || Intent.ACTION_PROFILE_AVAILABLE.equals(intent.getAction())
                        || Intent.ACTION_PROFILE_UNAVAILABLE.equals(intent.getAction())
                        || Intent.ACTION_PROFILE_ADDED.equals(intent.getAction())
                        || Intent.ACTION_PROFILE_REMOVED.equals(intent.getAction())) {
                    profileChanged();
                    bindSettings();
                    watchIconTheme();
                } else if (Intent.ACTION_LOCALE_CHANGED.equals(intent.getAction())) {
                    forgetLabels(null);
                } else if (Intent.ACTION_SCREEN_OFF.equals(intent.getAction())) {
                    hide(false);    // hideRecents(true)
                } else {
                    closeSystemDialogs(intent.getStringExtra("reason"));
                }
            } catch (Throwable t) {
                fail(t);
            }
        }
        private void warmAfterUnlock() {
            try {
                if (!mShowing && (mLast == null || mLast.isEmpty())
                        && SlimLogic.enabled(android.os.SystemProperties.get(SlimLogic.PROP, ""))) {
                    warmUp();
                }
            } catch (RuntimeException e) {
                Log.w(TAG, "post-unlock task warm-up", e);
            }
        }
    };

    // Theme Park changes the icon returned by PackageManager without updating the app or the Slim pack.
    // Bind before the next list on the same single loader. No theme provider reads on the main thread.
    private IconThemeWatch mIconTheme;

    private void watchIconTheme() {
        IconThemeWatch previous = mIconTheme;
        if (previous != null && previous.resolver == mResolver) return;
        if (previous != null) mLoader.execute(previous::unregister);
        mIconTheme = mResolver == null ? null : new IconThemeWatch(mResolver);
        if (mIconTheme != null) {
            // A failed previous registration can have left icons warm across a missed change.
            forgetLabels(null);
            mLoader.execute(mIconTheme::register);
        }
    }

    private final class IconThemeWatch extends ContentObserver {
        final android.content.ContentResolver resolver;

        IconThemeWatch(android.content.ContentResolver resolver) {
            super(mMain);
            this.resolver = resolver;
        }

        void register() {
            try {
                resolver.registerContentObserver(Settings.System.getUriFor("current_sec_appicon_theme_package"),
                        false, this);
            } catch (RuntimeException e) {
                Log.w(TAG, "Cannot observe icon theme", e);
                mMain.post(() -> {
                    if (mIconTheme == this) mIconTheme = null; // retry at the next settings bind
                });
            }
        }

        void unregister() {
            try {
                resolver.unregisterContentObserver(this);
            } catch (RuntimeException e) {
                Log.w(TAG, "Cannot release icon theme observer", e);
            }
        }

        @Override
        public void onChange(boolean selfChange) {
            if (mIconTheme == this) forgetLabels(null);
        }
    }

    /** RecentController.SettingsObserver: any of its settings changing closes the panel. */
    private final ContentObserver mSettings = new ContentObserver(mMain) {
        @Override
        public void onChange(boolean selfChange) {
            onChange(selfChange, null);
        }

        @Override
        public void onChange(boolean selfChange, Uri uri) {
            try {
                mSettingsStale = true;
                String key = uri != null ? uri.getLastPathSegment() : null;
                if (key == null || SlimLogic.KEY_FAVORITES.equals(key)) refreshFavorites();
                if (key == null || SlimLogic.KEY_ICON_PACK.equals(key)) forgetLabels(null);
                if (SlimLogic.KEY_BLACKLIST.equals(key) || SlimLogic.KEY_MAX_APPS.equals(key)
                        || SlimLogic.KEY_EXPANDED_MODE.equals(key)) invalidateTaskSettings();
                if (!mShowing || !SlimLogic.closesPanel(key)) return;
                Log.d(TAG, "a Slim recents setting changed, panel closes");
                hide(true);
            } catch (Throwable t) {
                fail(t);
            }
        }
    };

    /** An app changed (update, icon, label, uninstall): its cached label and icon go. */
    private final BroadcastReceiver mPackages = new BroadcastReceiver() {
        @Override
        public void onReceive(Context context, Intent intent) {
            try {
                Uri data = intent.getData();
                forgetLabels(data != null ? data.getSchemeSpecificPart() : null);
            } catch (Throwable t) {
                Log.w(TAG, "package change", t);
            }
        }
    };

    private static ExecutorService executor(final String name, int threads) {
        return Executors.newFixedThreadPool(threads, new java.util.concurrent.ThreadFactory() {
            @Override
            public Thread newThread(Runnable r) {
                Thread t = new Thread(r, name);
                t.setDaemon(true);
                return t;
            }
        });
    }

    SlimPanel(Context app, Object recents) {
        mApp = app;
        mRecents = recents;
    }

    /**
     * The Recents key on a closed panel; restriction = the message shown instead of the cards (screen pinning). A
     * panel still sliding out is taken down at once and opened again.
     */
    void open(String restriction) {
        if (mShowing) {
            SlimRecents.showing(true);
            return;
        }
        show(restriction);
    }

    /**
     * The Recents key on an open panel (RecentController.toggle: openLastAppPanelToggle, then hideRecents): the
     * previous app comes to the front and the panel closes. Also when the panel was asked for by the press before and
     * has not listed anything yet, so two quick presses always end in the previous app, never in a panel.
     */
    void previous() {
        if (mShowing && mRestricted) {
            hide(false);
            return;
        }
        final int owner = mSettingsUser;
        if (owner < 0 || owner != SlimTasks.currentUser()) {
            profileChanged();
            return;
        }
        if (mSidebar != null) mSidebar.cancelQueued();
        hide(false);    // an app comes to the front: its launch animation, not the panel's 450 ms exit, is seen
        final Set<String> blacklist = hiddenApps();
        if (blacklist == null || !blacklist.equals(mBlacklist)) {
            mSettingsStale = true;
            invalidateTaskSettings();
        }
        if (blacklist == null) return;
        final android.content.ContentResolver resolver = mResolver;
        mActions.execute(new Runnable() {
            @Override
            public void run() {
                try {
                    // A switch can happen while this action waits behind a task removal.
                    if (owner != SlimTasks.currentUser()) return;
                    SlimTasks.Item it = SlimTasks.previous(mApp, blacklist, owner);
                    // A changed filter can select a different task. Cancel instead of redirecting the press.
                    if (it != null) SlimTasks.start(mApp, it, owner,
                            () -> blacklist.equals(hiddenApps(resolver, owner)));
                } catch (Throwable t) {
                    Log.e(TAG, "previous app", t);
                }
            }
        });
    }

    private Set<String> hiddenApps() {
        return hiddenApps(mResolver, mSettingsUser);
    }

    private static Set<String> hiddenApps(android.content.ContentResolver resolver, int owner) {
        // An unavailable provider and an empty list both produce null from getString.
        // Only accept an explicit reply for this resolver's current user.
        if (resolver == null || owner < 0 || owner != SlimTasks.currentUser()) return null;
        try {
            android.os.Bundle args = new android.os.Bundle();
            args.putInt("_user", owner);
            android.os.Bundle reply = resolver.call(Settings.System.CONTENT_URI, "GET_system",
                    SlimLogic.KEY_BLACKLIST, args);
            if (reply != null && reply.containsKey("value") && owner == SlimTasks.currentUser()) {
                return SlimLogic.blacklist((String) reply.get("value"));
            }
        } catch (RuntimeException e) {
            Log.w(TAG, "Cannot read hidden apps", e);
        }
        return null;
    }

    @Override
    public void fail(Throwable t) {
        SlimRecents.broken(t);
        try {
            hide(false);
        } catch (Throwable ignored) {
            // nothing left to do
        }
    }

    // --- settings -------------------------------------------------------------------------------------------------------

    private android.content.ContentResolver mResolver;
    private boolean mObserved;
    private int mSettingsUser = -1;
    private Context mSettingsContext;

    // SystemUI runs as the owner. Settings runs as the foreground user. Bind reads, writes
    // and notifications to the same user and never fall back to the owner's favourites.
    private void bindSettings() {
        int user = SlimTasks.currentUser();
        if (mResolver != null && user == mSettingsUser && mObserved) return;
        if (mResolver != null) {
            try {
                mResolver.unregisterContentObserver(mSettings);
            } catch (RuntimeException e) {
                Log.w(TAG, "Cannot unbind settings", e);
            }
            mResolver = null;
            mObserved = false;
            if (user != mSettingsUser) profileChanged();
            else invalidateTaskSettings();    // a partial watch can miss a cap or expansion change too
        }
        mSettingsStale = true;
        mSettingsUser = user;
        Context owner = SlimTasks.forUser(mApp, user);
        mSettingsContext = owner;
        if (owner == null) return;
        mResolver = owner.getContentResolver();
        try {
            for (String key : SlimLogic.READ_KEYS) {
                mResolver.registerContentObserver(Settings.System.getUriFor(key), false, mSettings);
            }
            mObserved = true;
        } catch (RuntimeException e) {
            Log.w(TAG, "Cannot observe settings", e);
            try {
                mResolver.unregisterContentObserver(mSettings);
            } catch (RuntimeException ignored) {
                // Retry on the next settings bind.
            }
        }
    }

    private int setting(String key, int def) {
        if (mResolver == null) return def;
        try {
            return Settings.System.getInt(mResolver, key, def);
        } catch (Throwable t) {
            return def;
        }
    }

    private String string(String key) {
        if (mResolver == null) return null;
        try {
            return Settings.System.getString(mResolver, key);
        } catch (Throwable t) {
            return null;
        }
    }

    /** The settings the panel reads, kept between opens; observers of every key mark them stale (mSettingsStale). */
    private boolean mSettingsStale = true;
    private boolean mMemShown;
    private int mScale, mMemTextColor, mMemBarColor;
    private String mFavoritesValue, mIconPack, mSidebarContent;
    private int mSidebarUse, mSidebarScale, mSidebarBg, mSidebarText, mSidebarNoLabels, mSidebarSimultaneous;

    private void readSettings() {
        bindSettings();
        watchIconTheme();
        if (!mSettingsStale) return;
        mSettingsStale = false;
        mMode = SlimLogic.expandedMode(setting(SlimLogic.KEY_EXPANDED_MODE, SlimLogic.MODE_AUTO));
        mMaxApps = SlimLogic.maxApps(setting(SlimLogic.KEY_MAX_APPS, SlimLogic.DEFAULT_MAX_APPS));
        mRadiusDp = SlimLogic.cornerRadiusDp(setting(SlimLogic.KEY_CORNER_RADIUS, SlimLogic.DEFAULT_RADIUS_DP));
        mAnimation = setting(SlimLogic.KEY_ANIMATION, SlimLogic.ANIM_SLIDE);
        mPinning = setting(SlimLogic.KEY_LOCK_TO_APP, 0) == 1;
        mMemShown = setting(SlimLogic.KEY_MEM_DISPLAY, SlimLogic.DEFAULT_MEM_DISPLAY) == 1;
        mMemClear = setting(SlimLogic.KEY_MEM_CLEAR, SlimLogic.DEFAULT_MEM_CLEAR) == 1;
        mMemTextColor = setting(SlimLogic.KEY_MEM_TEXT_COLOR, 0x00FFFFFF);
        mMemBarColor = setting(SlimLogic.KEY_MEM_BAR_COLOR, 0x00FFFFFF);
        Set<String> hidden = hiddenApps();
        if (hidden == null || !hidden.equals(mBlacklist)) invalidateTaskSettings();
        mBlacklist = hidden;
        if (hidden == null) mSettingsStale = true;
        mLeft = SlimLogic.gravityLeft(setting(SlimLogic.KEY_GRAVITY, SlimLogic.GRAVITY_END));
        mScale = setting(SlimLogic.KEY_SCALE, SlimLogic.DEFAULT_SCALE);
        refreshFavorites();
        mIconPack = string(SlimLogic.KEY_ICON_PACK);
        mSidebarContent = string(SlimLogic.KEY_SIDEBAR_CONTENT);
        mSidebarUse = setting(SlimLogic.KEY_SIDEBAR, 1);
        mSidebarScale = setting(SlimLogic.KEY_SIDEBAR_SCALE, SlimLogic.DEFAULT_SIDEBAR_SCALE);
        mSidebarBg = setting(SlimLogic.KEY_SIDEBAR_BG_COLOR, 0x00FFFFFF);
        mSidebarText = setting(SlimLogic.KEY_SIDEBAR_TEXT_COLOR, 0x00FFFFFF);
        mSidebarNoLabels = setting(SlimLogic.KEY_SIDEBAR_NO_LABELS, 0);
        mSidebarSimultaneous = setting(SlimLogic.KEY_SIDEBAR_SIMULTANEOUS, 1);
    }

    private Context windowContext() {
        try {
            Display d = mApp.getSystemService(DisplayManager.class).getDisplay(Display.DEFAULT_DISPLAY);
            return mApp.createDisplayContext(d).createWindowContext(WindowManager.LayoutParams.TYPE_SYSTEM_DIALOG, null);
        } catch (Throwable t) {
            Log.w(TAG, "no window context, using SystemUI's", t);
            return mApp;
        }
    }

    private int dp(float v) {
        return Math.round(v * mCtx.getResources().getDisplayMetrics().density);
    }

    /**
     * RecentController.generateLayoutParameter: the original's flags and window animation style. The window manager
     * runs the slide (windowAnimations), so it never waits for SystemUI's main thread.
     *
     * One UI differences, on purpose: setFitInsetsTypes(0) is what the original gets from its
     * SYSTEM_UI_FLAG_LAYOUT_STABLE | SYSTEM_UI_FLAG_LAYOUT_HIDE_NAVIGATION (setSystemUiVisibilityFlags: the window lies
     * behind the status and navigation bars; ViewRootImpl.adjustLayoutParamsForCompatibility turns those flags into
     * exactly this); the cutout mode stays the platform default as on IchthysOS. Dim and blur are switched off
     * explicitly (SlimLogic.noBlur): see {@link #unblurred}.
     */
    private WindowManager.LayoutParams params(int width, boolean left, String title, boolean sidebar) {
        WindowManager.LayoutParams lp = new WindowManager.LayoutParams(width, WindowManager.LayoutParams.MATCH_PARENT,
                WindowManager.LayoutParams.TYPE_SYSTEM_DIALOG,
                WindowManager.LayoutParams.FLAG_ALT_FOCUSABLE_IM | WindowManager.LayoutParams.FLAG_NOT_TOUCH_MODAL
                        | WindowManager.LayoutParams.FLAG_SPLIT_TOUCH | WindowManager.LayoutParams.FLAG_WATCH_OUTSIDE_TOUCH
                        | WindowManager.LayoutParams.FLAG_LAYOUT_IN_SCREEN
                        | WindowManager.LayoutParams.FLAG_LAYOUT_INSET_DECOR
                        | WindowManager.LayoutParams.FLAG_HARDWARE_ACCELERATED,
                PixelFormat.TRANSLUCENT);
        lp.gravity = (left ? Gravity.LEFT : Gravity.RIGHT) | Gravity.CENTER_VERTICAL;
        lp.setFitInsetsTypes(0);
        lp.windowAnimations = SlimRes.id(mCtx, SlimLogic.windowStyle(mAnimation, left), "style");
        if (lp.windowAnimations == 0) Log.w(TAG, "window animation styles missing: " + title + " opens and closes at once");
        unblurred(lp);
        lp.setTitle(title);
        return lp;
    }

    /** No dim, no blur behind the window: a plain scrim over the sharp app, as on IchthysOS. */
    private static void unblurred(WindowManager.LayoutParams lp) {
        lp.flags &= ~(WindowManager.LayoutParams.FLAG_DIM_BEHIND | WindowManager.LayoutParams.FLAG_BLUR_BEHIND);
        lp.dimAmount = 0f;
        try {
            lp.setBlurBehindRadius(0);
        } catch (Throwable t) {
            Log.w(TAG, "setBlurBehindRadius", t);
        }
        SlimSystem.noSamsungBlur(lp);
    }

    // --- show / hide ------------------------------------------------------------------------------------------------------

    /**
     * The window context and its WindowManager, made once and kept: a WindowContext follows the display's
     * configuration by itself, and creating one is a binder round trip to the window manager.
     */
    private void ensureContext() {
        if (mCtx == null) {
            mCtx = windowContext();
            mWm = mCtx.getSystemService(WindowManager.class);
        }
    }

    private void show(String restriction) {
        ensureContext();
        registerOnce();
        readSettings();
        if (restriction == null && mBlacklist == null) {
            restriction = "Recents settings unavailable. Try again.";
        }
        mTheme.load(mCtx);
        boolean mem = mMemShown;
        mScreenWidth = mWm.getCurrentWindowMetrics().getBounds().width();
        mWidth = SlimLogic.panelWidthPx(mCtx.getResources().getDisplayMetrics().density, mScale, mScreenWidth);
        mDensityDpi = mCtx.getResources().getConfiguration().densityDpi;

        mEdge = dp(SlimLogic.EDGE_DP);
        mAdded = false;
        mRestricted = restriction != null;
        build(mem && restriction == null, restriction);
        mShowing = true;
        SlimRecents.showing(true);
        if (restriction == null) load();    // the window goes up with the list (addWindow)
        else addWindow();
        Log.d(TAG, "panel open: " + (mLeft ? "left" : "right") + ", " + mWidth + " px, mode " + mMode + ", max "
                + mMaxApps + ", RAM bar " + mem + " (long press " + mMemClear + "), pinning " + mPinning
                + (restriction != null ? ", message: " + restriction : ""));
    }

    private boolean mRestricted;

    /** The window is up: the system dialogs close, the RAM figures and the sidebar follow. */
    private void afterAdd() {
        // RecentController.showRecents: sendCloseSystemWindows(SYSTEM_DIALOG_REASON_RECENT_APPS). A synchronous call
        // into the activity manager: on its own thread, never in front of the task list or a tap.
        if (SlimLogic.CLOSE_DIALOGS_ON_OPEN) {
            mSystem.execute(new Runnable() {
                @Override
                public void run() {
                    SlimSystem.closeSystemDialogs(SlimRecents.REASON_RECENTS);
                }
            });
        }
        updateMemory();
        if (!mRestricted) addSidebar();
    }

    /**
     * The receivers and observers, registered once for the life of SystemUI (re-registering 17 observers and a
     * receiver on every open was main-thread binder work); they do nothing while the panel is closed.
     */
    private void registerOnce() {
        if (mReceiving) return;
        mReceiving = true;
        watchProfileLocks();
        IntentFilter filter = new IntentFilter(Intent.ACTION_CLOSE_SYSTEM_DIALOGS);
        filter.addAction(Intent.ACTION_SCREEN_OFF);
        filter.addAction(Intent.ACTION_LOCALE_CHANGED);
        filter.addAction(Intent.ACTION_USER_UNLOCKED);
        filter.addAction(Intent.ACTION_MANAGED_PROFILE_UNLOCKED);
        filter.addAction(USER_SWITCHED);
        filter.addAction(Intent.ACTION_PROFILE_AVAILABLE);
        filter.addAction(Intent.ACTION_PROFILE_UNAVAILABLE);
        filter.addAction(Intent.ACTION_PROFILE_ADDED);
        filter.addAction(Intent.ACTION_PROFILE_REMOVED);
        mApp.registerReceiver(mReceiver, filter, Context.RECEIVER_EXPORTED);
        IntentFilter pkg = new IntentFilter(Intent.ACTION_PACKAGE_CHANGED);
        pkg.addAction(Intent.ACTION_PACKAGE_REPLACED);
        pkg.addAction(Intent.ACTION_PACKAGE_REMOVED);
        pkg.addAction(Intent.ACTION_PACKAGE_ADDED);
        pkg.addDataScheme("package");
        // A work profile can update an app without switching foreground users.
        // SystemUI has cross-user access. The all-users API is absent from the public SDK.
        try {
            Context.class.getMethod("registerReceiverForAllUsers", BroadcastReceiver.class,
                    IntentFilter.class, String.class, Handler.class, int.class)
                    .invoke(mApp, mPackages, pkg, null, null, Context.RECEIVER_EXPORTED);
        } catch (ReflectiveOperationException | RuntimeException e) {
            Log.w(TAG, "All-user package updates unavailable", e);
            mApp.registerReceiver(mPackages, pkg, Context.RECEIVER_EXPORTED);
        }
    }

    /**
     * animate = hideRecents(false): the window manager plays the exit animation (450 ms slide / 150 ms scale) on the
     * removed window. Else hideRecents(true): gone at once, no exit animation (Home, screen off, a card or app
     * started: the app's own launch animation takes over at once, the panel never covers it).
     */
    void hide(boolean animate) {
        if (!mShowing) return;
        mGeneration++;
        SlimRecents.showing(false);    // the next press opens the panel again, even while it slides out
        // a sidebar app queued for when recents close starts now (removeSidebarView -> launchPendingSwipeAction):
        // then both windows go at once, the app's launch animation is what is seen
        boolean queued = animate && mSidebarAttached && mSidebar != null && mSidebar.hasQueued();
        if (queued) animate = false;
        mInHide = true;
        try {
            removeSidebar(animate, animate || queued);
        } finally {
            mInHide = false;
        }
        Root root = mRoot;
        boolean added = mAdded;
        WindowManager.LayoutParams lp = root != null && root.getLayoutParams() instanceof WindowManager.LayoutParams
                ? (WindowManager.LayoutParams) root.getLayoutParams() : null;
        detach();
        if (root == null || !added) return;    // closed before its list came: the window never went up
        removeWindow(root, lp, animate);
    }

    /** Takes a window down: with its exit animation, or at once without one. */
    private void removeWindow(final View root, WindowManager.LayoutParams lp, boolean animate) {
        try {
            if (animate || lp == null || lp.windowAnimations == 0) {
                if (animate) mWm.removeView(root);
                else mWm.removeViewImmediate(root);
                return;
            }
            // The window manager plays a removed window's windowAnimations exit; at once = no animation, so it has to
            // learn windowAnimations = 0 first. The content stops drawing in the same frame, and the window goes
            // right after that relayout (a posted message runs after the traversal updateViewLayout schedules).
            if (root instanceof android.view.ViewGroup) {
                // the children, not the root: the root's visibility is the window's, which would start the exit
                android.view.ViewGroup g = (android.view.ViewGroup) root;
                for (int i = 0; i < g.getChildCount(); i++) g.getChildAt(i).setVisibility(View.INVISIBLE);
            }
            lp.windowAnimations = 0;
            mWm.updateViewLayout(root, lp);
            mMain.post(new Runnable() {
                @Override
                public void run() {
                    try {
                        mWm.removeViewImmediate(root);
                    } catch (Throwable t) {
                        Log.w(TAG, "removeView", t);
                    }
                }
            });
        } catch (Throwable t) {
            Log.w(TAG, "removeView", t);
            try {
                mWm.removeViewImmediate(root);
            } catch (Throwable ignored) {
                // gone already
            }
        }
    }

    private void detach() {
        mRoot = null;
        mContent = null;
        mSlide = null;
        mList = null;
        mScroll = null;
        mEmpty = null;
        mWarning = null;
        mMemText = null;
        mMemBar = null;
        mShowing = false;
        SlimRecents.showing(false);
        mAdded = false;
        mMain.removeCallbacks(mLate);
        mPending.clear();
        mItems = new ArrayList<>();
        mSwipes = null;
    }

    /** Home closes at once (hideRecentApps triggeredFromHomeKey), any other system dialog closer with the animation. */
    private void closeSystemDialogs(String reason) {
        if (SlimRecents.REASON_RECENTS.equals(reason)) return;    // the Recents key itself / our own broadcast
        hide(!"homekey".equals(reason));
    }

    // --- app sidebar (RecentController.addSidebarView / removeSidebarView) ------------------------------------------------

    private void addSidebar() {
        final String content = mSidebarContent;
        if (!SlimLogic.sidebarEnabled(mSidebarUse, content)) return;
        // The long-lived SystemUI window may belong to a different user.
        final int owner = mSettingsUser;
        final Context userContext = mSettingsContext;
        if (userContext == null) return;
        final float scale = mSidebarScale / 100f;
        // This open's window, not the list generation: a list reload keeps the sidebar.
        final Root window = mRoot;
        Runnable attach = new Runnable() {
            @Override public void run() {
                try {
                    if (window != mRoot || !mShowing || SlimTasks.currentUser() != owner || userLocked(owner)) return;
                    final SlimSidebar sidebar = new SlimSidebar(mCtx, SlimPanel.this, owner, scale, mSidebarNoLabels == 1,
                            SlimLogic.autoColor(mSidebarText) ? FOREGROUND : mSidebarText,
                            SlimLogic.autoColor(mSidebarBg) ? mTheme.scrim : mSidebarBg);
                    int width = SlimSidebar.widthPx(mCtx.getResources().getDisplayMetrics().density, scale);
                    mSidebar = sidebar;
                    mSidebarAttached = true;
                    sidebar.setOnApplyWindowInsetsListener(new View.OnApplyWindowInsetsListener() {
                        @Override public WindowInsets onApplyWindowInsets(View v, WindowInsets insets) {
                            Insets i = insets.getInsets(WindowInsets.Type.systemBars() | WindowInsets.Type.displayCutout());
                            v.setPadding(i.left, i.top, i.right, i.bottom);
                            return insets;
                        }
                    });
                    // Above the panel so a sidebar tap is not an outside touch.
                    mWm.addView(sidebar, params(width, !mLeft, "RecentAppSidebar", true));
                    mLoader.execute(new Runnable() {
                        String pack = mIconPack;
                        long labelStamp = labelVersion();
                        @Override public void run() {
                            final Runnable retry = this;
                            final List<Object> entries = SlimSidebar.load(userContext, content,
                                    SlimIcons.load(userContext, pack, labelStamp));
                            mMain.post(new Runnable() {
                                @Override public void run() {
                                    try {
                                        // closing the panel clears mSidebar
                                        if (mSidebar != sidebar || SlimTasks.currentUser() != owner
                                                || userLocked(owner)) return;
                                        long current = labelVersion();
                                        if (labelStamp != current) {
                                            pack = mIconPack;
                                            labelStamp = current;
                                            mLoader.execute(retry);
                                            return;
                                        }
                                        sidebar.setEntries(entries, mWm.getCurrentWindowMetrics().getBounds().height());
                                        Log.d(TAG, "app sidebar: " + entries.size() + " apps");
                                    } catch (Throwable t) { fail(t); }
                                }
                            });
                        }
                    });
                } catch (Throwable t) {
                    fail(t);
                }
            }
        };
        // Not in the panel's first frame (a second addView there delayed the panel's own slide): right after it
        // when recent_app_sidebar_open_simultaneously, else once the panel's slide is over.
        if (mSidebarSimultaneous == 1) mMain.post(attach);
        else mMain.postDelayed(attach, SlimLogic.SLIDE_IN_MS);
    }

    /** A locked user's apps are not filled in. Without the platform's lock check: as before. */
    private boolean userLocked(int user) {
        try {
            return mDeviceLocked != null && Boolean.TRUE.equals(mDeviceLocked.invoke(
                    mApp.getSystemService(android.app.KeyguardManager.class), user));
        } catch (Throwable t) {
            Log.w(TAG, "Cannot check the user lock", t);
            return false;
        }
    }

    private void removeSidebar(boolean animate, boolean launchQueued) {
        final SlimSidebar sidebar = mSidebar;
        if (!mSidebarAttached || sidebar == null) return;
        mSidebarAttached = false;
        mSidebar = null;
        if (launchQueued) sidebar.launchQueued();    // removeSidebarView; removeSidebarViewImmediate drops it
        WindowManager.LayoutParams lp = sidebar.getLayoutParams() instanceof WindowManager.LayoutParams
                ? (WindowManager.LayoutParams) sidebar.getLayoutParams() : null;
        removeWindow(sidebar, lp, animate);
    }

    @Override
    public void sidebarLaunched() {
        // an app of the sidebar started (a tap, or the queued one when recents closed): recents go at once, the
        // app's launch animation is what is seen; inside hide() itself (the queued app) there is nothing left to do
        if (mShowing && !mInHide) hide(false);
    }

    private boolean mInHide;

    @Override
    public void exit() {
        hide(true);
    }

    // --- views ------------------------------------------------------------------------------------------------------------

    private void build(boolean mem, String restriction) {
        mRoot = new Root(mCtx);
        mContent = new LinearLayout(mCtx);
        mContent.setOrientation(LinearLayout.VERTICAL);
        mContent.setBackgroundColor(mTheme.scrim);
        // RecentController.setGravityAndImageResources / slim_recent.xml: the container (the window's width) is padded
        // by slim_recents_elevation (20 dp) on its inner side and does not clip to it; the content in it is raised
        // (setElevation(50), pixels as in the original) and casts its shadow into that strip. The lock / pinning
        // message (slim_recent_keyguard.xml, mKeyguardView) is the whole window, flat.
        mSlide = new FrameLayout(mCtx);
        mSlide.setClipToPadding(false);
        mSlide.setClipChildren(false);
        mRoot.addView(mSlide, new FrameLayout.LayoutParams(FrameLayout.LayoutParams.MATCH_PARENT,
                FrameLayout.LayoutParams.MATCH_PARENT));
        if (restriction == null) {
            mSlide.setPadding(mLeft ? 0 : mEdge, 0, mLeft ? mEdge : 0, 0);
            mContent.setElevation(SlimLogic.CONTENT_ELEVATION_PX);
        }
        FrameLayout.LayoutParams contentLp = new FrameLayout.LayoutParams(FrameLayout.LayoutParams.MATCH_PARENT,
                FrameLayout.LayoutParams.MATCH_PARENT);
        mSlide.addView(mContent, contentLp);
        mRoot.setOnApplyWindowInsetsListener(new View.OnApplyWindowInsetsListener() {
            @Override
            public WindowInsets onApplyWindowInsets(View v, WindowInsets insets) {
                try {
                    Insets i = insets.getInsets(WindowInsets.Type.systemBars() | WindowInsets.Type.displayCutout());
                    if (mContent != null) mContent.setPadding(mLeft ? i.left : 0, i.top, mLeft ? 0 : i.right, i.bottom);
                } catch (Throwable t) {
                    fail(t);
                }
                return insets;
            }
        });

        if (restriction != null) {
            // slim_recent_keyguard.xml: the lock picture and the message, centred, instead of the cards
            mContent.setGravity(Gravity.CENTER);
            ImageView img = new ImageView(mCtx);
            img.setImageDrawable(SlimRes.drawable(mCtx, SlimRes.KEYGUARD, EMPTY_COLOR));
            mContent.addView(img, new LinearLayout.LayoutParams(dp(72), dp(72)));
            TextView msg = new TextView(mCtx);
            msg.setText(SlimText.get(mCtx, restriction));
            msg.setTextColor(EMPTY_COLOR);
            msg.setGravity(Gravity.CENTER_HORIZONTAL);
            LinearLayout.LayoutParams ml = new LinearLayout.LayoutParams(LinearLayout.LayoutParams.MATCH_PARENT,
                    LinearLayout.LayoutParams.WRAP_CONTENT);
            ml.topMargin = dp(8);
            mContent.addView(msg, ml);
            return;
        }

        if (mem) {
            // slim_recents_membar.xml
            LinearLayout bar = new LinearLayout(mCtx);
            bar.setOrientation(LinearLayout.VERTICAL);
            mMemText = new TextView(mCtx);
            int textColor = mMemTextColor;
            mMemText.setTextColor(SlimLogic.autoColor(textColor) ? 0xFFFFFFFF : textColor);    // no size: the theme's
            mMemText.setMaxLines(2);
            mMemText.setEllipsize(TextUtils.TruncateAt.END);
            mMemText.setTextAlignment(View.TEXT_ALIGNMENT_VIEW_START);
            LinearLayout.LayoutParams tl = new LinearLayout.LayoutParams(LinearLayout.LayoutParams.MATCH_PARENT,
                    LinearLayout.LayoutParams.WRAP_CONTENT);
            tl.setMarginStart(dp(25)); tl.setMarginEnd(dp(25)); tl.topMargin = dp(5);    // the bar's margins
            bar.addView(mMemText, tl);
            mMemBar = new ProgressBar(mCtx, null, android.R.attr.progressBarStyleHorizontal);
            int barColor = mMemBarColor;
            int fill = SlimLogic.autoColor(barColor) ? mTheme.accent : barColor | 0xFF000000;
            mMemBar.setProgressTintList(ColorStateList.valueOf(fill));
            mMemBar.setProgressBackgroundTintList(ColorStateList.valueOf((fill & 0x00FFFFFF) | 0x4D000000));
            LinearLayout.LayoutParams bl = new LinearLayout.LayoutParams(LinearLayout.LayoutParams.MATCH_PARENT,
                    LinearLayout.LayoutParams.WRAP_CONTENT);
            bl.setMargins(dp(25), dp(7), dp(25), 0);
            bar.addView(mMemBar, bl);
            // slim_recents_membar.xml: the block as high as its text and bar, raised by recent_membar_elevation
            bar.setElevation(dp(SlimLogic.MEMBAR_ELEVATION_DP));
            // Do not expose a long-click action or its spoken hint when the gesture is disabled.
            // The memory value itself remains available in mMemText.
            if (mMemClear) {
                bar.setContentDescription(SlimText.get(mCtx, "Memory. Touch and hold to close all apps"));
                bar.setOnLongClickListener(new View.OnLongClickListener() {
                    @Override
                    public boolean onLongClick(View v) {
                        try {
                            // RecentController.mMemBarLongClickListener; true = handled, which also gives the
                            // long-press haptic (View.performLongClick)
                            return mMemClear && clearAll("RAM bar long press");
                        } catch (Throwable t) {
                            fail(t);
                            return false;
                        }
                    }
                });
            }
            mContent.addView(bar, new LinearLayout.LayoutParams(LinearLayout.LayoutParams.MATCH_PARENT,
                    LinearLayout.LayoutParams.WRAP_CONTENT));
            if (mMemFree >= 0) showMemory();    // the last figures; afterAdd() fetches fresh ones
        }

        // slim_recent.xml @id/empty_recent: the empty picture (turned round on the left edge)
        mEmpty = new ImageView(mCtx);
        mEmpty.setImageDrawable(SlimRes.drawable(mCtx, SlimRes.EMPTY, EMPTY_COLOR));
        mEmpty.setScaleType(ImageView.ScaleType.CENTER_INSIDE);
        mEmpty.setRotation(mLeft ? 180 : 0);
        mEmpty.setContentDescription(emptyText());
        mEmpty.setVisibility(View.GONE);
        LinearLayout.LayoutParams el = new LinearLayout.LayoutParams(LinearLayout.LayoutParams.MATCH_PARENT, 0, 1f);
        el.gravity = Gravity.CENTER;
        mContent.addView(mEmpty, el);

        mScroll = new ListScroll(mCtx);
        mScroll.setFillViewport(true);
        mScroll.setVerticalScrollBarEnabled(false);
        mScroll.setOverScrollMode(View.OVER_SCROLL_NEVER);
        // no fading edge (the original has none; it made every scrolled frame draw the list through a layer)
        mList = new LinearLayout(mCtx);
        mList.setOrientation(LinearLayout.VERTICAL);
        mList.setGravity(Gravity.BOTTOM);
        // RecyclerView's item animator: a card that goes fades, the others move into its place (150 ms); cards being
        // added (the first build, the older cards a few per frame) do not animate
        android.animation.LayoutTransition lt = new android.animation.LayoutTransition();
        lt.disableTransitionType(android.animation.LayoutTransition.APPEARING);
        lt.disableTransitionType(android.animation.LayoutTransition.CHANGE_APPEARING);
        lt.disableTransitionType(android.animation.LayoutTransition.CHANGING);
        lt.setDuration(SlimLogic.REMOVE_MS);
        // from the card's alpha as it is: a card swiped out or faded by close all is already at 0 and must not
        // come back for a second fade (the default animator starts at 1)
        lt.setAnimator(android.animation.LayoutTransition.DISAPPEARING,
                android.animation.ObjectAnimator.ofFloat((View) null, View.ALPHA, 0f));
        lt.setStartDelay(android.animation.LayoutTransition.CHANGE_DISAPPEARING, 0);
        mList.setLayoutTransition(lt);
        mScroll.addView(mList, new FrameLayout.LayoutParams(FrameLayout.LayoutParams.MATCH_PARENT,
                FrameLayout.LayoutParams.WRAP_CONTENT));
        mContent.addView(mScroll, new LinearLayout.LayoutParams(LinearLayout.LayoutParams.MATCH_PARENT, 0, 1f));

        // slim_recent.xml @id/recent_warning_content: red, the delete picture 30 dp from the top
        LinearLayout warning = new LinearLayout(mCtx);
        warning.setOrientation(LinearLayout.VERTICAL);
        warning.setGravity(Gravity.TOP | Gravity.CENTER_HORIZONTAL);
        warning.setBackgroundColor(0xFFFF0000);
        ImageView del = new ImageView(mCtx);
        del.setImageDrawable(SlimRes.drawable(mCtx, SlimRes.DELETE, 0xFFFFFFFF));
        LinearLayout.LayoutParams dl = new LinearLayout.LayoutParams(dp(32), dp(32));
        dl.topMargin = dp(30);
        warning.addView(del, dl);
        warning.setVisibility(View.GONE);
        mWarning = warning;
        mSlide.addView(warning, new FrameLayout.LayoutParams(contentLp));
    }

    private CharSequence emptyText() {
        try {
            int id = mCtx.getResources().getIdentifier("recents_empty_message", "string", mCtx.getPackageName());
            if (id != 0) return mCtx.getText(id);
        } catch (Throwable ignored) {
            // the literal below
        }
        return SlimText.get(mCtx, "No recent items");
    }

    /** The last memory figures (MB free, MB total), shown at once on the next open until the fresh ones arrive. */
    private int mMemFree = -1, mMemTotal = -1;

    /**
     * RecentController.updateMemoryStatus. getMemoryInfo is a binder call into the activity manager: made on the
     * system thread, the bar shows the last figures meanwhile.
     */
    private void updateMemory() {
        if (mMemText == null || mMemBar == null) return;
        if (mMemFree >= 0) showMemory();
        final int generation = mGeneration;
        mSystem.execute(new Runnable() {
            @Override
            public void run() {
                try {
                    ActivityManager.MemoryInfo info = new ActivityManager.MemoryInfo();
                    mApp.getSystemService(ActivityManager.class).getMemoryInfo(info);
                    final int free = SlimLogic.megabytes(info.availMem), total = SlimLogic.megabytes(info.totalMem);
                    mMain.post(new Runnable() {
                        @Override
                        public void run() {
                            try {
                                mMemFree = free;
                                mMemTotal = total;
                                if (generation == mGeneration) showMemory();
                            } catch (Throwable t) {
                                fail(t);
                            }
                        }
                    });
                } catch (Throwable t) {
                    Log.w(TAG, "getMemoryInfo", t);
                }
            }
        });
    }

    private void showMemory() {
        if (mMemText == null || mMemBar == null) return;
        mMemText.setText(SlimText.get(mCtx, "RAM: %s MB free").replace("%s", String.format(mCtx.getResources().getConfiguration().getLocales().get(0), "%d", mMemFree)));
        mMemBar.setMax(Math.max(1, mMemTotal));
        mMemBar.setProgress(mMemFree);
    }

    private void updateMemoryLater() {
        mMain.postDelayed(new Runnable() {
            @Override
            public void run() {
                try {
                    updateMemory();
                } catch (Throwable t) {
                    fail(t);
                }
            }
        }, 500);
    }

    private void updateEmpty() {
        if (mList == null || mEmpty == null || mScroll == null) return;
        boolean empty = mList.getChildCount() == 0;
        mEmpty.setVisibility(empty ? View.VISIBLE : View.GONE);
        mScroll.setVisibility(empty ? View.GONE : View.VISIBLE);
    }

    /** The cards in the original adapter's order (first = the bottom one). */
    private List<SlimCardView> cards() {
        List<SlimCardView> out = new ArrayList<>();
        if (mList == null) return out;
        for (int i = mList.getChildCount() - 1; i >= 0; i--) {
            View v = mList.getChildAt(i);
            if (v instanceof SlimCardView) out.add((SlimCardView) v);
        }
        return out;
    }

    // --- tasks ------------------------------------------------------------------------------------------------------------

    /** The list of the last open: shown when this open's fresh list is late (SlimLogic.LIST_WAIT_MS). */
    private List<SlimTasks.Item> mLast;
    private final Set<Integer> mRemoving = new java.util.HashSet<>();
    private volatile long mRemovalVersion;
    /** The panel's window is on screen (show() waits for the list, as RecentController.toggle waits for the preload). */
    private boolean mAdded;
    private long mLastLabelVersion;
    private List<SlimTasks.Item> mItems = new ArrayList<>();

    private void forgetLabels(String pkg) {
        SlimTasks.labels.forget(pkg);
        mLast = null;
        mPreload = null;
    }

    /** Main thread. An older snapshot can include newly hidden tasks or use a different cap/expansion mode. */
    private long mListSettingsVersion;

    private void invalidateTaskSettings() {
        mListSettingsVersion++;
        mLast = null;
        mPreload = null;
    }

    private long labelVersion() {
        // PM icons and labels in SlimTasks.load() use the application context.
        Configuration config = mApp.getResources().getConfiguration();
        return SlimTasks.labels.configure(mIconPack, config.getLocales().toLanguageTags(), config.densityDpi,
                config.uiMode & Configuration.UI_MODE_NIGHT_MASK);
    }

    /** The width a card's preview is drawn at: the cards' column minus the card and preview margins. */
    private int thumbWidth() {
        return Math.max(1, SlimLogic.contentWidthPx(mWidth, mEdge) - dp(5) * 2 - dp(4) * 2);
    }

    /**
     * RecentController.toggle / preloadRecentApps: the list is loaded first and the panel appears with it, so the
     * window manager slides in a finished panel. When the list takes longer than SlimLogic.LIST_WAIT_MS the panel
     * comes with the last open's list (or none) and the fresh one replaces it.
     */
    private void load() {
        final int generation = ++mGeneration;
        long now = android.os.SystemClock.uptimeMillis();
        Pending p = mPreload;
        mPreload = null;
        final long stamp = labelVersion();
        if (mLastLabelVersion != stamp) mLast = null;
        final boolean preloaded = p != null && matchesList(p, stamp) && SlimLogic.preloadFresh(p.started, now);
        if (!preloaded) p = startLoad();
        final Pending use = p;
        Runnable consume = new Runnable() {
            @Override
            public void run() {
                try {
                    if (generation != mGeneration || !mShowing) return;
                    mMain.removeCallbacks(mLate);
                    if (mSettingsUser < 0 || mSettingsUser != SlimTasks.currentUser()) {
                        profileChanged();
                        return;
                    }
                    if (!matchesList(use, labelVersion())) {
                        load();
                        return;
                    }
                    long t = android.os.SystemClock.uptimeMillis();
                    Log.d(TAG, "list in " + (t - use.started) + " ms" + (preloaded ? " (preloaded on touch-down)" : "")
                            + (mAdded ? ", the panel was already up" : ""));
                    mLastLabelVersion = use.labelVersion;
                    mLast = use.result.items;
                    populate(use.result.items, generation);
                    addWindow();
                } catch (Throwable e) {
                    fail(e);
                }
            }
        };
        mMain.postDelayed(mLate, SlimLogic.LIST_WAIT_MS);
        if (use.done) consume.run();
        else use.consumer = consume;
    }

    /** A task list being loaded (for a preload, a warm-up or an open) and, once there, its result. Main thread. */
    private static final class Pending {
        long started;
        long labelVersion;
        String favoritesValue;
        long removalVersion;
        long settingsVersion;
        Set<Integer> removing;
        boolean done;
        SlimTasks.Result result;
        Runnable consumer;
    }

    private boolean matchesList(Pending p, long labels) {
        return p.labelVersion == labels && p.removalVersion == mRemovalVersion
                && p.settingsVersion == mListSettingsVersion && java.util.Objects.equals(p.favoritesValue, mFavoritesValue);
    }

    /** The touch-down's list (Recents.preloadRecentApps), for the press that follows. */
    private Pending mPreload;

    private Pending startLoad() {
        final SlimTasks.Request rq = new SlimTasks.Request();
        rq.states = mStates.isEmpty() ? java.util.Collections.emptyMap() : new HashMap<>(mStates);
        rq.blacklist = mBlacklist;
        rq.favorites = SlimLogic.favorites(mFavoritesValue);
        rq.max = mMaxApps;
        rq.mode = mMode;
        rq.iconPack = mIconPack;
        rq.owner = mSettingsUser;
        rq.settingsContext = mSettingsContext;
        rq.firstExpanded = SlimLogic.firstExpandedItems(
                mCtx.getResources().getConfiguration().orientation == Configuration.ORIENTATION_LANDSCAPE,
                mCtx.getResources().getConfiguration().smallestScreenWidthDp);
        final Pending p = new Pending();
        p.labelVersion = rq.labelVersion = labelVersion();
        p.started = android.os.SystemClock.uptimeMillis();
        p.favoritesValue = mFavoritesValue;
        p.settingsVersion = mListSettingsVersion;
        synchronized (mRemoving) {
            p.removalVersion = mRemovalVersion;
            if (!mRemoving.isEmpty()) p.removing = new java.util.HashSet<>(mRemoving);
        }
        mLoader.execute(new Runnable() {
            @Override
            public void run() {
                SlimTasks.Result loaded;
                try {
                    loaded = rq.blacklist == null ? new SlimTasks.Result() : SlimTasks.load(mApp, rq);
                    if (p.removing != null) removeIds(loaded.items, p.removing);
                } catch (Throwable t) {
                    Log.e(TAG, "loading the task list", t);
                    loaded = new SlimTasks.Result();
                }
                final SlimTasks.Result result = loaded;
                mMain.post(new Runnable() {
                    @Override
                    public void run() {
                        try {
                            p.result = result;
                            p.done = true;
                            if (p.consumer != null) p.consumer.run();
                            else if (!mShowing && matchesList(p, labelVersion())) {
                                mLastLabelVersion = p.labelVersion;
                                mLast = result.items;
                            }
                        } catch (Throwable t) {
                            fail(t);
                        }
                    }
                });
            }
        });
        return p;
    }

    /** RecentController.preloadRecentApps: the Recents button was touched; the press follows. */
    void preload() {
        if (mShowing) return;
        ensureContext();
        registerOnce();
        readSettings();
        mPreload = startLoad();
    }

    /** After SystemUI's start: everything a first open would set up, and one list (labels and icons cached). */
    void warmUp() {
        if (mShowing) return;
        long t = android.os.SystemClock.uptimeMillis();
        ensureContext();
        registerOnce();
        readSettings();
        // Direct Boot can expose an empty recent-task list even when the previous session had cards.
        // Our unlock receiver is registered before this check, so a racing unlock is observed.
        if (SlimTasks.currentUser() == android.os.Process.myUid() / 100000) {
            android.os.UserManager users = mApp.getSystemService(android.os.UserManager.class);
            if (users != null && !users.isUserUnlocked()) {
                mWarmAfterUnlock = true;
                return;
            }
        }
        startLoad();
        Log.d(TAG, "warm-up: window context, settings and observers in " + (android.os.SystemClock.uptimeMillis() - t)
                + " ms, task list loading");
    }

    /** The fresh list is late: the panel comes now, with the last open's list. */
    private final Runnable mLate = new Runnable() {
        @Override
        public void run() {
            try {
                if (!mShowing || mAdded) return;
                if (mSettingsUser < 0 || mSettingsUser != SlimTasks.currentUser()) {
                    profileChanged();
                    return;
                }
                Log.d(TAG, "list late, panel opens with the last one (" + (mLast != null ? mLast.size() : 0) + " cards)");
                if (mLast != null && mLastLabelVersion == labelVersion()) populate(mLast, mGeneration);
                addWindow();
            } catch (Throwable t) {
                fail(t);
            }
        }
    };

    /** The panel's window goes up (once per open), then what belongs to it. */
    private void addWindow() {
        if (mAdded || mRoot == null) return;
        mAdded = true;
        mWm.addView(mRoot, params(mWidth, mLeft, "RecentControlPanel", false));
        afterAdd();
    }

    /**
     * The cards, newest at the bottom (setReverseLayout(true)). The ones that fill the window are built at once,
     * older ones a few per frame after that; previews come from the preview threads, those of expanded cards first.
     */
    private void populate(List<SlimTasks.Item> items, int generation) {
        populate(items, generation, true);
    }

    private void populate(List<SlimTasks.Item> items, int generation, boolean resetAnchor) {
        if (mList == null) return;
        android.animation.LayoutTransition lt = mList.getLayoutTransition();
        mList.setLayoutTransition(null);
        mList.removeAllViews();
        mList.setLayoutTransition(lt);
        mItems = new ArrayList<>(items);
        mSwipes = null;
        int[] colors = new int[items.size()];
        for (int i = 0; i < colors.length; i++) colors[i] = items.get(i).color;
        mOwnColors = SlimLogic.ownColors(colors, mTheme.accent);
        int[] ids = new int[items.size()];
        for (int i = 0; i < ids.length; i++) ids[i] = items.get(i).persistentId;
        SlimThumbs.retain(ids);
        // the list's height: the window less the system bars and the RAM bar (roughly; one card too many is fine)
        float density = mCtx.getResources().getDisplayMetrics().density;
        int height = mWm.getCurrentWindowMetrics().getBounds().height() - dp(mMemText != null ? 110 : 72);
        int[] heights = new int[items.size()];
        for (int i = 0; i < heights.length; i++) {
            SlimTasks.Item it = items.get(i);
            boolean preview = !it.top && SlimLogic.isExpanded(it.state, mMode) && SlimThumbs.cached(it.persistentId) != null;
            heights[i] = SlimLogic.cardHeightPx(density, preview, thumbWidth());
        }
        int first = SlimLogic.firstBatch(height, heights);
        List<SlimCardView> built = new ArrayList<>();
        for (mBuilt = 0; mBuilt < first; mBuilt++) built.add(addCard(mBuilt));
        requestThumbnails(built, generation);
        if (mBuilt < mItems.size()) mList.postOnAnimation(new BuildMore(mItems));
        updateEmpty();
        if (resetAnchor && mScroll != null) mScroll.resetAnchor();
    }

    /** Builds the next few older cards, one frame after the other, while the list it was made for is up. */
    private final class BuildMore implements Runnable {
        private final List<SlimTasks.Item> mFor;

        BuildMore(List<SlimTasks.Item> items) {
            mFor = items;
        }

        @Override
        public void run() {
            try {
                if (mList == null || !mShowing || mItems != mFor) return;
                List<SlimCardView> built = new ArrayList<>();
                int end = Math.min(mItems.size(), mBuilt + SlimLogic.CARDS_PER_FRAME);
                for (; mBuilt < end; mBuilt++) built.add(addCard(mBuilt));
                requestThumbnails(built, mGeneration);
                if (mBuilt < mItems.size()) mList.postOnAnimation(this);
            } catch (Throwable t) {
                fail(t);
            }
        }
    }

    private SlimCardView addCard(int i) {
        SlimTasks.Item item = mItems.get(i);
        // An older request may finish after a user toggles a late-painted or duplicate document card.
        if (!mStates.isEmpty()) {
            Integer override = mStates.get(item.identifier);
            if (override != null) {
                item.state = (item.state & ~(SlimLogic.STATE_EXPANDED | SlimLogic.STATE_COLLAPSED)) | override;
            }
        }
        // A header also exposes the task title, album art and accessibility descriptions.
        boolean allowed = previewAllowed(item);
        if (!allowed) redact(item);
        // the now-playing app's album-art colour is always used as it is (getCardBackgroundColor)
        boolean ownColor = allowed && ((mOwnColors != null && i < mOwnColors.length && mOwnColors[i])
                || (item.media && item.color != 0));
        SlimCardView card = new SlimCardView(mCtx, item, mTheme, ownColor, mRadiusDp, mMode, mPinning, this);
        if (!item.top && mMode != SlimLogic.MODE_DISABLED) {
            Bitmap cached = allowed ? SlimThumbs.cached(item.persistentId) : null;
            if (cached != null) card.setThumbnail(cached);
        }
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(LinearLayout.LayoutParams.MATCH_PARENT,
                LinearLayout.LayoutParams.WRAP_CONTENT);
        lp.setMargins(dp(5), dp(5), dp(5), dp(5));
        mList.addView(card, 0, lp);    // newest at the bottom (setReverseLayout(true))
        return card;
    }

    /** Expanded cards' previews first (they change the layout), then the others' (only their arrow depends on it). */
    private void requestThumbnails(List<SlimCardView> cards, int generation) {
        if (mMode == SlimLogic.MODE_DISABLED) return;
        for (SlimCardView c : cards) {
            if (c.isExpanded()) loadThumbnail(c, generation);
        }
        for (SlimCardView c : cards) {
            if (!c.isExpanded()) loadThumbnail(c, generation);
        }
    }

    /** A card the user expanded: its preview now when it has none yet. */
    @Override
    public void wantsThumbnail(SlimCardView card) {
        if (!boundCard(card)) return;
        if (!card.hasThumbnail()) loadThumbnail(card, mGeneration);
    }

    private void loadThumbnail(final SlimCardView card, final int generation) {
        if (card.item.top || !guardCard(card)) return;
        final int id = card.item.persistentId;
        final String pkg = card.item.pkg;
        final SlimThumbs.Entry request = SlimThumbs.request(id, thumbWidth());
        mThumbs.execute(new Runnable() {
            @Override
            public void run() {
                if (generation != mGeneration) return;
                final Bitmap b = SlimThumbs.load(id, pkg, request);
                // A missing snapshot must also replace a preview bound from the cache.
                mMain.post(new Runnable() {
                    @Override
                    public void run() {
                        try {
                            if (generation != mGeneration || !mShowing) return;
                            // A profile lock can invalidate this request after load() returned.
                            if (SlimThumbs.cached(id) != b) return;
                            boolean first = mPending.isEmpty();
                            mPending.put(card, b);
                            if (first && mList != null) mList.postOnAnimation(mBatch);
                        } catch (Throwable t) {
                            fail(t);
                        }
                    }
                });
            }
        });
    }

    private void applyPending() {
        if (mPending.isEmpty()) return;
        Map<SlimCardView, Bitmap> pending = new HashMap<>(mPending);
        mPending.clear();
        for (Map.Entry<SlimCardView, Bitmap> e : pending.entrySet()) {
            SlimCardView card = e.getKey();
            if (card.getParent() == null || !guardCard(card)) continue;
            if (SlimThumbs.cached(card.item.persistentId) == e.getValue()) card.setThumbnail(e.getValue());
        }
    }

    // Samsung RecentTasks.getDedicatedTaskIdsLocked accepts USER_ALL (-1), including work profiles.
    // The service returns null when dedicated memory is disabled. A failed query is different.
    private static List<?> keepOpenTasks() {
        try {
            Object service = ActivityManager.class.getMethod("getService").invoke(null);
            List<?> ids = (List<?>) Class.forName("android.app.IActivityManager")
                    .getMethod("getLongLiveTaskIdsForUser", int.class).invoke(service, -1);
            return ids != null ? ids : java.util.Collections.emptyList();
        } catch (Throwable t) {
            Log.w(TAG, "Cannot check Keep open tasks", t);
            return null;
        }
    }

    /** RecentPanelView.hasClearableTasks. */
    private boolean hasClearable() {
        if (!refreshFavorites()) return false;
        List<?> locked = keepOpenTasks();
        for (SlimTasks.Item item : mItems) {
            if (!SlimLogic.keptByClearAll(item.favorite, item.persistentId, locked)) return true;
        }
        return false;
    }

    private boolean hasProtectedTask() {
        if (!refreshFavorites()) return true;
        List<?> locked = keepOpenTasks();
        for (SlimTasks.Item item : mItems) {
            if (SlimLogic.keptByClearAll(item.favorite, item.persistentId, locked)) return true;
        }
        return false;
    }

    /**
     * RecentPanelView.removeAllApplications + RecentController's callers: every listed card goes, the app on screen
     * too (the original makes no exception for it); favourites and Keep open tasks stay. The panel closes when nothing stayed.
     * False when there was nothing to close (hasClearableTasks), as the original's long-press listener.
     */
    private boolean clearAll(String why) {
        if (mList == null) return false;
        final int owner = mSettingsUser;
        if (owner < 0 || owner != SlimTasks.currentUser()) return false;
        List<?> locked = keepOpenTasks();
        if (!refreshFavorites()) return false;
        final android.content.ContentResolver resolver = mResolver;
        final Map<Integer, String> identifiers = new HashMap<>();
        final Map<Integer, String> gone = new java.util.LinkedHashMap<>();
        for (SlimTasks.Item item : mItems) {
            if (SlimLogic.keptByClearAll(item.favorite, item.persistentId, locked)) continue;
            gone.put(item.persistentId, item.pkg);
            identifiers.put(item.persistentId, item.identifier);
            mStates.remove(item.identifier);
            SlimThumbs.remove(item.persistentId);
        }
        if (gone.isEmpty()) return false;
        final Set<Integer> ids = gone.keySet();
        forgetTasks(ids);
        final Set<Integer> remaining = new java.util.HashSet<>(ids);
        final Runnable reconcile = reconcileRemovals(owner, remaining, mRemovalVersion + 1);
        mActions.execute(new Runnable() {
            @Override
            public void run() {
                int removed = 0;
                try {
                    // Each Binder call may outlive a change to the next task's protection.
                    // Query on the action worker before each dispatch, including retries.
                    java.util.function.IntPredicate clearable = id -> {
                        List<?> live = keepOpenTasks();
                        if (live == null) throw new IllegalStateException("Missing Keep open reply");
                        if (live.contains(id)) return false;
                        return !SlimLogic.favorites(readFavorites(resolver, owner)).contains(identifiers.get(id));
                    };
                    for (Map.Entry<Integer, String> entry : gone.entrySet()) {
                        if (owner != SlimTasks.currentUser()) return;
                        int id = entry.getKey();
                        if (clearable.test(id) && SlimTasks.remove(id, entry.getValue(), owner, clearable)) {
                            remaining.remove(id);
                            removed++;
                        }
                    }
                    Log.d(TAG, why + ": removed " + removed + " of " + gone.size());
                } catch (Throwable t) {
                    Log.w(TAG, "Stopping queued removals after " + removed + " tasks", t);
                } finally {
                    finishRemoval(ids);
                    if (!remaining.isEmpty()) reconcile.run();
                }
            }
        });
        // Only materialized views need an exit animation. Deferred tasks were removed from the model above.
        for (final SlimCardView card : cards()) {
            if (!ids.contains(card.item.persistentId)) continue;
            card.animate().alpha(0f).setDuration(SlimLogic.SCALE_MS).setListener(new AnimatorListenerAdapter() {
                @Override
                public void onAnimationEnd(Animator animation) {
                    try {
                        if (mList != null) mList.removeView(card);
                        updateEmpty();
                    } catch (Throwable t) {
                        fail(t);
                    }
                }
            }).start();
        }
        if (mItems.isEmpty()) hide(true);
        else updateMemoryLater();
        return true;
    }

    private boolean canReconcile(int owner, int generation, List<SlimTasks.Item> survivors) {
        return mShowing && mAdded && !mRestricted && mList != null && mItems == survivors
                && mGeneration == generation && mSettingsUser == owner && owner == SlimTasks.currentUser();
    }

    /**
     * Capture the panel on the main thread. The action worker returns only IDs it could not
     * remove. A full load() would advance the window generation and cancel pending sidebar work.
     */
    private Runnable reconcileRemovals(int owner, Set<Integer> remaining, long finished) {
        final List<SlimTasks.Item> survivors = mItems;
        final int generation = mGeneration;
        final long settings = mListSettingsVersion;
        class Refresh implements Runnable {
            @Override
            public void run() {
                mMain.post(this::request);
            }

            private void request() {
                try {
                    if (!canReconcile(owner, generation, survivors) || mRemovalVersion != finished
                            || mListSettingsVersion != settings || mBlacklist == null) return;
                    refreshFavorites();
                    if (owner != SlimTasks.currentUser()) return;
                    Pending p = startLoad();
                    p.consumer = () -> accept(p);
                } catch (RuntimeException e) {
                    Log.w(TAG, "Cannot refresh protected tasks", e);
                }
            }

            private void accept(Pending p) {
                if (!canReconcile(owner, generation, survivors) || !matchesList(p, labelVersion())
                        || mBlacklist == null || !mBlacklist.equals(hiddenApps())) return;
                // Accept only originally listed cards. A stale service result must not undo
                // successful removals, backfill older apps or erase an existing survivor.
                Set<Integer> visible = new java.util.HashSet<>();
                for (SlimTasks.Item item : survivors) visible.add(item.persistentId);
                List<SlimTasks.Item> restored = new ArrayList<>();
                for (SlimTasks.Item item : p.result.items) {
                    if (visible.remove(item.persistentId) || remaining.contains(item.persistentId)) {
                        restored.add(item);
                    }
                }
                if (!visible.isEmpty() || restored.size() <= survivors.size()) return;
                mLastLabelVersion = p.labelVersion;
                mLast = restored;
                populate(restored, generation, false);
            }
        }
        return new Refresh();
    }

    /** Main thread. Preserve the surviving card models, color indices and already-built prefix. */
    private void forgetTasks(Set<Integer> ids) {
        synchronized (mRemoving) {
            mRemovalVersion++;
            mRemoving.addAll(ids);
        }
        if (mLast != null) removeIds(mLast, ids);
        for (int i = mItems.size() - 1; i >= 0; i--) {
            if (!ids.contains(mItems.get(i).persistentId)) continue;
            if (mOwnColors != null) {
                System.arraycopy(mOwnColors, i + 1, mOwnColors, i, mItems.size() - i - 1);
            }
            mItems.remove(i);
            if (i < mBuilt) mBuilt--;
        }
    }

    private static void removeIds(List<SlimTasks.Item> items, Set<Integer> ids) {
        for (int i = items.size() - 1; i >= 0; i--) {
            if (ids.contains(items.get(i).persistentId)) items.remove(i);
        }
    }

    /** The next fresh service result decides whether a refused removal is visible again. */
    private void finishRemoval(Set<Integer> ids) {
        synchronized (mRemoving) {
            mRemoving.removeAll(ids);
            mRemovalVersion++;
        }
    }

    // --- SlimCardView.Host ----------------------------------------------------------------------------------------------

    // View posts PerformClick. The old window may still be attached after hide(), and the
    // foreground settings may already belong to another user. Work tasks keep their own userId.
    private boolean boundCard(SlimCardView card) {
        return mShowing && mList != null && card.getParent() == mList
                && card.item.owner >= 0 && card.item.owner == mSettingsUser;
    }

    /** RecentPanelView.startApplication: start (or bring back) the task, drop a queued sidebar app, close. */
    @Override
    public void open(SlimCardView card) {
        if (!boundCard(card)) return;
        final int owner = mSettingsUser;
        final SlimTasks.Item item = card.item;
        if (mSidebar != null) mSidebar.cancelQueued();    // RecentController.onLaunchApplication
        // gone at once: the app's launch animation (slim_recents_app_enter) is what is seen, not the panel
        // sliding out over it for 450 ms
        hide(false);
        mActions.execute(new Runnable() {
            @Override
            public void run() {
                SlimTasks.start(mApp, item, owner);
            }
        });
    }

    // Main-thread state for the current list. A second swipe invalidates an in-flight
    // refresh, so retain every refusal until a new list replaces this one.
    private static final class Swipes {
        int pending;
        final Set<Integer> refused = new java.util.HashSet<>();
    }

    private Swipes mSwipes;

    /** RecentPanelView.removeApplication: the card went; the last one closes the panel. */
    @Override
    public void dismissed(SlimCardView card) {
        // The swipe animation can finish after the panel has rebound to another user.
        final int owner = card.item.owner;
        if (owner < 0 || owner != mSettingsUser) return;
        if (owner != SlimTasks.currentUser()) {
            profileChanged();
            return;
        }
        mStates.remove(card.item.identifier);
        final int id = card.item.persistentId;
        final String pkg = card.item.pkg;
        SlimThumbs.remove(id);
        final Set<Integer> ids = java.util.Collections.singleton(id);
        forgetTasks(ids);
        final int generation = mGeneration;
        final List<SlimTasks.Item> survivors = mItems;
        final long settings = mListSettingsVersion;
        if (mSwipes == null) mSwipes = new Swipes();
        final Swipes swipes = mSwipes;
        swipes.pending++;
        mActions.execute(new Runnable() {
            @Override
            public void run() {
                boolean removed = false;
                try {
                    removed = SlimTasks.remove(id, pkg, owner);
                } finally {
                    finishRemoval(ids);
                    final boolean confirmed = removed;
                    mMain.post(() -> {
                        swipes.pending--;
                        try {
                            if (!canReconcile(owner, generation, survivors)
                                    || mListSettingsVersion != settings) return;
                            if (!confirmed) swipes.refused.add(id);
                            if (swipes.pending == 0 && !swipes.refused.isEmpty()) {
                                reconcileRemovals(owner, swipes.refused, mRemovalVersion).run();
                            }
                            if (confirmed) announceClosed(card);
                        } catch (RuntimeException e) {
                            Log.w(TAG, "Cannot finish swipe", e);
                        }
                    });
                }
            }
        });
        removeCard(card, false);
    }

    private void announceClosed(SlimCardView card) {
        guardCard(card);    // The profile may have locked while the removal was queued.
        mList.announceForAccessibility(SlimText.get(mCtx, "%s closed").replace("%s", String.valueOf(card.item.label)));
    }

    private void removeCard(SlimCardView card, boolean confirmed) {
        if (mList == null) return;
        mList.removeView(card);
        if (confirmed) announceClosed(card);
        if (mItems.isEmpty()) {
            hide(true);    // "All apps were removed? Close recents panel."
            return;
        }
        updateEmpty();
        updateMemoryLater();
    }

    /** OPTION_INFO: the app's settings page, recents closed. */
    @Override
    public void info(SlimCardView card) {
        if (!boundCard(card) || card.item.owner != SlimTasks.currentUser()) return;
        String pkg = card.item.pkg;
        hide(false);    // an activity starts
        if (pkg == null) return;
        try {
            Intent intent = new Intent(Settings.ACTION_APPLICATION_DETAILS_SETTINGS, Uri.fromParts("package", pkg, null));
            intent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
            SlimTasks.startForUser(mApp, card.item.userId, intent, SlimTasks.launchOptions(mApp));
        } catch (Throwable t) {
            Log.w(TAG, "app info " + pkg, t);
        }
    }

    /** OPTION_KILL: force stop and remove; the card goes only when that worked. */
    @Override
    public void kill(final SlimCardView card) {
        if (!boundCard(card)) return;
        // A work task can belong to a profile of the user who opened the panel.
        final int owner = mSettingsUser;
        if (owner < 0 || owner != SlimTasks.currentUser()) return;
        final String pkg = card.item.pkg;
        final int id = card.item.persistentId;
        final int generation = mGeneration;
        mActions.execute(new Runnable() {
            @Override
            public void run() {
                // A user switch can happen while earlier removals drain.
                if (owner != SlimTasks.currentUser()) return;
                final boolean killed = SlimSystem.forceStop(mApp, pkg, id, card.item.userId, owner);
                mMain.post(new Runnable() {
                    @Override
                    public void run() {
                        try {
                            if (!killed) return;
                            Set<Integer> ids = java.util.Collections.singleton(id);
                            forgetTasks(ids);
                            finishRemoval(ids);
                            if (!mShowing) return;
                            if (generation != mGeneration) {
                                load();
                                return;
                            }
                            mStates.remove(card.item.identifier);
                            SlimThumbs.remove(id);
                            removeCard(card, true);
                        } catch (Throwable t) {
                            fail(t);
                        }
                    }
                });
            }
        });
    }

    /** OPTION_MULTIWINDOW tapped: split with the newest other dockable card (findSplitPartner). */
    @Override
    public void split(SlimCardView card) {
        if (!boundCard(card)) return;
        List<SlimCardView> cards = cards();
        int[] ids = new int[cards.size()];
        boolean[] dockable = new boolean[cards.size()];
        for (int i = 0; i < ids.length; i++) {
            ids[i] = cards.get(i).item.persistentId;
            dockable[i] = cards.get(i).item.dockable;
        }
        int partner = SlimLogic.splitPartner(ids, dockable, card.item.persistentId);
        startSplit(card.item, partner < 0 ? null : find(partner));
    }

    /** The split button dragged onto another card: split with that one (ItemTouchHelper.Callback.clearView). */
    @Override
    public void splitDrop(SlimCardView card, float rawY) {
        if (!boundCard(card)) return;
        int[] loc = new int[2];
        for (SlimCardView other : cards()) {
            if (other == card) continue;
            other.getLocationOnScreen(loc);
            if (rawY >= loc[1] && rawY < loc[1] + other.getHeight()) {
                startSplit(card.item, other.item);
                return;
            }
        }
        split(card);    // let go over no card: as a tap
    }

    private SlimTasks.Item find(int taskId) {
        for (SlimCardView c : cards()) {
            if (c.item.persistentId == taskId) return c.item;
        }
        return null;
    }

    /** RecentPanelView.startSplit: the dragged / tapped app top or left, the partner bottom or right, 50:50. */
    private void startSplit(SlimTasks.Item a, SlimTasks.Item b) {
        final int owner = mSettingsUser;
        if (owner < 0 || owner != SlimTasks.currentUser()) {
            hide(false);
            return;
        }
        int idB = b != null ? b.persistentId : -1;
        switch (SlimLogic.splitDecision(a.persistentId, idB, a.dockable, b != null && b.dockable)) {
            case SlimLogic.SPLIT_NO_PARTNER:
                toast("Open another app to split the screen with");
                return;
            case SlimLogic.SPLIT_UNSUPPORTED:
                toast("App does not support split screen");
                return;
            case SlimLogic.SPLIT_CLOSE:
                hide(true);
                return;
            default:
                break;
        }
        hide(false);    // the split transition starts
        if (!SlimSystem.split(a.persistentId, idB, owner)) toast("Split screen is not available");
    }

    private void toast(String text) {
        Toast.makeText(mApp, SlimText.get(mApp, text), Toast.LENGTH_SHORT).show();
    }

    /** RecentController.pinApp: close, then Samsung's pinning prompt for the app on screen. */
    @Override
    public void pin(SlimCardView card) {
        if (!boundCard(card)) return;
        final int owner = mSettingsUser;
        if (owner < 0 || owner != SlimTasks.currentUser()) {
            hide(false);
            return;
        }
        guardCard(card);
        // Keep the requested task in front while Samsung displays the pin prompt.
        if (mSidebar != null) mSidebar.cancelQueued();
        hide(true);
        if (!SlimSystem.pin(mRecents, card.item.persistentId, card.item.label)) toast("Screen pinning is not available");
    }

    private void applyFavorites(String stored) {
        if (java.util.Objects.equals(stored, mFavoritesValue)) return;
        mFavoritesValue = stored;
        Set<String> selected = SlimLogic.favorites(stored);
        // Keep the late-paint list, deferred cards and all visible documents of a component in agreement.
        if (mLast != null) {
            for (SlimTasks.Item item : mLast) item.favorite = selected.contains(item.identifier);
        }
        for (SlimTasks.Item item : mItems) item.favorite = selected.contains(item.identifier);
        for (SlimCardView c : cards()) c.setFavorite(selected.contains(c.item.identifier));
    }

    // A provider failure and an unset setting both look like null via getString().
    // Only an explicit value (including null) is authoritative for this user's favorites.
    private static String readFavorites(android.content.ContentResolver resolver, int owner) {
        android.os.Bundle args = new android.os.Bundle();
        args.putInt("_user", owner);
        android.os.Bundle result = resolver.call(Settings.System.CONTENT_URI, "GET_system",
                SlimLogic.KEY_FAVORITES, args);
        if (result == null || !result.containsKey("value")) {
            throw new IllegalStateException("Missing favorites reply");
        }
        return (String) result.get("value");
    }

    private boolean refreshFavorites() {
        int owner = mSettingsUser;
        if (owner < 0 || mResolver == null || owner != SlimTasks.currentUser()) return false;
        String stored;
        try {
            stored = readFavorites(mResolver, owner);
        } catch (Throwable t) {
            // Keep the last confirmed stars for this user, retry on the next open.
            mSettingsStale = true;
            Log.w(TAG, "Cannot read favorites", t);
            return false;
        }
        if (owner != SlimTasks.currentUser()) return false;
        applyFavorites(stored);
        return true;
    }

    /** appIconLongClickListener -> handleFavoriteEntry. */
    @Override
    public void favorite(SlimCardView card) {
        if (!boundCard(card) || mResolver == null || mSettingsUser != SlimTasks.currentUser()) return;
        try {
            String stored = readFavorites(mResolver, card.item.owner);
            String id = card.item.identifier;
            String now = SlimLogic.toggleFavorite(stored, id, SlimLogic.favorites(stored).contains(id));
            if (card.item.owner != SlimTasks.currentUser()) return;
            if (Settings.System.putString(mResolver, SlimLogic.KEY_FAVORITES, now)) {
                refreshFavorites();
            }
        } catch (Throwable t) {
            Log.e(TAG, "writing " + SlimLogic.KEY_FAVORITES, t);
        }
    }

    @Override
    public void expandChanged(SlimCardView card, boolean expanded) {
        if (!boundCard(card)) return;
        card.item.state = SlimLogic.userToggle(card.item.state, expanded);
        // Rank, mode and top status are recomputed by the next load. Only explicit user overrides survive.
        mStates.put(card.item.identifier, expanded ? SlimLogic.STATE_EXPANDED : SlimLogic.STATE_COLLAPSED);
    }

    /** ViewHolder.showOptions: the other cards' options close first. */
    @Override
    public void optionsShown(SlimCardView card) {
        for (SlimCardView c : cards()) {
            if (c != card) c.hideOptions(true);
        }
    }

    // --- pinch to close all (RecentListOnScaleGestureListener) ------------------------------------------------------------

    private final class ListScroll extends ScrollView {
        private final ScaleGestureDetector mPinch;
        private float mScale = SlimLogic.PINCH_MAX;
        private boolean mArmed;
        private boolean mPinching, mCanceled;

        ListScroll(Context c) {
            super(c);
            mPinch = new ScaleGestureDetector(c, new ScaleGestureDetector.SimpleOnScaleGestureListener() {
                @Override
                public boolean onScaleBegin(ScaleGestureDetector d) {
                    return !mCanceled && hasClearable();
                }

                @Override
                public boolean onScale(ScaleGestureDetector d) {
                    if (mCanceled) return false;
                    mScale = SlimLogic.pinchScale(mScale, d.getScaleFactor());
                    mArmed = SlimLogic.pinchArmed(mScale);
                    if (mContent != null) mContent.setAlpha(SlimLogic.pinchAlpha(mScale));
                    if (mWarning != null) mWarning.setVisibility(mArmed ? View.VISIBLE : View.GONE);
                    return true;
                }
            });
        }

        @Override
        public boolean dispatchTouchEvent(MotionEvent ev) {
            try {
                if (mScroll != this || !mShowing || !mAdded || mRestricted) return false;
                int action = ev.getActionMasked();
                if (action == MotionEvent.ACTION_DOWN) {
                    if (mPinching) finishPinch(false);
                    mCanceled = false;
                }
                if ((ev.getFlags() & MotionEvent.FLAG_CANCELED) != 0) {
                    mCanceled = true;
                    // Palm rejection can cancel just one pointer. Consume the remaining
                    // stream without leaving a close warning or letting it rearm.
                    if (mPinching && action == MotionEvent.ACTION_POINTER_UP) pinchEnded(false);
                }
                mUserScrolled = true;    // previews that arrive later no longer pull the list back down
                mPinch.onTouchEvent(ev);
                // onScaleEnd also runs on POINTER_UP and CANCEL. Only the last
                // uncanceled UP confirms the user's intent to close tasks.
                if (mPinching && (action == MotionEvent.ACTION_UP || action == MotionEvent.ACTION_CANCEL)) {
                    finishPinch(action == MotionEvent.ACTION_UP && !mCanceled);
                    return true;
                }
                if (mPinch.isInProgress()) {
                    if (!mPinching) {
                        mPinching = true;
                        MotionEvent cancel = MotionEvent.obtain(ev);
                        cancel.setAction(MotionEvent.ACTION_CANCEL);
                        super.dispatchTouchEvent(cancel);    // the cards under the fingers let go
                        cancel.recycle();
                    }
                    return true;
                }
                if (mPinching) return true;
                return super.dispatchTouchEvent(ev);
            } catch (Throwable t) {
                fail(t);
                return false;
            }
        }

        private void finishPinch(boolean confirmed) {
            boolean close = confirmed && mArmed;
            mPinching = false;
            mScale = SlimLogic.PINCH_MAX;
            mArmed = false;
            pinchEnded(close);
        }

        /** How far the view is from the list's bottom (the newest card), in px. */
        private int mFromBottom;

        void resetAnchor() {
            mUserScrolled = false;
            mFromBottom = 0;
            requestLayout();
        }

        private int contentHeight() {
            return getChildCount() > 0 ? getChildAt(0).getHeight() : 0;
        }

        /**
         * The list stays anchored at its bottom in the same layout pass that changed it (cards built above, a
         * preview arriving): no frame with the list jumped and a posted scroll pulling it back.
         */
        @Override
        protected void onLayout(boolean changed, int l, int t, int r, int b) {
            super.onLayout(changed, l, t, r, b);
            try {
                int y = SlimLogic.anchoredScroll(mUserScrolled, contentHeight(), getHeight(), mFromBottom);
                if (y != getScrollY()) scrollTo(0, y);
                mFromBottom = Math.max(0, contentHeight() - getHeight()) - getScrollY();
            } catch (Throwable e) {
                fail(e);
            }
        }

        @Override
        protected void onScrollChanged(int l, int t, int oldl, int oldt) {
            super.onScrollChanged(l, t, oldl, oldt);
            mFromBottom = Math.max(0, contentHeight() - getHeight()) - t;
        }
    }

    /** Final release: armed = the warning fades, the list fades unless a favourite stays, then close all. */
    private void pinchEnded(boolean armed) {
        final View content = mContent, warning = mWarning, list = mScroll;
        if (content == null) return;
        final float from = content.getAlpha();
        if (!armed) {
            if (warning != null) warning.setVisibility(View.GONE);
            if (from < 1f) content.animate().alpha(1f).setDuration(100).start();
            return;
        }
        Log.d(TAG, "pinch: close all");
        boolean keep = hasProtectedTask();
        AnimatorSet set = new AnimatorSet();
        List<Animator> parts = new ArrayList<>();
        parts.add(fade(warning, 1f, 0f, 300));
        parts.add(fade(content, from, 1f, 400));
        if (!keep && list != null) {
            parts.add(fade(list, 1f, 0f, 300));
            if (mEmpty != null) {
                mEmpty.setAlpha(0f);
                mEmpty.setVisibility(View.VISIBLE);
                parts.add(fade(mEmpty, 0f, 1f, 400));
            }
        }
        set.playTogether(parts);
        set.addListener(new AnimatorListenerAdapter() {
            @Override
            public void onAnimationEnd(Animator animation) {
                try {
                    // Closing and reopening during the fade creates a different panel.
                    if (content != mContent) return;
                    if (warning != null) {
                        warning.setVisibility(View.GONE);
                        warning.setAlpha(1f);
                    }
                    if (!clearAll("pinch")) updateEmpty();
                    if (list != null) list.setAlpha(1f);
                } catch (Throwable t) {
                    fail(t);
                }
            }
        });
        set.start();
    }

    private static Animator fade(final View v, float from, float to, int ms) {
        ValueAnimator a = ValueAnimator.ofFloat(from, to);
        a.setDuration(ms);
        a.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() {
            @Override
            public void onAnimationUpdate(ValueAnimator animation) {
                if (v != null) v.setAlpha((Float) animation.getAnimatedValue());
            }
        });
        return a;
    }

    // --- the window's root ------------------------------------------------------------------------------------------------

    private final class Root extends FrameLayout {
        private final OnBackInvokedCallback mBack = new OnBackInvokedCallback() {
            @Override
            public void onBackInvoked() {
                try {
                    hide(true);
                } catch (Throwable t) {
                    fail(t);
                }
            }
        };
        private OnBackInvokedDispatcher mDispatcher;

        Root(Context c) {
            super(c);
        }

        @Override
        public boolean dispatchTouchEvent(MotionEvent ev) {
            try {
                if (ev.getActionMasked() == MotionEvent.ACTION_OUTSIDE) {
                    hide(true);
                    return true;
                }
                return super.dispatchTouchEvent(ev);
            } catch (Throwable t) {
                fail(t);
                return false;
            }
        }

        @Override
        public boolean dispatchKeyEvent(KeyEvent event) {
            try {
                int code = event.getKeyCode();
                if (code == KeyEvent.KEYCODE_BACK || code == KeyEvent.KEYCODE_ESCAPE) {
                    if (event.getAction() == KeyEvent.ACTION_UP) hide(true);
                    return true;
                }
                return super.dispatchKeyEvent(event);
            } catch (Throwable t) {
                fail(t);
                return false;
            }
        }

        /** View.onCloseSystemDialogs (hidden, so no @Override): Home, the power menu, an assistant. */
        public void onCloseSystemDialogs(String reason) {
            try {
                closeSystemDialogs(reason);
            } catch (Throwable t) {
                fail(t);
            }
        }

        /** RecentController.onConfigurationChanged: only a density change closes the panel (at once); rotation not. */
        @Override
        protected void onConfigurationChanged(final Configuration newConfig) {
            super.onConfigurationChanged(newConfig);
            try {
                if (newConfig.densityDpi == mDensityDpi) return;
                forgetLabels(null);    // the cached icons were loaded for the old density
                mMain.post(new Runnable() {
                    @Override
                    public void run() {
                        try {
                            if (mRoot == Root.this) hide(false);
                        } catch (Throwable t) {
                            fail(t);
                        }
                    }
                });
            } catch (Throwable t) {
                fail(t);
            }
        }

        @Override
        protected void onAttachedToWindow() {
            super.onAttachedToWindow();
            try {
                mDispatcher = findOnBackInvokedDispatcher();
                if (mDispatcher != null) {
                    mDispatcher.registerOnBackInvokedCallback(OnBackInvokedDispatcher.PRIORITY_DEFAULT, mBack);
                }
            } catch (Throwable t) {
                Log.w(TAG, "back callback", t);
            }
        }

        @Override
        protected void onDetachedFromWindow() {
            try {
                if (mDispatcher != null) mDispatcher.unregisterOnBackInvokedCallback(mBack);
            } catch (Throwable t) {
                Log.w(TAG, "back callback", t);
            }
            mDispatcher = null;
            super.onDetachedFromWindow();
        }
    }
}
