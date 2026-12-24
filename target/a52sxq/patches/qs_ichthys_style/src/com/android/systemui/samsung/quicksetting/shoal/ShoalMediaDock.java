package com.android.systemui.samsung.quicksetting.shoal;

import android.animation.ValueAnimator;
import android.app.ActivityManager;
import android.app.ActivityOptions;
import android.app.PendingIntent;
import android.content.BroadcastReceiver;
import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.content.pm.ApplicationInfo;
import android.content.pm.PackageManager;
import android.content.res.ColorStateList;
import android.content.res.Configuration;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.graphics.drawable.RippleDrawable;
import android.media.MediaMetadata;
import android.media.session.MediaController;
import android.media.session.MediaSession;
import android.media.session.MediaSessionManager;
import android.media.session.PlaybackState;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import android.os.UserHandle;
import android.provider.Settings;
import android.text.TextUtils;
import android.util.Log;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.MotionEvent;
import android.view.VelocityTracker;
import android.view.View;
import android.view.ViewConfiguration;
import android.view.ViewGroup;
import android.view.accessibility.AccessibilityNodeInfo;
import android.view.animation.DecelerateInterpolator;
import android.widget.LinearLayout;
import android.widget.TextView;

import com.android.systemui.Dependency;
import com.android.systemui.plugins.ActivityStarter;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.concurrent.Executor;

/**
 * The Shoal media dock (IchthysOS ShoalMediaDock.kt as plain Views): a 60 dp strip below the tiles with the active media
 * session (cover art, title, artist, previous / play-pause / next, the progress line along its bottom). It fades and
 * expands in when a session appears and out when the last one goes (ShoalMediaDock.kt:330-335); with
 * Settings.Secure ichthys_qs_media_dock_reserve it keeps its 60 dp while idle. Tapping it opens the full player over the
 * tiles (ShoalMediaPlayer: seek bar, output switcher, every session); a swipe sideways dismisses a session that is not
 * playing (it resists and springs back otherwise). The play disc shows a spinner while buffering. The secondary slots
 * follow the media pipeline's rule (ShoalMediaMath.slot): the system's skip, else the app's custom action with its
 * icon, else an empty kept slot when the app reserves it; ichthys_qs_media_dock_custom_action adds a fourth button with
 * the app's first custom action.
 *
 * Data: MediaSessionManager.getActiveSessionsForUser (SystemUI holds MEDIA_CONTENT_CONTROL), the active-sessions
 * listener and a MediaController.Callback on every active session, registered only while the panel listens (open)
 * and dropped on detach. Main thread only; every callback is guarded so nothing reaches SystemUI.
 */
final class ShoalMediaDock extends LinearLayout {
    // metrics (dp / sp), the reference ShoalMediaDock.kt's
    static final float HEIGHT = ShoalFit.DOCK;
    static final float RADIUS = 22f;
    private static final float CONTENT_PADDING = 8f;
    private static final float CONTENT_SPACING = 10f;
    static final float ART_SIZE = 44f;
    static final float ART_RADIUS = 14f;
    private static final float SIDE_BUTTON = 36f;
    private static final float PLAY_BUTTON = 40f;
    static final float GLYPH = 16f;
    static final float NOTE = 20f;
    private static final float ICON = 18f;
    static final float HAIRLINE = 1f;
    private static final float TITLE_SP = 14f;
    private static final float SUBTITLE_SP = 12f;
    static final float DISABLED_ALPHA = 0.4f;
    private static final float PROGRESS_HEIGHT = 2f, PROGRESS_INSET = 22f;
    /** expandVertically / shrinkVertically with the default spring settle in about this long. */
    static final long APPEAR_MS = 300L;
    static final String SETTING_RESERVE = "ichthys_qs_media_dock_reserve";
    static final String SETTING_CUSTOM = "ichthys_qs_media_dock_custom_action";
    /** MediaConstants.SESSION_EXTRAS_KEY_SLOT_RESERVATION_SKIP_TO_PREV / _NEXT. */
    static final String RESERVE_PREV = "android.media.playback.ALWAYS_RESERVE_SPACE_FOR.ACTION_SKIP_TO_PREVIOUS";
    static final String RESERVE_NEXT = "android.media.playback.ALWAYS_RESERVE_SPACE_FOR.ACTION_SKIP_TO_NEXT";

    static final int G_PREV = 0, G_NEXT = 1, G_PLAY = 2, G_PAUSE = 3, G_NOTE = 4, G_OUTPUT = 5;

    private final ShoalPanelView panel;
    private final Handler main = new Handler(Looper.getMainLooper());
    private final float density;
    private final int touchSlop;
    private final GradientDrawable ground = new GradientDrawable();
    private final ArtView art;
    private final TextView title, artist;
    private final LinearLayout texts;
    private final GlyphButton prev, playPause, next, extra;
    private final Paint progressPaint = new Paint(Paint.ANTI_ALIAS_FLAG);

    private MediaSessionManager msm;
    private boolean listening;
    /** Every active controller we hold a callback on (the shown one is among them). */
    private final ArrayList<MediaController> watched = new ArrayList<>();
    private MediaController shown;
    /**
     * Sessions swiped away; they come back once they play (the pipeline's dismissal lasts until the next play) and are
     * forgotten when the session ends. The value listens for that end while the panel listens, else null.
     */
    private final HashMap<MediaSession.Token, Ended> dismissed = new HashMap<>();
    private boolean reserve, customButton;
    private ShoalUser.Watch settings;

    // progress line
    private float progressFrom, progressTo = Float.NaN, progressShown = Float.NaN;
    private long duration;
    private long progressAt;
    private final Runnable ticker = this::tick;

    // appear / disappear
    private ValueAnimator appear;
    private boolean present;
    private float presenceAlpha = 1f;

    // swipe to dismiss
    private float downX, downY, offset;
    private boolean swiping;
    private VelocityTracker velocity;
    private ValueAnimator slide;

    // Foreground user ownership
    private MediaSessionManager.OnActiveSessionsChangedListener sessionsListener;
    private BroadcastReceiver userSwitch;
    private int mediaUser = -1;
    private UserHandle mediaOwner;
    private Runnable pendingRetry;

    private final MediaController.Callback controllerCallback = new MediaController.Callback() {
        @Override
        public void onPlaybackStateChanged(PlaybackState state) {
            guarded(ShoalMediaDock.this::pick);
        }

        @Override
        public void onMetadataChanged(MediaMetadata metadata) {
            guarded(ShoalMediaDock.this::pick);
        }

        @Override
        public void onSessionDestroyed() {
            guarded(ShoalMediaDock.this::refresh);
        }
    };

    /**
     * The end of a dismissed session. One that is only inactive for a while keeps its dismissal, so a missing entry in the
     * active list is not the end. A session that ended while the panel was closed answers at registration, once the
     * system has let go of it (MediaSessionRecord.ControllerStub.registerCallback).
     */
    private final class Ended extends MediaController.Callback {
        final MediaSession.Token token;
        final MediaController controller;

        Ended(MediaSession.Token token) {
            this.token = token;
            controller = new MediaController(getContext(), token);
            controller.registerCallback(this, main);
        }

        @Override
        public void onSessionDestroyed() {
            guarded(() -> forget(token));
        }

        void stop() {
            try {
                controller.unregisterCallback(this);
            } catch (Throwable t) {
                Log.w(ShoalQs.TAG, "media dock: unregister dismissed session", t);
            }
        }
    }

    private void followDismissed() {
        for (Map.Entry<MediaSession.Token, Ended> e : dismissed.entrySet()) {
            if (e.getValue() != null) continue;
            try {
                e.setValue(new Ended(e.getKey()));
            } catch (Throwable t) {
                Log.w(ShoalQs.TAG, "media dock: follow dismissed session", t);
            }
        }
    }

    private void unfollowDismissed() {
        for (Map.Entry<MediaSession.Token, Ended> e : dismissed.entrySet()) {
            if (e.getValue() != null) e.getValue().stop();
            e.setValue(null);
        }
    }

    private void forget(MediaSession.Token token) {
        Ended e = dismissed.remove(token);
        if (e != null) e.stop();
    }

    ShoalMediaDock(Context context, ShoalPanelView panel) {
        super(context);
        this.panel = panel;
        density = context.getResources().getDisplayMetrics().density;
        touchSlop = ViewConfiguration.get(context).getScaledTouchSlop();
        setOrientation(HORIZONTAL);
        setGravity(Gravity.CENTER_VERTICAL);
        int pad = px(CONTENT_PADDING);
        setPadding(pad, 0, pad - px(CONTENT_SPACING / 2), 0);
        ground.setShape(GradientDrawable.RECTANGLE);
        ground.setCornerRadius(px(RADIUS));
        setBackground(ground);
        GradientDrawable mask = new GradientDrawable();
        mask.setCornerRadius(px(RADIUS));
        mask.setColor(Color.WHITE);
        setForeground(new RippleDrawable(ColorStateList.valueOf(0x24FFFFFF), null, mask));
        setClipToOutline(true);
        setWillNotDraw(false);

        art = new ArtView(context, panel, density);
        addView(art, new LayoutParams(px(ART_SIZE), px(ART_SIZE)));

        texts = new LinearLayout(context);
        texts.setOrientation(VERTICAL);
        texts.setGravity(Gravity.CENTER_VERTICAL);
        title = text(context, TITLE_SP, true);
        artist = text(context, SUBTITLE_SP, false);
        texts.addView(title);
        texts.addView(artist);
        LayoutParams tlp = new LayoutParams(0, LayoutParams.WRAP_CONTENT, 1f);
        tlp.leftMargin = px(CONTENT_SPACING);
        tlp.rightMargin = px(CONTENT_SPACING) - px(CONTENT_SPACING / 2);
        addView(texts, tlp);

        // each circle in a view as tall as the dock that reaches halfway to the next circle: a full touch target
        prev = new GlyphButton(context, panel, density, G_PREV, false);
        playPause = new GlyphButton(context, panel, density, G_PLAY, true);
        next = new GlyphButton(context, panel, density, G_NEXT, false);
        extra = new GlyphButton(context, panel, density, G_NOTE, false);
        for (GlyphButton b : new GlyphButton[] {prev, playPause, next, extra}) {
            b.setCircle(px(b == playPause ? PLAY_BUTTON : SIDE_BUTTON));
            addView(b, new LayoutParams(b.circle + 2 * px(CONTENT_SPACING / 2), LayoutParams.MATCH_PARENT));
        }
        extra.setVisibility(GONE);
        // transport controls keep their order in right-to-left locales, as on the media card
        setLayoutDirection(LAYOUT_DIRECTION_LTR);

        prev.setOnClickListener(v -> guarded(() -> slot(prev)));
        playPause.setOnClickListener(v -> guarded(() -> transport(G_PLAY)));
        next.setOnClickListener(v -> guarded(() -> slot(next)));
        extra.setOnClickListener(v -> guarded(() -> slot(extra)));
        setOnClickListener(v -> guarded(this::openPlayer));
        prev.setContentDescription(string("controls_media_button_prev", "Previous track"));
        next.setContentDescription(string("controls_media_button_next", "Next track"));

        setVisibility(GONE);
        sizeLines();
        restyle();
    }

    private TextView text(Context context, float sp, boolean bold) {
        TextView t = new TextView(context);
        t.setSingleLine(true);
        t.setEllipsize(TextUtils.TruncateAt.END);
        t.setIncludeFontPadding(false);
        t.setTextSize(TypedValue.COMPLEX_UNIT_SP, sp);
        // ShoalMediaDock.kt:451-517: the Shoal text face (SemiBold title)
        t.setTypeface(ShoalTheme.text(bold ? 600 : 400));
        t.setTextDirection(TEXT_DIRECTION_LOCALE);
        t.setTextAlignment(TEXT_ALIGNMENT_VIEW_START);
        return t;
    }

    /** The cover keeps the inset it has at the normal height, so the round corner of a lower dock never cuts it. */
    private void sizeArt(int h) {
        int side = Math.max(0, Math.min(px(ART_SIZE), h - (px(HEIGHT) - px(ART_SIZE))));
        ViewGroup.LayoutParams a = art.getLayoutParams();
        if (a != null && a.height != side) {
            a.width = a.height = side;
            art.radiusDp = ART_RADIUS * side / px(ART_SIZE);
            art.setLayoutParams(a);
        }
    }

    private int px(float dp) {
        return Math.round(dp * density);
    }

    private String string(String name, String fallback) {
        try {
            Context c = getContext();
            int id = c.getResources().getIdentifier(name, "string", c.getPackageName());
            if (id != 0) return c.getString(id);
        } catch (Throwable ignored) {
        }
        return fallback;
    }

    static void guarded(Runnable r) {
        try {
            r.run();
        } catch (Throwable t) {
            Log.e(ShoalQs.TAG, "media dock callback failed", t);
        }
    }

    MediaController shownController() {
        return ownsMedia() ? shown : null;
    }

    List<MediaController> sessions() {
        ArrayList<MediaController> out = new ArrayList<>();
        if (!ownsMedia()) return out;
        if (shown != null) out.add(shown);
        for (MediaController c : watched) {
            if (c != shown && titleOf(c) != null && stateOf(c) != PlaybackState.STATE_NONE) out.add(c);
        }
        if (!ownsMedia()) out.clear();
        return out;
    }

    // Pages can keep an earlier controller object for the same live session.
    UserHandle ownerFor(MediaController controller) {
        if (controller == null || !ownsMedia()) return null;
        try {
            Object token = controller.getSessionToken();
            for (MediaController live : watched) {
                if (controller == live || (token != null && token.equals(live.getSessionToken()))) {
                    return mediaOwner;
                }
            }
        } catch (Throwable ignored) {
        }
        return null;
    }

    // --- look ------------------------------------------------------------------------------------------------------

    /** ShoalMediaDock.kt:764-819 DockColors (ShoalTheme dock*). */
    void restyle() {
        ShoalTheme t = panel.theme;
        ground.setColor(t.dockSurface);
        ground.setStroke(Math.max(1, px(HAIRLINE)), t.dockHairline);
        title.setTextColor(t.dockText);
        artist.setTextColor(t.dockMuted);
        art.invalidate();
        prev.restyle();
        playPause.restyle();
        next.restyle();
        extra.restyle();
        invalidate();
    }

    /** ViewGroup dispatches to the panel first, so its colours are already reloaded here. */
    @Override
    protected void onConfigurationChanged(Configuration newConfig) {
        super.onConfigurationChanged(newConfig);
        guarded(() -> {             // the text size may have changed; the panel chooses its fit again after this
            sizeLines();
            setFull(full);
        });
        guarded(this::restyle);
    }

    /** ShoalMediaDock.kt:433-448: 2 dp along the bottom, just inside the hairline, 22 dp in from the ends. */
    @Override
    public void onDrawForeground(Canvas canvas) {
        super.onDrawForeground(canvas);
        float p = progressShown;
        if (p != p) return;
        float inset = px(PROGRESS_INSET), h = px(PROGRESS_HEIGHT);
        float top = getHeight() - px(HAIRLINE) - h;
        float w = Math.max(getWidth() - 2f * inset, 0f);
        progressPaint.setColor(panel.theme.dockHairline);
        canvas.drawRect(inset, top, inset + w, top + h, progressPaint);
        progressPaint.setColor(panel.theme.dockAccentMark);
        canvas.drawRect(inset, top, inset + w * p, top + h, progressPaint);
    }

    // --- settings --------------------------------------------------------------------------------------------------

    private void readSettings() {
        try {
            reserve = ShoalUser.secureInt(getContext(), SETTING_RESERVE, 0) != 0;
            customButton = ShoalUser.secureInt(getContext(), SETTING_CUSTOM, 0) != 0;
        } catch (Throwable t) {
            Log.w(ShoalQs.TAG, "media dock: settings", t);
        }
        panel.onMain(panel::syncFit);
    }

    // --- sessions --------------------------------------------------------------------------------------------------

    /** From ShoalPanelView.setListening: true while Quick Settings is open. */
    void setListening(boolean on) {
        if (listening == on) return;
        listening = on;
        if (on) {
            // the panel builds the dock before its first loadColors(); by the first listen the palette is there
            guarded(this::restyle);
            try {
                if (settings == null) {
                    settings = new ShoalUser.Watch(getContext(), main, () -> guarded(() -> {
                        if (!listening) return;     // kept while closed; the next open reads again
                        readSettings();
                        pick();
                    }), new String[]{SETTING_RESERVE, SETTING_CUSTOM}, ShoalUser.NONE);
                }
                settings.bind();
            } catch (Throwable t) {
                Log.w(ShoalQs.TAG, "media dock: settings observer", t);
            }
            // Read after both registrations so a change during setup is included.
            readSettings();
            try {
                if (msm == null) msm = getContext().getSystemService(MediaSessionManager.class);
                if (msm == null) {
                    Log.w(ShoalQs.TAG, "media dock: no MediaSessionManager");
                    return;
                }
                if (userSwitch == null) {
                    BroadcastReceiver receiver = new BroadcastReceiver() {
                        @Override public void onReceive(Context context, Intent intent) {
                            if (!listening || this != userSwitch) return;
                            guarded(() -> {
                                if (settings != null && settings.bind()) readSettings();
                            });
                            guarded(ShoalMediaDock.this::refresh);
                        }
                    };
                    getContext().registerReceiver(receiver, new IntentFilter("android.intent.action.USER_SWITCHED"),
                            Context.RECEIVER_NOT_EXPORTED);
                    userSwitch = receiver;
                }
            } catch (Throwable t) {
                Log.w(ShoalQs.TAG, "media dock: cannot monitor user", t);
                clearMedia();
                return;
            }
            refresh();
        } else {
            cancelRetry();
            stopSessions();
            clearMedia();
        }
    }

    /** The panel is gone: what a close keeps for the next open ends here. */
    void release() {
        setListening(false);
        try {
            if (userSwitch != null) getContext().unregisterReceiver(userSwitch);
        } catch (Throwable t) {
            Log.w(ShoalQs.TAG, "media dock: remove user receiver", t);
        }
        userSwitch = null;
        if (settings != null) settings.close();
    }

    // No onDetachedFromWindow: the panel owns listening and ends it in release(), once its children are detached. Ended from
    // here it chose a new arrangement and moved the slider while the column was still walking its children (SystemUI crash).

    // The Method of a boot class never changes, so it is looked up once; the user is asked on every call.
    private static java.lang.reflect.Method currentUserMethod;

    private static int foregroundUser() {
        try {
            java.lang.reflect.Method m = currentUserMethod;
            if (m == null) currentUserMethod = m = ActivityManager.class.getMethod("getCurrentUser");
            return (Integer) m.invoke(null);
        } catch (Throwable t) {
            Log.w(ShoalQs.TAG, "media dock: unknown foreground user", t);
            return -1;
        }
    }

    private boolean ownsMedia() {
        return listening && mediaUser >= 0 && mediaUser == foregroundUser();
    }

    private void cancelRetry() {
        if (pendingRetry != null) main.removeCallbacks(pendingRetry);
        pendingRetry = null;
    }

    private void stopSessions() {
        mediaOwner = null;
        MediaSessionManager.OnActiveSessionsChangedListener old = sessionsListener;
        sessionsListener = null;
        try {
            if (old != null) msm.removeOnActiveSessionsChangedListener(old);
        } catch (Throwable t) {
            Log.w(ShoalQs.TAG, "media dock: remove sessions listener", t);
        }
    }

    // Do not fade the outgoing user's content over the incoming panel.
    private void clearMedia() {
        shown = null;
        unwatchAll();
        unfollowDismissed();
        main.removeCallbacks(ticker);
        if (slide != null) cancelSlide();
        if (appear != null) appear.cancel();
        offset = 0f;
        swiping = false;
        setTranslationX(0f);
        present = false;
        panel.onMain(panel::syncFit);
        setGrown(1f);
        setVisibility(reserve ? INVISIBLE : GONE);
        art.setBitmap(null);
        title.setText(null);
        artist.setText(null);
        setContentDescription(null);
        for (GlyphButton button : new GlyphButton[]{prev, next, extra}) {
            button.custom = null;
            button.icon = null;
            button.setContentDescription(null);
        }
        // Never remove a child during pre-draw. Keep the normal exit, but hide even an
        // already-closing player immediately if the incoming user has the panel open.
        if (listening && panel.player != null) panel.player.setVisibility(GONE);
        ShoalMediaPlayer.close(panel);
    }

    // The public query and listener both default to the process user, even with a guest context.
    private void refresh() {
        refresh(true);
    }

    @SuppressWarnings("unchecked")
    private void refresh(boolean allowRetry) {
        cancelRetry();
        if (!listening || msm == null || userSwitch == null) return;
        int user = foregroundUser();
        if (user < 0 || user != mediaUser) {
            stopSessions();
            clearMedia();
            dismissed.clear();
            mediaUser = user;
            if (user < 0) {
                // A failed ActivityManager lookup leaves no session listener to wake us.
                // Retry once while open. A newer refresh or detach cancels this attempt.
                if (allowRetry) {
                    pendingRetry = new Runnable() {
                        @Override public void run() {
                            if (pendingRetry == this) guarded(() -> refresh(false));
                        }
                    };
                    main.postDelayed(pendingRetry, 500);
                }
                return;
            }
        }
        try {
            UserHandle handle = (UserHandle) UserHandle.class.getMethod("of", int.class).invoke(null, user);
            mediaOwner = handle;
            if (sessionsListener == null) {
                MediaSessionManager.OnActiveSessionsChangedListener listener =
                        new MediaSessionManager.OnActiveSessionsChangedListener() {
                    @Override public void onActiveSessionsChanged(List<MediaController> controllers) {
                        if (this != sessionsListener || !listening) return;
                        // A queued snapshot can already be stale. Requery for the current foreground user.
                        guarded(ShoalMediaDock.this::refresh);
                    }
                };
                MediaSessionManager.class.getMethod("addOnActiveSessionsChangedListener", ComponentName.class,
                        UserHandle.class, Executor.class, MediaSessionManager.OnActiveSessionsChangedListener.class)
                        .invoke(msm, null, handle, (Executor) main::post, listener);
                sessionsListener = listener;
            }
            List<MediaController> list = (List<MediaController>) MediaSessionManager.class
                    .getMethod("getActiveSessionsForUser", ComponentName.class, UserHandle.class)
                    .invoke(msm, null, handle);
            watch(list);
        } catch (Throwable t) {
            Log.w(ShoalQs.TAG, "media dock: user sessions", t);
            clearMedia();
        }
    }

    private void watch(List<MediaController> controllers) {
        if (!listening) return;
        unwatchAll();
        if (controllers != null) {
            for (int i = 0; i < controllers.size(); i++) {
                MediaController c = controllers.get(i);
                if (c == null) continue;
                try {
                    c.registerCallback(controllerCallback, main);
                    watched.add(c);
                } catch (Throwable t) {
                    Log.w(ShoalQs.TAG, "media dock: registerCallback", t);
                }
            }
        }
        followDismissed();
        pick();
    }

    private void unwatchAll() {
        for (int i = 0; i < watched.size(); i++) {
            try {
                watched.get(i).unregisterCallback(controllerCallback);
            } catch (Throwable t) {
                Log.w(ShoalQs.TAG, "media dock: unregisterCallback", t);
            }
        }
        watched.clear();
    }

    static int stateOf(MediaController c) {
        try {
            PlaybackState s = c.getPlaybackState();
            return s != null ? s.getState() : PlaybackState.STATE_NONE;
        } catch (Throwable t) {
            return PlaybackState.STATE_NONE;
        }
    }

    static boolean isPlaying(int s) {
        return s == PlaybackState.STATE_PLAYING || s == PlaybackState.STATE_BUFFERING
                || s == PlaybackState.STATE_CONNECTING || s == PlaybackState.STATE_FAST_FORWARDING
                || s == PlaybackState.STATE_REWINDING || s == PlaybackState.STATE_SKIPPING_TO_NEXT
                || s == PlaybackState.STATE_SKIPPING_TO_PREVIOUS || s == PlaybackState.STATE_SKIPPING_TO_QUEUE_ITEM;
    }

    static boolean isBuffering(int s) {
        return s == PlaybackState.STATE_BUFFERING || s == PlaybackState.STATE_CONNECTING;
    }

    static CharSequence titleOf(MediaController c) {
        try {
            return titleOf(c.getMetadata());
        } catch (Throwable t) {
            return null;
        }
    }

    static CharSequence titleOf(MediaMetadata m) {
        try {
            if (m == null) return null;
            CharSequence t = m.getText(MediaMetadata.METADATA_KEY_TITLE);
            if (TextUtils.isEmpty(t)) t = m.getText(MediaMetadata.METADATA_KEY_DISPLAY_TITLE);
            return TextUtils.isEmpty(t) ? null : t;
        } catch (Throwable t) {
            return null;
        }
    }

    private boolean isDismissed(MediaController c) {
        try {
            MediaSession.Token tok = c.getSessionToken();
            if (!dismissed.containsKey(tok)) return false;
            if (isPlaying(stateOf(c))) {
                forget(tok);      // it plays again: back in the dock
                return false;
            }
            return true;
        } catch (Throwable t) {
            return false;
        }
    }

    /** The first playing session, else the first paused one with a title (the list is in the system's priority). */
    private void pick() {
        if (!listening) return;
        if (!ownsMedia()) {
            clearMedia();
            return;
        }
        MediaController best = null;
        for (int i = 0; i < watched.size() && best == null; i++) {
            MediaController c = watched.get(i);
            if (isPlaying(stateOf(c)) && titleOf(c) != null && !isDismissed(c)) best = c;
        }
        for (int i = 0; i < watched.size() && best == null; i++) {
            MediaController c = watched.get(i);
            if (stateOf(c) == PlaybackState.STATE_PAUSED && titleOf(c) != null && !isDismissed(c)) best = c;
        }
        if (!ownsMedia()) {
            clearMedia();
            return;
        }
        shown = best;
        bind(best);
        ShoalMediaPlayer.sessionsChanged(panel);
    }

    private void bind(MediaController c) {
        if (c == null) {
            setContentDescription(null);
            show(false);
            if (appear == null) art.setBitmap(null);  // no outgoing animation needs the cover
            progressShown = progressTo = Float.NaN;
            main.removeCallbacks(ticker);
            return;
        }
        MediaMetadata m = null;
        try {
            m = c.getMetadata();
        } catch (Throwable ignored) {
        }
        CharSequence t = titleOf(m);
        CharSequence a = subtitleOf(getContext(), c, m);
        Bitmap b = artOf(m);
        int state = stateOf(c);
        PlaybackState ps = null;
        try {
            ps = c.getPlaybackState();
        } catch (Throwable ignored) {
        }
        long actions = ps != null ? ps.getActions() : 0;
        boolean playing = isPlaying(state);
        Slots s = Slots.of(getContext(), c, ps, customButton);
        // Every MediaController.getMetadata() is a binder call that hands over the cover too. The ticker only needs the
        // duration, and a new one arrives through onMetadataChanged, which binds again.
        duration = durationOf(m);
        float progress = progressOf(ps, duration);
        // Binder reads can straddle USER_SWITCHED, before its receiver runs here.
        if (!ownsMedia()) {
            clearMedia();
            return;
        }
        title.setText(t);
        artist.setText(a != null ? a : "");
        artist.setVisibility(TextUtils.isEmpty(a) ? GONE : VISIBLE);
        art.setBitmap(b != null && !b.isRecycled() ? b : null);

        playPause.setGlyph(playing ? G_PAUSE : G_PLAY);
        playPause.setBuffering(isBuffering(state));
        playPause.setContentDescription(playing ? string("controls_media_button_pause", "Pause")
                : string("controls_media_button_play", "Play"));
        // apps that report no actions at all still get the buttons (the transport call is harmless)
        boolean any = actions != 0;
        playPause.setUsable(!any || (actions & (playing ? PlaybackState.ACTION_PAUSE | PlaybackState.ACTION_PLAY_PAUSE
                : PlaybackState.ACTION_PLAY | PlaybackState.ACTION_PLAY_PAUSE)) != 0);
        s.apply(prev, G_PREV, 0, string("controls_media_button_prev", "Previous track"));
        s.apply(next, G_NEXT, 1, string("controls_media_button_next", "Next track"));
        if (customButton && s.extra != null) {
            s.applyCustom(extra, s.extra);
            extra.setVisibility(VISIBLE);
        } else {
            extra.setVisibility(GONE);
        }
        setContentDescription(TextUtils.isEmpty(a) ? t : t + ", " + a);
        // progress line (ShoalMediaDock.kt:366-375): glides to each new report over 500 ms
        updateProgress(progress);
        show(true);
    }

    static CharSequence subtitleOf(Context ctx, MediaController c, MediaMetadata m) {
        CharSequence a = null;
        if (m != null) {
            a = m.getText(MediaMetadata.METADATA_KEY_ARTIST);
            if (TextUtils.isEmpty(a)) a = m.getText(MediaMetadata.METADATA_KEY_ALBUM_ARTIST);
            if (TextUtils.isEmpty(a)) a = m.getText(MediaMetadata.METADATA_KEY_DISPLAY_SUBTITLE);
        }
        if (TextUtils.isEmpty(a)) a = appLabel(ctx, c.getPackageName());
        return a;
    }

    static Bitmap artOf(MediaMetadata m) {
        if (m == null) return null;
        Bitmap b = m.getBitmap(MediaMetadata.METADATA_KEY_ART);
        if (b == null) b = m.getBitmap(MediaMetadata.METADATA_KEY_ALBUM_ART);
        if (b == null) b = m.getBitmap(MediaMetadata.METADATA_KEY_DISPLAY_ICON);
        return b;
    }

    static CharSequence appLabel(Context ctx, String pkg) {
        if (pkg == null) return null;
        try {
            PackageManager pm = ctx.getPackageManager();
            ApplicationInfo ai = pm.getApplicationInfo(pkg, 0);
            return pm.getApplicationLabel(ai);
        } catch (Throwable t) {
            return null;
        }
    }

    private static long durationOf(MediaMetadata m) {
        try {
            return m != null ? m.getLong(MediaMetadata.METADATA_KEY_DURATION) : 0;
        } catch (Throwable t) {
            return 0;
        }
    }

    /** The position fraction now (NaN: no duration). */
    private static float progressOf(PlaybackState ps, long dur) {
        try {
            if (ps == null || dur <= 0) return Float.NaN;
            long pos = ShoalMediaMath.position(ps.getPosition(), ps.getLastPositionUpdateTime(),
                    ps.getPlaybackSpeed(), ps.getState() == PlaybackState.STATE_PLAYING, SystemClock.elapsedRealtime(), dur);
            return ShoalMediaMath.fraction(pos, dur);
        } catch (Throwable t) {
            return Float.NaN;
        }
    }

    private void updateProgress(float target) {
        long now = SystemClock.uptimeMillis();
        if (target != target) {
            progressShown = progressTo = Float.NaN;
        } else if (progressTo != progressTo || progressShown != progressShown) {
            progressShown = progressFrom = progressTo = target;
            progressAt = now;
        } else {
            progressFrom = progressShown;
            progressTo = target;
            progressAt = now;
        }
        main.removeCallbacks(ticker);
        if (target == target) main.postDelayed(ticker, 50);
        invalidate();
    }

    private void tick() {
        MediaController c = shown;
        if (c == null || !listening) return;
        if (!ownsMedia()) {
            clearMedia();
            return;
        }
        long now = SystemClock.uptimeMillis();
        PlaybackState ps = null;
        boolean playing;
        try {
            ps = c.getPlaybackState();
            playing = ps != null && ps.getState() == PlaybackState.STATE_PLAYING;
        } catch (Throwable t) {
            playing = false;
        }
        float target = playing ? progressOf(ps, duration) : progressTo;
        if (!ownsMedia()) {
            clearMedia();
            return;
        }
        progressTo = target;
        if (progressTo == progressTo) {
            progressShown = ShoalMediaMath.glide(progressFrom, progressTo, now - progressAt);
            if (now - progressAt >= ShoalMediaMath.GLIDE_MS) progressFrom = progressShown;
            invalidate();
        }
        if (playing || now - progressAt < ShoalMediaMath.GLIDE_MS) main.postDelayed(ticker, playing ? 250 : 50);
    }

    // --- appear / disappear (fadeIn + expandVertically / fadeOut + shrinkVertically) --------------------------------

    private void show(boolean on) {
        if (on == present && (appear == null || !reserve)) {
            // Metadata and state callbacks rebind controls even mid-fade. Keep the original deadline.
            if (on) {
                applyDockAlpha();
            } else if (appear == null) {
                int hidden = reserve ? INVISIBLE : GONE;
                if (getVisibility() != hidden) setVisibility(hidden);
            }
            return;
        }
        present = on;
        if (appear != null) appear.cancel();
        panel.onMain(panel::syncFit);
        if (reserve || !isAttachedToWindow() || !isLaidOutOnce() || !panel.onScreen()) {
            // reserve: the place stays; no space animation (nothing below moves). Closed panel: in place before it shows
            setGrown(1f);
            setDockAlpha(1f);
            setVisibility(on ? VISIBLE : reserve ? INVISIBLE : GONE);
            if (!on) art.setBitmap(null);       // as at the end of the fade: a hidden dock holds no cover
            return;
        }
        if (on) {
            setGrown(0f);
            setVisibility(VISIBLE);
        }
        float fromG = on ? 0f : grown, toG = on ? 1f : 0f;
        float fromA = on ? 0f : presenceAlpha, toA = on ? 1f : 0f;
        appear = ValueAnimator.ofFloat(0f, 1f);
        appear.setDuration(APPEAR_MS);
        appear.setInterpolator(new DecelerateInterpolator(1.5f));
        appear.addUpdateListener(an -> guarded(() -> {
            float f = (Float) an.getAnimatedValue();
            setGrown(fromG + (toG - fromG) * f);
            setDockAlpha(fromA + (toA - fromA) * f);
        }));
        appear.addListener(new android.animation.AnimatorListenerAdapter() {
            @Override
            public void onAnimationEnd(android.animation.Animator a) {
                guarded(() -> {
                    if (appear != a) return;
                    appear = null;
                    setGrown(1f);
                    setDockAlpha(1f);
                    if (!present) {
                        setVisibility(GONE);
                        art.setBitmap(null);
                    }
                });
            }
        });
        appear.start();
    }

    /**
     * What title and artist need to stay above the progress line in a row of their own, whatever form the dock has now.
     * Never more than the normal height: a text size that does not fit that is shown as it always was.
     */
    int textHeight() {
        return Math.min(px(HEIGHT), fullLines + px(PROGRESS_HEIGHT) + px(HAIRLINE));
    }

    /** The height it has when all there (ShoalFit through the panel), and how much of it is out (0..1). */
    private int full;
    private float grown = 1f;

    /** Its height when all there: in a row of its own the fit's, but never less than its text needs. */
    private int standing() {
        return beside ? besideHeight() : inRow ? px(ROW_BUTTON) : Math.max(full > 0 ? full : px(HEIGHT), textHeight());
    }

    void setFull(int px) {
        full = px;
        if (beside) {
            texts.setPadding(0, 0, 0, 0);
            setGrown(grown);
            return;
        }
        // a lower dock centres the lines in what is left above the progress line
        texts.setPadding(0, 0, 0, standing() < px(HEIGHT) ? px(PROGRESS_HEIGHT) + px(HAIRLINE) : 0);
        setGrown(grown);
    }

    /** The only writer of the dock's height. */
    private void setGrown(float g) {
        grown = g;
        ViewGroup.LayoutParams lp = getLayoutParams();
        int h = Math.round(standing() * g);
        sizeArt(beside ? px(HEIGHT) : h);
        if (lp == null || lp.height == h) return;
        lp.height = h;
        setLayoutParams(lp);
    }

    /** It has, or is about to have, its place in the panel. */
    boolean takesRoom() {
        return present || reserve;
    }

    private boolean isLaidOutOnce() {
        return isLaidOut() || getHeight() > 0;
    }

    /** The dock's own fade, on top of the panel's (which sets the view alpha): applied to the content children. */
    private void setDockAlpha(float a) {
        presenceAlpha = a;
        applyDockAlpha();
    }

    private void applyDockAlpha() {
        float a = presenceAlpha * ShoalMediaMath.dragAlpha(offset, getWidth());
        for (int i = 0; i < getChildCount(); i++) {
            View child = getChildAt(i);
            child.setAlpha(child instanceof GlyphButton && !child.isEnabled() ? a * DISABLED_ALPHA : a);
        }
        ground.setAlpha(Math.round(255 * a));
        invalidate();
    }

    // --- swipe to dismiss (ShoalMediaDock.kt:377-425) ---------------------------------------------------------------

    private boolean dismissable() {
        MediaController c = shown;
        return c != null && !isPlaying(stateOf(c));
    }

    @Override
    public boolean onInterceptTouchEvent(MotionEvent e) {
        try {
            return swipe(e, true);
        } catch (Throwable t) {
            return false;
        }
    }

    @Override
    public boolean onTouchEvent(MotionEvent e) {
        boolean handled = false;
        try {
            handled = swipe(e, false);
        } catch (Throwable t) {
            Log.w(ShoalQs.TAG, "media dock: swipe", t);
        }
        return handled || super.onTouchEvent(e);
    }

    private boolean swipe(MotionEvent e, boolean intercept) {
        switch (e.getActionMasked()) {
            case MotionEvent.ACTION_DOWN:
                downX = e.getX();
                downY = e.getY();
                swiping = false;
                if (velocity != null) velocity.recycle();
                velocity = VelocityTracker.obtain();
                velocity.addMovement(e);
                if (slide != null) {
                    // A tap on a child may never reach our ACTION_UP. Restore the strip now.
                    cancelSlide();
                    offset = 0f;
                    setTranslationX(0f);
                    applyDockAlpha();
                }
                return false;
            case MotionEvent.ACTION_MOVE:
                if (velocity != null) velocity.addMovement(e);
                float dx = e.getX() - downX, dy = e.getY() - downY;
                if (!swiping && Math.abs(dx) > touchSlop && Math.abs(dx) > Math.abs(dy) * 1.2f) {
                    swiping = true;
                    getParent().requestDisallowInterceptTouchEvent(true);
                    downX = e.getX();
                    // the press ripple must not stay on
                    setPressed(false);
                    return true;
                }
                if (swiping) {
                    offset = ShoalMediaMath.follow(e.getX() - downX, dismissable());
                    setTranslationX(offset);
                    applyDockAlpha();
                    return true;
                }
                return false;
            case MotionEvent.ACTION_UP:
            case MotionEvent.ACTION_CANCEL:
                if (!swiping) return false;
                swiping = false;
                float v = 0f;
                if (velocity != null) {
                    velocity.addMovement(e);
                    velocity.computeCurrentVelocity(1000);
                    v = velocity.getXVelocity();
                    velocity.recycle();
                    velocity = null;
                }
                boolean gone = e.getActionMasked() == MotionEvent.ACTION_UP && dismissable()
                        && ShoalMediaMath.dismisses(offset, v, getWidth(), density);
                settle(gone);
                return true;
            default:
                return swiping;
        }
    }

    private void cancelSlide() {
        ValueAnimator interrupted = slide;
        slide = null; // cancel also calls onAnimationEnd
        interrupted.cancel();
    }

    private void settle(boolean dismiss) {
        // Accessibility can request another dismissal without a touch down.
        if (slide != null) cancelSlide();
        MediaController target = shown;
        float from = offset;
        float to = dismiss ? Math.signum(from) * getWidth() : 0f;
        slide = ValueAnimator.ofFloat(from, to);
        slide.setDuration(dismiss ? ShoalMediaMath.SLIDE_OUT_MS : 350L);
        slide.setInterpolator(new DecelerateInterpolator(dismiss ? 1f : 2f));
        slide.addUpdateListener(a -> guarded(() -> {
            offset = (Float) a.getAnimatedValue();
            setTranslationX(offset);
            applyDockAlpha();
        }));
        slide.addListener(new android.animation.AnimatorListenerAdapter() {
            @Override
            public void onAnimationEnd(android.animation.Animator a) {
                guarded(() -> {
                    if (slide != a) return;
                    slide = null;
                    if (!dismiss) return;
                    offset = 0f;
                    setTranslationX(0f);
                    applyDockAlpha();
                    if (target == null || shown == null || !dismissable()) return;
                    try {
                        if (!java.util.Objects.equals(target.getSessionToken(), shown.getSessionToken())) return;
                        dismissed.putIfAbsent(target.getSessionToken(), null);
                        followDismissed();
                    } catch (Throwable ignored) {
                        return;
                    }
                    present = false;        // the next session (or nothing) takes the place without the slide
                    pick();
                });
            }
        });
        slide.start();
    }

    // --- actions ---------------------------------------------------------------------------------------------------

    void transport(int which) {
        if (!ownsMedia()) return;
        MediaController c = shown;
        if (c == null) return;
        MediaController.TransportControls tc = c.getTransportControls();
        if (which == G_PREV) {
            tc.skipToPrevious();
        } else if (which == G_NEXT) {
            tc.skipToNext();
        } else {
            boolean playing = isPlaying(stateOf(c));
            if (!ownsMedia()) return;
            if (playing) tc.pause();
            else tc.play();
        }
    }

    private void slot(GlyphButton b) {
        if (!ownsMedia()) return;
        MediaController c = shown;
        if (c == null) return;
        if (b.custom != null) {
            c.getTransportControls().sendCustomAction(b.custom, null);
        } else if (b == prev) {
            transport(G_PREV);
        } else if (b == next) {
            transport(G_NEXT);
        }
    }

    /** The full player over the tiles (ShoalMediaDock.kt:247-284, :709-761). */
    private void openPlayer() {
        if (shown == null || !ownsMedia()) return;
        if (!ShoalMediaPlayer.open(panel, this)) openApp(getContext(), shown, ownerFor(shown));
    }

    @Override
    public void onInitializeAccessibilityNodeInfo(AccessibilityNodeInfo info) {
        super.onInitializeAccessibilityNodeInfo(info);
        // ShoalMediaDock.kt:429-432: onClickLabel ichthys_qs_media_dock_open
        info.addAction(new AccessibilityNodeInfo.AccessibilityAction(AccessibilityNodeInfo.ACTION_CLICK,
                ShoalPanelLabels.text("Open player")));
        if (dismissable()) {
            info.addAction(new AccessibilityNodeInfo.AccessibilityAction(AccessibilityNodeInfo.ACTION_DISMISS,
                    string("accessibility_dismiss_media", "Dismiss")));
        }
    }

    @Override
    public boolean performAccessibilityAction(int action, Bundle args) {
        if (action == AccessibilityNodeInfo.ACTION_DISMISS && dismissable()) {
            guarded(() -> settle(true));
            return true;
        }
        return super.performAccessibilityAction(action, args);
    }

    private static boolean foreground(UserHandle owner) {
        int user = foregroundUser();
        if (owner == null || user < 0) return false;
        try {
            return owner.equals(UserHandle.class.getMethod("of", int.class).invoke(null, user));
        } catch (Throwable ignored) {
            return false;
        }
    }

    /**
     * The session's activity through SystemUI's ActivityStarter, as Samsung's Quick Settings media page does it
     * (dismisses the keyguard first, collapses the shade); else a plain send; with no session activity, the app's
     * launcher intent.
     */
    static void openApp(Context ctx, MediaController c, UserHandle owner) {
        if (c == null || !foreground(owner)) return;
        PendingIntent pi = null;
        try {
            pi = c.getSessionActivity();
        } catch (Throwable t) {
            Log.w(ShoalQs.TAG, "media dock: getSessionActivity", t);
        }
        ActivityStarter starter = null;
        try {
            Dependency d = Dependency.sDependency;
            Object o = d != null ? d.getDependencyInner(ActivityStarter.class) : null;
            if (o instanceof ActivityStarter) starter = (ActivityStarter) o;
        } catch (Throwable t) {
            Log.w(ShoalQs.TAG, "media dock: no ActivityStarter", t);
        }
        if (!foreground(owner)) return;
        if (pi != null) {
            if (starter != null) {
                try {
                    starter.postStartActivityDismissingKeyguard(pi, true);
                    return;
                } catch (Throwable t) {
                    Log.w(ShoalQs.TAG, "media dock: ActivityStarter launch", t);
                }
            }
            try {
                ActivityOptions o = ActivityOptions.makeBasic();
                o.setPendingIntentBackgroundActivityStartMode(ActivityOptions.MODE_BACKGROUND_ACTIVITY_START_ALLOWED);
                if (!foreground(owner)) return;
                pi.send(ctx, 0, null, null, null, null, o.toBundle());
            } catch (Throwable t) {
                Log.w(ShoalQs.TAG, "media dock: session activity send", t);
            }
            return;
        }
        try {
            Context scoped = (Context) Context.class.getMethod("createContextAsUser", UserHandle.class, int.class)
                    .invoke(ctx, owner, 0);
            Intent i = scoped.getPackageManager().getLaunchIntentForPackage(c.getPackageName());
            if (i == null || !foreground(owner)) return;
            i.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
            if (starter != null) starter.postStartActivityDismissingKeyguard(i, 0);
            else scoped.startActivity(i);
        } catch (Throwable t) {
            Log.w(ShoalQs.TAG, "media dock: launcher intent", t);
        }
    }

    // --- slots -----------------------------------------------------------------------------------------------------

    /** What goes in the previous / next slots and the optional fourth button (ShoalMediaMath.slot). */
    static final class Slots {
        final long actions;
        final List<PlaybackState.CustomAction> customs;
        final boolean reservePrev, reserveNext;
        final Context appContext;
        PlaybackState.CustomAction extra;
        private int nextCustom;

        private Slots(Context ctx, MediaController c, PlaybackState ps) {
            actions = ps != null ? ps.getActions() : 0;
            List<PlaybackState.CustomAction> cs = null;
            try {
                cs = ps != null ? ps.getCustomActions() : null;
            } catch (Throwable ignored) {
            }
            customs = cs != null ? cs : new ArrayList<>();
            Bundle extras = null;
            try {
                extras = c.getExtras();
            } catch (Throwable ignored) {
            }
            reservePrev = extras != null && extras.getBoolean(RESERVE_PREV, false);
            reserveNext = extras != null && extras.getBoolean(RESERVE_NEXT, false);
            Context ac = null;
            try {
                ac = ctx.createPackageContext(c.getPackageName(), 0);
            } catch (Throwable ignored) {
            }
            appContext = ac;
        }

        static Slots of(Context ctx, MediaController c, PlaybackState ps, boolean wantExtra) {
            Slots s = new Slots(ctx, c, ps);
            boolean any = s.actions != 0;
            boolean prevSkip = !any || (s.actions & PlaybackState.ACTION_SKIP_TO_PREVIOUS) != 0;
            boolean nextSkip = !any || (s.actions & PlaybackState.ACTION_SKIP_TO_NEXT) != 0;
            int pk = ShoalMediaMath.slot(prevSkip, s.customs.size(), 0, s.reservePrev);
            if (pk == ShoalMediaMath.SLOT_CUSTOM) s.nextCustom++;
            int nk = ShoalMediaMath.slot(nextSkip, s.customs.size(), s.nextCustom, s.reserveNext);
            if (nk == ShoalMediaMath.SLOT_CUSTOM) s.nextCustom++;
            s.kinds[0] = pk;
            s.kinds[1] = nk;
            if (wantExtra && s.nextCustom < s.customs.size()) s.extra = s.customs.get(s.nextCustom);
            return s;
        }

        final int[] kinds = new int[2];

        /** Slot {@code i} (0 previous, 1 next) onto {@code b}. */
        void apply(GlyphButton b, int glyph, int i, String skipLabel) {
            int kind = kinds[i];
            b.custom = null;
            b.icon = null;
            switch (kind) {
                case ShoalMediaMath.SLOT_SKIP:
                    b.setGlyph(glyph);
                    b.setContentDescription(skipLabel);
                    b.setVisibility(VISIBLE);
                    b.setUsable(true);
                    break;
                case ShoalMediaMath.SLOT_CUSTOM:
                    applyCustom(b, customs.get(i == 0 ? 0 : (kinds[0] == ShoalMediaMath.SLOT_CUSTOM ? 1 : 0)));
                    b.setVisibility(VISIBLE);
                    break;
                case ShoalMediaMath.SLOT_RESERVED:
                    b.setVisibility(INVISIBLE);     // the app keeps the place empty, nothing around moves
                    break;
                default:
                    b.setGlyph(glyph);
                    b.setContentDescription(skipLabel);
                    b.setVisibility(VISIBLE);
                    b.setUsable(false);
                    break;
            }
            b.invalidate();
        }

        void applyCustom(GlyphButton b, PlaybackState.CustomAction a) {
            b.custom = a.getAction();
            Drawable d = null;
            try {
                if (appContext != null && a.getIcon() != 0) d = appContext.getDrawable(a.getIcon());
            } catch (Throwable ignored) {
            }
            b.icon = d != null ? d.mutate() : null;
            b.setContentDescription(a.getName());
            b.setUsable(true);
            b.invalidate();
        }
    }

    // --- children --------------------------------------------------------------------------------------------------

    /** The rounded cover art, centre-cropped; a note on the accent tint while the session has none. */
    static final class ArtView extends View {
        private final ShoalPanelView panel;
        private final float density;
        private final Paint paint = new Paint(Paint.ANTI_ALIAS_FLAG | Paint.FILTER_BITMAP_FLAG);
        private final Path clip = new Path();
        private final RectF box = new RectF();
        private final Rect src = new Rect();
        private Bitmap bitmap;
        float radiusDp = ART_RADIUS;

        ArtView(Context context, ShoalPanelView panel, float density) {
            super(context);
            this.panel = panel;
            this.density = density;
            setImportantForAccessibility(IMPORTANT_FOR_ACCESSIBILITY_NO);
        }

        void setBitmap(Bitmap b) {
            if (b == bitmap) return;
            bitmap = b;
            invalidate();
        }

        @Override
        protected void onDraw(Canvas canvas) {
            int w = getWidth(), h = getHeight();
            float r = radiusDp * density;
            box.set(0, 0, w, h);
            Bitmap b = bitmap;
            if (b != null && !b.isRecycled() && b.getWidth() > 0 && b.getHeight() > 0) {
                clip.reset();
                clip.addRoundRect(box, r, r, Path.Direction.CW);
                int bw = b.getWidth(), bh = b.getHeight();
                float scale = Math.max(w / (float) bw, h / (float) bh);
                int sw = Math.round(w / scale), sh = Math.round(h / scale);
                src.set((bw - sw) / 2, (bh - sh) / 2, (bw - sw) / 2 + sw, (bh - sh) / 2 + sh);
                canvas.save();
                canvas.clipPath(clip);
                canvas.drawBitmap(b, src, box, paint);
                canvas.restore();
                return;
            }
            // ShoalMediaDock.kt:521-544 DockArt: the art ground (ichthys_accent_fill), the note in the guarded accent
            paint.setStyle(Paint.Style.FILL);
            paint.setColor(panel.theme.dockArtGround);
            canvas.drawRoundRect(box, r, r, paint);
            float s = NOTE * density * (w / (ART_SIZE * density));
            canvas.save();
            canvas.translate((w - s) / 2f, (h - s) / 2f);
            drawGlyph(canvas, G_NOTE, s, panel.theme.dockAccentMark, paint, clip);
            canvas.restore();
        }
    }

    /**
     * A 36 dp hairline circle (previous / next / a custom action with the app's icon) or the 40 dp accent disc (play /
     * pause, a spinner while buffering, ShoalMediaDock.kt:619-628) with a Shoal line glyph.
     */
    static final class GlyphButton extends View {
        private final ShoalPanelView panel;
        private final float density;
        private final boolean disc;
        private final Paint paint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Path path = new Path();
        private final GradientDrawable bg = new GradientDrawable();
        private final RectF arc = new RectF();
        private final GradientDrawable mask = new GradientDrawable();
        private int glyph;
        private boolean buffering;
        /** The circle's diameter when it is smaller than the view (px, centred), 0 = the whole view. */
        private int circle;
        String custom;
        Drawable icon;

        GlyphButton(Context context, ShoalPanelView panel, float density, int glyph, boolean disc) {
            super(context);
            this.panel = panel;
            this.density = density;
            this.glyph = glyph;
            this.disc = disc;
            bg.setShape(GradientDrawable.OVAL);
            mask.setShape(GradientDrawable.OVAL);
            mask.setColor(Color.WHITE);
            setBackground(bg);
            setForeground(new RippleDrawable(ColorStateList.valueOf(0x33FFFFFF), null, mask));
            setClickable(true);
            setFocusable(true);
        }

        /** A circle {@code px} across in the middle of a larger view (which is the touch target). */
        void setCircle(int px) {
            circle = px;
            setBackground(centred(bg, px));
            setForeground(new RippleDrawable(ColorStateList.valueOf(0x33FFFFFF), null, centred(mask, px)));
        }

        private static Drawable centred(Drawable d, int px) {
            android.graphics.drawable.LayerDrawable l = new android.graphics.drawable.LayerDrawable(new Drawable[] {d});
            l.setLayerSize(0, px, px);
            l.setLayerGravity(0, Gravity.CENTER);
            return l;
        }

        @Override
        public CharSequence getAccessibilityClassName() {
            return "android.widget.Button";
        }

        /** ShoalMediaDock.kt:565-570 hairline circle (ichthys_hairline) / :604-606 disc in ichthys_accent. */
        void restyle() {
            if (disc) {
                bg.setColor(panel.theme.dockAccent);
                bg.setStroke(0, Color.TRANSPARENT);
            } else {
                bg.setColor(Color.TRANSPARENT);
                bg.setStroke(Math.max(1, Math.round(HAIRLINE * density)), panel.theme.dockHairline);
            }
            invalidate();
        }

        void setGlyph(int g) {
            if (g == glyph) return;
            glyph = g;
            invalidate();
        }

        void setBuffering(boolean b) {
            if (b == buffering) return;
            buffering = b;
            invalidate();
        }

        void setUsable(boolean usable) {
            setEnabled(usable);
            setAlpha(usable ? 1f : DISABLED_ALPHA);
        }

        @Override
        protected void onDraw(Canvas canvas) {
            int color = disc ? panel.theme.dockOnAccent : panel.theme.dockText;
            if (buffering) {
                float s = (circle > 0 ? circle : getWidth()) * 0.45f;
                arc.set((getWidth() - s) / 2f, (getHeight() - s) / 2f, (getWidth() + s) / 2f, (getHeight() + s) / 2f);
                paint.setColor(color);
                paint.setStyle(Paint.Style.STROKE);
                paint.setStrokeCap(Paint.Cap.ROUND);
                paint.setStrokeWidth(2f * density);
                float sweep = (SystemClock.uptimeMillis() % 1000L) * 0.36f;
                canvas.drawArc(arc, sweep, 270f, false, paint);
                postInvalidateOnAnimation();
                return;
            }
            if (icon != null) {
                float s = ICON * density;
                ShoalIcons.paint(canvas, icon, getWidth() / 2f, getHeight() / 2f, s, density, color);
                return;
            }
            float s = GLYPH * density;
            canvas.save();
            canvas.translate((getWidth() - s) / 2f, (getHeight() - s) / 2f);
            drawGlyph(canvas, glyph, s, color, paint, path);
            canvas.restore();
        }
    }

    /** The Shoal line glyphs, on a 24 unit grid (as ShoalMediaDock.kt draws them). */
    static void drawGlyph(Canvas canvas, int glyph, float size, int color, Paint p, Path path) {
        float u = size / 24f;
        p.setColor(color);
        p.setStrokeCap(Paint.Cap.ROUND);
        p.setStrokeJoin(Paint.Join.ROUND);
        path.reset();
        switch (glyph) {
            case G_PREV:
                path.moveTo(18f * u, 6f * u);
                path.lineTo(9f * u, 12f * u);
                path.lineTo(18f * u, 18f * u);
                path.close();
                path.moveTo(6f * u, 6f * u);
                path.lineTo(6f * u, 18f * u);
                stroke(canvas, path, p, 1.9f * u);
                break;
            case G_NEXT:
                path.moveTo(6f * u, 6f * u);
                path.lineTo(15f * u, 12f * u);
                path.lineTo(6f * u, 18f * u);
                path.close();
                path.moveTo(18f * u, 6f * u);
                path.lineTo(18f * u, 18f * u);
                stroke(canvas, path, p, 1.9f * u);
                break;
            case G_PLAY:
                path.moveTo(8.5f * u, 6f * u);
                path.lineTo(18f * u, 12f * u);
                path.lineTo(8.5f * u, 18f * u);
                path.close();
                p.setStyle(Paint.Style.FILL);
                canvas.drawPath(path, p);
                stroke(canvas, path, p, 2.2f * u);
                break;
            case G_PAUSE:
                path.moveTo(9f * u, 6f * u);
                path.lineTo(9f * u, 18f * u);
                path.moveTo(15f * u, 6f * u);
                path.lineTo(15f * u, 18f * u);
                stroke(canvas, path, p, 2.2f * u);
                break;
            case G_OUTPUT:
                // a speaker beside a phone: the output switcher
                path.moveTo(4f * u, 9f * u);
                path.lineTo(8f * u, 9f * u);
                path.lineTo(12f * u, 5f * u);
                path.lineTo(12f * u, 19f * u);
                path.lineTo(8f * u, 15f * u);
                path.lineTo(4f * u, 15f * u);
                path.close();
                path.moveTo(15.5f * u, 9f * u);
                path.quadTo(17.5f * u, 12f * u, 15.5f * u, 15f * u);
                path.moveTo(18f * u, 6.5f * u);
                path.quadTo(22f * u, 12f * u, 18f * u, 17.5f * u);
                stroke(canvas, path, p, 1.8f * u);
                break;
            default: // note
                path.moveTo(9f * u, 18f * u);
                path.lineTo(9f * u, 6f * u);
                path.lineTo(19f * u, 4f * u);
                path.lineTo(19f * u, 16f * u);
                stroke(canvas, path, p, 1.8f * u);
                canvas.drawCircle(7f * u, 18f * u, 2f * u, p);
                canvas.drawCircle(17f * u, 16f * u, 2f * u, p);
                break;
        }
    }

    private static void stroke(Canvas canvas, Path path, Paint p, float width) {
        p.setStyle(Paint.Style.STROKE);
        p.setStrokeWidth(width);
        canvas.drawPath(path, p);
    }

    // == BESIDE ==
    /** Two rows, for ShoalColumn's side column: cover and the two lines, the buttons under them. */
    private boolean beside;
    private static final float ROW_BUTTON = 48f, BESIDE_ART = 40f;

    int besideHeight() {
        return px(BESIDE_ART) + px(ROW_BUTTON + CONTENT_PADDING / 2f + PROGRESS_HEIGHT + HAIRLINE);
    }

    /** One row as tall as a touch target, in the footer row between the page dots and Settings (ShoalColumn). */
    private boolean inRow;
    /** Both lines at the text size that is set, before {@link #sizeLines} makes them smaller. */
    private int fullLines;

    /**
     * Beside, the two lines share the cover's height at every text size: the side column cannot scroll. In the footer
     * row they share what is above the progress line. The only writer of their size: when built, when the form changes
     * and when the text size does.
     */
    private void sizeLines() {
        title.setTextSize(TypedValue.COMPLEX_UNIT_SP, TITLE_SP);
        artist.setTextSize(TypedValue.COMPLEX_UNIT_SP, SUBTITLE_SP);
        fullLines = title.getLineHeight() + artist.getLineHeight();
        if (!beside && !inRow) return;
        float lines = fullLines;
        float room = (beside ? px(BESIDE_ART) : px(ROW_BUTTON) - px(PROGRESS_HEIGHT) - px(HAIRLINE)) - 2f;  // each rounds up
        if (lines <= room) return;
        title.setTextSize(TypedValue.COMPLEX_UNIT_PX, title.getTextSize() * room / lines);
        artist.setTextSize(TypedValue.COMPLEX_UNIT_PX, artist.getTextSize() * room / lines);
    }

    void setForm(boolean besideTiles, boolean inFooterRow) {
        if (beside == besideTiles && inRow == inFooterRow) return;
        beside = besideTiles;
        inRow = inFooterRow;
        sizeLines();
        setFull(full);
        requestLayout();
    }

    @Override
    protected void onMeasure(int widthSpec, int heightSpec) {
        if (!beside) {
            super.onMeasure(widthSpec, heightSpec);
            return;
        }
        int w = MeasureSpec.getSize(widthSpec), pad = px(CONTENT_PADDING), a = px(BESIDE_ART);
        art.measure(exact(a), exact(a));
        texts.measure(exact(w - 3 * pad - a), MeasureSpec.makeMeasureSpec(0, MeasureSpec.UNSPECIFIED));
        for (int i = 2; i < getChildCount(); i++) {
            View b = getChildAt(i);
            if (b.getVisibility() != GONE) b.measure(exact(b.getLayoutParams().width), exact(px(ROW_BUTTON)));
        }
        setMeasuredDimension(w, MeasureSpec.getSize(heightSpec));
    }

    private static int exact(int px) {
        return MeasureSpec.makeMeasureSpec(Math.max(0, px), MeasureSpec.EXACTLY);
    }

    @Override
    protected void onLayout(boolean changed, int l, int t, int r, int b) {
        if (!beside) {
            super.onLayout(changed, l, t, r, b);
            return;
        }
        boolean rtl = getLayoutDirection() == LAYOUT_DIRECTION_RTL;
        int w = r - l, pad = px(CONTENT_PADDING), top = px(CONTENT_PADDING / 2f);
        int line = Math.max(art.getMeasuredHeight(), texts.getMeasuredHeight());
        side(art, pad, top + (line - art.getMeasuredHeight()) / 2, w, rtl);
        side(texts, 2 * pad + art.getMeasuredWidth(), top + (line - texts.getMeasuredHeight()) / 2, w, rtl);
        int buttons = 0;
        for (int i = 2; i < getChildCount(); i++) {
            if (getChildAt(i).getVisibility() != GONE) buttons += getChildAt(i).getMeasuredWidth();
        }
        int x = (w - buttons) / 2;
        for (int i = 2; i < getChildCount(); i++) {
            View c = getChildAt(i);
            if (c.getVisibility() == GONE) continue;
            side(c, x, top + line, w, rtl);
            x += c.getMeasuredWidth();
        }
    }

    /** {@code start} counts from the reading side. */
    private static void side(View v, int start, int y, int w, boolean rtl) {
        int x = rtl ? w - start - v.getMeasuredWidth() : start;
        v.layout(x, y, x + v.getMeasuredWidth(), y + v.getMeasuredHeight());
    }
    // == /BESIDE ==
}
