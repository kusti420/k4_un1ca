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
import android.content.Intent;
import android.media.AudioDeviceCallback;
import android.media.AudioDeviceInfo;
import android.media.AudioManager;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemProperties;
import android.util.Log;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.widget.Button;
import android.widget.LinearLayout;
import android.widget.TextView;

/**
 * The Abyss control center (main-ROM side), top page. Opened from the launcher and from the
 * Settings home page tile ("Abyss", injected with com.android.settings.action.IA_SETTINGS, see
 * the manifest). Short on purpose:
 * <ul>
 * <li><b>State + Enter</b>: what the first ● plays, where the sound goes, the battery
 *     ({@link Status}); "Enter Abyss": {@link GoDark}, then sys.abyss.request=enter; init
 *     (abyss.rc) stops the framework, which ends this process. One line of what stops and a
 *     link to the full pre-flight text ("Before you enter").</li>
 * <li><b>Quick</b>: the settings people change between sessions ({@link Sections#quick}).</li>
 * <li><b>Apps</b>: Music and each installed module, each with its own page (settings,
 *     captures, permissions, update/remove), and Install apps ({@link Sections#apps}).</li>
 * <li><b>System</b>: Bluetooth &amp; audio, Internet, Navigation &amp; keys, Screen &amp;
 *     power, Advanced ({@link Sections#SYSTEM}), each opening {@link SectionActivity}.</li>
 * </ul>
 * Rows are added in {@link Sections} only (see the comment at its top); this class owns the
 * Enter flow. Property protocol: device/samsung/sm7325-common/abyss/INTEGRATION.md. SELinux:
 * abyss/sepolicy/private/abyss_entry.te.
 */
public final class EntryActivity extends Activity {
    private static final String TAG = "AbyssEntry";

    static final String PROP_REQUEST = "sys.abyss.request";
    static final String PROP_STATE = "sys.abyss.state";
    private static final String STATE_OFF = "off";

    /** While another attempt runs (the power menu's countdown): look again this often. */
    private static final long IN_FLIGHT_POLL_MS = 500;

    private final Handler mHandler = new Handler(Looper.getMainLooper());

    private Page mPage;
    private AudioManager mAudioManager;
    private Button mEnter;
    private TextView mStatus;
    private TextView mPlays;
    private TextView mOutput;
    private TextView mBattery;
    private boolean mEntering;
    /** The welcome-back card (refreshWelcome) and the "music only next time" line. */
    private View mWelcomeCard;
    private LinearLayout mWelcomeCol;
    private TextView mMusicOnly;
    /** Abyss is turned off in Settings: this screen says so and leads to the switch. */
    private boolean mOff;
    /** A second user, guest or profile: Abyss and its settings are one state for the whole phone, the owner's. */
    private boolean mOtherUser;

    private final AudioDeviceCallback mDeviceCallback = new AudioDeviceCallback() {
        @Override
        public void onAudioDevicesAdded(AudioDeviceInfo[] added) {
            refreshState();
        }

        @Override
        public void onAudioDevicesRemoved(AudioDeviceInfo[] removed) {
            refreshState();
        }
    };

    private final Runnable mInFlightPoll = this::refreshEnter;

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        mAudioManager = getSystemService(AudioManager.class);

        mPage = new Page(this, getString(R.string.title), false);
        mOtherUser = !Enter.systemUser(this);
        if (mOtherUser) {
            // Every row below writes persist.abyss.* or /data/misc/abyss for everyone.
            mPage.intro(getString(R.string.not_owner));
            return;
        }
        mOff = !Enter.enabled();
        if (mOff) {
            // No Enter button and no settings pages: they would write persist.abyss.* and
            // /data/misc/abyss, and a turned-off Abyss leaves nothing behind (abyss.rc).
            if (!Enter.owner(this)) {
                // The switch works for the owner only: no way to it for anyone else.
                mPage.intro(getString(R.string.not_owner));
                return;
            }
            mPage.intro(getString(R.string.not_installed));
            // The page with the switch; onResume notices when it was turned on there.
            mPage.group(0).link(getString(R.string.open_k4_settings), null,
                    () -> mPage.start(new Intent().setClassName("com.android.settings",
                            "com.android.settings.Settings$ExtendedSettingsActivity")));
            return;
        }
        mPage.intro(getString(R.string.intro));
        buildWelcome();
        buildEnter(mPage.group(0));
        Sections.quick(mPage);
        Sections.apps(mPage);
        Sections.system(mPage);
    }

    @Override
    protected void onResume() {
        super.onResume();
        if (mOtherUser) {
            return;
        }
        if (mOff != !Enter.enabled()) {
            // Turned on or off in Settings while this screen was in the background.
            recreate();
            return;
        }
        if (mOff) {
            return;
        }
        mAudioManager.registerAudioDeviceCallback(mDeviceCallback, mHandler);
        refreshEnter();
        mPage.refresh();
    }

    @Override
    protected void onPause() {
        // No-op when it was never registered (turned off, or onResume asked for a recreate).
        mAudioManager.unregisterAudioDeviceCallback(mDeviceCallback);
        super.onPause();
    }

    @Override
    protected void onDestroy() {
        mHandler.removeCallbacks(mInFlightPoll);
        super.onDestroy();
    }

    @Override
    protected void onActivityResult(int requestCode, int resultCode, Intent data) {
        super.onActivityResult(requestCode, resultCode, data);
        mPage.onActivityResult(requestCode, resultCode, data);
    }


    // ---- Back from Abyss (WelcomeBack) ---------------------------------------------------------

    /** The welcome-back card: built once, filled (or hidden) on every refresh. */
    private void buildWelcome() {
        Page.Group g = mPage.group((CharSequence) null);
        mWelcomeCard = g.card;
        mWelcomeCol = new LinearLayout(this);
        mWelcomeCol.setOrientation(LinearLayout.VERTICAL);
        g.view(mWelcomeCol);
        mPage.onRefresh(this::refreshWelcome);
    }

    private android.content.SharedPreferences welcomePrefs() {
        return createDeviceProtectedStorageContext().getSharedPreferences("welcome", MODE_PRIVATE);
    }

    private static String readSmall(String path) {
        java.io.File f = new java.io.File(path);
        if (!f.isFile() || f.length() > 2 * 1024 * 1024) {
            return null;
        }
        try {
            return new String(java.nio.file.Files.readAllBytes(f.toPath()),
                    java.nio.charset.StandardCharsets.UTF_8);
        } catch (java.io.IOException | RuntimeException e) {
            return null;
        }
    }

    private static WelcomeBack.Card readCard(String path, String live, boolean running) {
        if (running) return null;
        java.io.File ledger = new java.io.File(path);
        try {
            String text = BatterySession.hasLedger(ledger)
                    ? java.nio.charset.StandardCharsets.UTF_8.newDecoder().decode(
                            java.nio.ByteBuffer.wrap(java.nio.file.Files.readAllBytes(ledger.toPath()))).toString()
                    : null;
            return WelcomeBack.newest(text, readSmall(live), false);
        } catch (java.io.IOException | SecurityException e) {
            // A live copy may already be finalized in the inaccessible ledger.
            return null;
        }
    }

    private String time(long epochMs) {
        return android.text.format.DateFormat.getTimeFormat(this).format(new java.util.Date(epochMs));
    }

    private void welcomeLine(CharSequence s, int colorRes, boolean medium, int topDp) {
        TextView t = mPage.text(s, medium ? 17 : 14, colorRes, mPage.bodyFace(medium));
        mWelcomeCol.addView(t, mPage.lp(topDp));
    }

    /** Files are small (energy.jsonl: at most 200 lines); read on the UI thread like Captures. */
    private void refreshWelcome() {
        String state = SystemProperties.get(PROP_STATE, "");
        boolean running = !state.isEmpty() && !STATE_OFF.equals(state);
        WelcomeBack.Card c = readCard(WelcomeBack.LEDGER, WelcomeBack.LIVE, running);
        boolean musicOnly = WelcomeBack.musicOnlyNext(readSmall(WelcomeBack.SAFE), running);
        if (mMusicOnly != null) {
            mMusicOnly.setVisibility(musicOnly ? View.VISIBLE : View.GONE);
        }
        long seen = welcomePrefs().getLong("seen_start_ms", 0);
        mWelcomeCol.removeAllViews();
        // The clock can move backwards. OK acknowledges one session, not a time range.
        if (c == null || running || c.startMs <= 0 || c.startMs == seen) {
            mWelcomeCard.setVisibility(View.GONE);
            return;
        }
        mWelcomeCard.setVisibility(View.VISIBLE);
        mWelcomeCol.setPadding(mPage.dp(16), mPage.dp(14), mPage.dp(16), mPage.dp(14));
        welcomeLine(getString(R.string.wb_title), R.color.abyss_text, true, 0);
        if (c.startMs > 0 && c.endMs > 0) {
            welcomeLine(getString(R.string.wb_when, time(c.startMs), time(c.endMs),
                    WelcomeBack.duration(this, c.durationMs)), R.color.abyss_dim, false, 4);
        }
        if (c.crashed) {
            welcomeLine(getString(R.string.wb_crash), R.color.abyss_warn, false, 10);
        }
        // Why it ended (abyss.rc LEAVE -> last_leave; its mtime is when), for this session only.
        java.io.File lf = new java.io.File(WelcomeBack.LAST_LEAVE);
        String why = WelcomeBack.leaveWhy(readSmall(WelcomeBack.LAST_LEAVE));
        if (!why.isEmpty() && lf.lastModified() >= c.startMs) {
            int res;
            switch (why) {
                case "user": res = R.string.wb_end_user; break;
                case "guard-hold": res = R.string.wb_end_guard_hold; break;
                case "guard-hangup": res = R.string.wb_end_guard_hangup; break;
                case "abyssd-stopped": res = R.string.wb_end_crash; break;
                case "panic": case "error": res = R.string.wb_end_error; break;
                case "audio-hal": res = R.string.wb_end_audio; break;
                default: res = R.string.wb_end_unknown; break;
            }
            boolean odd = WelcomeBack.unexpected(why);
            welcomeLine(getString(R.string.wb_end, time(lf.lastModified()), getString(res)),
                    odd ? R.color.abyss_warn : R.color.abyss_text, false, 10);
            String log = odd ? WelcomeBack.tail(readSmall(WelcomeBack.SESSION_LOG), WelcomeBack.LOG_TAIL_LINES) : "";
            if (!log.isEmpty()) {
                welcomeLine(getString(R.string.wb_log_title), R.color.abyss_dim, false, 6);
                TextView t = mPage.text(log, 11, R.color.abyss_dim, android.graphics.Typeface.MONOSPACE);
                t.setTextIsSelectable(true);
                mWelcomeCol.addView(t, mPage.lp(2));
            }
        }
        if (c.levelStart != null && c.levelEnd != null) {
            String b = c.measuredMah != null
                    ? getString(R.string.wb_battery, c.levelStart, c.levelEnd,
                            String.valueOf(Math.round(c.measuredMah)))
                    : getString(R.string.wb_battery_nomah, c.levelStart, c.levelEnd);
            if (c.chargingMs >= 60_000) {
                b += " · " + getString(R.string.wb_charging, WelcomeBack.duration(this, c.chargingMs));
            }
            welcomeLine(b, R.color.abyss_text, false, 10);
        }
        if (c.estHours != null && c.estLo != null && c.estHi != null) {
            String mode = WelcomeBack.modeLabel(this, c.estMode);
            String h = WelcomeBack.hours(this, c.estHours);
            String lo = WelcomeBack.hours(this, c.estLo);
            String hi = WelcomeBack.hours(this, c.estHi);
            welcomeLine(mode != null ? getString(R.string.wb_estimate_mode, h, lo, hi, mode)
                    : getString(R.string.wb_estimate, h, lo, hi), R.color.abyss_text, false, 6);
            Boolean in = WelcomeBack.inside(c);
            if (in == null) {
                welcomeLine(getString(c.noPace == WelcomeBack.NoPace.MIXED ? R.string.wb_pace_mixed
                        : R.string.wb_pace_none), R.color.abyss_dim, false, 2);
            } else {
                welcomeLine(getString(in ? R.string.wb_pace_in : R.string.wb_pace_out,
                        WelcomeBack.hours(this, c.paceHours)), in ? R.color.abyss_accent : R.color.abyss_warn,
                        false, 2);
            }
        }
        welcomeLine(getString(R.string.wb_calls), R.color.abyss_dim, false, 10);
        if (musicOnly) {
            welcomeLine(getString(R.string.wb_music_only), R.color.abyss_warn, false, 10);
        }
        TextView ok = mPage.text(getString(R.string.wb_ok), 15, R.color.abyss_accent, mPage.bodyFace(true));
        ok.setGravity(Gravity.END | Gravity.CENTER_VERTICAL);
        ok.setMinHeight(mPage.dp(44));
        ok.setClickable(true);
        ok.setFocusable(true);
        TypedValue tv = new TypedValue();
        getTheme().resolveAttribute(android.R.attr.selectableItemBackground, tv, true);
        ok.setBackgroundResource(tv.resourceId);
        final long start = c.startMs;
        ok.setOnClickListener(v -> {
            welcomePrefs().edit().putLong("seen_start_ms", start).apply();
            refreshWelcome();
        });
        mWelcomeCol.addView(ok, mPage.lp(6));
    }

    // ---- State + Enter -----------------------------------------------------------------------

    private void buildEnter(Page.Group g) {
        LinearLayout col = new LinearLayout(this);
        col.setOrientation(LinearLayout.VERTICAL);
        mPlays = stateLine(col, R.string.state_plays_label, 0);
        mOutput = stateLine(col, R.string.state_out_label, 8);
        mBattery = stateLine(col, R.string.state_battery_label, 8);

        mStatus = mPage.text("", 15, R.color.abyss_warn, mPage.bodyFace(false));
        mStatus.setVisibility(View.GONE);
        col.addView(mStatus, mPage.lp(12));

        // Button without the platform button style: the page's filled accent pill.
        mEnter = new Button(this, null, 0, 0);
        mEnter.setText(R.string.enter);
        mEnter.setAllCaps(false);
        mEnter.setTextSize(TypedValue.COMPLEX_UNIT_SP, 18);
        mEnter.setTypeface(mPage.bodyFace(true));
        mEnter.setGravity(Gravity.CENTER);
        mEnter.setMinHeight(mPage.dp(56));
        mEnter.setBackground(mPage.primaryDrawable());
        mEnter.setOnClickListener(v -> enter());
        col.addView(mEnter, mPage.lp(16));

        // safe.rs: the next session starts as music only (WelcomeBack.musicOnlyNext).
        mMusicOnly = mPage.text(getString(R.string.enter_music_only), 14, R.color.abyss_warn,
                mPage.bodyFace(false));
        mMusicOnly.setVisibility(View.GONE);
        col.addView(mMusicOnly, mPage.lp(10));
        TextView note = mPage.summary(getString(R.string.enter_note));
        note.setGravity(Gravity.CENTER_HORIZONTAL);
        col.addView(note, mPage.lp(10));
        // The full pre-flight text: what stops, what keeps going, coming back.
        TextView more = mPage.text(getString(R.string.enter_more), 14, R.color.abyss_accent,
                mPage.bodyFace(true));
        more.setGravity(Gravity.CENTER);
        more.setMinHeight(mPage.dp(44));
        more.setClickable(true);
        more.setFocusable(true);
        TypedValue tv = new TypedValue();
        getTheme().resolveAttribute(android.R.attr.selectableItemBackground, tv, true);
        more.setBackgroundResource(tv.resourceId);
        more.setOnClickListener(v -> mPage.start(SectionActivity.intent(this, "before")));
        col.addView(more, mPage.lp(2));
        g.view(col);
        mPage.onRefresh(this::refreshState);
    }

    /** A "label  value" line of the state block; returns the value view. */
    private TextView stateLine(LinearLayout col, int label, int topDp) {
        LinearLayout row = new LinearLayout(this);
        row.setOrientation(LinearLayout.HORIZONTAL);
        TextView l = mPage.text(getString(label), 14, R.color.abyss_dim, mPage.bodyFace(false));
        l.setMinWidth(mPage.dp(76));
        row.addView(l, new LinearLayout.LayoutParams(ViewGroup.LayoutParams.WRAP_CONTENT,
                ViewGroup.LayoutParams.WRAP_CONTENT));
        TextView v = mPage.text("", 15, R.color.abyss_text, mPage.bodyFace(true));
        row.addView(v, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
        col.addView(row, mPage.lp(topDp));
        return v;
    }

    private void refreshState() {
        mPlays.setText(Status.plays(this));
        String out = Status.output(this, mAudioManager);
        mOutput.setText(out != null ? out : getString(R.string.state_out_none));
        mOutput.setTextColor(getColor(out != null ? R.color.abyss_text : R.color.abyss_warn));
        mBattery.setText(Status.battery(this));
    }

    private void refreshEnter() {
        if (mEntering) {
            return;
        }
        mHandler.removeCallbacks(mInFlightPoll);
        String state = SystemProperties.get(PROP_STATE, "");
        if (!Enter.owner(this)) {
            showStatus(getString(R.string.not_owner));
            setButton(false, R.string.enter);
        } else if (Enter.inFlight()) {
            // The power menu's countdown (or this screen before it was re-created) is entering.
            mStatus.setVisibility(View.GONE);
            setButton(false, R.string.going);
            mHandler.postDelayed(mInFlightPoll, IN_FLIGHT_POLL_MS);
        } else if (state.isEmpty()) {
            // abyss.rc sets "off" when Abyss is turned on; no value = turned off just now.
            showStatus(getString(R.string.not_installed));
            setButton(false, R.string.enter);
        } else if (!STATE_OFF.equals(state)) {
            showStatus(getString(R.string.busy, state));
            setButton(false, R.string.enter);
        } else {
            mStatus.setVisibility(View.GONE);
            setButton(true, R.string.enter);
        }
        refreshState();
    }

    private void enter() {
        if (mEntering || Enter.inFlight() || !Enter.owner(this)
                || !STATE_OFF.equals(SystemProperties.get(PROP_STATE, ""))) {
            refreshEnter();
            return;
        }
        mEntering = true;
        setButton(false, R.string.going);
        mStatus.setVisibility(View.GONE);
        // GoDark + sys.abyss.request=enter + the wait for init, shared with the power menu's
        // countdown (Enter). Seconds (GoDark waits for Wi-Fi and Bluetooth to go down, then up to
        // Enter.TIMEOUT_MS for init): off the UI thread, so "Going dark…" is drawn and no ANR.
        // A failed attempt is rolled back inside Enter, also if this screen is gone by then.
        final Context app = getApplicationContext();
        new Thread(() -> {
            int r = Enter.request(app);
            mHandler.post(() -> {
                if (isDestroyed()) {
                    return;
                }
                mEntering = false;
                refreshEnter();
                // After refreshEnter, which hides the status line when the state is "off".
                if (r == Enter.FAILED) {
                    showStatus(getString(R.string.failed));
                } else if (r == Enter.IN_CALL) {
                    showStatus(getString(R.string.in_call));
                }
            });
        }, "AbyssEnter").start();
    }

    private void showStatus(String text) {
        mStatus.setText(text);
        mStatus.setVisibility(View.VISIBLE);
    }

    private void setButton(boolean enabled, int textRes) {
        mEnter.setEnabled(enabled);
        mEnter.setText(textRes);
        mEnter.setTextColor(getColor(enabled ? R.color.abyss_on_accent : R.color.abyss_dim));
    }
}
