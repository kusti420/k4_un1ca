package com.samsung.android.settings.extended.ui;

import android.content.ContentProvider;
import android.content.ContentValues;
import android.content.pm.PackageManager;
import android.database.Cursor;
import android.net.Uri;
import android.os.Binder;
import android.os.Bundle;
import java.util.concurrent.atomic.AtomicBoolean;

/** Exported for one caller: SystemUI, which may not read the radio log itself.
 * One method, one read at a time, only K4Radio's labels and numbers go back. */
public final class K4RadioProvider extends ContentProvider {
    private static final AtomicBoolean BUSY = new AtomicBoolean();
    private static final AtomicBoolean FREEZING = new AtomicBoolean();

    @Override public boolean onCreate() { return true; }

    @Override public Bundle call(String method, String arg, Bundle extras) {
        int allowed;
        try { allowed = getContext().getPackageManager().getPackageUid("com.android.systemui",0); }
        catch (PackageManager.NameNotFoundException missing) { throw new SecurityException("K4 SystemUI only"); }
        if (Binder.getCallingUid() != allowed) throw new SecurityException("K4 SystemUI only");
        if ("wake_on".equals(method) || "wake_off".equals(method)) {
            long identity = Binder.clearCallingIdentity();
            try {
                K4Wake.screen(getContext(),"wake_on".equals(method),extras == null ? 0 : extras.getLong("at",0));
            }
            finally { Binder.restoreCallingIdentity(identity); }
            return null;
        }
        if ("path".equals(method)) {
            // SystemUI's step ring. Nothing goes back.
            long identity = Binder.clearCallingIdentity();
            try { if (extras != null) K4Paths.update(getContext(),extras); }
            finally { Binder.restoreCallingIdentity(identity); }
            return null;
        }
        if ("freeze".equals(method)) {
            // Only on the user's tap, one at a time: four bounded dumps reduced to fixed words.
            if (!FREEZING.compareAndSet(false,true)) return null;
            Bundle answer = new Bundle();
            long identity = Binder.clearCallingIdentity();
            try { answer.putString("freeze",K4Freeze.snapshot()); }
            finally {
                Binder.restoreCallingIdentity(identity);
                FREEZING.set(false);
            }
            return answer;
        }
        if (!"radio".equals(method)) return null;
        Bundle result = new Bundle();
        if (!BUSY.compareAndSet(false,true)) {
            result.putString("radio","status=busy\n");
            return result;
        }
        long token = Binder.clearCallingIdentity();
        try {
            String answer = K4Radio.moment(extras == null ? 0 : extras.getLong("since",0));
            if (answer.startsWith("status=ok\n") || answer.startsWith("status=cut\n")) answer += K4Radio.held(getContext());
            result.putString("radio",answer);
        }
        finally {
            Binder.restoreCallingIdentity(token);
            BUSY.set(false);
        }
        return result;
    }

    @Override public Cursor query(Uri uri, String[] p, String s, String[] a, String o) { return null; }
    @Override public String getType(Uri uri) { return null; }
    @Override public Uri insert(Uri uri, ContentValues v) { throw new UnsupportedOperationException(); }
    @Override public int update(Uri uri, ContentValues v, String s, String[] a) { throw new UnsupportedOperationException(); }
    @Override public int delete(Uri uri, String s, String[] a) { throw new UnsupportedOperationException(); }
}
