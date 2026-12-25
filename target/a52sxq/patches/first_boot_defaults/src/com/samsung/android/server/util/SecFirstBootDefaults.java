package com.samsung.android.server.util;

import android.content.ContentResolver;
import android.content.Context;
import android.content.Intent;
import android.os.Bundle;
import android.os.SystemProperties;
import android.os.UserHandle;
import android.provider.Settings;
import android.util.Slog;

import org.xmlpull.v1.XmlPullParser;

import java.io.File;
import java.io.FileInputStream;
import java.io.InputStream;
import java.util.ArrayList;
import java.util.List;

/**
 * Called first in ActivityManagerService.finishBooting() (patches/first_boot_defaults). Applies the ROM's changed
 * defaults ONCE per device (marker persist.sys.setup_defaults_v1 = highest completed step, with separate pending retries), so a user who changes them
 * back keeps their choice.
 * v1: Accessibility > Visibility enhancements > "Reduce transparency and blur" on (Settings.Global
 * accessibility_reduce_transparency=1). Measured on the A52s (9.3.36, ABBA): launcher janky frames 4.9% -> 3.6%,
 * 90th percentile frame 10.5 -> 8 ms, GPU load about a quarter lower; the shade/recents about the same.
 * v2 (2026-11-14, the ROM's names became stock-style): the settings the ROM's own switches keep move to their new
 * names (System/Secure/Global, every user; a value already stored under the new name wins), and the pure black
 * overlay is enabled again for every user who had the overlay under its earlier package name enabled. The earlier
 * names are only assembled at run time, so no image file carries them.
 * v3: wipes the imported-keybox Settings value (that feature was removed).
 * v4 (2026-11-25): the Hide-my-applist list leaves Settings.Secure for hma_config_prop properties and every
 * "keybox" Settings key is deleted (SecHmaMigration): the Settings provider can be read and enumerated by any app.
 * Not marker-bound: SecManagerRepair (every boot) reinstalls the preloaded KernelSU manager when its code path is one
 * the kernel cannot recognise (clean installs), and SecHmaMigration.settleStamp lets readers remember the hma list.
 */
public final class SecFirstBootDefaults {
    private static final String TAG = "SecFirstBootDefaults";
    private static final String MARKER = "persist.sys.setup_defaults_v1";
    private static final int LIST_MIGRATION = 4;

    /** Settings the ROM keeps; each one used to be named with one of the two earlier prefixes (OLD_*) instead of NEW. */
    private static final String NEW = "sec_ext_";
    private static final String[] RENAMED_A = {      // earlier prefix A (upstream switches)
        "secure_ss", "ss_detection", "allow_downgrade", "allow_sdkbypass", "hma", "hide_dev",
        "hide_dev_list",
        // "keybox_data" is deliberately NOT migrated: v3 removes the imported-keybox feature and wipes the value.
    };
    private static final String[] RENAMED_B = {      // earlier prefix B (home screen clock)
        "home_clock_item", "home_clock_item_rect", "home_clock_bundle", "home_clock_xf",
    };
    private static final String[] TABLES = {"system", "secure", "global"};

    static final String PURE_BLACK = "com.android.theme.surface.pureblack";
    private static final String HOME_CLOCK_RELOAD = "com.samsung.android.wallpaper.live.homeclock.action.RELOAD";
    private static final String WALLPAPER_PACKAGE = "com.samsung.android.wallpaper.live";

    /** Users whose overlay under the earlier package name was enabled; read before OverlayManagerService drops it. */
    private static volatile List<Integer> capturedUsers;

    // Record the request before OverlayManager prunes the old package from overlays.xml.
    private static File overlayRequest(int userId) {
        return new File("/data/system/users/" + userId + "/setup_defaults_v2.pending");
    }

    private SecFirstBootDefaults() {}

    private static String chars(char... c) {
        return new String(c);
    }

    private static String oldPrefixA() {
        return chars('u', 'n', 'i', 'c', 'a', '_');
    }

    private static String oldPrefixB() {
        return chars('k', '4', '_');
    }

    static String oldPureBlack() {
        return "com." + chars('k', '4') + ".overlay.pureblack";
    }

    private static final String TRANSPARENCY = "accessibility_reduce_transparency";
    // A failed v1 must not block the later migrations, and old builds must still see their normal level.
    private static final File RETRY = new File("/data/system/setup_defaults_v1.pending");

    private static Object transparency(ContentResolver cr) {
        // A missing row is a bundle containing a null value. A missing reply is a provider failure.
        Bundle reply = cr.call(Settings.AUTHORITY, "GET_global", TRANSPARENCY, user(0));
        if (reply == null || !reply.containsKey("value")) {
            throw new IllegalStateException("Reduce transparency read unavailable");
        }
        return reply.get("value");
    }

    private static boolean applyTransparency(Context context) {
        try {
            ContentResolver cr = context.getContentResolver();
            // Includes an explicit 0 restored before first boot or chosen after a failed attempt.
            if (transparency(cr) != null) return true;
            if (!Settings.Global.putInt(cr, TRANSPARENCY, 1)) return false;
            if (!"1".equals(transparency(cr))) return false;
            Slog.i(TAG, "defaults v1 applied: Reduce transparency and blur on");
            return true;
        } catch (RuntimeException e) {
            Slog.w(TAG, "Reduce transparency setting unavailable", e);
            return false;
        }
    }

    private static final File RETRY_NAMES = new File("/data/system/setup_defaults_v2.pending");
    private static final File RETRY_CLEANUP = new File("/data/system/setup_defaults_v3.pending");

    // Older builds still see a monotonic numeric level. A gap must have its own
    // durable retry before a later step can advance past it.
    private static void record(int level, int step, File retry, boolean complete) throws java.io.IOException {
        if (complete) {
            if (level < step) SystemProperties.set(MARKER, Integer.toString(step));
            if (retry.isFile() && !retry.delete()) Slog.w(TAG, "defaults v" + step + " retry flag not cleared");
        } else {
            if (!retry.isFile() && !retry.createNewFile() && !retry.isFile()) {
                throw new java.io.IOException("defaults v" + step + " retry flag unavailable");
            }
            Slog.w(TAG, "defaults v" + step + " incomplete, will retry next boot");
        }
    }

    public static void apply(Context context) {
        try {
            if (context == null) return;
            // Every boot, not once per device: keeps the KernelSU manager in a code path the kernel recognises.
            SecManagerRepair.start(context);
            // Every boot: the owner's phone-wide choices also reach users made later.
            SecUserSettings.start(context);
            SecHmaMigration.settleStamp();
            // Every boot: the package filter must not ask the Settings provider under the package lock.
            SecHmaSwitch.start(context);
            int level = SystemProperties.getInt(MARKER, 0);
            boolean pending = RETRY.isFile();
            if (level < 1 || pending) {
                if (applyTransparency(context)) {
                    if (level < 1) SystemProperties.set(MARKER, "1");
                    if (pending && !RETRY.delete()) Slog.w(TAG, "defaults v1 retry flag not cleared");
                } else {
                    Slog.w(TAG, "defaults v1 incomplete, will retry next boot");
                    // Never advance beyond v1 without a durable retry. If creation throws, level stays 0.
                    if (!pending && !RETRY.createNewFile() && !RETRY.isFile()) {
                        Slog.w(TAG, "defaults v1 retry flag unavailable");
                        return;
                    }
                }
            }
            boolean listReady = true;
            if (level < 2 || RETRY_NAMES.isFile()) {
                boolean names = false;
                try {
                    names = migrateNames(context);
                } catch (RuntimeException e) {
                    Slog.w(TAG, "defaults v2 names unavailable", e);
                }
                // Never re-create a Settings row already retired by v4.
                if (level < LIST_MIGRATION) {
                    try {
                        listReady = migrateListNames(context);
                    } catch (RuntimeException e) {
                        listReady = false;
                        Slog.w(TAG, "defaults v2 list unavailable", e);
                    }
                }
                record(level, 2, RETRY_NAMES, names && listReady);
            }
            if (level < 3 || RETRY_CLEANUP.isFile()) {
                boolean cleaned = false;
                try {
                    cleaned = removeImportedKeybox(context);
                } catch (RuntimeException e) {
                    Slog.w(TAG, "defaults v3 unavailable", e);
                }
                record(level, 3, RETRY_CLEANUP, cleaned);
            }
            if (level < LIST_MIGRATION) {
                // v4: nothing of the two may stay in the (app-readable) Settings provider, see SecHmaMigration
                ContentResolver cr = context.getContentResolver();
                int[] users = userIds();
                // Do not retire a newer destination while its legacy source is still pending.
                boolean ok = listReady && SecHmaMigration.moveHmaList(cr, users, "com.resukisu.resukisu");
                ok = SecHmaMigration.removeKeyboxKeys(cr, users) && ok;
                if (ok) {
                    Slog.i(TAG, "defaults v4 applied: Hide-my-applist list moved to hma_config_prop, keybox keys wiped");
                    SystemProperties.set(MARKER, "4");
                } else {
                    Slog.w(TAG, "defaults v4 incomplete, will retry next boot");
                }
            }
        } catch (Throwable t) {
            Slog.w(TAG, "defaults not applied", t);
        }
    }

    // ---- v2: renamed settings

    static int[] userIds() {
        List<Integer> ids = new ArrayList<>();
        String[] names = new File("/data/system/users").list();
        if (names == null) throw new IllegalStateException("User list unavailable");
        for (String n : names) {
            if (!n.endsWith(".xml")) continue;
            String id = n.substring(0, n.length() - 4);
            boolean digits = !id.isEmpty();
            for (int i = 0; i < id.length(); i++) digits &= Character.isDigit(id.charAt(i));
            if (!digits) continue;
            try {
                ids.add(Integer.parseInt(id));
            } catch (NumberFormatException e) {
                // not a user file
            }
        }
        if (!ids.contains(0)) ids.add(0);
        int[] out = new int[ids.size()];
        for (int i = 0; i < out.length; i++) out[i] = ids.get(i);
        return out;
    }

    private static Bundle user(int userId) {
        Bundle b = new Bundle();
        b.putInt("_user", userId);
        return b;
    }

    static String get(ContentResolver cr, String table, String name, int userId) {
        Bundle r = cr.call(Settings.AUTHORITY, "GET_" + table, name, user(userId));
        if (r == null || !r.containsKey("value")) throw new IllegalStateException("Missing setting reply");
        return (String) r.get("value");
    }

    static void put(ContentResolver cr, String table, String name, String value, int userId) {
        Bundle b = user(userId);
        b.putString("value", value);
        cr.call(Settings.AUTHORITY, "PUT_" + table, name, b);
    }

    private static void delete(ContentResolver cr, String table, String name, int userId) {
        cr.call(Settings.AUTHORITY, "DELETE_" + table, name, user(userId));
    }

    /** Moves one setting; true when a value was found under the earlier name. */
    private static boolean move(ContentResolver cr, String table, String from, String to, int userId) {
        String old = get(cr, table, from, userId);
        if (old == null) return false;
        if (get(cr, table, to, userId) == null) {
            put(cr, table, to, old, userId);
            if (!old.equals(get(cr, table, to, userId))) throw new IllegalStateException("Copy not confirmed");
        }
        delete(cr, table, from, userId);
        if (get(cr, table, from, userId) != null) throw new IllegalStateException("Retirement incomplete");
        return true;
    }

    // v4 consumes the renamed list. Reconcile this prerequisite separately
    // so unrelated settings or overlay errors cannot postpone the import.
    private static boolean migrateListNames(Context context) {
        ContentResolver cr = context.getContentResolver();
        boolean complete = true;
        for (int userId : userIds()) {
            for (String table : TABLES) {
                if (table.equals("global") && userId != 0) continue;
                try {
                    move(cr, table, oldPrefixA() + "hma_list", SecHmaMigration.LIST_KEY, userId);
                } catch (RuntimeException e) {
                    complete = false;
                    Slog.w(TAG, "list (user " + userId + ", " + table + ") not moved", e);
                }
            }
        }
        return complete;
    }

    private static boolean migrateNames(Context context) {
        boolean complete = true;
        ContentResolver cr = context.getContentResolver();
        int moved = 0;
        boolean homeClock = false;
        for (int userId : userIds()) {
            for (String table : TABLES) {
                // Global settings are device-wide: only once
                if (table.equals("global") && userId != 0) continue;
                for (String n : RENAMED_A) {
                    try {
                        if (move(cr, table, oldPrefixA() + n, NEW + n, userId)) moved++;
                    } catch (RuntimeException e) {
                        complete = false;
                        Slog.w(TAG, "setting " + NEW + n + " (user " + userId + ", " + table + ") not moved", e);
                    }
                }
                for (String n : RENAMED_B) {
                    try {
                        if (move(cr, table, oldPrefixB() + n, NEW + n, userId)) {
                            moved++;
                            homeClock = true;
                        }
                    } catch (RuntimeException e) {
                        complete = false;
                        Slog.w(TAG, "setting " + NEW + n + " (user " + userId + ", " + table + ") not moved", e);
                    }
                }
            }
        }
        if (homeClock) {
            // the live wallpaper may already have read the (still empty) new names
            try {
                context.sendBroadcast(new Intent(HOME_CLOCK_RELOAD).setPackage(WALLPAPER_PACKAGE)
                        .addFlags(Intent.FLAG_RECEIVER_FOREGROUND));
            } catch (RuntimeException e) {
                Slog.w(TAG, "home clock reload not sent", e);
            }
        }
        int overlays = enablePureBlack(context);
        if (!complete || overlays < 0) return false;
        Slog.i(TAG, "defaults v2 names: " + moved + " renamed setting(s) moved, pure black overlay re-enabled for "
                + overlays + " user(s)");
        return true;
    }

    // ---- v3 (2026-11-15): the imported-keybox feature was removed. Its value lived in Settings.Secure
    // "sec_ext_keybox_data" as the raw keybox XML including the private key, which any installed app could read
    // (SettingsProvider does not restrict undeclared OEM keys). Wipe it once for every user and table, under the
    // new and the earlier (unica_) name. (v4 sweeps every other key with that word in its name too.)

    private static boolean removeImportedKeybox(Context context) {
        ContentResolver cr = context.getContentResolver();
        boolean ok = true;
        for (int userId : userIds()) {
            for (String table : TABLES) {
                if (table.equals("global") && userId != 0) continue;
                try {
                    delete(cr, table, NEW + "keybox_data", userId);
                    delete(cr, table, oldPrefixA() + "keybox_data", userId);
                } catch (RuntimeException e) {
                    ok = false;
                    Slog.w(TAG, "keybox_data (user " + userId + ", " + table + ") not cleared", e);
                }
            }
        }
        if (ok) Slog.i(TAG, "defaults v3 applied: imported keybox wiped");
        return ok;
    }

    // ---- v2: pure black overlay (OverlayManagerService keys its state by package name)

    /**
     * Called first in the OverlayManagerService constructor, before it restores /data/system/overlays.xml and drops
     * the entries of packages that no longer exist: remembers which users had the earlier pure black package enabled.
     */
    public static void captureLegacyOverlayState() {
        try {
            if (SystemProperties.getInt(MARKER, 0) >= 2 && !RETRY_NAMES.isFile()) return;
            File f = new File("/data/system/overlays.xml");
            if (!f.isFile()) return;
            String legacy = oldPureBlack();
            List<Integer> users = new ArrayList<>();
            try (InputStream in = new FileInputStream(f)) {
                XmlPullParser p = (XmlPullParser) Class.forName("android.util.Xml")
                        .getMethod("resolvePullParser", InputStream.class).invoke(null, in);
                for (int t = p.next(); t != XmlPullParser.END_DOCUMENT; t = p.next()) {
                    if (t != XmlPullParser.START_TAG || !"item".equals(p.getName())) continue;
                    if (!legacy.equals(p.getAttributeValue(null, "packageName"))) continue;
                    if (!"true".equals(p.getAttributeValue(null, "isEnabled"))) continue;
                    try {
                        users.add(Integer.parseInt(p.getAttributeValue(null, "userId")));
                    } catch (NumberFormatException e) {
                        // malformed entry
                    }
                }
            }
            capturedUsers = users;
            for (int u : users) {
                try {
                    overlayRequest(u).createNewFile();
                } catch (java.io.IOException e) {
                    Slog.w(TAG, "overlay request not saved for user " + u, e);
                }
            }
        } catch (Throwable t) {
            Slog.w(TAG, "overlay state not read", t);
        }
    }

    private static int enablePureBlack(Context context) {
        List<Integer> users = new ArrayList<>();
        List<Integer> captured = capturedUsers;
        capturedUsers = null;
        for (int u : userIds()) {
            if (overlayRequest(u).isFile() || (captured != null && captured.contains(u))) users.add(u);
        }
        if (users.isEmpty()) return 0;
        int done = 0;
        try {
            Object om = context.getSystemService("overlay");
            java.lang.reflect.Method set = om.getClass().getMethod("setEnabled", String.class, boolean.class,
                    UserHandle.class);
            for (int u : users) {
                try {
                    File request = overlayRequest(u);
                    // Legacy requests are empty. If unlink failed after a successful
                    // migration, retry only cleanup, never override a later user choice.
                    boolean applied = false;
                    if (request.length() == 1) {
                        try (InputStream in = new FileInputStream(request)) {
                            applied = in.read() == 1;
                        }
                    }
                    if (!applied) {
                        set.invoke(om, PURE_BLACK, true, UserHandle.getUserHandleForUid(u * 100000));
                    }
                    if (!request.exists() || request.delete()) {
                        done++;
                    } else {
                        if (!applied) {
                            try (java.io.RandomAccessFile out = new java.io.RandomAccessFile(request, "rw")) {
                                out.write(1);
                                out.setLength(1);
                                out.getFD().sync();
                            }
                        }
                        Slog.w(TAG, "overlay request not cleared for user " + u);
                    }
                } catch (Throwable t) {
                    Slog.w(TAG, "pure black overlay not enabled for user " + u, t);
                }
            }
        } catch (Throwable t) {
            Slog.w(TAG, "pure black overlay not enabled", t);
        }
        return done == users.size() ? done : -1;
    }
}
