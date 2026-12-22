.class public Lcom/android/systemupdater/DownloadService;
.super Landroid/app/Service;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/systemupdater/DownloadService$State;,
        Lcom/android/systemupdater/DownloadService$DownloadFailure;
    }
.end annotation


# static fields
.field static final CHANNEL:Ljava/lang/String; = "updates"

.field private static final FAILURE:I = 0x4

.field static final NOTIF:I = 0x1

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

    move-object/from16 v0, p0

    move-object/from16 v7, p1

    move-object/from16 v1, p2

    const-string v2, "bytes "

    const-string v3, "Server answered "

    new-instance v4, Ljava/io/File;

    sget-object v5, Lcom/android/systemupdater/Ota;->DIR:Ljava/io/File;

    const-string v6, "update.zip.replay"

    invoke-direct {v4, v5, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/io/File;->exists()Z

    move-result v5

    if-eqz v5, :cond_28

    invoke-virtual {v4}, Ljava/io/File;->delete()Z

    move-result v4

    if-eqz v4, :cond_20

    goto :goto_28

    :cond_20
    new-instance v0, Lcom/android/systemupdater/DownloadService$DownloadFailure;

    const-string v1, "Could not clear interrupted update."

    invoke-direct {v0, v1}, Lcom/android/systemupdater/DownloadService$DownloadFailure;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_28
    :goto_28
    invoke-static/range {p0 .. p1}, Lcom/android/systemupdater/Ota;->reusableBytes(Landroid/content/Context;Lcom/android/systemupdater/Ota$Meta;)J

    move-result-wide v4

    const-wide/16 v9, 0x0

    cmp-long v6, v4, v9

    if-nez v6, :cond_3b

    sget-object v8, Lcom/android/systemupdater/Ota;->PART:Ljava/io/File;

    invoke-virtual {v8}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v8

    invoke-static {v8}, Ljava/nio/file/Files;->deleteIfExists(Ljava/nio/file/Path;)Z

    :cond_3b
    invoke-static {v0}, Lcom/android/systemupdater/Ota;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v8

    invoke-interface {v8}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v8

    const-string v11, "part_sha"

    iget-object v12, v7, Lcom/android/systemupdater/Ota$Meta;->sha256:Ljava/lang/String;

    invoke-interface {v8, v11, v12}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v8

    const-string v11, "part_version"

    iget-object v12, v7, Lcom/android/systemupdater/Ota$Meta;->version:Ljava/lang/String;

    invoke-interface {v8, v11, v12}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v8

    invoke-interface {v8}, Landroid/content/SharedPreferences$Editor;->apply()V

    iget-wide v11, v7, Lcom/android/systemupdater/Ota$Meta;->size:J

    cmp-long v8, v4, v11

    if-nez v8, :cond_5d

    return-void

    :cond_5d
    const/4 v8, 0x0

    if-nez p3, :cond_87

    const-class v11, Landroid/net/ConnectivityManager;

    invoke-virtual {v0, v11}, Lcom/android/systemupdater/DownloadService;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Landroid/net/ConnectivityManager;

    invoke-virtual {v11}, Landroid/net/ConnectivityManager;->getActiveNetwork()Landroid/net/Network;

    move-result-object v12

    if-nez v12, :cond_6f

    goto :goto_73

    :cond_6f
    invoke-virtual {v11, v12}, Landroid/net/ConnectivityManager;->getNetworkCapabilities(Landroid/net/Network;)Landroid/net/NetworkCapabilities;

    move-result-object v8

    :goto_73
    if-eqz v8, :cond_7f

    const/16 v11, 0xb

    invoke-virtual {v8, v11}, Landroid/net/NetworkCapabilities;->hasCapability(I)Z

    move-result v8

    if-eqz v8, :cond_7f

    move-object v8, v12

    goto :goto_87

    :cond_7f
    new-instance v0, Lcom/android/systemupdater/DownloadService$DownloadFailure;

    const-string v1, "Check your connection and tap Download to resume."

    invoke-direct {v0, v1}, Lcom/android/systemupdater/DownloadService$DownloadFailure;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_87
    :goto_87
    sget-object v11, Lcom/android/systemupdater/Ota;->DIR:Ljava/io/File;

    invoke-virtual {v11}, Ljava/io/File;->getUsableSpace()J

    move-result-wide v11

    iget-wide v13, v7, Lcom/android/systemupdater/Ota$Meta;->size:J

    sub-long/2addr v13, v4

    const-wide/32 v15, 0x20000000

    add-long/2addr v13, v15

    cmp-long v15, v11, v13

    if-gez v15, :cond_e8

    sget-object v15, Lcom/android/systemupdater/Ota;->ZIP:Ljava/io/File;

    invoke-virtual {v15}, Ljava/io/File;->isFile()Z

    move-result v15

    if-eqz v15, :cond_e8

    sget-object v15, Lcom/android/systemupdater/Ota;->ZIP:Ljava/io/File;

    invoke-virtual {v15}, Ljava/io/File;->length()J

    move-result-wide v15

    sub-long v17, v13, v11

    cmp-long v15, v15, v17

    if-ltz v15, :cond_e8

    const-class v15, Lcom/android/systemupdater/Ota;

    monitor-enter v15

    :try_start_af
    invoke-virtual {v1}, Lcom/android/systemupdater/Ota$Transfer;->check()V

    invoke-direct {v0}, Lcom/android/systemupdater/DownloadService;->recoveryPending()Z

    move-result v16

    if-nez v16, :cond_e3

    invoke-static/range {p0 .. p1}, Lcom/android/systemupdater/Ota;->readyFor(Landroid/content/Context;Lcom/android/systemupdater/Ota$Meta;)Z

    move-result v16

    if-nez v16, :cond_e3

    sget-object v16, Lcom/android/systemupdater/Ota;->ZIP:Ljava/io/File;

    invoke-virtual/range {v16 .. v16}, Ljava/io/File;->delete()Z

    move-result v16

    if-eqz v16, :cond_e3

    invoke-static {v0}, Lcom/android/systemupdater/Ota;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v11

    invoke-interface {v11}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v11

    const-string v12, "verified_sha"

    invoke-interface {v11, v12}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v11

    const-string v12, "verified_version"

    invoke-interface {v11, v12}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v11

    invoke-interface {v11}, Landroid/content/SharedPreferences$Editor;->apply()V

    sget-object v11, Lcom/android/systemupdater/Ota;->DIR:Ljava/io/File;

    invoke-virtual {v11}, Ljava/io/File;->getUsableSpace()J

    move-result-wide v11

    :cond_e3
    monitor-exit v15

    goto :goto_e8

    :catchall_e5
    move-exception v0

    monitor-exit v15
    :try_end_e7
    .catchall {:try_start_af .. :try_end_e7} :catchall_e5

    throw v0

    :cond_e8
    :goto_e8
    cmp-long v15, v11, v13

    if-ltz v15, :cond_343

    invoke-virtual {v7}, Lcom/android/systemupdater/Ota$Meta;->url()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v1, v11, v8}, Lcom/android/systemupdater/Ota$Transfer;->open(Ljava/lang/String;Landroid/net/Network;)Ljava/net/HttpURLConnection;

    move-result-object v11

    const/16 v8, 0x4e20

    invoke-virtual {v11, v8}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    const v8, 0xea60

    invoke-virtual {v11, v8}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    if-lez v6, :cond_119

    const-string v8, "Range"

    new-instance v12, Ljava/lang/StringBuilder;

    const-string v13, "bytes="

    invoke-direct {v12, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v12, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v13, "-"

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v8, v12}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    :cond_119
    :try_start_119
    invoke-virtual {v11}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v8

    invoke-virtual {v1}, Lcom/android/systemupdater/Ota$Transfer;->check()V

    const/16 v12, 0x1f4

    if-lt v8, v12, :cond_12f

    const/16 v12, 0x258

    if-lt v8, v12, :cond_129

    goto :goto_12f

    :cond_129
    new-instance v0, Lcom/android/systemupdater/Ota$ServerFailure;

    invoke-direct {v0, v8}, Lcom/android/systemupdater/Ota$ServerFailure;-><init>(I)V

    throw v0

    :cond_12f
    :goto_12f
    const/16 v12, 0x194

    if-eq v8, v12, :cond_332

    const/16 v12, 0xc8

    const/16 v13, 0xce

    if-eq v8, v12, :cond_13f

    if-ne v8, v13, :cond_13c

    goto :goto_13f

    :cond_13c
    move-wide/from16 v16, v9

    goto :goto_15e

    :cond_13f
    :goto_13f
    invoke-virtual {v11}, Ljava/net/HttpURLConnection;->getContentLengthLong()J

    move-result-wide v14

    move-wide/from16 v16, v9

    if-ne v8, v13, :cond_14b

    iget-wide v9, v7, Lcom/android/systemupdater/Ota$Meta;->size:J

    sub-long/2addr v9, v4

    goto :goto_14d

    :cond_14b
    iget-wide v9, v7, Lcom/android/systemupdater/Ota$Meta;->size:J

    :goto_14d
    cmp-long v18, v14, v16

    if-ltz v18, :cond_15e

    cmp-long v9, v14, v9

    if-ltz v9, :cond_156

    goto :goto_15e

    :cond_156
    new-instance v0, Lcom/android/systemupdater/DownloadService$DownloadFailure;

    const-string v2, "Incomplete server response. Tap Download to retry."

    invoke-direct {v0, v2}, Lcom/android/systemupdater/DownloadService$DownloadFailure;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_15e
    :goto_15e
    const/4 v9, 0x0

    if-ne v8, v12, :cond_165

    if-lez v6, :cond_165

    const/4 v6, 0x1

    goto :goto_166

    :cond_165
    move v6, v9

    :goto_166
    if-eqz v6, :cond_16b

    move-wide/from16 v4, v16

    goto :goto_187

    :cond_16b
    if-eq v8, v12, :cond_187

    if-ne v8, v13, :cond_170

    goto :goto_187

    :cond_170
    new-instance v0, Lcom/android/systemupdater/DownloadService$DownloadFailure;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, "."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Lcom/android/systemupdater/DownloadService$DownloadFailure;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_187
    :goto_187
    if-ne v8, v13, :cond_1cb

    const-string v3, "Content-Range"

    invoke-virtual {v11, v3}, Ljava/net/HttpURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iget-wide v12, v7, Lcom/android/systemupdater/Ota$Meta;->size:J

    const-wide/16 v14, 0x1

    sub-long/2addr v12, v14

    iget-wide v14, v7, Lcom/android/systemupdater/Ota$Meta;->size:J

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, "-"

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v12, v13}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, "/"

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v14, v15}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    cmp-long v8, v4, v16

    if-eqz v8, :cond_1c3

    if-eqz v3, :cond_1c3

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1c3

    goto :goto_1cb

    :cond_1c3
    new-instance v0, Lcom/android/systemupdater/DownloadService$DownloadFailure;

    const-string v2, "Unexpected download range. Tap Download to retry."

    invoke-direct {v0, v2}, Lcom/android/systemupdater/DownloadService$DownloadFailure;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1cb
    :goto_1cb
    invoke-virtual {v1}, Lcom/android/systemupdater/Ota$Transfer;->check()V
    :try_end_1ce
    .catchall {:try_start_119 .. :try_end_1ce} :catchall_33d

    :try_start_1ce
    invoke-virtual {v11}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v1
    :try_end_1d2
    .catchall {:try_start_1ce .. :try_end_1d2} :catchall_32e

    :try_start_1d2
    invoke-static/range {p2 .. p2}, Lcom/android/systemupdater/DownloadService;->openPartial(Lcom/android/systemupdater/Ota$Transfer;)Ljava/io/RandomAccessFile;

    move-result-object v2
    :try_end_1d6
    .catchall {:try_start_1d2 .. :try_end_1d6} :catchall_31d

    const/high16 v10, 0x10000

    :try_start_1d8
    new-array v3, v10, [B

    if-eqz v6, :cond_271

    new-array v6, v10, [B

    invoke-virtual {v2}, Ljava/io/RandomAccessFile;->length()J

    move-result-wide v12

    :goto_1e2
    cmp-long v8, v4, v12

    if-gez v8, :cond_265

    invoke-virtual/range {p2 .. p2}, Lcom/android/systemupdater/Ota$Transfer;->check()V
    :try_end_1e9
    .catchall {:try_start_1d8 .. :try_end_1e9} :catchall_309

    int-to-long v14, v10

    move-object/from16 p3, v11

    sub-long v10, v12, v4

    :try_start_1ee
    invoke-static {v14, v15, v10, v11}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v10

    long-to-int v8, v10

    invoke-virtual {v1, v3, v9, v8}, Ljava/io/InputStream;->read([BII)I

    move-result v8

    if-lez v8, :cond_250

    invoke-virtual/range {p2 .. p2}, Lcom/android/systemupdater/Ota$Transfer;->check()V

    invoke-virtual {v2, v6, v9, v8}, Ljava/io/RandomAccessFile;->readFully([BII)V

    const/16 v19, 0x0

    const/16 v22, 0x0

    move/from16 v23, v8

    move-object/from16 v21, v3

    move-object/from16 v18, v6

    move/from16 v20, v8

    invoke-static/range {v18 .. v23}, Ljava/util/Arrays;->equals([BII[BII)Z

    move-result v3
    :try_end_20f
    .catchall {:try_start_1ee .. :try_end_20f} :catchall_25e

    if-nez v3, :cond_236

    move-object/from16 v8, p2

    move-wide v3, v4

    move/from16 v6, v20

    move-object/from16 v5, v21

    :try_start_218
    invoke-direct/range {v0 .. v8}, Lcom/android/systemupdater/DownloadService;->replaceConflict(Ljava/io/InputStream;Ljava/io/RandomAccessFile;J[BILcom/android/systemupdater/Ota$Meta;Lcom/android/systemupdater/Ota$Transfer;)V
    :try_end_21b
    .catchall {:try_start_218 .. :try_end_21b} :catchall_22e

    move-object v7, v1

    move-object v1, v8

    move-object v8, v2

    if-eqz v8, :cond_223

    :try_start_220
    invoke-virtual {v8}, Ljava/io/RandomAccessFile;->close()V
    :try_end_223
    .catchall {:try_start_220 .. :try_end_223} :catchall_2e5

    :cond_223
    if-eqz v7, :cond_228

    :try_start_225
    invoke-virtual {v7}, Ljava/io/InputStream;->close()V
    :try_end_228
    .catchall {:try_start_225 .. :try_end_228} :catchall_2ef

    :cond_228
    move-object/from16 v10, p3

    invoke-virtual {v1, v10}, Lcom/android/systemupdater/Ota$Transfer;->close(Ljava/net/HttpURLConnection;)V

    return-void

    :catchall_22e
    move-exception v0

    move-object/from16 v10, p3

    move-object v7, v1

    move-object v1, v8

    move-object v8, v2

    goto/16 :goto_30f

    :cond_236
    move-object/from16 v10, p3

    move-object v8, v2

    move-wide v3, v4

    move-object v11, v7

    move/from16 v6, v20

    move-object/from16 v14, v21

    move-object v7, v1

    move-object/from16 v1, p2

    int-to-long v5, v6

    add-long v4, v3, v5

    move-object/from16 v0, p0

    move-object v1, v7

    move-object v7, v11

    move-object v3, v14

    move-object/from16 v6, v18

    move-object v11, v10

    const/high16 v10, 0x10000

    goto :goto_1e2

    :cond_250
    move-object/from16 v10, p3

    move-object v7, v1

    move-object v8, v2

    move-object/from16 v1, p2

    :try_start_256
    new-instance v0, Ljava/io/EOFException;

    const-string v2, "Connection lost. Tap Download to resume."

    invoke-direct {v0, v2}, Ljava/io/EOFException;-><init>(Ljava/lang/String;)V

    throw v0

    :catchall_25e
    move-exception v0

    move-object/from16 v10, p3

    move-object v7, v1

    move-object v8, v2

    goto/16 :goto_30d

    :cond_265
    move-object v8, v2

    move-object v14, v3

    move-wide v3, v4

    move-object v10, v11

    move-object v11, v7

    move-object v7, v1

    move-object/from16 v1, p2

    move-wide v4, v3

    move-wide/from16 v2, v16

    goto :goto_287

    :cond_271
    move-object v8, v2

    move-object v14, v3

    move-object v10, v11

    move-object v11, v7

    move-object v7, v1

    move-object/from16 v1, p2

    cmp-long v0, v4, v16

    if-nez v0, :cond_282

    move-wide/from16 v2, v16

    invoke-virtual {v8, v2, v3}, Ljava/io/RandomAccessFile;->setLength(J)V

    goto :goto_284

    :cond_282
    move-wide/from16 v2, v16

    :goto_284
    invoke-virtual {v8, v4, v5}, Ljava/io/RandomAccessFile;->seek(J)V

    :goto_287
    iget-wide v12, v11, Lcom/android/systemupdater/Ota$Meta;->size:J
    :try_end_289
    .catchall {:try_start_256 .. :try_end_289} :catchall_307

    cmp-long v0, v4, v12

    if-gez v0, :cond_2cd

    :try_start_28d
    invoke-virtual {v1}, Lcom/android/systemupdater/Ota$Transfer;->check()V
    :try_end_290
    .catchall {:try_start_28d .. :try_end_290} :catchall_2c9

    move-object/from16 p3, v10

    const/high16 v12, 0x10000

    int-to-long v9, v12

    :try_start_295
    iget-wide v12, v11, Lcom/android/systemupdater/Ota$Meta;->size:J

    sub-long/2addr v12, v4

    invoke-static {v9, v10, v12, v13}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v9

    long-to-int v6, v9

    const/4 v13, 0x0

    invoke-virtual {v7, v14, v13, v6}, Ljava/io/InputStream;->read([BII)I

    move-result v0

    if-gtz v0, :cond_2a5

    goto :goto_2cf

    :cond_2a5
    invoke-virtual {v1}, Lcom/android/systemupdater/Ota$Transfer;->check()V

    invoke-virtual {v8, v14, v13, v0}, Ljava/io/RandomAccessFile;->write([BII)V

    int-to-long v9, v0

    add-long/2addr v4, v9

    sub-long v9, v4, v2

    const-wide/32 v15, 0x400000

    cmp-long v0, v9, v15

    if-lez v0, :cond_2c3

    const-string v2, "download"

    move-wide v3, v4

    iget-wide v5, v11, Lcom/android/systemupdater/Ota$Meta;->size:J

    move-object/from16 v0, p0

    invoke-direct/range {v0 .. v6}, Lcom/android/systemupdater/DownloadService;->progress(Lcom/android/systemupdater/Ota$Transfer;Ljava/lang/String;JJ)V

    move-wide v4, v3

    move-wide v2, v4

    goto :goto_2c5

    :cond_2c3
    move-object/from16 v0, p0

    :goto_2c5
    move-object/from16 v10, p3

    move v9, v13

    goto :goto_287

    :catchall_2c9
    move-exception v0

    move-object/from16 p3, v10

    goto :goto_30f

    :cond_2cd
    move-object/from16 p3, v10

    :goto_2cf
    invoke-virtual {v1}, Lcom/android/systemupdater/Ota$Transfer;->check()V

    invoke-virtual {v8}, Ljava/io/RandomAccessFile;->getFD()Ljava/io/FileDescriptor;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/FileDescriptor;->sync()V

    iget-wide v2, v11, Lcom/android/systemupdater/Ota$Meta;->size:J
    :try_end_2db
    .catchall {:try_start_295 .. :try_end_2db} :catchall_303

    cmp-long v0, v4, v2

    if-nez v0, :cond_2f9

    if-eqz v8, :cond_2e9

    :try_start_2e1
    invoke-virtual {v8}, Ljava/io/RandomAccessFile;->close()V
    :try_end_2e4
    .catchall {:try_start_2e1 .. :try_end_2e4} :catchall_2e5

    goto :goto_2e9

    :catchall_2e5
    move-exception v0

    move-object/from16 v10, p3

    goto :goto_322

    :cond_2e9
    :goto_2e9
    if-eqz v7, :cond_2f3

    :try_start_2eb
    invoke-virtual {v7}, Ljava/io/InputStream;->close()V
    :try_end_2ee
    .catchall {:try_start_2eb .. :try_end_2ee} :catchall_2ef

    goto :goto_2f3

    :catchall_2ef
    move-exception v0

    move-object/from16 v10, p3

    goto :goto_33f

    :cond_2f3
    :goto_2f3
    move-object/from16 v10, p3

    invoke-virtual {v1, v10}, Lcom/android/systemupdater/Ota$Transfer;->close(Ljava/net/HttpURLConnection;)V

    return-void

    :cond_2f9
    move-object/from16 v10, p3

    :try_start_2fb
    new-instance v0, Ljava/io/EOFException;

    const-string v2, "Connection lost. Tap Download to resume."

    invoke-direct {v0, v2}, Ljava/io/EOFException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_303
    .catchall {:try_start_2fb .. :try_end_303} :catchall_307

    :catchall_303
    move-exception v0

    move-object/from16 v10, p3

    goto :goto_30f

    :catchall_307
    move-exception v0

    goto :goto_30f

    :catchall_309
    move-exception v0

    move-object v7, v1

    move-object v8, v2

    move-object v10, v11

    :goto_30d
    move-object/from16 v1, p2

    :goto_30f
    move-object v2, v0

    if-eqz v8, :cond_31a

    :try_start_312
    invoke-virtual {v8}, Ljava/io/RandomAccessFile;->close()V
    :try_end_315
    .catchall {:try_start_312 .. :try_end_315} :catchall_316

    goto :goto_31a

    :catchall_316
    move-exception v0

    :try_start_317
    invoke-virtual {v2, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_31a
    :goto_31a
    throw v2
    :try_end_31b
    .catchall {:try_start_317 .. :try_end_31b} :catchall_31b

    :catchall_31b
    move-exception v0

    goto :goto_322

    :catchall_31d
    move-exception v0

    move-object v7, v1

    move-object v10, v11

    move-object/from16 v1, p2

    :goto_322
    move-object v2, v0

    if-eqz v7, :cond_32d

    :try_start_325
    invoke-virtual {v7}, Ljava/io/InputStream;->close()V
    :try_end_328
    .catchall {:try_start_325 .. :try_end_328} :catchall_329

    goto :goto_32d

    :catchall_329
    move-exception v0

    :try_start_32a
    invoke-virtual {v2, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_32d
    :goto_32d
    throw v2

    :catchall_32e
    move-exception v0

    move-object/from16 v1, p2

    goto :goto_33e

    :cond_332
    move-object v10, v11

    new-instance v0, Lcom/android/systemupdater/DownloadService$DownloadFailure;

    const-string v2, "The build was replaced on the server. Check again."

    invoke-direct {v0, v2}, Lcom/android/systemupdater/DownloadService$DownloadFailure;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_33b
    .catchall {:try_start_32a .. :try_end_33b} :catchall_33b

    :catchall_33b
    move-exception v0

    goto :goto_33f

    :catchall_33d
    move-exception v0

    :goto_33e
    move-object v10, v11

    :goto_33f
    invoke-virtual {v1, v10}, Lcom/android/systemupdater/Ota$Transfer;->close(Ljava/net/HttpURLConnection;)V

    throw v0

    :cond_343
    new-instance v1, Lcom/android/systemupdater/DownloadService$DownloadFailure;

    const-string v2, "ota_alert_space"

    sub-long v3, v13, v11

    invoke-static {v3, v4}, Lcom/android/systemupdater/DownloadService;->ceilMiB(J)J

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-static {v13, v14}, Lcom/android/systemupdater/DownloadService;->ceilMiB(J)J

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    const/16 v5, 0x14

    shr-long v5, v11, v5

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    filled-new-array {v3, v4, v5}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {v0, v2, v3}, Lcom/android/systemupdater/DownloadService;->alert(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Lcom/android/systemupdater/DownloadService$DownloadFailure;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method static ensureChannel(Landroid/content/Context;)V
    .registers 2

    const/4 v0, 0x1

    invoke-static {p0, v0}, Lcom/android/systemupdater/DownloadService;->updateChannel(Landroid/content/Context;Z)V

    return-void
.end method

.method private finish(Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0, p1, p1}, Lcom/android/systemupdater/DownloadService;->finish(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private finish(Ljava/lang/String;Ljava/lang/String;)V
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

    const-string v2, "Download paused"

    invoke-virtual {p1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_27

    const-string v2, "ota_alert_stopped"

    new-array v3, v1, [Ljava/lang/Object;

    invoke-static {p0, v2, v3}, Lcom/android/systemupdater/DownloadService;->alert(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2, p2}, Lcom/android/systemupdater/DownloadService;->simple(Ljava/lang/String;Ljava/lang/String;)Landroid/app/Notification;

    move-result-object p2

    const/4 v2, 0x4

    invoke-direct {p0, v2, p2}, Lcom/android/systemupdater/DownloadService;->postNotification(ILandroid/app/Notification;)Z

    :cond_27
    iget-object p2, p0, Lcom/android/systemupdater/DownloadService;->active:Lcom/android/systemupdater/Ota$Transfer;

    if-eqz p2, :cond_50

    iget-boolean p2, p2, Lcom/android/systemupdater/Ota$Transfer;->deferredCheck:Z

    if-eqz p2, :cond_50

    iget-object p2, p0, Lcom/android/systemupdater/DownloadService;->active:Lcom/android/systemupdater/Ota$Transfer;

    iget-object p2, p2, Lcom/android/systemupdater/Ota$Transfer;->downloadSha:Ljava/lang/String;

    if-eqz p2, :cond_50

    invoke-static {p0}, Lcom/android/systemupdater/Ota;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v2

    const-string v3, "notified_sha"

    invoke-interface {v2, v3, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_50

    invoke-static {p0}, Lcom/android/systemupdater/Ota;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2, v3, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    invoke-interface {p2}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_50
    sput-object v0, Lcom/android/systemupdater/DownloadService;->inFlight:Lcom/android/systemupdater/Ota$Transfer;

    iput-object v0, p0, Lcom/android/systemupdater/DownloadService;->active:Lcom/android/systemupdater/Ota$Transfer;

    sget-object p2, Lcom/android/systemupdater/DownloadService;->state:Lcom/android/systemupdater/DownloadService$State;

    iput-object p1, p2, Lcom/android/systemupdater/DownloadService$State;->error:Ljava/lang/String;

    iput-boolean v1, p2, Lcom/android/systemupdater/DownloadService$State;->running:Z

    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Lcom/android/systemupdater/DownloadService;->stopForeground(I)V

    iget p1, p0, Lcom/android/systemupdater/DownloadService;->latestStartId:I

    invoke-virtual {p0, p1}, Lcom/android/systemupdater/DownloadService;->stopSelf(I)V

    invoke-static {}, Lcom/android/systemupdater/DownloadService;->notifyUi()V

    return-void
.end method

.method private interrupted(Lcom/android/systemupdater/Ota$Transfer;Ljava/lang/String;ZZ)V
    .registers 13

    iget-object v0, p0, Lcom/android/systemupdater/DownloadService;->active:Lcom/android/systemupdater/Ota$Transfer;

    if-eq v0, p1, :cond_5

    return-void

    :cond_5
    iget-boolean v0, p0, Lcom/android/systemupdater/DownloadService;->retried:Z

    const/4 v1, 0x0

    if-nez v0, :cond_37

    if-nez p3, :cond_d

    goto :goto_37

    :cond_d
    const/4 p3, 0x1

    iput-boolean p3, p0, Lcom/android/systemupdater/DownloadService;->retried:Z

    sget-object p4, Lcom/android/systemupdater/DownloadService;->state:Lcom/android/systemupdater/DownloadService$State;

    iput-object p2, p4, Lcom/android/systemupdater/DownloadService$State;->error:Ljava/lang/String;

    iget-wide v3, p4, Lcom/android/systemupdater/DownloadService$State;->done:J

    iget-wide v5, p4, Lcom/android/systemupdater/DownloadService$State;->total:J

    const-string p2, "ota_alert_retry"

    new-array p4, v1, [Ljava/lang/Object;

    invoke-static {p0, p2, p4}, Lcom/android/systemupdater/DownloadService;->alert(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    move-object v2, p0

    invoke-direct/range {v2 .. v7}, Lcom/android/systemupdater/DownloadService;->progressNotification(JJLjava/lang/String;)Landroid/app/Notification;

    move-result-object p0

    invoke-direct {v2, p3, p0}, Lcom/android/systemupdater/DownloadService;->postNotification(ILandroid/app/Notification;)Z

    new-instance p0, Lcom/android/systemupdater/DownloadService$$ExternalSyntheticLambda9;

    invoke-direct {p0, v2, p1}, Lcom/android/systemupdater/DownloadService$$ExternalSyntheticLambda9;-><init>(Lcom/android/systemupdater/DownloadService;Lcom/android/systemupdater/Ota$Transfer;)V

    iput-object p0, v2, Lcom/android/systemupdater/DownloadService;->pendingRetry:Ljava/lang/Runnable;

    sget-object p1, Lcom/android/systemupdater/DownloadService;->main:Landroid/os/Handler;

    const-wide/16 p2, 0x7530

    invoke-virtual {p1, p0, p2, p3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    :cond_37
    :goto_37
    move-object v2, p0

    if-eqz p4, :cond_3c

    move-object p0, p2

    goto :goto_48

    :cond_3c
    if-eqz p3, :cond_47

    const-string p0, "STR_DM_CONNECT_FAIL"

    new-array p1, v1, [Ljava/lang/Object;

    invoke-static {v2, p0, p1}, Lcom/android/systemupdater/DownloadService;->alert(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    goto :goto_48

    :cond_47
    const/4 p0, 0x0

    :goto_48
    invoke-direct {v2, p2, p0}, Lcom/android/systemupdater/DownloadService;->finish(Ljava/lang/String;Ljava/lang/String;)V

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

    invoke-direct {p0, p1}, Lcom/android/systemupdater/DownloadService;->finish(Ljava/lang/String;)V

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

.method private pause(Ljava/lang/String;)V
    .registers 3

    iget-object v0, p0, Lcom/android/systemupdater/DownloadService;->active:Lcom/android/systemupdater/Ota$Transfer;

    if-eqz v0, :cond_7

    invoke-virtual {v0}, Lcom/android/systemupdater/Ota$Transfer;->pause()V

    :cond_7
    invoke-direct {p0, p1}, Lcom/android/systemupdater/DownloadService;->finish(Ljava/lang/String;)V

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

    new-instance v1, Lcom/android/systemupdater/DownloadService$$ExternalSyntheticLambda7;

    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    move-wide v5, p3

    move-wide v7, p5

    invoke-direct/range {v1 .. v8}, Lcom/android/systemupdater/DownloadService$$ExternalSyntheticLambda7;-><init>(Lcom/android/systemupdater/DownloadService;Lcom/android/systemupdater/Ota$Transfer;Ljava/lang/String;JJ)V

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

    const-string p2, "Another recovery operation is already queued."

    goto :goto_56

    :cond_c
    if-eqz p2, :cond_2b

    invoke-static {p0}, Lcom/android/systemupdater/Ota;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "verified_sha"

    invoke-interface {v1, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "verified_version"

    invoke-interface {v1, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    move-result v1

    if-nez v1, :cond_2b

    const-string p2, "Could not save update state."

    goto :goto_56

    :cond_2b
    if-eqz p2, :cond_3a

    sget-object p2, Lcom/android/systemupdater/Ota;->PART:Ljava/io/File;

    sget-object v1, Lcom/android/systemupdater/Ota;->ZIP:Ljava/io/File;

    invoke-virtual {p2, v1}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result p2

    if-nez p2, :cond_3a

    const-string p2, "Could not finalize the download."

    goto :goto_56

    :cond_3a
    invoke-static {p0}, Lcom/android/systemupdater/Ota;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p2

    invoke-interface {p2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    const-string v1, "verified_sha"

    iget-object v2, p1, Lcom/android/systemupdater/Ota$Meta;->sha256:Ljava/lang/String;

    invoke-interface {p2, v1, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    const-string v1, "verified_version"

    iget-object v2, p1, Lcom/android/systemupdater/Ota$Meta;->version:Ljava/lang/String;

    invoke-interface {p2, v1, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    invoke-interface {p2}, Landroid/content/SharedPreferences$Editor;->apply()V

    const/4 p2, 0x0

    :goto_56
    monitor-exit v0
    :try_end_57
    .catchall {:try_start_3 .. :try_end_57} :catchall_10b

    if-eqz p2, :cond_5d

    invoke-direct {p0, p2}, Lcom/android/systemupdater/DownloadService;->finish(Ljava/lang/String;)V

    return-void

    :cond_5d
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

    if-nez v1, :cond_8f

    iget-object v1, p0, Lcom/android/systemupdater/DownloadService;->active:Lcom/android/systemupdater/Ota$Transfer;

    iget-object v1, v1, Lcom/android/systemupdater/Ota$Transfer;->notifiedBaseline:Ljava/lang/String;

    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_8f

    iget-object v1, p0, Lcom/android/systemupdater/DownloadService;->notifiedVersionAtStart:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_a0

    :cond_8f
    iget-object v1, p1, Lcom/android/systemupdater/Ota$Meta;->version:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_a2

    iget-object v1, p1, Lcom/android/systemupdater/Ota$Meta;->sha256:Ljava/lang/String;

    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_a0

    goto :goto_a2

    :cond_a0
    move p2, v3

    goto :goto_a3

    :cond_a2
    :goto_a2
    move p2, v2

    :goto_a3
    iget-object v1, p1, Lcom/android/systemupdater/Ota$Meta;->version:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_bb

    invoke-static {v0}, Lcom/android/systemupdater/Ota;->validVersion(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_ba

    iget-object v1, p1, Lcom/android/systemupdater/Ota$Meta;->version:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/android/systemupdater/Ota;->compare(Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    if-gez v0, :cond_ba

    goto :goto_bb

    :cond_ba
    move v2, v3

    :cond_bb
    :goto_bb
    if-nez p2, :cond_105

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

    if-eqz p2, :cond_105

    if-eqz v2, :cond_105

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

    :try_start_f9
    const-class p2, Landroid/app/NotificationManager;

    invoke-virtual {p0, p2}, Lcom/android/systemupdater/DownloadService;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/app/NotificationManager;

    const/4 v0, 0x3

    invoke-virtual {p2, v0}, Landroid/app/NotificationManager;->cancel(I)V
    :try_end_105
    .catch Ljava/lang/SecurityException; {:try_start_f9 .. :try_end_105} :catch_105

    :catch_105
    :cond_105
    iget-object p2, p0, Lcom/android/systemupdater/DownloadService;->active:Lcom/android/systemupdater/Ota$Transfer;

    invoke-direct {p0, p2, p1}, Lcom/android/systemupdater/DownloadService;->offer(Lcom/android/systemupdater/Ota$Transfer;Lcom/android/systemupdater/Ota$Meta;)V

    return-void

    :catchall_10b
    move-exception p0

    :try_start_10c
    monitor-exit v0
    :try_end_10d
    .catchall {:try_start_10c .. :try_end_10d} :catchall_10b

    throw p0
.end method

.method private recoveryPending()Z
    .registers 2

    invoke-static {p0}, Lcom/android/systemupdater/Ota;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "installing"

    invoke-interface {p0, v0}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_17

    sget-object p0, Lcom/android/systemupdater/Ota;->ORS:Ljava/io/File;

    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result p0

    if-eqz p0, :cond_15

    goto :goto_17

    :cond_15
    const/4 p0, 0x0

    return p0

    :cond_17
    :goto_17
    const/4 p0, 0x1

    return p0
.end method

.method static refreshChannel(Landroid/content/Context;)V
    .registers 3

    const/4 v0, 0x0

    :try_start_1
    invoke-static {p0, v0}, Lcom/android/systemupdater/DownloadService;->updateChannel(Landroid/content/Context;Z)V
    :try_end_4
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_4} :catch_5

    return-void

    :catch_5
    move-exception p0

    const-string v0, "SystemUpdater"

    const-string v1, "Could not refresh notification channel title"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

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

    if-ltz v3, :cond_127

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
    .catchall {:try_start_1f .. :try_end_2a} :catchall_122

    :try_start_2a
    new-instance v6, Ljava/security/DigestOutputStream;

    invoke-direct {v6, v5, v4}, Ljava/security/DigestOutputStream;-><init>(Ljava/io/OutputStream;Ljava/security/MessageDigest;)V
    :try_end_2f
    .catchall {:try_start_2a .. :try_end_2f} :catchall_117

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

    const-string v1, "Connection lost. Tap Download to resume."

    invoke-direct {v0, v1}, Ljava/io/EOFException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_a3
    invoke-virtual {v5}, Ljava/io/FileOutputStream;->getFD()Ljava/io/FileDescriptor;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/FileDescriptor;->sync()V
    :try_end_aa
    .catchall {:try_start_31 .. :try_end_aa} :catchall_10c

    :try_start_aa
    invoke-virtual {v6}, Ljava/security/DigestOutputStream;->close()V
    :try_end_ad
    .catchall {:try_start_aa .. :try_end_ad} :catchall_117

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

    if-eqz v0, :cond_104

    monitor-enter p8
    :try_end_e9
    .catchall {:try_start_ad .. :try_end_e9} :catchall_122

    :try_start_e9
    invoke-virtual/range {p8 .. p8}, Lcom/android/systemupdater/Ota$Transfer;->check()V

    sget-object v0, Lcom/android/systemupdater/Ota;->PART:Ljava/io/File;

    invoke-virtual {v3, v0}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v0

    if-eqz v0, :cond_f9

    monitor-exit p8
    :try_end_f5
    .catchall {:try_start_e9 .. :try_end_f5} :catchall_101

    invoke-virtual {v3}, Ljava/io/File;->delete()Z

    return-void

    :cond_f9
    :try_start_f9
    new-instance v0, Lcom/android/systemupdater/DownloadService$DownloadFailure;

    const-string v1, "Could not replace partial download."

    invoke-direct {v0, v1}, Lcom/android/systemupdater/DownloadService$DownloadFailure;-><init>(Ljava/lang/String;)V

    throw v0

    :catchall_101
    move-exception v0

    monitor-exit p8
    :try_end_103
    .catchall {:try_start_f9 .. :try_end_103} :catchall_101

    :try_start_103
    throw v0

    :cond_104
    new-instance v0, Lcom/android/systemupdater/DownloadService$DownloadFailure;

    const-string v1, "Checksum mismatch. Tap Download to retry."

    invoke-direct {v0, v1}, Lcom/android/systemupdater/DownloadService$DownloadFailure;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_10c
    .catchall {:try_start_103 .. :try_end_10c} :catchall_122

    :catchall_10c
    move-exception v0

    move-object v1, v0

    :try_start_10e
    invoke-virtual {v6}, Ljava/security/DigestOutputStream;->close()V
    :try_end_111
    .catchall {:try_start_10e .. :try_end_111} :catchall_112

    goto :goto_116

    :catchall_112
    move-exception v0

    :try_start_113
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_116
    throw v1
    :try_end_117
    .catchall {:try_start_113 .. :try_end_117} :catchall_117

    :catchall_117
    move-exception v0

    move-object v1, v0

    :try_start_119
    invoke-virtual {v5}, Ljava/io/FileOutputStream;->close()V
    :try_end_11c
    .catchall {:try_start_119 .. :try_end_11c} :catchall_11d

    goto :goto_121

    :catchall_11d
    move-exception v0

    :try_start_11e
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_121
    throw v1
    :try_end_122
    .catchall {:try_start_11e .. :try_end_122} :catchall_122

    :catchall_122
    move-exception v0

    invoke-virtual {v3}, Ljava/io/File;->delete()Z

    throw v0

    :cond_127
    new-instance v0, Lcom/android/systemupdater/DownloadService$DownloadFailure;

    const-string v1, "Not enough space to replace conflicting update. Free storage and retry."

    invoke-direct {v0, v1}, Lcom/android/systemupdater/DownloadService$DownloadFailure;-><init>(Ljava/lang/String;)V

    throw v0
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

    const-string p1, "Check your connection and tap Download to resume."

    invoke-direct {p0, p1}, Lcom/android/systemupdater/DownloadService;->finish(Ljava/lang/String;)V

    return-void

    :cond_1c
    sget-object v1, Lcom/android/systemupdater/DownloadService;->state:Lcom/android/systemupdater/DownloadService$State;

    iput-object v0, v1, Lcom/android/systemupdater/DownloadService$State;->error:Ljava/lang/String;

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

    const-string v3, "systemupdater:download"

    const/4 v8, 0x1

    invoke-virtual {v0, v8, v3}, Landroid/os/PowerManager;->newWakeLock(ILjava/lang/String;)Landroid/os/PowerManager$WakeLock;

    move-result-object v9

    const/4 v10, 0x0

    invoke-virtual {v9, v10}, Landroid/os/PowerManager$WakeLock;->setReferenceCounted(Z)V

    :try_start_13
    invoke-virtual {p1}, Lcom/android/systemupdater/Ota$Transfer;->check()V

    const-wide/32 v3, 0x1499700

    invoke-virtual {v9, v3, v4}, Landroid/os/PowerManager$WakeLock;->acquire(J)V

    invoke-static/range {p0 .. p1}, Lcom/android/systemupdater/Ota;->fetch(Landroid/content/Context;Lcom/android/systemupdater/Ota$Transfer;)Lcom/android/systemupdater/Ota$Meta;

    move-result-object v0

    invoke-virtual {p1}, Lcom/android/systemupdater/Ota$Transfer;->check()V

    invoke-virtual {v0}, Lcom/android/systemupdater/Ota$Meta;->identity()Ljava/lang/String;

    move-result-object v3

    iget-object v4, p1, Lcom/android/systemupdater/Ota$Transfer;->accepted:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_43

    sget-object v3, Lcom/android/systemupdater/DownloadService;->main:Landroid/os/Handler;

    new-instance v4, Lcom/android/systemupdater/DownloadService$$ExternalSyntheticLambda1;

    invoke-direct {v4, p0, p1, v0}, Lcom/android/systemupdater/DownloadService$$ExternalSyntheticLambda1;-><init>(Lcom/android/systemupdater/DownloadService;Lcom/android/systemupdater/Ota$Transfer;Lcom/android/systemupdater/Ota$Meta;)V

    invoke-virtual {v3, v4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_39
    .catch Ljava/lang/Exception; {:try_start_13 .. :try_end_39} :catch_df
    .catchall {:try_start_13 .. :try_end_39} :catchall_dd

    invoke-virtual {v9}, Landroid/os/PowerManager$WakeLock;->isHeld()Z

    move-result v0

    if-eqz v0, :cond_128

    invoke-virtual {v9}, Landroid/os/PowerManager$WakeLock;->release()V

    return-void

    :cond_43
    :try_start_43
    iget-object v3, v0, Lcom/android/systemupdater/Ota$Meta;->sha256:Ljava/lang/String;

    iput-object v3, p1, Lcom/android/systemupdater/Ota$Transfer;->downloadSha:Ljava/lang/String;

    invoke-virtual {v0}, Lcom/android/systemupdater/Ota$Meta;->newerThanRunning()Z

    move-result v3

    if-eqz v3, :cond_d5

    invoke-static {p0, v0}, Lcom/android/systemupdater/Ota;->readyFor(Landroid/content/Context;Lcom/android/systemupdater/Ota$Meta;)Z

    move-result v3

    if-eqz v3, :cond_67

    sget-object v3, Lcom/android/systemupdater/DownloadService;->main:Landroid/os/Handler;

    new-instance v4, Lcom/android/systemupdater/DownloadService$$ExternalSyntheticLambda1;

    invoke-direct {v4, p0, p1, v0}, Lcom/android/systemupdater/DownloadService$$ExternalSyntheticLambda1;-><init>(Lcom/android/systemupdater/DownloadService;Lcom/android/systemupdater/Ota$Transfer;Lcom/android/systemupdater/Ota$Meta;)V

    invoke-virtual {v3, v4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_5d
    .catch Ljava/lang/Exception; {:try_start_43 .. :try_end_5d} :catch_df
    .catchall {:try_start_43 .. :try_end_5d} :catchall_dd

    invoke-virtual {v9}, Landroid/os/PowerManager$WakeLock;->isHeld()Z

    move-result v0

    if-eqz v0, :cond_128

    invoke-virtual {v9}, Landroid/os/PowerManager$WakeLock;->release()V

    return-void

    :cond_67
    :try_start_67
    sget-object v3, Lcom/android/systemupdater/Ota;->ZIP:Ljava/io/File;

    invoke-virtual {v3}, Ljava/io/File;->isFile()Z

    move-result v3

    if-eqz v3, :cond_a2

    sget-object v3, Lcom/android/systemupdater/Ota;->ZIP:Ljava/io/File;

    invoke-virtual {v3}, Ljava/io/File;->length()J

    move-result-wide v3

    iget-wide v5, v0, Lcom/android/systemupdater/Ota$Meta;->size:J

    cmp-long v3, v3, v5

    if-nez v3, :cond_a2

    sget-object v3, Lcom/android/systemupdater/Ota;->ZIP:Ljava/io/File;

    new-instance v4, Lcom/android/systemupdater/DownloadService$$ExternalSyntheticLambda2;

    invoke-direct {v4, p0, p1}, Lcom/android/systemupdater/DownloadService$$ExternalSyntheticLambda2;-><init>(Lcom/android/systemupdater/DownloadService;Lcom/android/systemupdater/Ota$Transfer;)V

    invoke-static {v3, v4}, Lcom/android/systemupdater/Ota;->sha256(Ljava/io/File;Lcom/android/systemupdater/Ota$ProgressCb;)Ljava/lang/String;

    move-result-object v3

    iget-object v4, v0, Lcom/android/systemupdater/Ota$Meta;->sha256:Ljava/lang/String;

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_a2

    sget-object v3, Lcom/android/systemupdater/DownloadService;->main:Landroid/os/Handler;

    new-instance v4, Lcom/android/systemupdater/DownloadService$$ExternalSyntheticLambda3;

    invoke-direct {v4, p0, p1, v0}, Lcom/android/systemupdater/DownloadService$$ExternalSyntheticLambda3;-><init>(Lcom/android/systemupdater/DownloadService;Lcom/android/systemupdater/Ota$Transfer;Lcom/android/systemupdater/Ota$Meta;)V

    invoke-virtual {v3, v4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_98
    .catch Ljava/lang/Exception; {:try_start_67 .. :try_end_98} :catch_df
    .catchall {:try_start_67 .. :try_end_98} :catchall_dd

    invoke-virtual {v9}, Landroid/os/PowerManager$WakeLock;->isHeld()Z

    move-result v0

    if-eqz v0, :cond_128

    invoke-virtual {v9}, Landroid/os/PowerManager$WakeLock;->release()V

    return-void

    :cond_a2
    :try_start_a2
    invoke-virtual {p1}, Lcom/android/systemupdater/Ota$Transfer;->check()V

    invoke-direct {p0, v0, p1, p2}, Lcom/android/systemupdater/DownloadService;->download(Lcom/android/systemupdater/Ota$Meta;Lcom/android/systemupdater/Ota$Transfer;Z)V

    invoke-virtual {p1}, Lcom/android/systemupdater/Ota$Transfer;->check()V

    const-string v3, "verify"

    iget-wide v6, v0, Lcom/android/systemupdater/Ota$Meta;->size:J

    const-wide/16 v4, 0x0

    move-object v1, p0

    move-object v2, p1

    invoke-direct/range {v1 .. v7}, Lcom/android/systemupdater/DownloadService;->progress(Lcom/android/systemupdater/Ota$Transfer;Ljava/lang/String;JJ)V

    sget-object v3, Lcom/android/systemupdater/Ota;->PART:Ljava/io/File;

    new-instance v4, Lcom/android/systemupdater/DownloadService$$ExternalSyntheticLambda4;

    invoke-direct {v4, p0, p1}, Lcom/android/systemupdater/DownloadService$$ExternalSyntheticLambda4;-><init>(Lcom/android/systemupdater/DownloadService;Lcom/android/systemupdater/Ota$Transfer;)V

    invoke-static {v3, v4}, Lcom/android/systemupdater/Ota;->sha256(Ljava/io/File;Lcom/android/systemupdater/Ota$ProgressCb;)Ljava/lang/String;

    move-result-object v3

    sget-object v4, Lcom/android/systemupdater/DownloadService;->main:Landroid/os/Handler;

    new-instance v5, Lcom/android/systemupdater/DownloadService$$ExternalSyntheticLambda5;

    invoke-direct {v5, p0, p1, v0, v3}, Lcom/android/systemupdater/DownloadService$$ExternalSyntheticLambda5;-><init>(Lcom/android/systemupdater/DownloadService;Lcom/android/systemupdater/Ota$Transfer;Lcom/android/systemupdater/Ota$Meta;Ljava/lang/String;)V

    invoke-virtual {v4, v5}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_cb
    .catch Ljava/lang/Exception; {:try_start_a2 .. :try_end_cb} :catch_df
    .catchall {:try_start_a2 .. :try_end_cb} :catchall_dd

    invoke-virtual {v9}, Landroid/os/PowerManager$WakeLock;->isHeld()Z

    move-result v0

    if-eqz v0, :cond_128

    invoke-virtual {v9}, Landroid/os/PowerManager$WakeLock;->release()V

    return-void

    :cond_d5
    :try_start_d5
    new-instance v0, Lcom/android/systemupdater/DownloadService$DownloadFailure;

    const-string v3, "No newer build on the server."

    invoke-direct {v0, v3}, Lcom/android/systemupdater/DownloadService$DownloadFailure;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_dd
    .catch Ljava/lang/Exception; {:try_start_d5 .. :try_end_dd} :catch_df
    .catchall {:try_start_d5 .. :try_end_dd} :catchall_dd

    :catchall_dd
    move-exception v0

    goto :goto_129

    :catch_df
    move-exception v0

    :try_start_e0
    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_eb

    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v3

    goto :goto_ef

    :cond_eb
    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v3

    :goto_ef
    instance-of v4, v0, Lcom/android/systemupdater/Ota$ServerFailure;

    if-nez v4, :cond_106

    instance-of v4, v0, Ljava/net/SocketException;

    if-nez v4, :cond_106

    instance-of v4, v0, Ljava/net/SocketTimeoutException;

    if-nez v4, :cond_106

    instance-of v4, v0, Ljava/net/UnknownHostException;

    if-nez v4, :cond_106

    instance-of v4, v0, Ljava/io/EOFException;

    if-eqz v4, :cond_104

    goto :goto_106

    :cond_104
    move v4, v10

    goto :goto_107

    :cond_106
    :goto_106
    move v4, v8

    :goto_107
    instance-of v5, v0, Lcom/android/systemupdater/DownloadService$DownloadFailure;

    if-nez v5, :cond_112

    instance-of v0, v0, Lcom/android/systemupdater/Ota$ServerFailure;

    if-eqz v0, :cond_110

    goto :goto_112

    :cond_110
    move v5, v10

    goto :goto_113

    :cond_112
    :goto_112
    move v5, v8

    :goto_113
    sget-object v6, Lcom/android/systemupdater/DownloadService;->main:Landroid/os/Handler;

    new-instance v0, Lcom/android/systemupdater/DownloadService$$ExternalSyntheticLambda6;

    move-object v1, p0

    move-object v2, p1

    invoke-direct/range {v0 .. v5}, Lcom/android/systemupdater/DownloadService$$ExternalSyntheticLambda6;-><init>(Lcom/android/systemupdater/DownloadService;Lcom/android/systemupdater/Ota$Transfer;Ljava/lang/String;ZZ)V

    invoke-virtual {v6, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_11f
    .catchall {:try_start_e0 .. :try_end_11f} :catchall_dd

    invoke-virtual {v9}, Landroid/os/PowerManager$WakeLock;->isHeld()Z

    move-result v0

    if-eqz v0, :cond_128

    invoke-virtual {v9}, Landroid/os/PowerManager$WakeLock;->release()V

    :cond_128
    return-void

    :goto_129
    invoke-virtual {v9}, Landroid/os/PowerManager$WakeLock;->isHeld()Z

    move-result v1

    if-eqz v1, :cond_132

    invoke-virtual {v9}, Landroid/os/PowerManager$WakeLock;->release()V

    :cond_132
    throw v0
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

    const-string p1, "Checksum mismatch, the download was damaged. Try again."

    invoke-direct {p0, p1}, Lcom/android/systemupdater/DownloadService;->finish(Ljava/lang/String;)V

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

.method synthetic lambda$run$6$com-android-systemupdater-DownloadService(Lcom/android/systemupdater/Ota$Transfer;Ljava/lang/String;ZZ)V
    .registers 5

    .line 0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/systemupdater/DownloadService;->interrupted(Lcom/android/systemupdater/Ota$Transfer;Ljava/lang/String;ZZ)V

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

    if-eqz v0, :cond_9

    const-string v0, "Download paused."

    invoke-direct {p0, v0}, Lcom/android/systemupdater/DownloadService;->pause(Ljava/lang/String;)V

    :cond_9
    invoke-super {p0}, Landroid/app/Service;->onDestroy()V

    return-void
.end method

.method public onStartCommand(Landroid/content/Intent;II)I
    .registers 12

    iput p3, p0, Lcom/android/systemupdater/DownloadService;->latestStartId:I

    if-eqz p1, :cond_17

    const-string p3, "cancel"

    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_17

    const-string p1, "Download paused."

    invoke-direct {p0, p1}, Lcom/android/systemupdater/DownloadService;->pause(Ljava/lang/String;)V

    const/4 p0, 0x2

    return p0

    :cond_17
    iget-object p3, p0, Lcom/android/systemupdater/DownloadService;->active:Lcom/android/systemupdater/Ota$Transfer;

    if-nez p3, :cond_a1

    invoke-static {p0}, Lcom/android/systemupdater/DownloadService;->ensureChannel(Landroid/content/Context;)V

    const-string p3, "ota_alert_preparing"

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    invoke-static {p0, p3, v1}, Lcom/android/systemupdater/DownloadService;->alert(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    const-wide/16 v3, 0x0

    const-wide/16 v5, 0x0

    move-object v2, p0

    invoke-direct/range {v2 .. v7}, Lcom/android/systemupdater/DownloadService;->progressNotification(JJLjava/lang/String;)Landroid/app/Notification;

    move-result-object p0

    const/4 p3, 0x1

    invoke-virtual {v2, p3, p0, p3}, Lcom/android/systemupdater/DownloadService;->startForeground(ILandroid/app/Notification;I)V

    :try_start_34
    const-class p0, Landroid/app/NotificationManager;

    invoke-virtual {v2, p0}, Lcom/android/systemupdater/DownloadService;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/NotificationManager;

    const/4 v1, 0x4

    invoke-virtual {p0, v1}, Landroid/app/NotificationManager;->cancel(I)V
    :try_end_40
    .catch Ljava/lang/SecurityException; {:try_start_34 .. :try_end_40} :catch_40

    :catch_40
    iput-boolean v0, v2, Lcom/android/systemupdater/DownloadService;->retried:Z

    new-instance p0, Lcom/android/systemupdater/Ota$Transfer;

    const/4 v1, 0x0

    if-nez p1, :cond_49

    move-object v3, v1

    goto :goto_4f

    :cond_49
    const-string v3, "accepted"

    invoke-virtual {p1, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    :goto_4f
    invoke-direct {p0, v3}, Lcom/android/systemupdater/Ota$Transfer;-><init>(Ljava/lang/String;)V

    invoke-static {v2}, Lcom/android/systemupdater/Ota;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v3

    const-string v4, "notified"

    const-string v5, ""

    invoke-interface {v3, v4, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v2, Lcom/android/systemupdater/DownloadService;->notifiedVersionAtStart:Ljava/lang/String;

    invoke-static {v2}, Lcom/android/systemupdater/Ota;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v3

    const-string v4, "notified_sha"

    invoke-interface {v3, v4, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, Lcom/android/systemupdater/Ota$Transfer;->notifiedBaseline:Ljava/lang/String;

    iput-object p0, v2, Lcom/android/systemupdater/DownloadService;->active:Lcom/android/systemupdater/Ota$Transfer;

    iput-object v1, v2, Lcom/android/systemupdater/DownloadService;->lastProgressPhase:Ljava/lang/String;

    sput-object p0, Lcom/android/systemupdater/DownloadService;->inFlight:Lcom/android/systemupdater/Ota$Transfer;

    sget-object v3, Lcom/android/systemupdater/DownloadService;->state:Lcom/android/systemupdater/DownloadService$State;

    const-string v4, "download"

    iput-object v4, v3, Lcom/android/systemupdater/DownloadService$State;->phase:Ljava/lang/String;

    const-wide/16 v4, 0x0

    iput-wide v4, v3, Lcom/android/systemupdater/DownloadService$State;->total:J

    iput-wide v4, v3, Lcom/android/systemupdater/DownloadService$State;->done:J

    iput-object v1, v3, Lcom/android/systemupdater/DownloadService$State;->error:Ljava/lang/String;

    iput-boolean p3, v3, Lcom/android/systemupdater/DownloadService$State;->running:Z

    invoke-static {}, Lcom/android/systemupdater/DownloadService;->notifyUi()V

    and-int/2addr p2, p3

    if-eqz p2, :cond_8c

    invoke-direct {v2, p0}, Lcom/android/systemupdater/DownloadService;->resumeUnmetered(Lcom/android/systemupdater/Ota$Transfer;)V

    goto :goto_a1

    :cond_8c
    if-eqz p1, :cond_97

    const-string p2, "allowMetered"

    invoke-virtual {p1, p2, v0}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_97

    move v0, p3

    :cond_97
    sget-object p1, Lcom/android/systemupdater/DownloadService;->downloads:Ljava/util/concurrent/ExecutorService;

    new-instance p2, Lcom/android/systemupdater/DownloadService$$ExternalSyntheticLambda8;

    invoke-direct {p2, v2, p0, v0}, Lcom/android/systemupdater/DownloadService$$ExternalSyntheticLambda8;-><init>(Lcom/android/systemupdater/DownloadService;Lcom/android/systemupdater/Ota$Transfer;Z)V

    invoke-interface {p1, p2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    :cond_a1
    :goto_a1
    const/4 p0, 0x3

    return p0
.end method

.method public onTimeout(II)V
    .registers 3

    const-string p1, "Download paused by the system time limit. Tap Download to resume."

    invoke-direct {p0, p1}, Lcom/android/systemupdater/DownloadService;->pause(Ljava/lang/String;)V

    return-void
.end method
