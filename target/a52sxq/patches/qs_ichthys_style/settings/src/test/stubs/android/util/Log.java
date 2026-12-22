package android.util;

/** Host test stand-in (android.jar's Log throws "Stub!"). */
public final class Log {
    public static int warnings;
    public static String last;
    public static int w(String tag, String msg, Throwable t) {
        return 0;
    }

    public static int w(String tag, String msg) {
        warnings++;
        last = msg;
        return 0;
    }
}
