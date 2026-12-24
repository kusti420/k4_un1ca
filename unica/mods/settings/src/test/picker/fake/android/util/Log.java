package android.util;
public final class Log {
    public static final java.util.List<String> lines = new java.util.ArrayList<>();
    public static int w(String tag, String msg) { lines.add(msg); return 0; }
}
