package com.samsung.android.sm.battery.ui.setting;

import android.accounts.AccountManager;
import android.accounts.AuthenticatorDescription;
import android.app.WallpaperInfo;
import android.app.WallpaperManager;
import android.app.admin.DevicePolicyManager;
import android.content.ComponentName;
import android.content.ContentValues;
import android.content.Context;
import android.content.pm.ApplicationInfo;
import android.content.pm.PackageManager;
import android.database.ContentObserver;
import android.database.Cursor;
import android.net.Uri;
import android.os.Handler;
import android.os.IBinder;
import android.os.Looper;
import android.os.Process;
import android.os.UserHandle;
import android.os.UserManager;
import java.lang.reflect.InvocationTargetException;
import android.os.SystemClock;
import android.provider.Settings;
import android.util.Log;
import com.samsung.android.sdhms.SemAppRestrictionManager;
import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.HashSet;
import java.util.List;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;

/**
 * K4_UN1CA: Device Care sleeping-app Add lists.
 *
 * MARs only manages packages that have a row in SDHMS' ForcedAppStandby table, and SDHMS never gives a row to a package
 * on the doze power-save allowlist (battery "Unrestricted"). Such apps were therefore in none of the Add lists, and
 * restrict() on them is a silent no-op. Here a user-installed app on the USER allowlist is offered in the Sleeping and
 * Deep sleeping Add lists; when the user adds it, it is first taken off the allowlist (what App info > Battery >
 * Optimized does), given its FAS row (same provider insert SDHMS does on install) and only restricted once MARs tracks it
 * and, for deep sleep, MARs' own protection check (canRestrictWithReason) has no objection.
 *
 * ed.z.c() is called on Device Care's UI thread (Add/Done of the sleeping-app lists, the app battery switch) as well
 * as from binder/executor threads (ExternalBatteryProvider). Taking an app off the allowlist and waiting for MARs can
 * take seconds, so on the UI thread a list that holds an allowlisted app is prepared on a background thread and the
 * stock body then runs on the UI thread with the prepared list (see enter()).
 */
public final class RestrictListFilter {
    private static final String TAG = "RestrictListFilter";
    /** canRestrictWithReason bits that are soft for a manual add: widget (0x8) and quick panel tile (0x100000). */
    private static final long SOFT = 0x8L | 0x100000L;
    private static final Uri FAS = Uri.parse("content://com.sec.android.sdhms.fasprovider/ForcedAppStandby");
    private static final long WAIT_MS = 4000L;
    /** Never stored: system_server (K4DeepSleepGuard.freeOnce) notifies its Uri after every MARs package load. */
    private static final String LOADED = "k4_mars_loaded";
    private static final String[] ROLES = {"android.app.role.DIALER", "android.app.role.SMS", "android.app.role.HOME",
            "android.app.role.ASSISTANT", "android.app.role.WALLET", "android.app.role.SYSTEM_GALLERY"};

    /**
     * Settings.Global, one key per package: the uid of an app an Add took off the doze allowlist, i.e. whose
     * "Unrestricted" we owe back. system_server (K4DeepSleepGuard.forgetUnrestricted) drops it on every later allowlist
     * add or remove, so a newer choice in App info, or an uninstall, always wins.
     */
    private static final String UNRESTRICTED = "k4_unrestricted_before_sleep:";

    /** Main thread only: set while the stock body runs for a list that enter() already prepared. */
    private static boolean sReplay;
    private static ExecutorService sWorker;

    private RestrictListFilter() {}

    /**
     * Hook at the top of ed.z.c(Context, List, type, on, reason). Returns the list the stock body should restrict, or
     * null when the call was handed to the background thread (the stock body must return at once; it is re-entered on
     * the main thread with the prepared list when the preparation is done).
     */
    public static List enter(final ed.z z, final Context c, final List list, final int type, final boolean on,
            final String reason) {
        if (!on || (type != 0 && type != 1) || c == null || list == null || list.isEmpty()) return list;
        Looper main = Looper.getMainLooper();
        if (Looper.myLooper() != main) return prepare(c, list, type, on);
        if (sReplay) return list;
        if (!hasAllowlisted(list)) return list;
        final Handler ui = new Handler(main);
        final List copy = new ArrayList(list);  // the caller may reuse its list once c() returns
        try {
            worker().execute(new Runnable() {
                @Override
                public void run() {
                    List prepared = copy;
                    try {
                        prepared = prepare(c, copy, type, on);
                    } catch (Throwable t) {
                        Log.w(TAG, "prepare", t);
                    }
                    final List out = prepared;
                    ui.post(new Runnable() {
                        @Override
                        public void run() {
                            sReplay = true;
                            try {
                                z.c(c, out, type, on, reason);
                            } catch (Throwable t) {
                                Log.w(TAG, "restrict", t);
                            } finally {
                                sReplay = false;
                            }
                        }
                    });
                }
            });
        } catch (Throwable t) {
            Log.w(TAG, "background prepare, restricting without it", t);  // never block the UI thread
            return list;
        }
        Log.i(TAG, "preparing " + copy.size() + " app(s) for type " + type + " in the background");
        return null;
    }

    private static synchronized ExecutorService worker() {
        if (sWorker == null) sWorker = Executors.newSingleThreadExecutor();
        return sWorker;
    }

    /** Cheap UI-thread gate (one binder call): does the list hold an app on the USER doze allowlist? */
    private static boolean hasAllowlisted(List list) {
        String[] user = (String[]) call(deviceIdle(), "getUserPowerWhitelist");
        if (user == null || user.length == 0) return false;
        HashSet<String> set = new HashSet<>(Arrays.asList(user));
        for (Object o : list) if (o instanceof kc.d && set.contains(((kc.d) o).a)) return true;
        return false;
    }

    /** Add-list filter (jc.e.c(II)). type 0 = deep sleep, 1 = sleep, 3 = never auto sleep. */
    public static boolean canList(SemAppRestrictionManager m, int type, String pkg, int uid) {
        if (pkg == null) return false;
        if (isTracked(m, pkg, uid)) return (m.canRestrictWithReason(type, pkg, uid) & ~SOFT) == 0L;
        // Not managed by MARs: only allowlisted candidates, and not for Never auto sleeping (they are already exempt).
        if (type != 0 && type != 1) return false;
        try {
            Context c = context(m);
            if (c == null || !isCandidate(c, pkg, uid)) return false;
            return type == 1 || protection(c, pkg, uid) == null;
        } catch (Throwable t) {
            Log.w(TAG, "canList " + pkg, t);
            return false;
        }
    }

    /** FAS cache loader (jc.e.e()): MARs' list plus the allowlisted candidates as "no restriction" rows. */
    public static List getAllList(SemAppRestrictionManager m) {
        List all = m.getAllList();
        if (all == null) return null;
        try {
            Context c = context(m);
            if (c == null) return all;
            HashSet<String> known = new HashSet<>();
            for (Object o : all) known.add(((SemAppRestrictionManager.AppRestrictionInfo) o).getPackageName());
            ArrayList<Object> out = null;
            for (String pkg : candidates(c)) {
                if (known.contains(pkg)) continue;
                int uid = c.getPackageManager().getApplicationInfo(pkg, 0).uid;
                if (out == null) out = new ArrayList<>(all);
                out.add(new SemAppRestrictionManager.AppRestrictionInfo(pkg, uid));
                Log.i(TAG, "offering allowlisted app " + pkg + "/" + uid);
            }
            return out == null ? all : out;
        } catch (Throwable t) {
            Log.w(TAG, "getAllList", t);
            return all;
        }
    }

    /**
     * Makes allowlisted candidates that are being put to sleep / deep sleep manageable by MARs before the stock code
     * restricts the list (blocks up to WAIT_MS: never call it on the UI thread). Returns the list the stock code should
     * use: candidates MARs vetoed or did not pick up in time are dropped from it and put back on the allowlist.
     */
    public static List prepare(Context c, List list, int type, boolean on) {
        if (!on || (type != 0 && type != 1) || c == null || list == null || list.isEmpty()) return list;
        try {
            SemAppRestrictionManager m = new SemAppRestrictionManager(c);
            ArrayList<kc.d> pending = new ArrayList<>();
            ArrayList<Object> drop = new ArrayList<>();
            for (Object o : list) {
                if (!(o instanceof kc.d)) continue;
                kc.d e = (kc.d) o;
                try {
                    if (e.a == null || isTracked(m, e.a, e.c) || !isCandidate(c, e.a, e.c)) continue;
                    String why = type == 0 ? protection(c, e.a, e.c) : null;
                    if (why != null) {
                        Log.w(TAG, "not deep sleeping " + e.a + ": " + why);
                        drop.add(o);
                        continue;
                    }
                    Object idle = deviceIdle();
                    call(idle, "removePowerSaveWhitelistApp", e.a);
                    Object allowed = call(idle, "isPowerSaveWhitelistApp", e.a);
                    if (!Boolean.FALSE.equals(allowed)) {
                        Log.w(TAG, "removal unconfirmed for " + e.a);
                        drop.add(o);
                        if (allowed == null) restoreExemption(e.a);
                        continue;
                    }
                    remember(c, e.a, e.c);
                    // Register before inserting. A failed provider reply may still have created the row.
                    pending.add(e);
                } catch (RuntimeException t) {
                    Log.w(TAG, "candidate lookup " + e.a, t);
                    drop.add(o);
                    continue;
                }
                try {
                    ContentValues v = new ContentValues();
                    v.put("package_name", e.a);
                    v.put("uid", e.c);
                    c.getContentResolver().insert(FAS, v);
                } catch (Throwable t) {
                    Log.w(TAG, "FAS insert " + e.a, t);
                }
            }
            Prepared out = new Prepared(c, type, list);
            Loads loads = pending.isEmpty() ? null : new Loads(c);
            for (kc.d e : pending) {
                try {
                    if (loads.track(m, e)) {
                        long veto = type == 0 ? m.canRestrictWithReason(0, e.a, e.c) & ~SOFT : 0L;
                        if (veto == 0L) {
                            out.converted.put(e.a, e.c);
                            continue;
                        }
                        Log.w(TAG, "MARs protects " + e.a + " (0x" + Long.toHexString(veto) + ")");
                    } else {
                        Log.w(TAG, "MARs timeout for " + e.a);
                    }
                } catch (RuntimeException t) {
                    Log.w(TAG, "MARs check " + e.a, t);
                }
                drop.add(e);
                restoreExemption(e.a);
            }
            if (loads != null) loads.close();
            if (drop.isEmpty() && out.converted.isEmpty()) return list;
            out.removeAll(drop);
            return out;
        } catch (Throwable t) {
            Log.w(TAG, "prepare", t);
            return list;
        }
    }

    // ---------------------------------------------------------------------------------------------------------------

    /** Waits for MARs to load the inserted rows: asks once, then again after each load, until WAIT_MS are over. */
    private static final class Loads extends ContentObserver {
        private final Context context;
        private final long end = SystemClock.uptimeMillis() + WAIT_MS;
        private int count;

        Loads(Context c) {
            super(null);  // onChange on the binder thread: nothing else may have to run for it
            context = c;
            try {
                c.getContentResolver().registerContentObserver(Settings.Global.getUriFor(LOADED), false, this);
            } catch (RuntimeException t) {
                Log.w(TAG, "not told about MARs loads", t);
            }
        }

        @Override
        public synchronized void onChange(boolean self) {
            count++;
            notifyAll();
        }

        private synchronized int count() {
            return count;
        }

        /** False when no load ended after {@code seen} in time. */
        private synchronized boolean next(int seen) {
            try {
                while (count == seen) {
                    long left = end - SystemClock.uptimeMillis();
                    if (left <= 0) return false;
                    wait(left);
                }
                return true;
            } catch (InterruptedException t) {
                Thread.currentThread().interrupt();
                return false;
            }
        }

        boolean track(SemAppRestrictionManager m, kc.d e) {
            while (true) {
                int seen = count();  // before asking: a load that ends in between is not missed
                if (isTracked(m, e.a, e.c)) return true;
                if (!next(seen)) return isTracked(m, e.a, e.c);
            }
        }

        void close() {
            try {
                context.getContentResolver().unregisterContentObserver(this);
            } catch (RuntimeException t) {
                Log.w(TAG, "observer", t);
            }
        }
    }

    // Carry only this call's conversions across the worker -> UI handoff or inline replay.
    private static final class Prepared extends ArrayList<Object> {
        final Context context;
        final int type;
        final java.util.HashMap<String, Integer> converted = new java.util.HashMap<>();

        Prepared(Context c, int type, List list) {
            super(list);
            this.context = c;
            this.type = type;
        }
    }

    // A false batch result can mean a partial commit or a lost reply. MARs owns
    // policy. Reconcile only the packages whose exemptions this call removed.
    public static List finish(List list, SemAppRestrictionManager m, boolean accepted, String reason) {
        giveBack(list, m);  // asks MARs where each app is now, so a refused or unrelated update changes nothing
        // Only manual Add is synchronous here. A MARs-specific request can be queued.
        if (accepted || !(list instanceof Prepared) || !"added_from_user_manual".equals(reason)) return list;
        Prepared batch = (Prepared) list;
        ArrayList<Object> out = new ArrayList<>();
        for (Object row : batch) {
            if (row instanceof kc.d) {
                kc.d e = (kc.d) row;
                Integer uid = batch.converted.get(e.a);
                if (uid != null && uid == e.c && !committed(batch, m, e.a, uid)) continue;
            }
            out.add(row);
        }
        return out;
    }

    private static boolean committed(Prepared batch, SemAppRestrictionManager m, String pkg, int uid) {
        try {
            SemAppRestrictionManager.RestrictionInfo policy = m.getRestrictionInfo(batch.type, pkg, uid);
            if (policy == null || policy.getState() == 1) return true;
            if (policy.getState() == 2) return false; // explicit OFF supersedes our request
            if (policy.getState() != 0) return true; // unknown, preserve stock behaviour
            SemAppRestrictionManager.RestrictionInfo other = m.getRestrictionInfo(1 - batch.type, pkg, uid);
            if (other != null && other.getState() == 0 && isTracked(m, pkg, uid)) {
                String[] packages = batch.context.getPackageManager().getPackagesForUid(uid);
                if (packages != null && Arrays.asList(packages).contains(pkg)) restoreExemption(pkg);
            }
            return false;
        } catch (RuntimeException t) {
            Log.w(TAG, "checking failed restriction for " + pkg, t);
            return true;
        }
    }

    private static void restoreExemption(String pkg) {
        for (int attempt = 0; attempt < 3; attempt++) {
            Object idle = deviceIdle();
            String[] user = (String[]) call(idle, "getUserPowerWhitelist");
            if (user == null) continue;
            if (Arrays.asList(user).contains(pkg)) return;
            if (attempt < 2) call(idle, "addPowerSaveWhitelistApp", pkg);
        }
        Log.w(TAG, "could not confirm restored Doze exemption for " + pkg);
    }

    private static void remember(Context c, String pkg, int uid) {
        try {
            Settings.Global.putString(c.getContentResolver(), UNRESTRICTED + pkg, String.valueOf(uid));
        } catch (RuntimeException t) {
            Log.w(TAG, "remembering Unrestricted " + pkg, t);
        }
    }

    /** A recorded app that is now in neither sleep list gets "Unrestricted" back. */
    private static void giveBack(List list, SemAppRestrictionManager m) {
        Context c = context(m);
        if (c == null) return;
        for (Object row : list) {
            if (!(row instanceof kc.d)) continue;
            kc.d e = (kc.d) row;
            // this Add's own apps are settled by committed()
            if (list instanceof Prepared && ((Prepared) list).converted.containsKey(e.a)) continue;
            try {
                if (!String.valueOf(e.c).equals(Settings.Global.getString(c.getContentResolver(), UNRESTRICTED + e.a))) continue;
                if (mayBeListed(m, 0, e.a, e.c) || mayBeListed(m, 1, e.a, e.c)) continue;
                restoreExemption(e.a);  // the add itself makes system_server drop the record
            } catch (RuntimeException t) {
                Log.w(TAG, "giving back Unrestricted " + e.a, t);
            }
        }
    }

    /** True unless MARs positively says the app is not in that list (0 none, 2 switched off). */
    private static boolean mayBeListed(SemAppRestrictionManager m, int type, String pkg, int uid) {
        SemAppRestrictionManager.RestrictionInfo policy = m.getRestrictionInfo(type, pkg, uid);
        return policy == null || (policy.getState() != 0 && policy.getState() != 2);
    }

    /** canRestrict(1, ...) is exactly "current user and a MARs target" (MARsPolicyManager.canRestrictBySEP...). */
    public static boolean isTracked(SemAppRestrictionManager m, String pkg, int uid) {
        try {
            return m.canRestrict(1, pkg, uid);
        } catch (Throwable t) {
            return false;
        }
    }

    /** Untracked only because of the USER doze allowlist, i.e. SDHMS will track it once it is off the allowlist. */
    public static boolean isCandidate(Context c, String pkg, int uid) {
        if (uid / 100000 != Process.myUid() / 100000 || uid % 100000 < 10000) return false;
        return candidates(c, pkg).contains(pkg) && c.getPackageManager().getPackagesForUid(uid) != null
                && Arrays.asList(c.getPackageManager().getPackagesForUid(uid)).contains(pkg);
    }

    public static List<String> candidates(Context c) {
        return candidates(c, null);
    }

    /**
     * only = null: all of them. Else that package alone, with the same answer for it: a list asks about each of its
     * rows, and looking every other exempt app up again for each row costs the square of their number in binder calls.
     */
    static List<String> candidates(Context c, String only) {
        ArrayList<String> out = new ArrayList<>();
        Object idle = deviceIdle();
        String[] user = (String[]) call(idle, "getUserPowerWhitelist");
        if (user == null || user.length == 0) return out;
        if (only != null && !Arrays.asList(user).contains(only)) return out;
        String[] sys = (String[]) call(idle, "getSystemPowerWhitelist");
        HashSet<String> system = new HashSet<>(sys == null ? new ArrayList<String>() : Arrays.asList(sys));
        HashSet<String> userSet = new HashSet<>(Arrays.asList(user));
        List<String> smsDialer = roleHolders(c, "android.app.role.SMS");
        smsDialer.addAll(roleHolders(c, "android.app.role.DIALER"));
        PackageManager pm = c.getPackageManager();
        List<?> users;
        try {
            UserManager manager = c.getSystemService(UserManager.class);
            users = (List<?>) UserManager.class.getMethod("getUserHandles", boolean.class).invoke(manager, true);
            if (users == null || !users.contains(Process.myUserHandle())) return out;
        } catch (ReflectiveOperationException | RuntimeException e) {
            return out;
        }
        for (String pkg : user) {
            if (only != null && !only.equals(pkg)) continue;
            if (system.contains(pkg) || smsDialer.contains(pkg)) continue;
            ApplicationInfo ai;
            try {
                ai = pm.getApplicationInfo(pkg, 0);
            } catch (PackageManager.NameNotFoundException e) {
                continue;
            }
            if ((ai.flags & (ApplicationInfo.FLAG_SYSTEM | ApplicationInfo.FLAG_UPDATED_SYSTEM_APP)) != 0) continue;
            if (!ai.enabled || ai.uid % 100000 < 10000) continue;
            boolean sibling = false;
            String[] sharing = pm.getPackagesForUid(ai.uid);
            if (sharing != null) for (String s : sharing) if (!s.equals(pkg) && (userSet.contains(s) || system.contains(s))) sibling = true;
            if (!sibling && localOnly(pm, users, pkg)) out.add(pkg);
        }
        return out;
    }

    // FAS rows are per UID, but Doze exemptions are device-wide. Only offer the extra
    // conversion when no other user would lose their exemption, even while locked.
    private static boolean localOnly(PackageManager pm, List<?> users, String pkg) {
        final int flags = PackageManager.MATCH_DISABLED_COMPONENTS | PackageManager.MATCH_DIRECT_BOOT_AWARE
                | PackageManager.MATCH_DIRECT_BOOT_UNAWARE;
        for (Object user : users) {
            if (Process.myUserHandle().equals(user)) continue;
            if (!(user instanceof UserHandle)) return false;
            try {
                PackageManager.class.getMethod("getApplicationInfoAsUser", String.class, int.class, UserHandle.class)
                        .invoke(pm, pkg, flags, user);
                return false;
            } catch (InvocationTargetException e) {
                if (!(e.getCause() instanceof PackageManager.NameNotFoundException)) return false;
            } catch (ReflectiveOperationException | RuntimeException e) {
                return false;
            }
        }
        return true;
    }

    /** Mirror of MARs' manual deep sleep chain (filters 9,10,11,14,22,25,30), without widget/tile. null = no objection. */
    public static String protection(Context c, String pkg, int uid) {
        if (uid % 100000 == 1000) return "system uid";
        // MARs' own answer first: it refuses what Samsung protects from deep sleep, tracked or not.
        if ((new SemAppRestrictionManager(c).canRestrictWithReason(0, pkg, uid) & ~SOFT) != 0L) return "MARs protects it";
        try {
            DevicePolicyManager dpm = c.getSystemService(DevicePolicyManager.class);
            List<ComponentName> admins = dpm == null ? null : dpm.getActiveAdmins();
            if (admins != null) for (ComponentName a : admins) if (pkg.equals(a.getPackageName())) return "device admin";
        } catch (Throwable ignored) {
        }
        for (String r : ROLES) if (roleHolders(c, r).contains(pkg)) return r;
        try {
            String ime = Settings.Secure.getString(c.getContentResolver(), "default_input_method");
            ComponentName cn = ime == null ? null : ComponentName.unflattenFromString(ime);
            if (cn != null && pkg.equals(cn.getPackageName())) return "keyboard";
        } catch (Throwable ignored) {
        }
        try {
            WallpaperManager wm = WallpaperManager.getInstance(c);
            for (int which : new int[] {WallpaperManager.FLAG_SYSTEM, WallpaperManager.FLAG_LOCK}) {
                WallpaperInfo wi = wm.getWallpaperInfo(which);
                if (wi != null && pkg.equals(wi.getPackageName())) return "wallpaper";
            }
        } catch (Throwable ignored) {
        }
        try {
            Method m = PackageManager.class.getMethod("isPackageStateProtected", String.class, int.class);
            if (Boolean.TRUE.equals(m.invoke(c.getPackageManager(), pkg, uid / 100000))) return "protected package";
        } catch (Throwable ignored) {
        }
        try {
            for (AuthenticatorDescription ad : AccountManager.get(c).getAuthenticatorTypes()) {
                if (!pkg.equals(ad.packageName) || ad.type == null) continue;
                Uri u = Uri.parse("content://com.android.contacts/raw_contacts").buildUpon().appendQueryParameter("limit", "1").build();
                try (Cursor cur = c.getContentResolver().query(u, new String[] {"_id"}, "account_type = ? ", new String[] {ad.type}, null)) {
                    if (cur != null && cur.getCount() > 0) return "contacts account " + ad.type;
                }
            }
        } catch (Throwable ignored) {
        }
        return null;
    }

    @SuppressWarnings("unchecked")
    private static List<String> roleHolders(Context c, String role) {
        try {
            Object rm = c.getSystemService("role");
            Method m = rm.getClass().getMethod("getRoleHolders", String.class);
            return new ArrayList<>((List<String>) m.invoke(rm, role));
        } catch (Throwable t) {
            return new ArrayList<>();
        }
    }

    private static Context context(SemAppRestrictionManager m) {
        try {
            Field f = SemAppRestrictionManager.class.getDeclaredField("mContext");
            f.setAccessible(true);
            Object c = f.get(m);
            if (c instanceof Context) return (Context) c;
        } catch (Throwable ignored) {
        }
        try {
            return (Context) Class.forName("android.app.ActivityThread").getMethod("currentApplication").invoke(null);
        } catch (Throwable t) {
            return null;
        }
    }

    private static Object deviceIdle() {
        try {
            IBinder b = (IBinder) Class.forName("android.os.ServiceManager").getMethod("getService", String.class).invoke(null, "deviceidle");
            return Class.forName("android.os.IDeviceIdleController$Stub").getMethod("asInterface", IBinder.class).invoke(null, b);
        } catch (Throwable t) {
            Log.w(TAG, "deviceidle", t);
            return null;
        }
    }

    private static Object call(Object target, String name, Object... args) {
        if (target == null) return null;
        try {
            for (Method m : target.getClass().getMethods()) {
                if (m.getName().equals(name) && m.getParameterTypes().length == args.length) return m.invoke(target, args);
            }
        } catch (Throwable t) {
            Log.w(TAG, name, t);
        }
        return null;
    }
}
