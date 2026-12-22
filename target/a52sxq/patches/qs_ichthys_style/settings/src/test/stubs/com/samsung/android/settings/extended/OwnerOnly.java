package com.samsung.android.settings.extended;

/** Host test: the owner is the system user of the test's UserManager. */
public final class OwnerOnly {
    public static boolean isOwner(android.content.Context context) {
        return context.getSystemService(android.os.UserManager.class).isSystemUser();
    }
}
