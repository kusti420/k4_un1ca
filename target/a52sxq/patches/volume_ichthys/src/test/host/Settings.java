package android.provider;
public class Settings {
    public static class Secure {
        public static int getInt(android.content.ContentResolver resolver, String key, int fallback) {
            return fallback;
        }
    }
}
