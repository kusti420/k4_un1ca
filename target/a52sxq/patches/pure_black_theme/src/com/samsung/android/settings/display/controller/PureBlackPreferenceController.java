// Source of ../../../../../PureBlackPreferenceController.smali (regenerate with ../../../../build.sh, which also puts
// the comment block below at the top of the smali). stubs/ only mirror the SecSettings classes it links against.
package com.samsung.android.settings.display.controller;

import android.content.om.OverlayInfo;
import android.content.om.OverlayManager;
import android.os.Process;
import android.util.Log;

public class PureBlackPreferenceController extends com.android.settings.display.HdrBrightnessPreferenceController implements Runnable {
    // All requests, from every controller instance, go through one worker at a time; it applies the newest state and
    // loops until no newer request came in while its binder call ran. Guarded by the class object.
    private static boolean sWant;
    private static int sSeq;
    private static boolean sRunning;

    public PureBlackPreferenceController(android.content.Context context, String key) {
        super(context, key);
    }

    private OverlayInfo info() {
        try {
            OverlayManager om = mContext.getSystemService(OverlayManager.class);
            if (om == null) return null;
            return om.getOverlayInfo("com.android.theme.surface.pureblack", Process.myUserHandle());
        } catch (RuntimeException e) {
            return null;
        }
    }

    @Override
    public int getAvailabilityStatus() {
        return info() != null ? 0 : 3;
    }

    @Override
    public boolean isChecked() {
        synchronized (PureBlackPreferenceController.class) {
            if (sRunning) return sWant;
        }
        OverlayInfo i = info();
        return i != null && i.isEnabled();
    }

    @Override
    public boolean setChecked(boolean checked) {
        boolean start;
        synchronized (PureBlackPreferenceController.class) {
            sWant = checked;
            sSeq++;
            start = !sRunning;
            sRunning = true;
        }
        if (start) new Thread(this, "PureBlackSurface").start();
        return true;
    }

    @Override
    public void run() {
        for (;;) {
            boolean want;
            int seq;
            synchronized (PureBlackPreferenceController.class) {
                want = sWant;
                seq = sSeq;
            }
            try {
                OverlayManager om = mContext.getSystemService(OverlayManager.class);
                om.setEnabled("com.android.theme.surface.pureblack", want, Process.myUserHandle());
            } catch (RuntimeException e) {
                Log.w("PureBlackSurface", "Could not switch the pure black overlay", e);
            }
            synchronized (PureBlackPreferenceController.class) {
                if (sSeq == seq) {
                    sRunning = false;
                    return;
                }
            }
        }
    }
}
