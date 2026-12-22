package android.app;

public class ActivityManager {
    public static int current;
    public static boolean fail;

    public static int getCurrentUser() {
        if (fail) throw new IllegalStateException("user unavailable");
        return current;
    }
}
