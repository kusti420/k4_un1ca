package android.content;
import android.os.*;
public class Context {
    public static final int RECEIVER_NOT_EXPORTED = 4;
    public BroadcastReceiver receiver; public String action; public Handler scheduler;
    /** Only an all-user receiver sees the broadcasts of a second user. */
    public Intent registerReceiverForAllUsers(BroadcastReceiver r, IntentFilter f, String perm, Handler h, int flags) {
        if (receiver != null) throw new IllegalStateException("registered twice");
        receiver = r; action = f.action; scheduler = h;
        return null;
    }
    public void broadcast(int state) { Queue.post(() -> receiver.onReceive(this, new Intent(state))); }
}
