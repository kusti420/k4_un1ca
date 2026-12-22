package android.content;

import android.os.UserManager;

public final class Context {
    private final ContentResolver resolver = new ContentResolver();
    private final UserManager users;

    public Context(int user) { users = user < 0 ? null : new UserManager(user); }
    public ContentResolver getContentResolver() { return resolver; }
    public <T> T getSystemService(Class<T> type) { return type.cast(users); }
}
