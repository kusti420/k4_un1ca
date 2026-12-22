package android.provider;

import android.content.ContentResolver;

public class Settings {
    public static class System {
        public static boolean failRead, failWrite, reject, drop;
        public static int writes;
        public static String value;
        public static boolean nullRead;
        public static android.net.Uri getUriFor(String key) { return null; }

        public static String getString(ContentResolver cr, String key) {
            if (failRead) throw new SecurityException();
            return nullRead ? null : value;
        }

        public static int getInt(ContentResolver cr, String key, int fallback) {
            return value == null ? fallback : Integer.parseInt(getString(cr, key));
        }

        public static boolean putString(ContentResolver cr, String key, String v) {
            writes++;
            if (failWrite) throw new SecurityException();
            if (reject) return false;
            if (!drop) value = v;
            return true;
        }

        public static boolean putInt(ContentResolver cr, String key, int v) {
            return putString(cr, key, Integer.toString(v));
        }
    }
}
