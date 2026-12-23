package com.android.systemui.samsung.quicksetting.shoal;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.RectF;
import android.graphics.drawable.GradientDrawable;
import android.media.MediaMetadata;
import android.media.session.MediaController;
import android.media.session.MediaSession;
import android.media.session.PlaybackState;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import android.os.UserHandle;
import android.text.TextUtils;
import android.util.Log;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.accessibility.AccessibilityNodeInfo;
import android.view.animation.DecelerateInterpolator;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.TextView;
import android.window.OnBackInvokedCallback;
import android.window.OnBackInvokedDispatcher;

import java.util.ArrayList;
import java.util.List;

/**
 * The media dock's full player (ShoalMediaDock.kt:247-284, :709-761 FullPlayer) as plain Views in the panel's tree,
 * over the tiles and the strip: a 60 % ink scrim (tap = close) and, bottom-aligned with the dock's padding, a player
 * per session (art, title, artist, app, the seek bar with elapsed / total, the five action slots: custom, previous,
 * play / pause, next, custom; the output switcher), the sessions side by side to swipe between (ShoalPager) with page
 * dots. It fades in and expands up from the bottom, and goes with back, a tap on the scrim, the shade closing or the
 * last session ending. IchthysOS shows AOSP's media carousel there; One UI's SystemUI builds that carousel but feeds it
 * no data (MediaCarouselController has no MediaDataManager listener), so this is the same content on
 * MediaSessionManager, the way the dock reads it. The output switcher is AOSP's MediaOutputDialog, above the status
 * bar (SystemUI's component mediaOutputDialogManager(), as MediaControlPanel opens it).
 * Main thread; everything guarded.
 */
final class ShoalMediaPlayer extends FrameLayout {
    private static final float SCRIM_ALPHA = 0.6f;
    private static final float ART = 64f, ART_RADIUS = 16f, CARD_PAD = 16f, CARD_RADIUS = 28f;
    private static final float BUTTON = 44f, PLAY = 52f;
    private static final long ANIM_MS = 250L;

    private final ShoalPanelView panel;
    private final ShoalMediaDock dock;
    private final float density;
    private final Handler main = new Handler(Looper.getMainLooper());
    private final View scrim;
    private final LinearLayout card;
    private final ShoalPager pager;
    private final ShoalPageDots dots;
    private final ArrayList<Page> pages = new ArrayList<>();
    private OnBackInvokedDispatcher backDispatcher;
    private final OnBackInvokedCallback back = this::closeCurrent;
    private boolean closing;
    private final Runnable ticker = this::tick;
    /** True while the ticker is posted: it runs only while a page has something to move. */
    private boolean ticking;

    private void closeCurrent() {
        if (panel.player == this) close(panel);
    }

    static boolean open(ShoalPanelView panel, ShoalMediaDock dock) {
        try {
            if (panel.player != null) return true;
            List<MediaController> sessions = dock.sessions();
            if (sessions.isEmpty()) return false;
            ShoalMediaPlayer p = new ShoalMediaPlayer(panel.getContext(), panel, dock, sessions);
            panel.showPlayer(p);
            for (Page page : p.pages) page.bind();
            p.enter();
            Log.i(ShoalQs.TAG, "media player opened, " + sessions.size() + " session(s)");
            return true;
        } catch (Throwable t) {
            Log.e(ShoalQs.TAG, "media player", t);
            return false;
        }
    }

    static void close(ShoalPanelView panel) {
        try {
            ShoalMediaPlayer p = panel != null ? panel.player : null;
            if (p != null) p.exit();
        } catch (Throwable t) {
            Log.e(ShoalQs.TAG, "media player close", t);
            try {
                panel.hidePlayer();
            } catch (Throwable ignored) {
            }
        }
    }

    /** The dock's sessions changed: drop ended ones, close when none is left (ShoalMediaDock.kt:311-315). */
    static void sessionsChanged(ShoalPanelView panel) {
        ShoalMediaPlayer p = panel != null ? panel.player : null;
        if (p == null || p.closing) return;
        ShoalMediaDock.guarded(() -> {
            List<MediaController> sessions = p.dock.sessions();
            if (sessions.isEmpty()) {
                close(panel);
                return;
            }
            // Rebuilding controllers or reprioritizing playback must not interrupt a swipe or seek.
            // Keep surviving pages in reading order and append newly available sessions.
            ArrayList<MediaController> added = new ArrayList<>(sessions);
            int index = p.pager.currentPage();
            boolean changed = false;
            for (int i = p.pages.size() - 1; i >= 0; i--) {
                Page pg = p.pages.get(i);
                int match = -1;
                for (int j = 0; j < added.size(); j++) {
                    if (pg.controller.getSessionToken().equals(added.get(j).getSessionToken())) {
                        match = j;
                        break;
                    }
                }
                if (match >= 0) {
                    added.remove(match);
                    pg.bind();
                } else {
                    pg.release();
                    p.pager.removeView(pg);
                    p.pages.remove(i);
                    if (i < index) index--;
                    changed = true;
                }
            }
            for (MediaController mc : added) {
                Page pg = p.new Page(p.getContext(), mc);
                p.pages.add(pg);
                pg.bind();
                p.pager.addView(pg, new ViewGroup.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT,
                        ViewGroup.LayoutParams.WRAP_CONTENT));
                changed = true;
            }
            if (changed) {
                int count = p.pages.size();
                p.dots.setVisibility(count > 1 ? VISIBLE : GONE);
                p.dots.setCount(count);
                p.pager.setPage(Math.min(index, count - 1), false);
            }
        });
    }

    private ShoalMediaPlayer(Context c, ShoalPanelView panel, ShoalMediaDock dock, List<MediaController> sessions) {
        super(c);
        this.panel = panel;
        this.dock = dock;
        density = c.getResources().getDisplayMetrics().density;
        ShoalTheme t = panel.theme;
        setClickable(true);
        scrim = new View(c);
        int ink = t.night ? 0xFF000000 : 0xFFFFFFFF;
        scrim.setBackgroundColor(ShoalColor.withAlpha(ink, SCRIM_ALPHA));
        scrim.setContentDescription(ShoalPanelLabels.text("Close player"));
        scrim.setOnClickListener(v -> closeCurrent());
        addView(scrim, new LayoutParams(LayoutParams.MATCH_PARENT, LayoutParams.MATCH_PARENT));

        card = new LinearLayout(c);
        card.setOrientation(LinearLayout.VERTICAL);
        GradientDrawable g = new GradientDrawable();
        g.setCornerRadius(px(CARD_RADIUS));
        g.setColor(t.dockSurface);
        g.setStroke(Math.max(1, px(ShoalMediaDock.HAIRLINE)), t.dockHairline);
        card.setBackground(g);
        card.setClipToOutline(true);
        card.setClickable(true);        // taps on the card stay on it
        int pad = px(CARD_PAD);
        card.setPadding(0, pad, 0, pad);
        pager = new ShoalPager(c);
        card.addView(pager, new LinearLayout.LayoutParams(LinearLayout.LayoutParams.MATCH_PARENT,
                LinearLayout.LayoutParams.WRAP_CONTENT));
        dots = new ShoalPageDots(c);
        LinearLayout.LayoutParams dlp = new LinearLayout.LayoutParams(LinearLayout.LayoutParams.WRAP_CONTENT, px(16f));
        dlp.gravity = Gravity.CENTER_HORIZONTAL;
        dlp.topMargin = px(8f);
        card.addView(dots, dlp);
        for (MediaController mc : sessions) {
            Page pg = new Page(c, mc);
            pages.add(pg);
            pager.addView(pg, new ViewGroup.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT,
                    ViewGroup.LayoutParams.WRAP_CONTENT));
        }
        dots.setVisibility(pages.size() > 1 ? VISIBLE : GONE);
        dots.setColors(t.dotActive, t.dotInactive);
        dots.setCount(pages.size());
        pager.setListener((position, page) -> dots.setPosition(position));
        LayoutParams clp = new LayoutParams(LayoutParams.MATCH_PARENT, LayoutParams.WRAP_CONTENT,
                Gravity.BOTTOM | Gravity.CENTER_HORIZONTAL);
        int side = panel.dockSidePx();
        clp.leftMargin = clp.rightMargin = side;
        clp.bottomMargin = panel.playerBottomPx();
        addView(card, clp);
    }

    private int px(float dp) {
        return Math.round(dp * density);
    }

    /** The card ends where the dock ends; the panel asks again after each of its layouts. */
    void standOnDock() {
        LayoutParams lp = (LayoutParams) card.getLayoutParams();
        int bottom = panel.playerBottomPx();
        if (lp.bottomMargin == bottom) return;
        lp.bottomMargin = bottom;
        card.setLayoutParams(lp);
    }

    // --- in / out (fadeIn + expandVertically(Bottom) / fadeOut + shrinkVertically(Bottom)) ------------------------

    private void enter() {
        scrim.setAlpha(0f);
        card.setAlpha(0f);
        card.setPivotY(0f);
        card.post(() -> ShoalMediaDock.guarded(() -> {
            if (closing || panel.player != this) return;
            card.setTranslationY(card.getHeight() * 0.25f);
            scrim.animate().alpha(1f).setDuration(ANIM_MS).start();
            card.animate().alpha(1f).translationY(0f).setDuration(ANIM_MS)
                    .setInterpolator(new DecelerateInterpolator(1.5f)).start();
        }));
    }

    private void exit() {
        if (closing) return;
        closing = true;
        main.removeCallbacks(ticker);
        scrim.animate().alpha(0f).setDuration(ANIM_MS).start();
        card.animate().alpha(0f).translationY(card.getHeight() * 0.25f).setDuration(ANIM_MS)
                .withEndAction(() -> ShoalMediaDock.guarded(() -> {
                    if (panel.player == this) panel.hidePlayer();
                })).start();
    }

    void release() {
        closing = true;
        main.removeCallbacks(ticker);
        for (Page p : pages) p.release();
    }

    /** Started by a page's bind or a finished drag; a posted tick keeps its time. */
    private void wake() {
        if (ticking || closing) return;
        ticking = true;
        main.postDelayed(ticker, 250);
    }

    private void tick() {
        ticking = false;
        if (closing || panel.player != this) return;
        boolean more = false;
        for (Page p : pages) {
            if (!p.moving()) continue;
            p.tickProgress();
            more |= p.moving();
        }
        if (more) wake();
    }

    @Override
    protected void onAttachedToWindow() {
        super.onAttachedToWindow();
        try {
            OnBackInvokedDispatcher d = findOnBackInvokedDispatcher();
            if (d != null) {
                d.registerOnBackInvokedCallback(OnBackInvokedDispatcher.PRIORITY_OVERLAY, back);
                backDispatcher = d;
            }
        } catch (Throwable t) {
            Log.w(ShoalQs.TAG, "media player: back", t);
        }
    }

    @Override
    protected void onDetachedFromWindow() {
        try {
            if (backDispatcher != null) backDispatcher.unregisterOnBackInvokedCallback(back);
        } catch (Throwable ignored) {
        }
        backDispatcher = null;
        release();
        super.onDetachedFromWindow();
    }

    // --- one session --------------------------------------------------------------------------------------------

    private final class Page extends LinearLayout {
        private final MediaController controller;
        private boolean released;
        // The playback state and duration shown, owned by bind() (the controller callbacks drive it); the tick only
        // moves the position on from them. Stale = a bind could not read them (not the media owner just then).
        private PlaybackState playback;
        private long duration;
        private boolean stale = true;
        /** A drag ended: show the delivered position again at the next tick. */
        private boolean due;
        /** False when no callback could be registered: then every tick reads the session. */
        private boolean heard;

        // A queued click or callback can outlive either the page or the foreground user.
        private UserHandle owner() {
            if (released || closing || panel.player != ShoalMediaPlayer.this) return null;
            return dock.ownerFor(controller);
        }

        private final ShoalMediaDock.ArtView art;
        private final TextView title, artist, app, elapsed, total;
        private final Seek seek;
        private final ShoalMediaDock.GlyphButton c0, prev, play, next, c1, output;
        private final MediaController.Callback cb = new MediaController.Callback() {
            @Override
            public void onPlaybackStateChanged(PlaybackState state) {
                ShoalMediaDock.guarded(Page.this::bind);
            }

            @Override
            public void onMetadataChanged(MediaMetadata metadata) {
                ShoalMediaDock.guarded(Page.this::bind);
            }
        };

        Page(Context c, MediaController mc) {
            super(c);
            controller = mc;
            setOrientation(VERTICAL);
            int pad = px(CARD_PAD);
            setPadding(pad, 0, pad, 0);
            ShoalTheme t = panel.theme;
            LinearLayout top = new LinearLayout(c);
            top.setOrientation(HORIZONTAL);
            top.setGravity(Gravity.CENTER_VERTICAL);
            art = new ShoalMediaDock.ArtView(c, panel, density);
            art.radiusDp = ART_RADIUS;
            top.addView(art, new LayoutParams(px(ART), px(ART)));
            LinearLayout texts = new LinearLayout(c);
            texts.setOrientation(VERTICAL);
            title = text(c, 16f, 600, t.dockText);
            artist = text(c, 13f, 400, t.dockMuted);
            app = text(c, 11f, 500, t.dockMuted);
            texts.addView(app);
            texts.addView(title);
            texts.addView(artist);
            LayoutParams tl = new LayoutParams(0, LayoutParams.WRAP_CONTENT, 1f);
            tl.leftMargin = tl.rightMargin = px(12f);
            top.addView(texts, tl);
            output = new ShoalMediaDock.GlyphButton(c, panel, density, ShoalMediaDock.G_OUTPUT, false);
            output.setContentDescription(str("media_output_dialog_accessibility_title", "Output"));
            output.setOnClickListener(v -> ShoalMediaDock.guarded(this::openOutput));
            top.addView(output, new LayoutParams(px(BUTTON - 4f), px(BUTTON - 4f)));
            top.setOnClickListener(v -> ShoalMediaDock.guarded(() -> {
                UserHandle user = owner();
                if (user == null) return;
                ShoalMediaDock.openApp(getContext(), controller, user);
                closeCurrent();
            }));
            addView(top);

            seek = new Seek(c);
            LayoutParams sl = new LayoutParams(LayoutParams.MATCH_PARENT, px(32f));
            sl.topMargin = px(14f);
            addView(seek, sl);
            LinearLayout times = new LinearLayout(c);
            times.setOrientation(HORIZONTAL);
            times.setLayoutDirection(LAYOUT_DIRECTION_LTR);     // the elapsed time stands where the seek bar starts
            elapsed = text(c, 12f, 400, t.dockMuted);
            total = text(c, 12f, 400, t.dockMuted);
            elapsed.setTypeface(ShoalTheme.mono(400));
            total.setTypeface(ShoalTheme.mono(400));
            times.addView(elapsed, new LayoutParams(0, LayoutParams.WRAP_CONTENT, 1f));
            times.addView(total);
            addView(times);

            LinearLayout row = new LinearLayout(c);
            row.setOrientation(HORIZONTAL);
            row.setGravity(Gravity.CENTER);
            row.setLayoutDirection(LAYOUT_DIRECTION_LTR);       // transport order stays, as on the media card
            c0 = button(c, row, ShoalMediaDock.G_NOTE, false, BUTTON);
            prev = button(c, row, ShoalMediaDock.G_PREV, false, BUTTON);
            play = button(c, row, ShoalMediaDock.G_PLAY, true, PLAY);
            next = button(c, row, ShoalMediaDock.G_NEXT, false, BUTTON);
            c1 = button(c, row, ShoalMediaDock.G_NOTE, false, BUTTON);
            LayoutParams rl = new LayoutParams(LayoutParams.MATCH_PARENT, LayoutParams.WRAP_CONTENT);
            rl.topMargin = px(10f);
            addView(row, rl);
            play.setOnClickListener(v -> ShoalMediaDock.guarded(() -> {
                if (owner() == null) return;
                MediaController.TransportControls tc = controller.getTransportControls();
                boolean playing = ShoalMediaDock.isPlaying(ShoalMediaDock.stateOf(controller));
                if (owner() == null) return;
                if (playing) tc.pause(); else tc.play();
            }));
            View.OnClickListener slot = v -> ShoalMediaDock.guarded(() -> {
                if (owner() == null) return;
                ShoalMediaDock.GlyphButton b = (ShoalMediaDock.GlyphButton) v;
                MediaController.TransportControls tc = controller.getTransportControls();
                if (b.custom != null) tc.sendCustomAction(b.custom, null);
                else if (b == prev) tc.skipToPrevious();
                else if (b == next) tc.skipToNext();
            });
            c0.setOnClickListener(slot);
            prev.setOnClickListener(slot);
            next.setOnClickListener(slot);
            c1.setOnClickListener(slot);
            try {
                controller.registerCallback(cb, main);
                heard = true;
            } catch (Throwable t2) {
                Log.w(ShoalQs.TAG, "media player: callback", t2);
            }
        }

        private ShoalMediaDock.GlyphButton button(Context c, LinearLayout row, int glyph, boolean disc, float size) {
            ShoalMediaDock.GlyphButton b = new ShoalMediaDock.GlyphButton(c, panel, density, glyph, disc);
            b.restyle();
            LayoutParams lp = new LayoutParams(px(size), px(size));
            lp.leftMargin = lp.rightMargin = px(6f);
            row.addView(b, lp);
            return b;
        }

        private TextView text(Context c, float sp, int weight, int color) {
            TextView v = new TextView(c);
            v.setSingleLine(true);
            v.setEllipsize(TextUtils.TruncateAt.END);
            v.setTextSize(TypedValue.COMPLEX_UNIT_SP, sp);
            v.setTypeface(ShoalTheme.text(weight));
            v.setTextColor(color);
            v.setTextDirection(TEXT_DIRECTION_LOCALE);
            v.setTextAlignment(TEXT_ALIGNMENT_VIEW_START);
            return v;
        }

        void release() {
            if (released) return;
            released = true;
            try {
                controller.unregisterCallback(cb);
            } catch (Throwable ignored) {
            }
        }

        void bind() {
            if (owner() == null) {
                lose();
                return;
            }
            MediaMetadata m = null;
            PlaybackState ps = null;
            try {
                m = controller.getMetadata();
                ps = controller.getPlaybackState();
            } catch (Throwable ignored) {
            }
            CharSequence name = ShoalMediaDock.titleOf(controller);
            CharSequence a = ShoalMediaDock.subtitleOf(getContext(), controller, m);
            CharSequence label = ShoalMediaDock.appLabel(getContext(), controller.getPackageName());
            Bitmap bitmap = ShoalMediaDock.artOf(m);
            int state = ShoalMediaDock.stateOf(controller);
            boolean playing = ShoalMediaDock.isPlaying(state);
            ShoalMediaDock.Slots s = ShoalMediaDock.Slots.of(getContext(), controller, ps, false);
            // Metadata, playback and package queries may span a foreground switch.
            if (owner() == null) {
                lose();
                return;
            }
            keep(m, ps);
            title.setText(name);
            artist.setText(a != null ? a : "");
            app.setText(label);
            art.setBitmap(bitmap);
            play.setGlyph(playing ? ShoalMediaDock.G_PAUSE : ShoalMediaDock.G_PLAY);
            play.setBuffering(ShoalMediaDock.isBuffering(state));
            play.setContentDescription(playing ? str("controls_media_button_pause", "Pause")
                    : str("controls_media_button_play", "Play"));
            s.apply(prev, ShoalMediaDock.G_PREV, 0, str("controls_media_button_prev", "Previous track"));
            s.apply(next, ShoalMediaDock.G_NEXT, 1, str("controls_media_button_next", "Next track"));
            // the custom slots beside them: the app's remaining custom actions (MediaControlPanel's five slots)
            int used = (s.kinds[0] == ShoalMediaMath.SLOT_CUSTOM ? 1 : 0) + (s.kinds[1] == ShoalMediaMath.SLOT_CUSTOM ? 1 : 0);
            customSlot(s, c0, used);
            customSlot(s, c1, used + 1);
            long actions = ps != null ? ps.getActions() : 0;
            seek.seekable = (actions & PlaybackState.ACTION_SEEK_TO) != 0;
            tickProgress();
            if (moving()) wake();
        }

        /** A change arrived that may not be shown now: the next tick that may, reads it. */
        private void lose() {
            stale = true;
            wake();
        }

        private void keep(MediaMetadata m, PlaybackState ps) {
            playback = ps;
            duration = 0;
            try {
                if (m != null) duration = m.getLong(MediaMetadata.METADATA_KEY_DURATION);
            } catch (Throwable ignored) {
            }
            stale = false;
        }

        // The states in which the system extrapolates the position it hands out (MediaSessionRecord.getPlaybackState).
        private boolean advancing() {
            int state = playback.getState();
            return state == PlaybackState.STATE_PLAYING || state == PlaybackState.STATE_FAST_FORWARDING
                    || state == PlaybackState.STATE_REWINDING;
        }

        /** Whether a tick can show something the last one did not. */
        boolean moving() {
            if (!heard || stale || due) return true;
            return duration > 0 && playback != null && advancing() && playback.getLastPositionUpdateTime() > 0
                    && playback.getPlaybackSpeed() != 0f;
        }

        private void customSlot(ShoalMediaDock.Slots s, ShoalMediaDock.GlyphButton b, int index) {
            if (index < s.customs.size()) {
                s.applyCustom(b, s.customs.get(index));
                b.setVisibility(VISIBLE);
            } else {
                b.custom = null;
                b.icon = null;
                b.setVisibility(INVISIBLE);
            }
        }

        void tickProgress() {
            if (seek.dragging || owner() == null) return;
            if (stale || !heard) {
                MediaMetadata m = null;
                PlaybackState ps = null;
                try {
                    m = controller.getMetadata();
                    ps = controller.getPlaybackState();
                } catch (Throwable ignored) {
                }
                if (owner() == null) return;
                keep(m, ps);
            }
            due = false;
            long pos = 0;
            if (playback != null) {
                pos = ShoalMediaMath.position(playback.getPosition(), playback.getLastPositionUpdateTime(),
                        playback.getPlaybackSpeed(), advancing(), SystemClock.elapsedRealtime(), duration);
            }
            seek.duration = duration;
            seek.fraction = ShoalMediaMath.fraction(pos, duration);
            boolean has = duration > 0;
            show(elapsed, has ? ShoalMediaMath.clock(pos) : "");
            show(total, has ? ShoalMediaMath.clock(duration) : "");
            seek.setVisibility(has ? VISIBLE : INVISIBLE);
            seek.invalidate();
        }

        private void show(TextView v, String text) {
            if (!TextUtils.equals(v.getText(), text)) v.setText(text);
        }

        private void openOutput() {
            if (owner() == null) return;
            Object mgr = null;
            try {
                Object comp = ShoalDialogs.component();
                if (comp != null) {
                    mgr = Class.forName("com.android.systemui.dagger.DaggerReferenceGlobalRootComponent$ReferenceSysUIComponentImpl")
                            .getMethod("mediaOutputDialogManager").invoke(comp);
                }
            } catch (Throwable t) {
                Log.e(ShoalQs.TAG, "media output: manager", t);
            }
            if (mgr == null) return;
            try {
                Class<?> k = Class.forName("com.android.systemui.media.dialog.MediaOutputDialogManager");
                Class<?> ctl = Class.forName("com.android.systemui.animation.DialogTransitionAnimator$Controller");
                MediaSession.Token token = controller.getSessionToken();
                String pkg = controller.getPackageName();
                UserHandle user = owner();
                if (user == null) return;
                // createAndShowWithController$default(manager, package, aboveStatusBar, controller, user, token, _, mask):
                // above the status bar so it shows over the shade (MediaControlPanel's own call)
                k.getMethod("createAndShowWithController$default", k, String.class, boolean.class, ctl, UserHandle.class,
                        MediaSession.Token.class, boolean.class, int.class)
                        .invoke(null, mgr, pkg, true, null, user, token, false, 0x80);
                Log.i(ShoalQs.TAG, "media output dialog " + pkg);
            } catch (Throwable t) {
                Log.e(ShoalQs.TAG, "media output dialog", t);
            }
        }

        private String str(String name, String fallback) {
            try {
                int id = getResources().getIdentifier(name, "string", getContext().getPackageName());
                if (id != 0) return getContext().getString(id);
            } catch (Throwable ignored) {
            }
            return fallback;
        }

        /** The seek bar: a 4 dp track with the played part and a thumb; drag (seekable sessions) seeks on release. */
        private final class Seek extends View {
            private final Paint p = new Paint(Paint.ANTI_ALIAS_FLAG);
            private final RectF r = new RectF();
            float fraction = Float.NaN;
            long duration;
            boolean seekable, dragging;

            Seek(Context c) {
                super(c);
                setFocusable(true);
                setContentDescription(str("controls_media_seekbar_description", "Seek"));
            }

            /** The finger's position is on the bar: the next tick puts the session's back. */
            private void redraw() {
                due = true;
                wake();
            }

            private float edge() {
                return px(8f);
            }

            @Override
            protected void onDraw(Canvas canvas) {
                ShoalTheme t = panel.theme;
                float w = getWidth(), cy = getHeight() / 2f, h = px(4f), e = edge();
                float f = fraction == fraction ? fraction : 0f;
                p.setColor(t.dockHairline);
                r.set(e, cy - h / 2f, w - e, cy + h / 2f);
                canvas.drawRoundRect(r, h / 2f, h / 2f, p);
                p.setColor(t.dockAccentMark);
                float x = e + f * (w - 2 * e);
                r.set(e, cy - h / 2f, x, cy + h / 2f);
                canvas.drawRoundRect(r, h / 2f, h / 2f, p);
                if (seekable) canvas.drawCircle(x, cy, px(dragging ? 8f : 6f), p);
            }

            @Override
            public boolean onTouchEvent(MotionEvent ev) {
                if (!seekable || duration <= 0 || (ev.getActionMasked() != MotionEvent.ACTION_MOVE && owner() == null)) {
                    if (dragging) redraw();
                    dragging = false;
                    return false;
                }
                float f = ShoalTrack.fracAt(ev.getX(), getWidth(), edge(), false);
                switch (ev.getActionMasked()) {
                    case MotionEvent.ACTION_DOWN:
                        dragging = true;
                        getParent().requestDisallowInterceptTouchEvent(true);
                        // fall through
                    case MotionEvent.ACTION_MOVE:
                        if (!dragging) return false;
                        fraction = f;
                        elapsed.setText(ShoalMediaMath.clock((long) (f * duration)));
                        invalidate();
                        return true;
                    case MotionEvent.ACTION_UP:
                        if (!dragging) return false;
                        dragging = false;
                        ShoalMediaDock.guarded(() -> controller.getTransportControls().seekTo((long) (f * duration)));
                        redraw();
                        invalidate();
                        return true;
                    case MotionEvent.ACTION_CANCEL:
                        dragging = false;
                        tickProgress();
                        return true;
                    default:
                        return true;
                }
            }

            @Override
            public void onInitializeAccessibilityNodeInfo(AccessibilityNodeInfo info) {
                super.onInitializeAccessibilityNodeInfo(info);
                info.setClassName("android.widget.SeekBar");
                if (duration > 0) {
                    float f = fraction == fraction ? fraction : 0f;
                    info.setRangeInfo(AccessibilityNodeInfo.RangeInfo.obtain(
                            AccessibilityNodeInfo.RangeInfo.RANGE_TYPE_FLOAT, 0f, duration, f * duration));
                    info.setStateDescription(ShoalMediaMath.clock((long) (f * duration)) + " / "
                            + ShoalMediaMath.clock(duration));
                    if (seekable) info.addAction(AccessibilityNodeInfo.AccessibilityAction.ACTION_SET_PROGRESS);
                }
            }

            @Override
            public boolean performAccessibilityAction(int action, Bundle args) {
                if (action == android.R.id.accessibilityActionSetProgress && args != null && seekable) {
                    if (owner() == null) return false;
                    long to = (long) args.getFloat(AccessibilityNodeInfo.ACTION_ARGUMENT_PROGRESS_VALUE, 0f);
                    ShoalMediaDock.guarded(() -> controller.getTransportControls().seekTo(to));
                    return true;
                }
                return super.performAccessibilityAction(action, args);
            }
        }
    }
}
