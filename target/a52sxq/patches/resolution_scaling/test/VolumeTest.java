package android.app;

import android.content.SharedPreferences;
import android.content.SharedPreferences.Editor;
import java.lang.reflect.Proxy;
import java.util.HashMap;
import java.util.Locale;
import java.util.Map;

/** Host-only preference store. Editors stage changes until apply/commit. */
public final class VolumeTest {
    private static final String Y = "VolumeStarYLocation";
    private static final int[] HEIGHTS = {2400, 1600, 1200};
    private int height;
    private final Map<String,Object> disk = new HashMap<>();

    private static Object proxy(Class<?> type, java.lang.reflect.InvocationHandler h) {
        return Proxy.newProxyInstance(type.getClassLoader(), new Class<?>[]{type}, h);
    }

    private Editor editor() {
        Map<String,Object> changes = new HashMap<>();
        boolean[] clear = {false};
        return (Editor) proxy(Editor.class, (self, m, args) -> {
            switch (m.getName()) {
                case "apply":
                case "commit":
                    if (clear[0]) disk.clear();
                    changes.forEach((k,v) -> {
                        if (v == null) disk.remove(k);
                        else disk.put(k, v);
                    });
                    changes.clear();
                    clear[0] = false;
                    return true;
                case "clear": clear[0] = true; break;
                case "remove": changes.put((String) args[0], null); break;
                default:
                    if (!m.getName().startsWith("put")) throw new AssertionError(m);
                    changes.put((String) args[0], args[1]);
            }
            return self;
        });
    }

    private SharedPreferences open() {
        SharedPreferences raw = (SharedPreferences) proxy(SharedPreferences.class, (self, m, args) -> {
            switch (m.getName()) {
                case "edit": return editor();
                case "contains": return disk.containsKey(args[0]);
                case "getAll": return new HashMap<>(disk);
                default:
                    if (!m.getName().startsWith("get")) throw new AssertionError(m);
                    return disk.getOrDefault(args[0], args[1]);
            }
        });
        return new VolumePosition(raw, () -> height);
    }

    private static void check(boolean ok, String label) {
        if (!ok) throw new AssertionError(label);
    }

    private void verify(SharedPreferences prefs, int raw, int source) {
        int actual = prefs.getInt(Y, -999);
        int expected = (int) Math.round((double) raw * height / source);
        check(actual == expected, source + " -> " + height + " expected " + expected + " got " + actual);
        check(Integer.valueOf(raw).equals(disk.get(Y)), "raw Y changed");
    }

    private void run() {
        for (int source : HEIGHTS) {
            disk.clear();
            height = source;
            SharedPreferences p = open();
            Editor pending = p.edit().putString("name", "panel").putInt(Y, 503).putInt("other", 503);
            check(disk.isEmpty(), "premature write");
            pending.apply();
            for (int target : HEIGHTS) {
                height = target;
                verify(p, 503, source);
                if (source == 2400) System.out.println("geometry VolumeStar " + (target * 9 / 20) + " " + p.getInt(Y, -1));
                verify(open(), 503, source);
                check(p.getInt("other", 0) == 503 && "panel".equals(p.getString("name", "")), "other prefs");
                System.out.printf(Locale.ROOT, "VolumeStar %d -> %d y=%d normalized=%.6f original=%.6f%n",
                        source, target, p.getInt(Y, -1), p.getInt(Y, -1)/(double) target, 503.0/source);
            }
            height = source == 2400 ? 1200 : 2400;
            int saved = height;
            check(p.edit().putInt(Y, 503).commit(), "commit failed");
            height = source;
            verify(open(), 503, saved);
            p.edit().putInt(Y, -1).apply();
            height = saved;
            check(open().getInt(Y, 0) == -1 && Integer.valueOf(-1).equals(disk.get(Y)), "automatic reset");
        }
        for (boolean clear : new boolean[]{true, false}) {
            height = 2400;
            SharedPreferences p = open();
            p.edit().putInt(Y, 503).putInt("other", 7).apply();
            if (clear) p.edit().clear().apply();
            else p.edit().remove(Y).apply();
            check(!p.contains(Y) && p.getInt(Y, 41) == 41 && !disk.containsKey(Y), "missing default");
            check(clear ? disk.isEmpty() : disk.size() == 1 && disk.containsKey("other"), "orphan metadata");
            disk.put(Y, 503);
            height = 1600;
            verify(open(), 503, 1600);
            height = 1200;
            verify(open(), 503, 1600);
        }
        height = 1440;
        check(open().getInt(Y, 0) == 503, "unknown mode");
        height = 2400;
        disk.put(Y, 407);
        check(open().getInt(Y, 0) == 407, "partial restore must ignore stale metadata");
        System.out.println("VolumeStar 9/9 live and restart, re-save, automatic, unrelated, remove, clear and legacy passed");
    }

    public static void main(String[] args) {
        new VolumeTest().run();
    }
}
