.class final Lcom/android/systemui/k4/K4Steps;
.super Ljava/lang/Object;
.source "K4Steps.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/systemui/k4/K4Steps$Task;,
        Lcom/android/systemui/k4/K4Steps$Calls;
    }
.end annotation


# static fields
.field private static final CAMERA:Ljava/lang/String; = "com.sec.android.app.camera"

.field private static final PUSH_AFTER:I = 0x190

.field private static ring:Lcom/android/systemui/k4/K4Persist;


# instance fields
.field private asleep:J

.field private final cleanup:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/Runnable;",
            ">;"
        }
    .end annotation
.end field

.field private final context:Landroid/content/Context;

.field private final lines:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Runnable;",
            ">;"
        }
    .end annotation
.end field

.field private live:Z

.field private final main:Landroid/os/Handler;

.field private final map:Lcom/android/systemui/k4/K4StepMap;

.field private final receiver:Landroid/content/BroadcastReceiver;

.field private saving:Z

.field private final send:Ljava/lang/Runnable;

.field private final sessions:Landroid/content/pm/PackageInstaller$SessionCallback;

.field private unsent:I


# direct methods
.method public static synthetic $r8$lambda$ScrzclikXYJce4nzQK4ciLeCjUE(Lcom/android/systemui/k4/K4Steps;JLjava/lang/String;Ljava/lang/String;)V
    .registers 5

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/systemui/k4/K4Steps;->line(JLjava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetlive(Lcom/android/systemui/k4/K4Steps;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/android/systemui/k4/K4Steps;->live:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmap(Lcom/android/systemui/k4/K4Steps;)Lcom/android/systemui/k4/K4StepMap;
    .registers 1

    iget-object p0, p0, Lcom/android/systemui/k4/K4Steps;->map:Lcom/android/systemui/k4/K4StepMap;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mclock(Lcom/android/systemui/k4/K4Steps;J)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/android/systemui/k4/K4Steps;->clock(J)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mline(Lcom/android/systemui/k4/K4Steps;JLjava/lang/String;Ljava/lang/String;)V
    .registers 5

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/systemui/k4/K4Steps;->line(JLjava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mpart(Lcom/android/systemui/k4/K4Steps;Lcom/android/systemui/k4/K4Steps$Task;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/android/systemui/k4/K4Steps;->part(Lcom/android/systemui/k4/K4Steps$Task;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msave(Lcom/android/systemui/k4/K4Steps;)V
    .registers 1

    invoke-direct {p0}, Lcom/android/systemui/k4/K4Steps;->save()V

    return-void
.end method

.method static bridge synthetic -$$Nest$msims(Lcom/android/systemui/k4/K4Steps;)V
    .registers 1

    invoke-direct {p0}, Lcom/android/systemui/k4/K4Steps;->sims()V

    return-void
.end method

.method constructor <init>(Landroid/content/Context;)V
    .registers 4

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 35
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/android/systemui/k4/K4Steps;->main:Landroid/os/Handler;

    .line 36
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/systemui/k4/K4Steps;->cleanup:Ljava/util/ArrayList;

    .line 37
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/android/systemui/k4/K4Steps;->lines:Ljava/util/HashMap;

    .line 38
    new-instance v0, Lcom/android/systemui/k4/K4StepMap;

    new-instance v1, Lcom/android/systemui/k4/K4Steps$$ExternalSyntheticLambda7;

    invoke-direct {v1, p0}, Lcom/android/systemui/k4/K4Steps$$ExternalSyntheticLambda7;-><init>(Lcom/android/systemui/k4/K4Steps;)V

    invoke-direct {v0, v1}, Lcom/android/systemui/k4/K4StepMap;-><init>(Lcom/android/systemui/k4/K4StepMap$Sink;)V

    iput-object v0, p0, Lcom/android/systemui/k4/K4Steps;->map:Lcom/android/systemui/k4/K4StepMap;

    .line 196
    new-instance v0, Lcom/android/systemui/k4/K4Steps$2;

    invoke-direct {v0, p0}, Lcom/android/systemui/k4/K4Steps$2;-><init>(Lcom/android/systemui/k4/K4Steps;)V

    iput-object v0, p0, Lcom/android/systemui/k4/K4Steps;->sessions:Landroid/content/pm/PackageInstaller$SessionCallback;

    .line 204
    new-instance v0, Lcom/android/systemui/k4/K4Steps$3;

    invoke-direct {v0, p0}, Lcom/android/systemui/k4/K4Steps$3;-><init>(Lcom/android/systemui/k4/K4Steps;)V

    iput-object v0, p0, Lcom/android/systemui/k4/K4Steps;->receiver:Landroid/content/BroadcastReceiver;

    .line 44
    iput-object p1, p0, Lcom/android/systemui/k4/K4Steps;->context:Landroid/content/Context;

    .line 45
    new-instance v0, Lcom/android/systemui/k4/K4Steps$$ExternalSyntheticLambda8;

    invoke-direct {v0, p1}, Lcom/android/systemui/k4/K4Steps$$ExternalSyntheticLambda8;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/android/systemui/k4/K4Steps;->send:Ljava/lang/Runnable;

    .line 46
    return-void
.end method

.method static clear(Landroid/content/Context;)V
    .registers 1

    .line 101
    invoke-static {p0}, Lcom/android/systemui/k4/K4Steps;->ring(Landroid/content/Context;)Lcom/android/systemui/k4/K4Persist;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/systemui/k4/K4Persist;->clear()V

    return-void
.end method

.method private clock(J)V
    .registers 7

    .line 65
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x0

    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    const/16 v2, 0x24

    invoke-static {v0, v1, v2}, Ljava/lang/Long;->toString(JI)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "clock_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "mark"

    invoke-direct {p0, p1, p2, v1, v0}, Lcom/android/systemui/k4/K4Steps;->put(JLjava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static journal(Landroid/content/Context;)Ljava/util/function/Supplier;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/function/Supplier<",
            "Landroid/os/Bundle;",
            ">;"
        }
    .end annotation

    .line 87
    new-instance v0, Lcom/android/systemui/k4/K4Steps$$ExternalSyntheticLambda13;

    invoke-direct {v0, p0}, Lcom/android/systemui/k4/K4Steps$$ExternalSyntheticLambda13;-><init>(Landroid/content/Context;)V

    return-object v0
.end method

.method static synthetic lambda$journal$0(Landroid/content/Context;)Landroid/os/Bundle;
    .registers 5

    .line 88
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 89
    invoke-static {p0}, Lcom/android/systemui/k4/K4Steps;->ring(Landroid/content/Context;)Lcom/android/systemui/k4/K4Persist;

    move-result-object p0

    .line 90
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    const/4 v3, 0x1

    invoke-virtual {p0, v1, v2, v3}, Lcom/android/systemui/k4/K4Persist;->flush(JZ)Z

    .line 91
    invoke-virtual {p0}, Lcom/android/systemui/k4/K4Persist;->ready()Z

    move-result v1

    if-eqz v1, :cond_32

    .line 92
    const-string v1, "paths"

    invoke-virtual {p0}, Lcom/android/systemui/k4/K4Persist;->current()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 93
    const-string v1, "paths_previous"

    invoke-virtual {p0}, Lcom/android/systemui/k4/K4Persist;->previous()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 94
    const-string v1, "paths_previous_start"

    invoke-virtual {p0}, Lcom/android/systemui/k4/K4Persist;->previousStart()J

    move-result-wide v2

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Bundle;->putLong(Ljava/lang/String;J)V

    .line 96
    :cond_32
    const-string v1, "paths_lost"

    invoke-virtual {p0}, Lcom/android/systemui/k4/K4Persist;->lost()I

    move-result p0

    invoke-virtual {v0, v1, p0}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 97
    return-object v0
.end method

.method static synthetic lambda$new$0(Landroid/content/Context;)V
    .registers 2

    .line 45
    invoke-static {p0}, Lcom/android/systemui/k4/K4Steps;->journal(Landroid/content/Context;)Ljava/util/function/Supplier;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/android/systemui/k4/K4RadioCall;->path(Landroid/content/Context;Ljava/util/function/Supplier;)V

    return-void
.end method

.method static synthetic lambda$sims$1(Landroid/telephony/TelephonyManager;Lcom/android/systemui/k4/K4Steps$Calls;)V
    .registers 2

    .line 192
    invoke-virtual {p0, p1}, Landroid/telephony/TelephonyManager;->unregisterTelephonyCallback(Landroid/telephony/TelephonyCallback;)V

    return-void
.end method

.method static synthetic lambda$start$10(Landroid/app/AppOpsManager;Landroid/app/AppOpsManager$OnOpActiveChangedListener;)V
    .registers 2

    .line 147
    invoke-virtual {p0, p1}, Landroid/app/AppOpsManager;->stopWatchingActive(Landroid/app/AppOpsManager$OnOpActiveChangedListener;)V

    return-void
.end method

.method static synthetic lambda$start$12(Landroid/telephony/SubscriptionManager;Landroid/telephony/SubscriptionManager$OnSubscriptionsChangedListener;)V
    .registers 2

    .line 155
    invoke-virtual {p0, p1}, Landroid/telephony/SubscriptionManager;->removeOnSubscriptionsChangedListener(Landroid/telephony/SubscriptionManager$OnSubscriptionsChangedListener;)V

    return-void
.end method

.method static synthetic lambda$start$5(Landroid/media/AudioManager;Landroid/media/AudioManager$OnModeChangedListener;)V
    .registers 2

    .line 134
    invoke-virtual {p0, p1}, Landroid/media/AudioManager;->removeOnModeChangedListener(Landroid/media/AudioManager$OnModeChangedListener;)V

    return-void
.end method

.method private line(JLjava/lang/String;Ljava/lang/String;)V
    .registers 11

    .line 54
    iget-boolean v0, p0, Lcom/android/systemui/k4/K4Steps;->live:Z

    if-nez v0, :cond_5

    return-void

    .line 55
    :cond_5
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    sub-long/2addr v0, v2

    .line 57
    iget-wide v2, p0, Lcom/android/systemui/k4/K4Steps;->asleep:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x3e8

    cmp-long v2, v2, v4

    if-ltz v2, :cond_38

    iput-wide v0, p0, Lcom/android/systemui/k4/K4Steps;->asleep:J

    const/16 v2, 0x24

    invoke-static {v0, v1, v2}, Ljava/lang/Long;->toString(JI)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "sleep_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "mark"

    invoke-direct {p0, p1, p2, v1, v0}, Lcom/android/systemui/k4/K4Steps;->put(JLjava/lang/String;Ljava/lang/String;)V

    .line 59
    :cond_38
    iget v0, p0, Lcom/android/systemui/k4/K4Steps;->unsent:I

    if-nez v0, :cond_3f

    invoke-direct {p0, p1, p2}, Lcom/android/systemui/k4/K4Steps;->clock(J)V

    .line 60
    :cond_3f
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/systemui/k4/K4Steps;->put(JLjava/lang/String;Ljava/lang/String;)V

    .line 61
    iget p1, p0, Lcom/android/systemui/k4/K4Steps;->unsent:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcom/android/systemui/k4/K4Steps;->unsent:I

    const/16 p2, 0x190

    if-lt p1, p2, :cond_50

    invoke-direct {p0, v4, v5}, Lcom/android/systemui/k4/K4Steps;->push(J)V

    goto :goto_53

    .line 62
    :cond_50
    invoke-direct {p0}, Lcom/android/systemui/k4/K4Steps;->save()V

    .line 63
    :goto_53
    return-void
.end method

.method private part(Lcom/android/systemui/k4/K4Steps$Task;)V
    .registers 3

    .line 106
    :try_start_0
    invoke-interface {p1}, Lcom/android/systemui/k4/K4Steps$Task;->run()V
    :try_end_3
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_3} :catch_4
    .catch Ljava/lang/LinkageError; {:try_start_0 .. :try_end_3} :catch_4

    .line 107
    goto :goto_c

    :catch_4
    move-exception p1

    const-string p1, "K4Steps"

    const-string v0, "A step source is unavailable"

    invoke-static {p1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 108
    :goto_c
    return-void
.end method

.method private push(J)V
    .registers 5

    .line 80
    const/4 v0, 0x0

    iput v0, p0, Lcom/android/systemui/k4/K4Steps;->unsent:I

    .line 81
    iget-object v0, p0, Lcom/android/systemui/k4/K4Steps;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/android/systemui/k4/K4Steps;->send:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 82
    iget-object v0, p0, Lcom/android/systemui/k4/K4Steps;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/android/systemui/k4/K4Steps;->send:Ljava/lang/Runnable;

    invoke-virtual {v0, v1, p1, p2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 83
    return-void
.end method

.method private put(JLjava/lang/String;Ljava/lang/String;)V
    .registers 7

    .line 67
    iget-object v0, p0, Lcom/android/systemui/k4/K4Steps;->context:Landroid/content/Context;

    invoke-static {v0}, Lcom/android/systemui/k4/K4Steps;->ring(Landroid/content/Context;)Lcom/android/systemui/k4/K4Persist;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "\t"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "\tunknown\n"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/android/systemui/k4/K4Persist;->append(Ljava/lang/String;)V

    .line 68
    return-void
.end method

.method private static declared-synchronized ring(Landroid/content/Context;)Lcom/android/systemui/k4/K4Persist;
    .registers 5

    const-class v0, Lcom/android/systemui/k4/K4Steps;

    monitor-enter v0

    .line 49
    :try_start_3
    sget-object v1, Lcom/android/systemui/k4/K4Steps;->ring:Lcom/android/systemui/k4/K4Persist;

    if-nez v1, :cond_1b

    new-instance v1, Lcom/android/systemui/k4/K4Persist;

    new-instance v2, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p0

    const-string v3, "k4paths"

    invoke-direct {v2, p0, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const/high16 p0, 0x10000

    invoke-direct {v1, v2, p0}, Lcom/android/systemui/k4/K4Persist;-><init>(Ljava/io/File;I)V

    sput-object v1, Lcom/android/systemui/k4/K4Steps;->ring:Lcom/android/systemui/k4/K4Persist;

    .line 50
    :cond_1b
    sget-object p0, Lcom/android/systemui/k4/K4Steps;->ring:Lcom/android/systemui/k4/K4Persist;
    :try_end_1d
    .catchall {:try_start_3 .. :try_end_1d} :catchall_1f

    monitor-exit v0

    return-object p0

    .line 48
    :catchall_1f
    move-exception p0

    :try_start_20
    monitor-exit v0
    :try_end_21
    .catchall {:try_start_20 .. :try_end_21} :catchall_1f

    throw p0
.end method

.method private save()V
    .registers 5

    .line 71
    iget-boolean v0, p0, Lcom/android/systemui/k4/K4Steps;->saving:Z

    if-eqz v0, :cond_5

    return-void

    .line 72
    :cond_5
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/android/systemui/k4/K4Steps;->saving:Z

    .line 74
    iget-object v0, p0, Lcom/android/systemui/k4/K4Steps;->main:Landroid/os/Handler;

    new-instance v1, Lcom/android/systemui/k4/K4Steps$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/android/systemui/k4/K4Steps$$ExternalSyntheticLambda0;-><init>(Lcom/android/systemui/k4/K4Steps;)V

    const-wide/16 v2, 0x7d0

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 75
    return-void
.end method

.method private sims()V
    .registers 7

    .line 178
    iget-object v0, p0, Lcom/android/systemui/k4/K4Steps;->context:Landroid/content/Context;

    const-class v1, Landroid/telephony/SubscriptionManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/SubscriptionManager;

    invoke-virtual {v0}, Landroid/telephony/SubscriptionManager;->getActiveSubscriptionInfoList()Ljava/util/List;

    move-result-object v0

    .line 179
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    .line 180
    if-eqz v0, :cond_31

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_19
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_31

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/telephony/SubscriptionInfo;

    invoke-virtual {v2}, Landroid/telephony/SubscriptionInfo;->getSubscriptionId()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    goto :goto_19

    .line 181
    :cond_31
    new-instance v0, Ljava/util/ArrayList;

    iget-object v2, p0, Lcom/android/systemui/k4/K4Steps;->lines:Ljava/util/HashMap;

    invoke-virtual {v2}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_40
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_6f

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v1, v2}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_6e

    .line 182
    iget-object v3, p0, Lcom/android/systemui/k4/K4Steps;->lines:Ljava/util/HashMap;

    invoke-virtual {v3, v2}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Runnable;

    invoke-static {v3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v4, Lcom/android/systemui/k4/K4Steps$$ExternalSyntheticLambda2;

    invoke-direct {v4, v3}, Lcom/android/systemui/k4/K4Steps$$ExternalSyntheticLambda2;-><init>(Ljava/lang/Runnable;)V

    invoke-direct {p0, v4}, Lcom/android/systemui/k4/K4Steps;->part(Lcom/android/systemui/k4/K4Steps$Task;)V

    .line 183
    iget-object v3, p0, Lcom/android/systemui/k4/K4Steps;->map:Lcom/android/systemui/k4/K4StepMap;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    invoke-virtual {v3, v2, v4, v5}, Lcom/android/systemui/k4/K4StepMap;->gone(Ljava/lang/Object;J)V

    .line 181
    :cond_6e
    goto :goto_40

    .line 185
    :cond_6f
    invoke-virtual {v1}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_73
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_c0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 186
    iget-object v2, p0, Lcom/android/systemui/k4/K4Steps;->lines:Ljava/util/HashMap;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_90

    goto :goto_73

    .line 187
    :cond_90
    iget-object v2, p0, Lcom/android/systemui/k4/K4Steps;->context:Landroid/content/Context;

    const-class v3, Landroid/telephony/TelephonyManager;

    invoke-virtual {v2, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/telephony/TelephonyManager;

    invoke-virtual {v2, v1}, Landroid/telephony/TelephonyManager;->createForSubscriptionId(I)Landroid/telephony/TelephonyManager;

    move-result-object v2

    .line 188
    new-instance v3, Lcom/android/systemui/k4/K4Steps$Calls;

    new-instance v4, Lcom/android/systemui/k4/K4Steps$$ExternalSyntheticLambda5;

    invoke-direct {v4, p0, v1}, Lcom/android/systemui/k4/K4Steps$$ExternalSyntheticLambda5;-><init>(Lcom/android/systemui/k4/K4Steps;I)V

    invoke-direct {v3, v4}, Lcom/android/systemui/k4/K4Steps$Calls;-><init>(Ljava/util/function/Consumer;)V

    .line 191
    iget-object v4, p0, Lcom/android/systemui/k4/K4Steps;->context:Landroid/content/Context;

    invoke-virtual {v4}, Landroid/content/Context;->getMainExecutor()Ljava/util/concurrent/Executor;

    move-result-object v4

    invoke-virtual {v2, v4, v3}, Landroid/telephony/TelephonyManager;->registerTelephonyCallback(Ljava/util/concurrent/Executor;Landroid/telephony/TelephonyCallback;)V

    .line 192
    iget-object v4, p0, Lcom/android/systemui/k4/K4Steps;->lines:Ljava/util/HashMap;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    new-instance v5, Lcom/android/systemui/k4/K4Steps$$ExternalSyntheticLambda6;

    invoke-direct {v5, v2, v3}, Lcom/android/systemui/k4/K4Steps$$ExternalSyntheticLambda6;-><init>(Landroid/telephony/TelephonyManager;Lcom/android/systemui/k4/K4Steps$Calls;)V

    invoke-virtual {v4, v1, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 193
    goto :goto_73

    .line 194
    :cond_c0
    return-void
.end method


# virtual methods
.method synthetic lambda$save$0$com-android-systemui-k4-K4Steps()V
    .registers 2

    .line 74
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/systemui/k4/K4Steps;->saving:Z

    new-instance v0, Lcom/android/systemui/k4/K4Steps$$ExternalSyntheticLambda21;

    invoke-direct {v0, p0}, Lcom/android/systemui/k4/K4Steps$$ExternalSyntheticLambda21;-><init>(Lcom/android/systemui/k4/K4Steps;)V

    invoke-static {v0}, Lcom/android/systemui/k4/K4RadioCall;->run(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$save$1$com-android-systemui-k4-K4Steps()V
    .registers 5

    .line 74
    iget-object v0, p0, Lcom/android/systemui/k4/K4Steps;->context:Landroid/content/Context;

    invoke-static {v0}, Lcom/android/systemui/k4/K4Steps;->ring(Landroid/content/Context;)Lcom/android/systemui/k4/K4Persist;

    move-result-object v0

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    const/4 v3, 0x1

    invoke-virtual {v0, v1, v2, v3}, Lcom/android/systemui/k4/K4Persist;->flush(JZ)Z

    return-void
.end method

.method synthetic lambda$sims$0$com-android-systemui-k4-K4Steps(ILandroid/telephony/PreciseCallState;)V
    .registers 11

    .line 189
    iget-boolean v0, p0, Lcom/android/systemui/k4/K4Steps;->live:Z

    if-eqz v0, :cond_1d

    iget-object v1, p0, Lcom/android/systemui/k4/K4Steps;->map:Lcom/android/systemui/k4/K4StepMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {p2}, Landroid/telephony/PreciseCallState;->getForegroundCallState()I

    move-result v3

    invoke-virtual {p2}, Landroid/telephony/PreciseCallState;->getRingingCallState()I

    move-result v4

    invoke-virtual {p2}, Landroid/telephony/PreciseCallState;->getBackgroundCallState()I

    move-result v5

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v6

    invoke-virtual/range {v1 .. v7}, Lcom/android/systemui/k4/K4StepMap;->call(Ljava/lang/Object;IIIJ)V

    .line 190
    :cond_1d
    return-void
.end method

.method synthetic lambda$start$0$com-android-systemui-k4-K4Steps()V
    .registers 7

    .line 114
    iget-object v0, p0, Lcom/android/systemui/k4/K4Steps;->context:Landroid/content/Context;

    invoke-static {v0}, Lcom/android/systemui/k4/K4Steps;->ring(Landroid/content/Context;)Lcom/android/systemui/k4/K4Persist;

    move-result-object v0

    invoke-static {}, Lcom/android/systemui/k4/K4Persist;->bootId()Ljava/lang/String;

    move-result-object v1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    sub-long/2addr v2, v4

    const-wide/16 v4, 0x3e8

    div-long/2addr v2, v4

    invoke-virtual {v0, v1, v2, v3}, Lcom/android/systemui/k4/K4Persist;->open(Ljava/lang/String;J)Ljava/lang/String;

    return-void
.end method

.method synthetic lambda$start$1$com-android-systemui-k4-K4Steps()V
    .registers 5

    .line 117
    new-instance v0, Landroid/content/IntentFilter;

    const-string v1, "android.intent.action.USER_PRESENT"

    invoke-direct {v0, v1}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 118
    const-string v1, "android.intent.action.USER_SWITCHED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 119
    const-string v1, "android.intent.action.TIME_SET"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 120
    const-string v1, "android.net.wifi.STATE_CHANGE"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 121
    const-string v1, "android.net.wifi.WIFI_STATE_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 122
    const-string v1, "android.bluetooth.adapter.action.STATE_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 123
    const-string v1, "android.nfc.action.ADAPTER_STATE_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 124
    const-string v1, "android.bluetooth.a2dp.profile.action.CONNECTION_STATE_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 125
    const-string v1, "android.bluetooth.headset.profile.action.CONNECTION_STATE_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 127
    iget-object v1, p0, Lcom/android/systemui/k4/K4Steps;->context:Landroid/content/Context;

    iget-object v2, p0, Lcom/android/systemui/k4/K4Steps;->receiver:Landroid/content/BroadcastReceiver;

    const/4 v3, 0x2

    invoke-virtual {v1, v2, v0, v3}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;

    .line 128
    iget-object v0, p0, Lcom/android/systemui/k4/K4Steps;->cleanup:Ljava/util/ArrayList;

    new-instance v1, Lcom/android/systemui/k4/K4Steps$$ExternalSyntheticLambda14;

    invoke-direct {v1, p0}, Lcom/android/systemui/k4/K4Steps$$ExternalSyntheticLambda14;-><init>(Lcom/android/systemui/k4/K4Steps;)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 129
    return-void
.end method

.method synthetic lambda$start$11$com-android-systemui-k4-K4Steps()V
    .registers 5

    .line 150
    iget-object v0, p0, Lcom/android/systemui/k4/K4Steps;->context:Landroid/content/Context;

    const-class v1, Landroid/telephony/SubscriptionManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/SubscriptionManager;

    .line 151
    new-instance v1, Lcom/android/systemui/k4/K4Steps$1;

    invoke-direct {v1, p0}, Lcom/android/systemui/k4/K4Steps$1;-><init>(Lcom/android/systemui/k4/K4Steps;)V

    .line 154
    iget-object v2, p0, Lcom/android/systemui/k4/K4Steps;->context:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getMainExecutor()Ljava/util/concurrent/Executor;

    move-result-object v2

    invoke-virtual {v0, v2, v1}, Landroid/telephony/SubscriptionManager;->addOnSubscriptionsChangedListener(Ljava/util/concurrent/Executor;Landroid/telephony/SubscriptionManager$OnSubscriptionsChangedListener;)V

    .line 155
    iget-object v2, p0, Lcom/android/systemui/k4/K4Steps;->cleanup:Ljava/util/ArrayList;

    new-instance v3, Lcom/android/systemui/k4/K4Steps$$ExternalSyntheticLambda1;

    invoke-direct {v3, v0, v1}, Lcom/android/systemui/k4/K4Steps$$ExternalSyntheticLambda1;-><init>(Landroid/telephony/SubscriptionManager;Landroid/telephony/SubscriptionManager$OnSubscriptionsChangedListener;)V

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 156
    return-void
.end method

.method synthetic lambda$start$2$com-android-systemui-k4-K4Steps()V
    .registers 3

    .line 128
    iget-object v0, p0, Lcom/android/systemui/k4/K4Steps;->context:Landroid/content/Context;

    iget-object v1, p0, Lcom/android/systemui/k4/K4Steps;->receiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    return-void
.end method

.method synthetic lambda$start$3$com-android-systemui-k4-K4Steps()V
    .registers 5

    .line 131
    iget-object v0, p0, Lcom/android/systemui/k4/K4Steps;->context:Landroid/content/Context;

    const-class v1, Landroid/media/AudioManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/AudioManager;

    .line 132
    new-instance v1, Lcom/android/systemui/k4/K4Steps$$ExternalSyntheticLambda9;

    invoke-direct {v1, p0}, Lcom/android/systemui/k4/K4Steps$$ExternalSyntheticLambda9;-><init>(Lcom/android/systemui/k4/K4Steps;)V

    .line 133
    iget-object v2, p0, Lcom/android/systemui/k4/K4Steps;->context:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getMainExecutor()Ljava/util/concurrent/Executor;

    move-result-object v2

    invoke-virtual {v0, v2, v1}, Landroid/media/AudioManager;->addOnModeChangedListener(Ljava/util/concurrent/Executor;Landroid/media/AudioManager$OnModeChangedListener;)V

    .line 134
    iget-object v2, p0, Lcom/android/systemui/k4/K4Steps;->cleanup:Ljava/util/ArrayList;

    new-instance v3, Lcom/android/systemui/k4/K4Steps$$ExternalSyntheticLambda10;

    invoke-direct {v3, v0, v1}, Lcom/android/systemui/k4/K4Steps$$ExternalSyntheticLambda10;-><init>(Landroid/media/AudioManager;Landroid/media/AudioManager$OnModeChangedListener;)V

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 135
    return-void
.end method

.method synthetic lambda$start$4$com-android-systemui-k4-K4Steps(I)V
    .registers 5

    .line 132
    iget-boolean v0, p0, Lcom/android/systemui/k4/K4Steps;->live:Z

    if-eqz v0, :cond_d

    iget-object v0, p0, Lcom/android/systemui/k4/K4Steps;->map:Lcom/android/systemui/k4/K4StepMap;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    invoke-virtual {v0, p1, v1, v2}, Lcom/android/systemui/k4/K4StepMap;->audio(IJ)V

    :cond_d
    return-void
.end method

.method synthetic lambda$start$6$com-android-systemui-k4-K4Steps()V
    .registers 4

    .line 137
    iget-object v0, p0, Lcom/android/systemui/k4/K4Steps;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/pm/PackageManager;->getPackageInstaller()Landroid/content/pm/PackageInstaller;

    move-result-object v0

    .line 138
    iget-object v1, p0, Lcom/android/systemui/k4/K4Steps;->sessions:Landroid/content/pm/PackageInstaller$SessionCallback;

    iget-object v2, p0, Lcom/android/systemui/k4/K4Steps;->main:Landroid/os/Handler;

    invoke-virtual {v0, v1, v2}, Landroid/content/pm/PackageInstaller;->registerSessionCallback(Landroid/content/pm/PackageInstaller$SessionCallback;Landroid/os/Handler;)V

    .line 139
    iget-object v1, p0, Lcom/android/systemui/k4/K4Steps;->cleanup:Ljava/util/ArrayList;

    new-instance v2, Lcom/android/systemui/k4/K4Steps$$ExternalSyntheticLambda4;

    invoke-direct {v2, p0, v0}, Lcom/android/systemui/k4/K4Steps$$ExternalSyntheticLambda4;-><init>(Lcom/android/systemui/k4/K4Steps;Landroid/content/pm/PackageInstaller;)V

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 140
    return-void
.end method

.method synthetic lambda$start$7$com-android-systemui-k4-K4Steps(Landroid/content/pm/PackageInstaller;)V
    .registers 3

    .line 139
    iget-object v0, p0, Lcom/android/systemui/k4/K4Steps;->sessions:Landroid/content/pm/PackageInstaller$SessionCallback;

    invoke-virtual {p1, v0}, Landroid/content/pm/PackageInstaller;->unregisterSessionCallback(Landroid/content/pm/PackageInstaller$SessionCallback;)V

    return-void
.end method

.method synthetic lambda$start$8$com-android-systemui-k4-K4Steps()V
    .registers 5

    .line 142
    iget-object v0, p0, Lcom/android/systemui/k4/K4Steps;->context:Landroid/content/Context;

    const-class v1, Landroid/app/AppOpsManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/AppOpsManager;

    .line 143
    new-instance v1, Lcom/android/systemui/k4/K4Steps$$ExternalSyntheticLambda11;

    invoke-direct {v1, p0}, Lcom/android/systemui/k4/K4Steps$$ExternalSyntheticLambda11;-><init>(Lcom/android/systemui/k4/K4Steps;)V

    .line 146
    const-string v2, "android:camera"

    filled-new-array {v2}, [Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/android/systemui/k4/K4Steps;->context:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getMainExecutor()Ljava/util/concurrent/Executor;

    move-result-object v3

    invoke-virtual {v0, v2, v3, v1}, Landroid/app/AppOpsManager;->startWatchingActive([Ljava/lang/String;Ljava/util/concurrent/Executor;Landroid/app/AppOpsManager$OnOpActiveChangedListener;)V

    .line 147
    iget-object v2, p0, Lcom/android/systemui/k4/K4Steps;->cleanup:Ljava/util/ArrayList;

    new-instance v3, Lcom/android/systemui/k4/K4Steps$$ExternalSyntheticLambda12;

    invoke-direct {v3, v0, v1}, Lcom/android/systemui/k4/K4Steps$$ExternalSyntheticLambda12;-><init>(Landroid/app/AppOpsManager;Landroid/app/AppOpsManager$OnOpActiveChangedListener;)V

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 148
    return-void
.end method

.method synthetic lambda$start$9$com-android-systemui-k4-K4Steps(Ljava/lang/String;ILjava/lang/String;Z)V
    .registers 5

    .line 144
    iget-boolean p1, p0, Lcom/android/systemui/k4/K4Steps;->live:Z

    if-eqz p1, :cond_13

    const-string p1, "com.sec.android.app.camera"

    invoke-virtual {p1, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_13

    if-nez p4, :cond_13

    const-wide/16 p1, 0x5dc

    invoke-direct {p0, p1, p2}, Lcom/android/systemui/k4/K4Steps;->push(J)V

    .line 145
    :cond_13
    return-void
.end method

.method synthetic lambda$stop$0$com-android-systemui-k4-K4Steps()V
    .registers 5

    .line 168
    iget-object v0, p0, Lcom/android/systemui/k4/K4Steps;->context:Landroid/content/Context;

    invoke-static {v0}, Lcom/android/systemui/k4/K4Steps;->ring(Landroid/content/Context;)Lcom/android/systemui/k4/K4Persist;

    move-result-object v0

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    const/4 v3, 0x1

    invoke-virtual {v0, v1, v2, v3}, Lcom/android/systemui/k4/K4Persist;->flush(JZ)Z

    return-void
.end method

.method start()V
    .registers 6

    .line 111
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/android/systemui/k4/K4Steps;->live:Z

    .line 112
    iget-object v0, p0, Lcom/android/systemui/k4/K4Steps;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "boot_count"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    .line 113
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    .line 114
    new-instance v1, Lcom/android/systemui/k4/K4Steps$$ExternalSyntheticLambda15;

    invoke-direct {v1, p0}, Lcom/android/systemui/k4/K4Steps$$ExternalSyntheticLambda15;-><init>(Lcom/android/systemui/k4/K4Steps;)V

    invoke-static {v1}, Lcom/android/systemui/k4/K4RadioCall;->run(Ljava/lang/Runnable;)V

    .line 115
    invoke-static {v0, v2}, Ljava/lang/Math;->max(II)I

    move-result v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "begin_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "mark"

    invoke-direct {p0, v3, v4, v1, v0}, Lcom/android/systemui/k4/K4Steps;->line(JLjava/lang/String;Ljava/lang/String;)V

    .line 116
    new-instance v0, Lcom/android/systemui/k4/K4Steps$$ExternalSyntheticLambda16;

    invoke-direct {v0, p0}, Lcom/android/systemui/k4/K4Steps$$ExternalSyntheticLambda16;-><init>(Lcom/android/systemui/k4/K4Steps;)V

    invoke-direct {p0, v0}, Lcom/android/systemui/k4/K4Steps;->part(Lcom/android/systemui/k4/K4Steps$Task;)V

    .line 130
    new-instance v0, Lcom/android/systemui/k4/K4Steps$$ExternalSyntheticLambda17;

    invoke-direct {v0, p0}, Lcom/android/systemui/k4/K4Steps$$ExternalSyntheticLambda17;-><init>(Lcom/android/systemui/k4/K4Steps;)V

    invoke-direct {p0, v0}, Lcom/android/systemui/k4/K4Steps;->part(Lcom/android/systemui/k4/K4Steps$Task;)V

    .line 136
    new-instance v0, Lcom/android/systemui/k4/K4Steps$$ExternalSyntheticLambda18;

    invoke-direct {v0, p0}, Lcom/android/systemui/k4/K4Steps$$ExternalSyntheticLambda18;-><init>(Lcom/android/systemui/k4/K4Steps;)V

    invoke-direct {p0, v0}, Lcom/android/systemui/k4/K4Steps;->part(Lcom/android/systemui/k4/K4Steps$Task;)V

    .line 141
    new-instance v0, Lcom/android/systemui/k4/K4Steps$$ExternalSyntheticLambda19;

    invoke-direct {v0, p0}, Lcom/android/systemui/k4/K4Steps$$ExternalSyntheticLambda19;-><init>(Lcom/android/systemui/k4/K4Steps;)V

    invoke-direct {p0, v0}, Lcom/android/systemui/k4/K4Steps;->part(Lcom/android/systemui/k4/K4Steps$Task;)V

    .line 149
    new-instance v0, Lcom/android/systemui/k4/K4Steps$$ExternalSyntheticLambda20;

    invoke-direct {v0, p0}, Lcom/android/systemui/k4/K4Steps$$ExternalSyntheticLambda20;-><init>(Lcom/android/systemui/k4/K4Steps;)V

    invoke-direct {p0, v0}, Lcom/android/systemui/k4/K4Steps;->part(Lcom/android/systemui/k4/K4Steps$Task;)V

    .line 157
    const-wide/16 v0, 0x7530

    invoke-direct {p0, v0, v1}, Lcom/android/systemui/k4/K4Steps;->push(J)V

    .line 158
    return-void
.end method

.method stop()V
    .registers 5

    .line 161
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    const-string v2, "mark"

    const-string v3, "stop"

    invoke-direct {p0, v0, v1, v2, v3}, Lcom/android/systemui/k4/K4Steps;->line(JLjava/lang/String;Ljava/lang/String;)V

    .line 162
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/systemui/k4/K4Steps;->live:Z

    .line 163
    iget-object v0, p0, Lcom/android/systemui/k4/K4Steps;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/android/systemui/k4/K4Steps;->send:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 164
    iget-object v0, p0, Lcom/android/systemui/k4/K4Steps;->cleanup:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1b
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_33

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Runnable;

    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v2, Lcom/android/systemui/k4/K4Steps$$ExternalSyntheticLambda2;

    invoke-direct {v2, v1}, Lcom/android/systemui/k4/K4Steps$$ExternalSyntheticLambda2;-><init>(Ljava/lang/Runnable;)V

    invoke-direct {p0, v2}, Lcom/android/systemui/k4/K4Steps;->part(Lcom/android/systemui/k4/K4Steps$Task;)V

    goto :goto_1b

    .line 165
    :cond_33
    iget-object v0, p0, Lcom/android/systemui/k4/K4Steps;->lines:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_3d
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_55

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Runnable;

    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v2, Lcom/android/systemui/k4/K4Steps$$ExternalSyntheticLambda2;

    invoke-direct {v2, v1}, Lcom/android/systemui/k4/K4Steps$$ExternalSyntheticLambda2;-><init>(Ljava/lang/Runnable;)V

    invoke-direct {p0, v2}, Lcom/android/systemui/k4/K4Steps;->part(Lcom/android/systemui/k4/K4Steps$Task;)V

    goto :goto_3d

    .line 166
    :cond_55
    iget-object v0, p0, Lcom/android/systemui/k4/K4Steps;->cleanup:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 167
    iget-object v0, p0, Lcom/android/systemui/k4/K4Steps;->lines:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V

    .line 168
    new-instance v0, Lcom/android/systemui/k4/K4Steps$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0}, Lcom/android/systemui/k4/K4Steps$$ExternalSyntheticLambda3;-><init>(Lcom/android/systemui/k4/K4Steps;)V

    invoke-static {v0}, Lcom/android/systemui/k4/K4RadioCall;->run(Ljava/lang/Runnable;)V

    .line 169
    return-void
.end method
