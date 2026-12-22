package android.os;

public final class UserManager {
    private final int user;

    public UserManager(int user) { this.user = user; }
    public boolean isSystemUser() { return user == 0; }
}
