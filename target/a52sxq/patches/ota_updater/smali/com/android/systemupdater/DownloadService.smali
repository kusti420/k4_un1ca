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

.field private static final SYNC_EVERY:J = 0x4000000L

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
    .registers 28
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    move-object/from16 v1, p0

    move-object/from16 v8, p1

    move-object/from16 v2, p2

    const-string v0, "bytes "

    const-string v3, "Server answered "

    sget-object v4, Lcom/android/systemupdater/Ota;->REPLAY:Ljava/io/File;

    invoke-virtual {v4}, Ljava/io/File;->exists()Z

    move-result v4

    if-eqz v4, :cond_25

    sget-object v4, Lcom/android/systemupdater/Ota;->REPLAY:Ljava/io/File;

    invoke-virtual {v4}, Ljava/io/File;->delete()Z

    move-result v4

    if-eqz v4, :cond_1b

    goto :goto_25

    :cond_1b
    new-instance v0, Lcom/android/systemupdater/Ota$Failure;

    const-string v1, "Could not clear interrupted update."

    sget-object v2, Lcom/android/systemupdater/Ota$Reason;->OTHER:Lcom/android/systemupdater/Ota$Reason;

    invoke-direct {v0, v1, v2}, Lcom/android/systemupdater/Ota$Failure;-><init>(Ljava/lang/String;Lcom/android/systemupdater/Ota$Reason;)V

    throw v0

    :cond_25
    :goto_25
    invoke-static/range {p0 .. p1}, Lcom/android/systemupdater/Ota;->reusableBytes(Landroid/content/Context;Lcom/android/systemupdater/Ota$Meta;)J

    move-result-wide v4

    invoke-static {v1, v8, v4, v5}, Lcom/android/systemupdater/Ota;->beginPart(Landroid/content/Context;Lcom/android/systemupdater/Ota$Meta;J)V

    iget-wide v6, v8, Lcom/android/systemupdater/Ota$Meta;->size:J

    cmp-long v6, v4, v6

    if-nez v6, :cond_3a

    invoke-direct {v1, v8, v2, v4, v5}, Lcom/android/systemupdater/DownloadService;->openPartial(Lcom/android/systemupdater/Ota$Meta;Lcom/android/systemupdater/Ota$Transfer;J)Ljava/io/RandomAccessFile;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/RandomAccessFile;->close()V

    return-void

    :cond_3a
    const/4 v6, 0x0

    if-nez p3, :cond_66

    const-class v7, Landroid/net/ConnectivityManager;

    invoke-virtual {v1, v7}, Lcom/android/systemupdater/DownloadService;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/net/ConnectivityManager;

    invoke-virtual {v7}, Landroid/net/ConnectivityManager;->getActiveNetwork()Landroid/net/Network;

    move-result-object v9

    if-nez v9, :cond_4c

    goto :goto_50

    :cond_4c
    invoke-virtual {v7, v9}, Landroid/net/ConnectivityManager;->getNetworkCapabilities(Landroid/net/Network;)Landroid/net/NetworkCapabilities;

    move-result-object v6

    :goto_50
    if-eqz v6, :cond_5c

    const/16 v7, 0xb

    invoke-virtual {v6, v7}, Landroid/net/NetworkCapabilities;->hasCapability(I)Z

    move-result v6

    if-eqz v6, :cond_5c

    move-object v6, v9

    goto :goto_66

    :cond_5c
    new-instance v0, Lcom/android/systemupdater/Ota$Failure;

    const-string v1, "Metered or unknown network."

    sget-object v2, Lcom/android/systemupdater/Ota$Reason;->METERED:Lcom/android/systemupdater/Ota$Reason;

    invoke-direct {v0, v1, v2}, Lcom/android/systemupdater/Ota$Failure;-><init>(Ljava/lang/String;Lcom/android/systemupdater/Ota$Reason;)V

    throw v0

    :cond_66
    :goto_66
    sget-object v7, Lcom/android/systemupdater/Ota;->DIR:Ljava/io/File;

    invoke-virtual {v7}, Ljava/io/File;->getUsableSpace()J

    move-result-wide v9

    invoke-static {v8, v4, v5}, Lcom/android/systemupdater/DownloadService;->neededBytes(Lcom/android/systemupdater/Ota$Meta;J)J

    move-result-wide v11

    cmp-long v7, v9, v11

    if-gez v7, :cond_9c

    sget-object v7, Lcom/android/systemupdater/Ota;->ZIP:Ljava/io/File;

    invoke-virtual {v7}, Ljava/io/File;->isFile()Z

    move-result v7

    if-eqz v7, :cond_9c

    sget-object v7, Lcom/android/systemupdater/Ota;->ZIP:Ljava/io/File;

    invoke-virtual {v7}, Ljava/io/File;->length()J

    move-result-wide v13

    sub-long v15, v11, v9

    cmp-long v7, v13, v15

    if-ltz v7, :cond_9c

    const-class v7, Lcom/android/systemupdater/Ota;

    monitor-enter v7

    :try_start_8b
    invoke-virtual {v2}, Lcom/android/systemupdater/Ota$Transfer;->check()V

    invoke-static/range {p0 .. p1}, Lcom/android/systemupdater/Ota;->reclaimPrevious(Landroid/content/Context;Lcom/android/systemupdater/Ota$Meta;)V

    sget-object v9, Lcom/android/systemupdater/Ota;->DIR:Ljava/io/File;

    invoke-virtual {v9}, Ljava/io/File;->getUsableSpace()J

    move-result-wide v9

    monitor-exit v7

    goto :goto_9c

    :catchall_99
    move-exception v0

    monitor-exit v7
    :try_end_9b
    .catchall {:try_start_8b .. :try_end_9b} :catchall_99

    throw v0

    :cond_9c
    :goto_9c
    cmp-long v7, v9, v11

    if-ltz v7, :cond_2fa

    invoke-virtual {v8}, Lcom/android/systemupdater/Ota$Meta;->url()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v2, v7, v6}, Lcom/android/systemupdater/Ota$Transfer;->open(Ljava/lang/String;Landroid/net/Network;)Ljava/net/HttpURLConnection;

    move-result-object v9

    const/16 v6, 0x4e20

    invoke-virtual {v9, v6}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    const v6, 0xea60

    invoke-virtual {v9, v6}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    const-wide/16 v6, 0x0

    cmp-long v10, v4, v6

    if-lez v10, :cond_d1

    const-string v11, "Range"

    new-instance v12, Ljava/lang/StringBuilder;

    const-string v13, "bytes="

    invoke-direct {v12, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v12, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v13, "-"

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v9, v11, v12}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    :cond_d1
    :try_start_d1
    invoke-virtual {v9}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v11

    invoke-virtual {v2}, Lcom/android/systemupdater/Ota$Transfer;->check()V

    const/16 v12, 0x1f4

    if-lt v11, v12, :cond_e7

    const/16 v12, 0x258

    if-lt v11, v12, :cond_e1

    goto :goto_e7

    :cond_e1
    new-instance v0, Lcom/android/systemupdater/Ota$ServerFailure;

    invoke-direct {v0, v11}, Lcom/android/systemupdater/Ota$ServerFailure;-><init>(I)V

    throw v0

    :cond_e7
    :goto_e7
    const/16 v12, 0x194

    if-eq v11, v12, :cond_2c1

    const/16 v12, 0xc8

    const/16 v13, 0xce

    if-eq v11, v12, :cond_f7

    if-ne v11, v13, :cond_f4

    goto :goto_f7

    :cond_f4
    move-wide/from16 v16, v6

    goto :goto_118

    :cond_f7
    :goto_f7
    invoke-virtual {v9}, Ljava/net/HttpURLConnection;->getContentLengthLong()J

    move-result-wide v14

    move-wide/from16 v16, v6

    if-ne v11, v13, :cond_103

    iget-wide v6, v8, Lcom/android/systemupdater/Ota$Meta;->size:J

    sub-long/2addr v6, v4

    goto :goto_105

    :cond_103
    iget-wide v6, v8, Lcom/android/systemupdater/Ota$Meta;->size:J

    :goto_105
    cmp-long v18, v14, v16

    if-ltz v18, :cond_118

    cmp-long v6, v14, v6

    if-ltz v6, :cond_10e

    goto :goto_118

    :cond_10e
    new-instance v0, Lcom/android/systemupdater/Ota$Failure;

    const-string v3, "Incomplete server response."

    sget-object v4, Lcom/android/systemupdater/Ota$Reason;->NETWORK:Lcom/android/systemupdater/Ota$Reason;

    invoke-direct {v0, v3, v4}, Lcom/android/systemupdater/Ota$Failure;-><init>(Ljava/lang/String;Lcom/android/systemupdater/Ota$Reason;)V

    throw v0

    :cond_118
    :goto_118
    if-ne v11, v12, :cond_11e

    if-lez v10, :cond_11e

    const/4 v6, 0x1

    goto :goto_11f

    :cond_11e
    const/4 v6, 0x0

    :goto_11f
    if-eqz v6, :cond_124

    move-wide/from16 v14, v16

    goto :goto_143

    :cond_124
    if-eq v11, v12, :cond_142

    if-ne v11, v13, :cond_129

    goto :goto_142

    :cond_129
    new-instance v0, Lcom/android/systemupdater/Ota$Failure;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, "."

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    sget-object v4, Lcom/android/systemupdater/Ota$Reason;->NETWORK:Lcom/android/systemupdater/Ota$Reason;

    invoke-direct {v0, v3, v4}, Lcom/android/systemupdater/Ota$Failure;-><init>(Ljava/lang/String;Lcom/android/systemupdater/Ota$Reason;)V

    throw v0

    :cond_142
    :goto_142
    move-wide v14, v4

    :goto_143
    if-ne v11, v13, :cond_189

    const-string v3, "Content-Range"

    invoke-virtual {v9, v3}, Ljava/net/HttpURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iget-wide v10, v8, Lcom/android/systemupdater/Ota$Meta;->size:J

    const-wide/16 v12, 0x1

    sub-long/2addr v10, v12

    iget-wide v12, v8, Lcom/android/systemupdater/Ota$Meta;->size:J

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v14, v15}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, "-"

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v10, v11}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, "/"

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v12, v13}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    cmp-long v7, v14, v16

    if-eqz v7, :cond_17f

    if-eqz v3, :cond_17f

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_17f

    goto :goto_189

    :cond_17f
    new-instance v0, Lcom/android/systemupdater/Ota$Failure;

    const-string v3, "Unexpected download range."

    sget-object v4, Lcom/android/systemupdater/Ota$Reason;->NETWORK:Lcom/android/systemupdater/Ota$Reason;

    invoke-direct {v0, v3, v4}, Lcom/android/systemupdater/Ota$Failure;-><init>(Ljava/lang/String;Lcom/android/systemupdater/Ota$Reason;)V

    throw v0

    :cond_189
    :goto_189
    invoke-virtual {v2}, Lcom/android/systemupdater/Ota$Transfer;->check()V

    invoke-virtual {v9}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v10
    :try_end_190
    .catch Ljava/io/IOException; {:try_start_d1 .. :try_end_190} :catch_2cd
    .catchall {:try_start_d1 .. :try_end_190} :catchall_2cb

    :try_start_190
    invoke-direct {v1, v8, v2, v4, v5}, Lcom/android/systemupdater/DownloadService;->openPartial(Lcom/android/systemupdater/Ota$Meta;Lcom/android/systemupdater/Ota$Transfer;J)Ljava/io/RandomAccessFile;

    move-result-object v11
    :try_end_194
    .catchall {:try_start_190 .. :try_end_194} :catchall_2b4

    const/high16 v0, 0x10000

    :try_start_196
    new-array v3, v0, [B
    :try_end_198
    .catchall {:try_start_196 .. :try_end_198} :catchall_2a7

    if-eqz v6, :cond_1ff

    :try_start_19a
    new-array v4, v0, [B

    invoke-virtual {v11}, Ljava/io/RandomAccessFile;->length()J

    move-result-wide v5

    :goto_1a0
    cmp-long v7, v14, v5

    if-gez v7, :cond_1f8

    invoke-virtual {v2}, Lcom/android/systemupdater/Ota$Transfer;->check()V
    :try_end_1a7
    .catchall {:try_start_19a .. :try_end_1a7} :catchall_1fb

    int-to-long v12, v0

    sub-long v0, v5, v14

    :try_start_1aa
    invoke-static {v12, v13, v0, v1}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    long-to-int v0, v0

    const/4 v1, 0x0

    invoke-virtual {v10, v3, v1, v0}, Ljava/io/InputStream;->read([BII)I

    move-result v0

    if-lez v0, :cond_1e9

    invoke-virtual {v2}, Lcom/android/systemupdater/Ota$Transfer;->check()V

    invoke-virtual {v11, v4, v1, v0}, Ljava/io/RandomAccessFile;->readFully([BII)V

    const/16 v19, 0x0

    const/16 v22, 0x0

    move/from16 v23, v0

    move/from16 v20, v0

    move-object/from16 v21, v3

    move-object/from16 v18, v4

    invoke-static/range {v18 .. v23}, Ljava/util/Arrays;->equals([BII[BII)Z

    move-result v0
    :try_end_1cc
    .catchall {:try_start_1aa .. :try_end_1cc} :catchall_1f3

    move/from16 v1, v20

    move-object/from16 v12, v21

    if-nez v0, :cond_1de

    move-object/from16 v3, p0

    :try_start_1d4
    invoke-static {v3, v8, v14, v15}, Lcom/android/systemupdater/Ota;->partDamaged(Landroid/content/Context;Lcom/android/systemupdater/Ota$Meta;J)V

    invoke-virtual {v11, v14, v15}, Ljava/io/RandomAccessFile;->setLength(J)V

    invoke-virtual {v11, v14, v15}, Ljava/io/RandomAccessFile;->seek(J)V

    goto :goto_205

    :cond_1de
    move-object/from16 v3, p0

    int-to-long v0, v1

    add-long/2addr v14, v0

    move-object v1, v3

    move-object v3, v12

    move-object/from16 v4, v18

    const/high16 v0, 0x10000

    goto :goto_1a0

    :cond_1e9
    move-object/from16 v3, p0

    new-instance v0, Ljava/io/EOFException;

    const-string v1, "Connection lost."

    invoke-direct {v0, v1}, Ljava/io/EOFException;-><init>(Ljava/lang/String;)V

    throw v0

    :catchall_1f3
    move-exception v0

    move-object/from16 v3, p0

    goto/16 :goto_2a5

    :cond_1f8
    move-object v12, v3

    move-object v3, v1

    goto :goto_204

    :catchall_1fb
    move-exception v0

    move-object v3, v1

    goto/16 :goto_2a8

    :cond_1ff
    move-object v12, v3

    move-object v3, v1

    invoke-virtual {v11, v14, v15}, Ljava/io/RandomAccessFile;->seek(J)V
    :try_end_204
    .catchall {:try_start_1d4 .. :try_end_204} :catchall_2a4

    :goto_204
    const/4 v1, 0x0

    :goto_205
    if-lez v1, :cond_219

    const/4 v0, 0x0

    :try_start_208
    invoke-virtual {v11, v12, v0, v1}, Ljava/io/RandomAccessFile;->write([BII)V
    :try_end_20b
    .catch Ljava/lang/Exception; {:try_start_208 .. :try_end_20b} :catch_213
    .catchall {:try_start_208 .. :try_end_20b} :catchall_2a4

    int-to-long v0, v1

    add-long/2addr v0, v14

    move-wide/from16 v6, v16

    move-wide/from16 v16, v14

    move-wide v14, v0

    goto :goto_21d

    :catch_213
    move-exception v0

    move-object v1, v3

    move-wide/from16 v16, v14

    goto/16 :goto_296

    :cond_219
    move-wide/from16 v6, v16

    move-wide/from16 v16, v14

    :goto_21d
    :try_start_21d
    iget-wide v0, v8, Lcom/android/systemupdater/Ota$Meta;->size:J

    cmp-long v0, v14, v0

    if-gez v0, :cond_27d

    invoke-virtual {v2}, Lcom/android/systemupdater/Ota$Transfer;->check()V

    const/high16 v0, 0x10000

    int-to-long v4, v0

    iget-wide v0, v8, Lcom/android/systemupdater/Ota$Meta;->size:J

    sub-long/2addr v0, v14

    invoke-static {v4, v5, v0, v1}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    long-to-int v0, v0

    const/4 v13, 0x0

    invoke-virtual {v10, v12, v13, v0}, Ljava/io/InputStream;->read([BII)I

    move-result v0

    if-lez v0, :cond_274

    invoke-virtual {v2}, Lcom/android/systemupdater/Ota$Transfer;->check()V

    invoke-virtual {v11, v12, v13, v0}, Ljava/io/RandomAccessFile;->write([BII)V
    :try_end_23e
    .catch Ljava/lang/Exception; {:try_start_21d .. :try_end_23e} :catch_294
    .catchall {:try_start_21d .. :try_end_23e} :catchall_2a4

    int-to-long v0, v0

    add-long v4, v14, v0

    sub-long v0, v4, v6

    const-wide/32 v14, 0x400000

    cmp-long v0, v0, v14

    if-lez v0, :cond_25f

    :try_start_24a
    const-string v3, "download"

    iget-wide v6, v8, Lcom/android/systemupdater/Ota$Meta;->size:J
    :try_end_24e
    .catch Ljava/lang/Exception; {:try_start_24a .. :try_end_24e} :catch_259
    .catchall {:try_start_24a .. :try_end_24e} :catchall_255

    move-object/from16 v1, p0

    :try_start_250
    invoke-direct/range {v1 .. v7}, Lcom/android/systemupdater/DownloadService;->progress(Lcom/android/systemupdater/Ota$Transfer;Ljava/lang/String;JJ)V

    move-wide v6, v4

    goto :goto_260

    :catchall_255
    move-exception v0

    move-object/from16 v1, p0

    goto :goto_2a8

    :catch_259
    move-exception v0

    move-object/from16 v1, p0

    :goto_25c
    move-object v3, v0

    move-wide v14, v4

    goto :goto_297

    :cond_25f
    move-object v1, v3

    :goto_260
    sub-long v14, v4, v16

    const-wide/32 v18, 0x4000000

    cmp-long v0, v14, v18

    if-ltz v0, :cond_271

    invoke-direct {v1, v11, v8, v4, v5}, Lcom/android/systemupdater/DownloadService;->synced(Ljava/io/RandomAccessFile;Lcom/android/systemupdater/Ota$Meta;J)V
    :try_end_26c
    .catch Ljava/lang/Exception; {:try_start_250 .. :try_end_26c} :catch_26f
    .catchall {:try_start_250 .. :try_end_26c} :catchall_2a7

    move-wide/from16 v16, v4

    goto :goto_271

    :catch_26f
    move-exception v0

    goto :goto_25c

    :cond_271
    :goto_271
    move-object v3, v1

    move-wide v14, v4

    goto :goto_21d

    :cond_274
    move-object v1, v3

    :try_start_275
    new-instance v0, Ljava/io/EOFException;

    const-string v3, "Connection lost."

    invoke-direct {v0, v3}, Ljava/io/EOFException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_27d
    move-object v1, v3

    invoke-virtual {v2}, Lcom/android/systemupdater/Ota$Transfer;->check()V

    invoke-direct {v1, v11, v8, v14, v15}, Lcom/android/systemupdater/DownloadService;->synced(Ljava/io/RandomAccessFile;Lcom/android/systemupdater/Ota$Meta;J)V
    :try_end_284
    .catch Ljava/lang/Exception; {:try_start_275 .. :try_end_284} :catch_292
    .catchall {:try_start_275 .. :try_end_284} :catchall_2a7

    if-eqz v11, :cond_289

    :try_start_286
    invoke-virtual {v11}, Ljava/io/RandomAccessFile;->close()V
    :try_end_289
    .catchall {:try_start_286 .. :try_end_289} :catchall_2b4

    :cond_289
    if-eqz v10, :cond_28e

    :try_start_28b
    invoke-virtual {v10}, Ljava/io/InputStream;->close()V
    :try_end_28e
    .catch Ljava/io/IOException; {:try_start_28b .. :try_end_28e} :catch_2cd
    .catchall {:try_start_28b .. :try_end_28e} :catchall_2cb

    :cond_28e
    invoke-virtual {v2, v9}, Lcom/android/systemupdater/Ota$Transfer;->close(Ljava/net/HttpURLConnection;)V

    return-void

    :catch_292
    move-exception v0

    goto :goto_296

    :catch_294
    move-exception v0

    move-object v1, v3

    :goto_296
    move-object v3, v0

    :goto_297
    cmp-long v0, v14, v16

    if-lez v0, :cond_2a3

    :try_start_29b
    invoke-direct {v1, v11, v8, v14, v15}, Lcom/android/systemupdater/DownloadService;->synced(Ljava/io/RandomAccessFile;Lcom/android/systemupdater/Ota$Meta;J)V
    :try_end_29e
    .catch Ljava/io/IOException; {:try_start_29b .. :try_end_29e} :catch_29f
    .catchall {:try_start_29b .. :try_end_29e} :catchall_2a7

    goto :goto_2a3

    :catch_29f
    move-exception v0

    :try_start_2a0
    invoke-virtual {v3, v0}, Ljava/lang/Exception;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_2a3
    :goto_2a3
    throw v3
    :try_end_2a4
    .catchall {:try_start_2a0 .. :try_end_2a4} :catchall_2a7

    :catchall_2a4
    move-exception v0

    :goto_2a5
    move-object v1, v3

    goto :goto_2a8

    :catchall_2a7
    move-exception v0

    :goto_2a8
    move-object v3, v0

    if-eqz v11, :cond_2b3

    :try_start_2ab
    invoke-virtual {v11}, Ljava/io/RandomAccessFile;->close()V
    :try_end_2ae
    .catchall {:try_start_2ab .. :try_end_2ae} :catchall_2af

    goto :goto_2b3

    :catchall_2af
    move-exception v0

    :try_start_2b0
    invoke-virtual {v3, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_2b3
    :goto_2b3
    throw v3
    :try_end_2b4
    .catchall {:try_start_2b0 .. :try_end_2b4} :catchall_2b4

    :catchall_2b4
    move-exception v0

    move-object v3, v0

    if-eqz v10, :cond_2c0

    :try_start_2b8
    invoke-virtual {v10}, Ljava/io/InputStream;->close()V
    :try_end_2bb
    .catchall {:try_start_2b8 .. :try_end_2bb} :catchall_2bc

    goto :goto_2c0

    :catchall_2bc
    move-exception v0

    :try_start_2bd
    invoke-virtual {v3, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_2c0
    :goto_2c0
    throw v3

    :cond_2c1
    new-instance v0, Lcom/android/systemupdater/Ota$Failure;

    const-string v3, "The build was replaced on the server. Check again."

    sget-object v4, Lcom/android/systemupdater/Ota$Reason;->REPLACED:Lcom/android/systemupdater/Ota$Reason;

    invoke-direct {v0, v3, v4}, Lcom/android/systemupdater/Ota$Failure;-><init>(Ljava/lang/String;Lcom/android/systemupdater/Ota$Reason;)V

    throw v0
    :try_end_2cb
    .catch Ljava/io/IOException; {:try_start_2bd .. :try_end_2cb} :catch_2cd
    .catchall {:try_start_2bd .. :try_end_2cb} :catchall_2cb

    :catchall_2cb
    move-exception v0

    goto :goto_2f6

    :catch_2cd
    move-exception v0

    :try_start_2ce
    invoke-static {v0}, Lcom/android/systemupdater/DownloadService;->storageFull(Ljava/lang/Throwable;)Z

    move-result v3

    if-nez v3, :cond_2d5

    throw v0

    :cond_2d5
    new-instance v3, Lcom/android/systemupdater/Ota$Failure;

    const-string v4, "Storage full."

    invoke-static/range {p0 .. p1}, Lcom/android/systemupdater/Ota;->reusableBytes(Landroid/content/Context;Lcom/android/systemupdater/Ota$Meta;)J

    move-result-wide v5

    invoke-static {v8, v5, v6}, Lcom/android/systemupdater/DownloadService;->neededBytes(Lcom/android/systemupdater/Ota$Meta;J)J

    move-result-wide v5

    sget-object v1, Lcom/android/systemupdater/Ota;->DIR:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->getUsableSpace()J

    move-result-wide v7

    invoke-static {v5, v6, v7, v8}, Lcom/android/systemupdater/DownloadService;->shortfallMiB(JJ)J

    move-result-wide v5

    invoke-static {v5, v6}, Lcom/android/systemupdater/Ota$Reason;->full(J)Lcom/android/systemupdater/Ota$Reason;

    move-result-object v1

    invoke-direct {v3, v4, v1}, Lcom/android/systemupdater/Ota$Failure;-><init>(Ljava/lang/String;Lcom/android/systemupdater/Ota$Reason;)V

    invoke-virtual {v3, v0}, Lcom/android/systemupdater/Ota$Failure;->initCause(Ljava/lang/Throwable;)Ljava/lang/Throwable;

    throw v3
    :try_end_2f6
    .catchall {:try_start_2ce .. :try_end_2f6} :catchall_2cb

    :goto_2f6
    invoke-virtual {v2, v9}, Lcom/android/systemupdater/Ota$Transfer;->close(Ljava/net/HttpURLConnection;)V

    throw v0

    :cond_2fa
    new-instance v0, Lcom/android/systemupdater/Ota$Failure;

    const-string v1, "Not enough space."

    invoke-static {v11, v12, v9, v10}, Lcom/android/systemupdater/DownloadService;->shortfallMiB(JJ)J

    move-result-wide v2

    invoke-static {v11, v12}, Lcom/android/systemupdater/DownloadService;->ceilMiB(J)J

    move-result-wide v4

    const/16 v6, 0x14

    shr-long v6, v9, v6

    invoke-static/range {v2 .. v7}, Lcom/android/systemupdater/Ota$Reason;->space(JJJ)Lcom/android/systemupdater/Ota$Reason;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lcom/android/systemupdater/Ota$Failure;-><init>(Ljava/lang/String;Lcom/android/systemupdater/Ota$Reason;)V

    throw v0
.end method

.method static dropOutdatedPart(Landroid/content/Context;)V
    .registers 3

    sget-object v0, Lcom/android/systemupdater/DownloadService;->inFlight:Lcom/android/systemupdater/Ota$Transfer;

    if-nez v0, :cond_e

    sget-object v0, Lcom/android/systemupdater/DownloadService;->downloads:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/android/systemupdater/DownloadService$$ExternalSyntheticLambda10;

    invoke-direct {v1, p0}, Lcom/android/systemupdater/DownloadService$$ExternalSyntheticLambda10;-><init>(Landroid/content/Context;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    :cond_e
    return-void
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

    invoke-static {p0}, Lcom/android/systemupdater/DownloadService;->dropOutdatedPart(Landroid/content/Context;)V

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

.method static synthetic lambda$dropOutdatedPart$0(Landroid/content/Context;)V
    .registers 1

    invoke-static {p0}, Lcom/android/systemupdater/Ota;->dropOutdatedPart(Landroid/content/Context;)V

    return-void
.end method

.method static synthetic lambda$static$0(Ljava/lang/Runnable;)Ljava/lang/Thread;
    .registers 3

    new-instance v0, Ljava/lang/Thread;

    const-string v1, "ota-download"

    invoke-direct {v0, p0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    return-object v0
.end method

.method private static neededBytes(Lcom/android/systemupdater/Ota$Meta;J)J
    .registers 5

    iget-wide v0, p0, Lcom/android/systemupdater/Ota$Meta;->size:J

    sub-long/2addr v0, p1

    const-wide/32 p0, 0x20000000

    add-long/2addr v0, p0

    return-wide v0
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

.method private openPartial(Lcom/android/systemupdater/Ota$Meta;Lcom/android/systemupdater/Ota$Transfer;J)Ljava/io/RandomAccessFile;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    invoke-virtual {p2}, Lcom/android/systemupdater/Ota$Transfer;->check()V

    new-instance p2, Ljava/io/RandomAccessFile;

    sget-object v0, Lcom/android/systemupdater/Ota;->PART:Ljava/io/File;

    const-string v1, "rw"

    invoke-direct {p2, v0, v1}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V

    :try_start_c
    invoke-virtual {p2}, Ljava/io/RandomAccessFile;->length()J

    move-result-wide v0

    cmp-long v0, v0, p3

    if-lez v0, :cond_17

    invoke-virtual {p2, p3, p4}, Ljava/io/RandomAccessFile;->setLength(J)V

    :cond_17
    invoke-direct {p0, p2, p1, p3, p4}, Lcom/android/systemupdater/DownloadService;->synced(Ljava/io/RandomAccessFile;Lcom/android/systemupdater/Ota$Meta;J)V
    :try_end_1a
    .catch Ljava/io/IOException; {:try_start_c .. :try_end_1a} :catch_1b

    return-object p2

    :catch_1b
    move-exception p0

    invoke-virtual {p2}, Ljava/io/RandomAccessFile;->close()V

    throw p0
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

.method private publish(Lcom/android/systemupdater/Ota$Meta;Ljava/lang/String;Z)V
    .registers 9

    invoke-static {p0, p1, p2, p3}, Lcom/android/systemupdater/Ota;->publish(Landroid/content/Context;Lcom/android/systemupdater/Ota$Meta;Ljava/lang/String;Z)Lcom/android/systemupdater/Ota$Reason;

    move-result-object p2

    if-eqz p2, :cond_a

    invoke-direct {p0, p2}, Lcom/android/systemupdater/DownloadService;->finish(Lcom/android/systemupdater/Ota$Reason;)V

    return-void

    :cond_a
    invoke-static {p0}, Lcom/android/systemupdater/Ota;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p2

    const-string p3, "notified_sha"

    const-string v0, ""

    invoke-interface {p2, p3, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p0}, Lcom/android/systemupdater/Ota;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "notified"

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/android/systemupdater/DownloadService;->active:Lcom/android/systemupdater/Ota$Transfer;

    iget-boolean v1, v1, Lcom/android/systemupdater/Ota$Transfer;->availabilityPosted:Z

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-nez v1, :cond_3a

    iget-object v1, p0, Lcom/android/systemupdater/DownloadService;->active:Lcom/android/systemupdater/Ota$Transfer;

    iget-object v1, v1, Lcom/android/systemupdater/Ota$Transfer;->notifiedBaseline:Ljava/lang/String;

    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3a

    iget-object v1, p0, Lcom/android/systemupdater/DownloadService;->notifiedVersionAtStart:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4b

    :cond_3a
    iget-object v1, p1, Lcom/android/systemupdater/Ota$Meta;->version:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4d

    iget-object v1, p1, Lcom/android/systemupdater/Ota$Meta;->sha256:Ljava/lang/String;

    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_4b

    goto :goto_4d

    :cond_4b
    move p2, v4

    goto :goto_4e

    :cond_4d
    :goto_4d
    move p2, v3

    :goto_4e
    iget-object v1, p1, Lcom/android/systemupdater/Ota$Meta;->version:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_66

    invoke-static {v0}, Lcom/android/systemupdater/Ota;->validVersion(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_65

    iget-object v1, p1, Lcom/android/systemupdater/Ota$Meta;->version:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/android/systemupdater/Ota;->compare(Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    if-gez v0, :cond_65

    goto :goto_66

    :cond_65
    move v3, v4

    :cond_66
    :goto_66
    if-nez p2, :cond_ac

    iget-object p2, p1, Lcom/android/systemupdater/Ota$Meta;->version:Ljava/lang/String;

    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object p2

    const-string v0, "ota_alert_ready"

    invoke-static {p0, v0, p2}, Lcom/android/systemupdater/DownloadService;->alert(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    const-string v0, "ota_alert_install"

    new-array v1, v4, [Ljava/lang/Object;

    invoke-static {p0, v0, v1}, Lcom/android/systemupdater/DownloadService;->alert(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, p2, v0}, Lcom/android/systemupdater/DownloadService;->simple(Ljava/lang/String;Ljava/lang/String;)Landroid/app/Notification;

    move-result-object p2

    const/4 v0, 0x2

    invoke-direct {p0, v0, p2}, Lcom/android/systemupdater/DownloadService;->postNotification(ILandroid/app/Notification;)Z

    move-result p2

    if-eqz p2, :cond_ac

    if-eqz v3, :cond_ac

    invoke-static {p0}, Lcom/android/systemupdater/Ota;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p2

    invoke-interface {p2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    iget-object v0, p1, Lcom/android/systemupdater/Ota$Meta;->version:Ljava/lang/String;

    invoke-interface {p2, v2, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    iget-object v0, p1, Lcom/android/systemupdater/Ota$Meta;->sha256:Ljava/lang/String;

    invoke-interface {p2, p3, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    invoke-interface {p2}, Landroid/content/SharedPreferences$Editor;->apply()V

    :try_start_a0
    const-class p2, Landroid/app/NotificationManager;

    invoke-virtual {p0, p2}, Lcom/android/systemupdater/DownloadService;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/app/NotificationManager;

    const/4 p3, 0x3

    invoke-virtual {p2, p3}, Landroid/app/NotificationManager;->cancel(I)V
    :try_end_ac
    .catch Ljava/lang/SecurityException; {:try_start_a0 .. :try_end_ac} :catch_ac

    :catch_ac
    :cond_ac
    iget-object p2, p0, Lcom/android/systemupdater/DownloadService;->active:Lcom/android/systemupdater/Ota$Transfer;

    invoke-direct {p0, p2, p1}, Lcom/android/systemupdater/DownloadService;->offer(Lcom/android/systemupdater/Ota$Transfer;Lcom/android/systemupdater/Ota$Meta;)V

    return-void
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

    new-instance v1, Lcom/android/systemupdater/DownloadService$$ExternalSyntheticLambda11;

    invoke-direct {v1, p0, p1}, Lcom/android/systemupdater/DownloadService$$ExternalSyntheticLambda11;-><init>(Lcom/android/systemupdater/DownloadService;Lcom/android/systemupdater/Ota$Transfer;)V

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

    if-eqz v4, :cond_d3

    invoke-virtual {v0}, Lcom/android/systemupdater/Ota$Meta;->sameVariant()Z

    move-result v4

    if-nez v4, :cond_3a

    goto/16 :goto_d3

    :cond_3a
    iget-object v4, v0, Lcom/android/systemupdater/Ota$Meta;->sha256:Ljava/lang/String;

    iput-object v4, p1, Lcom/android/systemupdater/Ota$Transfer;->downloadSha:Ljava/lang/String;

    invoke-virtual {v0}, Lcom/android/systemupdater/Ota$Meta;->offerable()Z

    move-result v4

    if-eqz v4, :cond_c7

    invoke-static {p0, v0}, Lcom/android/systemupdater/Ota;->readyFor(Landroid/content/Context;Lcom/android/systemupdater/Ota$Meta;)Z

    move-result v4
    :try_end_48
    .catch Ljava/lang/Exception; {:try_start_13 .. :try_end_48} :catch_ee
    .catchall {:try_start_13 .. :try_end_48} :catchall_eb

    if-eqz v4, :cond_64

    :try_start_4a
    sget-object p2, Lcom/android/systemupdater/DownloadService;->main:Landroid/os/Handler;

    new-instance v4, Lcom/android/systemupdater/DownloadService$$ExternalSyntheticLambda2;

    invoke-direct {v4, p0, p1, v0}, Lcom/android/systemupdater/DownloadService$$ExternalSyntheticLambda2;-><init>(Lcom/android/systemupdater/DownloadService;Lcom/android/systemupdater/Ota$Transfer;Lcom/android/systemupdater/Ota$Meta;)V

    invoke-virtual {p2, v4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_54
    .catch Ljava/lang/Exception; {:try_start_4a .. :try_end_54} :catch_5e
    .catchall {:try_start_4a .. :try_end_54} :catchall_eb

    invoke-virtual {v1}, Landroid/os/PowerManager$WakeLock;->isHeld()Z

    move-result p0

    if-eqz p0, :cond_11f

    invoke-virtual {v1}, Landroid/os/PowerManager$WakeLock;->release()V

    return-void

    :catch_5e
    move-exception v0

    move-object p2, v0

    move-object v4, p0

    move-object v5, p1

    goto/16 :goto_f2

    :cond_64
    :try_start_64
    invoke-static {p0, v0}, Lcom/android/systemupdater/Ota;->zipUnchecked(Landroid/content/Context;Lcom/android/systemupdater/Ota$Meta;)Z

    move-result v4
    :try_end_68
    .catch Ljava/lang/Exception; {:try_start_64 .. :try_end_68} :catch_ee
    .catchall {:try_start_64 .. :try_end_68} :catchall_eb

    if-eqz v4, :cond_94

    :try_start_6a
    sget-object v4, Lcom/android/systemupdater/Ota;->ZIP:Ljava/io/File;

    new-instance v5, Lcom/android/systemupdater/DownloadService$$ExternalSyntheticLambda3;

    invoke-direct {v5, p0, p1}, Lcom/android/systemupdater/DownloadService$$ExternalSyntheticLambda3;-><init>(Lcom/android/systemupdater/DownloadService;Lcom/android/systemupdater/Ota$Transfer;)V

    invoke-static {v4, v5}, Lcom/android/systemupdater/Ota;->sha256(Ljava/io/File;Lcom/android/systemupdater/Ota$ProgressCb;)Ljava/lang/String;

    move-result-object v4

    iget-object v5, v0, Lcom/android/systemupdater/Ota$Meta;->sha256:Ljava/lang/String;

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_91

    sget-object p2, Lcom/android/systemupdater/DownloadService;->main:Landroid/os/Handler;

    new-instance v5, Lcom/android/systemupdater/DownloadService$$ExternalSyntheticLambda4;

    invoke-direct {v5, p0, p1, v0, v4}, Lcom/android/systemupdater/DownloadService$$ExternalSyntheticLambda4;-><init>(Lcom/android/systemupdater/DownloadService;Lcom/android/systemupdater/Ota$Transfer;Lcom/android/systemupdater/Ota$Meta;Ljava/lang/String;)V

    invoke-virtual {p2, v5}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_87
    .catch Ljava/lang/Exception; {:try_start_6a .. :try_end_87} :catch_5e
    .catchall {:try_start_6a .. :try_end_87} :catchall_eb

    invoke-virtual {v1}, Landroid/os/PowerManager$WakeLock;->isHeld()Z

    move-result p0

    if-eqz p0, :cond_11f

    invoke-virtual {v1}, Landroid/os/PowerManager$WakeLock;->release()V

    return-void

    :cond_91
    :try_start_91
    invoke-static {p0, v0}, Lcom/android/systemupdater/Ota;->rejectZip(Landroid/content/Context;Lcom/android/systemupdater/Ota$Meta;)V
    :try_end_94
    .catch Ljava/lang/Exception; {:try_start_91 .. :try_end_94} :catch_5e
    .catchall {:try_start_91 .. :try_end_94} :catchall_eb

    :cond_94
    :try_start_94
    invoke-virtual {p1}, Lcom/android/systemupdater/Ota$Transfer;->check()V

    invoke-direct {p0, v0, p1, p2}, Lcom/android/systemupdater/DownloadService;->download(Lcom/android/systemupdater/Ota$Meta;Lcom/android/systemupdater/Ota$Transfer;Z)V

    invoke-virtual {p1}, Lcom/android/systemupdater/Ota$Transfer;->check()V

    const-string v6, "verify"

    iget-wide v9, v0, Lcom/android/systemupdater/Ota$Meta;->size:J
    :try_end_a1
    .catch Ljava/lang/Exception; {:try_start_94 .. :try_end_a1} :catch_ee
    .catchall {:try_start_94 .. :try_end_a1} :catchall_eb

    const-wide/16 v7, 0x0

    move-object v4, p0

    move-object v5, p1

    :try_start_a5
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
    :try_end_bd
    .catch Ljava/lang/Exception; {:try_start_a5 .. :try_end_bd} :catch_e9
    .catchall {:try_start_a5 .. :try_end_bd} :catchall_eb

    invoke-virtual {v1}, Landroid/os/PowerManager$WakeLock;->isHeld()Z

    move-result p0

    if-eqz p0, :cond_11f

    invoke-virtual {v1}, Landroid/os/PowerManager$WakeLock;->release()V

    return-void

    :cond_c7
    move-object v4, p0

    move-object v5, p1

    :try_start_c9
    new-instance p0, Lcom/android/systemupdater/Ota$Failure;

    const-string p1, "No newer build on the server."

    sget-object p2, Lcom/android/systemupdater/Ota$Reason;->REPLACED:Lcom/android/systemupdater/Ota$Reason;

    invoke-direct {p0, p1, p2}, Lcom/android/systemupdater/Ota$Failure;-><init>(Ljava/lang/String;Lcom/android/systemupdater/Ota$Reason;)V

    throw p0

    :cond_d3
    :goto_d3
    move-object v4, p0

    move-object v5, p1

    sget-object p0, Lcom/android/systemupdater/DownloadService;->main:Landroid/os/Handler;

    new-instance p1, Lcom/android/systemupdater/DownloadService$$ExternalSyntheticLambda2;

    invoke-direct {p1, v4, v5, v0}, Lcom/android/systemupdater/DownloadService$$ExternalSyntheticLambda2;-><init>(Lcom/android/systemupdater/DownloadService;Lcom/android/systemupdater/Ota$Transfer;Lcom/android/systemupdater/Ota$Meta;)V

    invoke-virtual {p0, p1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_df
    .catch Ljava/lang/Exception; {:try_start_c9 .. :try_end_df} :catch_e9
    .catchall {:try_start_c9 .. :try_end_df} :catchall_eb

    invoke-virtual {v1}, Landroid/os/PowerManager$WakeLock;->isHeld()Z

    move-result p0

    if-eqz p0, :cond_11f

    invoke-virtual {v1}, Landroid/os/PowerManager$WakeLock;->release()V

    return-void

    :catch_e9
    move-exception v0

    goto :goto_f1

    :catchall_eb
    move-exception v0

    move-object p0, v0

    goto :goto_120

    :catch_ee
    move-exception v0

    move-object v4, p0

    move-object v5, p1

    :goto_f1
    move-object p2, v0

    :goto_f2
    :try_start_f2
    instance-of p0, p2, Lcom/android/systemupdater/Ota$ServerFailure;

    if-nez p0, :cond_10c

    instance-of p0, p2, Ljava/net/SocketException;

    if-nez p0, :cond_10c

    instance-of p0, p2, Ljava/net/SocketTimeoutException;

    if-nez p0, :cond_10c

    instance-of p0, p2, Ljava/net/UnknownHostException;

    if-nez p0, :cond_10c

    instance-of p0, p2, Ljava/io/EOFException;

    if-nez p0, :cond_10c

    instance-of p0, p2, Ljava/net/ProtocolException;

    if-eqz p0, :cond_10b

    goto :goto_10c

    :cond_10b
    move v2, v3

    :cond_10c
    :goto_10c
    sget-object p0, Lcom/android/systemupdater/DownloadService;->main:Landroid/os/Handler;

    new-instance p1, Lcom/android/systemupdater/DownloadService$$ExternalSyntheticLambda7;

    invoke-direct {p1, v4, v5, p2, v2}, Lcom/android/systemupdater/DownloadService$$ExternalSyntheticLambda7;-><init>(Lcom/android/systemupdater/DownloadService;Lcom/android/systemupdater/Ota$Transfer;Ljava/lang/Exception;Z)V

    invoke-virtual {p0, p1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_116
    .catchall {:try_start_f2 .. :try_end_116} :catchall_eb

    invoke-virtual {v1}, Landroid/os/PowerManager$WakeLock;->isHeld()Z

    move-result p0

    if-eqz p0, :cond_11f

    invoke-virtual {v1}, Landroid/os/PowerManager$WakeLock;->release()V

    :cond_11f
    return-void

    :goto_120
    invoke-virtual {v1}, Landroid/os/PowerManager$WakeLock;->isHeld()Z

    move-result p1

    if-eqz p1, :cond_129

    invoke-virtual {v1}, Landroid/os/PowerManager$WakeLock;->release()V

    :cond_129
    throw p0
.end method

.method private static shortfallMiB(JJ)J
    .registers 6

    const-wide/16 v0, 0x1

    sub-long/2addr p0, p2

    invoke-static {v0, v1, p0, p1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p0

    invoke-static {p0, p1}, Lcom/android/systemupdater/DownloadService;->ceilMiB(J)J

    move-result-wide p0

    return-wide p0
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

.method private static storageFull(Ljava/lang/Throwable;)Z
    .registers 3

    :goto_0
    if-eqz p0, :cond_16

    instance-of v0, p0, Landroid/system/ErrnoException;

    if-eqz v0, :cond_11

    move-object v0, p0

    check-cast v0, Landroid/system/ErrnoException;

    iget v0, v0, Landroid/system/ErrnoException;->errno:I

    sget v1, Landroid/system/OsConstants;->ENOSPC:I

    if-ne v0, v1, :cond_11

    const/4 p0, 0x1

    return p0

    :cond_11
    invoke-virtual {p0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object p0

    goto :goto_0

    :cond_16
    const/4 p0, 0x0

    return p0
.end method

.method private synced(Ljava/io/RandomAccessFile;Lcom/android/systemupdater/Ota$Meta;J)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p1}, Ljava/io/RandomAccessFile;->getFD()Ljava/io/FileDescriptor;

    move-result-object p1

    invoke-virtual {p1}, Ljava/io/FileDescriptor;->sync()V

    invoke-static {p0, p2, p3, p4}, Lcom/android/systemupdater/Ota;->partFlushed(Landroid/content/Context;Lcom/android/systemupdater/Ota$Meta;J)V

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

    if-nez p1, :cond_16

    invoke-static {p0}, Lcom/android/systemupdater/Ota;->discardPart(Landroid/content/Context;)V

    sget-object p1, Lcom/android/systemupdater/Ota$Reason;->DAMAGED:Lcom/android/systemupdater/Ota$Reason;

    invoke-direct {p0, p1}, Lcom/android/systemupdater/DownloadService;->finish(Lcom/android/systemupdater/Ota$Reason;)V

    return-void

    :cond_16
    const/4 p1, 0x0

    invoke-direct {p0, p2, p3, p1}, Lcom/android/systemupdater/DownloadService;->publish(Lcom/android/systemupdater/Ota$Meta;Ljava/lang/String;Z)V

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

.method synthetic lambda$run$3$com-android-systemupdater-DownloadService(Lcom/android/systemupdater/Ota$Transfer;Lcom/android/systemupdater/Ota$Meta;Ljava/lang/String;)V
    .registers 5

    .line 0
    iget-object v0, p0, Lcom/android/systemupdater/DownloadService;->active:Lcom/android/systemupdater/Ota$Transfer;

    if-ne v0, p1, :cond_8

    const/4 p1, 0x1

    invoke-direct {p0, p2, p3, p1}, Lcom/android/systemupdater/DownloadService;->publish(Lcom/android/systemupdater/Ota$Meta;Ljava/lang/String;Z)V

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
