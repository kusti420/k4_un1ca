package com.android.systemui.k4;

import android.content.Context;
import android.content.SharedPreferences;
import android.provider.Settings;

/** Lab only. Save four ternary values, never identifiers or untrusted strings.
 * A baseline is the last awake observation, not a claim about a restart cause. */
final class K4Baseline {
    private static final String BOOT = "lab_boot", RADIOS = "lab_radios";
    private static final String[][] STATES = {
        {"wifi","on","off"}, {"sim","present","absent"},
        {"data","connected","disconnected"}, {"airplane","on","off"}
    };
    private final int boot;
    private final SharedPreferences prefs;
    private int radios;

    K4Baseline(Context context, SharedPreferences prefs) {
        this.prefs = prefs;
        int n;
        try {
            n = Settings.Global.getInt(context.getContentResolver(),Settings.Global.BOOT_COUNT,-1);
        } catch (RuntimeException unavailable) { n = -1; }
        boot = n;
    }

    static SharedPreferences.Editor erase(SharedPreferences.Editor editor) {
        // K4SimBoot's slot memory goes with the recording too.
        return editor.remove(BOOT).remove(RADIOS).remove("slot_used").remove("slot_boot").remove("slot_done");
    }

    void restore(K4Network.Sink sink) {
        int previous = prefs.getInt(BOOT,-1), saved = prefs.getInt(RADIOS,0);
        // Consume once. A crash before fresh samples must not reuse stale observations.
        erase(prefs.edit()).apply();
        if (previous < 0 || boot < previous || boot-previous > 1 || saved <= 0 || saved > 255) return;
        for (int i=0;i<4;i++) if (((saved >> (i*2)) & 3) == 3) return;
        sink.event("baseline","begin");
        for (int i=0;i<4;i++) {
            int state = (saved >> (i*2)) & 3;
            if (state != 0) sink.event(STATES[i][0],STATES[i][state]);
        }
        if (boot != previous) sink.event("reboot","begin");
        // Seed the previous observations but require actual fresh readings for comparison.
        for (String[] row : STATES) sink.event(row[0],"unknown");
        if (boot != previous) sink.event("reboot","end");
        sink.event("baseline","end");
    }

    void observe(String key,String value) {
        if (boot < 0) return;
        for (int i=0;i<4;i++) {
            String[] row=STATES[i];
            if (!row[0].equals(key)) continue;
            int state = row[1].equals(value) ? 1 : row[2].equals(value) ? 2 : 0;
            int next = (radios & ~(3 << (i*2))) | (state << (i*2));
            if (next != radios) {
                radios = next;
                prefs.edit().putInt(BOOT,boot).putInt(RADIOS,radios).apply();
            }
            return;
        }
    }
}
