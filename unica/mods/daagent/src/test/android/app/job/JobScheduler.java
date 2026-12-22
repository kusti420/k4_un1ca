package android.app.job;
import java.util.HashMap;
public class JobScheduler {
    public static final int RESULT_SUCCESS = 1;
    public final HashMap<Integer,JobInfo> pending = new HashMap<>();
    public int outcome = RESULT_SUCCESS;
    public boolean rejectOnce;
    public int schedule(JobInfo info) {
        if (rejectOnce) { rejectOnce = false; return 0; }
        if (outcome < 0) throw new IllegalStateException();
        if (outcome == 0) return 0;
        pending.put(info.id, info);
        return RESULT_SUCCESS;
    }
}
