package android.app;
public class ApplicationExitInfo {
    public static final int REASON_LOW_MEMORY = 3; int reason, importance;
    public ApplicationExitInfo(int r, int i) { reason = r; importance = i; }
    public int getReason() { return reason; } public int getImportance() { return importance; }
    public long getRss() { return 204800; } public String getProcessName() { return "com.example.app"; }
}
