package android.os;
public class SystemProperties {
    public static String get(String key, String def) { return def; }
    public static void set(String key, String val) {}
    public static int getInt(String key, int def) { return def; }
    public static void addChangeCallback(Runnable callback) {}
}
