package com.android.systemui.samsung.quicksetting.shoal;

import android.app.ActivityManager;
import android.content.ContentResolver;
import android.content.Context;
import android.database.ContentObserver;
import android.os.Handler;
import android.os.UserHandle;
import android.provider.Settings;
import android.util.Log;

/**
 * The foreground user's settings, for every reader in the panel. SystemUI is one process of the system user, so its own
 * resolver shows the owner's values to a second user or guest, while the Settings switches write the current user's.
 * A work profile or Secure Folder is never the foreground user, so the parent's settings apply to it.
 * An unknown user gets the defaults, never the owner's values. An unset key is the default, too.
 */
final class ShoalUser {
    private static final String TAG = "ShoalQs";
    static final String[] NONE = {};

    private ShoalUser() {}

    static int foreground() {
        try {
            return (Integer) ActivityManager.class.getMethod("getCurrentUser").invoke(null);
        } catch (Throwable t) {
            Log.w(TAG, "user: unknown foreground user", t);
            return -1;
        }
    }

    private static ContentResolver resolver(Context base, int user) {
        if (user < 0) return null;
        try {
            UserHandle target = (UserHandle) UserHandle.class.getMethod("of", int.class).invoke(null, user);
            if (target.equals(android.os.Process.myUserHandle())) return base.getContentResolver();
            return ((Context) Context.class.getMethod("createContextAsUser", UserHandle.class, int.class)
                    .invoke(base, target, 0)).getContentResolver();
        } catch (Throwable t) {
            Log.w(TAG, "user: no settings for user " + user, t);
            return null;
        }
    }

    /** The foreground user's resolver for one read; null when unknown. Never keep it. */
    static ContentResolver resolver(Context base) {
        return resolver(base, foreground());
    }

    static int secureInt(Context base, String key, int def) {
        ContentResolver cr = resolver(base);
        return cr == null ? def : Settings.Secure.getInt(cr, key, def);
    }

    static int systemInt(Context base, String key, int def) {
        ContentResolver cr = resolver(base);
        return cr == null ? def : Settings.System.getInt(cr, key, def);
    }

    static String secureString(Context base, String key) {
        ContentResolver cr = resolver(base);
        return cr == null ? null : Settings.Secure.getString(cr, key);
    }

    /** Observes keys of the foreground user. Call bind() again after a user switch; it moves the registrations. */
    static final class Watch {
        private final Context base;
        private final Handler handler;
        private final Runnable changed;
        private final String[] secure, system;
        private ContentResolver resolver;
        private volatile ContentObserver observer;
        private volatile int user = -1;
        private int seen = -1;     // the user of the last bind, also of a refused one

        Watch(Context base, Handler handler, Runnable changed, String[] secure, String[] system) {
            this.base = base;
            this.handler = handler;
            this.changed = changed;
            this.secure = secure;
            this.system = system;
        }

        boolean bound() {
            return observer != null;
        }

        /** Observing the user now in the foreground. Any thread. */
        boolean current() {
            return observer != null && foreground() == user;
        }

        /** True when the registrations moved or were dropped: the caller reads its values again. */
        boolean bind() {
            int now = foreground();
            if (observer != null && now == user) return false;
            boolean moved = now != seen;
            seen = now;
            close();
            ContentResolver cr = resolver(base, now);
            if (cr == null) return moved;
            ContentObserver next = new ContentObserver(handler) {
                @Override
                public void onChange(boolean self) {
                    // a queued notification can outlive a switch, a close and the next bind
                    if (this == observer) changed.run();
                }
            };
            resolver = cr;
            user = now;
            observer = next;
            try {
                for (String key : secure) cr.registerContentObserver(Settings.Secure.getUriFor(key), false, next);
                for (String key : system) cr.registerContentObserver(Settings.System.getUriFor(key), false, next);
            } catch (Throwable t) {
                Log.w(TAG, "user: cannot observe user " + now, t);
                close();
                return moved;
            }
            return true;
        }

        void close() {
            ContentObserver old = observer;
            observer = null;
            user = -1;
            try {
                if (old != null) resolver.unregisterContentObserver(old);
            } catch (Throwable t) {
                Log.w(TAG, "user: unregister", t);
            }
            resolver = null;
        }
    }
}
