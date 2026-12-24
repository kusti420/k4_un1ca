package android.provider;
public class Settings {
    public static class System {
        public static native int getIntForUser(android.content.ContentResolver r, String name, int def, int user);
        public static native android.net.Uri getUriFor(String name);
    }
}
