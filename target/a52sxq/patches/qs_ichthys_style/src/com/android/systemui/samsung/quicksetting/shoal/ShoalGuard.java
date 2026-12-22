package com.android.systemui.samsung.quicksetting.shoal;

import android.content.ContentResolver;
import android.content.Context;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import android.os.SystemProperties;
import android.provider.Settings;
import android.util.Log;

import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.NoSuchFileException;
import java.nio.file.attribute.BasicFileAttributes;

/**
 * Crash-loop breaker: when SystemUI keeps dying while the Shoal panel is on, the panel turns itself off, so that the
 * phone never ends in a SystemUI crash loop (Android's rescue reboot; Samsung's SPluginManagerImpl also disables every
 * Good Lock plugin after 15 uncaught SystemUI exceptions in 180 s). What counts is in {@link ShoalStrikes}.
 * <p>
 * The record is a small file in SystemUI's device-protected files dir (written with plain file calls, so the uncaught
 * exception handler can still write it while the process dies). "Turned off" is Settings.Global {@link #FORCED_OFF}
 * = 1, which ShoalQs.attach and the Settings switch (ShoalQsStyleController) both read as off. The property itself is
 * only cleared on a best-effort basis: persist.sys.* is system_prop, which AOSP policy lets a system_app (the Settings
 * app) set but not platform_app (SystemUI); what this ROM's policy says was not checked on a phone. Turning the switch
 * on again deletes the key.
 */
final class ShoalGuard {
    /** Settings.Global: "1" = the panel was turned off after repeated crashes; deleted by the Settings switch. */
    static final String FORCED_OFF = "k4_shoal_forced_off";
    private static final String FILE = "shoal_guard";

    private ShoalGuard() {}

    private static boolean begun;
    /** This process must not attach the panel (set once, at the first {@link #begin}). */
    private static boolean off;
    private static File file;
    private static ShoalStrikes strikes;

    static boolean forcedOff(ContentResolver cr) {
        try {
            return "1".equals(Settings.Global.getString(cr, FORCED_OFF));
        } catch (Throwable t) {
            return false;
        }
    }

    /**
     * From ShoalQs.attach with the style property at "shoal"; the first call of a process does the counting. False: the
     * panel is (now) turned off and Samsung's panel must stay. A failure of the guard itself never stops the panel.
     */
    static synchronized boolean begin(Context app) {
        if (begun) return !off;
        begun = true;
        try {
            ContentResolver cr = app.getContentResolver();
            if (forcedOff(cr)) {
                off = true;
                // A previous write may have succeeded despite a failed readback. A later
                // explicit re-enable must be able to discard that old strike record.
                file = new File(app.createDeviceProtectedStorageContext().getFilesDir(), FILE);
                Log.w(ShoalQs.TAG, "IchthysOS quick panel stays off: it was turned off after repeated SystemUI crashes"
                        + " (turn the Settings switch on again, or: settings delete global " + FORCED_OFF + ")");
                return false;
            }
            file = new File(app.createDeviceProtectedStorageContext().getFilesDir(), FILE);
            strikes = ShoalStrikes.parse(read());
            long boot = Settings.Global.getInt(cr, Settings.Global.BOOT_COUNT, 0);
            if (strikes.begin(boot, SystemClock.elapsedRealtime())) {
                off = true;
                turnOff(cr);
                return false;
            }
            write();
            watchCrashes();
            new Handler(Looper.getMainLooper()).postDelayed(ShoalGuard::healthy, ShoalStrikes.HEALTHY_MS);
        } catch (Throwable t) {
            Log.e(ShoalQs.TAG, "crash guard not running", t);
        }
        return !off;
    }

    private static void turnOff(ContentResolver cr) {
        Log.e(ShoalQs.TAG, "IchthysOS quick panel turned off after repeated SystemUI crashes (early deaths "
                + strikes.early + ", panel crashes " + strikes.crashes.size() + ")");
        // A provider can reject a write without throwing. Keep the strike record until a
        // disable is confirmed, so the next start retries before attaching the panel.
        boolean recorded = false;
        try {
            recorded = Settings.Global.putString(cr, FORCED_OFF, "1") && forcedOff(cr);
        } catch (Throwable t) {
            Log.w(ShoalQs.TAG, "crash guard: could not store panel choice", t);
        }
        try {
            ShoalSplit.restore(cr);
        } catch (Throwable t) {
            Log.w(ShoalQs.TAG, "could not restore the shade mode", t);
        }
        try {
            SystemProperties.set(ShoalQs.PROP_STYLE, ShoalQs.STYLE_OFF);
            recorded |= ShoalQs.STYLE_OFF.equals(SystemProperties.get(ShoalQs.PROP_STYLE, ""));
        } catch (Throwable t) {
            // Expected on builds where SystemUI cannot change the style property.
        }
        if (recorded) {
            strikes.clear();
            write();
        } else {
            Log.w(ShoalQs.TAG, "crash guard: keeping strikes for the next start");
        }
    }

    private static synchronized void healthy() {
        if (strikes == null) return;
        strikes.healthy(SystemClock.elapsedRealtime());
        write();
    }

    /** SystemUI is about to restart itself for the style switch: not a strike. */
    static synchronized void deliberate() {
        // With the guard active, watchStyle restarts only when the user asks for Shoal again.
        // Leave ordinary style and clock restarts on the existing strike policy.
        if (off && file != null) strikes = new ShoalStrikes();
        if (strikes == null) return;
        strikes.deliberate(SystemClock.elapsedRealtime());
        write();
    }

    private static synchronized void crashed(Throwable e) {
        if (strikes == null || !ShoalStrikes.blames(e)) return;
        strikes.crash(SystemClock.elapsedRealtime());
        write();
        Log.e(ShoalQs.TAG, "SystemUI is going down in the IchthysOS quick panel (crash " + strikes.crashes.size()
                + " of " + ShoalStrikes.LIMIT + " before it is turned off)");
    }

    /** Notes a Shoal crash on the way down, then hands the exception to whoever handled it before (unchanged). */
    private static void watchCrashes() {
        final Thread.UncaughtExceptionHandler before = Thread.getDefaultUncaughtExceptionHandler();
        Thread.setDefaultUncaughtExceptionHandler((thread, e) -> {
            try {
                crashed(e);
            } catch (Throwable ignored) {
            }
            if (before != null) {
                before.uncaughtException(thread, e);
            } else {
                android.os.Process.killProcess(android.os.Process.myPid());
                System.exit(10);
            }
        });
    }

    private static String read() throws IOException {
        // Only a missing or malformed record starts fresh. On I/O failure begin()
        // leaves strikes null so no callback replaces the record before the next start.
        BasicFileAttributes attrs;
        try {
            attrs = Files.readAttributes(file.toPath(), BasicFileAttributes.class);
        } catch (NoSuchFileException absent) {
            return null;
        }
        if (!attrs.isRegularFile()) throw new IOException("Unexpected crash guard file type");
        if (attrs.size() > 4096) return null;
        return new String(Files.readAllBytes(file.toPath()), StandardCharsets.UTF_8);
    }

    /** Whole file through a temporary one and a rename: a death half way leaves the old record. */
    private static void write() {
        try {
            File tmp = new File(file.getPath() + ".tmp");
            try (FileOutputStream out = new FileOutputStream(tmp)) {
                out.write(strikes.encode().getBytes(StandardCharsets.UTF_8));
                out.getFD().sync();
            }
            if (!tmp.renameTo(file)) Log.w(ShoalQs.TAG, "crash guard: could not replace " + file);
        } catch (Throwable t) {
            Log.w(ShoalQs.TAG, "crash guard: could not write " + file, t);
        }
    }
}
