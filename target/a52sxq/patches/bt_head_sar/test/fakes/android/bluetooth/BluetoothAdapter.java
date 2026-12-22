package android.bluetooth;
import java.util.*;
/** The phone's Bluetooth: the shipped setBtSarBackOff, which answers false unless the state is ON. */
public class BluetoothAdapter {
    public static final String ACTION_STATE_CHANGED = "android.bluetooth.adapter.action.STATE_CHANGED";
    public static final String EXTRA_STATE = "android.bluetooth.adapter.extra.STATE";
    public static final int ERROR = Integer.MIN_VALUE;
    public static final int STATE_ON = 12;
    public static boolean exists = true, processDead;
    public static int state = 10;
    public static Throwable fault;
    public static final List<Integer> hci = new ArrayList<>();
    public static int calls;
    public static BluetoothAdapter getDefaultAdapter() { return exists ? new BluetoothAdapter() : null; }
    public boolean setBtSarBackOff(int mode) {
        if (!android.os.Queue.onThread) throw new AssertionError("Bluetooth called on the audio thread");
        calls++;
        if (fault instanceof RuntimeException) throw (RuntimeException) fault;
        if (fault instanceof Error) throw (Error) fault;
        if (state != STATE_ON || processDead) return false;
        hci.add(mode);
        return true;
    }
}
