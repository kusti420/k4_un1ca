package com.samsung.android.sdhms;
public class SemAppRestrictionManager {
    public static class AppRestrictionInfo {
        private final String p; public final int uid;
        public AppRestrictionInfo(String p, int uid) { this.p = p; this.uid = uid; }
        public String getPackageName() { return p; }
    }
}
