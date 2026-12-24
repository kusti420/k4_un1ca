package android.provider;

public final class Settings {
    public static final class System {
        public static native String getStringForUser(android.content.ContentResolver resolver, String name, int user);
    }
}
