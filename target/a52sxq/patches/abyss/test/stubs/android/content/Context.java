package android.content;

import android.os.UserManager;

public class Context {
    public UserManager users;
    public boolean fail;
    public <T> T getSystemService(Class<T> service) {
        if (fail) throw new IllegalStateException();
        return service.cast(users);
    }
}
