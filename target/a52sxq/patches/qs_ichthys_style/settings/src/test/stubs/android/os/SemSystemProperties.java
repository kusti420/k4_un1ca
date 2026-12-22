package android.os;

/** Host test stand-in: an in-memory property store (unset = "", as SemSystemProperties.get answers). */
public class SemSystemProperties {
    public static final java.util.HashMap<String, String> VALUES = new java.util.HashMap<>();

    public static String get(String key) {
        String v = VALUES.get(key);
        return v != null ? v : "";
    }

    public static String throwOnSet, ignoreSet;

    public static void set(String key, String val) {
        if (key.equals(throwOnSet)) throw new SecurityException(key);
        if (!key.equals(ignoreSet)) VALUES.put(key, val);
    }
}
