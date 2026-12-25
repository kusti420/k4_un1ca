package com.samsung.android.hardware.context;

import android.util.Log;
import java.util.function.IntConsumer;

/**
 * The A52s sensor hub reports the AOD light as an index (carrying status 101-104, reason 12), also when it was asked for
 * lux. AODService runs inside SystemUI and in its lux mode only stores that index. SemContextManager's dispatcher shows
 * each delivered event here first; SystemUI sets the sink for one AOD session. Everywhere else the sink stays null.
 * Source of K4AodIndex.smali, regenerate with src/build.sh.
 */
public final class K4AodIndex {
    public static volatile IntConsumer sink;

    private K4AodIndex() {}

    public static void event(SemContextEvent e) {
        IntConsumer s = sink;
        if (s == null || e == null || e.semContext == null || e.semContext.getType() != 51) return;
        try {
            SemContextCarryingDetection c = e.getCarryingDetectionContext();
            int status = c.getCarryingStatus();
            if (c.getCarryingReason() == 12 && status >= 101 && status <= 104) s.accept(status - 101);
        } catch (RuntimeException x) {
            Log.w("K4AodIndex", "AOD light index lost", x);
        }
    }
}
