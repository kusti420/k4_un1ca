package android.provider;
public class Settings {
    public static class Secure {
        public static final android.net.Uri CONTENT_URI = null;
        public static native boolean putStringForUser(android.content.ContentResolver r, String k, String v, int id);
    }
}
