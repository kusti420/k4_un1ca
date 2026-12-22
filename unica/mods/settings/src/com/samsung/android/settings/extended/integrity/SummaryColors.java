package com.samsung.android.settings.extended.integrity;

import android.content.Context;
import android.content.res.Configuration;

/**
 * The colours of a preference summary that has to stand out. Each reaches 4.5:1 on the card of its theme (light
 * #FCFCFC, dark #252525). A SecPreference keeps a colour once set, so the normal one is set again afterwards.
 */
public final class SummaryColors {
    private static boolean night(Context c) {
        return (c.getResources().getConfiguration().uiMode & Configuration.UI_MODE_NIGHT_MASK)
                == Configuration.UI_MODE_NIGHT_YES;
    }

    /** Waiting for a restart, or a warning. */
    public static int pending(Context c) {
        return night(c) ? 0xFFF57C00 : 0xFFB45309;
    }

    public static int bad(Context c) {
        return night(c) ? 0xFFFF6B5E : 0xFFD93025;
    }

    /** The theme's own summary colour. */
    public static int normal(Context c) {
        try {
            android.content.res.TypedArray a = c.obtainStyledAttributes(
                    new int[] {android.R.attr.textColorSecondary});
            int color = a.getColor(0, 0xFF888888);
            a.recycle();
            return color;
        } catch (RuntimeException e) {
            return 0xFF888888;
        }
    }
}
