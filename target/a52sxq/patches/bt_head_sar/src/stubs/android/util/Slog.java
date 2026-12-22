package android.util;
public final class Slog {
    public static int i(String tag, String msg) { throw new RuntimeException(); }
    public static int e(String tag, String msg, Throwable tr) { throw new RuntimeException(); }
}
