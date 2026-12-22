package com.android.systemui.volume.oneui;

import android.app.ActivityManager;
import android.content.ContentResolver;
import android.os.Bundle;
import android.provider.Settings;

import java.lang.reflect.Method;

/** The panel runs in persistent SystemUI, even when another full user is in front. */
final class VolumeUserSettings {
    private static final Method CURRENT = findCurrent();
    private static final int PER_USER_RANGE = 100_000;

    private VolumeUserSettings() {}

    private static Method findCurrent() {
        try {
            // SystemApi on One UI, absent from the public SDK.
            return ActivityManager.class.getMethod("getCurrentUser");
        } catch (ReflectiveOperationException | RuntimeException | LinkageError ignored) {
            return null;
        }
    }

    static int current() {
        if (CURRENT == null) return -1;
        try {
            return (Integer) CURRENT.invoke(null);
        } catch (ReflectiveOperationException | RuntimeException | LinkageError ignored) {
            return -1;
        }
    }

    static int timeout(ContentResolver resolver, String key, int fallback) {
        int user = current();
        if (user < 0) return fallback;
        int value = read(resolver, user, key, fallback, fallback);
        return user == current() ? value : fallback;
    }

    // Snapshot once per level gesture. A bound slider can survive a foreground switch.
    static int hapticUser(ContentResolver resolver) {
        int user = current();
        if (user < 0) return -1;
        int enabled = read(resolver, user, "volume_dialog_haptic_feedback", 1, 0);
        return enabled != 0 && user == current() ? user : -1;
    }

    private static int read(ContentResolver resolver, int user, String key, int absent, int failed) {
        try {
            // Keep the framework cache on the normal process-user touch path.
            if (user == android.os.Process.myUid() / PER_USER_RANGE) {
                if (absent == failed) return Settings.Secure.getInt(resolver, key, absent);
                // getInt returns the default for both an unset row and a failed read.
                // Confirm an ambiguous haptic default once per gesture, never per tick.
                int value = Settings.Secure.getInt(resolver, key, Integer.MIN_VALUE);
                if (value != Integer.MIN_VALUE) return value;
            }
            // Avoid an implicit process-user query fallback if the cross-user call fails.
            Bundle args = new Bundle();
            args.putInt("_user", user);
            Bundle result = resolver.call(Settings.Secure.CONTENT_URI, "GET_secure", key, args);
            if (result == null || !result.containsKey("value")) return failed;
            String value = (String) result.get("value");
            return value == null ? absent : Integer.parseInt(value);
        } catch (RuntimeException | LinkageError ignored) {
            return failed;
        }
    }
}
