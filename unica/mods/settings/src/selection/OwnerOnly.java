package com.samsung.android.settings.extended;

import android.content.Context;

/**
 * The one "is this the device owner's call" check for settings that change the whole device or every user.
 * Callable from other modules' code in SecSettings.apk: keep the name and signature, depend on nothing else here.
 */
public final class OwnerOnly {
    private OwnerOnly() {}

    /** True only when the calling context and its settings resolver are both user 0. */
    public static boolean isOwner(Context context) {
        return context.getUserId() == 0 && context.getContentResolver().getUserId() == 0;
    }
}
