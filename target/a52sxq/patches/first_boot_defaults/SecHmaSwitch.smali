.class final Lcom/samsung/android/server/util/SecHmaSwitch;
.super Landroid/database/ContentObserver;
.source "SecHmaSwitch.java"

# interfaces
.implements Ljava/lang/Runnable;


# static fields
.field private static final KEY:Ljava/lang/String; = "sec_ext_hma"

.field private static final TAG:Ljava/lang/String; = "SecHmaSwitch"

.field private static final UNKNOWN:I = -0x1

.field private static sStarted:Z


# instance fields
.field private final mResolver:Landroid/content/ContentResolver;


# direct methods
.method private constructor <init>(Landroid/content/ContentResolver;)V
    .registers 3

    .line 29
    invoke-static {}, Lcom/android/internal/os/BackgroundThread;->getHandler()Landroid/os/Handler;

    move-result-object v0

    invoke-direct {p0, v0}, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V

    .line 30
    iput-object p1, p0, Lcom/samsung/android/server/util/SecHmaSwitch;->mResolver:Landroid/content/ContentResolver;

    .line 31
    return-void
.end method

.method static declared-synchronized start(Landroid/content/Context;)V
    .registers 5

    const-class v0, Lcom/samsung/android/server/util/SecHmaSwitch;

    monitor-enter v0

    .line 35
    :try_start_3
    sget-boolean v1, Lcom/samsung/android/server/util/SecHmaSwitch;->sStarted:Z
    :try_end_5
    .catchall {:try_start_3 .. :try_end_5} :catchall_34

    if-nez v1, :cond_32

    if-nez p0, :cond_a

    goto :goto_32

    .line 37
    :cond_a
    :try_start_a
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    .line 38
    new-instance v1, Lcom/samsung/android/server/util/SecHmaSwitch;

    invoke-direct {v1, p0}, Lcom/samsung/android/server/util/SecHmaSwitch;-><init>(Landroid/content/ContentResolver;)V

    .line 40
    const-string v2, "sec_ext_hma"

    invoke-static {v2}, Landroid/provider/Settings$System;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {p0, v2, v3, v1}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 41
    const/4 p0, 0x1

    sput-boolean p0, Lcom/samsung/android/server/util/SecHmaSwitch;->sStarted:Z

    .line 42
    invoke-static {}, Lcom/android/internal/os/BackgroundThread;->getHandler()Landroid/os/Handler;

    move-result-object p0

    invoke-virtual {p0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_27
    .catch Ljava/lang/RuntimeException; {:try_start_a .. :try_end_27} :catch_28
    .catch Ljava/lang/LinkageError; {:try_start_a .. :try_end_27} :catch_28
    .catchall {:try_start_a .. :try_end_27} :catchall_34

    .line 45
    goto :goto_30

    .line 43
    :catch_28
    move-exception p0

    .line 44
    :try_start_29
    const-string v1, "SecHmaSwitch"

    const-string v2, "switch not followed"

    invoke-static {v1, v2, p0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_30
    .catchall {:try_start_29 .. :try_end_30} :catchall_34

    .line 46
    :goto_30
    monitor-exit v0

    return-void

    .line 35
    :cond_32
    :goto_32
    monitor-exit v0

    return-void

    .line 34
    :catchall_34
    move-exception p0

    :try_start_35
    monitor-exit v0
    :try_end_36
    .catchall {:try_start_35 .. :try_end_36} :catchall_34

    throw p0
.end method


# virtual methods
.method public onChange(Z)V
    .registers 2

    .line 50
    invoke-virtual {p0}, Lcom/samsung/android/server/util/SecHmaSwitch;->run()V

    .line 51
    return-void
.end method

.method public run()V
    .registers 5

    .line 56
    const-string v0, "SecHmaSwitch"

    .line 58
    :try_start_2
    iget-object v1, p0, Lcom/samsung/android/server/util/SecHmaSwitch;->mResolver:Landroid/content/ContentResolver;

    const-string v2, "sec_ext_hma"

    const/4 v3, 0x1

    invoke-static {v1, v2, v3}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v1
    :try_end_b
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_b} :catch_12
    .catch Ljava/lang/LinkageError; {:try_start_2 .. :try_end_b} :catch_10

    if-ne v1, v3, :cond_e

    goto :goto_f

    :cond_e
    const/4 v3, 0x0

    .line 61
    :goto_f
    goto :goto_19

    .line 63
    :catch_10
    move-exception v1

    goto :goto_1d

    .line 59
    :catch_12
    move-exception v1

    .line 60
    :try_start_13
    const-string v2, "switch not read"

    invoke-static {v0, v2, v1}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 v3, -0x1

    .line 62
    :goto_19
    invoke-static {v3}, Lcom/samsung/android/core/compat/HideAppListUtils;->setSwitch(I)V
    :try_end_1c
    .catch Ljava/lang/LinkageError; {:try_start_13 .. :try_end_1c} :catch_10

    .line 65
    goto :goto_22

    .line 64
    :goto_1d
    const-string v2, "no Hide My Applist in this build"

    invoke-static {v0, v2, v1}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 66
    :goto_22
    return-void
.end method
