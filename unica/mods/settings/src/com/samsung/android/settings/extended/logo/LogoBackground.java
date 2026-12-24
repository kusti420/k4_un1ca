package com.samsung.android.settings.extended.logo;

import android.app.WallpaperManager;
import android.graphics.drawable.Drawable;
import android.util.Log;
import android.widget.ImageView;

/**
 * The home wallpaper behind the logo of the top page (ExtendedSettingsFragment.onResume). Decoding it takes a full
 * screen bitmap, so that happens off the main thread and only when the wallpaper is not the one already shown.
 * WallpaperManager keeps the last bitmap for the life of the process: it is dropped there, only the page's view holds it.
 */
public final class LogoBackground {
    private static final String TAG = "LogoBackground";

    private LogoBackground() {
    }

    public static void show(ImageView view) {
        WallpaperManager manager = WallpaperManager.getInstance(view.getContext());
        int id = manager.getWallpaperId(WallpaperManager.FLAG_SYSTEM);
        // an unknown id (negative) says nothing about what is shown: load again
        if (id >= 0 && Integer.valueOf(id).equals(view.getTag())) return;
        Integer request = new Integer(id);  // its identity tells the latest request from an older one
        view.setTag(request);
        new Thread(() -> {
            Drawable wallpaper = null;
            try {
                wallpaper = manager.getDrawable(WallpaperManager.FLAG_SYSTEM);
                manager.forgetLoadedWallpaper();
            } catch (RuntimeException e) {
                Log.w(TAG, "wallpaper", e);
            }
            Drawable loaded = wallpaper;
            view.post(() -> {
                if (view.getTag() != request) return;
                view.setImageDrawable(loaded);
                if (loaded == null) view.setTag(null);  // the next visit tries again
            });
        }, "logo-background").start();
    }
}
