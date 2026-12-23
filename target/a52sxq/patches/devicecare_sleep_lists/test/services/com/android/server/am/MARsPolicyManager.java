package com.android.server.am;
import com.samsung.android.sdhms.SemAppRestrictionManager.AppRestrictionInfo;
public final class MARsPolicyManager {
    public static final Object MARsLock = new Object();
    public android.content.Context mContext = new android.content.Context();
    public MARsPkgMap mMARsTargetPackages = new MARsPkgMap();
    public final java.util.ArrayList<String> removed = new java.util.ArrayList<>();
    public static class MARsPolicyManagerHolder { public static final MARsPolicyManager INSTANCE = new MARsPolicyManager(); }
    public static Throwable boom;  // thrown by whatever the guard calls first
    public static boolean pmFails;
    public static boolean fasStays;  // China keeps a released app in the Sleeping list
    public static void trip() {
        if (boom instanceof RuntimeException) throw (RuntimeException) boom;
        if (boom instanceof Error) throw (Error) boom;
    }
    public boolean hasPermission(String p) { trip(); return true; }
    public boolean isCurrentUser(int u) { return u == 0 || u == 150; }  // owner and its Secure Folder
    public static boolean getChangedByUserFromReason(String r) {
        trip();
        return "added_from_user_manual".equals(r) || "added_from_anomaly_manual".equals(r) || "deleted_from_user_manual".equals(r);
    }
    public java.util.List removeRestrictedInfo(String reason, java.util.List list) {
        trip();
        for (Object o : list) {
            AppRestrictionInfo a = (AppRestrictionInfo) o;
            removed.add(reason + " " + a.getPackageName() + "/" + a.uid);
            MARsPackageInfo p = mMARsTargetPackages.mMap.get(a.getPackageName()).valueAt(0);
            p.disableReason = 8;  // stock rewrites the reason even when the package manager then refuses
            if (!pmFails) { p.maxLevel = 1; p.isFASEnabled = fasStays; }
        }
        return list;
    }
}
