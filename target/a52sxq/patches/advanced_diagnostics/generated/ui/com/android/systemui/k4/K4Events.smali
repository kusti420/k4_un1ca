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

.field static indicator:Ljava/util/function/Consumer;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/Consumer<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile interactive:Z

.field private static volatile io:Ljava/util/concurrent/ScheduledExecutorService;

.field private static persist:Lcom/android/systemui/k4/K4Persist;

.field private static resumedAt:J

.field private static unrestored:Lcom/android/systemui/k4/K4Events$Lines;


# instance fields
.field private attempted:Z

.field private baseline:Lcom/android/systemui/k4/K4Baseline;

.field private volatile historyReady:Z

.field private lastIcons:Ljava/lang/String;

.field private lastScreen:Ljava/lang/String;

.field private final main:Landroid/os/Handler;

.field private moments:Lcom/android/systemui/k4/K4Moments;

.field private network:Lcom/android/systemui/k4/K4Network;

.field private final rules:Lcom/android/systemui/k4/K4Rules;

.field private scheduled:J

.field private steps:Lcom/android/systemui/k4/K4Steps;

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

.method public static synthetic $r8$lambda$qW9ng7Dc1BB7QTh7yZ6w0LCWkaU(Lcom/android/systemui/k4/K4Events;Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/android/systemui/k4/K4Events;->record(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 1

    .line 29
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/android/systemui/k4/K4Events;->RECORDS:Ljava/lang/Object;

    return-void
.end method

.method constructor <init>()V
    .registers 3

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 37
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/android/systemui/k4/K4Events;->main:Landroid/os/Handler;

    .line 38
    sget-boolean v0, Lcom/android/systemui/k4/K4Catalog;->LAB:Z

    if-eqz v0, :cond_18

    new-instance v0, Lcom/android/systemui/k4/K4Rules;

    invoke-direct {v0}, Lcom/android/systemui/k4/K4Rules;-><init>()V

    goto :goto_19

    :cond_18
    const/4 v0, 0x0

    :goto_19
    iput-object v0, p0, Lcom/android/systemui/k4/K4Events;->rules:Lcom/android/systemui/k4/K4Rules;

    .line 46
    const-wide v0, 0x7fffffffffffffffL

    iput-wide v0, p0, Lcom/android/systemui/k4/K4Events;->scheduled:J

    return-void
.end method

.method static awake()Z
    .registers 1

    .line 194
    sget-boolean v0, Lcom/android/systemui/k4/K4Events;->interactive:Z

    return v0
.end method

.method private static background(Ljava/lang/Runnable;)V
    .registers 2

    .line 355
    sget-object v0, Lcom/android/systemui/k4/K4Events;->persist:Lcom/android/systemui/k4/K4Persist;

    if-eqz v0, :cond_12

    sget-object v0, Lcom/android/systemui/k4/K4Events;->io:Ljava/util/concurrent/ScheduledExecutorService;

    if-nez v0, :cond_9

    goto :goto_12

    .line 356
    :cond_9
    :try_start_9
    sget-object v0, Lcom/android/systemui/k4/K4Events;->io:Ljava/util/concurrent/ScheduledExecutorService;

    invoke-interface {v0, p0}, Ljava/util/concurrent/ScheduledExecutorService;->execute(Ljava/lang/Runnable;)V
    :try_end_e
    .catch Ljava/lang/RuntimeException; {:try_start_9 .. :try_end_e} :catch_f
    .catch Ljava/lang/LinkageError; {:try_start_9 .. :try_end_e} :catch_f

    goto :goto_10

    .line 357
    :catch_f
    move-exception p0

    :goto_10
    nop

    .line 358
    return-void

    .line 355
    :cond_12
    :goto_12
    return-void
.end method

.method private static begin(Z)Landroid/os/Bundle;
    .registers 7

    .line 73
    const-string v0, "start"

    invoke-static {v0}, Lcom/android/systemui/k4/K4Trace;->command(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v0

    .line 74
    sget-object v1, Lcom/android/systemui/k4/K4Events;->current:Lcom/android/systemui/k4/K4Events;

    if-nez v1, :cond_46

    .line 75
    new-instance v1, Lcom/android/systemui/k4/K4Events;

    invoke-direct {v1}, Lcom/android/systemui/k4/K4Events;-><init>()V

    .line 76
    new-instance v2, Lcom/android/systemui/k4/K4Events$Lines;

    const/4 v3, 0x0

    invoke-direct {v2, v3}, Lcom/android/systemui/k4/K4Events$Lines;-><init>(Lcom/android/systemui/k4/K4Events-IA;)V

    .line 77
    sget-object v4, Lcom/android/systemui/k4/K4Events;->RECORDS:Ljava/lang/Object;

    monitor-enter v4

    .line 78
    :try_start_18
    sput-object v2, Lcom/android/systemui/k4/K4Events;->events:Lcom/android/systemui/k4/K4Events$Lines;

    .line 79
    iget-object v5, v1, Lcom/android/systemui/k4/K4Events;->rules:Lcom/android/systemui/k4/K4Rules;

    if-nez v5, :cond_20

    move-object v5, v3

    goto :goto_25

    :cond_20
    new-instance v5, Lcom/android/systemui/k4/K4Events$Lines;

    invoke-direct {v5, v3}, Lcom/android/systemui/k4/K4Events$Lines;-><init>(Lcom/android/systemui/k4/K4Events-IA;)V

    :goto_25
    sput-object v5, Lcom/android/systemui/k4/K4Events;->findings:Lcom/android/systemui/k4/K4Events$Lines;

    .line 80
    sput-object v1, Lcom/android/systemui/k4/K4Events;->current:Lcom/android/systemui/k4/K4Events;

    .line 81
    monitor-exit v4
    :try_end_2a
    .catchall {:try_start_18 .. :try_end_2a} :catchall_43

    .line 82
    if-eqz p0, :cond_2d

    goto :goto_2e

    :cond_2d
    move-object v2, v3

    :goto_2e
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    invoke-direct {v1, v2, v3, v4}, Lcom/android/systemui/k4/K4Events;->restore(Lcom/android/systemui/k4/K4Events$Lines;J)V

    .line 83
    iget-object p0, v1, Lcom/android/systemui/k4/K4Events;->main:Landroid/os/Handler;

    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v2, Lcom/android/systemui/k4/K4Events$$ExternalSyntheticLambda7;

    invoke-direct {v2, v1}, Lcom/android/systemui/k4/K4Events$$ExternalSyntheticLambda7;-><init>(Lcom/android/systemui/k4/K4Events;)V

    invoke-virtual {p0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_46

    .line 81
    :catchall_43
    move-exception p0

    :try_start_44
    monitor-exit v4
    :try_end_45
    .catchall {:try_start_44 .. :try_end_45} :catchall_43

    throw p0

    .line 85
    :cond_46
    :goto_46
    const/4 p0, 0x1

    invoke-static {p0}, Lcom/android/systemui/k4/K4Events;->indicate(Z)V

    .line 86
    return-object v0
.end method

.method private close()V
    .registers 2

    .line 184
    iget-object v0, p0, Lcom/android/systemui/k4/K4Events;->moments:Lcom/android/systemui/k4/K4Moments;

    if-eqz v0, :cond_9

    iget-object v0, p0, Lcom/android/systemui/k4/K4Events;->moments:Lcom/android/systemui/k4/K4Moments;

    invoke-virtual {v0}, Lcom/android/systemui/k4/K4Moments;->close()V

    .line 185
    :cond_9
    iget-object v0, p0, Lcom/android/systemui/k4/K4Events;->main:Landroid/os/Handler;

    invoke-virtual {v0, p0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 186
    :try_start_e
    iget-object v0, p0, Lcom/android/systemui/k4/K4Events;->network:Lcom/android/systemui/k4/K4Network;

    if-eqz v0, :cond_19

    iget-object v0, p0, Lcom/android/systemui/k4/K4Events;->network:Lcom/android/systemui/k4/K4Network;

    invoke-virtual {v0}, Lcom/android/systemui/k4/K4Network;->stop()V
    :try_end_17
    .catch Ljava/lang/RuntimeException; {:try_start_e .. :try_end_17} :catch_18
    .catch Ljava/lang/LinkageError; {:try_start_e .. :try_end_17} :catch_18

    goto :goto_19

    .line 187
    :catch_18
    move-exception v0

    :cond_19
    :goto_19
    nop

    .line 188
    :try_start_1a
    iget-object v0, p0, Lcom/android/systemui/k4/K4Events;->watch:Lcom/android/systemui/k4/K4Watch;

    if-eqz v0, :cond_25

    iget-object v0, p0, Lcom/android/systemui/k4/K4Events;->watch:Lcom/android/systemui/k4/K4Watch;

    invoke-virtual {v0}, Lcom/android/systemui/k4/K4Watch;->stop()V
    :try_end_23
    .catch Ljava/lang/RuntimeException; {:try_start_1a .. :try_end_23} :catch_24
    .catch Ljava/lang/LinkageError; {:try_start_1a .. :try_end_23} :catch_24

    goto :goto_25

    .line 189
    :catch_24
    move-exception v0

    :cond_25
    :goto_25
    nop

    .line 190
    :try_start_26
    iget-object v0, p0, Lcom/android/systemui/k4/K4Events;->steps:Lcom/android/systemui/k4/K4Steps;

    if-eqz v0, :cond_31

    iget-object v0, p0, Lcom/android/systemui/k4/K4Events;->steps:Lcom/android/systemui/k4/K4Steps;

    invoke-virtual {v0}, Lcom/android/systemui/k4/K4Steps;->stop()V
    :try_end_2f
    .catch Ljava/lang/RuntimeException; {:try_start_26 .. :try_end_2f} :catch_30
    .catch Ljava/lang/LinkageError; {:try_start_26 .. :try_end_2f} :catch_30

    goto :goto_31

    .line 191
    :catch_30
    move-exception v0

    :cond_31
    :goto_31
    nop

    .line 192
    return-void
.end method

.method static declared-synchronized command(Ljava/lang/String;)Landroid/os/Bundle;
    .registers 7

    const-class v0, Lcom/android/systemui/k4/K4Events;

    monitor-enter v0

    .line 114
    :try_start_3
    const-string v1, "start"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_31

    .line 115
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

    .line 117
    invoke-static {v2}, Lcom/android/systemui/k4/K4Events;->begin(Z)Landroid/os/Bundle;

    move-result-object p0
    :try_end_27
    .catchall {:try_start_3 .. :try_end_27} :catchall_186

    monitor-exit v0

    return-object p0

    .line 116
    :cond_29
    :try_start_29
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v1, "Recorder preference unavailable"

    invoke-direct {p0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 119
    :cond_31
    const-string v1, "stop"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_115

    const-string v1, "clear"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_43

    goto/16 :goto_115

    .line 135
    :cond_43
    const-string v1, "paths"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_63

    sget-object p0, Lcom/android/systemui/k4/K4Events;->context:Landroid/content/Context;

    if-nez p0, :cond_55

    new-instance p0, Landroid/os/Bundle;

    invoke-direct {p0}, Landroid/os/Bundle;-><init>()V

    goto :goto_61

    :cond_55
    sget-object p0, Lcom/android/systemui/k4/K4Events;->context:Landroid/content/Context;

    invoke-static {p0}, Lcom/android/systemui/k4/K4Steps;->journal(Landroid/content/Context;)Ljava/util/function/Supplier;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/function/Supplier;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/os/Bundle;
    :try_end_61
    .catchall {:try_start_29 .. :try_end_61} :catchall_186

    :goto_61
    monitor-exit v0

    return-object p0

    .line 136
    :cond_63
    :try_start_63
    const-string v1, "previous"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_a7

    .line 139
    new-instance p0, Landroid/os/Bundle;

    invoke-direct {p0}, Landroid/os/Bundle;-><init>()V

    .line 140
    sget-object v1, Lcom/android/systemui/k4/K4Events;->current:Lcom/android/systemui/k4/K4Events;

    if-eqz v1, :cond_a5

    sget-object v1, Lcom/android/systemui/k4/K4Events;->current:Lcom/android/systemui/k4/K4Events;

    iget-boolean v1, v1, Lcom/android/systemui/k4/K4Events;->historyReady:Z

    if-eqz v1, :cond_a5

    sget-object v1, Lcom/android/systemui/k4/K4Events;->persist:Lcom/android/systemui/k4/K4Persist;

    invoke-virtual {v1}, Lcom/android/systemui/k4/K4Persist;->ready()Z

    move-result v1

    if-nez v1, :cond_83

    goto :goto_a5

    .line 141
    :cond_83
    sget-object v1, Lcom/android/systemui/k4/K4Events;->persist:Lcom/android/systemui/k4/K4Persist;

    invoke-virtual {v1}, Lcom/android/systemui/k4/K4Persist;->previous()Ljava/lang/String;

    move-result-object v1

    .line 142
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_a3

    .line 143
    const-string v2, "events_previous"

    invoke-virtual {p0, v2, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 144
    const-string v1, "events_previous_start"

    sget-object v2, Lcom/android/systemui/k4/K4Events;->persist:Lcom/android/systemui/k4/K4Persist;

    invoke-virtual {v2}, Lcom/android/systemui/k4/K4Persist;->previousStart()J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v1, v2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_a3
    .catchall {:try_start_63 .. :try_end_a3} :catchall_186

    .line 146
    :cond_a3
    monitor-exit v0

    return-object p0

    .line 140
    :cond_a5
    :goto_a5
    monitor-exit v0

    return-object p0

    .line 148
    :cond_a7
    :try_start_a7
    invoke-static {p0}, Lcom/android/systemui/k4/K4Trace;->command(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v1

    .line 149
    const-string v2, "snapshot"

    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_b6

    invoke-static {v1}, Lcom/android/systemui/k4/K4Network;->atExport(Landroid/os/Bundle;)V

    .line 151
    :cond_b6
    const-string v2, "snapshot"

    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_d3

    sget-object v2, Lcom/android/systemui/k4/K4Events;->current:Lcom/android/systemui/k4/K4Events;

    if-eqz v2, :cond_d3

    const-string v2, "events_unsaved"

    sget-object v3, Lcom/android/systemui/k4/K4Events;->persist:Lcom/android/systemui/k4/K4Persist;

    if-nez v3, :cond_ca

    const/4 v3, -0x1

    goto :goto_d0

    :cond_ca
    sget-object v3, Lcom/android/systemui/k4/K4Events;->persist:Lcom/android/systemui/k4/K4Persist;

    invoke-virtual {v3}, Lcom/android/systemui/k4/K4Persist;->lost()I

    move-result v3

    :goto_d0
    invoke-virtual {v1, v2, v3}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 152
    :cond_d3
    const-string v2, "snapshot"

    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_113

    sget-object p0, Lcom/android/systemui/k4/K4Events;->RECORDS:Ljava/lang/Object;

    monitor-enter p0
    :try_end_de
    .catchall {:try_start_a7 .. :try_end_de} :catchall_186

    .line 153
    :try_start_de
    sget-object v2, Lcom/android/systemui/k4/K4Events;->events:Lcom/android/systemui/k4/K4Events$Lines;

    if-eqz v2, :cond_f6

    .line 154
    const-string v2, "events"

    sget-object v3, Lcom/android/systemui/k4/K4Events;->events:Lcom/android/systemui/k4/K4Events$Lines;

    invoke-virtual {v3}, Lcom/android/systemui/k4/K4Events$Lines;->text()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 155
    const-string v2, "events_lost"

    sget-object v3, Lcom/android/systemui/k4/K4Events;->events:Lcom/android/systemui/k4/K4Events$Lines;

    iget v3, v3, Lcom/android/systemui/k4/K4Events$Lines;->lost:I

    invoke-virtual {v1, v2, v3}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 157
    :cond_f6
    sget-object v2, Lcom/android/systemui/k4/K4Events;->findings:Lcom/android/systemui/k4/K4Events$Lines;

    if-eqz v2, :cond_10e

    .line 158
    const-string v2, "rules"

    sget-object v3, Lcom/android/systemui/k4/K4Events;->findings:Lcom/android/systemui/k4/K4Events$Lines;

    invoke-virtual {v3}, Lcom/android/systemui/k4/K4Events$Lines;->text()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 159
    const-string v2, "rules_lost"

    sget-object v3, Lcom/android/systemui/k4/K4Events;->findings:Lcom/android/systemui/k4/K4Events$Lines;

    iget v3, v3, Lcom/android/systemui/k4/K4Events$Lines;->lost:I

    invoke-virtual {v1, v2, v3}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 161
    :cond_10e
    monitor-exit p0

    goto :goto_113

    :catchall_110
    move-exception v1

    monitor-exit p0
    :try_end_112
    .catchall {:try_start_de .. :try_end_112} :catchall_110

    :try_start_112
    throw v1
    :try_end_113
    .catchall {:try_start_112 .. :try_end_113} :catchall_186

    .line 162
    :cond_113
    :goto_113
    monitor-exit v0

    return-object v1

    .line 120
    :cond_115
    :goto_115
    :try_start_115
    sget-object v1, Lcom/android/systemui/k4/K4Events;->current:Lcom/android/systemui/k4/K4Events;

    .line 121
    sget-object v3, Lcom/android/systemui/k4/K4Events;->RECORDS:Ljava/lang/Object;

    monitor-enter v3
    :try_end_11a
    .catchall {:try_start_115 .. :try_end_11a} :catchall_186

    .line 122
    const/4 v4, 0x0

    :try_start_11b
    sput-object v4, Lcom/android/systemui/k4/K4Events;->current:Lcom/android/systemui/k4/K4Events;

    .line 123
    sput-boolean v2, Lcom/android/systemui/k4/K4Events;->interactive:Z

    .line 124
    const-string v5, "clear"

    invoke-virtual {v5, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_12b

    sput-object v4, Lcom/android/systemui/k4/K4Events;->findings:Lcom/android/systemui/k4/K4Events$Lines;

    sput-object v4, Lcom/android/systemui/k4/K4Events;->events:Lcom/android/systemui/k4/K4Events$Lines;

    .line 125
    :cond_12b
    monitor-exit v3
    :try_end_12c
    .catchall {:try_start_11b .. :try_end_12c} :catchall_183

    .line 126
    if-eqz v1, :cond_13b

    :try_start_12e
    iget-object v3, v1, Lcom/android/systemui/k4/K4Events;->main:Landroid/os/Handler;

    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v4, Lcom/android/systemui/k4/K4Events$$ExternalSyntheticLambda5;

    invoke-direct {v4, v1}, Lcom/android/systemui/k4/K4Events$$ExternalSyntheticLambda5;-><init>(Lcom/android/systemui/k4/K4Events;)V

    invoke-virtual {v3, v4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 127
    :cond_13b
    const-string v1, "clear"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_155

    new-instance v1, Lcom/android/systemui/k4/K4Events$$ExternalSyntheticLambda6;

    invoke-direct {v1}, Lcom/android/systemui/k4/K4Events$$ExternalSyntheticLambda6;-><init>()V

    invoke-static {v1}, Lcom/android/systemui/k4/K4Events;->background(Ljava/lang/Runnable;)V

    sget-object v1, Lcom/android/systemui/k4/K4Events;->context:Landroid/content/Context;

    if-eqz v1, :cond_158

    sget-object v1, Lcom/android/systemui/k4/K4Events;->context:Landroid/content/Context;

    invoke-static {v1}, Lcom/android/systemui/k4/K4Steps;->clear(Landroid/content/Context;)V

    goto :goto_158

    .line 128
    :cond_155
    invoke-static {}, Lcom/android/systemui/k4/K4Events;->flushNow()V

    .line 129
    :cond_158
    :goto_158
    invoke-static {v2}, Lcom/android/systemui/k4/K4Events;->indicate(Z)V

    .line 130
    invoke-static {p0}, Lcom/android/systemui/k4/K4Trace;->command(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object p0

    .line 131
    sget-object v1, Lcom/android/systemui/k4/K4Events;->consent:Landroid/content/SharedPreferences;

    if-eqz v1, :cond_17b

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
    :try_end_177
    .catchall {:try_start_12e .. :try_end_177} :catchall_186

    if-eqz v1, :cond_17b

    .line 133
    monitor-exit v0

    return-object p0

    .line 132
    :cond_17b
    :try_start_17b
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v1, "Recorder preference unavailable"

    invoke-direct {p0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_183
    .catchall {:try_start_17b .. :try_end_183} :catchall_186

    .line 125
    :catchall_183
    move-exception p0

    :try_start_184
    monitor-exit v3
    :try_end_185
    .catchall {:try_start_184 .. :try_end_185} :catchall_183

    :try_start_185
    throw p0

    .line 113
    :catchall_186
    move-exception p0

    monitor-exit v0
    :try_end_188
    .catchall {:try_start_185 .. :try_end_188} :catchall_186

    throw p0
.end method

.method static drainIo()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 368
    sget-object v0, Lcom/android/systemui/k4/K4Events;->persist:Lcom/android/systemui/k4/K4Persist;

    if-eqz v0, :cond_16

    sget-object v0, Lcom/android/systemui/k4/K4Events;->io:Ljava/util/concurrent/ScheduledExecutorService;

    if-eqz v0, :cond_16

    sget-object v0, Lcom/android/systemui/k4/K4Events;->io:Ljava/util/concurrent/ScheduledExecutorService;

    new-instance v1, Lcom/android/systemui/k4/K4Events$$ExternalSyntheticLambda1;

    invoke-direct {v1}, Lcom/android/systemui/k4/K4Events$$ExternalSyntheticLambda1;-><init>()V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ScheduledExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/concurrent/Future;->get()Ljava/lang/Object;

    .line 369
    :cond_16
    return-void
.end method

.method private evaluate(JLjava/lang/String;Ljava/lang/String;)V
    .registers 12

    .line 373
    iget-object v0, p0, Lcom/android/systemui/k4/K4Events;->rules:Lcom/android/systemui/k4/K4Rules;

    const-string v5, "unknown"

    move-wide v1, p1

    move-object v3, p3

    move-object v4, p4

    invoke-virtual/range {v0 .. v5}, Lcom/android/systemui/k4/K4Rules;->accept(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 374
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_16

    sget-object p2, Lcom/android/systemui/k4/K4Events;->findings:Lcom/android/systemui/k4/K4Events$Lines;

    invoke-virtual {p2, p1}, Lcom/android/systemui/k4/K4Events$Lines;->add(Ljava/lang/String;)V

    .line 375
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

    .line 376
    :goto_27
    iget-wide v5, p0, Lcom/android/systemui/k4/K4Events;->scheduled:J

    cmp-long p1, v5, v3

    if-nez p1, :cond_2e

    return-void

    .line 377
    :cond_2e
    iget-object p1, p0, Lcom/android/systemui/k4/K4Events;->main:Landroid/os/Handler;

    invoke-virtual {p1, p0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 378
    iput-wide v3, p0, Lcom/android/systemui/k4/K4Events;->scheduled:J

    .line 379
    cmp-long p1, v3, p2

    if-eqz p1, :cond_45

    iget-object p1, p0, Lcom/android/systemui/k4/K4Events;->main:Landroid/os/Handler;

    const-wide/16 p2, 0x1

    sub-long/2addr v3, v1

    invoke-static {p2, p3, v3, v4}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p2

    invoke-virtual {p1, p0, p2, p3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 380
    :cond_45
    return-void
.end method

.method private static flush(Z)V
    .registers 4

    .line 327
    sget-object v0, Lcom/android/systemui/k4/K4Events;->persist:Lcom/android/systemui/k4/K4Persist;

    invoke-virtual {v0}, Lcom/android/systemui/k4/K4Persist;->ready()Z

    move-result v0

    if-nez v0, :cond_13

    sget-object v0, Lcom/android/systemui/k4/K4Events;->persist:Lcom/android/systemui/k4/K4Persist;

    invoke-virtual {v0}, Lcom/android/systemui/k4/K4Persist;->dirty()Z

    move-result v0

    if-eqz v0, :cond_13

    invoke-static {}, Lcom/android/systemui/k4/K4Events;->openDisk()V

    .line 328
    :cond_13
    sget-object v0, Lcom/android/systemui/k4/K4Events;->persist:Lcom/android/systemui/k4/K4Persist;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2, p0}, Lcom/android/systemui/k4/K4Persist;->flush(JZ)Z

    .line 329
    return-void
.end method

.method private static flushLater()V
    .registers 4

    .line 309
    sget-object v0, Lcom/android/systemui/k4/K4Events;->RECORDS:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    :try_start_4
    sput-boolean v1, Lcom/android/systemui/k4/K4Events;->flushQueued:Z

    monitor-exit v0
    :try_end_7
    .catchall {:try_start_4 .. :try_end_7} :catchall_2f

    .line 310
    sget-object v0, Lcom/android/systemui/k4/K4Events;->persist:Lcom/android/systemui/k4/K4Persist;

    .line 311
    if-nez v0, :cond_c

    return-void

    .line 312
    :cond_c
    invoke-static {v1}, Lcom/android/systemui/k4/K4Events;->flush(Z)V

    .line 313
    invoke-virtual {v0}, Lcom/android/systemui/k4/K4Persist;->dirty()Z

    move-result v0

    if-eqz v0, :cond_2e

    sget-object v0, Lcom/android/systemui/k4/K4Events;->RECORDS:Ljava/lang/Object;

    monitor-enter v0

    .line 314
    :try_start_18
    sget-boolean v1, Lcom/android/systemui/k4/K4Events;->flushQueued:Z

    if-nez v1, :cond_29

    .line 315
    const/4 v1, 0x1

    sput-boolean v1, Lcom/android/systemui/k4/K4Events;->flushQueued:Z

    .line 316
    new-instance v1, Lcom/android/systemui/k4/K4Events$$ExternalSyntheticLambda9;

    invoke-direct {v1}, Lcom/android/systemui/k4/K4Events$$ExternalSyntheticLambda9;-><init>()V

    const-wide/16 v2, 0x7530

    invoke-static {v1, v2, v3}, Lcom/android/systemui/k4/K4Events;->schedule(Ljava/lang/Runnable;J)V

    .line 318
    :cond_29
    monitor-exit v0

    goto :goto_2e

    :catchall_2b
    move-exception v1

    monitor-exit v0
    :try_end_2d
    .catchall {:try_start_18 .. :try_end_2d} :catchall_2b

    throw v1

    .line 319
    :cond_2e
    :goto_2e
    return-void

    .line 309
    :catchall_2f
    move-exception v1

    :try_start_30
    monitor-exit v0
    :try_end_31
    .catchall {:try_start_30 .. :try_end_31} :catchall_2f

    throw v1
.end method

.method private static flushNow()V
    .registers 1

    .line 322
    new-instance v0, Lcom/android/systemui/k4/K4Events$$ExternalSyntheticLambda10;

    invoke-direct {v0}, Lcom/android/systemui/k4/K4Events$$ExternalSyntheticLambda10;-><init>()V

    invoke-static {v0}, Lcom/android/systemui/k4/K4Events;->background(Ljava/lang/Runnable;)V

    .line 323
    return-void
.end method

.method static freeze(Ljava/lang/String;Ljava/util/function/Consumer;)V
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/function/Consumer<",
            "Ljava/lang/Boolean;",
            ">;)V"
        }
    .end annotation

    .line 97
    sget-object v0, Lcom/android/systemui/k4/K4Events;->RECORDS:Ljava/lang/Object;

    monitor-enter v0

    .line 98
    :try_start_3
    sget-object v1, Lcom/android/systemui/k4/K4Events;->current:Lcom/android/systemui/k4/K4Events;

    const/4 v2, 0x0

    if-eqz v1, :cond_70

    const-string v1, "\n"

    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    array-length v1, p0

    move v3, v2

    :goto_10
    if-ge v3, v1, :cond_70

    aget-object v4, p0, v3

    .line 99
    const/16 v5, 0x3d

    invoke-virtual {v4, v5}, Ljava/lang/String;->indexOf(I)I

    move-result v5

    .line 100
    if-ltz v5, :cond_6d

    invoke-virtual {v4, v2, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    const-string v7, "freeze|freeze_(focus|input_focus|top|top[1-8]|top_more|consumers|resumed|transition)"

    invoke-virtual {v6, v7}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_6d

    add-int/lit8 v6, v5, 0x1

    .line 101
    invoke-virtual {v4, v6}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v7

    const-string v8, "requested|saved|failed|yes|none|unavailable|idle|running|(launcher|recents|systemui|shade|statusbar|navbar|keyboard|wallpaper|bouncer|recents_input|pip_input|settings|camera|gallery|edge_panel|monitor|other)_(full|part)_(focus|nofocus)_(overlay|window)|(launcher|recents|systemui|shade|statusbar|navbar|keyboard|wallpaper|bouncer|recents_input|pip_input|settings|camera|gallery|edge_panel|monitor|other|pip)(_(launcher|recents|systemui|shade|statusbar|navbar|keyboard|wallpaper|bouncer|recents_input|pip_input|settings|camera|gallery|edge_panel|monitor|other|pip)){0,3}"

    invoke-virtual {v7, v8}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_37

    goto :goto_6d

    .line 102
    :cond_37
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v7

    invoke-virtual {v4, v2, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    .line 103
    invoke-virtual {v4, v6}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "\t"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "\t"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "\tunknown\n"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 102
    invoke-static {v4}, Lcom/android/systemui/k4/K4Events;->keep(Ljava/lang/String;)V

    .line 98
    :cond_6d
    :goto_6d
    add-int/lit8 v3, v3, 0x1

    goto :goto_10

    .line 105
    :cond_70
    monitor-exit v0
    :try_end_71
    .catchall {:try_start_3 .. :try_end_71} :catchall_91

    .line 106
    invoke-static {}, Lcom/android/systemui/k4/K4Events;->flushNow()V

    .line 107
    if-nez p1, :cond_77

    return-void

    .line 109
    :cond_77
    sget-object p0, Lcom/android/systemui/k4/K4Events;->persist:Lcom/android/systemui/k4/K4Persist;

    if-eqz p0, :cond_89

    sget-object p0, Lcom/android/systemui/k4/K4Events;->io:Ljava/util/concurrent/ScheduledExecutorService;

    if-nez p0, :cond_80

    goto :goto_89

    .line 110
    :cond_80
    new-instance p0, Lcom/android/systemui/k4/K4Events$$ExternalSyntheticLambda2;

    invoke-direct {p0, p1}, Lcom/android/systemui/k4/K4Events$$ExternalSyntheticLambda2;-><init>(Ljava/util/function/Consumer;)V

    invoke-static {p0}, Lcom/android/systemui/k4/K4Events;->background(Ljava/lang/Runnable;)V

    goto :goto_90

    .line 109
    :cond_89
    :goto_89
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    invoke-interface {p1, p0}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    .line 111
    :goto_90
    return-void

    .line 105
    :catchall_91
    move-exception p0

    :try_start_92
    monitor-exit v0
    :try_end_93
    .catchall {:try_start_92 .. :try_end_93} :catchall_91

    throw p0
.end method

.method static geometry(Z)V
    .registers 3

    .line 196
    sget-object v0, Lcom/android/systemui/k4/K4Events;->current:Lcom/android/systemui/k4/K4Events;

    .line 197
    if-eqz v0, :cond_10

    if-eqz p0, :cond_9

    const-string p0, "bad"

    goto :goto_b

    :cond_9
    const-string p0, "ok"

    :goto_b
    const-string v1, "status_icons"

    invoke-virtual {v0, v1, p0}, Lcom/android/systemui/k4/K4Events;->event(Ljava/lang/String;Ljava/lang/String;)V

    .line 198
    :cond_10
    return-void
.end method

.method private static indicate(Z)V
    .registers 2

    .line 90
    sget-object v0, Lcom/android/systemui/k4/K4Events;->indicator:Ljava/util/function/Consumer;

    if-eqz v0, :cond_d

    sget-object v0, Lcom/android/systemui/k4/K4Events;->indicator:Ljava/util/function/Consumer;

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    .line 91
    :cond_d
    return-void
.end method

.method static declared-synchronized init(Landroid/content/Context;)V
    .registers 7

    const-class v0, Lcom/android/systemui/k4/K4Events;

    monitor-enter v0

    .line 51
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

    .line 53
    :cond_12
    const/4 v1, 0x0

    :try_start_13
    invoke-virtual {p0}, Landroid/content/Context;->createDeviceProtectedStorageContext()Landroid/content/Context;

    move-result-object p0

    sput-object p0, Lcom/android/systemui/k4/K4Events;->context:Landroid/content/Context;

    .line 54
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

    .line 58
    :try_start_24
    new-instance p0, Lcom/android/systemui/k4/K4Events$$ExternalSyntheticLambda3;

    invoke-direct {p0}, Lcom/android/systemui/k4/K4Events$$ExternalSyntheticLambda3;-><init>()V

    invoke-static {p0}, Ljava/util/concurrent/Executors;->newSingleThreadScheduledExecutor(Ljava/util/concurrent/ThreadFactory;)Ljava/util/concurrent/ScheduledExecutorService;

    move-result-object p0

    sput-object p0, Lcom/android/systemui/k4/K4Events;->io:Ljava/util/concurrent/ScheduledExecutorService;

    .line 63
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

    .line 64
    :catch_44
    move-exception p0

    :try_start_45
    sput-object v1, Lcom/android/systemui/k4/K4Events;->persist:Lcom/android/systemui/k4/K4Persist;

    :goto_47
    nop

    .line 65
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

    .line 68
    :cond_5f
    goto :goto_63

    .line 66
    :catch_60
    move-exception p0

    .line 67
    :try_start_61
    sput-object v1, Lcom/android/systemui/k4/K4Events;->consent:Landroid/content/SharedPreferences;
    :try_end_63
    .catchall {:try_start_61 .. :try_end_63} :catchall_67

    .line 69
    :goto_63
    monitor-exit v0

    return-void

    .line 51
    :cond_65
    :goto_65
    monitor-exit v0

    return-void

    .line 50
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

    .line 298
    sget-object v0, Lcom/android/systemui/k4/K4Events;->events:Lcom/android/systemui/k4/K4Events$Lines;

    invoke-virtual {v0, p0}, Lcom/android/systemui/k4/K4Events$Lines;->add(Ljava/lang/String;)V

    .line 299
    sget-object v0, Lcom/android/systemui/k4/K4Events;->persist:Lcom/android/systemui/k4/K4Persist;

    .line 300
    if-nez v0, :cond_a

    return-void

    .line 301
    :cond_a
    invoke-virtual {v0, p0}, Lcom/android/systemui/k4/K4Persist;->append(Ljava/lang/String;)V

    .line 302
    sget-boolean p0, Lcom/android/systemui/k4/K4Events;->flushQueued:Z

    if-nez p0, :cond_1e

    .line 303
    const/4 p0, 0x1

    sput-boolean p0, Lcom/android/systemui/k4/K4Events;->flushQueued:Z

    .line 304
    new-instance p0, Lcom/android/systemui/k4/K4Events$$ExternalSyntheticLambda9;

    invoke-direct {p0}, Lcom/android/systemui/k4/K4Events$$ExternalSyntheticLambda9;-><init>()V

    const-wide/16 v0, 0x7530

    invoke-static {p0, v0, v1}, Lcom/android/systemui/k4/K4Events;->schedule(Ljava/lang/Runnable;J)V

    .line 306
    :cond_1e
    return-void
.end method

.method static synthetic lambda$command$0()V
    .registers 1

    .line 127
    sget-object v0, Lcom/android/systemui/k4/K4Events;->persist:Lcom/android/systemui/k4/K4Persist;

    invoke-virtual {v0}, Lcom/android/systemui/k4/K4Persist;->clear()V

    return-void
.end method

.method static synthetic lambda$drainIo$0()V
    .registers 0

    .line 368
    return-void
.end method

.method static synthetic lambda$flushNow$0()V
    .registers 1

    .line 322
    const/4 v0, 0x1

    invoke-static {v0}, Lcom/android/systemui/k4/K4Events;->flush(Z)V

    return-void
.end method

.method static synthetic lambda$freeze$0(Ljava/util/function/Consumer;)V
    .registers 2

    .line 110
    sget-object v0, Lcom/android/systemui/k4/K4Events;->current:Lcom/android/systemui/k4/K4Events;

    if-eqz v0, :cond_16

    sget-object v0, Lcom/android/systemui/k4/K4Events;->persist:Lcom/android/systemui/k4/K4Persist;

    invoke-virtual {v0}, Lcom/android/systemui/k4/K4Persist;->ready()Z

    move-result v0

    if-eqz v0, :cond_16

    sget-object v0, Lcom/android/systemui/k4/K4Events;->persist:Lcom/android/systemui/k4/K4Persist;

    invoke-virtual {v0}, Lcom/android/systemui/k4/K4Persist;->dirty()Z

    move-result v0

    if-nez v0, :cond_16

    const/4 v0, 0x1

    goto :goto_17

    :cond_16
    const/4 v0, 0x0

    :goto_17
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-interface {p0, v0}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic lambda$init$0(Ljava/lang/Runnable;)Ljava/lang/Thread;
    .registers 3

    .line 59
    new-instance v0, Ljava/lang/Thread;

    const-string v1, "k4events-io"

    invoke-direct {v0, p0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 60
    const/4 p0, 0x1

    invoke-virtual {v0, p0}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 61
    return-object v0
.end method

.method private open()V
    .registers 4

    .line 166
    const-string v0, "unknown"

    sget-object v1, Lcom/android/systemui/k4/K4Events;->current:Lcom/android/systemui/k4/K4Events;

    if-eq v1, p0, :cond_7

    return-void

    .line 168
    :cond_7
    :try_start_7
    new-instance v1, Lcom/android/systemui/k4/K4Network;

    sget-object v2, Lcom/android/systemui/k4/K4Events;->context:Landroid/content/Context;

    invoke-direct {v1, v2, p0}, Lcom/android/systemui/k4/K4Network;-><init>(Landroid/content/Context;Lcom/android/systemui/k4/K4Network$Sink;)V

    iput-object v1, p0, Lcom/android/systemui/k4/K4Events;->network:Lcom/android/systemui/k4/K4Network;

    .line 169
    iget-object v1, p0, Lcom/android/systemui/k4/K4Events;->network:Lcom/android/systemui/k4/K4Network;

    invoke-virtual {v1}, Lcom/android/systemui/k4/K4Network;->start()V
    :try_end_15
    .catch Ljava/lang/RuntimeException; {:try_start_7 .. :try_end_15} :catch_16
    .catch Ljava/lang/LinkageError; {:try_start_7 .. :try_end_15} :catch_16

    .line 170
    goto :goto_1c

    :catch_16
    move-exception v1

    const-string v1, "screen"

    invoke-virtual {p0, v1, v0}, Lcom/android/systemui/k4/K4Events;->event(Ljava/lang/String;Ljava/lang/String;)V

    .line 171
    :goto_1c
    sget-object v1, Lcom/android/systemui/k4/K4Events;->current:Lcom/android/systemui/k4/K4Events;

    if-eq v1, p0, :cond_21

    return-void

    .line 173
    :cond_21
    :try_start_21
    new-instance v1, Lcom/android/systemui/k4/K4Watch;

    sget-object v2, Lcom/android/systemui/k4/K4Events;->context:Landroid/content/Context;

    invoke-direct {v1, v2, p0}, Lcom/android/systemui/k4/K4Watch;-><init>(Landroid/content/Context;Lcom/android/systemui/k4/K4Network$Sink;)V

    iput-object v1, p0, Lcom/android/systemui/k4/K4Events;->watch:Lcom/android/systemui/k4/K4Watch;

    .line 174
    iget-object v1, p0, Lcom/android/systemui/k4/K4Events;->watch:Lcom/android/systemui/k4/K4Watch;

    invoke-virtual {v1}, Lcom/android/systemui/k4/K4Watch;->start()V
    :try_end_2f
    .catch Ljava/lang/RuntimeException; {:try_start_21 .. :try_end_2f} :catch_30
    .catch Ljava/lang/LinkageError; {:try_start_21 .. :try_end_2f} :catch_30

    .line 175
    goto :goto_36

    :catch_30
    move-exception v1

    const-string v1, "watch"

    invoke-virtual {p0, v1, v0}, Lcom/android/systemui/k4/K4Events;->event(Ljava/lang/String;Ljava/lang/String;)V

    .line 176
    :goto_36
    sget-object v0, Lcom/android/systemui/k4/K4Events;->current:Lcom/android/systemui/k4/K4Events;

    if-eq v0, p0, :cond_3b

    return-void

    .line 178
    :cond_3b
    :try_start_3b
    new-instance v0, Lcom/android/systemui/k4/K4Steps;

    sget-object v1, Lcom/android/systemui/k4/K4Events;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/android/systemui/k4/K4Steps;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/android/systemui/k4/K4Events;->steps:Lcom/android/systemui/k4/K4Steps;

    .line 179
    iget-object v0, p0, Lcom/android/systemui/k4/K4Events;->steps:Lcom/android/systemui/k4/K4Steps;

    invoke-virtual {v0}, Lcom/android/systemui/k4/K4Steps;->start()V
    :try_end_49
    .catch Ljava/lang/RuntimeException; {:try_start_3b .. :try_end_49} :catch_4a
    .catch Ljava/lang/LinkageError; {:try_start_3b .. :try_end_49} :catch_4a

    .line 180
    goto :goto_4e

    :catch_4a
    move-exception v0

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/systemui/k4/K4Events;->steps:Lcom/android/systemui/k4/K4Steps;

    .line 181
    :goto_4e
    return-void
.end method

.method private static openDisk()V
    .registers 6

    .line 342
    sget-object v0, Lcom/android/systemui/k4/K4Events;->persist:Lcom/android/systemui/k4/K4Persist;

    invoke-static {}, Lcom/android/systemui/k4/K4Persist;->bootId()Ljava/lang/String;

    move-result-object v1

    .line 343
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    sub-long/2addr v2, v4

    const-wide/16 v4, 0x3e8

    div-long/2addr v2, v4

    .line 342
    invoke-virtual {v0, v1, v2, v3}, Lcom/android/systemui/k4/K4Persist;->open(Ljava/lang/String;J)Ljava/lang/String;

    move-result-object v0

    .line 344
    sget-object v1, Lcom/android/systemui/k4/K4Events;->persist:Lcom/android/systemui/k4/K4Persist;

    invoke-virtual {v1}, Lcom/android/systemui/k4/K4Persist;->ready()Z

    move-result v1

    if-nez v1, :cond_1f

    return-void

    .line 345
    :cond_1f
    sget-object v1, Lcom/android/systemui/k4/K4Events;->unrestored:Lcom/android/systemui/k4/K4Events$Lines;

    .line 346
    const/4 v2, 0x0

    sput-object v2, Lcom/android/systemui/k4/K4Events;->unrestored:Lcom/android/systemui/k4/K4Events$Lines;

    .line 347
    if-eqz v1, :cond_55

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_2d

    goto :goto_55

    .line 348
    :cond_2d
    sget-object v2, Lcom/android/systemui/k4/K4Events;->RECORDS:Ljava/lang/Object;

    monitor-enter v2

    .line 349
    :try_start_30
    sget-object v3, Lcom/android/systemui/k4/K4Events;->events:Lcom/android/systemui/k4/K4Events$Lines;

    if-ne v3, v1, :cond_50

    .line 350
    sget-wide v3, Lcom/android/systemui/k4/K4Events;->resumedAt:J

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "\trecorder\tbegin\tunknown\n"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/android/systemui/k4/K4Events$Lines;->prepend(Ljava/lang/String;)V

    .line 351
    :cond_50
    monitor-exit v2

    .line 352
    return-void

    .line 351
    :catchall_52
    move-exception v0

    monitor-exit v2
    :try_end_54
    .catchall {:try_start_30 .. :try_end_54} :catchall_52

    throw v0

    .line 347
    :cond_55
    :goto_55
    return-void
.end method

.method private record(Ljava/lang/String;Ljava/lang/String;)V
    .registers 7

    .line 216
    sget-object v0, Lcom/android/systemui/k4/K4Events;->RECORDS:Ljava/lang/Object;

    monitor-enter v0

    .line 217
    :try_start_3
    sget-object v1, Lcom/android/systemui/k4/K4Events;->current:Lcom/android/systemui/k4/K4Events;

    if-ne v1, p0, :cond_35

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

    .line 218
    :cond_35
    monitor-exit v0

    .line 219
    return-void

    .line 218
    :catchall_37
    move-exception p1

    monitor-exit v0
    :try_end_39
    .catchall {:try_start_3 .. :try_end_39} :catchall_37

    throw p1
.end method

.method static recording()Z
    .registers 1

    .line 93
    sget-object v0, Lcom/android/systemui/k4/K4Events;->current:Lcom/android/systemui/k4/K4Events;

    if-eqz v0, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    :goto_7
    return v0
.end method

.method private restore(Lcom/android/systemui/k4/K4Events$Lines;J)V
    .registers 5

    .line 333
    new-instance v0, Lcom/android/systemui/k4/K4Events$$ExternalSyntheticLambda8;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/android/systemui/k4/K4Events$$ExternalSyntheticLambda8;-><init>(Lcom/android/systemui/k4/K4Events;Lcom/android/systemui/k4/K4Events$Lines;J)V

    invoke-static {v0}, Lcom/android/systemui/k4/K4Events;->background(Ljava/lang/Runnable;)V

    .line 339
    return-void
.end method

.method private static schedule(Ljava/lang/Runnable;J)V
    .registers 5

    .line 361
    sget-object v0, Lcom/android/systemui/k4/K4Events;->io:Ljava/util/concurrent/ScheduledExecutorService;

    if-nez v0, :cond_5

    return-void

    .line 362
    :cond_5
    :try_start_5
    sget-object v0, Lcom/android/systemui/k4/K4Events;->io:Ljava/util/concurrent/ScheduledExecutorService;

    sget-object v1, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-interface {v0, p0, p1, p2, v1}, Ljava/util/concurrent/ScheduledExecutorService;->schedule(Ljava/lang/Runnable;JLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;
    :try_end_c
    .catch Ljava/lang/RuntimeException; {:try_start_5 .. :try_end_c} :catch_d
    .catch Ljava/lang/LinkageError; {:try_start_5 .. :try_end_c} :catch_d

    goto :goto_e

    .line 363
    :catch_d
    move-exception p0

    :goto_e
    nop

    .line 364
    return-void
.end method


# virtual methods
.method public event(Ljava/lang/String;Ljava/lang/String;)V
    .registers 10

    .line 222
    sget-object v0, Lcom/android/systemui/k4/K4Events;->current:Lcom/android/systemui/k4/K4Events;

    if-ne v0, p0, :cond_23f

    if-eqz p1, :cond_23f

    if-nez p2, :cond_a

    goto/16 :goto_23f

    .line 225
    :cond_a
    nop

    .line 226
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/4 v1, 0x4

    const/4 v2, 0x0

    const/4 v3, 0x1

    sparse-switch v0, :sswitch_data_240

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
    packed-switch v0, :pswitch_data_256

    .line 232
    goto :goto_7b

    .line 231
    :pswitch_4d
    const-string v0, "dropped|unknown"

    invoke-virtual {p2, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_7a

    return-void

    .line 230
    :pswitch_56
    const-string v0, "earpiece|speaker|wired|bluetooth|usb|other|none|unknown"

    invoke-virtual {p2, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_7a

    return-void

    .line 229
    :pswitch_5f
    const-string v0, "on|off|unknown"

    invoke-virtual {p2, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_7a

    return-void

    .line 228
    :pswitch_68
    const-string v0, "normal|ringtone|call|communication|other|unknown"

    invoke-virtual {p2, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_7a

    return-void

    .line 227
    :pswitch_71
    const-string v0, "idle|ringing|offhook|unknown"

    invoke-virtual {p2, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_7a

    return-void

    .line 234
    :cond_7a
    move v2, v3

    :goto_7b
    if-eqz v2, :cond_b7

    .line 235
    sget-object v0, Lcom/android/systemui/k4/K4Events;->RECORDS:Ljava/lang/Object;

    monitor-enter v0

    .line 236
    :try_start_80
    sget-object v1, Lcom/android/systemui/k4/K4Events;->current:Lcom/android/systemui/k4/K4Events;

    if-ne v1, p0, :cond_b2

    .line 237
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

    .line 238
    :cond_b2
    monitor-exit v0

    .line 239
    return-void

    .line 238
    :catchall_b4
    move-exception p1

    monitor-exit v0
    :try_end_b6
    .catchall {:try_start_80 .. :try_end_b6} :catchall_b4

    throw p1

    .line 241
    :cond_b7
    const-string v0, "off_"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    .line 242
    const-string v2, "owner_foreground"

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_134

    const-string v2, "call_window"

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_ce

    goto :goto_134

    .line 244
    :cond_ce
    const-string v2, "camera_other"

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_12b

    const-string v2, "camera"

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_df

    goto :goto_12b

    .line 246
    :cond_df
    const-string v2, "user_switch"

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_f0

    .line 247
    const-string v0, "changed"

    invoke-virtual {p2, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_13d

    return-void

    .line 248
    :cond_f0
    const-string v2, "drain_s|drain_q0|drain_q1|drain_c0|drain_c1"

    invoke-virtual {p1, v2}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_105

    .line 249
    sget-object v0, Lcom/android/systemui/k4/K4Events$Allowed;->COUNT:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p2}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/regex/Matcher;->matches()Z

    move-result v0

    if-nez v0, :cond_13d

    return-void

    .line 250
    :cond_105
    sget-object v2, Lcom/android/systemui/k4/K4Events$Allowed;->KEY:Ljava/util/regex/Pattern;

    if-eqz v0, :cond_10e

    invoke-virtual {p1, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_10f

    :cond_10e
    move-object v1, p1

    :goto_10f
    invoke-virtual {v2, v1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/regex/Matcher;->matches()Z

    move-result v1

    if-eqz v1, :cond_12a

    .line 251
    if-eqz v0, :cond_11e

    sget-object v0, Lcom/android/systemui/k4/K4Events$Allowed;->COUNT:Ljava/util/regex/Pattern;

    goto :goto_120

    :cond_11e
    sget-object v0, Lcom/android/systemui/k4/K4Events$Allowed;->VALUE:Ljava/util/regex/Pattern;

    :goto_120
    invoke-virtual {v0, p2}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/regex/Matcher;->matches()Z

    move-result v0

    if-nez v0, :cond_13d

    :cond_12a
    return-void

    .line 245
    :cond_12b
    :goto_12b
    const-string v0, "active|observed_end|unknown"

    invoke-virtual {p2, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_13d

    return-void

    .line 243
    :cond_134
    :goto_134
    const-string v0, "on|off|unknown"

    invoke-virtual {p2, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_13d

    return-void

    .line 254
    :cond_13d
    const-string v0, "standby"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_153

    iget-object v0, p0, Lcom/android/systemui/k4/K4Events;->network:Lcom/android/systemui/k4/K4Network;

    if-eqz v0, :cond_151

    iget-object v0, p0, Lcom/android/systemui/k4/K4Events;->network:Lcom/android/systemui/k4/K4Network;

    invoke-virtual {v0}, Lcom/android/systemui/k4/K4Network;->drainWake()Z

    move-result v0

    if-nez v0, :cond_153

    :cond_151
    const-string p2, "unknown"

    .line 255
    :cond_153
    const-string v0, "screen"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    .line 256
    if-eqz v0, :cond_172

    iget-object v1, p0, Lcom/android/systemui/k4/K4Events;->moments:Lcom/android/systemui/k4/K4Moments;

    if-eqz v1, :cond_172

    .line 257
    const-string v1, "on"

    invoke-virtual {v1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_16d

    iget-object v1, p0, Lcom/android/systemui/k4/K4Events;->moments:Lcom/android/systemui/k4/K4Moments;

    invoke-virtual {v1}, Lcom/android/systemui/k4/K4Moments;->woke()V

    goto :goto_172

    :cond_16d
    iget-object v1, p0, Lcom/android/systemui/k4/K4Events;->moments:Lcom/android/systemui/k4/K4Moments;

    invoke-virtual {v1}, Lcom/android/systemui/k4/K4Moments;->dark()V

    .line 259
    :cond_172
    :goto_172
    nop

    .line 260
    iget-object v1, p0, Lcom/android/systemui/k4/K4Events;->rules:Lcom/android/systemui/k4/K4Rules;

    if-eqz v1, :cond_191

    if-eqz v0, :cond_191

    const-string v1, "on"

    invoke-virtual {v1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_191

    iget-boolean v1, p0, Lcom/android/systemui/k4/K4Events;->attempted:Z

    if-nez v1, :cond_191

    .line 261
    iput-boolean v3, p0, Lcom/android/systemui/k4/K4Events;->attempted:Z

    .line 262
    new-instance v1, Lcom/android/systemui/k4/K4Baseline;

    sget-object v2, Lcom/android/systemui/k4/K4Events;->context:Landroid/content/Context;

    sget-object v3, Lcom/android/systemui/k4/K4Events;->consent:Landroid/content/SharedPreferences;

    invoke-direct {v1, v2, v3}, Lcom/android/systemui/k4/K4Baseline;-><init>(Landroid/content/Context;Landroid/content/SharedPreferences;)V

    goto :goto_192

    .line 264
    :cond_191
    const/4 v1, 0x0

    :goto_192
    sget-object v2, Lcom/android/systemui/k4/K4Events;->RECORDS:Ljava/lang/Object;

    monitor-enter v2

    .line 265
    :try_start_195
    sget-object v3, Lcom/android/systemui/k4/K4Events;->current:Lcom/android/systemui/k4/K4Events;

    if-eq v3, p0, :cond_19b

    monitor-exit v2

    return-void

    .line 266
    :cond_19b
    if-eqz v0, :cond_1b2

    .line 267
    iget-object v3, p0, Lcom/android/systemui/k4/K4Events;->lastScreen:Ljava/lang/String;

    invoke-virtual {p2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1a7

    monitor-exit v2

    return-void

    .line 268
    :cond_1a7
    iput-object p2, p0, Lcom/android/systemui/k4/K4Events;->lastScreen:Ljava/lang/String;

    .line 269
    const-string v3, "on"

    invoke-virtual {v3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    sput-boolean v3, Lcom/android/systemui/k4/K4Events;->interactive:Z

    goto :goto_1b8

    .line 271
    :cond_1b2
    sget-boolean v3, Lcom/android/systemui/k4/K4Events;->interactive:Z

    if-nez v3, :cond_1b8

    monitor-exit v2

    return-void

    .line 272
    :cond_1b8
    :goto_1b8
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    .line 275
    const-string v5, "status_icons"

    invoke-virtual {v5, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    .line 276
    if-eqz v5, :cond_1cc

    iget-object v5, p0, Lcom/android/systemui/k4/K4Events;->lastIcons:Ljava/lang/String;

    invoke-virtual {p2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    iput-object p2, p0, Lcom/android/systemui/k4/K4Events;->lastIcons:Ljava/lang/String;

    .line 277
    :cond_1cc
    if-nez v5, :cond_1f8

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

    .line 278
    :cond_1f8
    iget-object v5, p0, Lcom/android/systemui/k4/K4Events;->rules:Lcom/android/systemui/k4/K4Rules;

    if-eqz v5, :cond_219

    .line 279
    invoke-direct {p0, v3, v4, p1, p2}, Lcom/android/systemui/k4/K4Events;->evaluate(JLjava/lang/String;Ljava/lang/String;)V

    .line 280
    if-eqz v1, :cond_20c

    .line 281
    new-instance p1, Lcom/android/systemui/k4/K4Events$$ExternalSyntheticLambda4;

    invoke-direct {p1, p0, v3, v4}, Lcom/android/systemui/k4/K4Events$$ExternalSyntheticLambda4;-><init>(Lcom/android/systemui/k4/K4Events;J)V

    invoke-virtual {v1, p1}, Lcom/android/systemui/k4/K4Baseline;->restore(Lcom/android/systemui/k4/K4Network$Sink;)V

    .line 285
    iput-object v1, p0, Lcom/android/systemui/k4/K4Events;->baseline:Lcom/android/systemui/k4/K4Baseline;

    goto :goto_219

    .line 286
    :cond_20c
    iget-object v1, p0, Lcom/android/systemui/k4/K4Events;->baseline:Lcom/android/systemui/k4/K4Baseline;

    if-eqz v1, :cond_219

    sget-boolean v1, Lcom/android/systemui/k4/K4Events;->interactive:Z

    if-eqz v1, :cond_219

    iget-object v1, p0, Lcom/android/systemui/k4/K4Events;->baseline:Lcom/android/systemui/k4/K4Baseline;

    invoke-virtual {v1, p1, p2}, Lcom/android/systemui/k4/K4Baseline;->observe(Ljava/lang/String;Ljava/lang/String;)V

    .line 288
    :cond_219
    :goto_219
    monitor-exit v2
    :try_end_21a
    .catchall {:try_start_195 .. :try_end_21a} :catchall_23c

    .line 289
    if-eqz v0, :cond_221

    sget-boolean p1, Lcom/android/systemui/k4/K4Events;->interactive:Z

    invoke-static {p1}, Lcom/android/systemui/k4/K4Trace;->screen(Z)V

    .line 290
    :cond_221
    if-eqz v0, :cond_232

    sget-object p1, Lcom/android/systemui/k4/K4Events;->context:Landroid/content/Context;

    const-string v1, "on"

    invoke-virtual {v1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    invoke-static {p1, p2, v1, v2}, Lcom/android/systemui/k4/K4RadioCall;->wake(Landroid/content/Context;ZJ)V

    .line 291
    :cond_232
    if-eqz v0, :cond_23b

    sget-boolean p1, Lcom/android/systemui/k4/K4Events;->interactive:Z

    if-nez p1, :cond_23b

    invoke-static {}, Lcom/android/systemui/k4/K4Events;->flushNow()V

    .line 292
    :cond_23b
    return-void

    .line 288
    :catchall_23c
    move-exception p1

    :try_start_23d
    monitor-exit v2
    :try_end_23e
    .catchall {:try_start_23d .. :try_end_23e} :catchall_23c

    throw p1

    .line 222
    :cond_23f
    :goto_23f
    return-void

    :sswitch_data_240
    .sparse-switch
        -0x6453c6ef -> :sswitch_3e
        0xb3c7eed -> :sswitch_34
        0x2b914b56 -> :sswitch_2a
        0x5c564c6c -> :sswitch_20
        0x72ec285a -> :sswitch_16
    .end sparse-switch

    :pswitch_data_256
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

    .line 282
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

    .line 283
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/systemui/k4/K4Events;->evaluate(JLjava/lang/String;Ljava/lang/String;)V

    .line 284
    return-void
.end method

.method synthetic lambda$restore$0$com-android-systemui-k4-K4Events(Lcom/android/systemui/k4/K4Events$Lines;J)V
    .registers 4

    .line 334
    sput-object p1, Lcom/android/systemui/k4/K4Events;->unrestored:Lcom/android/systemui/k4/K4Events$Lines;

    .line 335
    sput-wide p2, Lcom/android/systemui/k4/K4Events;->resumedAt:J

    .line 336
    invoke-static {}, Lcom/android/systemui/k4/K4Events;->openDisk()V

    .line 337
    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/android/systemui/k4/K4Events;->historyReady:Z

    .line 338
    return-void
.end method

.method public moment(Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    .line 210
    sget-object v0, Lcom/android/systemui/k4/K4Events;->current:Lcom/android/systemui/k4/K4Events;

    if-eq v0, p0, :cond_5

    return-void

    .line 211
    :cond_5
    iget-object v0, p0, Lcom/android/systemui/k4/K4Events;->moments:Lcom/android/systemui/k4/K4Moments;

    if-nez v0, :cond_16

    sget-object v0, Lcom/android/systemui/k4/K4Events;->context:Landroid/content/Context;

    new-instance v1, Lcom/android/systemui/k4/K4Events$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/android/systemui/k4/K4Events$$ExternalSyntheticLambda0;-><init>(Lcom/android/systemui/k4/K4Events;)V

    invoke-static {v0, v1}, Lcom/android/systemui/k4/K4RadioCall;->create(Landroid/content/Context;Ljava/util/function/BiConsumer;)Lcom/android/systemui/k4/K4Moments;

    move-result-object v0

    iput-object v0, p0, Lcom/android/systemui/k4/K4Events;->moments:Lcom/android/systemui/k4/K4Moments;

    .line 212
    :cond_16
    iget-object v0, p0, Lcom/android/systemui/k4/K4Events;->moments:Lcom/android/systemui/k4/K4Moments;

    invoke-virtual {v0, p1, p2}, Lcom/android/systemui/k4/K4Moments;->change(Ljava/lang/String;Ljava/lang/String;)V

    .line 213
    return-void
.end method

.method public run()V
    .registers 6

    .line 383
    sget-object v0, Lcom/android/systemui/k4/K4Events;->RECORDS:Ljava/lang/Object;

    monitor-enter v0

    .line 384
    :try_start_3
    sget-object v1, Lcom/android/systemui/k4/K4Events;->current:Lcom/android/systemui/k4/K4Events;

    if-ne v1, p0, :cond_24

    sget-boolean v1, Lcom/android/systemui/k4/K4Events;->interactive:Z

    if-eqz v1, :cond_24

    iget-object v1, p0, Lcom/android/systemui/k4/K4Events;->rules:Lcom/android/systemui/k4/K4Rules;

    if-nez v1, :cond_10

    goto :goto_24

    .line 385
    :cond_10
    const-wide v1, 0x7fffffffffffffffL

    iput-wide v1, p0, Lcom/android/systemui/k4/K4Events;->scheduled:J

    .line 386
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    const-string v3, "tick"

    const-string v4, "ok"

    invoke-direct {p0, v1, v2, v3, v4}, Lcom/android/systemui/k4/K4Events;->evaluate(JLjava/lang/String;Ljava/lang/String;)V

    .line 387
    monitor-exit v0

    .line 388
    return-void

    .line 384
    :cond_24
    :goto_24
    monitor-exit v0

    return-void

    .line 387
    :catchall_26
    move-exception v1

    monitor-exit v0
    :try_end_28
    .catchall {:try_start_3 .. :try_end_28} :catchall_26

    throw v1
.end method
