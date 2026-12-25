package com.android.systemupdater;

import android.app.Notification;
import android.app.NotificationManager;
import android.app.PendingIntent;
import android.app.job.JobInfo;
import android.app.job.JobParameters;
import android.app.job.JobScheduler;
import android.app.job.JobService;
import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;

/** Daily check of ota.json; posts one notification per new version and package digest. */
public class CheckJobService extends JobService {
    static final int JOB = 1;

    static void schedule(Context c) {
        JobScheduler js = c.getSystemService(JobScheduler.class);
        if (!Ota.systemUser()) {
            js.cancel(JOB); // left by an older version
            return;
        }
        if (js.getPendingJob(JOB) != null) return;
        js.schedule(new JobInfo.Builder(JOB, new ComponentName(c, CheckJobService.class))
                .setRequiredNetworkType(JobInfo.NETWORK_TYPE_ANY)
                .setPeriodic(24 * 60 * 60 * 1000L, 6 * 60 * 60 * 1000L)
                .setPersisted(true)
                .build());
    }

    // This service schedules only JOB. Its lifecycle and completion run on the main thread.
    private JobParameters active;
    private Ota.Transfer request;

    @Override
    public boolean onStartJob(JobParameters params) {
        if (!Ota.systemUser()) {
            schedule(this); // cancels
            return false;
        }
        if (request != null) request.pause();
        Ota.Transfer transfer = new Ota.Transfer();
        request = transfer;
        active = params;
        new Thread(() -> {
            DownloadService.catchUp(this);
            try {
                Ota.Meta m = Ota.query(transfer);
                getMainExecutor().execute(() -> complete(params, transfer, m));
            } catch (Exception e) {
                Ota.checkFailure(e);
                getMainExecutor().execute(() -> complete(params, transfer, null));
            }
        }, "ota-check").start();
        return true;
    }

    private void complete(JobParameters params, Ota.Transfer transfer, Ota.Meta m) {
        if (active != params || request != transfer) return;
        active = null;
        request = null;
        boolean retry = m == null;
        try {
            if (m != null) {
                m.publish(this);
                DownloadService.dropOutdatedPart(this);
            }
            if (m != null && m.offerable()) {
                android.content.SharedPreferences prefs = Ota.prefs(this);
                boolean same = m.version.equals(prefs.getString("notified", ""));
                String previous = same ? prefs.getString("notified_sha", null) : null;
                Ota.Transfer current = DownloadService.inFlight;
                if (Ota.readyFor(this, m)) {
                    // A legacy alert can be matched to a verified local package.
                    if (same && previous == null && current == null) {
                        prefs.edit().putString("notified_sha", m.sha256).apply();
                    }
                } else {
                    if (same && previous == null && current != null) {
                        // Unknown until fetch returns. Never record an unseen replacement.
                        previous = current.downloadSha;
                        if (previous == null) {
                            current.deferredCheck = true;
                            jobFinished(params, true);
                            return;
                        }
                        // Preserve the comparison baseline if posting the replacement fails.
                        prefs.edit().putString("notified_sha", previous).apply();
                        current.notifiedBaseline = previous;
                    }
                    if (same && previous == null) {
                        // Legacy version-only alert. Anchor once without alerting twice.
                        prefs.edit().putString("notified_sha", m.sha256).apply();
                    } else if (!same || !m.sha256.equals(previous)) {
                        DownloadService.ensureChannel(this);
                        NotificationManager manager = getSystemService(NotificationManager.class);
                        if (manager.areNotificationsEnabled()
                                && manager.getNotificationChannel(DownloadService.CHANNEL).getImportance()
                                != NotificationManager.IMPORTANCE_NONE) {
                            Notification n = new Notification.Builder(this, DownloadService.CHANNEL)
                                    .setSmallIcon(DownloadService.updateIcon(this, false))
                                    .setContentTitle(DownloadService.alert(this, "ota_alert_available"))
                                    .setContentText(DownloadService.alert(this, "ota_alert_version",
                                            m.version, m.size / (1 << 20)))
                                    .setAutoCancel(true)
                                    .setContentIntent(PendingIntent.getActivity(this, 0, new Intent(this, MainActivity.class),
                                            PendingIntent.FLAG_IMMUTABLE))
                                    .build();
                            manager.cancel(2); // The available package is not ready.
                            manager.notify(3, n);
                            if (current != null) current.availabilityPosted = true;
                            Ota.prefs(this).edit().putString("notified", m.version)
                                    .putString("notified_sha", m.sha256).apply();
                        }
                    }
                }
            }
        } catch (Exception e) {
            android.util.Log.w("SystemUpdater", "The found update could not be announced", e);
            retry = true;
        }
        jobFinished(params, retry);
    }

    @Override
    public boolean onStopJob(JobParameters params) {
        // Binder unmarshals stop separately from start. The scheduler identifies
        // this job by ID. Only our own queued callbacks retain the original objects.
        if (active != null && active.getJobId() == params.getJobId()) {
            active = null;
            request.pause();
            request = null;
        }
        return true;
    }
}
