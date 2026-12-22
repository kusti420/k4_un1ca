package android.os;

public class UserManager {
    public boolean system;
    public boolean foreground;
    public boolean isUserForeground() { return foreground; }
    public boolean isSystemUser() { return system; }
}
