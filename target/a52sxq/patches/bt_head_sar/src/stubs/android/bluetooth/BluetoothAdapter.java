package android.bluetooth;
public class BluetoothAdapter {
    public static final String ACTION_STATE_CHANGED = "android.bluetooth.adapter.action.STATE_CHANGED";
    public static final String EXTRA_STATE = "android.bluetooth.adapter.extra.STATE";
    public static final int ERROR = Integer.MIN_VALUE;
    public static final int STATE_ON = 12;
    public static BluetoothAdapter getDefaultAdapter() { throw new RuntimeException(); }
    public boolean setBtSarBackOff(int mode) { throw new RuntimeException(); }
}
