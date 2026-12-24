package com.android.systemui.k4;

import android.content.ContentProvider;
import android.content.ContentValues;
import android.database.Cursor;
import android.net.Uri;
import android.os.Binder;
import android.os.Bundle;

/** Only the local, system-UID Settings page may operate the in-process recorder. */
public final class K4Diagnostics extends ContentProvider {
    @Override public boolean onCreate() {
        K4Events.indicator = on -> K4Freeze.show(getContext(), on);
        K4Events.init(getContext());
        return true;
    }

    @Override public Bundle call(String method, String arg, Bundle extras) {
        if (Binder.getCallingUid() != 1000 || !"com.android.settings".equals(getCallingPackage()))
            throw new SecurityException("K4 Settings only");
        long token = Binder.clearCallingIdentity();
        try { return K4Events.command(method); }
        finally { Binder.restoreCallingIdentity(token); }
    }

    @Override public Cursor query(Uri uri, String[] p, String s, String[] a, String o) { return null; }
    @Override public String getType(Uri uri) { return null; }
    @Override public Uri insert(Uri uri, ContentValues v) { throw new UnsupportedOperationException(); }
    @Override public int update(Uri uri, ContentValues v, String s, String[] a) { throw new UnsupportedOperationException(); }
    @Override public int delete(Uri uri, String s, String[] a) { throw new UnsupportedOperationException(); }
}
