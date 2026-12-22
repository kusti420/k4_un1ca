package com.samsung.android.settings.extended.ui;

import android.content.om.OverlayInfo;
import android.content.om.OverlayManager;
import android.os.Process;
import android.util.Log;

import com.android.settings.core.TogglePreferenceController;

/**
 * K4_UN1CA Settings > UI settings > "One UI 6 volume panel" (patch volume_oneui6_style, fragment settings.sh).
 * Switches the runtime resource overlay com.android.systemui.theme.oneui6volume (the One UI 6 look of Samsung's volume
 * panel: slim dark pill; SystemUI's hooks of the patch follow the overlay) through OverlayManager; hidden when the overlay is not
 * installed. SystemUI takes the change as a CONFIG_ASSETS_PATHS configuration change and rebuilds the volume panel.
 */
public class OneUi6VolumeController extends TogglePreferenceController implements Runnable {
    private static final String TAG = "OneUi6Volume";
    private static final String OVERLAY = "com.android.systemui.theme.oneui6volume";
    // All requests, from every controller instance, go through one worker at a time; it applies the newest state and
    // loops until no newer request came in while its binder call ran. Guarded by the class object.
    private static boolean sWant;
    private static int sSeq;
    private static boolean sRunning;

    public OneUi6VolumeController(android.content.Context context, String key) {
        super(context, key);
    }

    private OverlayInfo info() {
        try {
            OverlayManager om = mContext.getSystemService(OverlayManager.class);
            if (om == null) return null;
            return om.getOverlayInfo(OVERLAY, Process.myUserHandle());
        } catch (RuntimeException e) {
            return null;
        }
    }

    @Override
    public int getAvailabilityStatus() {
        return info() != null ? 0 : 3;   // AVAILABLE : UNSUPPORTED_ON_DEVICE
    }

    @Override
    public boolean isChecked() {
        synchronized (OneUi6VolumeController.class) {
            if (sRunning) return sWant;
        }
        OverlayInfo i = info();
        return i != null && i.isEnabled();
    }

    @Override
    public boolean setChecked(boolean checked) {
        boolean start;
        synchronized (OneUi6VolumeController.class) {
            sWant = checked;
            sSeq++;
            start = !sRunning;
            sRunning = true;
        }
        if (start) new Thread(this, TAG).start();
        return true;
    }

    @Override
    public void run() {
        for (;;) {
            boolean want;
            int seq;
            synchronized (OneUi6VolumeController.class) {
                want = sWant;
                seq = sSeq;
            }
            try {
                OverlayManager om = mContext.getSystemService(OverlayManager.class);
                om.setEnabled(OVERLAY, want, Process.myUserHandle());
            } catch (RuntimeException e) {
                Log.w(TAG, "Could not switch the One UI 6 volume overlay", e);
            }
            synchronized (OneUi6VolumeController.class) {
                if (sSeq == seq) {
                    sRunning = false;
                    return;
                }
            }
        }
    }
}
