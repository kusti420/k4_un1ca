package android.content.pm;

public class PackageManager {
    public static final int GET_META_DATA = 128;
    public java.util.List<ResolveInfo> queryIntentActivities(android.content.Intent intent, int flags) {
        return java.util.List.of(new ResolveInfo());
    }
    // Restored selections may reference apps unavailable on this device.
    public static class NameNotFoundException extends Exception {}
    public ActivityInfo getActivityInfo(android.content.ComponentName name, int flags) throws NameNotFoundException { throw new NameNotFoundException(); }
    public ApplicationInfo getApplicationInfo(String name, int flags) throws NameNotFoundException { throw new NameNotFoundException(); }
}
