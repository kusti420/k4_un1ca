import android.content.BroadcastReceiver;
import android.os.Handler;
import android.app.job.*;
import com.samsung.android.da.daagent.service.PackageRefreshJob;
import com.samsung.android.da.daagent.utils.DAUtility;
import java.util.concurrent.TimeUnit;
import static android.app.job.JobService.*;

class RefreshTest {
    static void check(boolean ok) {
        if (!ok) throw new AssertionError();
    }

    static JobParameters launch(PackageRefreshJob service) {
        JobParameters params = new JobParameters();
        check(service.onStartJob(params));
        return params;
    }

    static void expect(JobParameters params, boolean retry) throws Exception {
        check(done.poll(3, TimeUnit.SECONDS) == params);
        check(reschedule == retry && done.isEmpty());
        check(DAUtility.worker != Thread.currentThread());
    }

    public static void main(String[] args) throws Exception {
        PackageRefreshJob job = new PackageRefreshJob();
        for (int i = 0; i < 100; ++i) {
            DAUtility.installed = "app" + i;
            PackageRefreshJob.schedule(job, new BroadcastReceiver());
        }
        check(job.scheduler.pending.size() == 1 && DAUtility.queries.get() == 0);
        JobInfo info = job.scheduler.pending.values().iterator().next();
        check(info.id != 0x9afa5 && info.latency > 0 && info.latency < info.deadline && info.deadline <= 2000);
        expect(launch(job), false);
        check(DAUtility.queries.get() == 1 && "app99".equals(DAUtility.published));

        DAUtility.installed = "";
        expect(launch(job), false);
        check("".equals(DAUtility.published));
        DAUtility.fail = true;
        expect(launch(job), true);
        check("".equals(DAUtility.published));
        DAUtility.fail = false;
        DAUtility.installed = "blocked";
        JobParameters slow = launch(job);
        check(DAUtility.blocked.await(3, TimeUnit.SECONDS));
        check(job.onStopJob(slow));
        job.onDestroy();

        PackageRefreshJob fresh = new PackageRefreshJob();
        for (int i = 0; i < 50; i++) check(fresh.onStopJob(launch(fresh)));
        launch(fresh);
        fresh.onDestroy();
        java.lang.reflect.Field field = PackageRefreshJob.class.getDeclaredField("SERIAL");
        field.setAccessible(true);
        java.util.concurrent.ThreadPoolExecutor serial = (java.util.concurrent.ThreadPoolExecutor) field.get(null);
        check(serial.getQueue().isEmpty());
        DAUtility.installed = "new";
        // Rejected events while the stopped query drains need just one fresh read.
        fresh.scheduler.outcome = 0;
        BroadcastReceiver first = new BroadcastReceiver();
        PackageRefreshJob.schedule(fresh, first);
        check(first.current != null);
        for (int i = 0; i < 100; ++i) {
            BroadcastReceiver extra = new BroadcastReceiver();
            PackageRefreshJob.schedule(fresh, extra);
            check(extra.current == null);
        }
        check(Handler.timers.size() == 1);
        fresh.scheduler.outcome = 1;
        Handler.timers.element().run(); // exercise watchdog before blocked worker exits
        check(fresh.scheduler.pending.size() == 1);
        check(BroadcastReceiver.finished.remove() == first.current);
        JobParameters last = launch(new PackageRefreshJob());
        DAUtility.resume.countDown();
        expect(last, false);
        check(DAUtility.queries.get() == 6 && "new".equals(DAUtility.published));
        check(Handler.timers.isEmpty() && BroadcastReceiver.finished.isEmpty());

        fresh.scheduler.outcome = -1;
        DAUtility.installed = "schedulerException";
        BroadcastReceiver second = new BroadcastReceiver();
        PackageRefreshJob.schedule(fresh, second);
        check(second.current != null && BroadcastReceiver.finished.poll(3, TimeUnit.SECONDS) == second.current);
        check(DAUtility.queries.get() == 7 && DAUtility.installed.equals(DAUtility.published));
        check(Handler.timers.isEmpty() && done.isEmpty());
        DAUtility.rejected = true;
        DAUtility.installed = "afterRecovery";
        PackageRefreshJob recovery = new PackageRefreshJob();
        recovery.scheduler.rejectOnce = true;
        BroadcastReceiver rejected = new BroadcastReceiver();
        PackageRefreshJob.schedule(recovery, rejected);
        check(rejected.current != null && BroadcastReceiver.finished.poll(3, TimeUnit.SECONDS) == rejected.current);
        check(recovery.scheduler.pending.size() == 1 && Handler.timers.isEmpty());
        expect(launch(job), true);
        check("schedulerException".equals(DAUtility.published));
        DAUtility.rejected = false;
        expect(launch(job), false);
        check("afterRecovery".equals(DAUtility.published));
        System.exit(0);
    }
}
