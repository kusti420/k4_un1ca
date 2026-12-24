package com.android.systemui.recents.slim;

import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Picture;
import android.graphics.Rect;
import android.util.Log;

import com.android.systemui.shared.recents.model.ThumbnailData;
import com.android.systemui.shared.system.ActivityManagerWrapper;

import java.lang.reflect.Method;
import java.util.HashSet;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.Map;
import java.util.Set;

/**
 * The cards' previews (RecentPanelView.loadThumbnail + ThumbnailsCacheController on IchthysOS): the task's REDUCED
 * resolution snapshot (getThumbnail(taskId, reducedResolution = true) in the original), scaled down on the GPU to the
 * card's width when it is still much wider, kept in an LRU by task id. A cached preview is used while its snapshot is
 * the same one (TaskSnapshot id and capture time; the framework's TaskSnapshotManager answers an unchanged snapshot
 * from its own client cache, so checking costs one small binder call and no pixels); a new snapshot replaces it, a
 * removed task drops it.
 *
 * Order: TaskSnapshotManager at RESOLUTION_LOW, then at RESOLUTION_ANY (a task kept only at full size), then SystemUI's
 * ActivityManagerWrapper.getTaskThumbnail (full resolution, no snapshot id: refetched every time).
 */
final class SlimThumbs {
    private static final String TAG = "SlimRecents";
    /** TaskSnapshotManager.RESOLUTION_LOW / RESOLUTION_ANY. */
    private static final int RESOLUTION_LOW = 2, RESOLUTION_ANY = 3;
    /** recents_max_apps tops out at 15; a few more for tasks that come and go between opens. */
    private static final int MAX_ENTRIES = 20;

    /** The requested geometry and the last usable snapshot. Object identity marks one uninterrupted request lifetime. */
    static final class Entry {
        final int width;
        long key;
        Bitmap bitmap;

        Entry(int width) {
            this.width = width;
        }
    }

    /** Main thread. A queued worker keeps this token even if the task leaves and returns at the same width. */
    static Entry request(int taskId, int width) {
        synchronized (sCache) {
            Entry current = sCache.get(taskId);
            if (current != null && current.width == width) return current;
            if (current != null) current.bitmap = null;
            Entry next = new Entry(width);
            sCache.put(taskId, next);
            return next;
        }
    }

    private static final LinkedHashMap<Integer, Entry> sCache = new LinkedHashMap<Integer, Entry>(16, 0.75f, true) {
        @Override
        protected boolean removeEldestEntry(Map.Entry<Integer, Entry> eldest) {
            if (size() <= MAX_ENTRIES) return false;
            eldest.getValue().bitmap = null;
            return true;
        }
    };

    private SlimThumbs() {}

    // reflection, looked up once
    private static boolean sLooked;
    private static Object sManager;
    private static Method sGetSnapshot, sFromSnapshot, sSnapshotId, sCaptureTime, sCloseBuffer;

    private static synchronized void lookUp() {
        if (sLooked) return;
        sLooked = true;
        try {
            Class<?> manager = Class.forName("android.window.TaskSnapshotManager");
            Class<?> snapshot = Class.forName("android.window.TaskSnapshot");
            sManager = manager.getMethod("getInstance").invoke(null);
            sGetSnapshot = manager.getMethod("getTaskSnapshot", int.class, int.class);
            sFromSnapshot = ThumbnailData.class.getMethod("fromSnapshot", snapshot);
            sSnapshotId = snapshot.getMethod("getId");
            sCaptureTime = snapshot.getMethod("getCaptureTime");
            sCloseBuffer = snapshot.getMethod("closeBuffer");
        } catch (Throwable t) {
            Log.w(TAG, "TaskSnapshotManager unavailable, previews at full resolution", t);
            sGetSnapshot = null;
        }
    }

    /** Main thread: the cached preview of the task, or null. */
    static Bitmap cached(int taskId) {
        synchronized (sCache) {
            Entry e = sCache.get(taskId);
            return e != null ? e.bitmap : null;
        }
    }

    static void remove(int taskId) {
        synchronized (sCache) {
            Entry removed = sCache.remove(taskId);
            if (removed != null) removed.bitmap = null;
        }
    }

    /** Only the listed tasks keep their previews (a task gone from recents takes its preview with it). */
    static void retain(int[] taskIds) {
        Set<Integer> keep = new HashSet<>();
        for (int id : taskIds) keep.add(id);
        synchronized (sCache) {
            for (Iterator<Map.Entry<Integer, Entry>> it = sCache.entrySet().iterator(); it.hasNext(); ) {
                Map.Entry<Integer, Entry> entry = it.next();
                if (!keep.contains(entry.getKey())) {
                    entry.getValue().bitmap = null;
                    it.remove();
                }
            }
        }
    }

    /** A usable preview: SystemUI's ThumbnailData.fromSnapshot hands back a black software bitmap when wrapping fails. */
    private static Bitmap usable(Object data) {
        Bitmap b = data instanceof ThumbnailData ? ((ThumbnailData) data).thumbnail : null;
        if (b == null || b.isRecycled() || b.getWidth() <= 0 || b.getHeight() <= 0) return null;
        return b.getConfig() == Bitmap.Config.HARDWARE ? b : null;
    }

    /**
     * Preview threads. The task's preview at the requested card width, or null with the reason logged (a task
     * has none when it never went to the background with a drawn window, or the system dropped it).
     */
    static Bitmap load(int taskId, String pkg, Entry request) {
        // A second worker for the same card may be queued when the user expands it during its first fetch.
        synchronized (request) {
            synchronized (sCache) {
                if (sCache.get(taskId) != request) return null;
            }
            return loadCurrent(taskId, pkg, request);
        }
    }

    private static Bitmap publish(int taskId, Entry request, long key, Bitmap bitmap) {
        synchronized (sCache) {
            if (sCache.get(taskId) != request) return null;
            request.key = key;
            request.bitmap = bitmap;
            return bitmap;
        }
    }

    private static Bitmap loadCurrent(int taskId, String pkg, Entry request) {
        lookUp();
        String why = "";
        if (sGetSnapshot != null) {
            for (int res : new int[] {RESOLUTION_LOW, RESOLUTION_ANY}) {
                // ours to close (the system counts its users) until fromSnapshot takes it, which closes it itself
                Object owned = null;
                try {
                    Object snapshot = sGetSnapshot.invoke(sManager, taskId, res);
                    if (snapshot == null) {
                        why += (why.isEmpty() ? "" : "; ") + "no snapshot at resolution " + res;
                        continue;
                    }
                    owned = snapshot;
                    long key = SlimLogic.snapshotKey((Long) sSnapshotId.invoke(snapshot), (Long) sCaptureTime.invoke(snapshot));
                    synchronized (sCache) {
                        if (sCache.get(taskId) != request) return null;
                        if (request.bitmap != null && request.key == key) return request.bitmap;
                    }
                    owned = null;
                    Bitmap b = usable(sFromSnapshot.invoke(null, snapshot));
                    if (b == null) {
                        why += (why.isEmpty() ? "" : "; ") + "snapshot at resolution " + res + " could not be wrapped";
                        continue;
                    }
                    return publish(taskId, request, key, scaled(b, request.width));
                } catch (Throwable t) {
                    why += (why.isEmpty() ? "" : "; ") + "TaskSnapshotManager: " + t;
                } finally {
                    if (owned != null) {
                        try {
                            sCloseBuffer.invoke(owned);
                        } catch (Throwable t) {
                            Log.w(TAG, "snapshot of task " + taskId + " not closed", t);
                        }
                    }
                }
            }
        }
        try {
            Bitmap b = usable(ActivityManagerWrapper.getTaskThumbnail(taskId));
            if (b != null) {
                return publish(taskId, request, Long.MIN_VALUE, scaled(b, request.width));
            }
            why += "; none at full resolution";
        } catch (Throwable t) {
            why += "; getTaskThumbnail: " + t;
        }
        Log.d(TAG, "no preview for task " + taskId + " (" + pkg + "): " + why);
        return publish(taskId, request, 0L, null);
    }

    /**
     * The snapshot drawn into a hardware bitmap of the card's width (the GPU scales it, nothing is read back), so the
     * list never minifies a full-screen texture on every frame; the snapshot itself as it is when scaling would not
     * pay or fails.
     */
    private static Bitmap scaled(Bitmap b, int width) {
        int w = SlimLogic.thumbScaledWidth(b.getWidth(), width);
        if (w <= 0) return b;
        int h = SlimLogic.thumbScaledHeight(b.getWidth(), b.getHeight(), w);
        // The card displays at most a square from the top of a tall snapshot, even at 1 px wide.
        // Leave an extra row for filtering and keep the original destination rect so the scale is identical.
        int bitmapHeight = Math.min(h, w + 1);
        try {
            Picture picture = new Picture();
            Canvas c = picture.beginRecording(w, bitmapHeight);
            c.drawBitmap(b, null, new Rect(0, 0, w, h), new Paint(Paint.FILTER_BITMAP_FLAG));
            picture.endRecording();
            Bitmap small = Bitmap.createBitmap(picture, w, bitmapHeight, Bitmap.Config.HARDWARE);
            if (!sScaleLogged) {
                sScaleLogged = true;
                Log.d(TAG, "previews scaled on the GPU: " + b.getWidth() + "x" + b.getHeight() + " -> " + w + "x" + bitmapHeight
                        + (small != null ? "" : " FAILED (null), previews kept at snapshot size"));
            }
            return small != null ? small : b;
        } catch (Throwable t) {
            if (!sScaleLogged) {
                sScaleLogged = true;
                Log.w(TAG, "preview scaling failed, previews kept at snapshot size", t);
            }
            return b;
        }
    }

    private static volatile boolean sScaleLogged;
}
