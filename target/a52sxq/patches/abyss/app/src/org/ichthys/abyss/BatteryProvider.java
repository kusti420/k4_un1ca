package org.ichthys.abyss;

import android.content.ContentProvider;
import android.content.ContentValues;
import android.database.Cursor;
import android.net.Uri;
import android.os.Binder;
import android.os.Bundle;
import java.io.File;
import java.util.ArrayList;
import java.util.List;

/** Non-exported. Device Care shares the owner system UID. Never return individual records. */
public final class BatteryProvider extends ContentProvider {
    @Override public boolean onCreate() { return true; }

    @Override public Bundle call(String method, String arg, Bundle in) {
        if (Binder.getCallingUid() != 1000 || android.os.Process.myUid() != 1000
                || !"usage".equals(method) || in == null) return null;
        long from = in.getLong("start_ms", -1), until = in.getLong("end_ms", -1);
        if (from < 0 || until <= from) return null;
        List<BatterySession> rows = new ArrayList<>();
        boolean partial = BatterySession.read(new File("/data/misc/abyss/out"), Enter.state(), rows);
        BatteryPeriod p = BatteryPeriod.of(rows, from, until);
        Bundle out = new Bundle();
        out.putDouble("mah", p.total);
        out.putLong("duration_ms", p.duration);
        out.putBoolean("partial", partial || p.invalid || p.partial || p.unavailable);
        double factor = in.getDouble("percent_per_mah", Double.NaN);
        if (Double.isFinite(factor) && factor >= 0)
            out.putDouble("percent", Math.round(Math.min(100, p.total * factor) * 10) / 10.0);
        return out;
    }

    @Override public Cursor query(Uri u, String[] p, String s, String[] a, String o) { return null; }
    @Override public String getType(Uri u) { return null; }
    @Override public Uri insert(Uri u, ContentValues v) { throw new UnsupportedOperationException(); }
    @Override public int delete(Uri u, String s, String[] a) { throw new UnsupportedOperationException(); }
    @Override public int update(Uri u, ContentValues v, String s, String[] a) { throw new UnsupportedOperationException(); }
}
