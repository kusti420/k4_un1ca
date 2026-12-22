package android.content;

import android.database.Cursor;
import android.provider.Settings;

public class ContentResolver {
    public static boolean unavailable;
    public Cursor query(android.net.Uri uri, String[] projection, String where, String[] args, String order) {
        return unavailable ? null : new Cursor(Settings.System.value);
    }
}
