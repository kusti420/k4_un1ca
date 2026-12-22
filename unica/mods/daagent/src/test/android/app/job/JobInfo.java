package android.app.job;
import android.content.ComponentName;
public final class JobInfo {
    public int id;
    public long latency, deadline;
    public static final class Builder {
        final JobInfo info = new JobInfo();
        public Builder(int id, ComponentName name) { info.id = id; }
        public Builder setMinimumLatency(long value) { info.latency = value; return this; }
        public Builder setOverrideDeadline(long value) { info.deadline = value; return this; }
        public JobInfo build() { return info; }
    }
}
