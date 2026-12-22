package android.content;

import android.database.Cursor;
import android.net.Uri;
import android.os.Bundle;

public abstract class ContentResolver {
    public abstract Bundle call(String authority, String method, String arg, Bundle extras);

    public abstract Cursor query(Uri uri, String[] projection, String selection, String[] args, String order);
}
