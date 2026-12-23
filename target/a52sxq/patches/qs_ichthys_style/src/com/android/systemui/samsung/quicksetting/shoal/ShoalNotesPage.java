package com.android.systemui.samsung.quicksetting.shoal;

import android.app.KeyguardManager;
import android.content.BroadcastReceiver;
import android.content.ClipData;
import android.content.ClipDescription;
import android.content.ClipboardManager;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.database.ContentObserver;
import android.graphics.Canvas;
import android.graphics.DashPathEffect;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.RectF;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.net.Uri;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import android.provider.Settings;
import android.text.Editable;
import android.text.InputType;
import android.text.Layout;
import android.text.Spannable;
import android.text.SpannableString;
import android.text.Spanned;
import android.text.TextPaint;
import android.text.TextUtils;
import android.text.TextWatcher;
import android.text.format.DateUtils;
import android.text.style.ClickableSpan;
import android.text.style.ReplacementSpan;
import android.text.style.StrikethroughSpan;
import android.text.style.TypefaceSpan;
import android.util.Log;
import android.util.Patterns;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.HapticFeedbackConstants;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.WindowInsets;
import android.view.inputmethod.EditorInfo;
import android.view.inputmethod.InputMethodManager;
import android.widget.EditText;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;

import com.android.systemui.plugins.ActivityStarter;

import com.android.systemui.samsung.quicksetting.shoal.ShoalNotesStore.Owner;

import java.util.ArrayList;
import java.util.List;

/**
 * The notes page left of the tiles (IchthysOS IchthysNotesPage.kt, IchthysNotesComposer.kt, IchthysNotesViewModel.kt)
 * as plain Views: the title with the count (a lock glyph while locked), the notes as cards (a list, or two columns with
 * qs_notes_layout = 1), then the clipboard offer, the undo strip, the "saved while locked" line, the unlock pill and the
 * composer at the foot.
 * <ul>
 * <li>Cards: title, body with tappable codes / numbers / links / emails (qs_notes_actions), checklist items with their
 * boxes (qs_notes_ticked: sink, stay, hide), the progress ring, the time (qs_notes_time), the tint dot (qs_notes_colours),
 * the pin and "readable on lock" glyphs. Tap = edit; hold = the actions row (pin, copy, share, on lock, delete with a
 * 5 s undo), the other cards dimmed.</li>
 * <li>Locked (the keyguard is up): every note not marked readable on lock is bars whose widths come from its id;
 * qs_notes_locked = 1 leaves the notes and the composer out. "Unlock to read" asks for the unlock (One UI's own
 * route for its QS details, which keeps quick settings open) and then shows this page. A draft typed while unlocked is
 * kept out of the composer while locked.</li>
 * <li>Composer: a pill with a hint; focused it grows into a card with checklist item, colour, keep at the top, the count
 * and Done. "[ ] " / "[x] " lines show as boxes; Enter after an item continues the list, Enter on an empty item ends
 * it, "- " / "* " start one. Typing needs the shade window to take keyboard focus: the same switch inline replies use
 * (NotificationShadeWindowControllerImpl.onRemoteInputActive), only while the composer has focus.</li>
 * </ul>
 * The notes are stored by ShoalNotesStore (credential-encrypted SystemUI file), never in Settings. Main thread;
 * everything guarded.
 */
final class ShoalNotesPage extends LinearLayout implements ShoalNotesStore.Listener {
    // IchthysQsNotes.* (dp / sp)
    private static final float CARD_RADIUS = 20f, CARD_PAD_H = 16f, CARD_PAD_V = 13f, CARD_GAP = 10f;
    private static final float CHECK_BOX = 16f, ITEM_HEIGHT = 28f, BAR_HEIGHT = 9f, PILL_HEIGHT = 46f, ACTION = 44f;
    private static final float TITLE_SP = 18f, CARD_TITLE_SP = 15f, LABEL_SP = 11f, TEXT_SP = 14.5f;
    static final String PREF_PAGE = "qs_notes_page", PREF_LAYOUT = "qs_notes_layout", PREF_ACTIONS = "qs_notes_actions",
            PREF_CLIPBOARD = "qs_notes_clipboard", PREF_TICKED = "qs_notes_ticked", PREF_LOCKED = "qs_notes_locked",
            PREF_TIME = "qs_notes_time", PREF_COLOURS = "qs_notes_colours";

    /** IchthysNoteDraft; process-wide like the reference's singleton view model (a closed shade keeps it). */
    private static final class Draft {
        String text = "";
        int tint;
        boolean pinned;
        long editingId = -1, editingCreatedAt;
        boolean editingOnLock;
        ShoalNotes.Note submitting;
        // Only the serialized store worker reads or updates this after a successful edit.
        ShoalNotes.Note lastSaved;
        // The immutable note opened by this draft, independent of later store refreshes.
        ShoalNotes.Note original;

        boolean hasChanges() {
            if (original == null) return !text.isEmpty();
            return !text.equals(original.text) || pinned != original.pinned || tint != original.tint;
        }

        boolean isEmpty() {
            return text.trim().isEmpty() && editingId < 0;
        }
    }

    private static final class Drafts {
        Owner owner = Owner.NONE;
        // Nothing is written before the kept drafts were read: an empty set would replace them.
        boolean loaded, loading;
        // Whether the active draft was typed on the lock screen (else it may hold private text).
        boolean activeLocked;
        // The worker can outlive the page that submitted the edit. Never retain a shade view.
        java.lang.ref.WeakReference<ShoalNotesPage> page = new java.lang.ref.WeakReference<>(null);

        ShoalNotesPage replacement(ShoalNotesPage sender) {
            ShoalNotesPage live = page.get();
            return live != null && live != sender && !live.released && live.drafts == this
                    && live.owner.equals(ShoalNotesStore.currentUser(live.getContext())) ? live : null;
        }

        Draft active = new Draft();
        ShoalNotes.Note pinning;
        long pinStamp;
        ShoalNotes.Note pinned;
        long pinnedStamp;
        // A second draft typed on the lock screen must not replace the private one on a switch.
        final java.util.ArrayDeque<Draft> stashed = new java.util.ArrayDeque<>();
    }

    // The shade can be recreated, and a single SystemUI instance can serve multiple users.
    private static final java.util.Map<Owner, Drafts> sByUser = new java.util.HashMap<>();
    private Drafts drafts = new Drafts();
    private Owner owner = Owner.NONE;
    private Context userContext;

    /** Set by "Unlock to read": the next open lands on this page (IchthysNotesViewModel.openNotesWhenShown). */
    private static long sOpenNotesUntil;
    private static Owner sOpenOwner = Owner.NONE;

    private final ShoalPanelView panel;
    private final ShoalNotesStore store;
    private final float density;
    private final Handler main = new Handler(Looper.getMainLooper());
    private final TextView title, count;
    private final View lockGlyph;
    private final ScrollView listScroll;
    private final LinearLayout list;
    private final LinearLayout foot;
    private final Composer composer;
    /** EmptyState: over the list in its slot, shown while there are no notes. */
    private final LinearLayout emptyView;
    private final TextView emptyMsg;
    private ShoalTheme t;
    private int[] tints;

    private List<ShoalNotes.Note> notes = new ArrayList<>();
    private boolean ready, locked, showing, released;
    private boolean lockKnown;
    private long heldId = -1, copiedId = -1;
    private ShoalNotes.Note pending;
    private long pendingAt;
    private ShoalNotes.Note restoring;
    private boolean undoFailed;
    private String clip, dismissedClip;
    private long clipStamp, dismissedStamp;
    private boolean lockedSaved;
    private boolean grid, actions = true, clipboardOn = true, time, colours = true;
    private int ticked, lockedPref;
    private boolean watchingPrefs;
    private Context prefsContext;
    private ContentObserver prefsObserver;
    private BroadcastReceiver lockReceiver;

    ShoalNotesPage(Context c, ShoalPanelView panel) {
        super(c);
        this.panel = panel;
        store = ShoalNotesStore.get(c);
        density = c.getResources().getDisplayMetrics().density;
        t = panel.theme;
        setOrientation(VERTICAL);
        // Children keep clipChildren (the default): with it off, the list's ScrollView (no padding, so no padding clip)
        // drew its content past its own bottom, under the composer once the keyboard shrank it (9.3.187).

        LinearLayout titleRow = new LinearLayout(c);
        titleRow.setOrientation(HORIZONTAL);
        titleRow.setGravity(Gravity.CENTER_VERTICAL);
        titleRow.setPadding(px(4), px(CARD_GAP), px(4), px(CARD_GAP));
        title = text(c, ShoalPanelLabels.text("Notes"), TITLE_SP, 700);
        titleRow.addView(title);
        count = text(c, "", 12f, 400);
        count.setTypeface(ShoalTheme.mono(400));
        LayoutParams clp = new LayoutParams(LayoutParams.WRAP_CONTENT, LayoutParams.WRAP_CONTENT);
        clp.setMarginStart(px(8));
        titleRow.addView(count, clp);
        titleRow.addView(new View(c), new LayoutParams(0, 1, 1f));
        lockGlyph = new GlyphView(c, ShoalNotesGlyphs.LOCK, 14f, () -> t.muted);
        titleRow.addView(lockGlyph, new LayoutParams(px(14), px(14)));
        addView(titleRow);

        listScroll = new ScrollView(c);
        listScroll.setVerticalScrollBarEnabled(false);
        listScroll.setOverScrollMode(OVER_SCROLL_NEVER);
        list = new LinearLayout(c);
        list.setOrientation(VERTICAL);
        listScroll.addView(list, new ScrollView.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT,
                ViewGroup.LayoutParams.WRAP_CONTENT));
        // The list's slot (IchthysNotesPage.kt listModifier = weight(1f)): the list, or EmptyState in its place.
        FrameLayout slot = new FrameLayout(c);
        slot.addView(listScroll, new FrameLayout.LayoutParams(LayoutParams.MATCH_PARENT, LayoutParams.MATCH_PARENT));
        // EmptyState: the pin, 14 dp, the line (14 sp on 20 sp, at most 230 dp wide), centred in the slot above a 40 dp
        // bottom padding (padding(bottom = 40.dp) + spacedBy(14.dp, CenterVertically)). The keyboard shrinks the slot
        // (imePadding) and the hint re-centres in what is left; anything that no longer fits is cut at the slot's edges.
        emptyView = new LinearLayout(c);
        emptyView.setOrientation(VERTICAL);
        emptyView.setGravity(Gravity.CENTER);
        emptyView.setPadding(0, 0, 0, px(40));
        emptyView.addView(new GlyphView(c, ShoalNotesGlyphs.PIN, 28f, () -> t.dotInactive),
                new LayoutParams(px(28), px(28)));
        emptyMsg = text(c, ShoalPanelLabels.text("Notes you pin here stay one swipe away, on every screen."), 14f, 400);
        emptyMsg.setGravity(Gravity.CENTER);
        emptyMsg.setMaxWidth(px(230));
        emptyMsg.setLineHeight(TypedValue.COMPLEX_UNIT_SP, 20f);
        LayoutParams mlp = new LayoutParams(LayoutParams.WRAP_CONTENT, LayoutParams.WRAP_CONTENT);
        mlp.topMargin = px(14);
        emptyView.addView(emptyMsg, mlp);
        emptyView.setVisibility(GONE);
        slot.addView(emptyView, new FrameLayout.LayoutParams(LayoutParams.MATCH_PARENT, LayoutParams.MATCH_PARENT));
        addView(slot, new LayoutParams(LayoutParams.MATCH_PARENT, 0, 1f));

        foot = new LinearLayout(c);
        foot.setOrientation(VERTICAL);
        foot.setPadding(0, 0, 0, px(CARD_GAP));
        addView(foot, new LayoutParams(LayoutParams.MATCH_PARENT, LayoutParams.WRAP_CONTENT));
        composer = new Composer(c);
        restyle();
    }

    private int px(float dp) {
        return Math.round(dp * density);
    }

    private TextView text(Context c, CharSequence s, float sp, int weight) {
        TextView v = new TextView(c);
        v.setText(s);
        v.setTextSize(TypedValue.COMPLEX_UNIT_SP, sp);
        v.setTypeface(ShoalTheme.text(weight));
        v.setIncludeFontPadding(false);
        return v;
    }

    void restyle() {
        t = panel.theme;
        tints = ShoalNotes.tints(t.accent);
        title.setTextColor(t.text);
        count.setTextColor(t.muted);
        composer.restyle();
        render();
    }

    private int mark(int tint) {
        if (colours && tint > 0 && tints != null && tint < tints.length) {
            return ShoalContrast.forGraphic(tints[tint], t.container);
        }
        return t.shoalAccentGraphic;
    }

    // --- lifecycle --------------------------------------------------------------------------------------------------

    /** The panel is open (listening): follow the store, the prefs and the lock state. */
    void setListening(boolean on) {
        if (on) {
            readLocked();
            watch(true);
            readPrefs();
            store.addListener(this);
            store.start();
        } else {
            store.removeListener(this);
            watch(false);
            setShowing(false);
            persist(drafts);
        }
    }

    void release() {
        released = true;
        setListening(false);
        main.removeCallbacksAndMessages(null);
    }

    /** The page is (or stopped being) on screen. Leaving drops the composer's focus and the window's key focus. */
    void setShowing(boolean on) {
        if (showing == on) return;
        showing = on;
        if (!on) {
            heldId = -1;
            composer.dropFocus();
            persist(drafts);
        } else {
            readLocked();
            if (!locked && clipboardOn) refreshClip();
        }
        render();
    }

    private void watch(boolean on) {
        watchingPrefs = on;
        if (!on) stopObservingPrefs();
        Context c = getContext();
        try {
            if (on && lockReceiver == null) {
                lockReceiver = new BroadcastReceiver() {
                    @Override
                    public void onReceive(Context ctx, Intent i) {
                        ShoalMediaDock.guarded(() -> {
                            if (lockReceiver != this || !watchingPrefs) return;
                            readLocked();
                            persist(drafts);
                            render();
                        });
                    }
                };
                IntentFilter f = new IntentFilter(Intent.ACTION_USER_PRESENT);
                f.addAction("android.intent.action.USER_SWITCHED");
                f.addAction(Intent.ACTION_SCREEN_OFF);
                f.addAction(Intent.ACTION_SCREEN_ON);
                f.addAction(Intent.ACTION_SHUTDOWN);
                c.registerReceiver(lockReceiver, f, Context.RECEIVER_NOT_EXPORTED);
            } else if (!on && lockReceiver != null) {
                c.unregisterReceiver(lockReceiver);
                lockReceiver = null;
            }
        } catch (Throwable e) {
            lockReceiver = null;
            Log.w(ShoalQs.TAG, "notes: lock receiver", e);
        }
    }

    private void stopObservingPrefs() {
        ContentObserver old = prefsObserver;
        Context c = prefsContext;
        prefsObserver = null;
        prefsContext = null;
        try {
            if (old != null) c.getContentResolver().unregisterContentObserver(old);
        } catch (Throwable e) {
            Log.w(ShoalQs.TAG, "notes: unregister preferences", e);
        }
    }

    // readLocked replaces userContext on an account change, even if an ID was reused.
    private void observePrefs() {
        if (!watchingPrefs || prefsContext == userContext) return;
        stopObservingPrefs();
        if (userContext == null) return;
        prefsContext = userContext;
        prefsObserver = new ContentObserver(main) {
            @Override
            public void onChange(boolean self) {
                ShoalMediaDock.guarded(() -> {
                    if (prefsObserver != this || !owner.equals(ShoalNotesStore.currentUser(getContext()))) return;
                    readPrefs();
                    render();
                });
            }
        };
        try {
            for (String k : new String[] {PREF_LAYOUT, PREF_ACTIONS, PREF_CLIPBOARD, PREF_TICKED, PREF_LOCKED,
                    PREF_TIME, PREF_COLOURS}) {
                prefsContext.getContentResolver().registerContentObserver(Settings.System.getUriFor(k), false, prefsObserver);
            }
        } catch (Throwable e) {
            stopObservingPrefs();
            Log.w(ShoalQs.TAG, "notes: observe preferences", e);
        }
    }

    private int sys(String key, int def) {
        try {
            return Settings.System.getInt(userContext.getContentResolver(), key, def);
        } catch (Throwable e) {
            return def;
        }
    }

    private void readPrefs() {
        observePrefs();
        grid = sys(PREF_LAYOUT, 0) == 1;
        actions = sys(PREF_ACTIONS, 1) != 0;
        clipboardOn = sys(PREF_CLIPBOARD, 1) != 0;
        ticked = sys(PREF_TICKED, 0);
        lockedPref = sys(PREF_LOCKED, 0);
        time = sys(PREF_TIME, 0) != 0;
        colours = sys(PREF_COLOURS, 1) != 0;
    }

    /** IchthysNotesViewModel.isDeviceEntered: false while the keyguard is up. Stashes / restores the draft. */
    private void readLocked() {
        Owner user = ShoalNotesStore.currentUser(getContext());
        boolean changed = !owner.equals(user) || userContext == null;
        if (changed) {
            if (owner.id >= 0) composer.dropFocus();
            userContext = ShoalNotesStore.userContext(getContext(), user);
            owner = userContext != null ? user : Owner.NONE;
            if (owner.id >= 0) sByUser.keySet().removeIf(k -> k.id == owner.id && !k.equals(owner));
            restoring = null;
            undoFailed = false;
            drafts = owner.id < 0 ? new Drafts() : sByUser.computeIfAbsent(owner, k -> new Drafts());
            drafts.owner = owner;
            drafts.page = new java.lang.ref.WeakReference<>(this);
            notes = new ArrayList<>();
            ready = lockedSaved = false;
            heldId = copiedId = -1;
            pending = null;
            clip = dismissedClip = null;
            readPrefs();
        }
        // An unavailable keyguard cannot authorize even the optional lock-screen view.
        boolean l = true;
        lockKnown = false;
        try {
            KeyguardManager km = userContext == null ? null : userContext.getSystemService(KeyguardManager.class);
            if (km != null) {
                l = km.isKeyguardLocked();
                lockKnown = true;
            }
        } catch (Throwable e) {
            Log.w(ShoalQs.TAG, "notes: keyguard unavailable", e);
        }
        // A recreated page can inherit a stashed draft on its first unlocked read.
        if (!changed && l == locked && (l || drafts.stashed.isEmpty() || !drafts.active.isEmpty())) return;
        locked = l;
        if (locked) {
            pending = null;
            heldId = -1;
            if (!drafts.active.isEmpty()) {
                drafts.stashed.push(drafts.active);
                drafts.active = new Draft();
            }
        } else if (!drafts.stashed.isEmpty() && drafts.active.isEmpty()) {
            drafts.active = drafts.stashed.pop();
        }
        drafts.activeLocked = locked;
        composer.load();
    }

    // --- unconfirmed text ---------------------------------------------------------------------------------------------

    private void loadDrafts() {
        Drafts d = drafts;
        if (d.loaded || d.loading || d.owner.id < 0) return;
        d.loading = true;
        store.loadDrafts(d.owner, saved -> adopt(d, saved));
    }

    /** The kept drafts join what was typed meanwhile; private ones stay aside while the phone is locked. */
    private void adopt(Drafts d, List<ShoalNotesStore.SavedDraft> saved) {
        d.loading = false;
        if (saved == null || d.loaded) return;
        d.loaded = true;
        ShoalNotesPage live = d.page.get();
        if (live != null && (live.released || live.drafts != d)) live = null;
        if (live != null) live.readLocked();
        boolean unlocked = live != null && !live.locked;
        for (ShoalNotesStore.SavedDraft s : saved) {
            Draft x = new Draft();
            x.text = s.text;
            x.tint = s.tint;
            x.pinned = s.pinned;
            x.original = s.original;
            if (s.original != null) {
                x.editingId = s.original.id;
                x.editingCreatedAt = s.original.createdAt;
                x.editingOnLock = s.original.onLock;
            }
            if (s.lockScreen && d.active.isEmpty()) {
                d.active = x;
                d.activeLocked = !unlocked;
            } else {
                d.stashed.push(x);
            }
        }
        if (unlocked && d.active.isEmpty() && !d.stashed.isEmpty()) {
            d.active = d.stashed.pop();
            d.activeLocked = false;
        }
        persist(d);
        if (live != null) {
            live.composer.load();
            live.render();
        }
    }

    /** The text has settled (focus, page, shade, screen, shutdown, Done, discard): hand it to the store. */
    private void persist(Drafts d) {
        if (!d.loaded) return;
        ArrayList<ShoalNotesStore.SavedDraft> out = new ArrayList<>();
        for (java.util.Iterator<Draft> i = d.stashed.descendingIterator(); i.hasNext();) keep(out, i.next(), false);
        keep(out, d.active, d.activeLocked);
        store.saveDrafts(d.owner, out);
    }

    private static void keep(List<ShoalNotesStore.SavedDraft> out, Draft d, boolean lockScreen) {
        if (d.isEmpty() || !(d.hasChanges() || d.submitting != null)) return;
        ShoalNotesStore.SavedDraft s = new ShoalNotesStore.SavedDraft();
        s.text = d.text;
        s.tint = d.tint;
        s.pinned = d.pinned;
        s.lockScreen = lockScreen;
        s.original = d.original;
        s.newer = () -> d.lastSaved;
        out.add(s);
    }

    @Override
    public void onNotes(Owner user, List<ShoalNotes.Note> n, boolean r) {
        readLocked();
        if (user.id >= 0 && user.equals(owner)) {
            notes = n;
            ready = r;
            if (r) loadDrafts();
        }
        render();
    }

    // --- rendering --------------------------------------------------------------------------------------------------

    private void render() {
        if (released) return;
        try {
            count.setText(notes.isEmpty() ? "" : String.valueOf(notes.size()));
            count.setVisibility(!lockKnown || ShoalNotes.hidePage(locked, lockedPref) || notes.isEmpty() ? GONE : VISIBLE);
            lockGlyph.setVisibility(locked ? VISIBLE : GONE);
            renderList();
            renderFoot();
        } catch (Throwable e) {
            Log.e(ShoalQs.TAG, "notes: render", e);
        }
    }

    private void renderList() {
        list.removeAllViews();
        emptyView.setVisibility(GONE);
        boolean hide = !lockKnown || ShoalNotes.hidePage(locked, lockedPref);
        if (hide || (locked && !ready)) return;
        Context c = getContext();
        if (notes.isEmpty()) {
            // Show a general policy, independent of whether any legacy file exists. Use the
            // scrollable list so a long translation still fits with a large font or keyboard.
            if (ready && !locked && ShoalNotesStore.sharesStorage(owner)) {
                TextView notice = text(c,
                        ShoalPanelLabels.text("Older notes stay separate if we can’t verify who owns them."), 14f, 400);
                notice.setTextColor(t.muted);
                list.addView(notice);
                return;
            }
            emptyMsg.setTextColor(t.muted);
            emptyView.setVisibility(VISIBLE);
            return;
        }
        if (grid) {
            LinearLayout row = new LinearLayout(c);
            row.setOrientation(HORIZONTAL);
            LinearLayout left = new LinearLayout(c), right = new LinearLayout(c);
            left.setOrientation(VERTICAL);
            right.setOrientation(VERTICAL);
            LayoutParams l = new LayoutParams(0, LayoutParams.WRAP_CONTENT, 1f);
            l.setMarginEnd(px(CARD_GAP / 2));
            LayoutParams r = new LayoutParams(0, LayoutParams.WRAP_CONTENT, 1f);
            r.setMarginStart(px(CARD_GAP / 2));
            row.addView(left, l);
            row.addView(right, r);
            // staggered: each card goes to the shorter column (an estimate by lines, as nothing is measured yet)
            int lh = 0, rh = 0;
            for (ShoalNotes.Note n : notes) {
                int h = 2 + Math.min(n.lines().size(), ShoalNotes.GRID_MAX_BODY_LINES + ShoalNotes.GRID_MAX_ITEMS);
                LinearLayout col = lh <= rh ? left : right;
                if (col == left) lh += h; else rh += h;
                addCard(col, n);
            }
            list.addView(row);
        } else {
            for (ShoalNotes.Note n : notes) addCard(list, n);
        }
    }

    private void addCard(LinearLayout into, ShoalNotes.Note n) {
        View card = ShoalNotes.readable(n, locked) ? new Card(getContext(), n) : lockedCard(n);
        LayoutParams lp = new LayoutParams(LayoutParams.MATCH_PARENT, LayoutParams.WRAP_CONTENT);
        lp.bottomMargin = px(CARD_GAP);
        into.addView(card, lp);
    }

    private GradientDrawable surface(int border, float radiusDp) {
        GradientDrawable g = new GradientDrawable();
        g.setCornerRadius(px(radiusDp));
        g.setColor(t.track);
        g.setStroke(Math.max(1, px(1)), border);
        return g;
    }

    /** The foot's rows above the composer are rebuilt; the composer itself stays (it may hold focus and the IME). */
    private void renderFoot() {
        for (int i = foot.getChildCount() - 1; i >= 0; i--) {
            if (foot.getChildAt(i) != composer) foot.removeViewAt(i);
        }
        if (composer.getParent() == null) {
            foot.addView(composer, new LayoutParams(LayoutParams.MATCH_PARENT, LayoutParams.WRAP_CONTENT));
        }
        Context c = getContext();
        boolean hide = !lockKnown || ShoalNotes.hidePage(locked, lockedPref);
        if (clip != null && !locked && clipboardOn && !hide) footAdd(clipRow(c));
        if (pending != null && !locked && SystemClock.uptimeMillis() - pendingAt < ShoalNotes.UNDO_MILLIS) {
            footAdd(new UndoStrip(c));
        }
        if (lockedSaved) {
            TextView q = text(c, ShoalPanelLabels.text("Pinned · unlock to read"), 12f, 400);
            q.setTypeface(ShoalTheme.mono(400));
            q.setTextColor(t.muted);
            q.setGravity(Gravity.CENTER);
            footAdd(q);
        }
        if (locked) footAdd(unlockPill(c));
        boolean show = ready && !hide;
        if (!show) composer.dropFocus();
        composer.setVisibility(show ? VISIBLE : GONE);
        LayoutParams clp = (LayoutParams) composer.getLayoutParams();
        clp.topMargin = foot.getChildCount() > 1 ? px(CARD_GAP) : 0;
        composer.setLayoutParams(clp);
    }

    /** A row above the composer. */
    private void footAdd(View v) {
        LayoutParams lp = new LayoutParams(LayoutParams.MATCH_PARENT, LayoutParams.WRAP_CONTENT);
        int at = foot.indexOfChild(composer);
        if (at > 0) lp.topMargin = px(CARD_GAP);
        foot.addView(v, at, lp);
    }

    // --- the cards ----------------------------------------------------------------------------------------------------

    private static final int A_PIN = 0, A_COPY = 1, A_SHARE = 2, A_ON_LOCK = 3, A_DELETE = 4;

    private final class Card extends LinearLayout {
        Card(Context c, ShoalNotes.Note n) {
            super(c);
            setOrientation(VERTICAL);
            boolean held = heldId == n.id, editing = drafts.active.editingId == n.id;
            setAlpha(heldId >= 0 && !held ? 0.4f : 1f);
            int mark = mark(n.tint);
            LinearLayout box = new LinearLayout(c);
            box.setOrientation(VERTICAL);
            box.setBackground(surface(held || editing ? t.shoalAccentGraphic : t.hairline, CARD_RADIUS));
            box.setPadding(px(grid ? 14 : CARD_PAD_H), px(CARD_PAD_V), px(grid ? 14 : CARD_PAD_H), px(CARD_PAD_V));
            box.setOnClickListener(v -> ShoalMediaDock.guarded(() -> {
                if (heldId >= 0) heldId = -1;
                else if (!locked) edit(n);
                render();
            }));
            box.setOnLongClickListener(v -> {
                ShoalMediaDock.guarded(() -> {
                    if (locked || !currentCard(n)) return;
                    v.performHapticFeedback(HapticFeedbackConstants.LONG_PRESS);
                    heldId = heldId == n.id ? -1 : n.id;
                    render();
                });
                return true;
            });

            LinearLayout head = new LinearLayout(c);
            head.setOrientation(HORIZONTAL);
            LinearLayout texts = new LinearLayout(c);
            texts.setOrientation(VERTICAL);
            head.addView(texts, new LayoutParams(0, LayoutParams.WRAP_CONTENT, 1f));
            String title = n.title();
            boolean dot = colours && n.tint > 0;
            if (title != null) {
                LinearLayout tr = new LinearLayout(c);
                tr.setGravity(Gravity.CENTER_VERTICAL);
                if (dot) tr.addView(tintDot(c, mark), dotParams());
                TextView tv = text(c, title, grid ? 14f : CARD_TITLE_SP, 600);
                tv.setTextColor(t.text);
                tv.setMaxLines(2);
                tv.setEllipsize(TextUtils.TruncateAt.END);
                tr.addView(tv);
                texts.addView(tr);
            }
            List<String> body = n.bodyLines();
            if (!body.isEmpty()) {
                LinearLayout br = new LinearLayout(c);
                if (title == null && dot) {
                    View d = tintDot(c, mark);
                    LayoutParams dp = dotParams();
                    dp.topMargin = px(7);
                    br.addView(d, dp);
                }
                TextView bt = entityText(c, body, mark, n);
                br.addView(bt);
                LayoutParams blp = new LayoutParams(LayoutParams.MATCH_PARENT, LayoutParams.WRAP_CONTENT);
                if (texts.getChildCount() > 0) blp.topMargin = px(4);
                texts.addView(br, blp);
            }
            if (n.pinned || n.onLock) {
                LinearLayout glyphs = new LinearLayout(c);
                glyphs.setGravity(Gravity.CENTER_VERTICAL);
                if (n.onLock) {
                    GlyphView e = new GlyphView(c, ShoalNotesGlyphs.EYE, 14f, () -> t.muted);
                    e.setContentDescription(ShoalPanelLabels.text("Readable on the lock screen"));
                    glyphs.addView(e, new LayoutParams(px(14), px(14)));
                }
                if (n.pinned) {
                    GlyphView p = new GlyphView(c, ShoalNotesGlyphs.PIN, 13f, () -> mark);
                    p.setContentDescription(ShoalPanelLabels.text("Pinned"));
                    LayoutParams plp = new LayoutParams(px(13), px(13));
                    plp.setMarginStart(px(6));
                    glyphs.addView(p, plp);
                }
                LayoutParams glp = new LayoutParams(LayoutParams.WRAP_CONTENT, LayoutParams.WRAP_CONTENT);
                glp.setMarginStart(px(8));
                head.addView(glyphs, glp);
            }
            box.addView(head);

            List<ShoalNotes.Item> items = n.items();
            if (!items.isEmpty()) {
                List<ShoalNotes.Item> ordered = ShoalNotes.shownItems(items, ticked);
                int fit = ShoalNotes.fitItems(ordered.size(), grid ? ShoalNotes.GRID_MAX_ITEMS : ShoalNotes.MAX_ITEMS);
                for (int i = 0; i < fit; i++) box.addView(itemRow(c, n, ordered.get(i), mark));
                if (fit < ordered.size()) {
                    TextView more = text(c, "+" + (ordered.size() - fit), LABEL_SP, 400);
                    more.setTypeface(ShoalTheme.mono(400));
                    more.setTextColor(t.muted);
                    more.setPaddingRelative(px(26), px(2), 0, 0);
                    box.addView(more);
                }
            }
            boolean progress = !items.isEmpty(), copied = copiedId == n.id;
            if (progress || time || copied) {
                LinearLayout row = new LinearLayout(c);
                row.setGravity(Gravity.CENTER_VERTICAL);
                row.setPadding(0, px(6), 0, 0);
                if (progress) {
                    row.addView(new Ring(c, n.doneCount(), items.size(), mark), new LayoutParams(px(14), px(14)));
                    TextView pt = text(c, n.doneCount() + "/" + items.size(), LABEL_SP, 400);
                    pt.setTypeface(ShoalTheme.mono(400));
                    pt.setTextColor(t.muted);
                    pt.setPaddingRelative(px(6), 0, 0, 0);
                    row.addView(pt);
                }
                row.addView(new View(c), new LayoutParams(0, 1, 1f));
                if (copied) {
                    row.addView(new GlyphView(c, ShoalNotesGlyphs.CHECK, 12f, () -> mark), new LayoutParams(px(12), px(12)));
                    TextView ct = text(c, ShoalPanelLabels.text("Copied"), LABEL_SP, 400);
                    ct.setTypeface(ShoalTheme.mono(400));
                    ct.setTextColor(mark);
                    ct.setPaddingRelative(px(4), 0, 0, 0);
                    row.addView(ct);
                } else if (time) {
                    TextView tt = text(c, DateUtils.getRelativeTimeSpanString(n.updatedAt, System.currentTimeMillis(),
                            DateUtils.MINUTE_IN_MILLIS, DateUtils.FORMAT_ABBREV_RELATIVE), LABEL_SP, 400);
                    tt.setTypeface(ShoalTheme.mono(400));
                    tt.setTextColor(t.muted);
                    row.addView(tt);
                }
                box.addView(row);
            }
            addView(box);
            if (held && !locked) {
                LayoutParams alp = new LayoutParams(LayoutParams.MATCH_PARENT, LayoutParams.WRAP_CONTENT);
                alp.topMargin = px(8);
                addView(actionsRow(c, n), alp);
            }
        }
    }

    private LayoutParams dotParams() {
        LayoutParams lp = new LayoutParams(px(7), px(7));
        lp.setMarginEnd(px(8));
        return lp;
    }

    private View tintDot(Context c, int color) {
        View v = new View(c);
        GradientDrawable g = new GradientDrawable();
        g.setShape(GradientDrawable.OVAL);
        g.setColor(color);
        v.setBackground(g);
        return v;
    }

    /** EntityText: the body with its codes, numbers, links and emails as marked, tappable spans. */
    private TextView entityText(Context c, List<String> lines, int mark, ShoalNotes.Note n) {
        StringBuilder sb = new StringBuilder();
        ArrayList<int[]> spans = new ArrayList<>();
        ArrayList<ShoalNotes.Entity> ents = new ArrayList<>();
        for (int i = 0; i < lines.size(); i++) {
            int start = sb.length();
            String line = lines.get(i);
            sb.append(line);
            if (actions) {
                for (ShoalNotes.Entity e : ShoalNotes.detect(line, Patterns.WEB_URL, Patterns.EMAIL_ADDRESS)) {
                    spans.add(new int[] {start + e.start, start + e.end});
                    ents.add(e);
                }
            }
            if (i < lines.size() - 1) sb.append('\n');
        }
        SpannableString s = new SpannableString(sb);
        for (int i = 0; i < ents.size(); i++) {
            ShoalNotes.Entity e = ents.get(i);
            int[] r = spans.get(i);
            boolean mono = e.kind == ShoalNotes.E_CODE || e.kind == ShoalNotes.E_PHONE;
            s.setSpan(new ClickableSpan() {
                @Override
                public void onClick(View w) {
                    ShoalMediaDock.guarded(() -> act(e, n, w));
                }

                @Override
                public void updateDrawState(TextPaint tp) {
                    tp.setColor(mark);
                    tp.setUnderlineText(true);
                }
            }, r[0], r[1], Spanned.SPAN_EXCLUSIVE_EXCLUSIVE);
            if (mono) s.setSpan(new TypefaceSpan(ShoalTheme.mono(500)), r[0], r[1], Spanned.SPAN_EXCLUSIVE_EXCLUSIVE);
        }
        TextView tv = text(c, s, grid ? 13.5f : TEXT_SP, 400);
        tv.setTextColor(t.body);
        tv.setLineSpacing(0f, 1.2f);
        tv.setMaxLines(grid ? ShoalNotes.GRID_MAX_BODY_LINES : ShoalNotes.MAX_BODY_LINES);
        tv.setEllipsize(TextUtils.TruncateAt.END);
        // a tap on a span acts; anywhere else it is the card's (LinkMovementMethod would take every tap)
        tv.setOnTouchListener((v, ev) -> spanTouch((TextView) v, ev));
        return tv;
    }

    private static boolean spanTouch(TextView v, MotionEvent ev) {
        int a = ev.getActionMasked();
        if (a != MotionEvent.ACTION_UP && a != MotionEvent.ACTION_DOWN) return false;
        Layout l = v.getLayout();
        CharSequence text = v.getText();
        if (l == null || !(text instanceof Spanned)) return false;
        int x = (int) ev.getX() - v.getTotalPaddingLeft() + v.getScrollX();
        int y = (int) ev.getY() - v.getTotalPaddingTop() + v.getScrollY();
        if (y < 0 || y >= l.getHeight()) return false;
        int line = l.getLineForVertical(y);
        // The nearest caret can belong to a link even far outside a short line.
        if (x < l.getLineLeft(line) || x > l.getLineRight(line)) return false;
        int off = l.getOffsetForHorizontal(line, x);
        ClickableSpan[] hit = ((Spanned) text).getSpans(off, off, ClickableSpan.class);
        if (hit.length == 0) return false;
        if (a == MotionEvent.ACTION_UP) hit[0].onClick(v);
        return true;
    }

    private View itemRow(Context c, ShoalNotes.Note n, ShoalNotes.Item item, int mark) {
        LinearLayout row = new LinearLayout(c);
        row.setGravity(Gravity.CENTER_VERTICAL);
        row.setMinimumHeight(px(ITEM_HEIGHT));
        CheckBox box = new CheckBox(c, item.done, mark);
        box.setContentDescription(ShoalPanelLabels.text("Tick"));
        box.setOnClickListener(v -> ShoalMediaDock.guarded(() -> {
            if (!currentCard(n)) return;
            v.performHapticFeedback(item.done ? HapticFeedbackConstants.TOGGLE_OFF : HapticFeedbackConstants.TOGGLE_ON);
            store.update(owner, n.id, x -> x.withItemDone(item.line, !item.done, System.currentTimeMillis()));
        }));
        row.addView(box, new LayoutParams(px(ITEM_HEIGHT), px(ITEM_HEIGHT)));
        TextView tv = text(c, item.text, grid ? 13.5f : TEXT_SP, 400);
        tv.setTextColor(item.done ? t.muted : t.body);
        tv.setSingleLine(true);
        tv.setEllipsize(TextUtils.TruncateAt.END);
        if (item.done) tv.setPaintFlags(tv.getPaintFlags() | Paint.STRIKE_THRU_TEXT_FLAG);
        LayoutParams tlp = new LayoutParams(0, LayoutParams.WRAP_CONTENT, 1f);
        tlp.setMarginStart(px(grid ? 8 : 10));
        row.addView(tv, tlp);
        return row;
    }

    private View actionsRow(Context c, ShoalNotes.Note n) {
        LinearLayout row = new LinearLayout(c);
        row.setOrientation(HORIZONTAL);
        int[][] spec = {
            {A_PIN, ShoalNotesGlyphs.PIN}, {A_COPY, ShoalNotesGlyphs.COPY}, {A_SHARE, ShoalNotesGlyphs.SHARE},
            {A_ON_LOCK, ShoalNotesGlyphs.EYE}, {A_DELETE, ShoalNotesGlyphs.TRASH},
        };
        String[] labels = {
            n.pinned ? ShoalPanelLabels.text("Unpin") : ShoalPanelLabels.text("Pin"),
            ShoalPanelLabels.text("Copy"), ShoalPanelLabels.text("Share"),
            n.onLock ? ShoalPanelLabels.text("Hide locked") : ShoalPanelLabels.text("On lock"),
            ShoalPanelLabels.text("Delete")
        };
        for (int i = 0; i < spec.length; i++) {
            final int action = spec[i][0];
            boolean active = (action == A_PIN && n.pinned) || (action == A_ON_LOCK && n.onLock);
            LinearLayout b = new LinearLayout(c);
            b.setOrientation(VERTICAL);
            b.setGravity(Gravity.CENTER_HORIZONTAL);
            b.setPadding(0, px(2), 0, px(2));
            FrameLayout circle = new FrameLayout(c);
            GradientDrawable g = new GradientDrawable();
            g.setShape(GradientDrawable.OVAL);
            g.setColor(active ? t.accent : t.track);
            if (!active) g.setStroke(Math.max(1, px(1)), t.hairline);
            circle.setBackground(g);
            int glyph = spec[i][1];
            circle.addView(new GlyphView(c, glyph, 17f, () -> active ? t.onAccentToken : t.text),
                    new FrameLayout.LayoutParams(px(17), px(17), Gravity.CENTER));
            b.addView(circle, new LayoutParams(px(ACTION), px(ACTION)));
            TextView l = text(c, labels[i], LABEL_SP, 400);
            l.setTextColor(t.body);
            l.setMaxLines(2);
            l.setGravity(Gravity.CENTER_HORIZONTAL);
            l.setEllipsize(TextUtils.TruncateAt.END);
            LayoutParams llp = new LayoutParams(LayoutParams.WRAP_CONTENT, LayoutParams.WRAP_CONTENT);
            llp.topMargin = px(5);
            b.addView(l, llp);
            b.setContentDescription(labels[i]);
            b.setOnClickListener(v -> ShoalMediaDock.guarded(() -> cardAction(v, n, action)));
            row.addView(b, new LayoutParams(0, LayoutParams.WRAP_CONTENT, 1f));
        }
        return row;
    }

    private void cardAction(View v, ShoalNotes.Note n, int action) {
        if (locked || !currentCard(n)) return;
        heldId = -1;
        long now = System.currentTimeMillis();
        switch (action) {
            case A_PIN:
                v.performHapticFeedback(HapticFeedbackConstants.TOGGLE_ON);
                store.update(owner, n.id, x -> x.withPinned(!x.pinned, now));
                break;
            case A_COPY:
                copy(n.text, n.id, v);
                break;
            case A_SHARE:
                Intent send = new Intent(Intent.ACTION_SEND).setType("text/plain").putExtra(Intent.EXTRA_TEXT, n.text);
                if (n.title() != null) send.putExtra(Intent.EXTRA_SUBJECT, n.title());
                start(Intent.createChooser(send, null));
                break;
            case A_ON_LOCK:
                store.update(owner, n.id, x -> x.withOnLock(!x.onLock));
                break;
            default:
                v.performHapticFeedback(HapticFeedbackConstants.GESTURE_END);
                remove(n);
                break;
        }
        render();
    }

    private View lockedCard(ShoalNotes.Note n) {
        Context c = getContext();
        LinearLayout box = new LinearLayout(c);
        box.setOrientation(VERTICAL);
        box.setBackground(surface(t.hairline, CARD_RADIUS));
        box.setPadding(px(CARD_PAD_H), px(15), px(CARD_PAD_H), px(15));
        box.setContentDescription(ShoalPanelLabels.text("Note, unlock to read"));
        box.setOnClickListener(v -> ShoalMediaDock.guarded(this::unlockToOpen));
        float[] widths = ShoalNotes.lockedBars(n.id);
        int mark = ShoalColor.withAlpha(mark(n.tint), 0.6f);
        for (int i = 0; i < widths.length; i++) {
            LinearLayout row = new LinearLayout(c);
            row.setGravity(Gravity.CENTER_VERTICAL);
            if (i == 0 && colours && n.tint > 0) row.addView(tintDot(c, mark), dotParams());
            Bar bar = new Bar(c, widths[i]);
            row.addView(bar, new LayoutParams(0, px(BAR_HEIGHT), 1f));
            if (i == 0 && n.pinned) {
                LayoutParams plp = new LayoutParams(px(13), px(13));
                plp.setMarginStart(px(8));
                row.addView(new GlyphView(c, ShoalNotesGlyphs.PIN, 13f, () -> mark), plp);
            }
            LayoutParams rlp = new LayoutParams(LayoutParams.MATCH_PARENT, LayoutParams.WRAP_CONTENT);
            if (i > 0) rlp.topMargin = px(9);
            box.addView(row, rlp);
        }
        return box;
    }

    // --- the foot -----------------------------------------------------------------------------------------------------

    private View clipRow(Context c) {
        LinearLayout row = new LinearLayout(c) {
            private final Paint dash = new Paint(Paint.ANTI_ALIAS_FLAG);
            private final RectF r = new RectF();

            @Override
            protected void dispatchDraw(Canvas canvas) {
                dash.setStyle(Paint.Style.STROKE);
                dash.setStrokeWidth(Math.max(1f, density));
                dash.setColor(t.dotInactive);
                dash.setPathEffect(new DashPathEffect(new float[] {10f, 7f}, 0f));
                float h = dash.getStrokeWidth() / 2f;
                r.set(h, h, getWidth() - h, getHeight() - h);
                canvas.drawRoundRect(r, px(CARD_RADIUS), px(CARD_RADIUS), dash);
                super.dispatchDraw(canvas);
            }
        };
        row.setWillNotDraw(false);
        row.setGravity(Gravity.CENTER_VERTICAL);
        row.setPaddingRelative(px(16), px(10), px(6), px(10));
        row.setOnClickListener(v -> pinClip(v));
        row.addView(new GlyphView(c, ShoalNotesGlyphs.CLIPBOARD, 18f, () -> t.shoalAccentGraphic),
                new LayoutParams(px(18), px(18)));
        LinearLayout texts = new LinearLayout(c);
        texts.setOrientation(VERTICAL);
        TextView label = text(c, ShoalPanelLabels.text("Clipboard"), LABEL_SP, 400);
        label.setTypeface(ShoalTheme.mono(400));
        label.setTextColor(t.muted);
        TextView body = text(c, clip.replace('\n', ' '), 14f, 400);
        body.setTextColor(t.body);
        body.setSingleLine(true);
        body.setEllipsize(TextUtils.TruncateAt.END);
        texts.addView(label);
        texts.addView(body);
        LayoutParams tlp = new LayoutParams(0, LayoutParams.WRAP_CONTENT, 1f);
        tlp.setMarginStart(px(10));
        tlp.setMarginEnd(px(10));
        row.addView(texts, tlp);
        TextView pin = pill(c, ShoalPanelLabels.text("Pin"), true);
        pin.setOnClickListener(this::pinClip);
        row.addView(pin, new LayoutParams(LayoutParams.WRAP_CONTENT, px(32)));
        FrameLayout x = new FrameLayout(c);
        x.addView(new GlyphView(c, ShoalNotesGlyphs.CLOSE, 16f, () -> t.muted),
                new FrameLayout.LayoutParams(px(16), px(16), Gravity.CENTER));
        x.setContentDescription(ShoalPanelLabels.text("Dismiss"));
        x.setOnClickListener(v -> ShoalMediaDock.guarded(() -> {
            dismissedStamp = clipStamp;
            dismissedClip = clip;
            clip = null;
            render();
        }));
        row.addView(x, new LayoutParams(px(32), px(32)));
        return row;
    }

    private TextView pill(Context c, String label, boolean filled) {
        TextView p = text(c, label, 13f, 600);
        p.setGravity(Gravity.CENTER);
        p.setPadding(px(14), 0, px(14), 0);
        GradientDrawable g = new GradientDrawable();
        g.setCornerRadius(px(16));
        if (filled) {
            g.setColor(t.accent);
            p.setTextColor(t.onAccentToken);
        } else {
            g.setStroke(Math.max(1, px(1)), t.shoalAccentGraphic);
            p.setTextColor(t.shoalAccentGraphic);
        }
        p.setBackground(g);
        return p;
    }

    private final class UndoStrip extends LinearLayout {
        private final Paint line = new Paint();

        UndoStrip(Context c) {
            super(c);
            setWillNotDraw(false);
            setGravity(Gravity.CENTER_VERTICAL);
            setMinimumHeight(px(ACTION));
            setBackground(surface(t.hairline, ACTION / 2f));
            setPaddingRelative(px(16), 0, px(6), 0);
            TextView msg = text(c, undoFailed ? ShoalPanelLabels.text("Could not save. Try again.")
                    : ShoalPanelLabels.format("Removed “%1$s”", pending.summary()), 13.5f, 400);
            msg.setTextColor(t.body);
            msg.setSingleLine(true);
            msg.setEllipsize(TextUtils.TruncateAt.END);
            addView(msg, new LayoutParams(0, LayoutParams.WRAP_CONTENT, 1f));
            TextView undo = pill(c, ShoalPanelLabels.text("Undo"), false);
            ShoalNotes.Note removed = pending;
            undo.setOnClickListener(v -> ShoalMediaDock.guarded(() -> {
                restore(removed, v);
            }));
            LayoutParams ulp = new LayoutParams(LayoutParams.WRAP_CONTENT, px(32));
            ulp.setMarginStart(px(10));
            addView(undo, ulp);
        }

        @Override
        protected void onDraw(Canvas canvas) {
            super.onDraw(canvas);
            float f = 1f - Math.min(1f, (SystemClock.uptimeMillis() - pendingAt) / (float) ShoalNotes.UNDO_MILLIS);
            line.setColor(ShoalColor.withAlpha(t.shoalAccentGraphic, 0.8f));
            canvas.drawRect(0, getHeight() - px(2), getWidth() * f, getHeight(), line);
            if (f > 0f) postInvalidateOnAnimation();
        }
    }

    private View unlockPill(Context c) {
        LinearLayout p = new LinearLayout(c);
        p.setGravity(Gravity.CENTER);
        p.setMinimumHeight(px(40));
        GradientDrawable g = new GradientDrawable();
        g.setCornerRadius(px(20));
        g.setStroke(Math.max(1, px(1)), t.hairline);
        p.setBackground(g);
        p.addView(new GlyphView(c, ShoalNotesGlyphs.LOCK, 14f, () -> t.body), new LayoutParams(px(14), px(14)));
        TextView l = text(c, ShoalPanelLabels.text("Unlock to read"), 13f, 600);
        l.setTextColor(t.body);
        LayoutParams llp = new LayoutParams(LayoutParams.WRAP_CONTENT, LayoutParams.WRAP_CONTENT);
        llp.setMarginStart(px(9));
        p.addView(l, llp);
        p.setOnClickListener(v -> ShoalMediaDock.guarded(this::unlockToOpen));
        return p;
    }

    // --- actions ------------------------------------------------------------------------------------------------------

    /** A detached card may still deliver a click after a store refresh or user switch. */
    private boolean currentCard(ShoalNotes.Note n) {
        if (released || !showing || !lockKnown || ShoalNotes.hidePage(locked, lockedPref)
                || !ShoalNotes.readable(n, locked) || !owner.equals(ShoalNotesStore.currentUser(getContext())))
            return false;
        for (ShoalNotes.Note current : notes) if (current == n) return true;
        return false;
    }

    private void edit(ShoalNotes.Note n) {
        if (locked || !currentCard(n)) return;
        // A card tap is not a discard. Refocus without reloading the field or losing its cursor.
        if (drafts.active.hasChanges() || n.equals(drafts.active.original)) {
            composer.focus();
            // Another note was asked for: say why it does not open.
            if (n.id != drafts.active.editingId) composer.unfinished();
            return;
        }
        Draft d = new Draft();
        d.original = n;
        d.text = n.text;
        d.tint = n.tint;
        d.pinned = n.pinned;
        d.editingId = n.id;
        d.editingCreatedAt = n.createdAt;
        d.editingOnLock = n.onLock;
        drafts.active = d;
        composer.load();
        composer.focus();
    }

    /** remove (IchthysNotesViewModel.kt): off the page and out of the store now; Undo for 5 s puts it back. */
    private void remove(ShoalNotes.Note n) {
        Drafts source = drafts;
        Draft draft = drafts.active;
        String text = draft.text;
        store.remove(owner, n.id, ok -> {
            if (!ok || source != drafts || locked) return;
            if (drafts.active == draft && draft.editingId == n.id && text.equals(draft.text)) {
                drafts.active = new Draft();
                composer.load();
                persist(source);
            }
            if (released || locked) return;
            pending = n;
            undoFailed = false;
            pendingAt = SystemClock.uptimeMillis();
            main.removeCallbacks(undoTimeout);
            main.postDelayed(undoTimeout, ShoalNotes.UNDO_MILLIS);
            render();
        });
    }

    private void restore(ShoalNotes.Note n, View v) {
        if (released || locked || pending != n || restoring == n) return;
        restoring = n;
        main.removeCallbacks(undoTimeout);
        store.insert(owner, n, ok -> {
            if (restoring != n) return;
            restoring = null;
            if (released || locked || pending != n) return;
            if (ok) {
                pending = null;
                v.performHapticFeedback(HapticFeedbackConstants.CONFIRM);
            } else {
                undoFailed = true;
                pendingAt = SystemClock.uptimeMillis();
                main.postDelayed(undoTimeout, ShoalNotes.UNDO_MILLIS);
            }
            render();
        });
    }

    private final Runnable undoTimeout = () -> ShoalMediaDock.guarded(() -> {
        if (pending != null && SystemClock.uptimeMillis() - pendingAt >= ShoalNotes.UNDO_MILLIS) {
            pending = null;
            render();
        }
    });

    private void copied(long id) {
        copiedId = id;
        Owner source = owner;
        main.postDelayed(() -> ShoalMediaDock.guarded(() -> {
            if (owner.equals(source) && copiedId == id) {
                copiedId = -1;
                render();
            }
        }), 1200);
    }

    private void act(ShoalNotes.Entity e, ShoalNotes.Note n, View from) {
        if (!currentCard(n)) return;
        switch (e.kind) {
            case ShoalNotes.E_LINK:
                start(new Intent(Intent.ACTION_VIEW, Uri.parse(e.value.contains("://") ? e.value : "https://" + e.value)));
                break;
            case ShoalNotes.E_EMAIL:
                start(new Intent(Intent.ACTION_SENDTO, Uri.parse("mailto:" + e.value)));
                break;
            case ShoalNotes.E_PHONE:
                start(new Intent(Intent.ACTION_DIAL, Uri.parse("tel:" + e.value.replace(" ", ""))));
                break;
            default:
                copy(e.value, n.id, from);
                render();
                break;
        }
    }

    /** An app screen: through ActivityStarter (keyguard dismissed first, the shade collapses). */
    private void start(Intent i) {
        try {
            ActivityStarter s = ShoalTileActions.starter(null);
            i.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
            if (s != null) s.postStartActivityDismissingKeyguard(i, 0);
            else userContext.startActivity(i);
        } catch (Throwable t2) {
            Log.w(ShoalQs.TAG, "notes: open", t2);
        }
    }

    private void copy(String text, long id, View from) {
        // A failed second attempt must not retain the previous confirmation.
        copiedId = -1;
        try {
            if (owner.id < 0 || !owner.equals(ShoalNotesStore.currentUser(getContext()))) return;
            ClipboardManager cm = userContext.getSystemService(ClipboardManager.class);
            if (cm == null) return;
            cm.setPrimaryClip(ClipData.newPlainText("note", text));
        } catch (Throwable e) {
            Log.w(ShoalQs.TAG, "notes: copy", e);
            return;
        }
        from.performHapticFeedback(HapticFeedbackConstants.CONFIRM);
        copied(id);
    }

    /** refreshClipSuggestion: fresh (< 2 min), plain text, not sensitive, up to 2000 characters, not dismissed. */
    private void refreshClip() {
        String next = null;
        try {
            if (owner.id < 0 || !owner.equals(ShoalNotesStore.currentUser(getContext()))) return;
            ClipboardManager cm = userContext.getSystemService(ClipboardManager.class);
            ClipDescription d = cm != null ? cm.getPrimaryClipDescription() : null;
            boolean sensitive = d != null && d.getExtras() != null
                    && d.getExtras().getBoolean(ClipDescription.EXTRA_IS_SENSITIVE, false);
            if (d != null && !sensitive && d.hasMimeType(ClipDescription.MIMETYPE_TEXT_PLAIN)
                    && System.currentTimeMillis() - d.getTimestamp() < ShoalNotes.CLIP_FRESH_MILLIS) {
                ClipData data = cm.getPrimaryClip();
                if (data != null && data.getItemCount() > 0) {
                    CharSequence s = data.getItemAt(0).coerceToText(userContext);
                    String txt = s != null ? s.toString().trim() : null;
                    if (txt != null && !txt.isEmpty() && txt.length() <= ShoalNotes.CLIP_MAX_CHARS
                            && (d.getTimestamp() != dismissedStamp || !txt.equals(dismissedClip))
                            && (drafts.pinned == null || d.getTimestamp() != drafts.pinnedStamp
                                    || !txt.equals(drafts.pinned.text))) {
                        clipStamp = d.getTimestamp();
                        next = txt;
                    }
                }
            }
        } catch (Throwable e) {
            Log.w(ShoalQs.TAG, "notes: clipboard", e);
        }
        clip = next;
    }

    private void pinClip(View v) {
        if (released || locked || !showing || !owner.equals(ShoalNotesStore.currentUser(getContext()))) return;
        String text = clip;
        Drafts source = drafts;
        long stamp = clipStamp;
        if (text == null || (source.pinning != null && stamp == source.pinStamp
                && text.equals(source.pinning.text))) return;
        long now = System.currentTimeMillis();
        ShoalNotes.Note n = new ShoalNotes.Note(now, text, false, 0, false, now, now);
        source.pinning = n;
        source.pinStamp = stamp;
        store.submit(owner, current -> ShoalNotes.insert(current, n), ok -> {
            if (source.pinning != n) return;
            source.pinning = null;
            if (ok) {
                // A replacement may first read the clipboard after this callback. Expire
                // independently of the page handler whose callbacks release() cancels.
                source.pinned = n;
                source.pinnedStamp = stamp;
                new Handler(Looper.getMainLooper()).postDelayed(() -> {
                    if (source.pinned == n) source.pinned = null;
                }, ShoalNotes.CLIP_FRESH_MILLIS);
            }
            ShoalNotesPage live = ok ? source.replacement(this) : null;
            if (live != null && live.clipStamp == stamp && text.equals(live.clip)) {
                live.dismissedStamp = stamp;
                live.dismissedClip = text;
                live.clip = null;
                live.render();
            }
            if (released || drafts != source || !owner.equals(ShoalNotesStore.currentUser(getContext()))
                    || stamp != clipStamp || !text.equals(clip)) return;
            if (ok) {
                if (showing && !locked) v.performHapticFeedback(HapticFeedbackConstants.CONFIRM);
                dismissedStamp = stamp;
                dismissedClip = text;
                clip = null;
            }
            render();
        });
    }

    /**
     * "Unlock to read": the unlock first, then this page. One UI's route for its own lock-gated QS details
     * (ActivityStarter.postQSRunnableDismissingKeyguard, which keeps quick settings open across the unlock).
     */
    private void unlockToOpen() {
        Owner requested = owner;
        if (!ShoalNotesStore.isCurrent(requested)) return;
        sOpenOwner = requested;
        sOpenNotesUntil = SystemClock.uptimeMillis() + 5000;
        try {
            ActivityStarter s = ShoalTileActions.starter(null);
            if (s != null) s.postQSRunnableDismissingKeyguard(() -> ShoalMediaDock.guarded(() -> {
                if (!ShoalNotesStore.isCurrent(requested)) return;
                sOpenOwner = requested;
                sOpenNotesUntil = SystemClock.uptimeMillis() + 5000;
                panel.showNotesPage(true);
            }));
        } catch (Throwable e) {
            Log.e(ShoalQs.TAG, "notes: unlock", e);
        }
    }

    /** Whether an open should land on this page (an "Unlock to read" just now); consumed. */
    static boolean consumeOpenNotes() {
        boolean r = SystemClock.uptimeMillis() < sOpenNotesUntil && ShoalNotesStore.isCurrent(sOpenOwner);
        sOpenOwner = Owner.NONE;
        sOpenNotesUntil = 0;
        return r;
    }

    /** IME insets: the composer stays above the keyboard (imePadding). */
    @Override
    public WindowInsets onApplyWindowInsets(WindowInsets insets) {
        try {
            int ime = insets.getInsets(WindowInsets.Type.ime()).bottom;
            int nav = insets.getInsets(WindowInsets.Type.navigationBars()).bottom;
            setPadding(getPaddingLeft(), getPaddingTop(), getPaddingRight(), Math.max(0, ime - nav));
        } catch (Throwable ignored) {
        }
        return super.onApplyWindowInsets(insets);
    }

    /**
     * The composer's foreground roles: on the open card IchthysOS's own (tokens.text / muted / hairline on
     * tokens.card, see ShoalTheme.notesCard), on the idle pill (no fill, over the shade) the panel's.
     */
    private boolean onCard() {
        return composer != null && composer.expanded;
    }

    private int cText() {
        return onCard() ? t.notesCardText : t.text;
    }

    private int cMuted() {
        return onCard() ? t.notesCardMuted : t.muted;
    }

    private int cLine() {
        return onCard() ? t.notesCardHairline : t.hairline;
    }

    // --- the composer (IchthysNotesComposer.kt) -------------------------------------------------------------------------

    private final class Composer extends LinearLayout {
        private final EditText field;
        private final View bar;
        private final GlyphButton idleList;
        private final LinearLayout actionsRow, tintRow;
        private final GlyphButton cancel, listButton, tintButton, pinButton;
        private final TextView counter, done, overflow;
        private boolean focused, tintOpen, saveFailed, atLimit, syncing, unfinished;
        /** Open as the card (ShoalNotes.composerExpanded); drives the empty-state hint. */
        boolean expanded;
        private final GradientDrawable ground = new GradientDrawable();

        Composer(Context c) {
            super(c);
            setOrientation(VERTICAL);
            setBackground(ground);
            LinearLayout row = new LinearLayout(c);
            row.setGravity(Gravity.CENTER_VERTICAL);
            bar = new View(c);
            row.addView(bar, new LayoutParams(px(2), px(18)));
            field = new EditText(c);
            field.setBackground(null);
            field.setPadding(0, px(8), 0, px(8));
            field.setTextSize(TypedValue.COMPLEX_UNIT_SP, 15f);
            field.setTypeface(ShoalTheme.text(400));
            field.setHint(ShoalPanelLabels.text("Pin something…"));
            field.setMaxLines(8);
            field.setInputType(InputType.TYPE_CLASS_TEXT | InputType.TYPE_TEXT_FLAG_MULTI_LINE
                    | InputType.TYPE_TEXT_FLAG_CAP_SENTENCES);
            field.setImeOptions(EditorInfo.IME_FLAG_NO_EXTRACT_UI);
            LayoutParams flp = new LayoutParams(0, LayoutParams.WRAP_CONTENT, 1f);
            flp.setMarginStart(px(10));
            row.addView(field, flp);
            idleList = new GlyphButton(c, ShoalNotesGlyphs.LIST, ShoalPanelLabels.text("Checklist item"), false);
            idleList.setOnClickListener(v -> ShoalMediaDock.guarded(() -> {
                toggleItem();
                focus();
            }));
            row.addView(idleList, new LayoutParams(px(38), px(38)));
            addView(row);

            // Keep the full paste editable. Put the limit outside the crowded actions row.
            overflow = text(c, "", LABEL_SP, 400);
            overflow.setAccessibilityLiveRegion(View.ACCESSIBILITY_LIVE_REGION_POLITE);
            addView(overflow, new LayoutParams(LayoutParams.MATCH_PARENT, LayoutParams.WRAP_CONTENT));

            actionsRow = new LinearLayout(c);
            actionsRow.setGravity(Gravity.CENTER_VERTICAL);
            cancel = new GlyphButton(c, ShoalNotesGlyphs.CLOSE, ShoalPanelLabels.text("Stop editing"), true);
            cancel.setOnClickListener(v -> ShoalMediaDock.guarded(() -> {
                dropFocus();
                drafts.active = new Draft();
                persist(drafts);
                load();
                render();
            }));
            listButton = new GlyphButton(c, ShoalNotesGlyphs.LIST, ShoalPanelLabels.text("Checklist item"), true);
            listButton.setOnClickListener(v -> ShoalMediaDock.guarded(this::toggleItem));
            tintButton = new GlyphButton(c, ShoalNotesGlyphs.TINT, ShoalPanelLabels.text("Color"), true);
            tintButton.setOnClickListener(v -> ShoalMediaDock.guarded(() -> {
                tintOpen = true;
                sync();
            }));
            pinButton = new GlyphButton(c, ShoalNotesGlyphs.PIN, ShoalPanelLabels.text("Keep at the top"), true);
            pinButton.setOnClickListener(v -> ShoalMediaDock.guarded(() -> {
                v.performHapticFeedback(drafts.active.pinned ? HapticFeedbackConstants.TOGGLE_OFF : HapticFeedbackConstants.TOGGLE_ON);
                drafts.active.pinned = !drafts.active.pinned;
                sync();
            }));
            for (GlyphButton b : new GlyphButton[] {cancel, listButton, tintButton, pinButton}) {
                LayoutParams lp = new LayoutParams(px(38), px(38));
                lp.setMarginEnd(px(6));
                actionsRow.addView(b, lp);
            }
            actionsRow.addView(new View(c), new LayoutParams(0, 1, 1f));
            counter = text(c, "", LABEL_SP, 400);
            counter.setTypeface(ShoalTheme.mono(400));
            LayoutParams clp = new LayoutParams(LayoutParams.WRAP_CONTENT, LayoutParams.WRAP_CONTENT);
            clp.setMarginEnd(px(8));
            actionsRow.addView(counter, clp);
            done = text(c, ShoalPanelLabels.text("✓  Done"), 14f, 600);
            done.setGravity(Gravity.CENTER);
            done.setPaddingRelative(px(12), 0, px(16), 0);
            done.setOnClickListener(v -> ShoalMediaDock.guarded(() -> commit(v)));
            actionsRow.addView(done, new LayoutParams(LayoutParams.WRAP_CONTENT, px(38)));
            LayoutParams alp = new LayoutParams(LayoutParams.MATCH_PARENT, LayoutParams.WRAP_CONTENT);
            alp.topMargin = px(8);
            addView(actionsRow, alp);

            tintRow = new LinearLayout(c);
            tintRow.setGravity(Gravity.CENTER_VERTICAL);
            tintRow.setContentDescription(ShoalPanelLabels.text("Color"));
            addView(tintRow, new LayoutParams(LayoutParams.MATCH_PARENT, px(38)));

            field.setOnFocusChangeListener((v, has) -> ShoalMediaDock.guarded(() -> {
                focused = has;
                ShoalNotesInput.setActive(has);
                if (!has) {
                    tintOpen = false;
                    persist(drafts);
                }
                sync();
            }));
            field.addTextChangedListener(new TextWatcher() {
                private int at = -1;
                private char ch;

                @Override
                public void beforeTextChanged(CharSequence s, int start, int c1, int after) {}

                @Override
                public void onTextChanged(CharSequence s, int start, int before, int cnt) {
                    at = !syncing && before == 0 && cnt == 1 ? start : -1;
                    ch = at >= 0 ? s.charAt(start) : 0;
                }

                @Override
                public void afterTextChanged(Editable e) {
                    if (syncing) return;
                    ShoalMediaDock.guarded(() -> {
                        if (at >= 0) {
                            ShoalNotes.Edit ed = ShoalNotes.afterInsert(e.toString(), at, ch);
                            at = -1;
                            if (ed != null) {
                                setField(ed.text, ed.cursor);
                                return;
                            }
                        }
                        drafts.active.text = e.toString();
                        saveFailed = unfinished = false;
                        glyphs(e);
                        sync();
                    });
                }
            });
            load();
        }

        void restyle() {
            try {
                field.setTextCursorDrawable(null);
            } catch (Throwable ignored) {
            }
            bar.setBackgroundColor(t.shoalAccentGraphic);
            sync();
        }

        private void setField(String text, int cursor) {
            syncing = true;
            field.setText(text);
            field.setSelection(Math.max(0, Math.min(cursor, text.length())));
            syncing = false;
            drafts.active.text = text;
            glyphs(field.getText());
            sync();
        }

        /** The draft into the field (after a stash, an edit, a commit). */
        void load() {
            saveFailed = unfinished = false;
            if (!field.getText().toString().equals(drafts.active.text)) setField(drafts.active.text, drafts.active.text.length());
            sync();
        }

        void unfinished() {
            unfinished = true;
            sync();
        }

        void focus() {
            ShoalNotesInput.setActive(true);
            field.requestFocus();
            Owner source = owner;
            main.postDelayed(() -> ShoalMediaDock.guarded(() -> {
                if (!field.hasFocus() || !owner.equals(source) || !ShoalNotesStore.isCurrent(source)) return;
                InputMethodManager imm = getContext().getSystemService(InputMethodManager.class);
                if (imm != null) imm.showSoftInput(field, 0);
            }), 120);
        }

        void dropFocus() {
            try {
                InputMethodManager imm = getContext().getSystemService(InputMethodManager.class);
                if (imm != null) imm.hideSoftInputFromWindow(field.getWindowToken(), 0);
            } catch (Throwable ignored) {
            }
            field.clearFocus();
            ShoalNotesInput.setActive(false);
        }

        private void toggleItem() {
            ShoalNotes.Edit ed = ShoalNotes.toggleItem(field.getText().toString(), field.getSelectionStart());
            setField(ed.text, ed.cursor);
        }

        private void commit(View v) {
            if (drafts.active.text.length() > ShoalNotes.MAX_TEXT_CHARS) return;
            dropFocus();
            Draft d = drafts.active;
            String original = d.text;
            String text = original.trim();
            // save() removes blank edits and reports failure through the same callback.
            if (text.isEmpty() && d.editingId < 0) return;
            Drafts submitted = drafts;
            if (d.submitting != null && text.equals(d.submitting.text)
                    && d.pinned == d.submitting.pinned && d.tint == d.submitting.tint) return;
            long now = System.currentTimeMillis();
            ShoalNotes.Note n = new ShoalNotes.Note(d.editingId >= 0 ? d.editingId : now, text, d.pinned, d.tint,
                    d.editingOnLock, d.editingId >= 0 ? d.editingCreatedAt : now, now);
            boolean creating = d.editingId < 0;
            ShoalNotes.Note opening = d.original;
            d.submitting = n;
            boolean whileLocked = locked;
            // Only a refusal by insert() on the freshly read notes means capacity.
            // Carry that result with this edit through the store's main-thread callback.
            boolean[] refused = {false};
            store.submit(owner, current -> {
                List<ShoalNotes.Note> next = creating ? ShoalNotes.insert(current, n)
                        : ShoalNotes.saveEdit(current, d.lastSaved == null ? opening : d.lastSaved, n);
                refused[0] = creating && next == null;
                return next;
            }, ok -> {
                if (d.submitting != n) return;
                d.submitting = null;
                if (!original.equals(d.text) || d.pinned != n.pinned || d.tint != n.tint) return;
                if (submitted.active != d) {
                    if (ok) {
                        submitted.stashed.remove(d);
                        persist(submitted);
                    }
                    return;
                }
                if (ok) {
                    submitted.active = new Draft();
                    persist(submitted);
                    ShoalNotesPage live = submitted.replacement(ShoalNotesPage.this);
                    if (live != null) live.composer.load();
                }
                if (released || drafts != submitted || !owner.equals(ShoalNotesStore.currentUser(getContext()))) return;
                if (ok) {
                    v.performHapticFeedback(HapticFeedbackConstants.CONFIRM);
                    tintOpen = false;
                    load();
                    if (whileLocked) {
                        lockedSaved = true;
                        Owner source = owner;
                        main.postDelayed(() -> ShoalMediaDock.guarded(() -> {
                            if (!owner.equals(source)) return;
                            lockedSaved = false;
                            render();
                        }), 3000);
                    }
                } else {
                    atLimit = refused[0];
                    saveFailed = true;
                    sync();
                }
                render();
            }, () -> { if (!creating) d.lastSaved = n; });
        }

        /** ChecklistGlyphs: "[ ] " / "[x] " drawn as boxes; the stored text keeps the brackets. */
        private void glyphs(Editable e) {
            for (BoxSpan s : e.getSpans(0, e.length(), BoxSpan.class)) e.removeSpan(s);
            String s = e.toString();
            int start = 0;
            while (start <= s.length()) {
                int end = s.indexOf('\n', start);
                if (end < 0) end = s.length();
                String line = s.substring(start, end);
                if (line.regionMatches(true, 0, "[x] ", 0, 4)) {
                    e.setSpan(new BoxSpan(true), start, start + 4, Spanned.SPAN_EXCLUSIVE_EXCLUSIVE);
                } else if (line.startsWith("[ ] ")) {
                    e.setSpan(new BoxSpan(false), start, start + 4, Spanned.SPAN_EXCLUSIVE_EXCLUSIVE);
                }
                start = end + 1;
            }
        }

        private void sync() {
            expanded = ShoalNotes.composerExpanded(focused, field.length(), drafts.active.editingId >= 0);
            ground.setCornerRadius(px(expanded ? CARD_RADIUS : PILL_HEIGHT / 2f));
            // IchthysNotesComposer: tokens.card (opaque) when open, transparent as the pill
            ground.setColor(expanded ? t.notesCard : 0);
            ground.setStroke(Math.max(1, px(1)), focused ? t.shoalAccentGraphic : cLine());
            field.setTextColor(cText());
            field.setHintTextColor(cMuted());
            setPadding(px(expanded ? 16 : 18), px(expanded ? 12 : 0), px(expanded ? 12 : 6), px(expanded ? 10 : 0));
            setMinimumHeight(expanded ? 0 : px(PILL_HEIGHT));
            bar.setVisibility(expanded ? GONE : VISIBLE);
            idleList.setVisibility(expanded ? GONE : VISIBLE);
            boolean tints = tintOpen && colours;
            actionsRow.setVisibility(expanded && !tints ? VISIBLE : GONE);
            tintRow.setVisibility(expanded && tints ? VISIBLE : GONE);
            cancel.setVisibility(drafts.active.editingId >= 0 ? VISIBLE : GONE);
            tintButton.setVisibility(colours ? VISIBLE : GONE);
            tintButton.tint = drafts.active.tint > 0 ? mark(drafts.active.tint) : 0;
            pinButton.filled = drafts.active.pinned;
            pinButton.setSelected(drafts.active.pinned);
            int len = field.length();
            boolean tooLong = len > ShoalNotes.MAX_TEXT_CHARS;
            // Localized errors need the full width so Done remains reachable for a retry.
            boolean showError = (saveFailed || unfinished) && expanded && !tints;
            overflow.setVisibility(tooLong || showError ? VISIBLE : GONE);
            if (tooLong) {
                overflow.setTextColor(cText());
                overflow.setText(len + " / " + ShoalNotes.MAX_TEXT_CHARS);
            } else if (showError) {
                overflow.setTextColor(t.shoalAccentGraphic);
                overflow.setText(!saveFailed ? ShoalPanelLabels.text("Finish this note first") : atLimit
                        ? ShoalPanelLabels.format("Limit of %1$s notes reached.", ShoalNotes.MAX_NOTES)
                        : ShoalPanelLabels.text("Could not save. Try again."));
            }
            counter.setVisibility(tooLong || showError ? GONE : VISIBLE);
            counter.setText(len > 0 ? String.valueOf(len) : "");
            counter.setTextColor(len >= ShoalNotes.MAX_TEXT_CHARS * 9 / 10 ? t.shoalAccentGraphic : cMuted());
            boolean enabled = !tooLong && (field.getText().toString().trim().length() > 0 || drafts.active.editingId >= 0);
            GradientDrawable dg = new GradientDrawable();
            dg.setCornerRadius(px(19));
            dg.setColor(ShoalColor.withAlpha(t.accent, enabled ? 1f : 0.38f));
            done.setBackground(dg);
            done.setTextColor(ShoalColor.withAlpha(t.onAccentToken, enabled ? 1f : 0.38f));
            done.setEnabled(enabled);
            if (tints) buildTints();
            for (GlyphButton b : new GlyphButton[] {cancel, listButton, tintButton, pinButton, idleList}) b.invalidate();
        }

        private void buildTints() {
            tintRow.removeAllViews();
            Context c = getContext();
            for (int i = 0; i <= ShoalNotes.TINT_COUNT; i++) {
                final int idx = i;
                View dot = new View(c) {
                    private final Paint p = new Paint(Paint.ANTI_ALIAS_FLAG);
                    private final Path path = new Path();

                    @Override
                    protected void onDraw(Canvas canvas) {
                        float r = getWidth() / 2f;
                        boolean sel = idx == drafts.active.tint;
                        p.setStyle(Paint.Style.STROKE);
                        p.setStrokeWidth(px(sel ? 2 : 1));
                        p.setColor(sel ? cText() : cLine());
                        canvas.drawCircle(r, r, r - p.getStrokeWidth() / 2f, p);
                        if (idx == 0) {
                            ShoalNotesGlyphs.draw(canvas, ShoalNotesGlyphs.CLOSE, r - px(6), r - px(6), px(12), cMuted(), p,
                                    path);
                        } else {
                            p.setStyle(Paint.Style.FILL);
                            p.setColor(mark(idx));
                            canvas.drawCircle(r, r, r - px(4), p);
                        }
                    }
                };
                dot.setSelected(idx == drafts.active.tint);
                dot.setContentDescription(i == 0 ? ShoalPanelLabels.text("No color") : ShoalPanelLabels.format("Color %1$s", i));
                dot.setOnClickListener(v -> ShoalMediaDock.guarded(() -> {
                    drafts.active.tint = idx;
                    tintOpen = false;
                    sync();
                }));
                LayoutParams lp = new LayoutParams(px(24), px(24));
                lp.setMarginEnd(px(12));
                tintRow.addView(dot, lp);
            }
        }
    }

    /** A box glyph in place of "[ ] " / "[x] " while editing. */
    private final class BoxSpan extends ReplacementSpan {
        private final boolean done;

        BoxSpan(boolean done) {
            this.done = done;
        }

        @Override
        public int getSize(Paint p, CharSequence text, int start, int end, Paint.FontMetricsInt fm) {
            return Math.round(p.getTextSize() * 1.4f);
        }

        @Override
        public void draw(Canvas c, CharSequence text, int start, int end, float x, int top, int y, int bottom, Paint p) {
            float s = p.getTextSize() * 0.9f;
            float cy = (top + bottom) / 2f;
            RectF r = new RectF(x, cy - s / 2f, x + s, cy + s / 2f);
            int color = p.getColor();
            Paint.Style style = p.getStyle();
            float sw = p.getStrokeWidth();
            p.setStyle(Paint.Style.STROKE);
            p.setStrokeWidth(Math.max(1.5f * density, 1f));
            p.setColor(done ? t.shoalAccentGraphic : cMuted());
            c.drawRoundRect(r, s * 0.3f, s * 0.3f, p);
            if (done) {
                p.setStyle(Paint.Style.FILL);
                p.setColor(t.shoalAccentGraphic);
                c.drawRoundRect(new RectF(r.left + 2 * density, r.top + 2 * density, r.right - 2 * density,
                        r.bottom - 2 * density), s * 0.2f, s * 0.2f, p);
            }
            p.setColor(color);
            p.setStyle(style);
            p.setStrokeWidth(sw);
        }
    }

    // --- small views --------------------------------------------------------------------------------------------------

    interface ColorOf {
        int get();
    }

    private final class GlyphView extends View {
        private final int glyph;
        private final float sizeDp;
        private final ColorOf color;
        private final Paint p = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Path path = new Path();

        GlyphView(Context c, int glyph, float sizeDp, ColorOf color) {
            super(c);
            this.glyph = glyph;
            this.sizeDp = sizeDp;
            this.color = color;
            setImportantForAccessibility(IMPORTANT_FOR_ACCESSIBILITY_NO);
        }

        @Override
        protected void onDraw(Canvas canvas) {
            float s = Math.min(getWidth(), getHeight());
            ShoalNotesGlyphs.draw(canvas, glyph, (getWidth() - s) / 2f, (getHeight() - s) / 2f, s, color.get(), p, path);
        }
    }

    /** A round glyph button of the composer (filled = an accent toggle that is on; tint = a chosen colour). */
    private final class GlyphButton extends View {
        private final int glyph;
        private final boolean outlined;
        private final Paint p = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Path path = new Path();
        boolean filled;
        int tint;

        GlyphButton(Context c, int glyph, String description, boolean outlined) {
            super(c);
            this.glyph = glyph;
            this.outlined = outlined;
            setContentDescription(description);
            setClickable(true);
            setFocusable(true);
        }

        @Override
        public CharSequence getAccessibilityClassName() {
            return "android.widget.Button";
        }

        @Override
        protected void onDraw(Canvas canvas) {
            float r = getWidth() / 2f;
            if (filled) {
                p.setStyle(Paint.Style.FILL);
                p.setColor(t.accent);
                canvas.drawCircle(r, r, r, p);
            } else if (outlined) {
                p.setStyle(Paint.Style.STROKE);
                p.setStrokeWidth(Math.max(1f, density));
                p.setColor(cLine());
                canvas.drawCircle(r, r, r - p.getStrokeWidth() / 2f, p);
            }
            float s = px(18);
            int c = filled ? t.onAccentToken : tint != 0 ? tint : cText();
            ShoalNotesGlyphs.draw(canvas, glyph, r - s / 2f, r - s / 2f, s, c, p, path);
        }
    }

    private final class CheckBox extends View {
        private final boolean done;
        private final int mark;
        private final Paint p = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Path path = new Path();
        private final RectF r = new RectF();

        CheckBox(Context c, boolean done, int mark) {
            super(c);
            this.done = done;
            this.mark = mark;
            setClickable(true);
        }

        @Override
        public CharSequence getAccessibilityClassName() {
            return "android.widget.CheckBox";
        }

        @Override
        public void onInitializeAccessibilityNodeInfo(android.view.accessibility.AccessibilityNodeInfo info) {
            super.onInitializeAccessibilityNodeInfo(info);
            info.setCheckable(true);
            info.setChecked(done);
        }

        @Override
        protected void onDraw(Canvas canvas) {
            float s = px(CHECK_BOX), cx = getWidth() / 2f, cy = getHeight() / 2f;
            r.set(cx - s / 2f, cy - s / 2f, cx + s / 2f, cy + s / 2f);
            p.setStyle(Paint.Style.STROKE);
            p.setStrokeWidth(1.5f * density);
            p.setColor(done ? mark : t.muted);
            canvas.drawRoundRect(r, px(5), px(5), p);
            if (done) {
                p.setStyle(Paint.Style.FILL);
                r.inset(1.5f * density, 1.5f * density);
                canvas.drawRoundRect(r, 3.5f * density, 3.5f * density, p);
                float g = px(11);
                ShoalNotesGlyphs.draw(canvas, ShoalNotesGlyphs.CHECK, cx - g / 2f, cy - g / 2f, g, t.onAccentToken, p, path);
            }
        }
    }

    /** ProgressRing: 14 dp, 2.5 dp stroke, the done part from the top. */
    private final class Ring extends View {
        private final float frac;
        private final int mark;
        private final Paint p = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final RectF r = new RectF();

        Ring(Context c, int done, int total, int mark) {
            super(c);
            this.frac = total == 0 ? 0f : done / (float) total;
            this.mark = mark;
        }

        @Override
        protected void onDraw(Canvas canvas) {
            float w = 2.5f * density;
            r.set(w / 2f, w / 2f, getWidth() - w / 2f, getHeight() - w / 2f);
            p.setStyle(Paint.Style.STROKE);
            p.setStrokeWidth(w);
            p.setColor(t.hairline);
            canvas.drawArc(r, 0, 360, false, p);
            if (frac > 0f) {
                p.setColor(mark);
                p.setStrokeCap(Paint.Cap.ROUND);
                canvas.drawArc(r, -90, 360 * frac, false, p);
            }
        }
    }

    /** A locked card's bar: {@code fraction} of the width, rounded. */
    private final class Bar extends View {
        private final float fraction;
        private final Paint p = new Paint(Paint.ANTI_ALIAS_FLAG);

        Bar(Context c, float fraction) {
            super(c);
            this.fraction = fraction;
            setImportantForAccessibility(IMPORTANT_FOR_ACCESSIBILITY_NO);
        }

        @Override
        protected void onDraw(Canvas canvas) {
            p.setColor(t.hairline);
            float w = getWidth() * fraction, h = getHeight();
            boolean rtl = getLayoutDirection() == LAYOUT_DIRECTION_RTL;
            float l = rtl ? getWidth() - w : 0f;
            canvas.drawRoundRect(l, 0, l + w, h, h / 2f, h / 2f, p);
        }
    }
}
