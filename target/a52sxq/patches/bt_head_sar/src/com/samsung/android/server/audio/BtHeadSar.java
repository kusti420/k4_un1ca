package com.samsung.android.server.audio;

import android.bluetooth.BluetoothAdapter;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.os.Handler;
import android.os.HandlerThread;
import android.os.Looper;
import android.os.Message;
import android.util.Slog;

/**
 * Lowers the Bluetooth transmit power while the earpiece is in use, as the stock A52s Bluetooth app does.
 *
 * AudioDeviceBroker owns the earpiece state and reports each change with setEar(). BluetoothManagerService owns the
 * Bluetooth state and reports each change with ACTION_STATE_CHANGED; when the Bluetooth process dies it reports
 * TURNING_OFF and OFF, then ON after the restart. Both arrive as events on one own thread, the only one that touches
 * the fields or calls Bluetooth, so a stuck Bluetooth process cannot hold up audio.
 *
 * States: Bluetooth not on (only remember the ear) and Bluetooth on (the controller has the current mode).
 * The mode is sent when Bluetooth comes on and when the ear state changes while it is on, never otherwise.
 */
public final class BtHeadSar extends Handler {
    private static final String TAG = "BtHeadSar";
    private static final int MSG_EAR = 1;

    private static BtHeadSar sInstance; // AudioDeviceBroker's thread only

    private boolean mEar;
    private boolean mBtOn;

    private BtHeadSar(Looper looper) {
        super(looper);
    }

    /** From AudioDeviceBroker's thread before its first message; Bluetooth is only started later in the boot. */
    public static void start(Context context) {
        HandlerThread thread = new HandlerThread(TAG);
        thread.start();
        BtHeadSar sar = new BtHeadSar(thread.getLooper());
        // The broadcast goes to the user in the foreground and its profiles, not to user 0.
        context.registerReceiverForAllUsers(sar.new StateReceiver(),
                new IntentFilter(BluetoothAdapter.ACTION_STATE_CHANGED), null, sar, Context.RECEIVER_NOT_EXPORTED);
        sInstance = sar;
    }

    /** From AudioDeviceBroker's thread, when the earpiece starts or stops being the call output. */
    public static void setEar(boolean ear) {
        sInstance.obtainMessage(MSG_EAR, ear ? 1 : 0, 0).sendToTarget();
    }

    @Override
    public void handleMessage(Message msg) {
        boolean ear = msg.arg1 == 1;
        if (ear == mEar) return;
        mEar = ear;
        if (mBtOn) send();
    }

    void onBluetooth(boolean on) {
        if (on == mBtOn) return; // the same change, once more for each profile of the user
        mBtOn = on;
        if (on) send();
    }

    private void send() {
        int mode = mEar ? 1 : 0;
        try {
            BluetoothAdapter adapter = BluetoothAdapter.getDefaultAdapter();
            boolean sent = adapter != null && adapter.setBtSarBackOff(mode);
            // false: Bluetooth is going down; its next ON sends the state of that moment
            Slog.i(TAG, "HCI FC2D 26 0" + mode + (sent ? " sent" : " not sent, Bluetooth is not on"));
        } catch (RuntimeException | LinkageError e) {
            // an error of the Bluetooth app must not end system_server
            Slog.e(TAG, "HCI FC2D 26 0" + mode + " failed", e);
        }
    }

    final class StateReceiver extends BroadcastReceiver {
        @Override
        public void onReceive(Context context, Intent intent) {
            onBluetooth(intent.getIntExtra(BluetoothAdapter.EXTRA_STATE, BluetoothAdapter.ERROR)
                    == BluetoothAdapter.STATE_ON);
        }
    }
}
