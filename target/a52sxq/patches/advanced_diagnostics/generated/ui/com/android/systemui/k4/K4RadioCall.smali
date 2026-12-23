.class final Lcom/android/systemui/k4/K4RadioCall;
.super Ljava/lang/Object;
.source "K4RadioCall.java"


# static fields
.field static final AUTHORITY:Ljava/lang/String; = "com.android.settings.k4radio"

.field private static worker:Ljava/util/concurrent/ExecutorService;


# direct methods
.method static bridge synthetic -$$Nest$smexecutor()Ljava/util/concurrent/ExecutorService;
    .registers 1

    invoke-static {}, Lcom/android/systemui/k4/K4RadioCall;->executor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    return-object v0
.end method

.method private constructor <init>()V
    .registers 1

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static create(Landroid/content/Context;Ljava/util/function/BiConsumer;)Lcom/android/systemui/k4/K4Moments;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/function/BiConsumer<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Lcom/android/systemui/k4/K4Moments;"
        }
    .end annotation

    .line 24
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 25
    new-instance v1, Lcom/android/systemui/k4/K4Moments;

    new-instance v2, Lcom/android/systemui/k4/K4RadioCall$$ExternalSyntheticLambda1;

    invoke-direct {v2, p0}, Lcom/android/systemui/k4/K4RadioCall$$ExternalSyntheticLambda1;-><init>(Landroid/content/Context;)V

    new-instance v3, Lcom/android/systemui/k4/K4RadioCall$1;

    invoke-direct {v3, p0, p1, v0}, Lcom/android/systemui/k4/K4RadioCall$1;-><init>(Landroid/content/Context;Ljava/util/function/BiConsumer;Landroid/os/Handler;)V

    invoke-direct {v1, v2, v3}, Lcom/android/systemui/k4/K4Moments;-><init>(Lcom/android/systemui/k4/K4Moments$Reader;Lcom/android/systemui/k4/K4Moments$Host;)V

    return-object v1
.end method

.method private static declared-synchronized executor()Ljava/util/concurrent/ExecutorService;
    .registers 2

    const-class v0, Lcom/android/systemui/k4/K4RadioCall;

    monitor-enter v0

    .line 59
    :try_start_3
    sget-object v1, Lcom/android/systemui/k4/K4RadioCall;->worker:Ljava/util/concurrent/ExecutorService;

    if-nez v1, :cond_12

    new-instance v1, Lcom/android/systemui/k4/K4RadioCall$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Lcom/android/systemui/k4/K4RadioCall$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {v1}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor(Ljava/util/concurrent/ThreadFactory;)Ljava/util/concurrent/ExecutorService;

    move-result-object v1

    sput-object v1, Lcom/android/systemui/k4/K4RadioCall;->worker:Ljava/util/concurrent/ExecutorService;

    .line 64
    :cond_12
    sget-object v1, Lcom/android/systemui/k4/K4RadioCall;->worker:Ljava/util/concurrent/ExecutorService;
    :try_end_14
    .catchall {:try_start_3 .. :try_end_14} :catchall_16

    monitor-exit v0

    return-object v1

    .line 58
    :catchall_16
    move-exception v1

    :try_start_17
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_17 .. :try_end_18} :catchall_16

    throw v1
.end method

.method static synthetic lambda$create$0(Landroid/content/Context;J)Ljava/lang/String;
    .registers 5

    .line 26
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 27
    const-string v1, "since"

    invoke-virtual {v0, v1, p1, p2}, Landroid/os/Bundle;->putLong(Ljava/lang/String;J)V

    .line 29
    const/4 p1, 0x0

    :try_start_b
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string p2, "com.android.settings.k4radio"

    invoke-virtual {p0, p2}, Landroid/content/ContentResolver;->acquireUnstableContentProviderClient(Ljava/lang/String;)Landroid/content/ContentProviderClient;

    move-result-object p0
    :try_end_15
    .catch Landroid/os/RemoteException; {:try_start_b .. :try_end_15} :catch_39

    .line 30
    const-string p2, "radio"

    if-nez p0, :cond_1b

    move-object v0, p1

    goto :goto_1f

    :cond_1b
    :try_start_1b
    invoke-virtual {p0, p2, p1, v0}, Landroid/content/ContentProviderClient;->call(Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;

    move-result-object v0

    .line 31
    :goto_1f
    if-nez v0, :cond_23

    move-object p2, p1

    goto :goto_27

    :cond_23
    invoke-virtual {v0, p2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2
    :try_end_27
    .catchall {:try_start_1b .. :try_end_27} :catchall_2d

    .line 32
    :goto_27
    if-eqz p0, :cond_2c

    :try_start_29
    invoke-virtual {p0}, Landroid/content/ContentProviderClient;->close()V
    :try_end_2c
    .catch Landroid/os/RemoteException; {:try_start_29 .. :try_end_2c} :catch_39

    .line 31
    :cond_2c
    return-object p2

    .line 29
    :catchall_2d
    move-exception p2

    if-eqz p0, :cond_38

    :try_start_30
    invoke-virtual {p0}, Landroid/content/ContentProviderClient;->close()V
    :try_end_33
    .catchall {:try_start_30 .. :try_end_33} :catchall_34

    goto :goto_38

    :catchall_34
    move-exception p0

    :try_start_35
    invoke-virtual {p2, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_38
    :goto_38
    throw p2
    :try_end_39
    .catch Landroid/os/RemoteException; {:try_start_35 .. :try_end_39} :catch_39

    .line 32
    :catch_39
    move-exception p0

    return-object p1
.end method

.method static synthetic lambda$executor$0(Ljava/lang/Runnable;)Ljava/lang/Thread;
    .registers 3

    .line 60
    new-instance v0, Ljava/lang/Thread;

    const-string v1, "k4radio"

    invoke-direct {v0, p0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 61
    const/4 p0, 0x1

    invoke-virtual {v0, p0}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 62
    return-object v0
.end method
