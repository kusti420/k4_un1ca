package android.os;

/** Test double: an in-memory property store. */
public class SemSystemProperties {
    public static final java.util.Map<String, String> STORE = new java.util.HashMap<>();
    public static boolean FAIL;
    public static Runnable afterRead;

    public static String get(String k) {
        String v = STORE.get(k);
        if (afterRead != null) afterRead.run();
        return v == null ? "" : v;
    }

    public static void set(String k, String v) {
        if (FAIL) throw new RuntimeException("failed to set system property");
        STORE.put(k, v);
    }
}
