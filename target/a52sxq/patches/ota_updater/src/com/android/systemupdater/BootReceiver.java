package com.android.systemupdater;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;

/** Boot: clean up after an install (TWRP script, applied zip) and keep the daily check scheduled. */
public class BootReceiver extends BroadcastReceiver {
    @Override
    public void onReceive(Context c, Intent intent) {
        if (Intent.ACTION_LOCALE_CHANGED.equals(intent.getAction())) {
            DownloadService.refreshChannel(c);
            return;
        }
        PendingResult r = goAsync();
        new Thread(() -> {
            try {
                // Delivered after the first unlock, so the preferences are readable.
                if (Intent.ACTION_BOOT_COMPLETED.equals(intent.getAction()) && Ota.cleanup(c))
                    DownloadService.announce(c);
                CheckJobService.schedule(c);
            } finally {
                r.finish();
            }
        }, "ota-boot").start();
    }
}
