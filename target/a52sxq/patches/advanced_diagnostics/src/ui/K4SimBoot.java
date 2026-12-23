package com.android.systemui.k4;

import android.content.Context;
import android.content.SharedPreferences;
import android.os.SystemClock;
import android.provider.Settings;

/** Owner of the sim_boot verdict: a slot that held a SIM before is absent at the first sample after
 * a restart. Fed by K4Network's SIM samples, never polled. Keeps the boot number and two slot bit
 * masks in the recorder's preferences (erased on stop and clear), never an identifier. A slot that
 * never held a SIM, a SIM switched off in Settings and anything unreadable yield no verdict. */
final class K4SimBoot {
    // Later than this a first sample says nothing about the start of the boot.
    static final long WINDOW_MS = 600000;
    private final Context context;
    private int missing; // used before and still absent in this boot, one bit per slot

    K4SimBoot(Context context) { this.context = context; }

    /** presence holds present, absent or unknown per slot. quiet: airplane mode on or unreadable.
     * Returns ok or bad when a previously used slot was judged, else null. */
    String sample(int slots, String[] presence, boolean quiet) {
        if (slots != 1 && slots != 2) return null;
        try {
            int boot = Settings.Global.getInt(context.getContentResolver(),Settings.Global.BOOT_COUNT,-1);
            if (boot < 0) return null;
            SharedPreferences prefs = context.getSharedPreferences("k4_diagnostics",Context.MODE_PRIVATE);
            int used = prefs.getInt("slot_used",0);
            int done = prefs.getInt("slot_boot",-1) == boot ? prefs.getInt("slot_done",0) : 0;
            int oldUsed = used, oldDone = done;
            boolean early = SystemClock.elapsedRealtime() <= WINDOW_MS;
            boolean judged = false;
            for (int i = 0; i < 2; i++) {
                int bit = 1 << i;
                boolean waiting = (missing & bit) != 0;
                if (i >= slots) { missing &= ~bit; judged |= waiting; continue; }
                // Samsung's SIM card manager writes 0 when the user switches a SIM off.
                if (Settings.Global.getInt(context.getContentResolver(),"phone"+(i+1)+"_on",1) == 0) {
                    missing &= ~bit; judged |= waiting; used &= ~bit; done |= bit;
                } else if ("present".equals(presence[i])) {
                    judged |= waiting || ((done & bit) == 0 && (used & bit) != 0);
                    missing &= ~bit; used |= bit; done |= bit;
                } else if ("absent".equals(presence[i]) && (done & bit) == 0 && !quiet && early) {
                    // Forgotten until seen again, so a removed card is reported after one boot only.
                    if ((used & bit) != 0) { missing |= bit; used &= ~bit; judged = true; }
                    done |= bit;
                }
            }
            if (used != oldUsed || done != oldDone)
                prefs.edit().putInt("slot_used",used).putInt("slot_done",done).putInt("slot_boot",boot).apply();
            if (!judged) return null;
            return missing != 0 ? "bad" : "ok";
        } catch (RuntimeException unavailable) {
            return null;
        }
    }
}
