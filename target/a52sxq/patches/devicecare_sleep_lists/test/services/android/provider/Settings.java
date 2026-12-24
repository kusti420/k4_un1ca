package android.provider;
public final class Settings {
    public static final class Global {
        public static android.net.Uri getUriFor(String n) { return new android.net.Uri(n); }
        public static String getString(android.content.ContentResolver c, String n) { return c.global.get(n); }
        public static boolean putString(android.content.ContentResolver c, String n, String v) { if (v == null) c.global.remove(n); else c.global.put(n, v); return true; }
    }
    public static final class Secure {
        public static String getStringForUser(android.content.ContentResolver c, String n, int u) { return c.secure.get(u + "/" + n); }
        public static boolean putStringForUser(android.content.ContentResolver c, String n, String v, int u) { c.secure.put(u + "/" + n, v); return true; }
    }
}
