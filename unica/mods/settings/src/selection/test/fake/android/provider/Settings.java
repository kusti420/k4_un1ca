package android.provider;
public class Settings {
    public static class Secure {
        public static final android.net.Uri CONTENT_URI = new android.net.Uri();
        public static boolean putStringForUser(android.content.ContentResolver r, String k, String v, int id) { return r.write(k,v,id); }
    }
}
