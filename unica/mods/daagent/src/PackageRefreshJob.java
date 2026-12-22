package com.samsung.android.da.daagent.service;

import android.app.job.JobInfo;
import android.app.job.JobParameters;
import android.app.job.JobScheduler;
import android.app.job.JobService;
import android.content.ComponentName;
import android.content.Context;
import android.content.BroadcastReceiver;
import android.os.Handler;
import android.os.Looper;
import android.util.Log;
import com.samsung.android.da.daagent.utils.DAUtility;
import java.util.concurrent.LinkedBlockingQueue;
import java.util.concurrent.ThreadPoolExecutor;
import java.util.concurrent.TimeUnit;

/** Only public package changes use this job. Boot and self-update retain Samsung's dispatch. */
public final class PackageRefreshJob extends JobService {
    private static final String TAG = "DA_PackageRefresh";
    private static final int ID = 0x444152;
    // A replacement may stop the job during a blocking query. Finish that call before
    // publishing the next snapshot, even if Android recreated the service in between.
    private static final ThreadPoolExecutor SERIAL = new ThreadPoolExecutor(
            0, 1, 5, TimeUnit.SECONDS, new LinkedBlockingQueue<Runnable>());
    private Work active;

    private static Work queued;

    public static void schedule(Context context, BroadcastReceiver receiver) {
        if (!enqueue(context)) fallback(context.getApplicationContext(), receiver);
    }

    private static boolean enqueue(Context context) {
        try {
            // Replace even a running job. An event after its query needs a fresh snapshot.
            JobInfo info = new JobInfo.Builder(ID, new ComponentName(context, PackageRefreshJob.class))
                    .setMinimumLatency(300).setOverrideDeadline(2000).build();
            if (context.getSystemService(JobScheduler.class).schedule(info)
                    == JobScheduler.RESULT_SUCCESS) return true;
            Log.w(TAG, "Package refresh rejected");
        } catch (RuntimeException e) {
            Log.w(TAG, "Cannot schedule package refresh", e);
        }
        return false;
    }

    private static synchronized void fallback(Context app, BroadcastReceiver receiver) {
        // A queued snapshot will include every change up to its start.
        if (queued != null) return;
        Finish finish = new Finish(app, receiver.goAsync());
        queued = new Work(app, finish);
        try {
            finish.handler.postDelayed(finish, 4000);
            SERIAL.execute(queued);
        } catch (RuntimeException e) {
            queued = null;
            finish.release();
            throw e;
        }
    }

    private static final class Finish implements Runnable {
        final Handler handler = new Handler(Looper.getMainLooper());
        BroadcastReceiver.PendingResult pending;

        final Context app;

        Finish(Context app, BroadcastReceiver.PendingResult pending) {
            this.app = app;
            this.pending = pending;
        }

        @Override public void run() {
            // If the process is reclaimed after the broadcast timeout, a new job
            // can still publish the final snapshot once the scheduler is available.
            if (release()) enqueue(app);
        }

        synchronized boolean release() {
            if (pending == null) return false;
            handler.removeCallbacks(this);
            pending.finish();
            pending = null;
            return true;
        }
    }

    @Override public synchronized boolean onStartJob(JobParameters params) {
        cancelActive();
        active = new Work(this, params);
        SERIAL.execute(active);
        return true;
    }

    private void cancelActive() {
        if (active != null) {
            SERIAL.remove(active);
            active = null;
        }
    }

    @Override public synchronized boolean onStopJob(JobParameters params) {
        cancelActive();
        return true;
    }

    @Override public synchronized void onDestroy() {
        cancelActive();
        super.onDestroy();
    }

    private synchronized void complete(Work work, boolean retry) {
        if (active != work) return;
        active = null;
        jobFinished(work.params, retry);
    }

    private static final class Work implements Runnable {
        final PackageRefreshJob service;
        final JobParameters params;

        final Context app;
        final Finish finish;

        Work(Context app, Finish finish) {
            this.app = app;
            this.finish = finish;
            service = null;
            params = null;
        }

        Work(PackageRefreshJob service, JobParameters params) {
            this.service = service;
            this.params = params;
            app = service.getApplicationContext();
            finish = null;
        }

        @Override public void run() {
            if (finish != null) {
                synchronized (PackageRefreshJob.class) {
                    queued = null;
                }
            } else synchronized (service) {
                if (service.active != this) return;
            }
            boolean retry = true;
            try {
                retry = !DAUtility.publishWhitelistChecked(app);
                if (retry) Log.w(TAG, "Package refresh not acknowledged");
            } catch (RuntimeException e) {
                Log.w(TAG, "Package refresh failed", e);
            } finally {
                if (finish != null) {
                    if (retry) enqueue(app);
                    finish.release();
                } else {
                    service.complete(this, retry);
                }
            }
        }
    }
}
