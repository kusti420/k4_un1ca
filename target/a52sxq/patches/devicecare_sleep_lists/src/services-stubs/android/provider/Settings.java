package android.provider;
public final class Settings {
    public static final class Global {
        public static android.net.Uri getUriFor(String n) { return null; }
        public static String getString(android.content.ContentResolver c, String n) { return null; }
        public static boolean putString(android.content.ContentResolver c, String n, String v) { return false; }
    }
    public static final class Secure {
        public static String getStringForUser(android.content.ContentResolver c, String n, int u) { return null; }
        public static boolean putStringForUser(android.content.ContentResolver c, String n, String v, int u) { return false; }
    }
}
