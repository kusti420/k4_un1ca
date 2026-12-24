package com.samsung.android.server.wallpaper;

import android.app.SemWallpaperColors;
import android.content.ContentResolver;
import android.content.Context;
import android.content.res.Configuration;
import android.content.res.Resources;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.provider.Settings;
import android.util.DisplayMetrics;
import android.util.Log;

import java.io.ByteArrayOutputStream;
import java.io.FileDescriptor;
import java.io.FileInputStream;
import java.io.IOException;
import java.security.MessageDigest;
import java.util.ArrayList;
import java.util.Arrays;

/**
 * Results of WallpaperManagerService$SemCallback.calcSemWallpaperColors, each with all inputs of its analysis.
 * One call runs on one thread: begin(), decode(), hit(), then keep() when the stock analysis ran.
 */
public final class K4WallpaperColors {
    private static final String TAG = "K4WallpaperColors";
    private static final int MAX = 8; // home and lock, four rotations
    private static final ArrayList<K4WallpaperColors> sKept = new ArrayList<>(); // oldest first
    private static final ThreadLocal<K4WallpaperColors> sCall = new ThreadLocal<>();

    private byte[] digest;
    private int user, which, rotation, width, height;
    private float density;
    private String lockAreas, homeAreas;
    private Configuration config;
    private SemWallpaperColors colors;

    public static void begin() {
        sCall.remove();
    }

    /** The picture, or null when hit() has the colours (or the picture cannot be read, as in stock). */
    public static Bitmap decode(FileDescriptor fd, Context context, int user, int which, int rotation) {
        byte[] data;
        try {
            data = read(fd);
        } catch (IOException e) {
            Log.w(TAG, "picture not read", e);
            return null;
        }
        K4WallpaperColors call = null;
        try {
            call = inputs(data, context, user, which, rotation);
        } catch (Exception e) {
            Log.w(TAG, "no key, analysing", e);
        }
        if (call != null) {
            K4WallpaperColors known = find(call);
            if (known != null) {
                Log.i(TAG, "same picture and areas, colours kept: which=" + which);
                sCall.set(known);
                return null;
            }
        }
        Bitmap bitmap = BitmapFactory.decodeByteArray(data, 0, data.length);
        if (bitmap != null && call != null) sCall.set(call);
        return bitmap;
    }

    public static SemWallpaperColors hit() {
        K4WallpaperColors call = sCall.get();
        if (call == null || call.colors == null) return null;
        sCall.remove();
        return call.colors;
    }

    public static void keep(SemWallpaperColors colors) {
        K4WallpaperColors call = sCall.get();
        sCall.remove();
        if (call == null || colors == null) return;
        call.colors = colors;
        synchronized (sKept) {
            sKept.add(call);
            if (sKept.size() > MAX) sKept.remove(0);
        }
    }

    private static K4WallpaperColors find(K4WallpaperColors call) {
        synchronized (sKept) {
            for (int i = sKept.size() - 1; i >= 0; i--) {
                K4WallpaperColors k = sKept.get(i);
                if (k.same(call)) {
                    sKept.remove(i);
                    sKept.add(k);
                    return k;
                }
            }
        }
        return null;
    }

    private static byte[] read(FileDescriptor fd) throws IOException {
        // the caller owns and closes fd; a stream made from a descriptor does not close it when collected
        FileInputStream in = new FileInputStream(fd);
        ByteArrayOutputStream out = new ByteArrayOutputStream(1 << 20);
        byte[] part = new byte[1 << 16];
        int n;
        while ((n = in.read(part, 0, part.length)) > 0) out.write(part, 0, n);
        return out.toByteArray();
    }

    private static K4WallpaperColors inputs(byte[] data, Context context, int user, int which, int rotation)
            throws Exception {
        K4WallpaperColors k = new K4WallpaperColors();
        k.digest = MessageDigest.getInstance("SHA-256").digest(data);
        k.user = user;
        k.which = which;
        k.rotation = rotation;
        ContentResolver resolver = context.getContentResolver();
        k.lockAreas = Settings.System.getStringForUser(resolver, "custom_wallpaper_color_areas_lock", user);
        k.homeAreas = Settings.System.getStringForUser(resolver, "custom_wallpaper_color_areas_home", user);
        DisplayMetrics screen = Resources.getSystem().getDisplayMetrics();
        k.width = screen.widthPixels;
        k.height = screen.heightPixels;
        k.density = screen.density;
        k.config = new Configuration(context.getResources().getConfiguration());
        return k;
    }

    private boolean same(K4WallpaperColors o) {
        return user == o.user && which == o.which && rotation == o.rotation
                && width == o.width && height == o.height && density == o.density
                && Arrays.equals(digest, o.digest)
                && String.valueOf(lockAreas).equals(String.valueOf(o.lockAreas))
                && String.valueOf(homeAreas).equals(String.valueOf(o.homeAreas))
                && config.equals(o.config);
    }
}
