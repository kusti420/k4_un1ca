package com.android.systemui.recents.slim;

import android.animation.AnimatorSet;
import android.animation.ObjectAnimator;
import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.pm.ActivityInfo;
import android.content.pm.PackageManager;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import android.text.TextUtils;
import android.util.Log;
import android.util.TypedValue;
import android.view.GestureDetector;
import android.view.Gravity;
import android.view.KeyEvent;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;

import java.util.ArrayList;
import java.util.List;

/**
 * The app sidebar (AppSidebar.java + RecentController's sidebar window): a second window on the other screen edge
 * with the apps the user put in recent_app_sidebar_content, each an icon with its name under it; a tap starts the app
 * and closes recents, a sideways fling queues the app to start when recents closes (a second fling cancels it, a
 * toast says which), the list snaps to whole items. SlimRoms filled it from the AICP action framework; IchthysOS ships
 * that framework as an empty stub, so its sidebar never had items. Here the content is a list of activities
 * ("pkg/cls" or a bare package, separated by '|') that K4_UN1CA Settings > Slim recents > App sidebar writes.
 * Main thread only.
 */
final class SlimSidebar extends FrameLayout {
    private static final String TAG = "SlimRecents";

    interface Host {
        void sidebarLaunched();
        void exit();
        void fail(Throwable t);
    }

    private static final class Entry {
        ComponentName component;
        CharSequence label;
        Drawable icon;
    }

    private final Host mHost;
    private final int mOwner;
    private final float mScale;
    private final boolean mHideLabels;
    private final int mLabelColor;
    private final int mIconSize, mTextSize, mPadding;
    private final GestureDetector mFling;
    private Entry mQueued;
    private Toast mToast;
    private SnapScrollView mScroll;
    private int mItemHeight;

    SlimSidebar(Context c, Host host, int owner, float scale, boolean hideLabels, int labelColor, int backgroundColor) {
        super(c);
        mHost = host;
        mOwner = owner;
        mScale = scale;
        mHideLabels = hideLabels;
        mLabelColor = labelColor;
        float density = c.getResources().getDisplayMetrics().density;
        float sp = c.getResources().getDisplayMetrics().scaledDensity;
        int textPx = Math.round(SlimLogic.SIDEBAR_TEXT_SP * sp);
        mTextSize = Math.round(textPx * scale);
        mIconSize = Math.round((Math.round(SlimLogic.SIDEBAR_ITEM_DP * density) - textPx) * scale);
        mPadding = Math.round(SlimLogic.SIDEBAR_PADDING_DP * density);
        setBackgroundColor(backgroundColor);
        mFling = new GestureDetector(c, new GestureDetector.SimpleOnGestureListener() {
            @Override
            public boolean onFling(MotionEvent e1, MotionEvent e2, float vx, float vy) {
                return e1 != null && SlimLogic.sidebarFling(e1.getX() - e2.getX(), e1.getY() - e2.getY(), mIconSize);
            }
        });
    }

    /** The window's width: recent_app_sidebar_item_size * scale + 2 * recent_app_sidebar_item_padding. */
    static int widthPx(float density, float scale) {
        return SlimLogic.sidebarWidthPx(density, scale);
    }

    /** Background thread: the configured apps that still resolve, with label and icon. */
    static List<Object> load(Context c, String content, SlimIcons icons) {
        List<Object> out = new ArrayList<>();
        PackageManager pm = c.getPackageManager();
        for (String s : SlimLogic.sidebarContent(content)) {
            try {
                ComponentName cn = s.indexOf('/') > 0 ? ComponentName.unflattenFromString(s) : null;
                if (cn == null) {
                    Intent launch = pm.getLaunchIntentForPackage(s);
                    cn = launch != null ? launch.getComponent() : null;
                }
                if (cn == null) continue;
                ActivityInfo ai = pm.getActivityInfo(cn, 0);
                Entry e = new Entry();
                e.component = cn;
                e.label = ai.loadLabel(pm);
                Drawable own = ai.loadIcon(pm);
                e.icon = icons != null ? icons.icon(c, cn, own) : own;
                out.add(e);
            } catch (Throwable t) {
                Log.w(TAG, "app sidebar: " + s + " is gone", t);
            }
        }
        return out;
    }

    void setEntries(List<Object> entries, int windowHeight) {
        removeAllViews();
        LinearLayout list = new LinearLayout(getContext());
        list.setOrientation(LinearLayout.VERTICAL);
        list.setGravity(Gravity.CENTER);
        int height = mIconSize + mPadding * 2 + (mHideLabels ? 0 : mTextSize * 2);
        mItemHeight = SlimLogic.sidebarItemHeight(windowHeight, height);
        for (Object o : entries) {
            final Entry e = (Entry) o;
            TextView tv = new TextView(getContext());
            if (e.icon != null) {
                Drawable icon = e.icon.getConstantState() != null ? e.icon.getConstantState().newDrawable().mutate() : e.icon;
                icon.setBounds(new Rect(0, 0, mIconSize, mIconSize));
                tv.setCompoundDrawables(null, icon, null, null);
            }
            tv.setText(e.label);
            tv.setSingleLine(true);
            tv.setEllipsize(TextUtils.TruncateAt.END);
            tv.setGravity(Gravity.CENTER);
            tv.setTextSize(TypedValue.COMPLEX_UNIT_PX, mHideLabels ? 0 : mTextSize);
            tv.setTextColor(mLabelColor);
            tv.setPadding(0, mPadding, 0, mPadding);
            tv.setContentDescription(e.label);
            tv.setOnClickListener(new OnClickListener() {
                @Override
                public void onClick(View v) {
                    try {
                        cancelQueued();
                        launch(e);
                        mHost.exit();
                    } catch (Throwable t) {
                        mHost.fail(t);
                    }
                }
            });
            tv.setOnTouchListener(new OnTouchListener() {
                @Override
                public boolean onTouch(View v, MotionEvent ev) {
                    try {
                        if (mFling.onTouchEvent(ev)) {
                            fling(v, e, ev);
                            return true;
                        }
                    } catch (Throwable t) {
                        mHost.fail(t);
                    }
                    return false;
                }
            });
            // as wide as the window (widthPx): a long name ends in its ellipsis inside it
            list.addView(tv, new LinearLayout.LayoutParams(LinearLayout.LayoutParams.MATCH_PARENT, mItemHeight));
        }
        mScroll = new SnapScrollView(getContext());
        mScroll.setOverScrollMode(View.OVER_SCROLL_NEVER);
        mScroll.setVerticalScrollBarEnabled(false);
        mScroll.addView(list, new FrameLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT,
                ViewGroup.LayoutParams.WRAP_CONTENT));
        addView(mScroll, new FrameLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT,
                ViewGroup.LayoutParams.MATCH_PARENT));
    }

    /** AppSidebar.handleSwipe: queue the app for when recents closes, or cancel the queued one. */
    private void fling(View v, Entry e, MotionEvent ev) {
        int jump = Math.round(mIconSize * 0.2f);
        AnimatorSet set = new AnimatorSet();
        set.play(ObjectAnimator.ofFloat(v, "translationX", 0, ev.getX() < v.getWidth() / 2f ? -jump : jump, 0));
        set.setDuration(300);
        set.start();
        boolean cancel = mQueued == e;
        mQueued = cancel ? null : e;
        if (mToast != null) mToast.cancel();
        String text = cancel ? SlimText.get(getContext(), "Canceled app launch")
                : SlimText.get(getContext(), "Launch %s after closing recents")
                .replace("%s", String.valueOf(e.label));
        mToast = Toast.makeText(getContext(), text, Toast.LENGTH_SHORT);
        mToast.show();
        Log.d(TAG, "app sidebar: " + (cancel ? "cancelled " : "queued ") + e.component.flattenToShortString());
    }

    /** An app waits for recents to close. */
    boolean hasQueued() {
        return mQueued != null;
    }

    /** RecentController.removeSidebarView -> AppSidebar.launchPendingSwipeAction (the panel closed normally). */
    void launchQueued() {
        if (mQueued == null) return;
        Entry e = mQueued;
        cancelQueued();
        launch(e);
    }

    /** RecentController.onLaunchApplication: a card was opened, the queued app is dropped. */
    void cancelQueued() {
        mQueued = null;
        if (mToast != null) mToast.cancel();
    }

    private void launch(Entry e) {
        try {
            Intent intent = new Intent(Intent.ACTION_MAIN).addCategory(Intent.CATEGORY_LAUNCHER)
                    .setComponent(e.component)
                    .addFlags(Intent.FLAG_ACTIVITY_NEW_TASK | Intent.FLAG_ACTIVITY_RESET_TASK_IF_NEEDED);
            // A swipe can wait for the panel to close across a foreground switch.
            if (mOwner < 0 || SlimTasks.currentUser() != mOwner) return;
            SlimTasks.startForUser(getContext(), mOwner, intent, null);
            Log.d(TAG, "app sidebar: started " + e.component.flattenToShortString());
            mHost.sidebarLaunched();
        } catch (Throwable t) {
            Log.w(TAG, "app sidebar: could not start " + e.component, t);
        }
    }

    /** The sidebar is the focused window while it is up: Back closes recents there too (predictive back included). */
    private final android.window.OnBackInvokedCallback mBack = new android.window.OnBackInvokedCallback() {
        @Override
        public void onBackInvoked() {
            try {
                mHost.exit();
            } catch (Throwable t) {
                mHost.fail(t);
            }
        }
    };
    private android.window.OnBackInvokedDispatcher mDispatcher;

    @Override
    protected void onAttachedToWindow() {
        super.onAttachedToWindow();
        try {
            mDispatcher = findOnBackInvokedDispatcher();
            if (mDispatcher != null) {
                mDispatcher.registerOnBackInvokedCallback(android.window.OnBackInvokedDispatcher.PRIORITY_DEFAULT, mBack);
            }
        } catch (Throwable t) {
            Log.w(TAG, "sidebar back callback", t);
        }
    }

    @Override
    protected void onDetachedFromWindow() {
        try {
            if (mDispatcher != null) mDispatcher.unregisterOnBackInvokedCallback(mBack);
        } catch (Throwable t) {
            Log.w(TAG, "sidebar back callback", t);
        }
        mDispatcher = null;
        super.onDetachedFromWindow();
    }

    @Override
    public boolean dispatchKeyEventPreIme(KeyEvent event) {
        try {
            if (event.getKeyCode() == KeyEvent.KEYCODE_BACK && event.getAction() == KeyEvent.ACTION_DOWN) mHost.exit();
        } catch (Throwable t) {
            mHost.fail(t);
        }
        return super.dispatchKeyEventPreIme(event);
    }

    /** AppSidebar.SnappingScrollView: lets go on whole items. */
    private final class SnapScrollView extends ScrollView {
        private boolean mSnap;
        private final Runnable mSnapRunnable = new Runnable() {
            @Override
            public void run() {
                if (mItemHeight > 0) smoothScrollTo(0, SlimLogic.snap(getScrollY(), mItemHeight));
                mSnap = false;
            }
        };

        SnapScrollView(Context c) {
            super(c);
        }

        @Override
        protected void onScrollChanged(int l, int t, int oldl, int oldt) {
            super.onScrollChanged(l, t, oldl, oldt);
            if (Math.abs(oldt - t) <= 1 && mSnap) {
                removeCallbacks(mSnapRunnable);
                postDelayed(mSnapRunnable, 100);
            }
        }

        private void cancelSnap() {
            mSnap = false;
            removeCallbacks(mSnapRunnable);
        }

        @Override
        public boolean dispatchTouchEvent(MotionEvent ev) {
            // A clickable app can take DOWN before onTouchEvent sees it.
            if (ev.getActionMasked() == MotionEvent.ACTION_DOWN) cancelSnap();
            return super.dispatchTouchEvent(ev);
        }

        @Override
        protected void onDetachedFromWindow() {
            cancelSnap();
            super.onDetachedFromWindow();
        }

        @Override
        public boolean onTouchEvent(MotionEvent ev) {
            int a = ev.getActionMasked();
            if (a == MotionEvent.ACTION_UP || a == MotionEvent.ACTION_CANCEL) {
                mSnap = true;
                removeCallbacks(mSnapRunnable);
                postDelayed(mSnapRunnable, 100);
            }
            return super.onTouchEvent(ev);
        }
    }
}
