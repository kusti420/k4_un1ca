.class public Lcom/android/systemupdater/DownloadService;
.super Landroid/app/Service;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/systemupdater/DownloadService$State;
    }
.end annotation


# static fields
.field static final CHANNEL:Ljava/lang/String; = "updates"

.field private static final FAILURE:I = 0x4

.field static final NOTIF:I = 0x1

.field private static final RESULT:I = 0x5

.field private static final RESULT_CHANNEL:Ljava/lang/String; = "results"

.field private static final downloads:Ljava/util/concurrent/ExecutorService;

.field static inFlight:Lcom/android/systemupdater/Ota$Transfer;

.field static listener:Ljava/lang/Runnable;

.field private static final main:Landroid/os/Handler;

.field static final state:Lcom/android/systemupdater/DownloadService$State;


# instance fields
.field private active:Lcom/android/systemupdater/Ota$Transfer;

.field private lastProgressAt:J

.field private lastProgressPhase:Ljava/lang/String;

.field private latestStartId:I

.field private notifiedVersionAtStart:Ljava/lang/String;

.field private pendingRetry:Ljava/lang/Runnable;

.field private retried:Z


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lcom/android/systemupdater/DownloadService$State;

    invoke-direct {v0}, Lcom/android/systemupdater/DownloadService$State;-><init>()V

    sput-object v0, Lcom/android/systemupdater/DownloadService;->state:Lcom/android/systemupdater/DownloadService$State;

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/android/systemupdater/DownloadService;->main:Landroid/os/Handler;

    new-instance v0, Lcom/android/systemupdater/DownloadService$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/android/systemupdater/DownloadService$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {v0}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor(Ljava/util/concurrent/ThreadFactory;)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    sput-object v0, Lcom/android/systemupdater/DownloadService;->downloads:Ljava/util/concurrent/ExecutorService;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    return-void
.end method

.method static varargs alert(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    .registers 6

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "string"

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, p1, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1, p2}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static announce(Landroid/content/Context;)V
    .registers 9

    invoke-static {p0}, Lcom/android/systemupdater/Ota;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "result"

    const-string v2, ""

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "ok:"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    :try_start_12
    const-class v2, Landroid/app/NotificationManager;

    invoke-virtual {p0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/app/NotificationManager;
    :try_end_1a
    .catch Ljava/lang/RuntimeException; {:try_start_12 .. :try_end_1a} :catch_bb

    const-string v3, "results"

    const/4 v4, 0x0

    if-eqz v1, :cond_23

    :try_start_1f
    invoke-static {p0}, Lcom/android/systemupdater/DownloadService;->ensureChannel(Landroid/content/Context;)V

    goto :goto_34

    :cond_23
    new-instance v5, Landroid/app/NotificationChannel;

    const-string v6, "ota_result_channel"

    new-array v7, v4, [Ljava/lang/Object;

    invoke-static {p0, v6, v7}, Lcom/android/systemupdater/DownloadService;->alert(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x3

    invoke-direct {v5, v3, v6, v7}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    invoke-virtual {v2, v5}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V

    :goto_34
    const/4 v5, 0x5

    if-eqz v1, :cond_46

    const-string v0, "ota_result_ok"

    invoke-static {}, Lcom/android/systemupdater/Ota;->currentVersion()Ljava/lang/String;

    move-result-object v6

    filled-new-array {v6}, [Ljava/lang/Object;

    move-result-object v6

    invoke-static {p0, v0, v6}, Lcom/android/systemupdater/DownloadService;->alert(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    goto :goto_6a

    :cond_46
    invoke-virtual {v0, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/android/systemupdater/DownloadService;->failureText(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v6, "ota_result_again"

    new-array v7, v4, [Ljava/lang/Object;

    invoke-static {p0, v6, v7}, Lcom/android/systemupdater/DownloadService;->alert(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\n"

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_6a
    new-instance v6, Landroid/app/Notification$Builder;

    if-eqz v1, :cond_70

    const-string v3, "updates"

    :cond_70
    invoke-direct {v6, p0, v3}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    const/4 v3, 0x1

    invoke-static {p0, v3}, Lcom/android/systemupdater/DownloadService;->updateIcon(Landroid/content/Context;Z)I

    move-result v7

    invoke-virtual {v6, v7}, Landroid/app/Notification$Builder;->setSmallIcon(I)Landroid/app/Notification$Builder;

    move-result-object v6

    if-eqz v1, :cond_81

    const-string v1, "ota_result_ok_title"

    goto :goto_83

    :cond_81
    const-string v1, "ota_result_fail_title"

    :goto_83
    new-array v7, v4, [Ljava/lang/Object;

    invoke-static {p0, v1, v7}, Lcom/android/systemupdater/DownloadService;->alert(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v6, v1}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v1

    new-instance v6, Landroid/app/Notification$BigTextStyle;

    invoke-direct {v6}, Landroid/app/Notification$BigTextStyle;-><init>()V

    invoke-virtual {v6, v0}, Landroid/app/Notification$BigTextStyle;->bigText(Ljava/lang/CharSequence;)Landroid/app/Notification$BigTextStyle;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/app/Notification$Builder;->setStyle(Landroid/app/Notification$Style;)Landroid/app/Notification$Builder;

    move-result-object v0

    invoke-virtual {v0, v3}, Landroid/app/Notification$Builder;->setAutoCancel(Z)Landroid/app/Notification$Builder;

    move-result-object v0

    new-instance v1, Landroid/content/Intent;

    const-class v3, Lcom/android/systemupdater/MainActivity;

    invoke-direct {v1, p0, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/high16 v3, 0xc000000

    invoke-static {p0, v4, v1, v3}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/app/Notification$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    move-result-object p0

    invoke-virtual {p0}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object p0

    invoke-virtual {v2, v5, p0}, Landroid/app/NotificationManager;->notify(ILandroid/app/Notification;)V
    :try_end_ba
    .catch Ljava/lang/RuntimeException; {:try_start_1f .. :try_end_ba} :catch_bb

    return-void

    :catch_bb
    move-exception p0

    const-string v0, "SystemUpdater"

    const-string v1, "Could not announce the update result"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method static catchUp(Landroid/content/Context;)V
    .registers 2

    invoke-static {p0}, Lcom/android/systemupdater/Ota;->cleanupMissed(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_9

    invoke-static {p0}, Lcom/android/systemupdater/DownloadService;->announce(Landroid/content/Context;)V

    :cond_9
    return-void
.end method

.method private static ceilMiB(J)J
    .registers 5

    const-wide/16 v0, 0x1

    sub-long/2addr p0, v0

    const/16 v2, 0x14

    shr-long/2addr p0, v2

    add-long/2addr p0, v0

    return-wide p0
.end method

.method static detachUi()V
    .registers 2

    sget-object v0, Lcom/android/systemupdater/DownloadService;->listener:Ljava/lang/Runnable;

    const/4 v1, 0x0

    sput-object v1, Lcom/android/systemupdater/DownloadService;->listener:Ljava/lang/Runnable;

    if-eqz v0, :cond_c

    sget-object v1, Lcom/android/systemupdater/DownloadService;->main:Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    :cond_c
    return-void
.end method

.method private download(Lcom/android/systemupdater/Ota$Meta;Lcom/android/systemupdater/Ota$Transfer;Z)V
    .registers 30
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    move-object/from16 v7, p1

    move-object/from16 v1, p2

    const-string v0, "bytes "

    const-string v2, "Server answered "

    new-instance v3, Ljava/io/File;

    sget-object v4, Lcom/android/systemupdater/Ota;->DIR:Ljava/io/File;

    const-string v5, "update.zip.replay"

    invoke-direct {v3, v4, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v4

    if-eqz v4, :cond_28

    invoke-virtual {v3}, Ljava/io/File;->delete()Z

    move-result v3

    if-eqz v3, :cond_1e

    goto :goto_28

    :cond_1e
    new-instance v0, Lcom/android/systemupdater/Ota$Failure;

    const-string v1, "Could not clear interrupted update."

    sget-object v2, Lcom/android/systemupdater/Ota$Reason;->OTHER:Lcom/android/systemupdater/Ota$Reason;

    invoke-direct {v0, v1, v2}, Lcom/android/systemupdater/Ota$Failure;-><init>(Ljava/lang/String;Lcom/android/systemupdater/Ota$Reason;)V

    throw v0

    :cond_28
    :goto_28
    invoke-static/range {p0 .. p1}, Lcom/android/systemupdater/Ota;->reusableBytes(Landroid/content/Context;Lcom/android/systemupdater/Ota$Meta;)J

    move-result-wide v3

    const-wide/16 v9, 0x0

    cmp-long v5, v3, v9

    if-nez v5, :cond_3b

    sget-object v6, Lcom/android/systemupdater/Ota;->PART:Ljava/io/File;

    invoke-virtual {v6}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v6

    invoke-static {v6}, Ljava/nio/file/Files;->deleteIfExists(Ljava/nio/file/Path;)Z

    :cond_3b
    invoke-static/range {p0 .. p0}, Lcom/android/systemupdater/Ota;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v6

    invoke-interface {v6}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v6

    const-string v8, "part_sha"

    iget-object v11, v7, Lcom/android/systemupdater/Ota$Meta;->sha256:Ljava/lang/String;

    invoke-interface {v6, v8, v11}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v6

    const-string v8, "part_version"

    iget-object v11, v7, Lcom/android/systemupdater/Ota$Meta;->version:Ljava/lang/String;

    invoke-interface {v6, v8, v11}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v6

    invoke-interface {v6}, Landroid/content/SharedPreferences$Editor;->apply()V

    iget-wide v11, v7, Lcom/android/systemupdater/Ota$Meta;->size:J

    cmp-long v6, v3, v11

    if-nez v6, :cond_5d

    return-void

    :cond_5d
    const/4 v6, 0x0

    if-nez p3, :cond_8b

    const-class v8, Landroid/net/ConnectivityManager;

    move-object/from16 v11, p0

    invoke-virtual {v11, v8}, Lcom/android/systemupdater/DownloadService;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroid/net/ConnectivityManager;

    invoke-virtual {v8}, Landroid/net/ConnectivityManager;->getActiveNetwork()Landroid/net/Network;

    move-result-object v12

    if-nez v12, :cond_71

    goto :goto_75

    :cond_71
    invoke-virtual {v8, v12}, Landroid/net/ConnectivityManager;->getNetworkCapabilities(Landroid/net/Network;)Landroid/net/NetworkCapabilities;

    move-result-object v6

    :goto_75
    if-eqz v6, :cond_81

    const/16 v8, 0xb

    invoke-virtual {v6, v8}, Landroid/net/NetworkCapabilities;->hasCapability(I)Z

    move-result v6

    if-eqz v6, :cond_81

    move-object v6, v12

    goto :goto_8d

    :cond_81
    new-instance v0, Lcom/android/systemupdater/Ota$Failure;

    const-string v1, "Metered or unknown network."

    sget-object v2, Lcom/android/systemupdater/Ota$Reason;->METERED:Lcom/android/systemupdater/Ota$Reason;

    invoke-direct {v0, v1, v2}, Lcom/android/systemupdater/Ota$Failure;-><init>(Ljava/lang/String;Lcom/android/systemupdater/Ota$Reason;)V

    throw v0

    :cond_8b
    move-object/from16 v11, p0

    :goto_8d
    sget-object v8, Lcom/android/systemupdater/Ota;->DIR:Ljava/io/File;

    invoke-virtual {v8}, Ljava/io/File;->getUsableSpace()J

    move-result-wide v12

    iget-wide v14, v7, Lcom/android/systemupdater/Ota$Meta;->size:J

    sub-long/2addr v14, v3

    const-wide/32 v16, 0x20000000

    add-long v14, v14, v16

    cmp-long v8, v12, v14

    if-gez v8, :cond_ef

    sget-object v8, Lcom/android/systemupdater/Ota;->ZIP:Ljava/io/File;

    invoke-virtual {v8}, Ljava/io/File;->isFile()Z

    move-result v8

    if-eqz v8, :cond_ef

    sget-object v8, Lcom/android/systemupdater/Ota;->ZIP:Ljava/io/File;

    invoke-virtual {v8}, Ljava/io/File;->length()J

    move-result-wide v16

    sub-long v18, v14, v12

    cmp-long v8, v16, v18

    if-ltz v8, :cond_ef

    const-class v8, Lcom/android/systemupdater/Ota;

    monitor-enter v8

    :try_start_b6
    invoke-virtual {v1}, Lcom/android/systemupdater/Ota$Transfer;->check()V

    invoke-direct {v11}, Lcom/android/systemupdater/DownloadService;->recoveryPending()Z

    move-result v16

    if-nez v16, :cond_ea

    invoke-static/range {p0 .. p1}, Lcom/android/systemupdater/Ota;->readyFor(Landroid/content/Context;Lcom/android/systemupdater/Ota$Meta;)Z

    move-result v16

    if-nez v16, :cond_ea

    sget-object v16, Lcom/android/systemupdater/Ota;->ZIP:Ljava/io/File;

    invoke-virtual/range {v16 .. v16}, Ljava/io/File;->delete()Z

    move-result v16

    if-eqz v16, :cond_ea

    invoke-static {v11}, Lcom/android/systemupdater/Ota;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v12

    invoke-interface {v12}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v12

    const-string v13, "verified_sha"

    invoke-interface {v12, v13}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v12

    const-string v13, "verified_version"

    invoke-interface {v12, v13}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v12

    invoke-interface {v12}, Landroid/content/SharedPreferences$Editor;->apply()V

    sget-object v12, Lcom/android/systemupdater/Ota;->DIR:Ljava/io/File;

    invoke-virtual {v12}, Ljava/io/File;->getUsableSpace()J

    move-result-wide v12

    :cond_ea
    monitor-exit v8

    goto :goto_ef

    :catchall_ec
    move-exception v0

    monitor-exit v8
    :try_end_ee
    .catchall {:try_start_b6 .. :try_end_ee} :catchall_ec

    throw v0

    :cond_ef
    :goto_ef
    cmp-long v8, v12, v14

    if-ltz v8, :cond_322

    invoke-virtual {v7}, Lcom/android/systemupdater/Ota$Meta;->url()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v1, v8, v6}, Lcom/android/systemupdater/Ota$Transfer;->open(Ljava/lang/String;Landroid/net/Network;)Ljava/net/HttpURLConnection;

    move-result-object v12

    const/16 v6, 0x4e20

    invoke-virtual {v12, v6}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    const v6, 0xea60

    invoke-virtual {v12, v6}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    if-lez v5, :cond_120

    const-string v6, "Range"

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v13, "bytes="

    invoke-direct {v8, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v13, "-"

    invoke-virtual {v8, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v12, v6, v8}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    :cond_120
    :try_start_120
    invoke-virtual {v12}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v6

    invoke-virtual {v1}, Lcom/android/systemupdater/Ota$Transfer;->check()V

    const/16 v8, 0x1f4

    if-lt v6, v8, :cond_136

    const/16 v8, 0x258

    if-lt v6, v8, :cond_130

    goto :goto_136

    :cond_130
    new-instance v0, Lcom/android/systemupdater/Ota$ServerFailure;

    invoke-direct {v0, v6}, Lcom/android/systemupdater/Ota$ServerFailure;-><init>(I)V

    throw v0

    :cond_136
    :goto_136
    const/16 v8, 0x194

    if-eq v6, v8, :cond_313

    const/16 v8, 0xc8

    const/16 v13, 0xce

    if-eq v6, v8, :cond_146

    if-ne v6, v13, :cond_143

    goto :goto_146

    :cond_143
    move-wide/from16 v16, v9

    goto :goto_167

    :cond_146
    :goto_146
    invoke-virtual {v12}, Ljava/net/HttpURLConnection;->getContentLengthLong()J

    move-result-wide v14

    move-wide/from16 v16, v9

    if-ne v6, v13, :cond_152

    iget-wide v9, v7, Lcom/android/systemupdater/Ota$Meta;->size:J

    sub-long/2addr v9, v3

    goto :goto_154

    :cond_152
    iget-wide v9, v7, Lcom/android/systemupdater/Ota$Meta;->size:J

    :goto_154
    cmp-long v18, v14, v16

    if-ltz v18, :cond_167

    cmp-long v9, v14, v9

    if-ltz v9, :cond_15d

    goto :goto_167

    :cond_15d
    new-instance v0, Lcom/android/systemupdater/Ota$Failure;

    const-string v2, "Incomplete server response."

    sget-object v3, Lcom/android/systemupdater/Ota$Reason;->NETWORK:Lcom/android/systemupdater/Ota$Reason;

    invoke-direct {v0, v2, v3}, Lcom/android/systemupdater/Ota$Failure;-><init>(Ljava/lang/String;Lcom/android/systemupdater/Ota$Reason;)V

    throw v0

    :cond_167
    :goto_167
    if-ne v6, v8, :cond_16d

    if-lez v5, :cond_16d

    const/4 v5, 0x1

    goto :goto_16e

    :cond_16d
    const/4 v5, 0x0

    :goto_16e
    if-eqz v5, :cond_173

    move-wide/from16 v3, v16

    goto :goto_191

    :cond_173
    if-eq v6, v8, :cond_191

    if-ne v6, v13, :cond_178

    goto :goto_191

    :cond_178
    new-instance v0, Lcom/android/systemupdater/Ota$Failure;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "."

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    sget-object v3, Lcom/android/systemupdater/Ota$Reason;->NETWORK:Lcom/android/systemupdater/Ota$Reason;

    invoke-direct {v0, v2, v3}, Lcom/android/systemupdater/Ota$Failure;-><init>(Ljava/lang/String;Lcom/android/systemupdater/Ota$Reason;)V

    throw v0

    :cond_191
    :goto_191
    if-ne v6, v13, :cond_1d8

    const-string v2, "Content-Range"

    invoke-virtual {v12, v2}, Ljava/net/HttpURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iget-wide v13, v7, Lcom/android/systemupdater/Ota$Meta;->size:J

    const-wide/16 v18, 0x1

    sub-long v13, v13, v18

    iget-wide v9, v7, Lcom/android/systemupdater/Ota$Meta;->size:J

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, "-"

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v13, v14}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, "/"

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    cmp-long v6, v3, v16

    if-eqz v6, :cond_1ce

    if-eqz v2, :cond_1ce

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1ce

    goto :goto_1d8

    :cond_1ce
    new-instance v0, Lcom/android/systemupdater/Ota$Failure;

    const-string v2, "Unexpected download range."

    sget-object v3, Lcom/android/systemupdater/Ota$Reason;->NETWORK:Lcom/android/systemupdater/Ota$Reason;

    invoke-direct {v0, v2, v3}, Lcom/android/systemupdater/Ota$Failure;-><init>(Ljava/lang/String;Lcom/android/systemupdater/Ota$Reason;)V

    throw v0

    :cond_1d8
    :goto_1d8
    invoke-virtual {v1}, Lcom/android/systemupdater/Ota$Transfer;->check()V
    :try_end_1db
    .catchall {:try_start_120 .. :try_end_1db} :catchall_31d

    :try_start_1db
    invoke-virtual {v12}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v1
    :try_end_1df
    .catchall {:try_start_1db .. :try_end_1df} :catchall_30f

    :try_start_1df
    invoke-static/range {p2 .. p2}, Lcom/android/systemupdater/DownloadService;->openPartial(Lcom/android/systemupdater/Ota$Transfer;)Ljava/io/RandomAccessFile;

    move-result-object v2
    :try_end_1e3
    .catchall {:try_start_1df .. :try_end_1e3} :catchall_2ff

    const/high16 v9, 0x10000

    :try_start_1e5
    new-array v0, v9, [B

    if-eqz v5, :cond_26e

    new-array v5, v9, [B

    invoke-virtual {v2}, Ljava/io/RandomAccessFile;->length()J

    move-result-wide v13

    :goto_1ef
    cmp-long v6, v3, v13

    if-gez v6, :cond_265

    invoke-virtual/range {p2 .. p2}, Lcom/android/systemupdater/Ota$Transfer;->check()V

    move-wide/from16 v24, v3

    int-to-long v3, v9

    sub-long v9, v13, v24

    invoke-static {v3, v4, v9, v10}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v3

    long-to-int v3, v3

    const/4 v4, 0x0

    invoke-virtual {v1, v0, v4, v3}, Ljava/io/InputStream;->read([BII)I

    move-result v6

    if-lez v6, :cond_259

    invoke-virtual/range {p2 .. p2}, Lcom/android/systemupdater/Ota$Transfer;->check()V

    invoke-virtual {v2, v5, v4, v6}, Ljava/io/RandomAccessFile;->readFully([BII)V

    const/16 v19, 0x0

    const/16 v22, 0x0

    move/from16 v23, v6

    move-object/from16 v21, v0

    move-object/from16 v18, v5

    move/from16 v20, v6

    invoke-static/range {v18 .. v23}, Ljava/util/Arrays;->equals([BII[BII)Z

    move-result v0
    :try_end_21d
    .catchall {:try_start_1e5 .. :try_end_21d} :catchall_2ec

    if-nez v0, :cond_242

    move-object/from16 v8, p2

    move-object v0, v11

    move/from16 v6, v20

    move-object/from16 v5, v21

    move-wide/from16 v3, v24

    :try_start_228
    invoke-direct/range {v0 .. v8}, Lcom/android/systemupdater/DownloadService;->replaceConflict(Ljava/io/InputStream;Ljava/io/RandomAccessFile;J[BILcom/android/systemupdater/Ota$Meta;Lcom/android/systemupdater/Ota$Transfer;)V
    :try_end_22b
    .catchall {:try_start_228 .. :try_end_22b} :catchall_23c

    move-object v7, v1

    move-object v1, v8

    move-object v8, v2

    if-eqz v8, :cond_233

    :try_start_230
    invoke-virtual {v8}, Ljava/io/RandomAccessFile;->close()V
    :try_end_233
    .catchall {:try_start_230 .. :try_end_233} :catchall_2fd

    :cond_233
    if-eqz v7, :cond_238

    :try_start_235
    invoke-virtual {v7}, Ljava/io/InputStream;->close()V
    :try_end_238
    .catchall {:try_start_235 .. :try_end_238} :catchall_31d

    :cond_238
    invoke-virtual {v1, v12}, Lcom/android/systemupdater/Ota$Transfer;->close(Ljava/net/HttpURLConnection;)V

    return-void

    :catchall_23c
    move-exception v0

    move-object v7, v1

    move-object v1, v8

    move-object v8, v2

    goto/16 :goto_2f1

    :cond_242
    move-object v8, v2

    move-object v9, v7

    move/from16 v6, v20

    move-object/from16 v10, v21

    move-wide/from16 v3, v24

    move-object v7, v1

    move-object/from16 v1, p2

    int-to-long v5, v6

    add-long/2addr v3, v5

    move-object/from16 v11, p0

    move-object v1, v7

    move-object v7, v9

    move-object v0, v10

    move-object/from16 v5, v18

    const/high16 v9, 0x10000

    goto :goto_1ef

    :cond_259
    move-object v7, v1

    move-object v8, v2

    move-object/from16 v1, p2

    :try_start_25d
    new-instance v0, Ljava/io/EOFException;

    const-string v2, "Connection lost."

    invoke-direct {v0, v2}, Ljava/io/EOFException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_265
    move-object v10, v0

    move-object v8, v2

    move-object v9, v7

    move-object v7, v1

    move-object/from16 v1, p2

    move-wide/from16 v5, v16

    goto :goto_283

    :cond_26e
    move-object v10, v0

    move-object v8, v2

    move-object v9, v7

    move-object v7, v1

    move-object/from16 v1, p2

    cmp-long v0, v3, v16

    if-nez v0, :cond_27e

    move-wide/from16 v5, v16

    invoke-virtual {v8, v5, v6}, Ljava/io/RandomAccessFile;->setLength(J)V

    goto :goto_280

    :cond_27e
    move-wide/from16 v5, v16

    :goto_280
    invoke-virtual {v8, v3, v4}, Ljava/io/RandomAccessFile;->seek(J)V

    :goto_283
    iget-wide v13, v9, Lcom/android/systemupdater/Ota$Meta;->size:J

    cmp-long v0, v3, v13

    if-gez v0, :cond_2c4

    invoke-virtual {v1}, Lcom/android/systemupdater/Ota$Transfer;->check()V
    :try_end_28c
    .catchall {:try_start_25d .. :try_end_28c} :catchall_2ea

    const/high16 v15, 0x10000

    int-to-long v13, v15

    :try_start_28f
    iget-wide v0, v9, Lcom/android/systemupdater/Ota$Meta;->size:J

    sub-long/2addr v0, v3

    invoke-static {v13, v14, v0, v1}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    long-to-int v0, v0

    const/4 v11, 0x0

    invoke-virtual {v7, v10, v11, v0}, Ljava/io/InputStream;->read([BII)I

    move-result v0

    if-gtz v0, :cond_2a1

    move-object/from16 v1, p2

    goto :goto_2c4

    :cond_2a1
    invoke-virtual/range {p2 .. p2}, Lcom/android/systemupdater/Ota$Transfer;->check()V

    invoke-virtual {v8, v10, v11, v0}, Ljava/io/RandomAccessFile;->write([BII)V

    int-to-long v0, v0

    add-long/2addr v3, v0

    sub-long v0, v3, v5

    const-wide/32 v13, 0x400000

    cmp-long v0, v0, v13

    if-lez v0, :cond_2bf

    const-string v2, "download"

    iget-wide v5, v9, Lcom/android/systemupdater/Ota$Meta;->size:J
    :try_end_2b6
    .catchall {:try_start_28f .. :try_end_2b6} :catchall_2c2

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    :try_start_2ba
    invoke-direct/range {v0 .. v6}, Lcom/android/systemupdater/DownloadService;->progress(Lcom/android/systemupdater/Ota$Transfer;Ljava/lang/String;JJ)V

    move-wide v5, v3

    goto :goto_283

    :cond_2bf
    move-object/from16 v1, p2

    goto :goto_283

    :catchall_2c2
    move-exception v0

    goto :goto_2ef

    :cond_2c4
    :goto_2c4
    invoke-virtual {v1}, Lcom/android/systemupdater/Ota$Transfer;->check()V

    invoke-virtual {v8}, Ljava/io/RandomAccessFile;->getFD()Ljava/io/FileDescriptor;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/FileDescriptor;->sync()V

    iget-wide v5, v9, Lcom/android/systemupdater/Ota$Meta;->size:J
    :try_end_2d0
    .catchall {:try_start_2ba .. :try_end_2d0} :catchall_2ea

    cmp-long v0, v3, v5

    if-nez v0, :cond_2e2

    if-eqz v8, :cond_2d9

    :try_start_2d6
    invoke-virtual {v8}, Ljava/io/RandomAccessFile;->close()V
    :try_end_2d9
    .catchall {:try_start_2d6 .. :try_end_2d9} :catchall_2fd

    :cond_2d9
    if-eqz v7, :cond_2de

    :try_start_2db
    invoke-virtual {v7}, Ljava/io/InputStream;->close()V
    :try_end_2de
    .catchall {:try_start_2db .. :try_end_2de} :catchall_31d

    :cond_2de
    invoke-virtual {v1, v12}, Lcom/android/systemupdater/Ota$Transfer;->close(Ljava/net/HttpURLConnection;)V

    return-void

    :cond_2e2
    :try_start_2e2
    new-instance v0, Ljava/io/EOFException;

    const-string v2, "Connection lost."

    invoke-direct {v0, v2}, Ljava/io/EOFException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_2ea
    .catchall {:try_start_2e2 .. :try_end_2ea} :catchall_2ea

    :catchall_2ea
    move-exception v0

    goto :goto_2f1

    :catchall_2ec
    move-exception v0

    move-object v7, v1

    move-object v8, v2

    :goto_2ef
    move-object/from16 v1, p2

    :goto_2f1
    move-object v2, v0

    if-eqz v8, :cond_2fc

    :try_start_2f4
    invoke-virtual {v8}, Ljava/io/RandomAccessFile;->close()V
    :try_end_2f7
    .catchall {:try_start_2f4 .. :try_end_2f7} :catchall_2f8

    goto :goto_2fc

    :catchall_2f8
    move-exception v0

    :try_start_2f9
    invoke-virtual {v2, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_2fc
    :goto_2fc
    throw v2
    :try_end_2fd
    .catchall {:try_start_2f9 .. :try_end_2fd} :catchall_2fd

    :catchall_2fd
    move-exception v0

    goto :goto_303

    :catchall_2ff
    move-exception v0

    move-object v7, v1

    move-object/from16 v1, p2

    :goto_303
    move-object v2, v0

    if-eqz v7, :cond_30e

    :try_start_306
    invoke-virtual {v7}, Ljava/io/InputStream;->close()V
    :try_end_309
    .catchall {:try_start_306 .. :try_end_309} :catchall_30a

    goto :goto_30e

    :catchall_30a
    move-exception v0

    :try_start_30b
    invoke-virtual {v2, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_30e
    :goto_30e
    throw v2

    :catchall_30f
    move-exception v0

    move-object/from16 v1, p2

    goto :goto_31e

    :cond_313
    new-instance v0, Lcom/android/systemupdater/Ota$Failure;

    const-string v2, "The build was replaced on the server. Check again."

    sget-object v3, Lcom/android/systemupdater/Ota$Reason;->REPLACED:Lcom/android/systemupdater/Ota$Reason;

    invoke-direct {v0, v2, v3}, Lcom/android/systemupdater/Ota$Failure;-><init>(Ljava/lang/String;Lcom/android/systemupdater/Ota$Reason;)V

    throw v0
    :try_end_31d
    .catchall {:try_start_30b .. :try_end_31d} :catchall_31d

    :catchall_31d
    move-exception v0

    :goto_31e
    invoke-virtual {v1, v12}, Lcom/android/systemupdater/Ota$Transfer;->close(Ljava/net/HttpURLConnection;)V

    throw v0

    :cond_322
    new-instance v0, Lcom/android/systemupdater/Ota$Failure;

    const-string v1, "Not enough space."

    sub-long v2, v14, v12

    invoke-static {v2, v3}, Lcom/android/systemupdater/DownloadService;->ceilMiB(J)J

    move-result-wide v4

    invoke-static {v14, v15}, Lcom/android/systemupdater/DownloadService;->ceilMiB(J)J

    move-result-wide v6

    const/16 v2, 0x14

    shr-long v8, v12, v2

    invoke-static/range {v4 .. v9}, Lcom/android/systemupdater/Ota$Reason;->space(JJJ)Lcom/android/systemupdater/Ota$Reason;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lcom/android/systemupdater/Ota$Failure;-><init>(Ljava/lang/String;Lcom/android/systemupdater/Ota$Reason;)V

    throw v0
.end method

.method static ensureChannel(Landroid/content/Context;)V
    .registers 2

    const/4 v0, 0x1

    invoke-static {p0, v0}, Lcom/android/systemupdater/DownloadService;->updateChannel(Landroid/content/Context;Z)V

    return-void
.end method

.method static failureText(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .registers 6

    const-string v0, "ota_last_update_failed"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {p0, v0, p1}, Lcom/android/systemupdater/DownloadService;->alert(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-static {}, Lcom/android/systemupdater/Ota;->currentVersion()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "ota_result_still"

    invoke-static {p0, v1, v0}, Lcom/android/systemupdater/DownloadService;->alert(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\n"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0}, Lcom/android/systemupdater/Ota;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "result_why"

    const/4 v3, 0x0

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_3a

    return-object v0

    :cond_3a
    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {p0, v1, v2}, Lcom/android/systemupdater/DownloadService;->alert(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private finish(Lcom/android/systemupdater/Ota$Reason;)V
    .registers 7

    iget-object v0, p0, Lcom/android/systemupdater/DownloadService;->pendingRetry:Ljava/lang/Runnable;

    if-eqz v0, :cond_9

    sget-object v1, Lcom/android/systemupdater/DownloadService;->main:Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    :cond_9
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/systemupdater/DownloadService;->pendingRetry:Ljava/lang/Runnable;

    const/4 v1, 0x0

    if-eqz p1, :cond_27

    iget-boolean v2, p1, Lcom/android/systemupdater/Ota$Reason;->failed:Z

    if-eqz v2, :cond_27

    const-string v2, "ota_alert_stopped"

    new-array v3, v1, [Ljava/lang/Object;

    invoke-static {p0, v2, v3}, Lcom/android/systemupdater/DownloadService;->alert(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, p0}, Lcom/android/systemupdater/Ota$Reason;->text(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v2, v3}, Lcom/android/systemupdater/DownloadService;->simple(Ljava/lang/String;Ljava/lang/String;)Landroid/app/Notification;

    move-result-object v2

    const/4 v3, 0x4

    invoke-direct {p0, v3, v2}, Lcom/android/systemupdater/DownloadService;->postNotification(ILandroid/app/Notification;)Z

    :cond_27
    iget-object v2, p0, Lcom/android/systemupdater/DownloadService;->active:Lcom/android/systemupdater/Ota$Transfer;

    if-eqz v2, :cond_50

    iget-boolean v2, v2, Lcom/android/systemupdater/Ota$Transfer;->deferredCheck:Z

    if-eqz v2, :cond_50

    iget-object v2, p0, Lcom/android/systemupdater/DownloadService;->active:Lcom/android/systemupdater/Ota$Transfer;

    iget-object v2, v2, Lcom/android/systemupdater/Ota$Transfer;->downloadSha:Ljava/lang/String;

    if-eqz v2, :cond_50

    invoke-static {p0}, Lcom/android/systemupdater/Ota;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v3

    const-string v4, "notified_sha"

    invoke-interface {v3, v4, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_50

    invoke-static {p0}, Lcom/android/systemupdater/Ota;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v3

    invoke-interface {v3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    invoke-interface {v3, v4, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_50
    sput-object v0, Lcom/android/systemupdater/DownloadService;->inFlight:Lcom/android/systemupdater/Ota$Transfer;

    iput-object v0, p0, Lcom/android/systemupdater/DownloadService;->active:Lcom/android/systemupdater/Ota$Transfer;

    sget-object v0, Lcom/android/systemupdater/DownloadService;->state:Lcom/android/systemupdater/DownloadService$State;

    iput-object p1, v0, Lcom/android/systemupdater/DownloadService$State;->error:Lcom/android/systemupdater/Ota$Reason;

    iput-boolean v1, v0, Lcom/android/systemupdater/DownloadService$State;->running:Z

    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Lcom/android/systemupdater/DownloadService;->stopForeground(I)V

    iget p1, p0, Lcom/android/systemupdater/DownloadService;->latestStartId:I

    invoke-virtual {p0, p1}, Lcom/android/systemupdater/DownloadService;->stopSelf(I)V

    invoke-static {}, Lcom/android/systemupdater/DownloadService;->notifyUi()V

    return-void
.end method

.method private interrupted(Lcom/android/systemupdater/Ota$Transfer;Ljava/lang/Exception;Z)V
    .registers 11

    iget-object v0, p0, Lcom/android/systemupdater/DownloadService;->active:Lcom/android/systemupdater/Ota$Transfer;

    if-eq v0, p1, :cond_5

    return-void

    :cond_5
    const-string v0, "SystemUpdater"

    const-string v1, "Download stopped"

    invoke-static {v0, v1, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    instance-of v0, p2, Lcom/android/systemupdater/Ota$Failure;

    if-eqz v0, :cond_15

    check-cast p2, Lcom/android/systemupdater/Ota$Failure;

    iget-object p2, p2, Lcom/android/systemupdater/Ota$Failure;->reason:Lcom/android/systemupdater/Ota$Reason;

    goto :goto_25

    :cond_15
    if-nez p3, :cond_23

    instance-of v0, p2, Ljavax/net/ssl/SSLException;

    if-nez v0, :cond_23

    instance-of p2, p2, Ljava/net/ProtocolException;

    if-eqz p2, :cond_20

    goto :goto_23

    :cond_20
    sget-object p2, Lcom/android/systemupdater/Ota$Reason;->OTHER:Lcom/android/systemupdater/Ota$Reason;

    goto :goto_25

    :cond_23
    :goto_23
    sget-object p2, Lcom/android/systemupdater/Ota$Reason;->NETWORK:Lcom/android/systemupdater/Ota$Reason;

    :goto_25
    iget-boolean v0, p0, Lcom/android/systemupdater/DownloadService;->retried:Z

    if-nez v0, :cond_57

    if-nez p3, :cond_2c

    goto :goto_57

    :cond_2c
    const/4 p3, 0x1

    iput-boolean p3, p0, Lcom/android/systemupdater/DownloadService;->retried:Z

    sget-object v0, Lcom/android/systemupdater/DownloadService;->state:Lcom/android/systemupdater/DownloadService$State;

    iput-object p2, v0, Lcom/android/systemupdater/DownloadService$State;->error:Lcom/android/systemupdater/Ota$Reason;

    iget-wide v2, v0, Lcom/android/systemupdater/DownloadService$State;->done:J

    iget-wide v4, v0, Lcom/android/systemupdater/DownloadService$State;->total:J

    const/4 p2, 0x0

    new-array p2, p2, [Ljava/lang/Object;

    const-string v0, "ota_alert_retry"

    invoke-static {p0, v0, p2}, Lcom/android/systemupdater/DownloadService;->alert(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    move-object v1, p0

    invoke-direct/range {v1 .. v6}, Lcom/android/systemupdater/DownloadService;->progressNotification(JJLjava/lang/String;)Landroid/app/Notification;

    move-result-object p0

    invoke-direct {v1, p3, p0}, Lcom/android/systemupdater/DownloadService;->postNotification(ILandroid/app/Notification;)Z

    new-instance p0, Lcom/android/systemupdater/DownloadService$$ExternalSyntheticLambda1;

    invoke-direct {p0, v1, p1}, Lcom/android/systemupdater/DownloadService$$ExternalSyntheticLambda1;-><init>(Lcom/android/systemupdater/DownloadService;Lcom/android/systemupdater/Ota$Transfer;)V

    iput-object p0, v1, Lcom/android/systemupdater/DownloadService;->pendingRetry:Ljava/lang/Runnable;

    sget-object p1, Lcom/android/systemupdater/DownloadService;->main:Landroid/os/Handler;

    const-wide/16 p2, 0x7530

    invoke-virtual {p1, p0, p2, p3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    :cond_57
    :goto_57
    move-object v1, p0

    invoke-direct {v1, p2}, Lcom/android/systemupdater/DownloadService;->finish(Lcom/android/systemupdater/Ota$Reason;)V

    return-void
.end method

.method static synthetic lambda$static$0(Ljava/lang/Runnable;)Ljava/lang/Thread;
    .registers 3

    new-instance v0, Ljava/lang/Thread;

    const-string v1, "ota-download"

    invoke-direct {v0, p0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    return-object v0
.end method

.method static notifyUi()V
    .registers 3

    sget-object v0, Lcom/android/systemupdater/DownloadService;->listener:Ljava/lang/Runnable;

    if-eqz v0, :cond_f

    sget-object v1, Lcom/android/systemupdater/DownloadService;->main:Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->hasCallbacks(Ljava/lang/Runnable;)Z

    move-result v2

    if-nez v2, :cond_f

    invoke-virtual {v1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_f
    return-void
.end method

.method private offer(Lcom/android/systemupdater/Ota$Transfer;Lcom/android/systemupdater/Ota$Meta;)V
    .registers 4

    iget-object v0, p0, Lcom/android/systemupdater/DownloadService;->active:Lcom/android/systemupdater/Ota$Transfer;

    if-eq v0, p1, :cond_5

    return-void

    :cond_5
    sget-object p1, Lcom/android/systemupdater/DownloadService;->state:Lcom/android/systemupdater/DownloadService$State;

    iput-object p2, p1, Lcom/android/systemupdater/DownloadService$State;->offer:Lcom/android/systemupdater/Ota$Meta;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lcom/android/systemupdater/DownloadService;->finish(Lcom/android/systemupdater/Ota$Reason;)V

    return-void
.end method

.method private openApp()Landroid/app/PendingIntent;
    .registers 4

    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/android/systemupdater/MainActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/high16 v1, 0xc000000

    const/4 v2, 0x0

    invoke-static {p0, v2, v0, v1}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object p0

    return-object p0
.end method

.method private static openPartial(Lcom/android/systemupdater/Ota$Transfer;)Ljava/io/RandomAccessFile;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/android/systemupdater/Ota$Transfer;->check()V

    new-instance p0, Ljava/io/RandomAccessFile;

    sget-object v0, Lcom/android/systemupdater/Ota;->PART:Ljava/io/File;

    const-string v1, "rw"

    invoke-direct {p0, v0, v1}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object p0
.end method

.method private pause(Lcom/android/systemupdater/Ota$Reason;)V
    .registers 3

    iget-object v0, p0, Lcom/android/systemupdater/DownloadService;->active:Lcom/android/systemupdater/Ota$Transfer;

    if-eqz v0, :cond_7

    invoke-virtual {v0}, Lcom/android/systemupdater/Ota$Transfer;->pause()V

    :cond_7
    invoke-direct {p0, p1}, Lcom/android/systemupdater/DownloadService;->finish(Lcom/android/systemupdater/Ota$Reason;)V

    return-void
.end method

.method private postNotification(ILandroid/app/Notification;)Z
    .registers 4

    :try_start_0
    const-class v0, Landroid/app/NotificationManager;

    invoke-virtual {p0, v0}, Lcom/android/systemupdater/DownloadService;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/NotificationManager;

    invoke-virtual {p0, p1, p2}, Landroid/app/NotificationManager;->notify(ILandroid/app/Notification;)V
    :try_end_b
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_b} :catch_d

    const/4 p0, 0x1

    return p0

    :catch_d
    const/4 p0, 0x0

    return p0
.end method

.method private progress(Lcom/android/systemupdater/Ota$Transfer;Ljava/lang/String;JJ)V
    .registers 16

    sget-object v0, Lcom/android/systemupdater/DownloadService;->main:Landroid/os/Handler;

    new-instance v1, Lcom/android/systemupdater/DownloadService$$ExternalSyntheticLambda8;

    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    move-wide v5, p3

    move-wide v7, p5

    invoke-direct/range {v1 .. v8}, Lcom/android/systemupdater/DownloadService$$ExternalSyntheticLambda8;-><init>(Lcom/android/systemupdater/DownloadService;Lcom/android/systemupdater/Ota$Transfer;Ljava/lang/String;JJ)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private progressNotification(JJLjava/lang/String;)Landroid/app/Notification;
    .registers 12

    const-wide/16 v0, 0x0

    cmp-long v0, p3, v0

    const/4 v1, 0x0

    if-lez v0, :cond_d

    const-wide/16 v2, 0x64

    mul-long/2addr v2, p1

    div-long/2addr v2, p3

    long-to-int v2, v2

    goto :goto_e

    :cond_d
    move v2, v1

    :goto_e
    new-instance v3, Landroid/app/Notification$Builder;

    const-string v4, "updates"

    invoke-direct {v3, p0, v4}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    invoke-static {p0, v1}, Lcom/android/systemupdater/DownloadService;->updateIcon(Landroid/content/Context;Z)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/app/Notification$Builder;->setSmallIcon(I)Landroid/app/Notification$Builder;

    move-result-object v3

    invoke-virtual {v3, p5}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object p5

    if-lez v0, :cond_3f

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const-wide/32 v4, 0x100000

    div-long/2addr p1, v4

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    div-long/2addr p3, v4

    invoke-static {p3, p4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    filled-new-array {v3, p1, p2}, [Ljava/lang/Object;

    move-result-object p1

    const-string p2, "ota_alert_progress"

    invoke-static {p0, p2, p1}, Lcom/android/systemupdater/DownloadService;->alert(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    goto :goto_41

    :cond_3f
    const-string p1, ""

    :goto_41
    invoke-virtual {p5, p1}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object p1

    const/4 p2, 0x1

    if-nez v0, :cond_49

    move v1, p2

    :cond_49
    const/16 p3, 0x64

    invoke-virtual {p1, p3, v2, v1}, Landroid/app/Notification$Builder;->setProgress(IIZ)Landroid/app/Notification$Builder;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/app/Notification$Builder;->setOngoing(Z)Landroid/app/Notification$Builder;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/app/Notification$Builder;->setOnlyAlertOnce(Z)Landroid/app/Notification$Builder;

    move-result-object p1

    invoke-direct {p0}, Lcom/android/systemupdater/DownloadService;->openApp()Landroid/app/PendingIntent;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/app/Notification$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    move-result-object p0

    invoke-virtual {p0}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object p0

    return-object p0
.end method

.method private publish(Lcom/android/systemupdater/Ota$Meta;Z)V
    .registers 7

    const-class v0, Lcom/android/systemupdater/Ota;

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/android/systemupdater/DownloadService;->recoveryPending()Z

    move-result v1

    if-eqz v1, :cond_c

    sget-object p2, Lcom/android/systemupdater/Ota$Reason;->QUEUED:Lcom/android/systemupdater/Ota$Reason;

    goto :goto_63

    :cond_c
    const/4 v1, 0x0

    if-eqz p2, :cond_33

    invoke-static {p0}, Lcom/android/systemupdater/Ota;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    const-string v3, "verified_sha"

    invoke-interface {v2, v3}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    const-string v3, "verified_version"

    invoke-interface {v2, v3}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->commit()Z

    move-result v2

    if-nez v2, :cond_33

    const-string p2, "SystemUpdater"

    const-string v2, "Could not save update state."

    invoke-static {p2, v2, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_30
    sget-object p2, Lcom/android/systemupdater/Ota$Reason;->OTHER:Lcom/android/systemupdater/Ota$Reason;

    goto :goto_63

    :cond_33
    if-eqz p2, :cond_47

    sget-object p2, Lcom/android/systemupdater/Ota;->PART:Ljava/io/File;

    sget-object v2, Lcom/android/systemupdater/Ota;->ZIP:Ljava/io/File;

    invoke-virtual {p2, v2}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result p2

    if-nez p2, :cond_47

    const-string p2, "SystemUpdater"

    const-string v2, "Could not finalize the download."

    invoke-static {p2, v2, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_30

    :cond_47
    invoke-static {p0}, Lcom/android/systemupdater/Ota;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p2

    invoke-interface {p2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    const-string v2, "verified_sha"

    iget-object v3, p1, Lcom/android/systemupdater/Ota$Meta;->sha256:Ljava/lang/String;

    invoke-interface {p2, v2, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    const-string v2, "verified_version"

    iget-object v3, p1, Lcom/android/systemupdater/Ota$Meta;->version:Ljava/lang/String;

    invoke-interface {p2, v2, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    invoke-interface {p2}, Landroid/content/SharedPreferences$Editor;->apply()V

    move-object p2, v1

    :goto_63
    monitor-exit v0
    :try_end_64
    .catchall {:try_start_3 .. :try_end_64} :catchall_118

    if-eqz p2, :cond_6a

    invoke-direct {p0, p2}, Lcom/android/systemupdater/DownloadService;->finish(Lcom/android/systemupdater/Ota$Reason;)V

    return-void

    :cond_6a
    invoke-static {p0}, Lcom/android/systemupdater/Ota;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p2

    const-string v0, "notified_sha"

    const-string v1, ""

    invoke-interface {p2, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p0}, Lcom/android/systemupdater/Ota;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "notified"

    const-string v2, ""

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/android/systemupdater/DownloadService;->active:Lcom/android/systemupdater/Ota$Transfer;

    iget-boolean v1, v1, Lcom/android/systemupdater/Ota$Transfer;->availabilityPosted:Z

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-nez v1, :cond_9c

    iget-object v1, p0, Lcom/android/systemupdater/DownloadService;->active:Lcom/android/systemupdater/Ota$Transfer;

    iget-object v1, v1, Lcom/android/systemupdater/Ota$Transfer;->notifiedBaseline:Ljava/lang/String;

    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_9c

    iget-object v1, p0, Lcom/android/systemupdater/DownloadService;->notifiedVersionAtStart:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_ad

    :cond_9c
    iget-object v1, p1, Lcom/android/systemupdater/Ota$Meta;->version:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_af

    iget-object v1, p1, Lcom/android/systemupdater/Ota$Meta;->sha256:Ljava/lang/String;

    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_ad

    goto :goto_af

    :cond_ad
    move p2, v3

    goto :goto_b0

    :cond_af
    :goto_af
    move p2, v2

    :goto_b0
    iget-object v1, p1, Lcom/android/systemupdater/Ota$Meta;->version:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_c8

    invoke-static {v0}, Lcom/android/systemupdater/Ota;->validVersion(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_c7

    iget-object v1, p1, Lcom/android/systemupdater/Ota$Meta;->version:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/android/systemupdater/Ota;->compare(Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    if-gez v0, :cond_c7

    goto :goto_c8

    :cond_c7
    move v2, v3

    :cond_c8
    :goto_c8
    if-nez p2, :cond_112

    const-string p2, "ota_alert_ready"

    iget-object v0, p1, Lcom/android/systemupdater/Ota$Meta;->version:Ljava/lang/String;

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {p0, p2, v0}, Lcom/android/systemupdater/DownloadService;->alert(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    const-string v0, "ota_alert_install"

    new-array v1, v3, [Ljava/lang/Object;

    invoke-static {p0, v0, v1}, Lcom/android/systemupdater/DownloadService;->alert(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, p2, v0}, Lcom/android/systemupdater/DownloadService;->simple(Ljava/lang/String;Ljava/lang/String;)Landroid/app/Notification;

    move-result-object p2

    const/4 v0, 0x2

    invoke-direct {p0, v0, p2}, Lcom/android/systemupdater/DownloadService;->postNotification(ILandroid/app/Notification;)Z

    move-result p2

    if-eqz p2, :cond_112

    if-eqz v2, :cond_112

    invoke-static {p0}, Lcom/android/systemupdater/Ota;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p2

    invoke-interface {p2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    const-string v0, "notified"

    iget-object v1, p1, Lcom/android/systemupdater/Ota$Meta;->version:Ljava/lang/String;

    invoke-interface {p2, v0, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    const-string v0, "notified_sha"

    iget-object v1, p1, Lcom/android/systemupdater/Ota$Meta;->sha256:Ljava/lang/String;

    invoke-interface {p2, v0, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    invoke-interface {p2}, Landroid/content/SharedPreferences$Editor;->apply()V

    :try_start_106
    const-class p2, Landroid/app/NotificationManager;

    invoke-virtual {p0, p2}, Lcom/android/systemupdater/DownloadService;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/app/NotificationManager;

    const/4 v0, 0x3

    invoke-virtual {p2, v0}, Landroid/app/NotificationManager;->cancel(I)V
    :try_end_112
    .catch Ljava/lang/SecurityException; {:try_start_106 .. :try_end_112} :catch_112

    :catch_112
    :cond_112
    iget-object p2, p0, Lcom/android/systemupdater/DownloadService;->active:Lcom/android/systemupdater/Ota$Transfer;

    invoke-direct {p0, p2, p1}, Lcom/android/systemupdater/DownloadService;->offer(Lcom/android/systemupdater/Ota$Transfer;Lcom/android/systemupdater/Ota$Meta;)V

    return-void

    :catchall_118
    move-exception p0

    :try_start_119
    monitor-exit v0
    :try_end_11a
    .catchall {:try_start_119 .. :try_end_11a} :catchall_118

    throw p0
.end method

.method private recoveryPending()Z
    .registers 1

    invoke-static {p0}, Lcom/android/systemupdater/Ota;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-static {p0}, Lcom/android/systemupdater/Ota;->recoveryPending(Landroid/content/SharedPreferences;)Z

    move-result p0

    return p0
.end method

.method static refreshChannel(Landroid/content/Context;)V
    .registers 7

    const-string v0, "ota_result_channel"

    const/4 v1, 0x0

    :try_start_3
    invoke-static {p0, v1}, Lcom/android/systemupdater/DownloadService;->updateChannel(Landroid/content/Context;Z)V

    const-class v2, Landroid/app/NotificationManager;

    invoke-virtual {p0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/app/NotificationManager;

    const-string v3, "results"

    invoke-virtual {v2, v3}, Landroid/app/NotificationManager;->getNotificationChannel(Ljava/lang/String;)Landroid/app/NotificationChannel;

    move-result-object v3

    if-eqz v3, :cond_3b

    new-array v4, v1, [Ljava/lang/Object;

    invoke-static {p0, v0, v4}, Lcom/android/systemupdater/DownloadService;->alert(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3}, Landroid/app/NotificationChannel;->getName()Ljava/lang/CharSequence;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_3b

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {p0, v0, v1}, Lcom/android/systemupdater/DownloadService;->alert(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v3, p0}, Landroid/app/NotificationChannel;->setName(Ljava/lang/CharSequence;)V

    invoke-virtual {v2, v3}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V
    :try_end_32
    .catch Ljava/lang/RuntimeException; {:try_start_3 .. :try_end_32} :catch_33

    return-void

    :catch_33
    move-exception p0

    const-string v0, "SystemUpdater"

    const-string v1, "Could not refresh notification channel title"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_3b
    return-void
.end method

.method private replaceConflict(Ljava/io/InputStream;Ljava/io/RandomAccessFile;J[BILcom/android/systemupdater/Ota$Meta;Lcom/android/systemupdater/Ota$Transfer;)V
    .registers 32
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    move-object/from16 v0, p2

    move/from16 v1, p6

    move-object/from16 v2, p7

    sget-object v3, Lcom/android/systemupdater/Ota;->DIR:Ljava/io/File;

    invoke-virtual {v3}, Ljava/io/File;->getUsableSpace()J

    move-result-wide v3

    iget-wide v5, v2, Lcom/android/systemupdater/Ota$Meta;->size:J

    const-wide/32 v7, 0x20000000

    add-long/2addr v5, v7

    cmp-long v3, v3, v5

    if-ltz v3, :cond_12b

    new-instance v3, Ljava/io/File;

    sget-object v4, Lcom/android/systemupdater/Ota;->DIR:Ljava/io/File;

    const-string v5, "update.zip.replay"

    invoke-direct {v3, v4, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    :try_start_1f
    const-string v4, "SHA-256"

    invoke-static {v4}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v4

    new-instance v5, Ljava/io/FileOutputStream;

    invoke-direct {v5, v3}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_2a
    .catchall {:try_start_1f .. :try_end_2a} :catchall_126

    :try_start_2a
    new-instance v6, Ljava/security/DigestOutputStream;

    invoke-direct {v6, v5, v4}, Ljava/security/DigestOutputStream;-><init>(Ljava/io/OutputStream;Ljava/security/MessageDigest;)V
    :try_end_2f
    .catchall {:try_start_2a .. :try_end_2f} :catchall_11b

    const-wide/16 v7, 0x0

    :try_start_31
    invoke-virtual {v0, v7, v8}, Ljava/io/RandomAccessFile;->seek(J)V

    const/high16 v9, 0x10000

    new-array v10, v9, [B

    move-wide/from16 v11, p3

    :goto_3a
    cmp-long v13, v11, v7

    const/4 v14, 0x0

    if-lez v13, :cond_53

    invoke-virtual/range {p8 .. p8}, Lcom/android/systemupdater/Ota$Transfer;->check()V

    int-to-long v7, v9

    invoke-static {v7, v8, v11, v12}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v7

    long-to-int v7, v7

    invoke-virtual {v0, v10, v14, v7}, Ljava/io/RandomAccessFile;->readFully([BII)V

    invoke-virtual {v6, v10, v14, v7}, Ljava/security/DigestOutputStream;->write([BII)V

    int-to-long v7, v7

    sub-long/2addr v11, v7

    const-wide/16 v7, 0x0

    goto :goto_3a

    :cond_53
    move-object/from16 v0, p5

    invoke-virtual {v6, v0, v14, v1}, Ljava/security/DigestOutputStream;->write([BII)V

    int-to-long v0, v1

    add-long v0, p3, v0

    move-wide v7, v0

    :goto_5c
    iget-wide v11, v2, Lcom/android/systemupdater/Ota$Meta;->size:J

    cmp-long v11, v0, v11

    if-gez v11, :cond_a3

    invoke-virtual/range {p8 .. p8}, Lcom/android/systemupdater/Ota$Transfer;->check()V

    int-to-long v11, v9

    move-object v15, v10

    iget-wide v9, v2, Lcom/android/systemupdater/Ota$Meta;->size:J

    sub-long/2addr v9, v0

    invoke-static {v11, v12, v9, v10}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v9

    long-to-int v9, v9

    move-object/from16 v10, p1

    invoke-virtual {v10, v15, v14, v9}, Ljava/io/InputStream;->read([BII)I

    move-result v9

    if-lez v9, :cond_9b

    invoke-virtual {v6, v15, v14, v9}, Ljava/security/DigestOutputStream;->write([BII)V

    int-to-long v11, v9

    add-long v19, v0, v11

    sub-long v0, v19, v7

    const-wide/32 v11, 0x400000

    cmp-long v0, v0, v11

    if-lez v0, :cond_95

    const-string v18, "download"

    iget-wide v0, v2, Lcom/android/systemupdater/Ota$Meta;->size:J

    move-object/from16 v16, p0

    move-object/from16 v17, p8

    move-wide/from16 v21, v0

    invoke-direct/range {v16 .. v22}, Lcom/android/systemupdater/DownloadService;->progress(Lcom/android/systemupdater/Ota$Transfer;Ljava/lang/String;JJ)V

    move-wide/from16 v7, v19

    :cond_95
    move-object v10, v15

    move-wide/from16 v0, v19

    const/high16 v9, 0x10000

    goto :goto_5c

    :cond_9b
    new-instance v0, Ljava/io/EOFException;

    const-string v1, "Connection lost."

    invoke-direct {v0, v1}, Ljava/io/EOFException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_a3
    invoke-virtual {v5}, Ljava/io/FileOutputStream;->getFD()Ljava/io/FileDescriptor;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/FileDescriptor;->sync()V
    :try_end_aa
    .catchall {:try_start_31 .. :try_end_aa} :catchall_110

    :try_start_aa
    invoke-virtual {v6}, Ljava/security/DigestOutputStream;->close()V
    :try_end_ad
    .catchall {:try_start_aa .. :try_end_ad} :catchall_11b

    :try_start_ad
    invoke-virtual {v5}, Ljava/io/FileOutputStream;->close()V

    invoke-virtual/range {p8 .. p8}, Lcom/android/systemupdater/Ota$Transfer;->check()V

    new-instance v0, Ljava/lang/StringBuilder;

    const/16 v1, 0x40

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    invoke-virtual {v4}, Ljava/security/MessageDigest;->digest()[B

    move-result-object v1

    array-length v4, v1

    :goto_bf
    if-ge v14, v4, :cond_dc

    aget-byte v5, v1, v14

    ushr-int/lit8 v6, v5, 0x4

    and-int/lit8 v6, v6, 0xf

    const/16 v7, 0x10

    invoke-static {v6, v7}, Ljava/lang/Character;->forDigit(II)C

    move-result v6

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    and-int/lit8 v5, v5, 0xf

    invoke-static {v5, v7}, Ljava/lang/Character;->forDigit(II)C

    move-result v5

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v14, v14, 0x1

    goto :goto_bf

    :cond_dc
    iget-object v1, v2, Lcom/android/systemupdater/Ota$Meta;->sha256:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_106

    monitor-enter p8
    :try_end_e9
    .catchall {:try_start_ad .. :try_end_e9} :catchall_126

    :try_start_e9
    invoke-virtual/range {p8 .. p8}, Lcom/android/systemupdater/Ota$Transfer;->check()V

    sget-object v0, Lcom/android/systemupdater/Ota;->PART:Ljava/io/File;

    invoke-virtual {v3, v0}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v0

    if-eqz v0, :cond_f9

    monitor-exit p8
    :try_end_f5
    .catchall {:try_start_e9 .. :try_end_f5} :catchall_103

    invoke-virtual {v3}, Ljava/io/File;->delete()Z

    return-void

    :cond_f9
    :try_start_f9
    new-instance v0, Lcom/android/systemupdater/Ota$Failure;

    const-string v1, "Could not replace partial download."

    sget-object v2, Lcom/android/systemupdater/Ota$Reason;->OTHER:Lcom/android/systemupdater/Ota$Reason;

    invoke-direct {v0, v1, v2}, Lcom/android/systemupdater/Ota$Failure;-><init>(Ljava/lang/String;Lcom/android/systemupdater/Ota$Reason;)V

    throw v0

    :catchall_103
    move-exception v0

    monitor-exit p8
    :try_end_105
    .catchall {:try_start_f9 .. :try_end_105} :catchall_103

    :try_start_105
    throw v0

    :cond_106
    new-instance v0, Lcom/android/systemupdater/Ota$Failure;

    const-string v1, "Checksum mismatch."

    sget-object v2, Lcom/android/systemupdater/Ota$Reason;->DAMAGED:Lcom/android/systemupdater/Ota$Reason;

    invoke-direct {v0, v1, v2}, Lcom/android/systemupdater/Ota$Failure;-><init>(Ljava/lang/String;Lcom/android/systemupdater/Ota$Reason;)V

    throw v0
    :try_end_110
    .catchall {:try_start_105 .. :try_end_110} :catchall_126

    :catchall_110
    move-exception v0

    move-object v1, v0

    :try_start_112
    invoke-virtual {v6}, Ljava/security/DigestOutputStream;->close()V
    :try_end_115
    .catchall {:try_start_112 .. :try_end_115} :catchall_116

    goto :goto_11a

    :catchall_116
    move-exception v0

    :try_start_117
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_11a
    throw v1
    :try_end_11b
    .catchall {:try_start_117 .. :try_end_11b} :catchall_11b

    :catchall_11b
    move-exception v0

    move-object v1, v0

    :try_start_11d
    invoke-virtual {v5}, Ljava/io/FileOutputStream;->close()V
    :try_end_120
    .catchall {:try_start_11d .. :try_end_120} :catchall_121

    goto :goto_125

    :catchall_121
    move-exception v0

    :try_start_122
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_125
    throw v1
    :try_end_126
    .catchall {:try_start_122 .. :try_end_126} :catchall_126

    :catchall_126
    move-exception v0

    invoke-virtual {v3}, Ljava/io/File;->delete()Z

    throw v0

    :cond_12b
    iget-wide v0, v2, Lcom/android/systemupdater/Ota$Meta;->size:J

    add-long/2addr v0, v7

    sget-object v2, Lcom/android/systemupdater/Ota;->DIR:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->getUsableSpace()J

    move-result-wide v2

    new-instance v4, Lcom/android/systemupdater/Ota$Failure;

    const-string v5, "Not enough space to replace conflicting update."

    const-wide/16 v6, 0x1

    sub-long v8, v0, v2

    invoke-static {v6, v7, v8, v9}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v6

    invoke-static {v6, v7}, Lcom/android/systemupdater/DownloadService;->ceilMiB(J)J

    move-result-wide v6

    invoke-static {v0, v1}, Lcom/android/systemupdater/DownloadService;->ceilMiB(J)J

    move-result-wide v0

    const/16 v8, 0x14

    shr-long/2addr v2, v8

    move-wide/from16 p2, v0

    move-wide/from16 p4, v2

    move-wide/from16 p0, v6

    invoke-static/range {p0 .. p5}, Lcom/android/systemupdater/Ota$Reason;->space(JJJ)Lcom/android/systemupdater/Ota$Reason;

    move-result-object v0

    invoke-direct {v4, v5, v0}, Lcom/android/systemupdater/Ota$Failure;-><init>(Ljava/lang/String;Lcom/android/systemupdater/Ota$Reason;)V

    throw v4
.end method

.method private resumeUnmetered(Lcom/android/systemupdater/Ota$Transfer;)V
    .registers 4

    iget-object v0, p0, Lcom/android/systemupdater/DownloadService;->active:Lcom/android/systemupdater/Ota$Transfer;

    if-eq v0, p1, :cond_5

    return-void

    :cond_5
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/systemupdater/DownloadService;->pendingRetry:Ljava/lang/Runnable;

    const-class v1, Landroid/net/ConnectivityManager;

    invoke-virtual {p0, v1}, Lcom/android/systemupdater/DownloadService;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/ConnectivityManager;

    invoke-virtual {v1}, Landroid/net/ConnectivityManager;->isActiveNetworkMetered()Z

    move-result v1

    if-eqz v1, :cond_1c

    sget-object p1, Lcom/android/systemupdater/Ota$Reason;->METERED:Lcom/android/systemupdater/Ota$Reason;

    invoke-direct {p0, p1}, Lcom/android/systemupdater/DownloadService;->finish(Lcom/android/systemupdater/Ota$Reason;)V

    return-void

    :cond_1c
    sget-object v1, Lcom/android/systemupdater/DownloadService;->state:Lcom/android/systemupdater/DownloadService$State;

    iput-object v0, v1, Lcom/android/systemupdater/DownloadService$State;->error:Lcom/android/systemupdater/Ota$Reason;

    sget-object v0, Lcom/android/systemupdater/DownloadService;->downloads:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/android/systemupdater/DownloadService$$ExternalSyntheticLambda10;

    invoke-direct {v1, p0, p1}, Lcom/android/systemupdater/DownloadService$$ExternalSyntheticLambda10;-><init>(Lcom/android/systemupdater/DownloadService;Lcom/android/systemupdater/Ota$Transfer;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method private run(Lcom/android/systemupdater/Ota$Transfer;Z)V
    .registers 14

    const-class v0, Landroid/os/PowerManager;

    invoke-virtual {p0, v0}, Lcom/android/systemupdater/DownloadService;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/PowerManager;

    const-string v1, "systemupdater:download"

    const/4 v2, 0x1

    invoke-virtual {v0, v2, v1}, Landroid/os/PowerManager;->newWakeLock(ILjava/lang/String;)Landroid/os/PowerManager$WakeLock;

    move-result-object v1

    const/4 v3, 0x0

    invoke-virtual {v1, v3}, Landroid/os/PowerManager$WakeLock;->setReferenceCounted(Z)V

    :try_start_13
    invoke-virtual {p1}, Lcom/android/systemupdater/Ota$Transfer;->check()V

    const-wide/32 v4, 0x1499700

    invoke-virtual {v1, v4, v5}, Landroid/os/PowerManager$WakeLock;->acquire(J)V

    invoke-static {p0}, Lcom/android/systemupdater/DownloadService;->catchUp(Landroid/content/Context;)V

    invoke-static {p0, p1}, Lcom/android/systemupdater/Ota;->fetch(Landroid/content/Context;Lcom/android/systemupdater/Ota$Transfer;)Lcom/android/systemupdater/Ota$Meta;

    move-result-object v0

    invoke-virtual {p1}, Lcom/android/systemupdater/Ota$Transfer;->check()V

    invoke-virtual {v0}, Lcom/android/systemupdater/Ota$Meta;->identity()Ljava/lang/String;

    move-result-object v4

    iget-object v5, p1, Lcom/android/systemupdater/Ota$Transfer;->accepted:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_e6

    invoke-virtual {v0}, Lcom/android/systemupdater/Ota$Meta;->sameVariant()Z

    move-result v4

    if-nez v4, :cond_3a

    goto/16 :goto_e6

    :cond_3a
    iget-object v4, v0, Lcom/android/systemupdater/Ota$Meta;->sha256:Ljava/lang/String;

    iput-object v4, p1, Lcom/android/systemupdater/Ota$Transfer;->downloadSha:Ljava/lang/String;

    invoke-virtual {v0}, Lcom/android/systemupdater/Ota$Meta;->offerable()Z

    move-result v4

    if-eqz v4, :cond_da

    invoke-static {p0, v0}, Lcom/android/systemupdater/Ota;->readyFor(Landroid/content/Context;Lcom/android/systemupdater/Ota$Meta;)Z

    move-result v4
    :try_end_48
    .catch Ljava/lang/Exception; {:try_start_13 .. :try_end_48} :catch_101
    .catchall {:try_start_13 .. :try_end_48} :catchall_fe

    if-eqz v4, :cond_64

    :try_start_4a
    sget-object p2, Lcom/android/systemupdater/DownloadService;->main:Landroid/os/Handler;

    new-instance v4, Lcom/android/systemupdater/DownloadService$$ExternalSyntheticLambda2;

    invoke-direct {v4, p0, p1, v0}, Lcom/android/systemupdater/DownloadService$$ExternalSyntheticLambda2;-><init>(Lcom/android/systemupdater/DownloadService;Lcom/android/systemupdater/Ota$Transfer;Lcom/android/systemupdater/Ota$Meta;)V

    invoke-virtual {p2, v4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_54
    .catch Ljava/lang/Exception; {:try_start_4a .. :try_end_54} :catch_5e
    .catchall {:try_start_4a .. :try_end_54} :catchall_fe

    invoke-virtual {v1}, Landroid/os/PowerManager$WakeLock;->isHeld()Z

    move-result p0

    if-eqz p0, :cond_132

    invoke-virtual {v1}, Landroid/os/PowerManager$WakeLock;->release()V

    return-void

    :catch_5e
    move-exception v0

    move-object p2, v0

    move-object v4, p0

    move-object v5, p1

    goto/16 :goto_105

    :cond_64
    :try_start_64
    sget-object v4, Lcom/android/systemupdater/Ota;->ZIP:Ljava/io/File;

    invoke-virtual {v4}, Ljava/io/File;->isFile()Z

    move-result v4
    :try_end_6a
    .catch Ljava/lang/Exception; {:try_start_64 .. :try_end_6a} :catch_101
    .catchall {:try_start_64 .. :try_end_6a} :catchall_fe

    if-eqz v4, :cond_a7

    :try_start_6c
    sget-object v4, Lcom/android/systemupdater/Ota;->ZIP:Ljava/io/File;

    invoke-virtual {v4}, Ljava/io/File;->canRead()Z

    move-result v4

    if-eqz v4, :cond_a7

    sget-object v4, Lcom/android/systemupdater/Ota;->ZIP:Ljava/io/File;

    invoke-virtual {v4}, Ljava/io/File;->length()J

    move-result-wide v4

    iget-wide v6, v0, Lcom/android/systemupdater/Ota$Meta;->size:J

    cmp-long v4, v4, v6

    if-nez v4, :cond_a7

    sget-object v4, Lcom/android/systemupdater/Ota;->ZIP:Ljava/io/File;

    new-instance v5, Lcom/android/systemupdater/DownloadService$$ExternalSyntheticLambda3;

    invoke-direct {v5, p0, p1}, Lcom/android/systemupdater/DownloadService$$ExternalSyntheticLambda3;-><init>(Lcom/android/systemupdater/DownloadService;Lcom/android/systemupdater/Ota$Transfer;)V

    invoke-static {v4, v5}, Lcom/android/systemupdater/Ota;->sha256(Ljava/io/File;Lcom/android/systemupdater/Ota$ProgressCb;)Ljava/lang/String;

    move-result-object v4

    iget-object v5, v0, Lcom/android/systemupdater/Ota$Meta;->sha256:Ljava/lang/String;

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_a7

    sget-object p2, Lcom/android/systemupdater/DownloadService;->main:Landroid/os/Handler;

    new-instance v4, Lcom/android/systemupdater/DownloadService$$ExternalSyntheticLambda4;

    invoke-direct {v4, p0, p1, v0}, Lcom/android/systemupdater/DownloadService$$ExternalSyntheticLambda4;-><init>(Lcom/android/systemupdater/DownloadService;Lcom/android/systemupdater/Ota$Transfer;Lcom/android/systemupdater/Ota$Meta;)V

    invoke-virtual {p2, v4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_9d
    .catch Ljava/lang/Exception; {:try_start_6c .. :try_end_9d} :catch_5e
    .catchall {:try_start_6c .. :try_end_9d} :catchall_fe

    invoke-virtual {v1}, Landroid/os/PowerManager$WakeLock;->isHeld()Z

    move-result p0

    if-eqz p0, :cond_132

    invoke-virtual {v1}, Landroid/os/PowerManager$WakeLock;->release()V

    return-void

    :cond_a7
    :try_start_a7
    invoke-virtual {p1}, Lcom/android/systemupdater/Ota$Transfer;->check()V

    invoke-direct {p0, v0, p1, p2}, Lcom/android/systemupdater/DownloadService;->download(Lcom/android/systemupdater/Ota$Meta;Lcom/android/systemupdater/Ota$Transfer;Z)V

    invoke-virtual {p1}, Lcom/android/systemupdater/Ota$Transfer;->check()V

    const-string v6, "verify"

    iget-wide v9, v0, Lcom/android/systemupdater/Ota$Meta;->size:J
    :try_end_b4
    .catch Ljava/lang/Exception; {:try_start_a7 .. :try_end_b4} :catch_101
    .catchall {:try_start_a7 .. :try_end_b4} :catchall_fe

    const-wide/16 v7, 0x0

    move-object v4, p0

    move-object v5, p1

    :try_start_b8
    invoke-direct/range {v4 .. v10}, Lcom/android/systemupdater/DownloadService;->progress(Lcom/android/systemupdater/Ota$Transfer;Ljava/lang/String;JJ)V

    sget-object p0, Lcom/android/systemupdater/Ota;->PART:Ljava/io/File;

    new-instance p1, Lcom/android/systemupdater/DownloadService$$ExternalSyntheticLambda5;

    invoke-direct {p1, v4, v5}, Lcom/android/systemupdater/DownloadService$$ExternalSyntheticLambda5;-><init>(Lcom/android/systemupdater/DownloadService;Lcom/android/systemupdater/Ota$Transfer;)V

    invoke-static {p0, p1}, Lcom/android/systemupdater/Ota;->sha256(Ljava/io/File;Lcom/android/systemupdater/Ota$ProgressCb;)Ljava/lang/String;

    move-result-object p0

    sget-object p1, Lcom/android/systemupdater/DownloadService;->main:Landroid/os/Handler;

    new-instance p2, Lcom/android/systemupdater/DownloadService$$ExternalSyntheticLambda6;

    invoke-direct {p2, v4, v5, v0, p0}, Lcom/android/systemupdater/DownloadService$$ExternalSyntheticLambda6;-><init>(Lcom/android/systemupdater/DownloadService;Lcom/android/systemupdater/Ota$Transfer;Lcom/android/systemupdater/Ota$Meta;Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_d0
    .catch Ljava/lang/Exception; {:try_start_b8 .. :try_end_d0} :catch_fc
    .catchall {:try_start_b8 .. :try_end_d0} :catchall_fe

    invoke-virtual {v1}, Landroid/os/PowerManager$WakeLock;->isHeld()Z

    move-result p0

    if-eqz p0, :cond_132

    invoke-virtual {v1}, Landroid/os/PowerManager$WakeLock;->release()V

    return-void

    :cond_da
    move-object v4, p0

    move-object v5, p1

    :try_start_dc
    new-instance p0, Lcom/android/systemupdater/Ota$Failure;

    const-string p1, "No newer build on the server."

    sget-object p2, Lcom/android/systemupdater/Ota$Reason;->REPLACED:Lcom/android/systemupdater/Ota$Reason;

    invoke-direct {p0, p1, p2}, Lcom/android/systemupdater/Ota$Failure;-><init>(Ljava/lang/String;Lcom/android/systemupdater/Ota$Reason;)V

    throw p0

    :cond_e6
    :goto_e6
    move-object v4, p0

    move-object v5, p1

    sget-object p0, Lcom/android/systemupdater/DownloadService;->main:Landroid/os/Handler;

    new-instance p1, Lcom/android/systemupdater/DownloadService$$ExternalSyntheticLambda2;

    invoke-direct {p1, v4, v5, v0}, Lcom/android/systemupdater/DownloadService$$ExternalSyntheticLambda2;-><init>(Lcom/android/systemupdater/DownloadService;Lcom/android/systemupdater/Ota$Transfer;Lcom/android/systemupdater/Ota$Meta;)V

    invoke-virtual {p0, p1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_f2
    .catch Ljava/lang/Exception; {:try_start_dc .. :try_end_f2} :catch_fc
    .catchall {:try_start_dc .. :try_end_f2} :catchall_fe

    invoke-virtual {v1}, Landroid/os/PowerManager$WakeLock;->isHeld()Z

    move-result p0

    if-eqz p0, :cond_132

    invoke-virtual {v1}, Landroid/os/PowerManager$WakeLock;->release()V

    return-void

    :catch_fc
    move-exception v0

    goto :goto_104

    :catchall_fe
    move-exception v0

    move-object p0, v0

    goto :goto_133

    :catch_101
    move-exception v0

    move-object v4, p0

    move-object v5, p1

    :goto_104
    move-object p2, v0

    :goto_105
    :try_start_105
    instance-of p0, p2, Lcom/android/systemupdater/Ota$ServerFailure;

    if-nez p0, :cond_11f

    instance-of p0, p2, Ljava/net/SocketException;

    if-nez p0, :cond_11f

    instance-of p0, p2, Ljava/net/SocketTimeoutException;

    if-nez p0, :cond_11f

    instance-of p0, p2, Ljava/net/UnknownHostException;

    if-nez p0, :cond_11f

    instance-of p0, p2, Ljava/io/EOFException;

    if-nez p0, :cond_11f

    instance-of p0, p2, Ljava/net/ProtocolException;

    if-eqz p0, :cond_11e

    goto :goto_11f

    :cond_11e
    move v2, v3

    :cond_11f
    :goto_11f
    sget-object p0, Lcom/android/systemupdater/DownloadService;->main:Landroid/os/Handler;

    new-instance p1, Lcom/android/systemupdater/DownloadService$$ExternalSyntheticLambda7;

    invoke-direct {p1, v4, v5, p2, v2}, Lcom/android/systemupdater/DownloadService$$ExternalSyntheticLambda7;-><init>(Lcom/android/systemupdater/DownloadService;Lcom/android/systemupdater/Ota$Transfer;Ljava/lang/Exception;Z)V

    invoke-virtual {p0, p1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_129
    .catchall {:try_start_105 .. :try_end_129} :catchall_fe

    invoke-virtual {v1}, Landroid/os/PowerManager$WakeLock;->isHeld()Z

    move-result p0

    if-eqz p0, :cond_132

    invoke-virtual {v1}, Landroid/os/PowerManager$WakeLock;->release()V

    :cond_132
    return-void

    :goto_133
    invoke-virtual {v1}, Landroid/os/PowerManager$WakeLock;->isHeld()Z

    move-result p1

    if-eqz p1, :cond_13c

    invoke-virtual {v1}, Landroid/os/PowerManager$WakeLock;->release()V

    :cond_13c
    throw p0
.end method

.method private simple(Ljava/lang/String;Ljava/lang/String;)Landroid/app/Notification;
    .registers 6

    new-instance v0, Landroid/app/Notification$Builder;

    const-string v1, "updates"

    invoke-direct {v0, p0, v1}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    const/4 v1, 0x1

    invoke-static {p0, v1}, Lcom/android/systemupdater/DownloadService;->updateIcon(Landroid/content/Context;Z)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/app/Notification$Builder;->setSmallIcon(I)Landroid/app/Notification$Builder;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/app/Notification$Builder;->setAutoCancel(Z)Landroid/app/Notification$Builder;

    move-result-object p1

    invoke-direct {p0}, Lcom/android/systemupdater/DownloadService;->openApp()Landroid/app/PendingIntent;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/app/Notification$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    move-result-object p0

    invoke-virtual {p0}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object p0

    return-object p0
.end method

.method static start(Landroid/content/Context;Lcom/android/systemupdater/Ota$Meta;Z)V
    .registers 5

    invoke-static {}, Lcom/android/systemupdater/Ota;->systemUser()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    :cond_7
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/android/systemupdater/DownloadService;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "accepted"

    invoke-virtual {p1}, Lcom/android/systemupdater/Ota$Meta;->identity()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    const-string v0, "allowMetered"

    invoke-virtual {p1, v0, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/content/Context;->startForegroundService(Landroid/content/Intent;)Landroid/content/ComponentName;

    return-void
.end method

.method static stop(Landroid/content/Context;)V
    .registers 3

    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/android/systemupdater/DownloadService;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "cancel"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/content/Context;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    return-void
.end method

.method private static updateChannel(Landroid/content/Context;Z)V
    .registers 7

    const-class v0, Landroid/app/NotificationManager;

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    const-string v1, "updates"

    invoke-virtual {v0, v1}, Landroid/app/NotificationManager;->getNotificationChannel(Ljava/lang/String;)Landroid/app/NotificationChannel;

    move-result-object v2

    const/4 v3, 0x0

    const-string v4, "ota_alert_channel"

    if-nez v2, :cond_25

    if-eqz p1, :cond_46

    new-instance p1, Landroid/app/NotificationChannel;

    new-array v2, v3, [Ljava/lang/Object;

    invoke-static {p0, v4, v2}, Lcom/android/systemupdater/DownloadService;->alert(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    const/4 v2, 0x2

    invoke-direct {p1, v1, p0, v2}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    invoke-virtual {v0, p1}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V

    return-void

    :cond_25
    :try_start_25
    new-array p1, v3, [Ljava/lang/Object;

    invoke-static {p0, v4, p1}, Lcom/android/systemupdater/DownloadService;->alert(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2}, Landroid/app/NotificationChannel;->getName()Ljava/lang/CharSequence;

    move-result-object p1

    if-eqz p1, :cond_37

    invoke-virtual {p0, p1}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_46

    :cond_37
    invoke-virtual {v2, p0}, Landroid/app/NotificationChannel;->setName(Ljava/lang/CharSequence;)V

    invoke-virtual {v0, v2}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V
    :try_end_3d
    .catch Ljava/lang/RuntimeException; {:try_start_25 .. :try_end_3d} :catch_3e

    return-void

    :catch_3e
    move-exception p0

    const-string p1, "SystemUpdater"

    const-string v0, "Could not rename existing notification channel"

    invoke-static {p1, v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_46
    return-void
.end method

.method static updateIcon(Landroid/content/Context;Z)I
    .registers 5

    if-eqz p1, :cond_5

    const-string v0, "ic_system_ready"

    goto :goto_7

    :cond_5
    const-string v0, "ic_system_update"

    :goto_7
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v2, "drawable"

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, v0, v2, p0}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    if-eqz p0, :cond_18

    return p0

    :cond_18
    if-eqz p1, :cond_1e

    const p0, 0x1080082

    return p0

    :cond_1e
    const p0, 0x1080081

    return p0
.end method

.method private verified(Lcom/android/systemupdater/Ota$Transfer;Lcom/android/systemupdater/Ota$Meta;Ljava/lang/String;)V
    .registers 5

    iget-object v0, p0, Lcom/android/systemupdater/DownloadService;->active:Lcom/android/systemupdater/Ota$Transfer;

    if-eq v0, p1, :cond_5

    return-void

    :cond_5
    iget-object p1, p2, Lcom/android/systemupdater/Ota$Meta;->sha256:Ljava/lang/String;

    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_18

    sget-object p1, Lcom/android/systemupdater/Ota;->PART:Ljava/io/File;

    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    sget-object p1, Lcom/android/systemupdater/Ota$Reason;->DAMAGED:Lcom/android/systemupdater/Ota$Reason;

    invoke-direct {p0, p1}, Lcom/android/systemupdater/DownloadService;->finish(Lcom/android/systemupdater/Ota$Reason;)V

    return-void

    :cond_18
    const/4 p1, 0x1

    invoke-direct {p0, p2, p1}, Lcom/android/systemupdater/DownloadService;->publish(Lcom/android/systemupdater/Ota$Meta;Z)V

    return-void
.end method


# virtual methods
.method synthetic lambda$interrupted$0$com-android-systemupdater-DownloadService(Lcom/android/systemupdater/Ota$Transfer;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/systemupdater/DownloadService;->resumeUnmetered(Lcom/android/systemupdater/Ota$Transfer;)V

    return-void
.end method

.method synthetic lambda$onStartCommand$0$com-android-systemupdater-DownloadService(Lcom/android/systemupdater/Ota$Transfer;Z)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/systemupdater/DownloadService;->run(Lcom/android/systemupdater/Ota$Transfer;Z)V

    return-void
.end method

.method synthetic lambda$progress$0$com-android-systemupdater-DownloadService(Lcom/android/systemupdater/Ota$Transfer;Ljava/lang/String;JJ)V
    .registers 13

    .line 0
    iget-object v0, p0, Lcom/android/systemupdater/DownloadService;->active:Lcom/android/systemupdater/Ota$Transfer;

    if-eq v0, p1, :cond_5

    goto :goto_2a

    :cond_5
    sget-object p1, Lcom/android/systemupdater/DownloadService;->state:Lcom/android/systemupdater/DownloadService$State;

    iput-object p2, p1, Lcom/android/systemupdater/DownloadService$State;->phase:Ljava/lang/String;

    iput-wide p3, p1, Lcom/android/systemupdater/DownloadService$State;->done:J

    iput-wide p5, p1, Lcom/android/systemupdater/DownloadService$State;->total:J

    invoke-static {}, Lcom/android/systemupdater/DownloadService;->notifyUi()V

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    cmp-long p1, p3, p5

    if-eqz p1, :cond_2b

    iget-object p1, p0, Lcom/android/systemupdater/DownloadService;->lastProgressPhase:Ljava/lang/String;

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2b

    iget-wide v2, p0, Lcom/android/systemupdater/DownloadService;->lastProgressAt:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x1f4

    cmp-long p1, v2, v4

    if-gez p1, :cond_2b

    :goto_2a
    return-void

    :cond_2b
    iput-wide v0, p0, Lcom/android/systemupdater/DownloadService;->lastProgressAt:J

    iput-object p2, p0, Lcom/android/systemupdater/DownloadService;->lastProgressPhase:Ljava/lang/String;

    const-string p1, "verify"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    const/4 p2, 0x0

    if-eqz p1, :cond_41

    const-string p1, "ota_alert_verifying"

    new-array p2, p2, [Ljava/lang/Object;

    invoke-static {p0, p1, p2}, Lcom/android/systemupdater/DownloadService;->alert(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    goto :goto_49

    :cond_41
    const-string p1, "ota_alert_downloading"

    new-array p2, p2, [Ljava/lang/Object;

    invoke-static {p0, p1, p2}, Lcom/android/systemupdater/DownloadService;->alert(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    :goto_49
    move-object v0, p0

    move-object v5, p1

    move-wide v1, p3

    move-wide v3, p5

    invoke-direct/range {v0 .. v5}, Lcom/android/systemupdater/DownloadService;->progressNotification(JJLjava/lang/String;)Landroid/app/Notification;

    move-result-object p0

    const/4 p1, 0x1

    invoke-direct {v0, p1, p0}, Lcom/android/systemupdater/DownloadService;->postNotification(ILandroid/app/Notification;)Z

    return-void
.end method

.method synthetic lambda$resumeUnmetered$0$com-android-systemupdater-DownloadService(Lcom/android/systemupdater/Ota$Transfer;)V
    .registers 3

    .line 0
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/android/systemupdater/DownloadService;->run(Lcom/android/systemupdater/Ota$Transfer;Z)V

    return-void
.end method

.method synthetic lambda$run$0$com-android-systemupdater-DownloadService(Lcom/android/systemupdater/Ota$Transfer;Lcom/android/systemupdater/Ota$Meta;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/systemupdater/DownloadService;->offer(Lcom/android/systemupdater/Ota$Transfer;Lcom/android/systemupdater/Ota$Meta;)V

    return-void
.end method

.method synthetic lambda$run$2$com-android-systemupdater-DownloadService(Lcom/android/systemupdater/Ota$Transfer;JJ)V
    .registers 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 0
    invoke-virtual {p1}, Lcom/android/systemupdater/Ota$Transfer;->check()V

    const-string v2, "verify"

    move-object v0, p0

    move-object v1, p1

    move-wide v3, p2

    move-wide v5, p4

    invoke-direct/range {v0 .. v6}, Lcom/android/systemupdater/DownloadService;->progress(Lcom/android/systemupdater/Ota$Transfer;Ljava/lang/String;JJ)V

    return-void
.end method

.method synthetic lambda$run$3$com-android-systemupdater-DownloadService(Lcom/android/systemupdater/Ota$Transfer;Lcom/android/systemupdater/Ota$Meta;)V
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/android/systemupdater/DownloadService;->active:Lcom/android/systemupdater/Ota$Transfer;

    if-ne v0, p1, :cond_8

    const/4 p1, 0x0

    invoke-direct {p0, p2, p1}, Lcom/android/systemupdater/DownloadService;->publish(Lcom/android/systemupdater/Ota$Meta;Z)V

    :cond_8
    return-void
.end method

.method synthetic lambda$run$4$com-android-systemupdater-DownloadService(Lcom/android/systemupdater/Ota$Transfer;JJ)V
    .registers 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 0
    invoke-virtual {p1}, Lcom/android/systemupdater/Ota$Transfer;->check()V

    cmp-long v0, p2, p4

    if-eqz v0, :cond_14

    const-wide/32 v0, 0x1000000

    rem-long v0, p2, v0

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-nez v0, :cond_13

    goto :goto_14

    :cond_13
    return-void

    :cond_14
    :goto_14
    const-string v3, "verify"

    move-object v1, p0

    move-object v2, p1

    move-wide v4, p2

    move-wide v6, p4

    invoke-direct/range {v1 .. v7}, Lcom/android/systemupdater/DownloadService;->progress(Lcom/android/systemupdater/Ota$Transfer;Ljava/lang/String;JJ)V

    return-void
.end method

.method synthetic lambda$run$5$com-android-systemupdater-DownloadService(Lcom/android/systemupdater/Ota$Transfer;Lcom/android/systemupdater/Ota$Meta;Ljava/lang/String;)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/systemupdater/DownloadService;->verified(Lcom/android/systemupdater/Ota$Transfer;Lcom/android/systemupdater/Ota$Meta;Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$run$6$com-android-systemupdater-DownloadService(Lcom/android/systemupdater/Ota$Transfer;Ljava/lang/Exception;Z)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/systemupdater/DownloadService;->interrupted(Lcom/android/systemupdater/Ota$Transfer;Ljava/lang/Exception;Z)V

    return-void
.end method

.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .registers 2

    const/4 p0, 0x0

    return-object p0
.end method

.method public onDestroy()V
    .registers 2

    iget-object v0, p0, Lcom/android/systemupdater/DownloadService;->active:Lcom/android/systemupdater/Ota$Transfer;

    if-eqz v0, :cond_8

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/android/systemupdater/DownloadService;->pause(Lcom/android/systemupdater/Ota$Reason;)V

    :cond_8
    invoke-super {p0}, Landroid/app/Service;->onDestroy()V

    return-void
.end method

.method public onStartCommand(Landroid/content/Intent;II)I
    .registers 15

    iput p3, p0, Lcom/android/systemupdater/DownloadService;->latestStartId:I

    invoke-static {}, Lcom/android/systemupdater/Ota;->systemUser()Z

    move-result v0

    const/4 v1, 0x2

    const-string v2, "ota_alert_preparing"

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-nez v0, :cond_29

    invoke-static {p0}, Lcom/android/systemupdater/DownloadService;->ensureChannel(Landroid/content/Context;)V

    new-array p1, v3, [Ljava/lang/Object;

    invoke-static {p0, v2, p1}, Lcom/android/systemupdater/DownloadService;->alert(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v10

    const-wide/16 v6, 0x0

    const-wide/16 v8, 0x0

    move-object v5, p0

    invoke-direct/range {v5 .. v10}, Lcom/android/systemupdater/DownloadService;->progressNotification(JJLjava/lang/String;)Landroid/app/Notification;

    move-result-object p0

    invoke-virtual {v5, v4, p0, v4}, Lcom/android/systemupdater/DownloadService;->startForeground(ILandroid/app/Notification;I)V

    invoke-virtual {v5, v4}, Lcom/android/systemupdater/DownloadService;->stopForeground(I)V

    invoke-virtual {v5, p3}, Lcom/android/systemupdater/DownloadService;->stopSelf(I)V

    return v1

    :cond_29
    move-object v5, p0

    const/4 p0, 0x0

    if-eqz p1, :cond_3d

    const-string p3, "cancel"

    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_3d

    invoke-direct {v5, p0}, Lcom/android/systemupdater/DownloadService;->pause(Lcom/android/systemupdater/Ota$Reason;)V

    return v1

    :cond_3d
    iget-object p3, v5, Lcom/android/systemupdater/DownloadService;->active:Lcom/android/systemupdater/Ota$Transfer;

    if-nez p3, :cond_c2

    invoke-static {v5}, Lcom/android/systemupdater/DownloadService;->ensureChannel(Landroid/content/Context;)V

    new-array p3, v3, [Ljava/lang/Object;

    invoke-static {v5, v2, p3}, Lcom/android/systemupdater/DownloadService;->alert(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v10

    const-wide/16 v6, 0x0

    const-wide/16 v8, 0x0

    invoke-direct/range {v5 .. v10}, Lcom/android/systemupdater/DownloadService;->progressNotification(JJLjava/lang/String;)Landroid/app/Notification;

    move-result-object p3

    invoke-virtual {v5, v4, p3, v4}, Lcom/android/systemupdater/DownloadService;->startForeground(ILandroid/app/Notification;I)V

    :try_start_55
    const-class p3, Landroid/app/NotificationManager;

    invoke-virtual {v5, p3}, Lcom/android/systemupdater/DownloadService;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Landroid/app/NotificationManager;

    const/4 v0, 0x4

    invoke-virtual {p3, v0}, Landroid/app/NotificationManager;->cancel(I)V
    :try_end_61
    .catch Ljava/lang/SecurityException; {:try_start_55 .. :try_end_61} :catch_61

    :catch_61
    iput-boolean v3, v5, Lcom/android/systemupdater/DownloadService;->retried:Z

    new-instance p3, Lcom/android/systemupdater/Ota$Transfer;

    if-nez p1, :cond_69

    move-object v0, p0

    goto :goto_6f

    :cond_69
    const-string v0, "accepted"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_6f
    invoke-direct {p3, v0}, Lcom/android/systemupdater/Ota$Transfer;-><init>(Ljava/lang/String;)V

    invoke-static {v5}, Lcom/android/systemupdater/Ota;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "notified"

    const-string v2, ""

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v5, Lcom/android/systemupdater/DownloadService;->notifiedVersionAtStart:Ljava/lang/String;

    invoke-static {v5}, Lcom/android/systemupdater/Ota;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "notified_sha"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p3, Lcom/android/systemupdater/Ota$Transfer;->notifiedBaseline:Ljava/lang/String;

    iput-object p3, v5, Lcom/android/systemupdater/DownloadService;->active:Lcom/android/systemupdater/Ota$Transfer;

    iput-object p0, v5, Lcom/android/systemupdater/DownloadService;->lastProgressPhase:Ljava/lang/String;

    sput-object p3, Lcom/android/systemupdater/DownloadService;->inFlight:Lcom/android/systemupdater/Ota$Transfer;

    sget-object v0, Lcom/android/systemupdater/DownloadService;->state:Lcom/android/systemupdater/DownloadService$State;

    const-string v1, "download"

    iput-object v1, v0, Lcom/android/systemupdater/DownloadService$State;->phase:Ljava/lang/String;

    const-wide/16 v1, 0x0

    iput-wide v1, v0, Lcom/android/systemupdater/DownloadService$State;->total:J

    iput-wide v1, v0, Lcom/android/systemupdater/DownloadService$State;->done:J

    iput-object p0, v0, Lcom/android/systemupdater/DownloadService$State;->error:Lcom/android/systemupdater/Ota$Reason;

    iput-boolean v4, v0, Lcom/android/systemupdater/DownloadService$State;->running:Z

    invoke-static {}, Lcom/android/systemupdater/DownloadService;->notifyUi()V

    and-int/lit8 p0, p2, 0x1

    if-eqz p0, :cond_ad

    invoke-direct {v5, p3}, Lcom/android/systemupdater/DownloadService;->resumeUnmetered(Lcom/android/systemupdater/Ota$Transfer;)V

    goto :goto_c2

    :cond_ad
    if-eqz p1, :cond_b8

    const-string p0, "allowMetered"

    invoke-virtual {p1, p0, v3}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result p0

    if-eqz p0, :cond_b8

    move v3, v4

    :cond_b8
    sget-object p0, Lcom/android/systemupdater/DownloadService;->downloads:Ljava/util/concurrent/ExecutorService;

    new-instance p1, Lcom/android/systemupdater/DownloadService$$ExternalSyntheticLambda9;

    invoke-direct {p1, v5, p3, v3}, Lcom/android/systemupdater/DownloadService$$ExternalSyntheticLambda9;-><init>(Lcom/android/systemupdater/DownloadService;Lcom/android/systemupdater/Ota$Transfer;Z)V

    invoke-interface {p0, p1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    :cond_c2
    :goto_c2
    const/4 p0, 0x3

    return p0
.end method

.method public onTimeout(II)V
    .registers 3

    sget-object p1, Lcom/android/systemupdater/Ota$Reason;->TIME_LIMIT:Lcom/android/systemupdater/Ota$Reason;

    invoke-direct {p0, p1}, Lcom/android/systemupdater/DownloadService;->pause(Lcom/android/systemupdater/Ota$Reason;)V

    return-void
.end method
