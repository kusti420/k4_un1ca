package android.content;
public abstract class Context {
    public static final int RECEIVER_NOT_EXPORTED = 4;
    public Intent registerReceiverForAllUsers(BroadcastReceiver receiver, IntentFilter filter, String permission,
            android.os.Handler scheduler, int flags) { throw new RuntimeException(); }
}
