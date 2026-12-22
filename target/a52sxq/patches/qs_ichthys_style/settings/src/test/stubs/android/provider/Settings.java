package android.provider;

import android.content.ContentResolver;
import java.util.HashMap;

public final class Settings {
    public static String throwOnWrite;

    private static boolean write(HashMap<String, String> map, String key, String value) {
        if (key.equals(throwOnWrite)) throw new SecurityException(key);
        if (value == null) map.remove(key);
        else map.put(key, value);
        return true;
    }

    public static final class Global {
        public static final HashMap<String, String> values = new HashMap<>();
        public static int writes;
        public static String getString(ContentResolver cr, String key) { return values.get(key); }
        public static boolean putString(ContentResolver cr, String key, String value) {
            writes++;
            return !key.equals(cr.reject) && write(values, key, value);
        }
    }

    public static final class Secure {
        public static String getUriFor(String key) { return key; }
        public static String getString(ContentResolver cr, String key) {
            return key.equals(cr.hidden) ? null : cr.secure.get(key);
        }
        public static boolean putString(ContentResolver cr, String key, String value) {
            if (key.equals("k4_shoal_big_tiles") || key.equals("k4_shoal_junctions")
                    || key.equals("k4_shoal_seeded")) cr.seedWrites++;
            if (value == null && key.equals(cr.blockUndo)) {
                if (cr.throwOnDelete) throw new SecurityException(key);
                return cr.dropDelete;
            }
            if ("split_quick_panel".equals(key) && "1".equals(value) && cr.dropRestore) return true;
            if ("k4_shoal_prev_split".equals(key) && value == null && ++cr.deleteAttempts <= cr.failDeletes) {
                if (cr.changeOnFailure != null) cr.secure.put(cr.changeOnFailure, "0");
                if (cr.throwOnDelete) throw new SecurityException(key);
                return cr.dropDelete;
            }
            if (key.equals(cr.ignored)) return true;
            if (key.equals(cr.reject)) return false;
            write(cr.secure, key, value);
            if (value != null && key.equals(cr.throwAfter)) {
                if (cr.replaceAfter != null) cr.secure.put(cr.replaceAfter, "Edited");
                throw new SecurityException(key);
            }
            return true;
        }
        public static boolean putInt(ContentResolver cr, String key, int value) {
            return putString(cr, key, Integer.toString(value));
        }
    }

    public static final class System {
        public static String getString(ContentResolver cr, String key) { return cr.system.get(key); }
        public static boolean putString(ContentResolver cr, String key, String value) {
            if (key.equals(cr.ignored)) return true;
            return !key.equals(cr.reject) && write(cr.system, key, value);
        }
    }
}
