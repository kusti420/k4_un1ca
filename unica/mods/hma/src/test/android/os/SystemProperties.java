package android.os;

import java.util.Map;

/** Host fake: a property map; like init, a value over 91 characters is refused. */
public class SystemProperties {
    public static final Map<String, String> MAP = new java.util.concurrent.ConcurrentHashMap<>();
    public static int level = 4;
    public static int getInt(String key, int fallback) {
        return key.equals("persist.sys.setup_defaults_v1") ? level : fallback;
    }
    public static boolean failSets = false;

    public static String failureKey;
    public static String fault;
    public static int writes;

    public static void inject(String mode, int index) {
        fault = mode;
        failureKey = "persist.sys.hma_list." + index;
        writes = 0;
    }

    public static String get(String k, String d) {
        if (k.equals(failureKey) && "get".equals(fault)) throw new RuntimeException("read failed");
        String v = MAP.get(k);
        return v == null ? d : v;
    }

    public static void set(String k, String v) {
        writes++;
        boolean hit = k.equals(failureKey);
        if (hit && "global".equals(fault)) failSets = true;
        if (failSets) throw new RuntimeException("set failed");
        if (hit && "sticky".equals(fault)) throw new RuntimeException("key unavailable");
        if (hit) failureKey = null;
        if (hit && "before".equals(fault)) throw new RuntimeException("refused");
        if (hit && "drop".equals(fault)) return;
        if (v.length() > 91) throw new IllegalArgumentException("value too long: " + k);
        if (v.isEmpty()) MAP.remove(k); else MAP.put(k, v);
        if (hit && "after".equals(fault)) throw new RuntimeException("acknowledgment lost");
    }
}
