package com.android.server.am;

import android.content.ContentResolver;
import android.content.Context;
import android.os.Binder;
import android.os.IDeviceIdleController;
import android.os.RemoteException;
import android.os.ServiceManager;
import android.provider.Settings;
import android.util.ArraySet;
import android.util.Slog;
import android.util.SparseArray;
import com.android.server.am.mars.database.MARsVersionManager;
import com.android.server.am.mars.database.scpm.deepsleep.ScpmPolicyForDeepSleep;
import com.samsung.android.sdhms.SemAppRestrictionManager;
import java.util.ArrayList;
import java.util.List;

/**
 * K4_UN1CA: apps Samsung protects from deep sleep (mars_list.xml adjust restriction 21 and the server's
 * deepsleep_exception_list). Stock never offers them because Device Care asks canRestrict; our longer Add lists ask
 * canRestrictWithReason, which answers 0 ("no objection") for them. The refusal therefore lives here, in MARs.
 *
 * <p>This runs inside system_server, so every entry falls back to stock on RuntimeException and LinkageError.
 */
public final class K4DeepSleepGuard {
    private static final String TAG = "K4DeepSleepGuard";
    /**
     * Per user, the record for mars_list.xml's rule: absent = not looked yet, "" = done, else the packages that are
     * still to be taken out of deep sleep.
     */
    private static final String PENDING = "k4_deepsleep_protected_pending";
    /** Per user, the record for the server's list (see freeServer). Its own: phones that hold PENDING "" need it. */
    private static final String SERVER = "k4_deepsleep_server_apps";
    private static final String UNRESTRICTED = "k4_unrestricted_before_sleep:";
    /** Never stored, only its Uri is used: Device Care (RestrictListFilter.Loads) waits for a load with new rows. */
    private static final String LOADED = "k4_mars_loaded";
    /** FAS disable reason "added_from_user_manual" and the deep sleep level. */
    private static final int USER_MANUAL = 2;
    private static final int DEEP = 4;
    /** Tried in this boot: releasing writes the FAS row, which can reload the packages; never try twice per boot. */
    private static final ArraySet<String> sTried = new ArraySet<>();

    private K4DeepSleepGuard() {}

    /**
     * Head of DeviceIdleController's allowlist add and remove: whoever writes the allowlist (App info, a restricted
     * choice, uninstall, shell) has decided again, so Device Care's debt (RestrictListFilter.UNRESTRICTED) is void.
     */
    public static void forgetUnrestricted(Context context, String pkg) {
        if (context == null || pkg == null) return;
        long caller = Binder.clearCallingIdentity();
        try {
            ContentResolver resolver = context.getContentResolver();
            if (Settings.Global.getString(resolver, UNRESTRICTED + pkg) != null) {
                Settings.Global.putString(resolver, UNRESTRICTED + pkg, null);
            }
        } catch (RuntimeException | LinkageError t) {
            Slog.w(TAG, "forgetUnrestricted " + pkg, t);
        } finally {
            Binder.restoreCallingIdentity(caller);
        }
    }

    public static void forgetUnrestricted(Context context, List<?> packages) {
        if (packages == null) return;
        for (Object pkg : packages) if (pkg instanceof String) forgetUnrestricted(context, (String) pkg);
    }

    public static boolean isProtected(String pkg) {
        return pkg != null && (isLocalRule(pkg) || isServerListed(pkg));
    }

    private static boolean isLocalRule(String pkg) {
        return MARsVersionManager.MARsVersionManagerHolder.INSTANCE.isAdjustRestrictionMatch(21, pkg, null, pkg);
    }

    private static boolean isServerListed(String pkg) {
        return ScpmPolicyForDeepSleep.ScpmPolicyForDeepSleepHolder.INSTANCE.mExceptionList.contains(pkg);
    }

    /** Top of canRestrictWithReason: a hard (not widget/tile) answer for a protected app, else 0 = ask stock. */
    public static long reason(int type, String pkg, int uid) {
        try {
            if (type != 0 || pkg == null) return 0L;
            MARsPolicyManager m = MARsPolicyManager.MARsPolicyManagerHolder.INSTANCE;
            if (!m.hasPermission("com.samsung.android.permission.SEM_APP_RESTRICTION")) return 0L;  // stock answers
            if (!m.isCurrentUser(uid / 100000)) return 0L;
            return isProtected(pkg) ? Long.MIN_VALUE : 0L;
        } catch (RuntimeException | LinkageError e) {
            Slog.w(TAG, "reason", e);
            return 0L;
        }
    }

    /** Top of disablePackageList: a manual add never takes a protected app. Automatic reasons are stock's. */
    public static List allowed(String reason, List list) {
        try {
            if (list == null || !MARsPolicyManager.getChangedByUserFromReason(reason)) return list;
            ArrayList<Object> out = new ArrayList<>();
            for (Object o : list) {
                String pkg = ((SemAppRestrictionManager.AppRestrictionInfo) o).getPackageName();
                if (isProtected(pkg)) Slog.w(TAG, "not deep sleeping protected " + pkg);
                else out.add(o);
            }
            return out;
        } catch (RuntimeException | LinkageError e) {
            Slog.w(TAG, "allowed", e);
            return list;
        }
    }

    /**
     * The one owner of both release records. Events: the end of every MARs package load (boot, user switch, FAS change;
     * MARs' database thread) and the end of ScpmPolicyForDeepSleep.setSCPMPolicy (the server's list arrived or changed;
     * an SCPM thread). Neither holds a lock. Apps added by hand leave deep sleep through the same call as the user's
     * Remove. A part whose policy has not been read yet records nothing. MARsLock is only taken to read the rows, never
     * around Settings or the release.
     */
    public static void freeOnce() {
        announceLoad();
        freeProtected();
    }

    private static void announceLoad() {
        long caller = Binder.clearCallingIdentity();
        try {
            // Device Care may run for another user than system_server
            MARsPolicyManager.MARsPolicyManagerHolder.INSTANCE.mContext.getContentResolver()
                    .notifyChange(Settings.Global.getUriFor(LOADED), null, false, -1 /* UserHandle.USER_ALL */);
        } catch (RuntimeException | LinkageError e) {
            Slog.w(TAG, "announceLoad", e);
        } finally {
            Binder.restoreCallingIdentity(caller);
        }
    }

    private static synchronized void freeProtected() {
        try {
            ArrayList rules = MARsVersionManager.MARsVersionManagerHolder.INSTANCE.mRestrictionList;
            boolean local = rules != null && !rules.isEmpty();
            boolean server = !ScpmPolicyForDeepSleep.ScpmPolicyForDeepSleepHolder.INSTANCE.mExceptionList.isEmpty();
            if (!local && !server) return;
            MARsPolicyManager m = MARsPolicyManager.MARsPolicyManagerHolder.INSTANCE;
            ContentResolver cr = m.mContext.getContentResolver();
            ArraySet<Integer> users = new ArraySet<>();
            for (MARsPackageInfo p : rows(m)) users.add(p.userId);
            for (int i = 0; i < users.size(); i++) {
                if (local) freeLocal(m, cr, users.valueAt(i));
                if (server) freeServer(m, cr, users.valueAt(i));
            }
        } catch (RuntimeException | LinkageError e) {
            Slog.w(TAG, "freeOnce", e);
        }
    }

    /** mars_list.xml's rule: one look per user, then only what that look found and is still in deep sleep. */
    private static void freeLocal(MARsPolicyManager m, ContentResolver cr, int user) {
        String pending = Settings.Secure.getStringForUser(cr, PENDING, user);
        if (pending != null && pending.isEmpty()) return;
        String wanted = pending == null ? null : "," + pending + ",";
        if (pending != null) handToServer(cr, user, pending);
        ArrayList<MARsPackageInfo> releasing = new ArrayList<>();
        for (MARsPackageInfo p : rows(m)) {
            if (p.userId != user || p.maxLevel != DEEP || !isLocalRule(p.name)) continue;
            // First look: only what a person added.
            if (wanted == null ? p.disableReason != USER_MANUAL : !wanted.contains("," + p.name + ",")) continue;
            releasing.add(p);
        }
        // Recorded before the release: it rewrites the row's reason, so a failure could not be found again.
        Settings.Secure.putStringForUser(cr, PENDING, names(releasing), user);
        if (releasing.isEmpty() || !release(m, user, releasing)) return;
        ArrayList<MARsPackageInfo> left = new ArrayList<>();
        // A release that worked leaves the deep sleep level; one that failed (package manager) keeps it.
        for (MARsPackageInfo p : releasing) if (p.maxLevel == DEEP) left.add(p);
        Settings.Secure.putStringForUser(cr, PENDING, names(left), user);
    }

    /**
     * 9.3.242 also put server-listed apps whose release failed into PENDING. They move to the server's record as
     * "+name" before PENDING is rewritten: their row's reason is already rewritten, so only a record knows them.
     */
    private static void handToServer(ContentResolver cr, int user, String pending) {
        String record = Settings.Secure.getStringForUser(cr, SERVER, user);
        ArraySet<String> state = state(record);
        boolean moved = false;
        for (String name : pending.split(",")) {
            if (name.isEmpty() || isLocalRule(name) || state.contains(name) || state.contains("+" + name)) continue;
            state.add("+" + name);
            moved = true;
        }
        if (moved) write(cr, user, record, state);
    }

    private static ArraySet<String> state(String record) {
        ArraySet<String> state = new ArraySet<>();
        if (record != null) for (String s : record.split(",")) if (!s.isEmpty()) state.add(s);
        return state;
    }

    /**
     * The server's exception list: per app, once. An app is looked at the first time it is on the list and MARs tracks
     * it; after that it is the user's. The record holds "name" (done) and "+name" (still to be released).
     */
    private static void freeServer(MARsPolicyManager m, ContentResolver cr, int user) {
        String record = Settings.Secure.getStringForUser(cr, SERVER, user);
        ArraySet<String> state = state(record);
        ArrayList<MARsPackageInfo> releasing = new ArrayList<>();
        for (MARsPackageInfo p : rows(m)) {
            if (p.userId != user || state.contains(p.name) || !isServerListed(p.name)) continue;
            if (p.maxLevel == DEEP && (state.contains("+" + p.name) || p.disableReason == USER_MANUAL)) {
                releasing.add(p);
                state.add("+" + p.name);
            } else {
                state.remove("+" + p.name);
                state.add(p.name);
            }
        }
        write(cr, user, record, state);  // "+name" is on record before the release rewrites the row's reason
        if (releasing.isEmpty() || !release(m, user, releasing)) return;
        record = Settings.Secure.getStringForUser(cr, SERVER, user);
        for (MARsPackageInfo p : releasing) {
            if (p.maxLevel == DEEP) continue;
            state.remove("+" + p.name);
            state.add(p.name);
        }
        write(cr, user, record, state);
    }

    private static void write(ContentResolver cr, int user, String old, ArraySet<String> state) {
        String now = String.join(",", state);
        if (!now.equals(old)) Settings.Secure.putStringForUser(cr, SERVER, now, user);
    }

    /** False when nothing was left to try in this boot. */
    private static boolean release(MARsPolicyManager m, int user, List<MARsPackageInfo> rows) {
        ArrayList<Object> held = new ArrayList<>();
        ArrayList<MARsPackageInfo> tried = new ArrayList<>();
        for (MARsPackageInfo p : rows) {
            if (!sTried.add(user + "/" + p.name)) continue;
            tried.add(p);
            held.add(new SemAppRestrictionManager.AppRestrictionInfo(p.name, p.uid));
        }
        if (held.isEmpty()) return false;
        Slog.w(TAG, "taking " + held.size() + " protected app(s) out of deep sleep");
        m.removeRestrictedInfo("deleted_from_user_manual", held);
        giveBack(m.mContext, tried);
        return true;
    }

    /**
     * RestrictListFilter.giveBack for a release of our own: an app an Add took off the doze allowlist goes back on
     * it once it is in neither sleep list (deep = level 4, sleeping = FAS on; China keeps FAS on). No MARs lock held.
     */
    private static void giveBack(Context context, List<MARsPackageInfo> released) {
        long caller = Binder.clearCallingIdentity();
        try {
            for (MARsPackageInfo p : released) {
                if (p.maxLevel == DEEP || p.isFASEnabled) continue;
                try {
                    String owed = Settings.Global.getString(context.getContentResolver(), UNRESTRICTED + p.name);
                    if (!String.valueOf(p.uid).equals(owed)) continue;
                    // the add's own hook (forgetUnrestricted) drops the record
                    IDeviceIdleController.Stub.asInterface(ServiceManager.getService("deviceidle"))
                            .addPowerSaveWhitelistApp(p.name);
                } catch (RemoteException | RuntimeException | LinkageError t) {
                    Slog.w(TAG, "giving back Unrestricted " + p.name, t);
                }
            }
        } finally {
            Binder.restoreCallingIdentity(caller);
        }
    }

    private static ArrayList<MARsPackageInfo> rows(MARsPolicyManager m) {
        ArrayList<MARsPackageInfo> out = new ArrayList<>();
        synchronized (MARsPolicyManager.MARsLock) {
            MARsPkgMap map = m.mMARsTargetPackages;
            for (int i = 0; i < map.mMap.size(); i++) {
                SparseArray byUser = (SparseArray) map.mMap.valueAt(i);
                for (int j = 0; j < byUser.size(); j++) {
                    MARsPackageInfo p = (MARsPackageInfo) byUser.valueAt(j);
                    if (m.isCurrentUser(p.userId)) out.add(p);
                }
            }
        }
        return out;
    }

    private static String names(List<MARsPackageInfo> rows) {
        StringBuilder out = new StringBuilder();
        for (MARsPackageInfo p : rows) out.append(out.length() == 0 ? "" : ",").append(p.name);
        return out.toString();
    }
}
