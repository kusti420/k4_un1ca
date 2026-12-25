.class public Lcom/android/systemupdater/CheckJobService;
.super Landroid/app/job/JobService;


# static fields
.field static final JOB:I = 0x1


# instance fields
.field private active:Landroid/app/job/JobParameters;

.field private request:Lcom/android/systemupdater/Ota$Transfer;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Landroid/app/job/JobService;-><init>()V

    return-void
.end method

.method private complete(Landroid/app/job/JobParameters;Lcom/android/systemupdater/Ota$Transfer;Lcom/android/systemupdater/Ota$Meta;)V
    .registers 21

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v0, p3

    const-string v3, "updates"

    const-string v4, "notified"

    iget-object v5, v1, Lcom/android/systemupdater/CheckJobService;->active:Landroid/app/job/JobParameters;

    if-ne v5, v2, :cond_136

    iget-object v5, v1, Lcom/android/systemupdater/CheckJobService;->request:Lcom/android/systemupdater/Ota$Transfer;

    move-object/from16 v6, p2

    if-eq v5, v6, :cond_16

    goto/16 :goto_136

    :cond_16
    const/4 v5, 0x0

    iput-object v5, v1, Lcom/android/systemupdater/CheckJobService;->active:Landroid/app/job/JobParameters;

    iput-object v5, v1, Lcom/android/systemupdater/CheckJobService;->request:Lcom/android/systemupdater/Ota$Transfer;

    const/4 v6, 0x0

    const/4 v7, 0x1

    if-nez v0, :cond_21

    move v8, v7

    goto :goto_22

    :cond_21
    move v8, v6

    :goto_22
    if-eqz v0, :cond_2e

    :try_start_24
    invoke-virtual {v0, v1}, Lcom/android/systemupdater/Ota$Meta;->publish(Landroid/content/Context;)V

    invoke-static {v1}, Lcom/android/systemupdater/DownloadService;->dropOutdatedPart(Landroid/content/Context;)V

    goto :goto_2e

    :catch_2b
    move-exception v0

    goto/16 :goto_12a

    :cond_2e
    :goto_2e
    if-eqz v0, :cond_132

    invoke-virtual {v0}, Lcom/android/systemupdater/Ota$Meta;->offerable()Z

    move-result v9

    if-eqz v9, :cond_132

    invoke-static {v1}, Lcom/android/systemupdater/Ota;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v9

    iget-object v10, v0, Lcom/android/systemupdater/Ota$Meta;->version:Ljava/lang/String;

    const-string v11, ""

    invoke-interface {v9, v4, v11}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10
    :try_end_46
    .catch Ljava/lang/Exception; {:try_start_24 .. :try_end_46} :catch_2b

    const-string v11, "notified_sha"

    if-eqz v10, :cond_4e

    :try_start_4a
    invoke-interface {v9, v11, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    :cond_4e
    sget-object v12, Lcom/android/systemupdater/DownloadService;->inFlight:Lcom/android/systemupdater/Ota$Transfer;

    invoke-static {v1, v0}, Lcom/android/systemupdater/Ota;->readyFor(Landroid/content/Context;Lcom/android/systemupdater/Ota$Meta;)Z

    move-result v13

    if-eqz v13, :cond_6b

    if-eqz v10, :cond_132

    if-nez v5, :cond_132

    if-nez v12, :cond_132

    invoke-interface {v9}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    iget-object v0, v0, Lcom/android/systemupdater/Ota$Meta;->sha256:Ljava/lang/String;

    invoke-interface {v3, v11, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    :goto_66
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto/16 :goto_132

    :cond_6b
    if-eqz v10, :cond_88

    if-nez v5, :cond_88

    if-eqz v12, :cond_88

    iget-object v5, v12, Lcom/android/systemupdater/Ota$Transfer;->downloadSha:Ljava/lang/String;

    if-nez v5, :cond_7b

    iput-boolean v7, v12, Lcom/android/systemupdater/Ota$Transfer;->deferredCheck:Z

    invoke-virtual {v1, v2, v7}, Lcom/android/systemupdater/CheckJobService;->jobFinished(Landroid/app/job/JobParameters;Z)V

    return-void

    :cond_7b
    invoke-interface {v9}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v13

    invoke-interface {v13, v11, v5}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v13

    invoke-interface {v13}, Landroid/content/SharedPreferences$Editor;->apply()V

    iput-object v5, v12, Lcom/android/systemupdater/Ota$Transfer;->notifiedBaseline:Ljava/lang/String;

    :cond_88
    if-eqz v10, :cond_97

    if-nez v5, :cond_97

    invoke-interface {v9}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    iget-object v0, v0, Lcom/android/systemupdater/Ota$Meta;->sha256:Ljava/lang/String;

    invoke-interface {v3, v11, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    goto :goto_66

    :cond_97
    if-eqz v10, :cond_a1

    iget-object v9, v0, Lcom/android/systemupdater/Ota$Meta;->sha256:Ljava/lang/String;

    invoke-virtual {v9, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_132

    :cond_a1
    invoke-static {v1}, Lcom/android/systemupdater/DownloadService;->ensureChannel(Landroid/content/Context;)V

    const-class v5, Landroid/app/NotificationManager;

    invoke-virtual {v1, v5}, Lcom/android/systemupdater/CheckJobService;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/app/NotificationManager;

    invoke-virtual {v5}, Landroid/app/NotificationManager;->areNotificationsEnabled()Z

    move-result v9

    if-eqz v9, :cond_132

    invoke-virtual {v5, v3}, Landroid/app/NotificationManager;->getNotificationChannel(Ljava/lang/String;)Landroid/app/NotificationChannel;

    move-result-object v9

    invoke-virtual {v9}, Landroid/app/NotificationChannel;->getImportance()I

    move-result v9

    if-eqz v9, :cond_132

    new-instance v9, Landroid/app/Notification$Builder;

    invoke-direct {v9, v1, v3}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    invoke-static {v1, v6}, Lcom/android/systemupdater/DownloadService;->updateIcon(Landroid/content/Context;Z)I

    move-result v3

    invoke-virtual {v9, v3}, Landroid/app/Notification$Builder;->setSmallIcon(I)Landroid/app/Notification$Builder;

    move-result-object v3

    const-string v9, "ota_alert_available"

    new-array v10, v6, [Ljava/lang/Object;

    invoke-static {v1, v9, v10}, Lcom/android/systemupdater/DownloadService;->alert(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v3, v9}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v3

    const-string v9, "ota_alert_version"

    iget-object v10, v0, Lcom/android/systemupdater/Ota$Meta;->version:Ljava/lang/String;

    iget-wide v13, v0, Lcom/android/systemupdater/Ota$Meta;->size:J

    const-wide/32 v15, 0x100000

    div-long/2addr v13, v15

    invoke-static {v13, v14}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v13

    filled-new-array {v10, v13}, [Ljava/lang/Object;

    move-result-object v10

    invoke-static {v1, v9, v10}, Lcom/android/systemupdater/DownloadService;->alert(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v3, v9}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v3

    invoke-virtual {v3, v7}, Landroid/app/Notification$Builder;->setAutoCancel(Z)Landroid/app/Notification$Builder;

    move-result-object v3

    new-instance v9, Landroid/content/Intent;

    const-class v10, Lcom/android/systemupdater/MainActivity;

    invoke-direct {v9, v1, v10}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/high16 v10, 0x4000000

    invoke-static {v1, v6, v9, v10}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v6

    invoke-virtual {v3, v6}, Landroid/app/Notification$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    move-result-object v3

    invoke-virtual {v3}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object v3

    const/4 v6, 0x2

    invoke-virtual {v5, v6}, Landroid/app/NotificationManager;->cancel(I)V

    const/4 v6, 0x3

    invoke-virtual {v5, v6, v3}, Landroid/app/NotificationManager;->notify(ILandroid/app/Notification;)V

    if-eqz v12, :cond_114

    iput-boolean v7, v12, Lcom/android/systemupdater/Ota$Transfer;->availabilityPosted:Z

    :cond_114
    invoke-static {v1}, Lcom/android/systemupdater/Ota;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v3

    invoke-interface {v3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    iget-object v5, v0, Lcom/android/systemupdater/Ota$Meta;->version:Ljava/lang/String;

    invoke-interface {v3, v4, v5}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    iget-object v0, v0, Lcom/android/systemupdater/Ota$Meta;->sha256:Ljava/lang/String;

    invoke-interface {v3, v11, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0
    :try_end_128
    .catch Ljava/lang/Exception; {:try_start_4a .. :try_end_128} :catch_2b

    goto/16 :goto_66

    :goto_12a
    const-string v3, "SystemUpdater"

    const-string v4, "The found update could not be announced"

    invoke-static {v3, v4, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_133

    :cond_132
    :goto_132
    move v7, v8

    :goto_133
    invoke-virtual {v1, v2, v7}, Lcom/android/systemupdater/CheckJobService;->jobFinished(Landroid/app/job/JobParameters;Z)V

    :cond_136
    :goto_136
    return-void
.end method

.method static schedule(Landroid/content/Context;)V
    .registers 8

    const-class v0, Landroid/app/job/JobScheduler;

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/job/JobScheduler;

    invoke-static {}, Lcom/android/systemupdater/Ota;->systemUser()Z

    move-result v1

    const/4 v2, 0x1

    if-nez v1, :cond_13

    invoke-virtual {v0, v2}, Landroid/app/job/JobScheduler;->cancel(I)V

    return-void

    :cond_13
    invoke-virtual {v0, v2}, Landroid/app/job/JobScheduler;->getPendingJob(I)Landroid/app/job/JobInfo;

    move-result-object v1

    if-eqz v1, :cond_1a

    return-void

    :cond_1a
    new-instance v1, Landroid/app/job/JobInfo$Builder;

    new-instance v3, Landroid/content/ComponentName;

    const-class v4, Lcom/android/systemupdater/CheckJobService;

    invoke-direct {v3, p0, v4}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-direct {v1, v2, v3}, Landroid/app/job/JobInfo$Builder;-><init>(ILandroid/content/ComponentName;)V

    invoke-virtual {v1, v2}, Landroid/app/job/JobInfo$Builder;->setRequiredNetworkType(I)Landroid/app/job/JobInfo$Builder;

    move-result-object p0

    const-wide/32 v3, 0x5265c00

    const-wide/32 v5, 0x1499700

    invoke-virtual {p0, v3, v4, v5, v6}, Landroid/app/job/JobInfo$Builder;->setPeriodic(JJ)Landroid/app/job/JobInfo$Builder;

    move-result-object p0

    invoke-virtual {p0, v2}, Landroid/app/job/JobInfo$Builder;->setPersisted(Z)Landroid/app/job/JobInfo$Builder;

    move-result-object p0

    invoke-virtual {p0}, Landroid/app/job/JobInfo$Builder;->build()Landroid/app/job/JobInfo;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/app/job/JobScheduler;->schedule(Landroid/app/job/JobInfo;)I

    return-void
.end method


# virtual methods
.method synthetic lambda$onStartJob$0$com-android-systemupdater-CheckJobService(Lcom/android/systemupdater/Ota$Transfer;Landroid/app/job/JobParameters;)V
    .registers 6

    .line 0
    invoke-static {p0}, Lcom/android/systemupdater/DownloadService;->catchUp(Landroid/content/Context;)V

    :try_start_3
    invoke-static {p1}, Lcom/android/systemupdater/Ota;->query(Lcom/android/systemupdater/Ota$Transfer;)Lcom/android/systemupdater/Ota$Meta;

    move-result-object v0

    invoke-virtual {p0}, Lcom/android/systemupdater/CheckJobService;->getMainExecutor()Ljava/util/concurrent/Executor;

    move-result-object v1

    new-instance v2, Lcom/android/systemupdater/CheckJobService$$ExternalSyntheticLambda1;

    invoke-direct {v2, p0, p2, p1, v0}, Lcom/android/systemupdater/CheckJobService$$ExternalSyntheticLambda1;-><init>(Lcom/android/systemupdater/CheckJobService;Landroid/app/job/JobParameters;Lcom/android/systemupdater/Ota$Transfer;Lcom/android/systemupdater/Ota$Meta;)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V
    :try_end_13
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_13} :catch_14

    return-void

    :catch_14
    move-exception v0

    invoke-static {v0}, Lcom/android/systemupdater/Ota;->checkFailure(Ljava/lang/Exception;)Lcom/android/systemupdater/Ota$Reason;

    invoke-virtual {p0}, Lcom/android/systemupdater/CheckJobService;->getMainExecutor()Ljava/util/concurrent/Executor;

    move-result-object v0

    new-instance v1, Lcom/android/systemupdater/CheckJobService$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0, p2, p1}, Lcom/android/systemupdater/CheckJobService$$ExternalSyntheticLambda2;-><init>(Lcom/android/systemupdater/CheckJobService;Landroid/app/job/JobParameters;Lcom/android/systemupdater/Ota$Transfer;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$onStartJob$1$com-android-systemupdater-CheckJobService(Landroid/app/job/JobParameters;Lcom/android/systemupdater/Ota$Transfer;Lcom/android/systemupdater/Ota$Meta;)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/systemupdater/CheckJobService;->complete(Landroid/app/job/JobParameters;Lcom/android/systemupdater/Ota$Transfer;Lcom/android/systemupdater/Ota$Meta;)V

    return-void
.end method

.method synthetic lambda$onStartJob$2$com-android-systemupdater-CheckJobService(Landroid/app/job/JobParameters;Lcom/android/systemupdater/Ota$Transfer;)V
    .registers 4

    .line 0
    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Lcom/android/systemupdater/CheckJobService;->complete(Landroid/app/job/JobParameters;Lcom/android/systemupdater/Ota$Transfer;Lcom/android/systemupdater/Ota$Meta;)V

    return-void
.end method

.method public onStartJob(Landroid/app/job/JobParameters;)Z
    .registers 5

    invoke-static {}, Lcom/android/systemupdater/Ota;->systemUser()Z

    move-result v0

    if-nez v0, :cond_b

    invoke-static {p0}, Lcom/android/systemupdater/CheckJobService;->schedule(Landroid/content/Context;)V

    const/4 p0, 0x0

    return p0

    :cond_b
    iget-object v0, p0, Lcom/android/systemupdater/CheckJobService;->request:Lcom/android/systemupdater/Ota$Transfer;

    if-eqz v0, :cond_12

    invoke-virtual {v0}, Lcom/android/systemupdater/Ota$Transfer;->pause()V

    :cond_12
    new-instance v0, Lcom/android/systemupdater/Ota$Transfer;

    invoke-direct {v0}, Lcom/android/systemupdater/Ota$Transfer;-><init>()V

    iput-object v0, p0, Lcom/android/systemupdater/CheckJobService;->request:Lcom/android/systemupdater/Ota$Transfer;

    iput-object p1, p0, Lcom/android/systemupdater/CheckJobService;->active:Landroid/app/job/JobParameters;

    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/android/systemupdater/CheckJobService$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0, v0, p1}, Lcom/android/systemupdater/CheckJobService$$ExternalSyntheticLambda0;-><init>(Lcom/android/systemupdater/CheckJobService;Lcom/android/systemupdater/Ota$Transfer;Landroid/app/job/JobParameters;)V

    const-string p0, "ota-check"

    invoke-direct {v1, v2, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    const/4 p0, 0x1

    return p0
.end method

.method public onStopJob(Landroid/app/job/JobParameters;)Z
    .registers 3

    iget-object v0, p0, Lcom/android/systemupdater/CheckJobService;->active:Landroid/app/job/JobParameters;

    if-eqz v0, :cond_18

    invoke-virtual {v0}, Landroid/app/job/JobParameters;->getJobId()I

    move-result v0

    invoke-virtual {p1}, Landroid/app/job/JobParameters;->getJobId()I

    move-result p1

    if-ne v0, p1, :cond_18

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/android/systemupdater/CheckJobService;->active:Landroid/app/job/JobParameters;

    iget-object v0, p0, Lcom/android/systemupdater/CheckJobService;->request:Lcom/android/systemupdater/Ota$Transfer;

    invoke-virtual {v0}, Lcom/android/systemupdater/Ota$Transfer;->pause()V

    iput-object p1, p0, Lcom/android/systemupdater/CheckJobService;->request:Lcom/android/systemupdater/Ota$Transfer;

    :cond_18
    const/4 p0, 0x1

    return p0
.end method
