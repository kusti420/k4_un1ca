package android.os;

/** Host-test property store (replaces src/stubs' compile-only SemSystemProperties in test/run.sh). */
public class SemSystemProperties {
    public static final java.util.Map<String, String> STORE = new java.util.HashMap<>();

    public static String get(String key) {
        String v = STORE.get(key);
        return v == null ? "" : v;
    }

    public static void set(String key, String val) {
        STORE.put(key, val);
    }
}
