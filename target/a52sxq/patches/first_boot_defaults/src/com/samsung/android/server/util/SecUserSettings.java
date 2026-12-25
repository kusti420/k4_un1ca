package com.samsung.android.server.util;

import android.content.BroadcastReceiver;
import android.content.ContentResolver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.util.Slog;

import com.android.internal.os.BackgroundThread;

import java.util.Objects;

/**
 * "Hide developer status" (unica/mods/settings, HideDeveloperStatusUtils) is one choice for the whole phone: only the
 * owner can edit it and the page writes it to every user. An app can only read its own user's settings, so each user
 * keeps a copy, and a user made after the last edit (a new Secure Folder, second user or guest) had none: an app the
 * owner had put on the list saw USB debugging and the developer options there. A new user now starts with the owner's
 * copy, the same goes for "Lock screen shortcuts near the corners" (LockShortcutCornersController), and every boot brings the users of an earlier build in line. Nothing is written for a choice never made.
 */
final class SecUserSettings extends BroadcastReceiver implements Runnable {
    private static final String TAG = "SecUserSettings";
    private static final String[][] SHARED = {{"secure", "sec_ext_hide_dev_list"}, {"system", "sec_ext_hide_dev"},
            {"system", "sec_ext_lock_shortcut_corners"}};

    private static boolean sStarted;

    private final Context mContext;

    private SecUserSettings(Context context) {
        mContext = context;
    }

    /** finishBooting can run twice in one boot: one receiver. Only a registered one counts, a refused one is tried again. */
    static synchronized void start(Context context) {
        if (sStarted || context == null) return;
        try {
            SecUserSettings shared = new SecUserSettings(context);
            // Listen first: a user made while the others are looked at is not missed.
            context.registerReceiver(shared, new IntentFilter("android.intent.action.USER_ADDED"), null,
                    BackgroundThread.getHandler(), Context.RECEIVER_NOT_EXPORTED);
            sStarted = true;
            BackgroundThread.getHandler().post(shared);
        } catch (RuntimeException e) {
            Slog.w(TAG, "shared settings not followed", e);
        }
    }

    @Override
    public void onReceive(Context context, Intent intent) {
        copy(intent.getIntExtra("android.intent.extra.user_handle", -1));
    }

    @Override
    public void run() {
        try {
            for (int user : SecFirstBootDefaults.userIds()) copy(user);
        } catch (RuntimeException e) {
            Slog.w(TAG, "users unavailable", e);
        }
    }

    private void copy(int user) {
        if (user <= 0) return;
        for (String[] s : SHARED) {
            try {
                ContentResolver cr = mContext.getContentResolver();
                String owner = SecFirstBootDefaults.get(cr, s[0], s[1], 0);
                // The page may save while this runs: whatever the owner has now is what the user gets.
                while (owner != null && !owner.equals(SecFirstBootDefaults.get(cr, s[0], s[1], user))) {
                    SecFirstBootDefaults.put(cr, s[0], s[1], owner, user);
                    String now = SecFirstBootDefaults.get(cr, s[0], s[1], 0);
                    if (Objects.equals(owner, now)) break;
                    owner = now;
                }
            } catch (RuntimeException e) {
                Slog.w(TAG, s[1] + " not copied to user " + user, e);
            }
        }
    }
}
