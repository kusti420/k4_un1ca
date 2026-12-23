package com.android.server.am.mars.database;
public final class MARsVersionManager {
    public java.util.ArrayList<String> mRestrictionList = new java.util.ArrayList<>();
    public static class MARsVersionManagerHolder { public static final MARsVersionManager INSTANCE = new MARsVersionManager(); }
    public boolean isAdjustRestrictionMatch(int t, String callee, String caller, String action) {
        return t == 21 && mRestrictionList.contains(callee);
    }
}
