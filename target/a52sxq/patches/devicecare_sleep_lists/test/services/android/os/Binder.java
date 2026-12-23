package android.os;
public class Binder {
    public static long clearCallingIdentity() { return 0; }
    public static void restoreCallingIdentity(long id) {}
}
