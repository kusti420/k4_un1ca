package com.samsung.android.settings.extended;

/** Host test: the caller is the owner (who else may change these: unica/mods/settings/test/owner_guard.py). */
public final class OwnerOnly {
    public static boolean isOwner(android.content.Context context) { return true; }
}
