.class final Lcom/android/systemui/k4/K4Events;
.super Ljava/lang/Object;
.source "K4Events.java"

# interfaces
.implements Lcom/android/systemui/k4/K4Network$Sink;
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/systemui/k4/K4Events$Lines;,
        Lcom/android/systemui/k4/K4Events$Allowed;
    }
.end annotation


# static fields
.field private static final RECORDS:Ljava/lang/Object;

.field private static consent:Landroid/content/SharedPreferences;

.field private static context:Landroid/content/Context;

.field private static volatile current:Lcom/android/systemui/k4/K4Events;

.field private static events:Lcom/android/systemui/k4/K4Events$Lines;

.field private static findings:Lcom/android/systemui/k4/K4Events$Lines;

.field private static flushQueued:Z

.field private static volatile interactive:Z

.field private static volatile io:Ljava/util/concurrent/ScheduledExecutorService;

.field private static persist:Lcom/android/systemui/k4/K4Persist;


# instance fields
.field private attempted:Z

.field private baseline:Lcom/android/systemui/k4/K4Baseline;

.field private volatile historyReady:Z

.field private lastScreen:Ljava/lang/String;

.field private final main:Landroid/os/Handler;

.field private network:Lcom/android/systemui/k4/K4Network;

.field private final rules:Lcom/android/systemui/k4/K4Rules;

.field private scheduled:J

.field private watch:Lcom/android/systemui/k4/K4Watch;


# direct methods
.method public static synthetic $r8$lambda$DWTcI76S4fZTO5VXIgBSEjc7d8A(Lcom/android/systemui/k4/K4Events;)V
    .registers 1

    invoke-direct {p0}, Lcom/android/systemui/k4/K4Events;->close()V

    return-void
.end method

.method public static synthetic $r8$lambda$Fmqh5lGE-7rM97i9nWIp0OtU1n8()V
    .registers 0

    invoke-static {}, Lcom/android/systemui/k4/K4Events;->flushLater()V

    return-void
.end method

.method public static synthetic $r8$lambda$X5DyF4sqpdQxmHCwoVIEOEXPlHI(Lcom/android/systemui/k4/K4Events;)V
    .registers 1

    invoke-direct {p0}, Lcom/android/systemui/k4/K4Events;->open()V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 1

    .line 26
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/android/systemui/k4/K4Events;->RECORDS:Ljava/lang/Object;

    return-void
.end method

.method constructor <init>()V
    .registers 3

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 32
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/android/systemui/k4/K4Events;->main:Landroid/os/Handler;

    .line 33
    sget-boolean v0, Lcom/android/systemui/k4/K4Catalog;->LAB:Z

    if-eqz v0, :cond_18

    new-instance v0, Lcom/android/systemui/k4/K4Rules;

    invoke-direct {v0}, Lcom/android/systemui/k4/K4Rules;-><init>()V

    goto :goto_19

    :cond_18
    const/4 v0, 0x0

    :goto_19
    iput-object v0, p0, Lcom/android/systemui/k4/K4Events;->rules:Lcom/android/systemui/k4/K4Rules;

    .line 39
    const-wide v0, 0x7fffffffffffffffL

    iput-wide v0, p0, Lcom/android/systemui/k4/K4Events;->scheduled:J

    return-void
.end method

.method static awake()Z
    .registers 1

    .line 149
    sget-boolean v0, Lcom/android/systemui/k4/K4Events;->interactive:Z

    return v0
.end method

.method private static background(Ljava/lang/Runnable;)V
    .registers 2

    .line 271
    sget-object v0, Lcom/android/systemui/k4/K4Events;->persist:Lcom/android/systemui/k4/K4Persist;

    if-eqz v0, :cond_12

    sget-object v0, Lcom/android/systemui/k4/K4Events;->io:Ljava/util/concurrent/ScheduledExecutorService;

    if-nez v0, :cond_9

    goto :goto_12

    .line 272
    :cond_9
    :try_start_9
    sget-object v0, Lcom/android/systemui/k4/K4Events;->io:Ljava/util/concurrent/ScheduledExecutorService;

    invoke-interface {v0, p0}, Ljava/util/concurrent/ScheduledExecutorService;->execute(Ljava/lang/Runnable;)V
    :try_end_e
    .catch Ljava/lang/RuntimeException; {:try_start_9 .. :try_end_e} :catch_f
    .catch Ljava/lang/LinkageError; {:try_start_9 .. :try_end_e} :catch_f

    goto :goto_10

    .line 273
    :catch_f
    move-exception p0

    :goto_10
    nop

    .line 274
    return-void

    .line 271
    :cond_12
    :goto_12
    return-void
.end method

.method private static begin(Z)Landroid/os/Bundle;
    .registers 7

    .line 66
    const-string v0, "start"

    invoke-static {v0}, Lcom/android/systemui/k4/K4Trace;->command(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v0

    .line 67
    sget-object v1, Lcom/android/systemui/k4/K4Events;->current:Lcom/android/systemui/k4/K4Events;

    if-nez v1, :cond_46

    .line 68
    new-instance v1, Lcom/android/systemui/k4/K4Events;

    invoke-direct {v1}, Lcom/android/systemui/k4/K4Events;-><init>()V

    .line 69
    new-instance v2, Lcom/android/systemui/k4/K4Events$Lines;

    const/4 v3, 0x0

    invoke-direct {v2, v3}, Lcom/android/systemui/k4/K4Events$Lines;-><init>(Lcom/android/systemui/k4/K4Events-IA;)V

    .line 70
    sget-object v4, Lcom/android/systemui/k4/K4Events;->RECORDS:Ljava/lang/Object;

    monitor-enter v4

    .line 71
    :try_start_18
    sput-object v2, Lcom/android/systemui/k4/K4Events;->events:Lcom/android/systemui/k4/K4Events$Lines;

    .line 72
    iget-object v5, v1, Lcom/android/systemui/k4/K4Events;->rules:Lcom/android/systemui/k4/K4Rules;

    if-nez v5, :cond_20

    move-object v5, v3

    goto :goto_25

    :cond_20
    new-instance v5, Lcom/android/systemui/k4/K4Events$Lines;

    invoke-direct {v5, v3}, Lcom/android/systemui/k4/K4Events$Lines;-><init>(Lcom/android/systemui/k4/K4Events-IA;)V

    :goto_25
    sput-object v5, Lcom/android/systemui/k4/K4Events;->findings:Lcom/android/systemui/k4/K4Events$Lines;

    .line 73
    sput-object v1, Lcom/android/systemui/k4/K4Events;->current:Lcom/android/systemui/k4/K4Events;

    .line 74
    monitor-exit v4
    :try_end_2a
    .catchall {:try_start_18 .. :try_end_2a} :catchall_43

    .line 75
    if-eqz p0, :cond_2d

    goto :goto_2e

    :cond_2d
    move-object v2, v3

    :goto_2e
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    invoke-direct {v1, v2, v3, v4}, Lcom/android/systemui/k4/K4Events;->restore(Lcom/android/systemui/k4/K4Events$Lines;J)V

    .line 76
    iget-object p0, v1, Lcom/android/systemui/k4/K4Events;->main:Landroid/os/Handler;

    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v2, Lcom/android/systemui/k4/K4Events$$ExternalSyntheticLambda5;

    invoke-direct {v2, v1}, Lcom/android/systemui/k4/K4Events$$ExternalSyntheticLambda5;-><init>(Lcom/android/systemui/k4/K4Events;)V

    invoke-virtual {p0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_46

    .line 74
    :catchall_43
    move-exception p0

    :try_start_44
    monitor-exit v4
    :try_end_45
    .catchall {:try_start_44 .. :try_end_45} :catchall_43

    throw p0

    .line 78
    :cond_46
    :goto_46
    return-object v0
.end method

.method private close()V
    .registers 2

    .line 142
    iget-object v0, p0, Lcom/android/systemui/k4/K4Events;->main:Landroid/os/Handler;

    invoke-virtual {v0, p0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 143
    :try_start_5
    iget-object v0, p0, Lcom/android/systemui/k4/K4Events;->network:Lcom/android/systemui/k4/K4Network;

    if-eqz v0, :cond_10

    iget-object v0, p0, Lcom/android/systemui/k4/K4Events;->network:Lcom/android/systemui/k4/K4Network;

    invoke-virtual {v0}, Lcom/android/systemui/k4/K4Network;->stop()V
    :try_end_e
    .catch Ljava/lang/RuntimeException; {:try_start_5 .. :try_end_e} :catch_f
    .catch Ljava/lang/LinkageError; {:try_start_5 .. :try_end_e} :catch_f

    goto :goto_10

    .line 144
    :catch_f
    move-exception v0

    :cond_10
    :goto_10
    nop

    .line 145
    :try_start_11
    iget-object v0, p0, Lcom/android/systemui/k4/K4Events;->watch:Lcom/android/systemui/k4/K4Watch;

    if-eqz v0, :cond_1c

    iget-object v0, p0, Lcom/android/systemui/k4/K4Events;->watch:Lcom/android/systemui/k4/K4Watch;

    invoke-virtual {v0}, Lcom/android/systemui/k4/K4Watch;->stop()V
    :try_end_1a
    .catch Ljava/lang/RuntimeException; {:try_start_11 .. :try_end_1a} :catch_1b
    .catch Ljava/lang/LinkageError; {:try_start_11 .. :try_end_1a} :catch_1b

    goto :goto_1c

    .line 146
    :catch_1b
    move-exception v0

    :cond_1c
    :goto_1c
    nop

    .line 147
    return-void
.end method

.method static declared-synchronized command(Ljava/lang/String;)Landroid/os/Bundle;
    .registers 7

    const-class v0, Lcom/android/systemui/k4/K4Events;

    monitor-enter v0

    .line 82
    :try_start_3
    const-string v1, "start"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_31

    .line 83
    sget-object p0, Lcom/android/systemui/k4/K4Events;->consent:Landroid/content/SharedPreferences;

    if-eqz p0, :cond_29

    sget-object p0, Lcom/android/systemui/k4/K4Events;->consent:Landroid/content/SharedPreferences;

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v1, "enabled"

    const/4 v3, 0x1

    invoke-interface {p0, v1, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    move-result p0

    if-eqz p0, :cond_29

    .line 85
    invoke-static {v2}, Lcom/android/systemui/k4/K4Events;->begin(Z)Landroid/os/Bundle;

    move-result-object p0
    :try_end_27
    .catchall {:try_start_3 .. :try_end_27} :catchall_12a

    monitor-exit v0

    return-object p0

    .line 84
    :cond_29
    :try_start_29
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v1, "Recorder preference unavailable"

    invoke-direct {p0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 87
    :cond_31
    const-string v1, "stop"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_c5

    const-string v1, "clear"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_43

    goto/16 :goto_c5

    .line 102
    :cond_43
    const-string v1, "previous"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_7f

    .line 105
    new-instance p0, Landroid/os/Bundle;

    invoke-direct {p0}, Landroid/os/Bundle;-><init>()V

    .line 106
    sget-object v1, Lcom/android/systemui/k4/K4Events;->current:Lcom/android/systemui/k4/K4Events;

    if-eqz v1, :cond_7d

    sget-object v1, Lcom/android/systemui/k4/K4Events;->current:Lcom/android/systemui/k4/K4Events;

    iget-boolean v1, v1, Lcom/android/systemui/k4/K4Events;->historyReady:Z

    if-nez v1, :cond_5b

    goto :goto_7d

    .line 107
    :cond_5b
    sget-object v1, Lcom/android/systemui/k4/K4Events;->persist:Lcom/android/systemui/k4/K4Persist;

    invoke-virtual {v1}, Lcom/android/systemui/k4/K4Persist;->previous()Ljava/lang/String;

    move-result-object v1

    .line 108
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_7b

    .line 109
    const-string v2, "events_previous"

    invoke-virtual {p0, v2, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 110
    const-string v1, "events_previous_start"

    sget-object v2, Lcom/android/systemui/k4/K4Events;->persist:Lcom/android/systemui/k4/K4Persist;

    invoke-virtual {v2}, Lcom/android/systemui/k4/K4Persist;->previousStart()J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v1, v2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_7b
    .catchall {:try_start_29 .. :try_end_7b} :catchall_12a

    .line 112
    :cond_7b
    monitor-exit v0

    return-object p0

    .line 106
    :cond_7d
    :goto_7d
    monitor-exit v0

    return-object p0

    .line 114
    :cond_7f
    :try_start_7f
    invoke-static {p0}, Lcom/android/systemui/k4/K4Trace;->command(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v1

    .line 115
    const-string v2, "snapshot"

    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_c3

    sget-object p0, Lcom/android/systemui/k4/K4Events;->RECORDS:Ljava/lang/Object;

    monitor-enter p0
    :try_end_8e
    .catchall {:try_start_7f .. :try_end_8e} :catchall_12a

    .line 116
    :try_start_8e
    sget-object v2, Lcom/android/systemui/k4/K4Events;->events:Lcom/android/systemui/k4/K4Events$Lines;

    if-eqz v2, :cond_a6

    .line 117
    const-string v2, "events"

    sget-object v3, Lcom/android/systemui/k4/K4Events;->events:Lcom/android/systemui/k4/K4Events$Lines;

    invoke-virtual {v3}, Lcom/android/systemui/k4/K4Events$Lines;->text()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 118
    const-string v2, "events_lost"

    sget-object v3, Lcom/android/systemui/k4/K4Events;->events:Lcom/android/systemui/k4/K4Events$Lines;

    iget v3, v3, Lcom/android/systemui/k4/K4Events$Lines;->lost:I

    invoke-virtual {v1, v2, v3}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 120
    :cond_a6
    sget-object v2, Lcom/android/systemui/k4/K4Events;->findings:Lcom/android/systemui/k4/K4Events$Lines;

    if-eqz v2, :cond_be

    .line 121
    const-string v2, "rules"

    sget-object v3, Lcom/android/systemui/k4/K4Events;->findings:Lcom/android/systemui/k4/K4Events$Lines;

    invoke-virtual {v3}, Lcom/android/systemui/k4/K4Events$Lines;->text()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 122
    const-string v2, "rules_lost"

    sget-object v3, Lcom/android/systemui/k4/K4Events;->findings:Lcom/android/systemui/k4/K4Events$Lines;

    iget v3, v3, Lcom/android/systemui/k4/K4Events$Lines;->lost:I

    invoke-virtual {v1, v2, v3}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 124
    :cond_be
    monitor-exit p0

    goto :goto_c3

    :catchall_c0
    move-exception v1

    monitor-exit p0
    :try_end_c2
    .catchall {:try_start_8e .. :try_end_c2} :catchall_c0

    :try_start_c2
    throw v1
    :try_end_c3
    .catchall {:try_start_c2 .. :try_end_c3} :catchall_12a

    .line 125
    :cond_c3
    :goto_c3
    monitor-exit v0

    return-object v1

    .line 88
    :cond_c5
    :goto_c5
    :try_start_c5
    sget-object v1, Lcom/android/systemui/k4/K4Events;->current:Lcom/android/systemui/k4/K4Events;

    .line 89
    sget-object v3, Lcom/android/systemui/k4/K4Events;->RECORDS:Ljava/lang/Object;

    monitor-enter v3
    :try_end_ca
    .catchall {:try_start_c5 .. :try_end_ca} :catchall_12a

    .line 90
    const/4 v4, 0x0

    :try_start_cb
    sput-object v4, Lcom/android/systemui/k4/K4Events;->current:Lcom/android/systemui/k4/K4Events;

    .line 91
    sput-boolean v2, Lcom/android/systemui/k4/K4Events;->interactive:Z

    .line 92
    const-string v5, "clear"

    invoke-virtual {v5, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_db

    sput-object v4, Lcom/android/systemui/k4/K4Events;->findings:Lcom/android/systemui/k4/K4Events$Lines;

    sput-object v4, Lcom/android/systemui/k4/K4Events;->events:Lcom/android/systemui/k4/K4Events$Lines;

    .line 93
    :cond_db
    monitor-exit v3
    :try_end_dc
    .catchall {:try_start_cb .. :try_end_dc} :catchall_127

    .line 94
    if-eqz v1, :cond_eb

    :try_start_de
    iget-object v3, v1, Lcom/android/systemui/k4/K4Events;->main:Landroid/os/Handler;

    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v4, Lcom/android/systemui/k4/K4Events$$ExternalSyntheticLambda3;

    invoke-direct {v4, v1}, Lcom/android/systemui/k4/K4Events$$ExternalSyntheticLambda3;-><init>(Lcom/android/systemui/k4/K4Events;)V

    invoke-virtual {v3, v4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 95
    :cond_eb
    const-string v1, "clear"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_fc

    new-instance v1, Lcom/android/systemui/k4/K4Events$$ExternalSyntheticLambda4;

    invoke-direct {v1}, Lcom/android/systemui/k4/K4Events$$ExternalSyntheticLambda4;-><init>()V

    invoke-static {v1}, Lcom/android/systemui/k4/K4Events;->background(Ljava/lang/Runnable;)V

    goto :goto_ff

    .line 96
    :cond_fc
    invoke-static {}, Lcom/android/systemui/k4/K4Events;->flushNow()V

    .line 97
    :goto_ff
    invoke-static {p0}, Lcom/android/systemui/k4/K4Trace;->command(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object p0

    .line 98
    sget-object v1, Lcom/android/systemui/k4/K4Events;->consent:Landroid/content/SharedPreferences;

    if-eqz v1, :cond_11f

    sget-object v1, Lcom/android/systemui/k4/K4Events;->consent:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-static {v1}, Lcom/android/systemui/k4/K4Baseline;->erase(Landroid/content/SharedPreferences$Editor;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v3, "enabled"

    invoke-interface {v1, v3, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    move-result v1
    :try_end_11b
    .catchall {:try_start_de .. :try_end_11b} :catchall_12a

    if-eqz v1, :cond_11f

    .line 100
    monitor-exit v0

    return-object p0

    .line 99
    :cond_11f
    :try_start_11f
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v1, "Recorder preference unavailable"

    invoke-direct {p0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_127
    .catchall {:try_start_11f .. :try_end_127} :catchall_12a

    .line 93
    :catchall_127
    move-exception p0

    :try_start_128
    monitor-exit v3
    :try_end_129
    .catchall {:try_start_128 .. :try_end_129} :catchall_127

    :try_start_129
    throw p0

    .line 81
    :catchall_12a
    move-exception p0

    monitor-exit v0
    :try_end_12c
    .catchall {:try_start_129 .. :try_end_12c} :catchall_12a

    throw p0
.end method

.method static drainIo()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 284
    sget-object v0, Lcom/android/systemui/k4/K4Events;->persist:Lcom/android/systemui/k4/K4Persist;

    if-eqz v0, :cond_16

    sget-object v0, Lcom/android/systemui/k4/K4Events;->io:Ljava/util/concurrent/ScheduledExecutorService;

    if-eqz v0, :cond_16

    sget-object v0, Lcom/android/systemui/k4/K4Events;->io:Ljava/util/concurrent/ScheduledExecutorService;

    new-instance v1, Lcom/android/systemui/k4/K4Events$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Lcom/android/systemui/k4/K4Events$$ExternalSyntheticLambda0;-><init>()V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ScheduledExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/concurrent/Future;->get()Ljava/lang/Object;

    .line 285
    :cond_16
    return-void
.end method

.method private evaluate(JLjava/lang/String;Ljava/lang/String;)V
    .registers 12

    .line 289
    iget-object v0, p0, Lcom/android/systemui/k4/K4Events;->rules:Lcom/android/systemui/k4/K4Rules;

    const-string v5, "unknown"

    move-wide v1, p1

    move-object v3, p3

    move-object v4, p4

    invoke-virtual/range {v0 .. v5}, Lcom/android/systemui/k4/K4Rules;->accept(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 290
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_16

    sget-object p2, Lcom/android/systemui/k4/K4Events;->findings:Lcom/android/systemui/k4/K4Events$Lines;

    invoke-virtual {p2, p1}, Lcom/android/systemui/k4/K4Events$Lines;->add(Ljava/lang/String;)V

    .line 291
    :cond_16
    sget-boolean p1, Lcom/android/systemui/k4/K4Events;->interactive:Z

    const-wide p2, 0x7fffffffffffffffL

    if-eqz p1, :cond_26

    iget-object p1, p0, Lcom/android/systemui/k4/K4Events;->rules:Lcom/android/systemui/k4/K4Rules;

    invoke-virtual {p1}, Lcom/android/systemui/k4/K4Rules;->deadline()J

    move-result-wide v3

    goto :goto_27

    :cond_26
    move-wide v3, p2

    .line 292
    :goto_27
    iget-wide v5, p0, Lcom/android/systemui/k4/K4Events;->scheduled:J

    cmp-long p1, v5, v3

    if-nez p1, :cond_2e

    return-void

    .line 293
    :cond_2e
    iget-object p1, p0, Lcom/android/systemui/k4/K4Events;->main:Landroid/os/Handler;

    invoke-virtual {p1, p0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 294
    iput-wide v3, p0, Lcom/android/systemui/k4/K4Events;->scheduled:J

    .line 295
    cmp-long p1, v3, p2

    if-eqz p1, :cond_45

    iget-object p1, p0, Lcom/android/systemui/k4/K4Events;->main:Landroid/os/Handler;

    const-wide/16 p2, 0x1

    sub-long/2addr v3, v1

    invoke-static {p2, p3, v3, v4}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p2

    invoke-virtual {p1, p0, p2, p3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 296
    :cond_45
    return-void
.end method

.method private static flushLater()V
    .registers 4

    .line 239
    sget-object v0, Lcom/android/systemui/k4/K4Events;->RECORDS:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    :try_start_4
    sput-boolean v1, Lcom/android/systemui/k4/K4Events;->flushQueued:Z

    monitor-exit v0
    :try_end_7
    .catchall {:try_start_4 .. :try_end_7} :catchall_33

    .line 240
    sget-object v0, Lcom/android/systemui/k4/K4Events;->persist:Lcom/android/systemui/k4/K4Persist;

    .line 241
    if-nez v0, :cond_c

    return-void

    .line 242
    :cond_c
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    invoke-virtual {v0, v2, v3, v1}, Lcom/android/systemui/k4/K4Persist;->flush(JZ)Z

    .line 243
    invoke-virtual {v0}, Lcom/android/systemui/k4/K4Persist;->dirty()Z

    move-result v0

    if-eqz v0, :cond_32

    sget-object v0, Lcom/android/systemui/k4/K4Events;->RECORDS:Ljava/lang/Object;

    monitor-enter v0

    .line 244
    :try_start_1c
    sget-boolean v1, Lcom/android/systemui/k4/K4Events;->flushQueued:Z

    if-nez v1, :cond_2d

    .line 245
    const/4 v1, 0x1

    sput-boolean v1, Lcom/android/systemui/k4/K4Events;->flushQueued:Z

    .line 246
    new-instance v1, Lcom/android/systemui/k4/K4Events$$ExternalSyntheticLambda7;

    invoke-direct {v1}, Lcom/android/systemui/k4/K4Events$$ExternalSyntheticLambda7;-><init>()V

    const-wide/16 v2, 0x7530

    invoke-static {v1, v2, v3}, Lcom/android/systemui/k4/K4Events;->schedule(Ljava/lang/Runnable;J)V

    .line 248
    :cond_2d
    monitor-exit v0

    goto :goto_32

    :catchall_2f
    move-exception v1

    monitor-exit v0
    :try_end_31
    .catchall {:try_start_1c .. :try_end_31} :catchall_2f

    throw v1

    .line 249
    :cond_32
    :goto_32
    return-void

    .line 239
    :catchall_33
    move-exception v1

    :try_start_34
    monitor-exit v0
    :try_end_35
    .catchall {:try_start_34 .. :try_end_35} :catchall_33

    throw v1
.end method

.method private static flushNow()V
    .registers 1

    .line 252
    new-instance v0, Lcom/android/systemui/k4/K4Events$$ExternalSyntheticLambda8;

    invoke-direct {v0}, Lcom/android/systemui/k4/K4Events$$ExternalSyntheticLambda8;-><init>()V

    invoke-static {v0}, Lcom/android/systemui/k4/K4Events;->background(Ljava/lang/Runnable;)V

    .line 253
    return-void
.end method

.method static geometry(Z)V
    .registers 3

    .line 151
    sget-object v0, Lcom/android/systemui/k4/K4Events;->current:Lcom/android/systemui/k4/K4Events;

    .line 152
    if-eqz v0, :cond_10

    if-eqz p0, :cond_9

    const-string p0, "bad"

    goto :goto_b

    :cond_9
    const-string p0, "ok"

    :goto_b
    const-string v1, "status_icons"

    invoke-virtual {v0, v1, p0}, Lcom/android/systemui/k4/K4Events;->event(Ljava/lang/String;Ljava/lang/String;)V

    .line 153
    :cond_10
    return-void
.end method

.method static declared-synchronized init(Landroid/content/Context;)V
    .registers 7

    const-class v0, Lcom/android/systemui/k4/K4Events;

    monitor-enter v0

    .line 44
    :try_start_3
    invoke-static {}, Landroid/os/Process;->myUid()I

    move-result v1

    const v2, 0x186a0

    div-int/2addr v1, v2

    if-nez v1, :cond_65

    sget-object v1, Lcom/android/systemui/k4/K4Events;->context:Landroid/content/Context;
    :try_end_f
    .catchall {:try_start_3 .. :try_end_f} :catchall_67

    if-eqz v1, :cond_12

    goto :goto_65

    .line 46
    :cond_12
    const/4 v1, 0x0

    :try_start_13
    invoke-virtual {p0}, Landroid/content/Context;->createDeviceProtectedStorageContext()Landroid/content/Context;

    move-result-object p0

    sput-object p0, Lcom/android/systemui/k4/K4Events;->context:Landroid/content/Context;

    .line 47
    sget-object p0, Lcom/android/systemui/k4/K4Events;->context:Landroid/content/Context;

    const-string v2, "k4_diagnostics"

    const/4 v3, 0x0

    invoke-virtual {p0, v2, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    sput-object p0, Lcom/android/systemui/k4/K4Events;->consent:Landroid/content/SharedPreferences;
    :try_end_24
    .catch Ljava/lang/RuntimeException; {:try_start_13 .. :try_end_24} :catch_60
    .catch Ljava/lang/LinkageError; {:try_start_13 .. :try_end_24} :catch_60
    .catchall {:try_start_13 .. :try_end_24} :catchall_67

    .line 51
    :try_start_24
    new-instance p0, Lcom/android/systemui/k4/K4Events$$ExternalSyntheticLambda1;

    invoke-direct {p0}, Lcom/android/systemui/k4/K4Events$$ExternalSyntheticLambda1;-><init>()V

    invoke-static {p0}, Ljava/util/concurrent/Executors;->newSingleThreadScheduledExecutor(Ljava/util/concurrent/ThreadFactory;)Ljava/util/concurrent/ScheduledExecutorService;

    move-result-object p0

    sput-object p0, Lcom/android/systemui/k4/K4Events;->io:Ljava/util/concurrent/ScheduledExecutorService;

    .line 56
    new-instance p0, Lcom/android/systemui/k4/K4Persist;

    new-instance v2, Ljava/io/File;

    sget-object v4, Lcom/android/systemui/k4/K4Events;->context:Landroid/content/Context;

    invoke-virtual {v4}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v4

    const-string v5, "k4events"

    invoke-direct {v2, v4, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {p0, v2}, Lcom/android/systemui/k4/K4Persist;-><init>(Ljava/io/File;)V

    sput-object p0, Lcom/android/systemui/k4/K4Events;->persist:Lcom/android/systemui/k4/K4Persist;
    :try_end_43
    .catch Ljava/lang/RuntimeException; {:try_start_24 .. :try_end_43} :catch_44
    .catch Ljava/lang/LinkageError; {:try_start_24 .. :try_end_43} :catch_44
    .catchall {:try_start_24 .. :try_end_43} :catchall_67

    goto :goto_47

    .line 57
    :catch_44
    move-exception p0

    :try_start_45
    sput-object v1, Lcom/android/systemui/k4/K4Events;->persist:Lcom/android/systemui/k4/K4Persist;

    :goto_47
    nop

    .line 58
    sget-object p0, Lcom/android/systemui/k4/K4Events;->consent:Landroid/content/SharedPreferences;

    const-string v2, "enabled"

    sget-boolean v4, Lcom/android/systemui/k4/K4Catalog;->LAB:Z

    const/4 v5, 0x1

    if-nez v4, :cond_55

    sget-boolean v4, Lcom/android/systemui/k4/K4Catalog;->OWNER:Z

    if-eqz v4, :cond_56

    :cond_55
    move v3, v5

    :cond_56
    invoke-interface {p0, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    if-eqz p0, :cond_5f

    invoke-static {v5}, Lcom/android/systemui/k4/K4Events;->begin(Z)Landroid/os/Bundle;
    :try_end_5f
    .catch Ljava/lang/RuntimeException; {:try_start_45 .. :try_end_5f} :catch_60
    .catch Ljava/lang/LinkageError; {:try_start_45 .. :try_end_5f} :catch_60
    .catchall {:try_start_45 .. :try_end_5f} :catchall_67

    .line 61
    :cond_5f
    goto :goto_63

    .line 59
    :catch_60
    move-exception p0

    .line 60
    :try_start_61
    sput-object v1, Lcom/android/systemui/k4/K4Events;->consent:Landroid/content/SharedPreferences;
    :try_end_63
    .catchall {:try_start_61 .. :try_end_63} :catchall_67

    .line 62
    :goto_63
    monitor-exit v0

    return-void

    .line 44
    :cond_65
    :goto_65
    monitor-exit v0

    return-void

    .line 43
    :catchall_67
    move-exception p0

    :try_start_68
    monitor-exit v0
    :try_end_69
    .catchall {:try_start_68 .. :try_end_69} :catchall_67

    throw p0
.end method

.method private static keep(Ljava/lang/String;)V
    .registers 3

    .line 228
    sget-object v0, Lcom/android/systemui/k4/K4Events;->events:Lcom/android/systemui/k4/K4Events$Lines;

    invoke-virtual {v0, p0}, Lcom/android/systemui/k4/K4Events$Lines;->add(Ljava/lang/String;)V

    .line 229
    sget-object v0, Lcom/android/systemui/k4/K4Events;->persist:Lcom/android/systemui/k4/K4Persist;

    .line 230
    if-nez v0, :cond_a

    return-void

    .line 231
    :cond_a
    invoke-virtual {v0, p0}, Lcom/android/systemui/k4/K4Persist;->append(Ljava/lang/String;)V

    .line 232
    sget-boolean p0, Lcom/android/systemui/k4/K4Events;->flushQueued:Z

    if-nez p0, :cond_1e

    .line 233
    const/4 p0, 0x1

    sput-boolean p0, Lcom/android/systemui/k4/K4Events;->flushQueued:Z

    .line 234
    new-instance p0, Lcom/android/systemui/k4/K4Events$$ExternalSyntheticLambda7;

    invoke-direct {p0}, Lcom/android/systemui/k4/K4Events$$ExternalSyntheticLambda7;-><init>()V

    const-wide/16 v0, 0x7530

    invoke-static {p0, v0, v1}, Lcom/android/systemui/k4/K4Events;->schedule(Ljava/lang/Runnable;J)V

    .line 236
    :cond_1e
    return-void
.end method

.method static synthetic lambda$command$0()V
    .registers 1

    .line 95
    sget-object v0, Lcom/android/systemui/k4/K4Events;->persist:Lcom/android/systemui/k4/K4Persist;

    invoke-virtual {v0}, Lcom/android/systemui/k4/K4Persist;->clear()V

    return-void
.end method

.method static synthetic lambda$drainIo$0()V
    .registers 0

    .line 284
    return-void
.end method

.method static synthetic lambda$flushNow$0()V
    .registers 4

    .line 252
    sget-object v0, Lcom/android/systemui/k4/K4Events;->persist:Lcom/android/systemui/k4/K4Persist;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    const/4 v3, 0x1

    invoke-virtual {v0, v1, v2, v3}, Lcom/android/systemui/k4/K4Persist;->flush(JZ)Z

    return-void
.end method

.method static synthetic lambda$init$0(Ljava/lang/Runnable;)Ljava/lang/Thread;
    .registers 3

    .line 52
    new-instance v0, Ljava/lang/Thread;

    const-string v1, "k4events-io"

    invoke-direct {v0, p0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 53
    const/4 p0, 0x1

    invoke-virtual {v0, p0}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 54
    return-object v0
.end method

.method private open()V
    .registers 4

    .line 129
    const-string v0, "unknown"

    sget-object v1, Lcom/android/systemui/k4/K4Events;->current:Lcom/android/systemui/k4/K4Events;

    if-eq v1, p0, :cond_7

    return-void

    .line 131
    :cond_7
    :try_start_7
    new-instance v1, Lcom/android/systemui/k4/K4Network;

    sget-object v2, Lcom/android/systemui/k4/K4Events;->context:Landroid/content/Context;

    invoke-direct {v1, v2, p0}, Lcom/android/systemui/k4/K4Network;-><init>(Landroid/content/Context;Lcom/android/systemui/k4/K4Network$Sink;)V

    iput-object v1, p0, Lcom/android/systemui/k4/K4Events;->network:Lcom/android/systemui/k4/K4Network;

    .line 132
    iget-object v1, p0, Lcom/android/systemui/k4/K4Events;->network:Lcom/android/systemui/k4/K4Network;

    invoke-virtual {v1}, Lcom/android/systemui/k4/K4Network;->start()V
    :try_end_15
    .catch Ljava/lang/RuntimeException; {:try_start_7 .. :try_end_15} :catch_16
    .catch Ljava/lang/LinkageError; {:try_start_7 .. :try_end_15} :catch_16

    .line 133
    goto :goto_1c

    :catch_16
    move-exception v1

    const-string v1, "screen"

    invoke-virtual {p0, v1, v0}, Lcom/android/systemui/k4/K4Events;->event(Ljava/lang/String;Ljava/lang/String;)V

    .line 134
    :goto_1c
    sget-object v1, Lcom/android/systemui/k4/K4Events;->current:Lcom/android/systemui/k4/K4Events;

    if-eq v1, p0, :cond_21

    return-void

    .line 136
    :cond_21
    :try_start_21
    new-instance v1, Lcom/android/systemui/k4/K4Watch;

    sget-object v2, Lcom/android/systemui/k4/K4Events;->context:Landroid/content/Context;

    invoke-direct {v1, v2, p0}, Lcom/android/systemui/k4/K4Watch;-><init>(Landroid/content/Context;Lcom/android/systemui/k4/K4Network$Sink;)V

    iput-object v1, p0, Lcom/android/systemui/k4/K4Events;->watch:Lcom/android/systemui/k4/K4Watch;

    .line 137
    iget-object v1, p0, Lcom/android/systemui/k4/K4Events;->watch:Lcom/android/systemui/k4/K4Watch;

    invoke-virtual {v1}, Lcom/android/systemui/k4/K4Watch;->start()V
    :try_end_2f
    .catch Ljava/lang/RuntimeException; {:try_start_21 .. :try_end_2f} :catch_30
    .catch Ljava/lang/LinkageError; {:try_start_21 .. :try_end_2f} :catch_30

    .line 138
    goto :goto_36

    :catch_30
    move-exception v1

    const-string v1, "watch"

    invoke-virtual {p0, v1, v0}, Lcom/android/systemui/k4/K4Events;->event(Ljava/lang/String;Ljava/lang/String;)V

    .line 139
    :goto_36
    return-void
.end method

.method private restore(Lcom/android/systemui/k4/K4Events$Lines;J)V
    .registers 5

    .line 257
    new-instance v0, Lcom/android/systemui/k4/K4Events$$ExternalSyntheticLambda6;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/android/systemui/k4/K4Events$$ExternalSyntheticLambda6;-><init>(Lcom/android/systemui/k4/K4Events;Lcom/android/systemui/k4/K4Events$Lines;J)V

    invoke-static {v0}, Lcom/android/systemui/k4/K4Events;->background(Ljava/lang/Runnable;)V

    .line 268
    return-void
.end method

.method private static schedule(Ljava/lang/Runnable;J)V
    .registers 5

    .line 277
    sget-object v0, Lcom/android/systemui/k4/K4Events;->io:Ljava/util/concurrent/ScheduledExecutorService;

    if-nez v0, :cond_5

    return-void

    .line 278
    :cond_5
    :try_start_5
    sget-object v0, Lcom/android/systemui/k4/K4Events;->io:Ljava/util/concurrent/ScheduledExecutorService;

    sget-object v1, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-interface {v0, p0, p1, p2, v1}, Ljava/util/concurrent/ScheduledExecutorService;->schedule(Ljava/lang/Runnable;JLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;
    :try_end_c
    .catch Ljava/lang/RuntimeException; {:try_start_5 .. :try_end_c} :catch_d
    .catch Ljava/lang/LinkageError; {:try_start_5 .. :try_end_c} :catch_d

    goto :goto_e

    .line 279
    :catch_d
    move-exception p0

    :goto_e
    nop

    .line 280
    return-void
.end method


# virtual methods
.method public event(Ljava/lang/String;Ljava/lang/String;)V
    .registers 10

    .line 162
    sget-object v0, Lcom/android/systemui/k4/K4Events;->current:Lcom/android/systemui/k4/K4Events;

    if-ne v0, p0, :cond_20e

    if-eqz p1, :cond_20e

    if-nez p2, :cond_a

    goto/16 :goto_20e

    .line 165
    :cond_a
    nop

    .line 166
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/4 v1, 0x4

    const/4 v2, 0x0

    const/4 v3, 0x1

    sparse-switch v0, :sswitch_data_210

    :cond_15
    goto :goto_48

    :sswitch_16
    const-string v0, "call_phase"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_15

    move v0, v2

    goto :goto_49

    :sswitch_20
    const-string v0, "audio_mode"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_15

    move v0, v3

    goto :goto_49

    :sswitch_2a
    const-string v0, "comm_route"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_15

    const/4 v0, 0x3

    goto :goto_49

    :sswitch_34
    const-string v0, "audio_gap"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_15

    move v0, v1

    goto :goto_49

    :sswitch_3e
    const-string v0, "mic_mute"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_15

    const/4 v0, 0x2

    goto :goto_49

    :goto_48
    const/4 v0, -0x1

    :goto_49
    packed-switch v0, :pswitch_data_226

    .line 172
    goto :goto_7b

    .line 171
    :pswitch_4d
    const-string v0, "dropped|unknown"

    invoke-virtual {p2, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_7a

    return-void

    .line 170
    :pswitch_56
    const-string v0, "earpiece|speaker|wired|bluetooth|usb|other|none|unknown"

    invoke-virtual {p2, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_7a

    return-void

    .line 169
    :pswitch_5f
    const-string v0, "on|off|unknown"

    invoke-virtual {p2, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_7a

    return-void

    .line 168
    :pswitch_68
    const-string v0, "normal|ringtone|call|communication|other|unknown"

    invoke-virtual {p2, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_7a

    return-void

    .line 167
    :pswitch_71
    const-string v0, "idle|ringing|offhook|unknown"

    invoke-virtual {p2, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_7a

    return-void

    .line 174
    :cond_7a
    move v2, v3

    :goto_7b
    if-eqz v2, :cond_b7

    .line 175
    sget-object v0, Lcom/android/systemui/k4/K4Events;->RECORDS:Ljava/lang/Object;

    monitor-enter v0

    .line 176
    :try_start_80
    sget-object v1, Lcom/android/systemui/k4/K4Events;->current:Lcom/android/systemui/k4/K4Events;

    if-ne v1, p0, :cond_b2

    .line 177
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\t"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, "\t"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "\tunknown\n"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/android/systemui/k4/K4Events;->keep(Ljava/lang/String;)V

    .line 178
    :cond_b2
    monitor-exit v0

    .line 179
    return-void

    .line 178
    :catchall_b4
    move-exception p1

    monitor-exit v0
    :try_end_b6
    .catchall {:try_start_80 .. :try_end_b6} :catchall_b4

    throw p1

    .line 181
    :cond_b7
    const-string v0, "off_"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    .line 182
    const-string v2, "owner_foreground"

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_12f

    const-string v2, "call_window"

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_ce

    goto :goto_12f

    .line 184
    :cond_ce
    const-string v2, "camera_other"

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_116

    const-string v2, "camera"

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_df

    goto :goto_116

    .line 186
    :cond_df
    const-string v2, "user_switch"

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_f0

    .line 187
    const-string v0, "changed"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_148

    return-void

    .line 188
    :cond_f0
    sget-object v2, Lcom/android/systemui/k4/K4Events$Allowed;->KEY:Ljava/util/regex/Pattern;

    if-eqz v0, :cond_f9

    invoke-virtual {p1, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_fa

    :cond_f9
    move-object v1, p1

    :goto_fa
    invoke-virtual {v2, v1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/regex/Matcher;->matches()Z

    move-result v1

    if-eqz v1, :cond_115

    .line 189
    if-eqz v0, :cond_109

    sget-object v0, Lcom/android/systemui/k4/K4Events$Allowed;->COUNT:Ljava/util/regex/Pattern;

    goto :goto_10b

    :cond_109
    sget-object v0, Lcom/android/systemui/k4/K4Events$Allowed;->VALUE:Ljava/util/regex/Pattern;

    :goto_10b
    invoke-virtual {v0, p2}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/regex/Matcher;->matches()Z

    move-result v0

    if-nez v0, :cond_148

    :cond_115
    return-void

    .line 185
    :cond_116
    :goto_116
    const-string v0, "active"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_148

    const-string v0, "observed_end"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_148

    const-string v0, "unknown"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_148

    return-void

    .line 183
    :cond_12f
    :goto_12f
    const-string v0, "on"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_148

    const-string v0, "off"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_148

    const-string v0, "unknown"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_148

    return-void

    .line 192
    :cond_148
    const-string v0, "standby"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_15e

    iget-object v0, p0, Lcom/android/systemui/k4/K4Events;->network:Lcom/android/systemui/k4/K4Network;

    if-eqz v0, :cond_15c

    iget-object v0, p0, Lcom/android/systemui/k4/K4Events;->network:Lcom/android/systemui/k4/K4Network;

    invoke-virtual {v0}, Lcom/android/systemui/k4/K4Network;->drainWake()Z

    move-result v0

    if-nez v0, :cond_15e

    :cond_15c
    const-string p2, "unknown"

    .line 193
    :cond_15e
    const-string v0, "screen"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    .line 194
    nop

    .line 195
    iget-object v1, p0, Lcom/android/systemui/k4/K4Events;->rules:Lcom/android/systemui/k4/K4Rules;

    if-eqz v1, :cond_183

    if-eqz v0, :cond_183

    const-string v1, "on"

    invoke-virtual {v1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_183

    iget-boolean v1, p0, Lcom/android/systemui/k4/K4Events;->attempted:Z

    if-nez v1, :cond_183

    .line 196
    iput-boolean v3, p0, Lcom/android/systemui/k4/K4Events;->attempted:Z

    .line 197
    new-instance v1, Lcom/android/systemui/k4/K4Baseline;

    sget-object v2, Lcom/android/systemui/k4/K4Events;->context:Landroid/content/Context;

    sget-object v3, Lcom/android/systemui/k4/K4Events;->consent:Landroid/content/SharedPreferences;

    invoke-direct {v1, v2, v3}, Lcom/android/systemui/k4/K4Baseline;-><init>(Landroid/content/Context;Landroid/content/SharedPreferences;)V

    goto :goto_184

    .line 199
    :cond_183
    const/4 v1, 0x0

    :goto_184
    sget-object v2, Lcom/android/systemui/k4/K4Events;->RECORDS:Ljava/lang/Object;

    monitor-enter v2

    .line 200
    :try_start_187
    sget-object v3, Lcom/android/systemui/k4/K4Events;->current:Lcom/android/systemui/k4/K4Events;

    if-eq v3, p0, :cond_18d

    monitor-exit v2

    return-void

    .line 201
    :cond_18d
    if-eqz v0, :cond_1a4

    .line 202
    iget-object v3, p0, Lcom/android/systemui/k4/K4Events;->lastScreen:Ljava/lang/String;

    invoke-virtual {p2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_199

    monitor-exit v2

    return-void

    .line 203
    :cond_199
    iput-object p2, p0, Lcom/android/systemui/k4/K4Events;->lastScreen:Ljava/lang/String;

    .line 204
    const-string v3, "on"

    invoke-virtual {v3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    sput-boolean v3, Lcom/android/systemui/k4/K4Events;->interactive:Z

    goto :goto_1aa

    .line 206
    :cond_1a4
    sget-boolean v3, Lcom/android/systemui/k4/K4Events;->interactive:Z

    if-nez v3, :cond_1aa

    monitor-exit v2

    return-void

    .line 207
    :cond_1aa
    :goto_1aa
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    .line 208
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "\t"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "\t"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "\tunknown\n"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcom/android/systemui/k4/K4Events;->keep(Ljava/lang/String;)V

    .line 209
    iget-object v5, p0, Lcom/android/systemui/k4/K4Events;->rules:Lcom/android/systemui/k4/K4Rules;

    if-eqz v5, :cond_1f9

    .line 210
    invoke-direct {p0, v3, v4, p1, p2}, Lcom/android/systemui/k4/K4Events;->evaluate(JLjava/lang/String;Ljava/lang/String;)V

    .line 211
    if-eqz v1, :cond_1ec

    .line 212
    new-instance p1, Lcom/android/systemui/k4/K4Events$$ExternalSyntheticLambda2;

    invoke-direct {p1, p0, v3, v4}, Lcom/android/systemui/k4/K4Events$$ExternalSyntheticLambda2;-><init>(Lcom/android/systemui/k4/K4Events;J)V

    invoke-virtual {v1, p1}, Lcom/android/systemui/k4/K4Baseline;->restore(Lcom/android/systemui/k4/K4Network$Sink;)V

    .line 216
    iput-object v1, p0, Lcom/android/systemui/k4/K4Events;->baseline:Lcom/android/systemui/k4/K4Baseline;

    goto :goto_1f9

    .line 217
    :cond_1ec
    iget-object v1, p0, Lcom/android/systemui/k4/K4Events;->baseline:Lcom/android/systemui/k4/K4Baseline;

    if-eqz v1, :cond_1f9

    sget-boolean v1, Lcom/android/systemui/k4/K4Events;->interactive:Z

    if-eqz v1, :cond_1f9

    iget-object v1, p0, Lcom/android/systemui/k4/K4Events;->baseline:Lcom/android/systemui/k4/K4Baseline;

    invoke-virtual {v1, p1, p2}, Lcom/android/systemui/k4/K4Baseline;->observe(Ljava/lang/String;Ljava/lang/String;)V

    .line 219
    :cond_1f9
    :goto_1f9
    monitor-exit v2
    :try_end_1fa
    .catchall {:try_start_187 .. :try_end_1fa} :catchall_20b

    .line 220
    if-eqz v0, :cond_201

    sget-boolean p1, Lcom/android/systemui/k4/K4Events;->interactive:Z

    invoke-static {p1}, Lcom/android/systemui/k4/K4Trace;->screen(Z)V

    .line 221
    :cond_201
    if-eqz v0, :cond_20a

    sget-boolean p1, Lcom/android/systemui/k4/K4Events;->interactive:Z

    if-nez p1, :cond_20a

    invoke-static {}, Lcom/android/systemui/k4/K4Events;->flushNow()V

    .line 222
    :cond_20a
    return-void

    .line 219
    :catchall_20b
    move-exception p1

    :try_start_20c
    monitor-exit v2
    :try_end_20d
    .catchall {:try_start_20c .. :try_end_20d} :catchall_20b

    throw p1

    .line 162
    :cond_20e
    :goto_20e
    return-void

    nop

    :sswitch_data_210
    .sparse-switch
        -0x6453c6ef -> :sswitch_3e
        0xb3c7eed -> :sswitch_34
        0x2b914b56 -> :sswitch_2a
        0x5c564c6c -> :sswitch_20
        0x72ec285a -> :sswitch_16
    .end sparse-switch

    :pswitch_data_226
    .packed-switch 0x0
        :pswitch_71
        :pswitch_68
        :pswitch_5f
        :pswitch_56
        :pswitch_4d
    .end packed-switch
.end method

.method synthetic lambda$event$0$com-android-systemui-k4-K4Events(JLjava/lang/String;Ljava/lang/String;)V
    .registers 7

    .line 213
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\t"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\tunknown\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/systemui/k4/K4Events;->keep(Ljava/lang/String;)V

    .line 214
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/systemui/k4/K4Events;->evaluate(JLjava/lang/String;Ljava/lang/String;)V

    .line 215
    return-void
.end method

.method synthetic lambda$restore$0$com-android-systemui-k4-K4Events(Lcom/android/systemui/k4/K4Events$Lines;J)V
    .registers 11

    .line 258
    sget-object v0, Lcom/android/systemui/k4/K4Events;->persist:Lcom/android/systemui/k4/K4Persist;

    iget v0, v0, Lcom/android/systemui/k4/K4Persist;->failures:I

    .line 259
    sget-object v1, Lcom/android/systemui/k4/K4Events;->persist:Lcom/android/systemui/k4/K4Persist;

    invoke-static {}, Lcom/android/systemui/k4/K4Persist;->bootId()Ljava/lang/String;

    move-result-object v2

    .line 260
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v5

    sub-long/2addr v3, v5

    const-wide/16 v5, 0x3e8

    div-long/2addr v3, v5

    .line 259
    invoke-virtual {v1, v2, v3, v4}, Lcom/android/systemui/k4/K4Persist;->open(Ljava/lang/String;J)Ljava/lang/String;

    move-result-object v1

    .line 261
    sget-object v2, Lcom/android/systemui/k4/K4Events;->persist:Lcom/android/systemui/k4/K4Persist;

    iget v2, v2, Lcom/android/systemui/k4/K4Persist;->failures:I

    if-ne v2, v0, :cond_22

    const/4 v0, 0x1

    goto :goto_23

    :cond_22
    const/4 v0, 0x0

    :goto_23
    iput-boolean v0, p0, Lcom/android/systemui/k4/K4Events;->historyReady:Z

    .line 262
    if-eqz p1, :cond_54

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2e

    goto :goto_54

    .line 263
    :cond_2e
    sget-object v0, Lcom/android/systemui/k4/K4Events;->RECORDS:Ljava/lang/Object;

    monitor-enter v0

    .line 264
    :try_start_31
    sget-object v2, Lcom/android/systemui/k4/K4Events;->events:Lcom/android/systemui/k4/K4Events$Lines;

    if-ne v2, p1, :cond_4f

    .line 265
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, "\trecorder\tbegin\tunknown\n"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/android/systemui/k4/K4Events$Lines;->prepend(Ljava/lang/String;)V

    .line 266
    :cond_4f
    monitor-exit v0

    .line 267
    return-void

    .line 266
    :catchall_51
    move-exception p1

    monitor-exit v0
    :try_end_53
    .catchall {:try_start_31 .. :try_end_53} :catchall_51

    throw p1

    .line 262
    :cond_54
    :goto_54
    return-void
.end method

.method public run()V
    .registers 6

    .line 299
    sget-object v0, Lcom/android/systemui/k4/K4Events;->RECORDS:Ljava/lang/Object;

    monitor-enter v0

    .line 300
    :try_start_3
    sget-object v1, Lcom/android/systemui/k4/K4Events;->current:Lcom/android/systemui/k4/K4Events;

    if-ne v1, p0, :cond_24

    sget-boolean v1, Lcom/android/systemui/k4/K4Events;->interactive:Z

    if-eqz v1, :cond_24

    iget-object v1, p0, Lcom/android/systemui/k4/K4Events;->rules:Lcom/android/systemui/k4/K4Rules;

    if-nez v1, :cond_10

    goto :goto_24

    .line 301
    :cond_10
    const-wide v1, 0x7fffffffffffffffL

    iput-wide v1, p0, Lcom/android/systemui/k4/K4Events;->scheduled:J

    .line 302
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    const-string v3, "tick"

    const-string v4, "ok"

    invoke-direct {p0, v1, v2, v3, v4}, Lcom/android/systemui/k4/K4Events;->evaluate(JLjava/lang/String;Ljava/lang/String;)V

    .line 303
    monitor-exit v0

    .line 304
    return-void

    .line 300
    :cond_24
    :goto_24
    monitor-exit v0

    return-void

    .line 303
    :catchall_26
    move-exception v1

    monitor-exit v0
    :try_end_28
    .catchall {:try_start_3 .. :try_end_28} :catchall_26

    throw v1
.end method
