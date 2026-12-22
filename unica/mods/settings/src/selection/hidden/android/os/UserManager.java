package android.os;
public abstract class UserManager {
    public static native UserManager get(android.content.Context c);
    public abstract java.util.List<android.content.pm.UserInfo> getUsers();
}
