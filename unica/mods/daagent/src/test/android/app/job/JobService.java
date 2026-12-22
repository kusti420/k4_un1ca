package android.app.job;
import java.util.concurrent.LinkedBlockingQueue;
public abstract class JobService extends android.content.Context {
    public static final LinkedBlockingQueue<JobParameters> done = new LinkedBlockingQueue<>();
    public static volatile boolean reschedule;
    public abstract boolean onStartJob(JobParameters params);
    public abstract boolean onStopJob(JobParameters params);
    public void onDestroy() {}
    public void jobFinished(JobParameters params, boolean retry) {
        reschedule = retry;
        done.add(params);
    }
}
