/*
 * Copyright (C) 2026 IchthysOS
 *
 * Licensed under the Apache License, Version 2.0 (the "License");
 * you may not use this file except in compliance with the License.
 * You may obtain a copy of the License at
 *
 *      http://www.apache.org/licenses/LICENSE-2.0
 *
 * Unless required by applicable law or agreed to in writing, software
 * distributed under the License is distributed on an "AS IS" BASIS,
 * WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
 * See the License for the specific language governing permissions and
 * limitations under the License.
 */

package org.ichthys.abyss;

import android.app.Activity;
import android.content.Context;
import android.content.res.ColorStateList;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.graphics.drawable.RippleDrawable;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import android.provider.Settings;
import android.text.TextUtils;
import android.util.Log;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.KeyEvent;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.WindowManager;
import android.widget.Button;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.TextView;
import android.window.OnBackInvokedDispatcher;

/**
 * The power menu's "Abyss" item: "Entering Abyss in 3 s", then {@link Enter#request} (the same
 * path as the control center's "Enter Abyss"). The same 3 s cancel window as Abyss' own "Back to
 * Android" (abyssd keys.rs LEAVE_CANCEL_MS), the other way round: any key, any tap, Back, or
 * the screen going off cancels and leaves Android as it was.
 *
 * <p>Started by SystemUI's GlobalActionsDialogLite (AbyssAction) through
 * postStartActivityDismissingKeyguard, so a secure lock screen asks for the PIN first. Exported
 * only behind org.ichthys.abyss.permission.ENTER (signature): SystemUI and the platform hold it,
 * no other app can start Abyss. Not shown over the lock screen: if it ever is started behind the
 * keyguard it is stopped at once, and a stop during the countdown cancels.
 */
public final class EnterCountdownActivity extends Activity {
    private static final String TAG = "AbyssEntry";

    /** Same window as abyssd's LEAVE_CANCEL_MS. */
    private static final long COUNTDOWN_MS = 3000;

    private final Handler mHandler = new Handler(Looper.getMainLooper());

    private TextView mTitle;
    private TextView mCount;
    private TextView mHint;
    private TextView mNote;
    private Button mButton;

    /** Uptime at which the countdown ends; 0 = not counting. */
    private long mDeadline;
    /** Past the countdown: GoDark runs, input no longer cancels (it cannot be undone). */
    private boolean mGoing;
    private int mShown = -1;

    /** While an attempt this screen did not start runs: look again this often. */
    private static final long IN_FLIGHT_POLL_MS = 500;

    private final Runnable mTick = this::tick;

    /** Re-created (uiMode, font size, ...) while an attempt runs: wait for it, never a second. */
    private final Runnable mAwait = this::await;

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        getWindow().addFlags(WindowManager.LayoutParams.FLAG_KEEP_SCREEN_ON);
        buildUi();
        getOnBackInvokedDispatcher().registerOnBackInvokedCallback(
                OnBackInvokedDispatcher.PRIORITY_DEFAULT, () -> {
                    if (!mGoing) {
                        cancel("back");
                    }
                });

        String state = Enter.state();
        if (Enter.inFlight()) {
            // An attempt is already going (this screen before a configuration change re-created
            // it, or the control center): show it, do not count down or start another.
            Log.i(TAG, "power menu: Abyss is already being entered");
            showGoing();
            await();
        } else if (!Enter.owner(this)) {
            fail(getString(R.string.not_owner));
        } else if (state.isEmpty()) {
            fail(getString(R.string.not_installed));
        } else if (!Enter.STATE_OFF.equals(state)) {
            fail(getString(R.string.busy, state));
        } else if (Enter.inCall(this)) {
            // No Abyss during a call (the power menu item stays; this screen refuses). Checked
            // again when the countdown ends (Enter.request): a call can start during it.
            Log.i(TAG, "power menu: not entering Abyss during a call");
            fail(getString(R.string.in_call));
        } else {
            mDeadline = SystemClock.uptimeMillis() + COUNTDOWN_MS;
            Log.i(TAG, "power menu: entering Abyss in " + COUNTDOWN_MS + " ms unless cancelled");
            tick();
        }
    }

    @Override
    protected void onPause() {
        super.onPause();
        // Home and screen-off transitions can delay onStop past the next tick.
        if (counting()) cancel("paused");
    }

    @Override
    protected void onStop() {
        super.onStop();
        // Screen off (power key), home, recents, another activity on top, or started behind the
        // lock screen: never enter Abyss from a countdown nobody is looking at.
        if (counting()) {
            cancel("stopped");
        }
    }

    @Override
    protected void onDestroy() {
        mHandler.removeCallbacksAndMessages(null);
        super.onDestroy();
    }

    private boolean counting() {
        return mDeadline != 0 && !mGoing;
    }

    // ---- Input: anything cancels -------------------------------------------------------------

    @Override
    public boolean dispatchTouchEvent(MotionEvent ev) {
        if (counting()) {
            if (ev.getActionMasked() == MotionEvent.ACTION_DOWN) {
                cancel("tap");
            }
            return true;
        }
        if (mGoing) {
            return true;
        }
        return super.dispatchTouchEvent(ev);
    }

    @Override
    public boolean dispatchKeyEvent(KeyEvent ev) {
        if (counting()) {
            if (ev.getAction() == KeyEvent.ACTION_DOWN) {
                cancel("key " + KeyEvent.keyCodeToString(ev.getKeyCode()));
            }
            return true;
        }
        if (mGoing) {
            return true;
        }
        return super.dispatchKeyEvent(ev);
    }

    private void cancel(String why) {
        Log.i(TAG, "power menu: Abyss countdown cancelled (" + why + ")");
        mDeadline = 0;
        mHandler.removeCallbacks(mTick);
        finish();
    }

    // ---- Countdown ---------------------------------------------------------------------------

    private void tick() {
        if (!counting()) {
            return;
        }
        long left = mDeadline - SystemClock.uptimeMillis();
        if (left <= 0) {
            go();
            return;
        }
        int s = (int) ((left + 999) / 1000);
        if (s != mShown) {
            mShown = s;
            mCount.setText(getString(R.string.countdown_in, s));
            mCount.setContentDescription(getString(R.string.countdown_a11y, s));
        }
        // Wake up on the next whole-second boundary (or the deadline).
        long next = left % 1000;
        mHandler.postDelayed(mTick, next == 0 ? 1000 : next);
    }

    private void showGoing() {
        mGoing = true;
        mDeadline = 0;
        mHandler.removeCallbacks(mTick);
        mTitle.setText(R.string.going);
        mCount.setVisibility(View.GONE);
        mHint.setVisibility(View.GONE);
        mButton.setVisibility(View.GONE);
    }

    private void go() {
        showGoing();
        final Context app = getApplicationContext();
        // GoDark waits for Wi-Fi and Bluetooth to go down, then Enter waits up to
        // Enter.TIMEOUT_MS for init (init stops the framework, which ends this process): seconds,
        // off the UI thread. A failed attempt is rolled back inside Enter, also if this screen
        // was re-created or closed meanwhile.
        new Thread(() -> {
            int r = Enter.request(app);
            mHandler.post(() -> {
                if (isDestroyed()) {
                    return;
                }
                result(r);
            });
        }, "AbyssEnter").start();
    }

    private void result(int r) {
        switch (r) {
            case Enter.STARTED:
                // init has it; this process ends with the framework.
                break;
            case Enter.BUSY:
                // The control center started one at the same moment: wait for that instead.
                await();
                break;
            case Enter.NOT_OWNER:
                fail(getString(R.string.not_owner));
                break;
            case Enter.IN_CALL:
                // A call started during the countdown: nothing was changed.
                fail(getString(R.string.in_call));
                break;
            default:
                fail(getString(R.string.failed));
                break;
        }
    }

    /** Waits for an attempt this instance did not start; says so if it failed. */
    private void await() {
        if (isDestroyed()) {
            return;
        }
        if (Enter.inFlight()) {
            mHandler.postDelayed(mAwait, IN_FLIGHT_POLL_MS);
        } else if (Enter.ready()) {
            // Over and still "off": it failed (and was rolled back).
            fail(getString(R.string.failed));
        }
        // Otherwise init has it (entering/active): this process ends with the framework.
    }

    /** Not entering: say why; the button closes. */
    private void fail(String text) {
        mGoing = false;
        mDeadline = 0;
        mHandler.removeCallbacks(mTick);
        mHandler.removeCallbacks(mAwait);
        mTitle.setText(R.string.countdown_title);
        mCount.setVisibility(View.GONE);
        mHint.setVisibility(View.GONE);
        mNote.setText(text);
        mNote.setTextColor(getColor(R.color.abyss_warn));
        mNote.setVisibility(View.VISIBLE);
        mButton.setText(R.string.countdown_close);
        mButton.setVisibility(View.VISIBLE);
    }

    // ---- Look --------------------------------------------------------------------------------

    private void buildUi() {
        FrameLayout root = new FrameLayout(this);
        root.setBackgroundColor(getColor(R.color.abyss_bg));
        root.setFitsSystemWindows(true);

        LinearLayout col = new LinearLayout(this);
        col.setOrientation(LinearLayout.VERTICAL);
        col.setGravity(Gravity.CENTER_HORIZONTAL);
        col.setPadding(dp(24), 0, dp(24), 0);

        Typeface display = face(this, "ichthys_theme_font_display",
                R.string.abyss_font_display, 600);
        Typeface text = face(this, "ichthys_theme_font_text",
                R.string.abyss_font_text, 400);
        Typeface medium = face(this, "ichthys_theme_font_text",
                R.string.abyss_font_text, 500);

        mTitle = text(getString(R.string.countdown_title), 34, R.color.abyss_text, display);
        mTitle.setAccessibilityHeading(true);
        col.addView(mTitle, lp(0));

        mCount = text("", 64, R.color.abyss_accent, display);
        mCount.setAccessibilityLiveRegion(View.ACCESSIBILITY_LIVE_REGION_POLITE);
        col.addView(mCount, lp(8));

        mHint = text(getString(R.string.countdown_cancel_hint), 18, R.color.abyss_text, medium);
        col.addView(mHint, lp(28));

        mNote = text(getString(R.string.countdown_note), 15, R.color.abyss_dim, text);
        mNote.setLineSpacing(0, 1.1f);
        col.addView(mNote, lp(10));

        // Plain Button (no platform style): an outlined pill like the control center's
        // secondary actions. During the countdown any tap cancels, this is just the obvious one.
        mButton = new Button(this, null, 0, 0);
        mButton.setText(R.string.countdown_cancel);
        mButton.setAllCaps(false);
        mButton.setTextSize(TypedValue.COMPLEX_UNIT_SP, 18);
        mButton.setTypeface(medium);
        mButton.setTextColor(getColor(R.color.abyss_text));
        mButton.setGravity(Gravity.CENTER);
        mButton.setMinHeight(dp(56));
        mButton.setBackground(outline());
        mButton.setOnClickListener(v -> {
            if (counting()) {
                cancel("button");
            } else if (!mGoing) {
                finish();
            }
        });
        LinearLayout.LayoutParams bp = lp(40);
        bp.width = ViewGroup.LayoutParams.MATCH_PARENT;
        col.addView(mButton, bp);

        root.addView(col, new FrameLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT,
                ViewGroup.LayoutParams.WRAP_CONTENT, Gravity.CENTER_VERTICAL));
        setContentView(root);
    }

    private TextView text(CharSequence s, float sp, int colorRes, Typeface face) {
        TextView t = new TextView(this);
        t.setText(s);
        t.setTextSize(TypedValue.COMPLEX_UNIT_SP, sp);
        t.setTextColor(getColor(colorRes));
        t.setTypeface(face);
        t.setGravity(Gravity.CENTER_HORIZONTAL);
        return t;
    }

    private LinearLayout.LayoutParams lp(int topDp) {
        LinearLayout.LayoutParams p = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        p.topMargin = dp(topDp);
        return p;
    }

    private int dp(float v) {
        return Math.round(v * getResources().getDisplayMetrics().density);
    }

    private android.graphics.drawable.Drawable outline() {
        float r = dp(28);
        GradientDrawable g = new GradientDrawable();
        g.setCornerRadius(r);
        g.setColor(0);
        g.setStroke(Math.max(1, dp(1.5f)), getColor(R.color.abyss_outline));
        GradientDrawable mask = new GradientDrawable();
        mask.setCornerRadius(r);
        mask.setColor(0xFFFFFFFF);
        int ripple = (getColor(R.color.abyss_text) & 0x00FFFFFF) | 0x1F000000;
        return new RippleDrawable(ColorStateList.valueOf(ripple), g, mask);
    }

    /** The theme font family (as Page does): Settings.Secure key, else the framework token. */
    private static Typeface face(Context c, String secureKey, int tokenRes, int weight) {
        String name = Settings.Secure.getString(c.getContentResolver(), secureKey);
        if (TextUtils.isEmpty(name)) {
            try {
                name = c.getString(tokenRes);
            } catch (RuntimeException e) {
                name = null;
            }
        }
        Typeface family = TextUtils.isEmpty(name) ? Typeface.DEFAULT
                : Typeface.create(name, Typeface.NORMAL);
        return Typeface.create(family, weight, false);
    }
}
