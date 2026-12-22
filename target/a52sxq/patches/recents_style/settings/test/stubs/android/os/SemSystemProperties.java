package android.os;

/** Test double: a property map instead of the real properties. */
public class SemSystemProperties {
    public static final java.util.Map<String, String> PROPS = new java.util.HashMap<>();

    public static String get(String key) {
        String v = PROPS.get(key);
        return v == null ? "" : v;
    }

    public static void set(String key, String val) {
        PROPS.put(key, val);
    }
}
