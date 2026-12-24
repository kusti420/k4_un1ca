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
    public static java.util.function.Consumer<String> afterSet;
    public static int writes;

    public static void inject(String mode, int index) {
        fault = mode;
        failureKey = "persist.sys.hma_list." + index;
        writes = 0;
    }

    /** Property reads of any kind, for the cost check. */
    public static final java.util.concurrent.atomic.AtomicLong reads = new java.util.concurrent.atomic.AtomicLong();

    /** Like bionic: no handle for a property that does not exist yet; an existing handle follows the value. */
    public static Handle find(String k) {
        reads.incrementAndGet();
        return MAP.containsKey(k) ? new Handle(k) : null;
    }

    public static final class Handle {
        private final String key;
        private Handle(String key) { this.key = key; }
        public long getLong(long d) {
            reads.incrementAndGet();
            String v = MAP.get(key);
            return v == null ? d : Long.parseLong(v);
        }
    }

    public static String get(String k, String d) {
        reads.incrementAndGet();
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
        if (afterSet != null) afterSet.accept(k);
        if (hit && "after".equals(fault)) throw new RuntimeException("acknowledgment lost");
    }
}
