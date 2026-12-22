package com.android.systemui.samsung.quicksetting.shoal;

import java.util.ArrayDeque;
import java.util.ArrayList;

/**
 * What the tile editor shows and can undo to (ShoalEditView), without Android types so src/test can run it against a
 * store that answers late, as Samsung's tile list does. IchthysOS ShoalEditTileGrid.kt:452-473 (pending / commit) and
 * InfiniteGridSnapshotViewModel (the undo stack).
 * <ul>
 * <li>{@link #stored}: the layout as last read from the stores (tile list + k4_shoal_* keys).</li>
 * <li>{@link #pending}: the last edit, shown until the stores report it back or {@link #timedOut}. The keys are written
 * at once but the tile list arrives later (QSHost.changeTilesByUser is asynchronous), so in between the stores read as
 * a mix of the two layouts that the user never saw.</li>
 * <li>The undo stack holds what the user saw before each edit, {@link #committed()}: with an edit still pending that
 * is the pending layout, not the half-written mix in {@link #stored}.</li>
 * </ul>
 */
final class ShoalEditHistory {
    /** InfiniteGridSnapshotViewModel.kt SNAPSHOTS_MAX_SIZE. */
    static final int MAX = 10;

    ShoalEditLayout stored = new ShoalEditLayout(new ArrayList<>(), new ArrayList<>(), new ArrayList<>(),
            new ArrayList<>());
    ShoalEditLayout pending;
    /** The layouts to undo to, newest last. */
    private final ArrayDeque<ShoalEditLayout> snapshots = new ArrayDeque<>();

    /** The layout the editor shows and edits. */
    ShoalEditLayout committed() {
        return pending != null ? pending : stored;
    }

    boolean canUndo() {
        return !snapshots.isEmpty();
    }

    /** The editor consumes this snapshot only once the write succeeds. */
    ShoalEditLayout peekUndo() {
        return snapshots.peekLast();
    }

    int depth() {
        return snapshots.size();
    }

    /**
     * An edit. False: it changes nothing. True: {@code next} is now shown, what was shown before can be undone to, and
     * the caller writes {@code next}.
     */
    boolean commit(ShoalEditLayout next) {
        ShoalEditLayout shown = committed();
        if (next == null || next.equals(shown)) return false;
        if (!shown.equals(snapshots.peekLast())) snapshots.addLast(shown);
        while (snapshots.size() > MAX) snapshots.removeFirst();
        pending = next;
        return true;
    }

    /**
     * Undo: the layout to write, shown at once like an edit; null when there is nothing to undo (the editor then
     * shows the stores as they are).
     */
    ShoalEditLayout undo() {
        ShoalEditLayout snap = snapshots.pollLast();
        pending = snap != null && !snap.equals(stored) ? snap : null;
        return snap;
    }

    /** Reset to defaults: nothing to undo to, and nothing of the editor's own left on show. */
    void reset() {
        snapshots.clear();
        pending = null;
    }

    /**
     * The stores were read. True while an edit is still waiting for them (the caller (re)starts the timeout); the
     * stand-in goes once they agree with it.
     */
    boolean stored(ShoalEditLayout now) {
        stored = now;
        if (pending != null && pending.equals(stored)) pending = null;
        return pending != null;
    }

    /** The stores never reported the pending edit (a spec was refused, someone else wrote): show them as they are. */
    void timedOut() {
        pending = null;
    }
}
