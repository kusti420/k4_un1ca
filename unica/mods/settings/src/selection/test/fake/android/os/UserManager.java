package android.os;
import android.content.pm.UserInfo;
import java.util.*;
public class UserManager {
    public static UserManager get(android.content.Context c) { return c.users; }
    public final List<UserInfo> ids = new ArrayList<>();
    public List<UserInfo> getUsers() { return ids; }
}
