package com.samsung.android.app.aodservice.common.utils.settings;
import android.content.ContentResolver;
import android.database.ContentObserver;
/** The shape of the shipped plugin: one per class loader, final fields c and f. */
public final class SettingsHelper {
    public static final class K1 extends ContentObserver {}
    public final ContentResolver c;
    public final K1 f = new K1();
    public SettingsHelper(ContentResolver r) { c = r; }
    public void registerAll() { for (int i = 0; i < 115; i++) c.registerContentObserver(f); }
}
