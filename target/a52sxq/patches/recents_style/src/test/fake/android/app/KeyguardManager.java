package android.app;

public class KeyguardManager {
    public static final java.util.Set<Integer> LOCKED = new java.util.HashSet<>();
    public boolean isDeviceLocked(int user) { return LOCKED.contains(user); }
}
