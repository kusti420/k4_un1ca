.class final Lcom/samsung/android/sm/battery/ui/setting/RestrictListFilter$Loads;
.super Landroid/database/ContentObserver;
.source "RestrictListFilter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/android/sm/battery/ui/setting/RestrictListFilter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Loads"
.end annotation


# instance fields
.field private final context:Landroid/content/Context;

.field private count:I

.field private final end:J


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .registers 6

    .line 264
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V

    .line 260
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    const-wide/16 v2, 0xfa0

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/samsung/android/sm/battery/ui/setting/RestrictListFilter$Loads;->end:J

    .line 265
    iput-object p1, p0, Lcom/samsung/android/sm/battery/ui/setting/RestrictListFilter$Loads;->context:Landroid/content/Context;

    .line 267
    :try_start_f
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    const-string v0, "k4_mars_loaded"

    invoke-static {v0}, Landroid/provider/Settings$Global;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1, p0}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V
    :try_end_1d
    .catch Ljava/lang/RuntimeException; {:try_start_f .. :try_end_1d} :catch_1e

    .line 270
    goto :goto_26

    .line 268
    :catch_1e
    move-exception p1

    .line 269
    const-string v0, "RestrictListFilter"

    const-string v1, "not told about MARs loads"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 271
    :goto_26
    return-void
.end method

.method private declared-synchronized count()I
    .registers 2

    monitor-enter p0

    .line 280
    :try_start_1
    iget v0, p0, Lcom/samsung/android/sm/battery/ui/setting/RestrictListFilter$Loads;->count:I
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_5

    monitor-exit p0

    return v0

    .line 280
    :catchall_5
    move-exception v0

    :try_start_6
    monitor-exit p0
    :try_end_7
    .catchall {:try_start_6 .. :try_end_7} :catchall_5

    throw v0
.end method

.method private declared-synchronized next(I)Z
    .registers 7

    monitor-enter p0

    .line 286
    nop

    :goto_2
    const/4 v0, 0x0

    :try_start_3
    iget v1, p0, Lcom/samsung/android/sm/battery/ui/setting/RestrictListFilter$Loads;->count:I

    if-ne v1, p1, :cond_1a

    .line 287
    iget-wide v1, p0, Lcom/samsung/android/sm/battery/ui/setting/RestrictListFilter$Loads;->end:J

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v3
    :try_end_d
    .catch Ljava/lang/InterruptedException; {:try_start_3 .. :try_end_d} :catch_1f
    .catchall {:try_start_3 .. :try_end_d} :catchall_1d

    sub-long/2addr v1, v3

    .line 288
    const-wide/16 v3, 0x0

    cmp-long v3, v1, v3

    if-gtz v3, :cond_16

    monitor-exit p0

    return v0

    .line 289
    :cond_16
    :try_start_16
    invoke-virtual {p0, v1, v2}, Ljava/lang/Object;->wait(J)V
    :try_end_19
    .catch Ljava/lang/InterruptedException; {:try_start_16 .. :try_end_19} :catch_1f
    .catchall {:try_start_16 .. :try_end_19} :catchall_1d

    .line 290
    goto :goto_2

    .line 291
    :cond_1a
    monitor-exit p0

    const/4 p1, 0x1

    return p1

    .line 285
    :catchall_1d
    move-exception p1

    goto :goto_29

    .line 292
    :catch_1f
    move-exception p1

    .line 293
    :try_start_20
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Thread;->interrupt()V
    :try_end_27
    .catchall {:try_start_20 .. :try_end_27} :catchall_1d

    .line 294
    monitor-exit p0

    return v0

    .line 285
    :goto_29
    :try_start_29
    monitor-exit p0
    :try_end_2a
    .catchall {:try_start_29 .. :try_end_2a} :catchall_1d

    throw p1
.end method


# virtual methods
.method close()V
    .registers 4

    .line 308
    :try_start_0
    iget-object v0, p0, Lcom/samsung/android/sm/battery/ui/setting/RestrictListFilter$Loads;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/content/ContentResolver;->unregisterContentObserver(Landroid/database/ContentObserver;)V
    :try_end_9
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_9} :catch_a

    .line 311
    goto :goto_12

    .line 309
    :catch_a
    move-exception v0

    .line 310
    const-string v1, "RestrictListFilter"

    const-string v2, "observer"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 312
    :goto_12
    return-void
.end method

.method public declared-synchronized onChange(Z)V
    .registers 2

    monitor-enter p0

    .line 275
    :try_start_1
    iget p1, p0, Lcom/samsung/android/sm/battery/ui/setting/RestrictListFilter$Loads;->count:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcom/samsung/android/sm/battery/ui/setting/RestrictListFilter$Loads;->count:I

    .line 276
    invoke-virtual {p0}, Ljava/lang/Object;->notifyAll()V
    :try_end_a
    .catchall {:try_start_1 .. :try_end_a} :catchall_c

    .line 277
    monitor-exit p0

    return-void

    .line 274
    :catchall_c
    move-exception p1

    :try_start_d
    monitor-exit p0
    :try_end_e
    .catchall {:try_start_d .. :try_end_e} :catchall_c

    throw p1
.end method

.method track(Lcom/samsung/android/sdhms/SemAppRestrictionManager;Lkc/d;)Z
    .registers 6

    .line 300
    nop

    :goto_1
    invoke-direct {p0}, Lcom/samsung/android/sm/battery/ui/setting/RestrictListFilter$Loads;->count()I

    move-result v0

    .line 301
    iget-object v1, p2, Lkc/d;->a:Ljava/lang/String;

    iget v2, p2, Lkc/d;->c:I

    invoke-static {p1, v1, v2}, Lcom/samsung/android/sm/battery/ui/setting/RestrictListFilter;->isTracked(Lcom/samsung/android/sdhms/SemAppRestrictionManager;Ljava/lang/String;I)Z

    move-result v1

    if-eqz v1, :cond_11

    const/4 p1, 0x1

    return p1

    .line 302
    :cond_11
    invoke-direct {p0, v0}, Lcom/samsung/android/sm/battery/ui/setting/RestrictListFilter$Loads;->next(I)Z

    move-result v0

    if-nez v0, :cond_20

    iget-object v0, p2, Lkc/d;->a:Ljava/lang/String;

    iget p2, p2, Lkc/d;->c:I

    invoke-static {p1, v0, p2}, Lcom/samsung/android/sm/battery/ui/setting/RestrictListFilter;->isTracked(Lcom/samsung/android/sdhms/SemAppRestrictionManager;Ljava/lang/String;I)Z

    move-result p1

    return p1

    .line 303
    :cond_20
    goto :goto_1
.end method
