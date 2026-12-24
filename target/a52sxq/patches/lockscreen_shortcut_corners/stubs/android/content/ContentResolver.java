package android.content;
public abstract class ContentResolver {
    public native void registerContentObserver(android.net.Uri uri, boolean descendants, android.database.ContentObserver o, int user);
    public native void unregisterContentObserver(android.database.ContentObserver o);
}
