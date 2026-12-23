package com.android.systemui.samsung.quicksetting.shoal;

import android.animation.ValueAnimator;
import android.app.ActivityOptions;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.content.res.ColorStateList;
import android.content.res.Configuration;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.RectF;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.graphics.drawable.RippleDrawable;
import android.media.AudioManager;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import android.os.UserHandle;
import android.provider.AlarmClock;
import android.text.format.DateFormat;
import android.util.Log;
import android.util.TypedValue;
import android.view.HapticFeedbackConstants;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.animation.LinearInterpolator;

import com.android.systemui.Dependency;
import com.android.systemui.settings.UserTracker;
import com.android.systemui.settings.UserTrackerImpl;

import java.lang.reflect.Method;
import java.text.SimpleDateFormat;
import java.util.Locale;

/**
 * The Shoal header (IchthysOS ShadeHeader.kt:440-611 ShoalShadeHeader + IchthysHeaderClock.kt as a plain View), in the
 * expanded Quick Settings form (showRinger = true): "20:14" in the mono face at 30 sp with ":37" at 18 sp in the accent
 * (guarded as text on the ink), the date below at 13 sp, muted; the weather (ShoalHeaderWeather) at the end; Mute |
 * Vibrate | Ring (ShoalRingerPill.kt) centred at the bottom, 24 dp below the date's line, or on the clock's line
 * in a landscape panel too low for a row of tiles otherwise ({@link #setPillBeside}). One UI's own status icons
 * and battery stay in Samsung's status row above the panel, so they are not repeated here.
 *
 * Settings and Power are not in this header in IchthysOS: they are the footer actions at the bottom of the panel
 * (FooterActions.kt:268-285, {@link #createFooter}). They take Samsung's own header-button paths
 * (QuickSettingSceneViewModel launchSettings / launchPowerMenu), reached by reflection through Dependency so a moved
 * name only loses the action.
 *
 * Taps: the clock, weather and pill are ordinary clickable views. Nothing here goes in collapsibleAreas; with
 * isCollapsible true Samsung's TouchHandler leaves a tap to the view and only takes a real drag for the collapse.
 * Every callback is guarded: a failure only logs (tag ShoalQs).
 *
 * The collapsed form ({@link #createCollapsed}, IchthysOS CollapsedShadeHeader -> ShoalShadeHeader showRinger = false,
 * ShadeHeader.kt:217-226): the same clock, date and weather without the ringer pill and without the header's own
 * padding. ShoalCollapsedClock puts it in Samsung's collapsed header row in place of Samsung's clock and date.
 */
final class ShoalHeader extends ViewGroup {
    /** ShadeHeader.kt:593 / :610 ShoalHeaderPaddingTop / Bottom. */
    private static final float PAD_TOP = 10f;
    private static final float PAD_BOTTOM = 8f;
    /** IchthysHeaderClock.kt:166-168: 30 sp, ":SS" 18 sp, tracking -0.5 sp (none on the seconds); weight 500 (:80). */
    private static final float CLOCK_SP = 30f;
    private static final float SECONDS_SP = 18f;
    private static final float CLOCK_TRACKING_SP = -0.5f;
    /** ShadeHeader.kt:505 the date: text face, 13 sp. */
    private static final float DATE_SP = 13f;
    /** ShadeHeader.kt:537 the weather's end padding inside the right-hand row. */
    private static final float WEATHER_END = 6f;
    /** Reserve the full pill height below the date instead of overlapping its last 2 dp: pill bottom below the date's bottom edge. */
    private static final float PILL_DROP = 24f;
    /** ShoalRingerPill.kt:200-202. */
    private static final float PILL_SEGMENT = 34f;
    private static final float PILL_HEIGHT = 24f;
    private static final float PILL_ICON = 15f;
    /** The least space between the pill and what stands next to it on the clock's line ({@link #setPillBeside}). */
    private static final float PILL_SIDE_GAP = 12f;
    /** Below the date when the pill stands on the clock's line: room for the tails of scripts deeper than Latin. */
    private static final float PILL_SIDE_BOTTOM = 4f;
    /** ShadeHeader.kt:611 ShoalDatePattern. */
    private static final String DATE_PATTERN = "EEE, d MMMM";
    /** AudioManager.INTERNAL_RINGER_MODE_CHANGED_ACTION (hidden); ShoalRingerPill.kt:89-93 listens to it alone. */
    private static final String INTERNAL_RINGER_CHANGED = "android.media.INTERNAL_RINGER_MODE_CHANGED_ACTION";

    private static final String SUI = "com.android.systemui.";
    private static final String ACTIVITY_STARTER = SUI + "plugins.ActivityStarter";
    private static final String ACTIVITY_STARTER_CALLBACK = SUI + "plugins.ActivityStarter$Callback";

    /** The panel's footer-actions row; restyled with the panel. */
    interface Restylable {
        void restyle();
    }

    private final ShoalPanelView panel;
    /** The collapsed shade's header: no ringer pill, no padding of its own (the host row has margins). */
    private final boolean collapsed;
    /** PAD_TOP / PAD_BOTTOM, 0 in the collapsed form (dp). */
    private final float padTop, padBottom;
    private final float density;
    private final Handler main = new Handler(Looper.getMainLooper());
    private final Paint clockPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint secondsPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint datePaint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final RingerPill ringer;
    private final ShoalHeaderWeather weather;
    private final AudioManager audio;

    private ShoalHeaderTime clock;
    private Locale secondsLocale;
    private boolean secondsUse24;
    private String[] secondLabels;
    private boolean receiversOn;
    private boolean ticking;
    private boolean shownNow;
    /**
     * Landscape: clock and date share this height (dp) at every text size, as the player's lines do beside its buttons
     * (ShoalMediaDock.sizeLines): what the side column leaves them under a player. It is more than they need at text
     * size 1.3, so only larger text is drawn smaller, and never smaller than at 1.0. The same in one and in two
     * columns, so measuring for the one (ShoalColumn.sideFixed) does not change the other.
     */
    private static final float LOW_LINES = 62f;
    private float textWidth, clockW, secondsW, dateW, clockH, dateH, textBlockH;
    /** ShoalPanelView.syncFit: the pill stands on the clock's line, so that the header is no taller than that. */
    private boolean pillBeside;

    private final Runnable tick = new Runnable() {
        @Override
        public void run() {
            ticking = false;
            try {
                if (!isAttachedToWindow() || !shownNow) return;
                invalidate();
                scheduleTick();
            } catch (Throwable t) {
                Log.w(ShoalQs.TAG, "header tick", t);
            }
        }
    };

    private final BroadcastReceiver receiver = new BroadcastReceiver() {
        @Override
        public void onReceive(Context c, Intent intent) {
            try {
                String a = intent.getAction();
                if (INTERNAL_RINGER_CHANGED.equals(a)) {
                    ringer.refresh();
                    return;
                }
                if (Intent.ACTION_TIMEZONE_CHANGED.equals(a) || Intent.ACTION_TIME_CHANGED.equals(a)) {
                    resetFormats();
                }
                invalidate();
            } catch (Throwable t) {
                Log.w(ShoalQs.TAG, "header receiver", t);
            }
        }
    };

    // The shade view belongs to SystemUI. Follow the same foreground user as statusbar.policy.Clock.
    private final UserTrackerImpl clockUsers = (UserTrackerImpl)
            Dependency.sDependency.getDependencyInner(UserTracker.class);
    private final UserTracker.Callback clockUserChanged = new UserTracker.Callback() {
        @Override public void onUserChanged(int userId, Context userContext) {
            if (isAttachedToWindow()) guarded("clock user", ShoalHeader.this::resetFormats);
        }
    };

    static ShoalHeader create(Context context, ShoalPanelView panel) {
        try {
            return new ShoalHeader(context, panel, false);
        } catch (Throwable t) {
            Log.e(ShoalQs.TAG, "header failed, panel without header", t);
            return null;
        }
    }

    /** The collapsed shade's form (see the class comment); null when it failed to build. */
    static ShoalHeader createCollapsed(Context context, ShoalPanelView panel) {
        try {
            return new ShoalHeader(context, panel, true);
        } catch (Throwable t) {
            Log.e(ShoalQs.TAG, "collapsed header failed, Samsung's clock stays", t);
            return null;
        }
    }

    private ShoalHeader(Context context, ShoalPanelView panel, boolean collapsed) {
        super(context);
        this.panel = panel;
        this.collapsed = collapsed;
        padTop = collapsed ? 0f : PAD_TOP;
        padBottom = collapsed ? 0f : PAD_BOTTOM;
        density = context.getResources().getDisplayMetrics().density;
        audio = context.getSystemService(AudioManager.class);
        clockPaint.setTypeface(ShoalTheme.mono(500));
        secondsPaint.setTypeface(ShoalTheme.mono(500));
        datePaint.setTypeface(ShoalTheme.text(400));
        setWillNotDraw(false);
        setClipChildren(false);

        ringer = new RingerPill(context);
        if (!collapsed) addView(ringer);
        weather = new ShoalHeaderWeather(context, panel);
        addView(weather);

        // ShadeHeader.kt:494 the clock's onClick (ShadeHeaderViewModel.kt:188-196, ClockInteractor.kt:158-167): the next
        // alarm's own screen when one is set, else the alarms
        setOnClickListener(v -> guarded("clock", this::openClock));
        setContentDescription(null);
        resetFormats();
    }

    private int px(float dp) {
        return Math.round(dp * density);
    }

    private float sp(float v) {
        return TypedValue.applyDimension(TypedValue.COMPLEX_UNIT_SP, v, getResources().getDisplayMetrics());
    }

    private static void guarded(String what, Runnable r) {
        try {
            r.run();
        } catch (Throwable t) {
            Log.e(ShoalQs.TAG, "header " + what + " failed", t);
        }
    }

    /** ShoalPanelView.loadColors: the panel's ShoalTheme changed. */
    void restyle() {
        ringer.restyle();
        weather.invalidate();
        invalidate();
    }

    // --- time ----------------------------------------------------------------------------------------------------

    /** ClockInteractor.launchClockActivity: the next alarm's show intent, else ACTION_SHOW_ALARMS. */
    private void openClock() {
        try {
            android.app.AlarmManager am = getContext().getSystemService(android.app.AlarmManager.class);
            android.app.AlarmManager.AlarmClockInfo next = am != null ? am.getNextAlarmClock() : null;
            android.app.PendingIntent show = next != null ? next.getShowIntent() : null;
            if (show != null) {
                com.android.systemui.plugins.ActivityStarter s = ShoalTileActions.starter(null);
                if (s != null) {
                    s.postStartActivityDismissingKeyguard(show, true);
                    return;
                }
            }
        } catch (Throwable t) {
            Log.w(ShoalQs.TAG, "header: next alarm", t);
        }
        startDismissingKeyguard(this, new Intent(AlarmClock.ACTION_SHOW_ALARMS).addFlags(Intent.FLAG_ACTIVITY_NEW_TASK));
    }

    /** Clock.java:696-699: the locale's "Hm" / "hm" pattern (Hungarian H:mm, Finnish HH.mm), no AM/PM. */
    private void resetFormats() {
        boolean use24;
        SimpleDateFormat timeFormat, dateFormat;
        try {
            use24 = DateFormat.is24HourFormat(clockUsers.getUserContext());
        } catch (Throwable t) {
            use24 = true;
        }
        try {
            String p = DateFormat.getBestDateTimePattern(Locale.getDefault(), use24 ? "Hm" : "hm");
            timeFormat = new SimpleDateFormat(ShoalClockFormat.stripAmPm(p), Locale.getDefault());
            timeFormat.setTimeZone(java.util.TimeZone.getDefault());
        } catch (Throwable t) {
            timeFormat = null;
        }
        Locale locale = Locale.getDefault();
        try {
            // Keep the weekday, day and full month in the locale's order and punctuation.
            dateFormat = new SimpleDateFormat(DateFormat.getBestDateTimePattern(locale, "MMMMEEEd"), locale);
            dateFormat.setTimeZone(java.util.TimeZone.getDefault());
        } catch (RuntimeException unavailable) {
            // Keep the original display if the platform cannot supply a usable pattern.
            dateFormat = new SimpleDateFormat(DATE_PATTERN, locale);
        }
        if (!locale.equals(secondsLocale) || secondsUse24 != use24) {
            try {
                String full = DateFormat.getBestDateTimePattern(locale, use24 ? "Hms" : "hms");
                String digital = DateFormat.getBestDateTimePattern(locale, "ms");
                secondLabels = ShoalHeaderTime.secondLabels(timeFormat, ShoalClockFormat.stripAmPm(full), digital, locale);
            } catch (RuntimeException unavailable) {
                secondLabels = ShoalHeaderTime.secondLabels(null, "mm:ss", "mm:ss", locale);
            }
            secondsLocale = locale;
            secondsUse24 = use24;
        }
        clock = new ShoalHeaderTime(use24, timeFormat, dateFormat, secondLabels);
        requestLayout();
        invalidate();
    }

    private void scheduleTick() {
        if (ticking) return;
        ticking = true;
        long now = System.currentTimeMillis();
        main.postAtTime(tick, SystemClock.uptimeMillis() + (1000 - now % 1000) + 5);
    }

    private void stopTick() {
        main.removeCallbacks(tick);
        ticking = false;
    }

    private void syncTicking() {
        boolean want = isAttachedToWindow() && shownNow;
        if (want) {
            invalidate();
            scheduleTick();
        } else {
            stopTick();
        }
        weather.setWatching(want);
    }

    @Override
    public void onVisibilityAggregated(boolean isVisible) {
        super.onVisibilityAggregated(isVisible);
        guarded("visibility", () -> {
            boolean was = shownNow;
            shownNow = isVisible;
            if (isVisible && !was) {
                resetFormats();         // the 12/24 h setting may have changed while hidden
                ringer.refresh();       // ShoalRingerPill.kt:94-95 a change made while off screen
            }
            syncTicking();
        });
    }

    @Override
    protected void onAttachedToWindow() {
        super.onAttachedToWindow();
        guarded("clock attach", () -> clockUsers.addCallback(clockUserChanged, getContext().getMainExecutor()));
        guarded("attach", () -> {
            if (!receiversOn) {
                IntentFilter f = new IntentFilter();
                f.addAction(Intent.ACTION_TIME_TICK);
                f.addAction(Intent.ACTION_TIME_CHANGED);
                f.addAction(Intent.ACTION_TIMEZONE_CHANGED);
                f.addAction(INTERNAL_RINGER_CHANGED);
                getContext().registerReceiver(receiver, f, null, main, Context.RECEIVER_NOT_EXPORTED);
                receiversOn = true;
            }
            resetFormats();
            ringer.refresh();
            syncTicking();
        });
    }

    @Override
    protected void onDetachedFromWindow() {
        guarded("clock detach", () -> clockUsers.removeCallback(clockUserChanged));
        guarded("detach", () -> {
            stopTick();
            weather.setWatching(false);
            if (receiversOn) {
                receiversOn = false;
                getContext().unregisterReceiver(receiver);
            }
        });
        super.onDetachedFromWindow();
    }

    @Override
    protected void onConfigurationChanged(Configuration newConfig) {
        super.onConfigurationChanged(newConfig);
        guarded("config", this::resetFormats);      // locale, font scale
    }

    // --- layout ----------------------------------------------------------------------------------------------------

    // Leave room for the clock even when the forecast falls back to a long condition.
    private static float weatherWidth(float available, float clock, float weather) {
        return Math.min(weather, Math.max(available - clock, available * 0.4f));
    }

    /** In the narrow side column the pill stands under the date, not beside it: it needs a gap of its own. */
    private int pillClear(int width) {
        return width < px(300) ? px(5) : 0;
    }

    /** Set by ShoalPanelView.syncFit alone. */
    void setPillBeside(boolean on) {
        if (pillBeside == on) return;
        pillBeside = on;
        requestLayout();
    }

    /**
     * In a header {@code w} px wide the pill has room at its place in the middle between the clock / date and the
     * weather, all of them at their full size. The same answer wherever the pill stands now.
     */
    boolean pillFits(int w) {
        float half = (w - 3 * px(PILL_SEGMENT)) / 2f - px(PILL_SIDE_GAP);
        float start = Math.max(clockW + secondsW, dateW) + Math.max(getPaddingLeft(), getPaddingRight());
        float end = weather.getVisibility() == GONE ? 0f
                : weather.getMeasuredWidth() + px(WEATHER_END) + Math.max(getPaddingLeft(), getPaddingRight());
        return Math.max(start, end) <= half;
    }

    /** The header's height at {@code w} px with the pill beside the clock or below the date; the same whichever it is now. */
    int heightWith(int w, boolean beside) {
        // the pill hangs PILL_DROP below the content (into the bottom padding and beyond): laid out inside
        return px(PAD_TOP) + contentHeight() + (beside ? px(PILL_SIDE_BOTTOM) : Math.max(px(PAD_BOTTOM), px(PILL_DROP) + pillClear(w)));
    }

    private static float fitWidth(float available, float text) {
        return text <= available ? 1f : Math.max(0f, available) / text;
    }

    @Override
    protected void onMeasure(int widthMeasureSpec, int heightMeasureSpec) {
        int w = MeasureSpec.getSize(widthMeasureSpec);
        int h = collapsed ? 0 : px(PAD_TOP) + px(PILL_DROP);
        try {
            clockPaint.setTextSize(sp(CLOCK_SP));
            clockPaint.setLetterSpacing(CLOCK_TRACKING_SP / CLOCK_SP);
            secondsPaint.setTextSize(sp(SECONDS_SP));
            secondsPaint.setLetterSpacing(0f);
            datePaint.setTextSize(sp(DATE_SP));
            if (!collapsed && getResources().getConfiguration().orientation == Configuration.ORIENTATION_LANDSCAPE) {
                shareLines(px(LOW_LINES));
            }
            // fixed templates: the size never depends on the digits shown
            clockW = clockPaint.measureText("00:00");
            secondsW = secondsPaint.measureText(clock.secondsAt(0));
            clock.update(System.currentTimeMillis());
            dateW = datePaint.measureText(clock.date);
            // == GEOMETRY == the line boxes of IchthysOS's own faces (ShoalLayout.headerLines), not of the fallback
            // faces One UI draws them with: the clock / date / pill land where IchthysOS puts them (+7..13 px)
            clockH = clockLine(clockPaint.getTextSize());
            dateH = dateLine(datePaint.getTextSize());
            textBlockH = clockH + dateH;
            // == /GEOMETRY ==
            if (!collapsed) {
                ringer.measure(MeasureSpec.makeMeasureSpec(px(PILL_SEGMENT) * 3, MeasureSpec.EXACTLY),
                        MeasureSpec.makeMeasureSpec(px(PILL_HEIGHT), MeasureSpec.EXACTLY));
            }
            weather.measure(MeasureSpec.makeMeasureSpec(0, MeasureSpec.UNSPECIFIED),
                    MeasureSpec.makeMeasureSpec(0, MeasureSpec.UNSPECIFIED));
            h = collapsed ? contentHeight() : heightWith(w, pillBeside && pillFits(w));
        } catch (Throwable t) {
            Log.w(ShoalQs.TAG, "header measure", t);
        }
        setMeasuredDimension(w, h);
    }

    private static float clockLine(float size) {
        return (ShoalLayout.MONO_ASCENT + ShoalLayout.MONO_DESCENT) * size;
    }

    private static float dateLine(float size) {
        return (ShoalLayout.TEXT_ASCENT + ShoalLayout.TEXT_DESCENT) * size;
    }

    /** Takes from clock and date what they are over {@code room}, each the same share of what it has over text size 1.0. */
    private void shareLines(float room) {
        float lines = clockLine(clockPaint.getTextSize()) + dateLine(datePaint.getTextSize());
        float least = clockLine(CLOCK_SP * density) + dateLine(DATE_SP * density);
        if (lines <= room || lines <= least) return;
        float keep = Math.max(0f, room - least) / (lines - least);
        shrink(clockPaint, CLOCK_SP * density, keep);
        shrink(secondsPaint, SECONDS_SP * density, keep);
        shrink(datePaint, DATE_SP * density, keep);
    }

    private static void shrink(Paint paint, float least, float keep) {
        paint.setTextSize(least + (paint.getTextSize() - least) * keep);
    }

    private int contentHeight() {
        return Math.max((int) Math.ceil(textBlockH), weather.getMeasuredHeight());
    }

    @Override
    protected void onLayout(boolean changed, int l, int t, int r, int b) {
        try {
            int w = r - l;
            int top = px(padTop);
            int content = contentHeight();
            boolean rtl = getLayoutDirection() == LAYOUT_DIRECTION_RTL;
            // the weather: the right-hand row (ShadeHeader.kt:511-538), centred on the clock + date column
            int ww = weather.getVisibility() == GONE ? 0 : weather.getMeasuredWidth();
            int wh = weather.getMeasuredHeight();
            int gap = ww > 0 ? 2 * px(WEATHER_END) : 0;
            float available = Math.max(0, w - getPaddingLeft() - getPaddingRight() - gap);
            float visible = weatherWidth(available, clockW + secondsW, ww);
            textWidth = available - visible;
            // Keep the weather's transformed touch target aligned with its visual end.
            weather.setPivotX(rtl ? 0f : ww);
            weather.setScaleX(fitWidth(visible, ww));
            weather.setScaleY(weather.getScaleX());
            int wy = top + (content - wh) / 2;
            int end = rtl ? getPaddingLeft() + px(WEATHER_END) : w - getPaddingRight() - px(WEATHER_END);
            if (rtl) weather.layout(end, wy, end + ww, wy + wh); else weather.layout(end - ww, wy, end, wy + wh);
            if (collapsed) return;
            // ShadeHeader.kt:579-588: BottomCenter of the whole header (the screen's centre), PILL_DROP below the date
            int pw = ringer.getMeasuredWidth(), ph = ringer.getMeasuredHeight();
            int pillBottom = top + content + px(PILL_DROP) + pillClear(w);
            int px0 = (w - pw) / 2;
            if (pillBeside && pillFits(w)) {
                pillBottom = top + (content + ph) / 2;
                // a date that grew at midnight is drawn narrower until the next measure, never under the pill
                textWidth = Math.min(textWidth, px0 - px(PILL_SIDE_GAP) - (rtl ? getPaddingRight() : getPaddingLeft()));
            }
            ringer.layout(px0, pillBottom - ph, px0 + pw, pillBottom);
        } catch (Throwable e) {
            Log.w(ShoalQs.TAG, "header layout", e);
        }
    }

    // --- drawing ---------------------------------------------------------------------------------------------------

    @Override
    protected void onDraw(Canvas canvas) {
        try {
            ShoalTheme th = panel.theme;
            clock.update(System.currentTimeMillis());
            String hm = clock.time, ss = clock.seconds;
            boolean rtl = getLayoutDirection() == LAYOUT_DIRECTION_RTL;
            // == GEOMETRY == ShoalLayout.headerLines: baselines on IchthysOS's line boxes
            float[] lines = ShoalLayout.headerLines(px(padTop), clockPaint.getTextSize(), datePaint.getTextSize(),
                    weather.getMeasuredHeight());
            float clockBase = lines[0];
            // == /GEOMETRY ==
            float hmW = clockPaint.measureText(hm), ssW = secondsPaint.measureText(ss);
            String date = clock.date;
            float dw = datePaint.measureText(date);
            float start = rtl ? getWidth() - getPaddingRight() : getPaddingLeft();
            clockPaint.setColor(th.headerText);
            secondsPaint.setColor(th.headerSeconds);
            datePaint.setColor(th.headerMuted);
            // clock and seconds read in the locale's direction (IchthysHeaderClock TEXT_DIRECTION_LOCALE, START gravity)
            // Fit only overflowing rows. Keep the date and spoken description complete.
            int save = canvas.save();
            try {
                float fclockBase = fitWidth(textWidth, hmW + ssW);
                canvas.scale(fclockBase, fclockBase, start, clockBase);
                canvas.drawText(hm, rtl ? start - hmW - ssW : start, clockBase, clockPaint);
                canvas.drawText(ss, rtl ? start - ssW : start + hmW, clockBase, secondsPaint);
            } finally {
                canvas.restoreToCount(save);
            }
            float dateBase = lines[1];
            save = canvas.save();
            try {
                float fdateBase = fitWidth(textWidth, dw);
                canvas.scale(fdateBase, fdateBase, start, dateBase);
                canvas.drawText(date, rtl ? start - dw : start, dateBase, datePaint);
            } finally {
                canvas.restoreToCount(save);
            }
            String desc = clock.description;
            if (!desc.contentEquals(getContentDescription() != null ? getContentDescription() : "")) {
                setContentDescription(desc);
            }
        } catch (Throwable t) {
            Log.w(ShoalQs.TAG, "header draw", t);
        }
    }

    /**
     * Only the clock is the tap target (ShoalShadeHeader: the date, VariableDayDate, has no click,
     * ShadeHeader.kt:501-509); the rest of the header takes no touches of its own.
     */
    @Override
    public boolean onTouchEvent(MotionEvent e) {
        if (e.getActionMasked() == MotionEvent.ACTION_DOWN) {
            float textW = Math.min(clockW + secondsW, textWidth);
            float clockBottom = px(padTop) + clockPaint.getFontSpacing();
            if (e.getY() > clockBottom) return false;
            boolean rtl = getLayoutDirection() == LAYOUT_DIRECTION_RTL;
            float x = rtl ? getWidth() - getPaddingRight() - e.getX() : e.getX() - getPaddingLeft();
            if (x < 0 || x > textW || e.getY() > px(padTop) + contentHeight()) return false;
        }
        return super.onTouchEvent(e);
    }

    /**
     * True: while the panel fades the header (ShoalMotion.headerAlpha) it is drawn as one layer, so the ringer pill's
     * glyphs over its ground and the weather over the date fade as one piece instead of each part on its own. At rest
     * (alpha 1) no layer is made. Everything the header draws is inside its bounds (the ringer pill included, see
     * ShoalPanelView.HEADER_TO_BRIGHTNESS).
     */
    @Override
    public boolean hasOverlappingRendering() {
        return true;
    }

    // --- the footer actions (FooterActions.kt) -------------------------------------------------------------------------

    /**
     * FooterActions.kt:217-288 (Shoal): the row at the bottom of the panel with Settings and Power at its end (the
     * text / foreground-services button, the user switcher and crDroid's power-menu switch have no One UI source here:
     * Samsung shows its security / FGS footer and user switcher elsewhere). Padding 8 top (qs_footer_actions_top_padding,
     * dimens.xml:563), 4 bottom (:564), {@code side} px at the sides; each button a 44 dp circle with 4 dp around it
     * (FooterActions.kt:425), the row's outer 4 dp folded back into the side (FooterActions.kt:229-247), so the Power
     * circle ends exactly {@code side} px in. null when it failed to build.
     */
    static Footer createFooter(Context context, ShoalPanelView panel, int side, View edit, View dots, View indicator) {
        RoundButton settings = null, power = null;
        try {
            settings = new RoundButton(context, panel, "ic_settings", android.R.drawable.ic_menu_preferences,
                    string(context, "accessibility_quick_settings_settings", "Settings"));
            settings.setOnClickListener(v -> guarded("settings", () -> openSettings(v)));
            power = new RoundButton(context, panel, "ic_qs_footer_power", android.R.drawable.ic_lock_power_off,
                    string(context, "accessibility_quick_settings_power_menu", "Power menu"));
            power.setOnClickListener(v -> guarded("power", () -> openPowerMenu(v)));
        } catch (Throwable t) {
            Log.e(ShoalQs.TAG, "footer failed, panel without Settings / Power", t);
        }
        return new Footer(context, side, edit, dots, indicator, settings, power);
    }

    /**
     * The panel's last row: Edit at the start, the page dots (or the notes indicator) in the middle, Settings and Power
     * at the end. With too many pages for the middle the dots get a row of their own above the buttons.
     */
    static final class Footer extends ViewGroup implements Restylable {
        private static final float TOP = 8f, BOTTOM = 4f, BUTTON = 44f, BUTTON_PAD = 4f, DOTS_ROW = 36f;
        private final float density;
        private final int side;
        private final View edit;
        private final ShoalPageDots dots;
        private final ShoalNotesHost.Indicator indicator;
        private final RoundButton settings, power;
        private boolean ownRow;

        Footer(Context context, int side, View edit, View dots, View indicator, RoundButton settings, RoundButton power) {
            super(context);
            this.side = side;
            this.edit = edit;
            this.dots = (ShoalPageDots) dots;
            this.indicator = (ShoalNotesHost.Indicator) indicator;
            this.settings = settings;
            this.power = power;
            density = context.getResources().getDisplayMetrics().density;
            for (View v : new View[] {edit, dots, indicator, settings, power}) if (v != null) addView(v);
        }

        private int px(float dp) {
            return Math.round(dp * density);
        }

        @Override
        public void restyle() {
            if (settings != null) settings.restyle();
            if (power != null) power.restyle();
        }

        /** What stands in the middle now, or null. */
        private View middle() {
            return indicator != null && indicator.getVisibility() != GONE ? indicator
                    : dots.getVisibility() != GONE ? dots : null;
        }

        /** Set by ShoalColumn while the row stands in its side column. */
        boolean beside;
        /** Set by ShoalColumn while the player stands in this row, between the page dots and Settings. */
        boolean withDock;
        private boolean offCentre;

        /** The space at the row's start that Edit takes, its gap to the next included. */
        private int editSpace() {
            return side + (edit.getVisibility() == GONE ? 0 : px(BUTTON) + 2 * px(BUTTON_PAD));
        }

        /** What stands in the middle, as wide as a touch target at least. */
        private int middleWidth(View m) {
            return Math.max(px(48f), m == dots ? dots.naturalWidth() : indicator.naturalWidth());
        }

        /**
         * Where the player goes in a row {@code w} px wide: {start, width}, counted from the reading side. No width
         * when the dots need a row of their own.
         */
        int[] dockPlace(int w) {
            View m = middle();
            int from = editSpace(), to = w - side - 2 * px(BUTTON) - 4 * px(BUTTON_PAD);
            if (m != null) {
                int natural = m == dots ? dots.naturalWidth() : indicator.naturalWidth();
                if (natural > ShoalLayout.footerMiddle(w, side, px(BUTTON), px(BUTTON_PAD))) return new int[] {from, 0};
                from += middleWidth(m) + 2 * px(BUTTON_PAD);
            }
            return new int[] {from, Math.max(0, to - from)};
        }

        /** The buttons' centre line, where the player stands with {@link #withDock}. */
        int centreY() {
            return px(TOP) + px(BUTTON) / 2;
        }

        @Override
        protected void onMeasure(int widthSpec, int heightSpec) {
            int w = MeasureSpec.getSize(widthSpec), b = MeasureSpec.makeMeasureSpec(px(BUTTON), MeasureSpec.EXACTLY);
            for (View v : new View[] {edit, settings, power}) if (v != null) v.measure(b, b);
            int row = px(TOP) + px(BUTTON) + px(BOTTOM), h = row;
            View m = middle();
            ownRow = false;
            if (m != null) {
                int natural = m == dots ? dots.naturalWidth() : indicator.naturalWidth();
                int room = ShoalLayout.footerMiddle(w, side, px(BUTTON), px(BUTTON_PAD));
                // in the side column (ShoalColumn) the space left between Edit and Settings is room enough
                int gap = Math.max(0, w - 2 * side - 3 * px(BUTTON) - 2 * px(BUTTON_PAD));
                // there the indicator never takes a row of its own: the side column has no height for one (with three
                // pages and a player the whole panel fell back to stacked, the tiles squeezed to a sliver). Wider
                // than the gap it draws itself smaller.
                offCentre = beside && natural > room;
                if (offCentre) room = gap;
                if (withDock) room = middleWidth(m);
                ownRow = !beside && !withDock && natural > room;
                m.measure(MeasureSpec.makeMeasureSpec(ownRow ? Math.max(0, w - 2 * side) : room, MeasureSpec.EXACTLY),
                        MeasureSpec.makeMeasureSpec(ownRow ? px(DOTS_ROW) : row, MeasureSpec.EXACTLY));
                if (ownRow) h += px(DOTS_ROW);
            }
            setMeasuredDimension(w, h);
        }

        @Override
        protected void onLayout(boolean changed, int l, int t, int r, int b) {
            int w = r - l, bs = px(BUTTON), top = (ownRow ? px(DOTS_ROW) : 0) + px(TOP);
            boolean rtl = getLayoutDirection() == LAYOUT_DIRECTION_RTL;
            // Row order Settings, Power (FooterActions.kt:274-285), each with BUTTON_PAD around: Power at the end
            int powerStart = rtl ? side : w - side - bs;
            int settingsStart = rtl ? powerStart + bs + 2 * px(BUTTON_PAD) : powerStart - 2 * px(BUTTON_PAD) - bs;
            int editStart = rtl ? w - side - bs : side;
            if (power != null) power.layout(powerStart, top, powerStart + bs, top + bs);
            if (settings != null) settings.layout(settingsStart, top, settingsStart + bs, top + bs);
            edit.layout(editStart, top, editStart + bs, top + bs);
            View m = middle();
            if (m != null) {
                int x = (w - m.getMeasuredWidth()) / 2, y = ownRow ? 0 : px(TOP) + bs / 2 - m.getMeasuredHeight() / 2;
                if (withDock) {
                    x = rtl ? w - editSpace() - m.getMeasuredWidth() : editSpace();
                } else if (offCentre) {
                    int from = side + bs + (w - 2 * side - 3 * bs - 2 * px(BUTTON_PAD) - m.getMeasuredWidth()) / 2;
                    x = rtl ? w - from - m.getMeasuredWidth() : from;
                }
                m.layout(x, y, x + m.getMeasuredWidth(), y + m.getMeasuredHeight());
            }
        }
    }

    private static String string(Context c, String name, String fallback) {
        try {
            int id = c.getResources().getIdentifier(name, "string", c.getPackageName());
            if (id != 0) return c.getResources().getString(id);
        } catch (Throwable ignored) {
            // the fallback
        }
        return fallback;
    }

    /**
     * FooterActions.kt:411-432 ShoalIconButton: a 44 dp circle on Track (ichthys_card) with a 1 dp Hairline and a 20 dp
     * glyph in OnTileOff (ichthys_text), Power included (no accent disc in Shoal). The press ripple is the glyph colour
     * at the Material pressed state-layer opacity (ShoalPanelView.RIPPLE_ALPHA).
     */
    private static final class RoundButton extends View {
        private static final float ICON = 20f;
        private final ShoalPanelView panel;
        private final GradientDrawable ground = new GradientDrawable();
        private final RippleDrawable ripple;
        private final Drawable glyph;
        private final float density;

        RoundButton(Context context, ShoalPanelView panel, String sysuiIcon, int fallbackIcon, String label) {
            super(context);
            this.panel = panel;
            density = context.getResources().getDisplayMetrics().density;
            glyph = icon(context, sysuiIcon, fallbackIcon);
            ground.setShape(GradientDrawable.OVAL);
            GradientDrawable mask = new GradientDrawable();
            mask.setShape(GradientDrawable.OVAL);
            mask.setColor(0xFFFFFFFF);
            ripple = new RippleDrawable(ColorStateList.valueOf(0), ground, mask);
            setBackground(ripple);
            setContentDescription(label);
            setClickable(true);
            setFocusable(true);
            restyle();
        }

        @Override
        public CharSequence getAccessibilityClassName() {
            return android.widget.Button.class.getName();
        }

        void restyle() {
            ShoalTheme t = panel.theme;
            ground.setColor(t.footerFill);
            ground.setStroke(Math.max(1, Math.round(density)), t.footerRing);
            // == COLORS ==
            ripple.setColor(ColorStateList.valueOf(t.buttonRipple));     // sec_qs_ripple_background (header buttons)
            // == /COLORS ==
            invalidate();
        }

        @Override
        protected void onDraw(Canvas canvas) {
            try {
                if (glyph == null) return;
                int s = Math.round(ICON * density);
                int l = (getWidth() - s) / 2, t = (getHeight() - s) / 2;
                glyph.setBounds(l, t, l + s, t + s);
                glyph.setTint(panel.theme.footerGlyph);
                glyph.draw(canvas);
            } catch (Throwable t) {
                Log.w(ShoalQs.TAG, "footer button draw", t);
            }
        }
    }

    // --- Samsung's actions -----------------------------------------------------------------------------------------

    private static ClassLoader loader() {
        return ShoalHeader.class.getClassLoader();
    }

    private static Class<?> cls(String name) throws ClassNotFoundException {
        return Class.forName(name, false, loader());
    }

    /** Dependency.get(cls) the way Samsung's own code does (sDependency.getDependencyInner(Class)). */
    private static Object dep(Class<?> c) {
        Dependency d = Dependency.sDependency;
        return d != null ? d.getDependencyInner(c) : null;
    }

    /**
     * HeaderButtonViewModelImpl (via QuickSettingSceneViewModel.launchSettings):
     * activityStarter.startActivityDismissingKeyguard(intent, true, true, null, ActivityOptions with display 0, null),
     * which dismisses the keyguard if needed and collapses the shade first.
     */
    static void startDismissingKeyguard(View v, Intent intent) {
        try {
            Class<?> as = cls(ACTIVITY_STARTER);
            Object starter = dep(as);
            if (starter != null) {
                ActivityOptions opts = ActivityOptions.makeBasic();
                opts.setLaunchDisplayId(0);
                Method m = as.getMethod("startActivityDismissingKeyguard", Intent.class, boolean.class, boolean.class,
                        String.class, ActivityOptions.class, cls(ACTIVITY_STARTER_CALLBACK));
                m.invoke(starter, intent, Boolean.TRUE, Boolean.TRUE, null, opts, null);
                return;
            }
            Log.w(ShoalQs.TAG, "no ActivityStarter, plain start");
        } catch (Throwable t) {
            Log.w(ShoalQs.TAG, "ActivityStarter path failed, plain start", t);
        }
        collapseFallback(v.getContext());
        v.getContext().startActivity(intent);
    }

    // Resolve the launcher alias with the same user who supplied the weather document. Pass that
    // user explicitly even when SystemUI's UserTracker is still catching up with a switch.
    static void openWeather(Context root, Context context, ShoalNotesStore.Owner owner) throws Exception {
        Intent intent = ShoalHeaderWeather.launchIntent(context);
        UserHandle user = (UserHandle) UserHandle.class.getMethod("of", int.class).invoke(null, owner.id);
        try {
            Class<?> as = cls(ACTIVITY_STARTER);
            Object starter = dep(as);
            if (starter != null) {
                // Same defaults as the six-argument Samsung overload above, with an explicit user.
                ActivityOptions opts = ActivityOptions.makeBasic();
                opts.setLaunchDisplayId(0);
                Class<?> options = cls(SUI + "plugins.ActivityStartOptions");
                Object request = options.getConstructor(Intent.class, boolean.class, boolean.class,
                        cls(ACTIVITY_STARTER_CALLBACK), int.class, cls(SUI + "animation.ActivityTransitionAnimator$Controller"),
                        String.class, boolean.class, UserHandle.class, ActivityOptions.class)
                        .newInstance(intent, true, true, null, 0, null, null, false, user, opts);
                Method launch = as.getMethod("startActivityDismissingKeyguard", options);
                if (owner.equals(ShoalNotesStore.currentUser(root))) launch.invoke(starter, request);
                return;
            }
        } catch (Throwable t) {
            Log.w(ShoalQs.TAG, "weather: ActivityStarter path failed", t);
        }
        // Plain startActivity uses the calling process's user even with a scoped Context.
        if (!owner.equals(ShoalNotesStore.currentUser(root))) return;
        Method launch = Context.class.getMethod("startActivityAsUser", Intent.class, UserHandle.class);
        collapseFallback(root);
        if (owner.equals(ShoalNotesStore.currentUser(root))) launch.invoke(context, intent, user);
    }

    /**
     * FooterActionsInteractor.kt:174-188: Settings with the launch animation from the button, dismissing the shade (no
     * haptic of its own: IchthysOS's footer buttons have none); the old path when that cannot start.
     */
    private static void openSettings(View v) {
        Log.d(ShoalQs.TAG, "footer: settings");
        Intent i = new Intent("android.settings.SETTINGS").addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
        if (!ShoalTileActions.startIntent(v, null, i, "footer settings")) startDismissingKeyguard(v, i);
    }

    /**
     * QuickSettingSceneViewModel.launchPowerMenu, minus its factory-test branch: SamsungGlobalActionsDialog's class
     * initialised, QuickSettingsController.setIgnoreNSSLVisible(), GlobalActionsComponent.handleShowGlobalActionsMenu(2),
     * then with BasicRune.GLOBALACTIONS_BLUR: keyguard (state != 0) closes Quick Settings
     * (CentralSurfacesImpl.mShadeSurface.closeQsIfPossible()), otherwise ShadeController.animateCollapseShadeForcedDelayed().
     */
    private static void openPowerMenu(View v) {
        Log.d(ShoalQs.TAG, "footer: power");
        try {
            Class.forName(SUI + "globalactions.presentation.view.SamsungGlobalActionsDialog", true, loader());
        } catch (Throwable t) {
            Log.w(ShoalQs.TAG, "SamsungGlobalActionsDialog init", t);
        }
        try {
            Class<?> qsc = cls(SUI + "shade.QuickSettingsController");
            Object q = dep(qsc);
            if (q != null) qsc.getMethod("setIgnoreNSSLVisible").invoke(q);
        } catch (Throwable t) {
            Log.w(ShoalQs.TAG, "setIgnoreNSSLVisible", t);
        }
        Class<?> gac = null;
        Object g = null;
        try {
            gac = cls(SUI + "globalactions.GlobalActionsComponent");
            g = dep(gac);
        } catch (Throwable t) {
            Log.w(ShoalQs.TAG, "GlobalActionsComponent", t);
        }
        if (gac == null || g == null) {
            Log.w(ShoalQs.TAG, "no GlobalActionsComponent: power menu unavailable");
            return;
        }
        try {
            gac.getMethod("handleShowGlobalActionsMenu", int.class).invoke(g, 2);
        } catch (Throwable t) {
            Log.e(ShoalQs.TAG, "handleShowGlobalActionsMenu", t);
            return;
        }
        boolean blur = false;
        try {
            blur = cls(SUI + "BasicRune").getField("GLOBALACTIONS_BLUR").getBoolean(null);
        } catch (Throwable t) {
            Log.w(ShoalQs.TAG, "GLOBALACTIONS_BLUR", t);
        }
        if (!blur) return;
        try {
            Class<?> sbsc = cls(SUI + "plugins.statusbar.StatusBarStateController");
            Object s = dep(sbsc);
            int state = s != null ? ((Integer) sbsc.getMethod("getState").invoke(s)).intValue() : 0;
            if (state != 0) {
                Object cs = dep(cls(SUI + "statusbar.phone.CentralSurfaces"));
                Object surface = cls(SUI + "statusbar.phone.CentralSurfacesImpl").getField("mShadeSurface").get(cs);
                cls(SUI + "shade.ShadeViewController").getMethod("closeQsIfPossible").invoke(surface);
            } else {
                Class<?> sc = cls(SUI + "shade.ShadeController");
                sc.getMethod("animateCollapseShadeForcedDelayed").invoke(dep(sc));
            }
        } catch (Throwable t) {
            Log.w(ShoalQs.TAG, "power menu collapse", t);
        }
    }

    /** Only when the ActivityStarter path failed: StatusBarManager.collapsePanels() (hidden; SystemUI holds the permission). */
    private static void collapseFallback(Context c) {
        try {
            Object sbm = c.getSystemService("statusbar");
            if (sbm != null) sbm.getClass().getMethod("collapsePanels").invoke(sbm);
        } catch (Throwable t) {
            Log.w(ShoalQs.TAG, "collapsePanels", t);
        }
    }

    private static Drawable icon(Context c, String sysuiName, int fallback) {
        Drawable d = null;
        try {
            int id = c.getResources().getIdentifier(sysuiName, "drawable", c.getPackageName());
            if (id != 0) d = c.getDrawable(id);
        } catch (Throwable t) {
            Log.w(ShoalQs.TAG, "icon " + sysuiName, t);
        }
        if (d == null && fallback != 0) {
            try {
                d = c.getDrawable(fallback);
            } catch (Throwable t) {
                Log.w(ShoalQs.TAG, "icon fallback " + sysuiName, t);
            }
        }
        return d != null ? d.mutate() : null;
    }

    // --- the ringer pill -----------------------------------------------------------------------------------------------

    /**
     * Mute | Vibrate | Ring (ShoalRingerPill.kt): one pill, 34 dp a segment, 24 dp high, a 1 dp outline in the muted
     * colour at 35 %, the selected mode on an accent thumb that springs between the segments (DampingRatioLowBouncy,
     * StiffnessMedium), the glyphs (15 dp) cross-fading between on-accent and muted (animateColorAsState). Follows ringer
     * changes made anywhere through INTERNAL_RINGER_MODE_CHANGED_ACTION; a tap sets AudioManager's internal ringer mode
     * with a SEGMENT_TICK.
     */
    // == NOTES == the ringer pill belongs to the tile pages: it fades out with the swipe to the notes page and takes no
    // taps or focus once mostly gone (ShoalRingerPill.kt:99-124)
    void setNotesFraction(float f) {
        if (ringer == null) return;
        ringer.setAlpha(ShoalNotes.ringerAlpha(f));
        boolean hidden = ShoalNotes.ringerHidden(f);
        ringer.setEnabled(!hidden);
        ringer.setImportantForAccessibility(hidden ? IMPORTANT_FOR_ACCESSIBILITY_NO_HIDE_DESCENDANTS
                : IMPORTANT_FOR_ACCESSIBILITY_YES);
    }
    // == /NOTES ==

    private final class RingerPill extends ViewGroup {
        /** Compose Spring.DampingRatioLowBouncy / StiffnessMedium (ShoalRingerPill.kt:113). */
        private static final double DAMPING = 0.75, STIFFNESS = 1500.0;
        /** Long enough for that spring to be within 0.1 % of its target: e^(-zeta w t) < 1e-3. */
        private static final long THUMB_MS = 240L;
        private final int[] modes = {
            AudioManager.RINGER_MODE_SILENT, AudioManager.RINGER_MODE_VIBRATE, AudioManager.RINGER_MODE_NORMAL
        };
        private final String[] labels = new String[3];
        private final Drawable[] glyphs = new Drawable[3];
        private final int[] tints = new int[3], tintFrom = new int[3];
        private final Paint outline = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint thumb = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final RectF rect = new RectF();
        private int mode = -1;
        /** Thumb position in segments (0..2), animated. */
        private float thumbPos = -1f, thumbFrom;
        private ValueAnimator anim;

        RingerPill(Context context) {
            super(context);
            glyphs[0] = icon(context, "ic_volume_ringer_mute", 0);
            glyphs[1] = icon(context, "ic_volume_ringer_vibrate", 0);
            glyphs[2] = icon(context, "ic_volume_ringer", 0);
            labels[0] = string(context, "volume_ringer_status_silent", "Mute");
            labels[1] = string(context, "volume_ringer_status_vibrate", "Vibrate");
            labels[2] = string(context, "volume_ringer_status_normal", "Ring");
            outline.setStyle(Paint.Style.STROKE);
            setWillNotDraw(false);
            setImportantForAccessibility(IMPORTANT_FOR_ACCESSIBILITY_YES);
            for (int i = 0; i < modes.length; i++) addView(new Segment(context, i));
        }

        void restyle() {
            for (int i = 0; i < 3; i++) tints[i] = target(i);
            invalidate();
        }

        private int target(int i) {
            return i == index() ? panel.theme.headerOnAccent : panel.theme.headerMuted;
        }

        int readMode() {
            if (audio == null) return AudioManager.RINGER_MODE_NORMAL;
            try {
                Object v = AudioManager.class.getMethod("getRingerModeInternal").invoke(audio);
                if (v instanceof Integer) return ((Integer) v).intValue();
            } catch (Throwable ignored) {
                // hidden API gone: the public one
            }
            return audio.getRingerMode();
        }

        void refresh() {
            int m = readMode();
            if (m != mode) show(m);
        }

        private int index() {
            for (int i = 0; i < modes.length; i++) if (modes[i] == mode) return i;
            return 0;       // ShoalRingerPill.kt:108 indexOfFirst ... coerceAtLeast(0)
        }

        /** Moves the thumb and the tints to mode {@code m}, animated once the pill has been drawn. */
        private void show(int m) {
            mode = m;
            int sel = index();
            for (int i = 0; i < modes.length; i++) getChildAt(i).setSelected(i == sel);
            if (thumbPos < 0f || !isShown()) {
                thumbPos = sel;
                restyle();
                return;
            }
            if (anim != null) anim.cancel();
            thumbFrom = thumbPos;
            for (int i = 0; i < 3; i++) tintFrom[i] = tints[i];
            anim = ValueAnimator.ofFloat(0f, 1f);
            anim.setDuration(THUMB_MS);
            anim.setInterpolator(new LinearInterpolator());
            anim.addUpdateListener(a -> {
                float f = a.getAnimatedFraction();
                thumbPos = thumbFrom + (sel - thumbFrom) * spring(f);
                float c = ShoalColor.spring(Math.min(1f, f * THUMB_MS / (float) ShoalColor.SPRING_DURATION_MS));
                for (int i = 0; i < 3; i++) tints[i] = ShoalColor.lerp(tintFrom[i], target(i), c);
                invalidate();
            });
            anim.start();
        }

        /** Under-damped spring step response x(t) = 1 - e^(-zeta w t)(cos wd t + zeta w / wd sin wd t), x(end) = 1. */
        private float spring(float fraction) {
            if (fraction >= 1f) return 1f;
            double w = Math.sqrt(STIFFNESS), wd = w * Math.sqrt(1 - DAMPING * DAMPING);
            double t = fraction * THUMB_MS / 1000.0;
            return (float) (1 - Math.exp(-DAMPING * w * t) * (Math.cos(wd * t) + DAMPING * w / wd * Math.sin(wd * t)));
        }

        private void setMode(int m) {
            if (audio == null || m == mode) return;
            try {
                AudioManager.class.getMethod("setRingerModeInternal", int.class).invoke(audio, m);
            } catch (Throwable t) {
                Log.w(ShoalQs.TAG, "setRingerModeInternal, public setRingerMode instead", t);
                audio.setRingerMode(m);
            }
            show(m);
        }

        private void select(int i) {
            if (modes[i] != mode) {
                performHapticFeedback(HapticFeedbackConstants.SEGMENT_TICK);
                setMode(modes[i]);
            }
        }

        // Real children give Android one target per mode for touch exploration, keyboard
        // navigation and clicks. Only the pill draws, so the spring still spans all three.
        private final class Segment extends View {
            private final int id;

            Segment(Context context, int id) {
                super(context);
                this.id = id;
                setContentDescription(labels[id]);
                setClickable(true);
                setFocusable(true);
            }

            @Override
            public boolean performClick() {
                if (!isEnabled()) return false;
                guarded("ringer", () -> select(id));
                super.performClick();
                return true;
            }

            @Override
            public void onInitializeAccessibilityEvent(android.view.accessibility.AccessibilityEvent event) {
                super.onInitializeAccessibilityEvent(event);
                event.setClassName("android.widget.RadioButton");
                event.setChecked(id == index());
            }

            @Override
            public void onInitializeAccessibilityNodeInfo(android.view.accessibility.AccessibilityNodeInfo n) {
                super.onInitializeAccessibilityNodeInfo(n);
                n.setClassName("android.widget.RadioButton");
                n.setCheckable(true);
                // View's generic selection actions only mutate a view flag, not the ringer.
                n.removeAction(android.view.accessibility.AccessibilityNodeInfo.AccessibilityAction.ACTION_SELECT);
                n.removeAction(android.view.accessibility.AccessibilityNodeInfo.AccessibilityAction.ACTION_CLEAR_SELECTION);
                boolean checked = id == index();
                n.setChecked(checked);
                n.setSelected(checked);
                n.setCollectionItemInfo(new android.view.accessibility.AccessibilityNodeInfo.CollectionItemInfo(
                        0, 1, id, 1, false, checked));
            }
        }

        @Override
        public void onInitializeAccessibilityNodeInfo(android.view.accessibility.AccessibilityNodeInfo n) {
            super.onInitializeAccessibilityNodeInfo(n);
            n.setClassName("android.widget.RadioGroup");
            n.setCollectionInfo(new android.view.accessibility.AccessibilityNodeInfo.CollectionInfo(1, modes.length, false,
                    android.view.accessibility.AccessibilityNodeInfo.CollectionInfo.SELECTION_MODE_SINGLE));
        }

        @Override
        public void setEnabled(boolean enabled) {
            if (enabled == isEnabled()) return;
            super.setEnabled(enabled);
            for (int i = 0; i < getChildCount(); i++) {
                View segment = getChildAt(i);
                segment.setEnabled(enabled);
                segment.setClickable(enabled);
                segment.setFocusable(enabled);
            }
        }

        @Override
        protected void onMeasure(int widthSpec, int heightSpec) {
            super.onMeasure(widthSpec, heightSpec);
            // ShoalHeader measures the pill as exactly three equal segments.
            int width = MeasureSpec.makeMeasureSpec(getMeasuredWidth() / modes.length, MeasureSpec.EXACTLY);
            int height = MeasureSpec.makeMeasureSpec(getMeasuredHeight(), MeasureSpec.EXACTLY);
            for (int i = 0; i < modes.length; i++) getChildAt(i).measure(width, height);
        }

        @Override
        protected void onLayout(boolean changed, int l, int t, int r, int b) {
            boolean rtl = getLayoutDirection() == LAYOUT_DIRECTION_RTL;
            int w = (r - l) / modes.length;
            for (int i = 0; i < modes.length; i++) {
                int slot = rtl ? modes.length - 1 - i : i;
                getChildAt(i).layout(slot * w, 0, (slot + 1) * w, b - t);
            }
        }

        @Override
        protected void onDraw(Canvas canvas) {
            try {
                if (mode == -1) show(readMode());
                boolean rtl = getLayoutDirection() == LAYOUT_DIRECTION_RTL;
                float w = getWidth(), h = getHeight(), seg = w / 3f, r = h / 2f;
                float pos = rtl ? 2f - thumbPos : thumbPos;
                thumb.setColor(panel.theme.headerAccent);
                rect.set(pos * seg, 0, pos * seg + seg, h);
                canvas.drawRoundRect(rect, r, r, thumb);
                float stroke = Math.max(1f, density);
                outline.setStrokeWidth(stroke);
                outline.setColor(panel.theme.ringerOutline);
                rect.set(stroke / 2, stroke / 2, w - stroke / 2, h - stroke / 2);
                canvas.drawRoundRect(rect, r - stroke / 2, r - stroke / 2, outline);
                int s = px(PILL_ICON);
                for (int i = 0; i < 3; i++) {
                    Drawable g = glyphs[i];
                    if (g == null) continue;
                    int slot = rtl ? 2 - i : i;
                    int l = Math.round(slot * seg + (seg - s) / 2f), t = Math.round((h - s) / 2f);
                    g.setBounds(l, t, l + s, t + s);
                    g.setTint(tints[i]);
                    g.draw(canvas);
                }
            } catch (Throwable t) {
                Log.w(ShoalQs.TAG, "ringer draw", t);
            }
        }
    }
}
