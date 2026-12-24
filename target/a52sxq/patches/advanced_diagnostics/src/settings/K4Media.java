package com.samsung.android.settings.extended.ui;

import android.app.ActivityManager;
import android.app.ApplicationExitInfo;
import android.content.ContentProviderClient;
import android.content.ContentUris;
import android.content.Context;
import android.database.Cursor;
import android.net.Uri;
import android.os.Bundle;
import android.os.CancellationSignal;
import android.os.Environment;
import android.os.ParcelFileDescriptor;
import android.os.StatFs;
import android.os.storage.StorageManager;
import android.os.storage.StorageVolume;
import android.provider.MediaStore;
import java.io.FileNotFoundException;
import java.util.List;

/**
 * Export worker only: why a saved photo may be missing from Gallery. Fixed words and numbers
 * about the newest media rows; no file, folder or album name ever leaves this class.
 */
public final class K4Media {
    private K4Media() {}
    private static final String NA = "unavailable", UNKNOWN = "unknown";
    private static final int ROWS = 10;
    static long waitMillis = 10000;   // a hung media provider must not hang the export
    private static final String[] COLUMNS = {"_id","is_pending","is_trashed","date_added","_size",
            "relative_path","owner_package_name"};
    // Package to word. Any other owner is "other".
    private static final String[][] OWNERS = {
        {"com.sec.android.app.camera","camera"},
        {"com.sec.android.gallery3d","gallery"}, {"com.google.android.apps.photos","gallery"},
        {"com.samsung.android.app.smartcapture","screen_capture"}, {"com.android.systemui","system_ui"},
        {"com.samsung.android.messaging","messaging"}, {"com.google.android.apps.messaging","messaging"},
        {"com.whatsapp","messaging"}, {"com.whatsapp.w4b","messaging"}, {"org.telegram.messenger","messaging"},
        {"org.thoughtcrime.securesms","messaging"}, {"com.facebook.orca","messaging"},
        {"com.viber.voip","messaging"}, {"com.discord","messaging"},
        {"com.sec.android.app.sbrowser","browser"}, {"com.android.chrome","browser"},
        {"org.mozilla.firefox","browser"}, {"com.android.providers.downloads","downloads"}
    };
    // Lower case, matched against the start of the relative path; the first match wins.
    private static final String[][] FOLDERS = {
        {"dcim/camera/","camera"}, {"dcim/screenshots/","screenshots"}, {"pictures/screenshots/","screenshots"},
        {"download/","download"}, {"dcim/","dcim"}, {"pictures/","pictures"}, {"movies/","movies"}
    };
    private static final String[][] EXITS = {
        {"media_exits_provider","com.google.android.providers.media.module","com.android.providers.media.module"},
        {"media_exits_secmedia","com.samsung.android.providers.media"},
        {"media_exits_gallery","com.sec.android.gallery3d"}
    };

    private static void put(StringBuilder out, String key, String value) {
        out.append(key).append('=').append(value).append('\n');
    }

    public static String summary(Context c) {
        StringBuilder out = new StringBuilder();
        storage(c, out);
        for (String[] row : EXITS) exits(c, out, row);
        out.append(rows(c));
        return out.toString();
    }

    private static void storage(Context c, StringBuilder out) {
        String free = NA, total = NA, primary = NA, removable = NA;
        try {
            StatFs data = new StatFs(Environment.getDataDirectory().getPath());
            free = Long.toString(data.getAvailableBytes() >> 20);
            total = Long.toString(data.getTotalBytes() >> 20);
        } catch (RuntimeException ignored) {}
        try { primary = volume(Environment.getExternalStorageState()); }
        catch (RuntimeException ignored) {}
        try {
            String found = "none";
            for (StorageVolume v : c.getSystemService(StorageManager.class).getStorageVolumes()) {
                if (!v.isRemovable()) continue;
                found = volume(v.getState());
                break;
            }
            removable = found;
        } catch (RuntimeException ignored) {}
        put(out,"data_free_mib",free);
        put(out,"data_total_mib",total);
        put(out,"volume_primary",primary);
        put(out,"volume_removable",removable);
    }

    private static String volume(String state) {
        if (state == null) return NA;
        switch (state) {
            case "mounted": case "mounted_ro": case "unmounted": case "removed": case "ejecting":
            case "checking": case "nofs": case "unmountable": case "bad_removal": case "shared":
                return state;
            default: return "other";
        }
    }

    // Every process of the package: the media provider runs under a shared process name.
    private static void exits(Context c, StringBuilder out, String[] row) {
        StringBuilder events = new StringBuilder();
        String result = NA;
        try {
            ActivityManager am = c.getSystemService(ActivityManager.class);
            int listed = 0;
            for (int p = 1; p < row.length; p++) {
                for (ApplicationExitInfo r : am.getHistoricalProcessExitReasons(row[p],0,0)) {
                    String kind;
                    switch (r.getReason()) {
                        case ApplicationExitInfo.REASON_CRASH: kind="crash"; break;
                        case ApplicationExitInfo.REASON_CRASH_NATIVE: kind="native"; break;
                        case ApplicationExitInfo.REASON_ANR: kind="anr"; break;
                        case ApplicationExitInfo.REASON_LOW_MEMORY: kind="low_memory"; break;
                        default: continue;
                    }
                    if (listed++ >= 8) continue;
                    if (events.length() > 0) events.append(',');
                    events.append(kind).append('@').append(K4State.time(r.getTimestamp()));
                }
            }
            result = events.length() == 0 ? "none_returned" : events.toString();
        } catch (RuntimeException ignored) {}
        put(out,row[0],result);
    }

    private static String rows(Context c) {
        final CancellationSignal cancel = new CancellationSignal();
        final String[] done = new String[1];
        Thread worker = new Thread(() -> {
            String text = query(c, cancel);
            synchronized (done) { done[0] = text; }
        }, "k4-media");
        worker.setDaemon(true);
        worker.start();
        try { worker.join(waitMillis); }
        catch (InterruptedException e) { Thread.currentThread().interrupt(); }
        synchronized (done) {
            if (done[0] != null) return done[0];
        }
        cancel.cancel();
        return "media_rows_scope=unknown\nmedia_rows=unavailable\n";
    }

    private static String query(Context c, CancellationSignal cancel) {
        StringBuilder out = new StringBuilder();
        // MediaProvider drops its owner filter only for an all-files manager. Without that
        // the list may hold only our own rows, so it never claims to be complete.
        String scope = UNKNOWN;
        try { if (Environment.isExternalStorageManager()) scope = "all"; }
        catch (RuntimeException ignored) {}
        put(out,"media_rows_scope",scope);
        StringBuilder rows = new StringBuilder();
        int count = 0;
        Uri files = MediaStore.Files.getContentUri("external");
        // Unstable: a crashing media provider must not take Settings down with it.
        try (ContentProviderClient client = c.getContentResolver().acquireUnstableContentProviderClient(files)) {
            Bundle args = new Bundle();
            args.putInt(MediaStore.QUERY_ARG_MATCH_PENDING, MediaStore.MATCH_INCLUDE);
            args.putInt(MediaStore.QUERY_ARG_MATCH_TRASHED, MediaStore.MATCH_INCLUDE);
            args.putString("android:query-arg-sql-selection", "media_type IN (1,3)");
            args.putString("android:query-arg-sql-sort-order", "date_added DESC, _id DESC");
            args.putInt("android:query-arg-limit", ROWS);
            try (Cursor cursor = client.query(files, COLUMNS, args, cancel)) {
                long now = System.currentTimeMillis() / 1000;
                while (count < ROWS && cursor.moveToNext()) {
                    count++;
                    String age = UNKNOWN;
                    if (!cursor.isNull(3)) {
                        long minutes = (now - cursor.getLong(3)) / 60;
                        if (minutes >= 0 && minutes <= 9999999) age = Long.toString(minutes);
                    }
                    put(rows,"media_row_"+count,"pending:" + flag(cursor,1) + ",trashed:" + flag(cursor,2)
                            + ",age_min:" + age + ",owner:" + owner(cursor.isNull(6) ? null : cursor.getString(6))
                            + ",folder:" + folder(cursor.isNull(5) ? null : cursor.getString(5))
                            + ",size0:" + (cursor.isNull(4) ? UNKNOWN : cursor.getLong(4) == 0 ? "1" : "0")
                            + ",file:" + open(client, ContentUris.withAppendedId(files, cursor.getLong(0))));
                }
            }
        } catch (Exception | LinkageError failure) {
            put(out,"media_rows",NA);   // Never serialize exception text: it can name a file.
            return out.toString();
        }
        put(out,"media_rows",Integer.toString(count));
        return out.append(rows).toString();
    }

    private static String flag(Cursor cursor, int column) {
        return cursor.isNull(column) ? UNKNOWN : cursor.getInt(column) == 0 ? "0" : "1";
    }

    // "unknown": none stored, or the provider withheld it.
    private static String owner(String name) {
        if (name == null) return UNKNOWN;
        for (String[] row : OWNERS) if (row[0].equals(name)) return row[1];
        return "other";
    }

    private static String folder(String path) {
        if (path == null) return UNKNOWN;
        for (String[] row : FOLDERS)
            if (path.regionMatches(true,0,row[0],0,row[0].length())) return row[1];
        return "other";
    }

    // The provider opens the row's file, read only. Nothing is read from it.
    private static String open(ContentProviderClient client, Uri item) {
        try (ParcelFileDescriptor file = client.openFile(item, "r")) {
            if (file == null) return "failed";
            return file.getStatSize() == 0 ? "empty" : "ok";
        } catch (FileNotFoundException e) {
            String why = e.getMessage();
            return why != null && why.contains("ENOENT") ? "missing" : "failed";
        } catch (Exception e) {
            return UNKNOWN;
        }
    }
}
