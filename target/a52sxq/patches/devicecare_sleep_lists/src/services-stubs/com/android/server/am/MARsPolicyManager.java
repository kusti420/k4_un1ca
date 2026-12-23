package com.android.server.am;
public final class MARsPolicyManager {
    public static final Lock MARsLock = null;
    public android.content.Context mContext;
    public MARsPkgMap mMARsTargetPackages;
    public final class Lock {}
    public abstract static class MARsPolicyManagerHolder { public static final MARsPolicyManager INSTANCE = null; }
    public final boolean hasPermission(String p) { return false; }
    public final boolean isCurrentUser(int u) { return false; }
    public static boolean getChangedByUserFromReason(String r) { return false; }
    public final java.util.List removeRestrictedInfo(String r, java.util.List l) { return null; }
}
