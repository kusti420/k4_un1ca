.class final Lcom/android/systemui/k4/K4Flow;
.super Ljava/lang/Object;
.source "K4Flow.java"


# static fields
.field static final AT:[I

.field static final STALL_MS:J = 0xea60L

.field static final STALL_PACKETS:J = 0x5L

.field static final WEAK_DBM:I = -0x4b


# instance fields
.field private at:J

.field private awake:Z

.field private final context:Landroid/content/Context;

.field private final handler:Landroid/os/Handler;

.field private iface:Ljava/lang/String;

.field private last:Ljava/lang/String;

.field private mobile:Z

.field private running:Z

.field private rx:J

.field private final sink:Lcom/android/systemui/k4/K4Network$Sink;

.field private stalled:Z

.field private step:I

.field private final tick:Ljava/lang/Runnable;

.field private tx:J

.field private unanswered:J

.field private waited:J

.field private wifi:Z


# direct methods
.method static constructor <clinit>()V
    .registers 5

    .line 22
    const/16 v0, 0xb4

    const/16 v1, 0x12c

    const/16 v2, 0x14

    const/16 v3, 0x3c

    const/16 v4, 0x78

    filled-new-array {v2, v3, v4, v0, v1}, [I

    move-result-object v0

    sput-object v0, Lcom/android/systemui/k4/K4Flow;->AT:[I

    return-void
.end method

.method constructor <init>(Landroid/content/Context;Lcom/android/systemui/k4/K4Network$Sink;)V
    .registers 5

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 27
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/android/systemui/k4/K4Flow;->handler:Landroid/os/Handler;

    .line 28
    new-instance v0, Lcom/android/systemui/k4/K4Flow$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/android/systemui/k4/K4Flow$$ExternalSyntheticLambda0;-><init>(Lcom/android/systemui/k4/K4Flow;)V

    iput-object v0, p0, Lcom/android/systemui/k4/K4Flow;->tick:Ljava/lang/Runnable;

    .line 36
    iput-object p1, p0, Lcom/android/systemui/k4/K4Flow;->context:Landroid/content/Context;

    .line 37
    iput-object p2, p0, Lcom/android/systemui/k4/K4Flow;->sink:Lcom/android/systemui/k4/K4Network$Sink;

    .line 38
    return-void
.end method

.method private next()V
    .registers 8

    .line 82
    iget-boolean v0, p0, Lcom/android/systemui/k4/K4Flow;->running:Z

    if-eqz v0, :cond_33

    iget v0, p0, Lcom/android/systemui/k4/K4Flow;->step:I

    sget-object v1, Lcom/android/systemui/k4/K4Flow;->AT:[I

    array-length v1, v1

    if-lt v0, v1, :cond_c

    goto :goto_33

    .line 83
    :cond_c
    sget-object v0, Lcom/android/systemui/k4/K4Flow;->AT:[I

    iget v1, p0, Lcom/android/systemui/k4/K4Flow;->step:I

    aget v0, v0, v1

    iget v1, p0, Lcom/android/systemui/k4/K4Flow;->step:I

    if-nez v1, :cond_18

    const/4 v1, 0x0

    goto :goto_20

    :cond_18
    sget-object v1, Lcom/android/systemui/k4/K4Flow;->AT:[I

    iget v2, p0, Lcom/android/systemui/k4/K4Flow;->step:I

    add-int/lit8 v2, v2, -0x1

    aget v1, v1, v2

    :goto_20
    sub-int/2addr v0, v1

    .line 84
    iget v1, p0, Lcom/android/systemui/k4/K4Flow;->step:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/android/systemui/k4/K4Flow;->step:I

    .line 85
    iget-object v1, p0, Lcom/android/systemui/k4/K4Flow;->handler:Landroid/os/Handler;

    iget-object v2, p0, Lcom/android/systemui/k4/K4Flow;->tick:Ljava/lang/Runnable;

    int-to-long v3, v0

    const-wide/16 v5, 0x3e8

    mul-long/2addr v3, v5

    invoke-virtual {v1, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 86
    return-void

    .line 82
    :cond_33
    :goto_33
    return-void
.end method

.method private report(Ljava/lang/String;)V
    .registers 4

    .line 136
    iget-object v0, p0, Lcom/android/systemui/k4/K4Flow;->last:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_11

    iget-object v0, p0, Lcom/android/systemui/k4/K4Flow;->sink:Lcom/android/systemui/k4/K4Network$Sink;

    iput-object p1, p0, Lcom/android/systemui/k4/K4Flow;->last:Ljava/lang/String;

    const-string v1, "wifi_rx"

    invoke-interface {v0, v1, p1}, Lcom/android/systemui/k4/K4Network$Sink;->event(Ljava/lang/String;Ljava/lang/String;)V

    .line 137
    :cond_11
    return-void
.end method

.method private sample()V
    .registers 19

    .line 90
    move-object/from16 v1, p0

    :try_start_2
    iget-object v0, v1, Lcom/android/systemui/k4/K4Flow;->context:Landroid/content/Context;

    const-class v2, Landroid/net/ConnectivityManager;

    invoke-virtual {v0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/ConnectivityManager;

    .line 91
    invoke-virtual {v0}, Landroid/net/ConnectivityManager;->getActiveNetwork()Landroid/net/Network;

    move-result-object v2

    .line 92
    if-nez v2, :cond_14

    const/4 v3, 0x0

    goto :goto_18

    :cond_14
    invoke-virtual {v0, v2}, Landroid/net/ConnectivityManager;->getNetworkCapabilities(Landroid/net/Network;)Landroid/net/NetworkCapabilities;

    move-result-object v3

    .line 93
    :goto_18
    if-nez v2, :cond_1c

    const/4 v0, 0x0

    goto :goto_20

    :cond_1c
    invoke-virtual {v0, v2}, Landroid/net/ConnectivityManager;->getLinkProperties(Landroid/net/Network;)Landroid/net/LinkProperties;

    move-result-object v0

    .line 94
    :goto_20
    if-eqz v3, :cond_b1

    if-eqz v0, :cond_b1

    invoke-virtual {v0}, Landroid/net/LinkProperties;->getInterfaceName()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_b1

    .line 95
    iget-boolean v2, v1, Lcom/android/systemui/k4/K4Flow;->mobile:Z

    if-eqz v2, :cond_30

    const/4 v2, 0x0

    goto :goto_31

    .line 96
    :cond_30
    const/4 v2, 0x1

    .line 95
    :goto_31
    invoke-virtual {v3, v2}, Landroid/net/NetworkCapabilities;->hasTransport(I)Z

    move-result v2

    if-nez v2, :cond_39

    goto/16 :goto_b1

    .line 100
    :cond_39
    invoke-virtual {v0}, Landroid/net/LinkProperties;->getInterfaceName()Ljava/lang/String;

    move-result-object v0

    .line 101
    invoke-static {v0}, Landroid/net/TrafficStats;->getRxPackets(Ljava/lang/String;)J

    move-result-wide v4

    invoke-static {v0}, Landroid/net/TrafficStats;->getTxPackets(Ljava/lang/String;)J

    move-result-wide v6

    .line 102
    iget-object v2, v1, Lcom/android/systemui/k4/K4Flow;->iface:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    .line 103
    iget-wide v10, v1, Lcom/android/systemui/k4/K4Flow;->rx:J

    sub-long v10, v4, v10

    iget-wide v12, v1, Lcom/android/systemui/k4/K4Flow;->tx:J

    sub-long v12, v6, v12

    .line 104
    iput-object v0, v1, Lcom/android/systemui/k4/K4Flow;->iface:Ljava/lang/String;

    .line 105
    iput-wide v4, v1, Lcom/android/systemui/k4/K4Flow;->rx:J

    .line 106
    iput-wide v6, v1, Lcom/android/systemui/k4/K4Flow;->tx:J

    .line 107
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v14

    move-wide/from16 v16, v10

    iget-wide v9, v1, Lcom/android/systemui/k4/K4Flow;->at:J

    sub-long v8, v14, v9

    .line 108
    iput-wide v14, v1, Lcom/android/systemui/k4/K4Flow;->at:J

    .line 109
    if-eqz v2, :cond_b0

    const-wide/16 v10, 0x0

    cmp-long v0, v4, v10

    if-ltz v0, :cond_b0

    cmp-long v0, v6, v10

    if-gez v0, :cond_72

    goto :goto_b0

    .line 110
    :cond_72
    iget-boolean v0, v1, Lcom/android/systemui/k4/K4Flow;->mobile:Z

    if-nez v0, :cond_82

    move-wide v6, v8

    invoke-virtual {v3}, Landroid/net/NetworkCapabilities;->getSignalStrength()I

    move-result v8

    move-wide v4, v12

    move-wide/from16 v2, v16

    invoke-direct/range {v1 .. v8}, Lcom/android/systemui/k4/K4Flow;->stall(JJJI)V

    return-void

    .line 112
    :cond_82
    move-wide v4, v12

    cmp-long v0, v16, v10

    if-lez v0, :cond_95

    .line 113
    const/16 v0, 0x10

    invoke-virtual {v3, v0}, Landroid/net/NetworkCapabilities;->hasCapability(I)Z

    move-result v0

    if-eqz v0, :cond_92

    const-string v0, "ok"

    goto :goto_9e

    :cond_92
    const-string v0, "unvalidated"

    goto :goto_9e

    .line 114
    :cond_95
    cmp-long v0, v4, v10

    if-lez v0, :cond_9c

    const-string v0, "no_rx"

    goto :goto_9e

    :cond_9c
    const-string v0, "idle"

    .line 115
    :goto_9e
    iget-object v2, v1, Lcom/android/systemui/k4/K4Flow;->last:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_af

    iget-object v2, v1, Lcom/android/systemui/k4/K4Flow;->sink:Lcom/android/systemui/k4/K4Network$Sink;

    const-string v3, "data_flow"

    iput-object v0, v1, Lcom/android/systemui/k4/K4Flow;->last:Ljava/lang/String;

    invoke-interface {v2, v3, v0}, Lcom/android/systemui/k4/K4Network$Sink;->event(Ljava/lang/String;Ljava/lang/String;)V

    .line 118
    :cond_af
    goto :goto_bd

    .line 109
    :cond_b0
    :goto_b0
    return-void

    .line 97
    :cond_b1
    :goto_b1
    const/4 v2, 0x0

    iput-object v2, v1, Lcom/android/systemui/k4/K4Flow;->last:Ljava/lang/String;

    iput-object v2, v1, Lcom/android/systemui/k4/K4Flow;->iface:Ljava/lang/String;
    :try_end_b6
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_b6} :catch_b7

    .line 98
    return-void

    .line 116
    :catch_b7
    move-exception v0

    .line 117
    const/4 v2, 0x0

    iput-object v2, v1, Lcom/android/systemui/k4/K4Flow;->last:Ljava/lang/String;

    iput-object v2, v1, Lcom/android/systemui/k4/K4Flow;->iface:Ljava/lang/String;

    .line 119
    :goto_bd
    return-void
.end method

.method private stall(JJJI)V
    .registers 13

    .line 124
    const/16 v0, -0x4b

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-lt p7, v0, :cond_a

    if-gez p7, :cond_a

    move p7, v1

    goto :goto_b

    :cond_a
    move p7, v2

    .line 125
    :goto_b
    const-wide/16 v3, 0x0

    cmp-long p1, p1, v3

    if-gtz p1, :cond_3b

    cmp-long p2, p3, v3

    if-lez p2, :cond_3b

    if-nez p7, :cond_18

    goto :goto_3b

    .line 130
    :cond_18
    iget-wide p1, p0, Lcom/android/systemui/k4/K4Flow;->waited:J

    add-long/2addr p1, p5

    iput-wide p1, p0, Lcom/android/systemui/k4/K4Flow;->waited:J

    .line 131
    iget-wide p1, p0, Lcom/android/systemui/k4/K4Flow;->unanswered:J

    add-long/2addr p1, p3

    iput-wide p1, p0, Lcom/android/systemui/k4/K4Flow;->unanswered:J

    .line 132
    iget-wide p1, p0, Lcom/android/systemui/k4/K4Flow;->waited:J

    const-wide/32 p3, 0xea60

    cmp-long p1, p1, p3

    if-ltz p1, :cond_3a

    iget-wide p1, p0, Lcom/android/systemui/k4/K4Flow;->unanswered:J

    const-wide/16 p3, 0x5

    cmp-long p1, p1, p3

    if-ltz p1, :cond_3a

    iput-boolean v1, p0, Lcom/android/systemui/k4/K4Flow;->stalled:Z

    const-string p1, "bad"

    invoke-direct {p0, p1}, Lcom/android/systemui/k4/K4Flow;->report(Ljava/lang/String;)V

    .line 133
    :cond_3a
    return-void

    .line 126
    :cond_3b
    :goto_3b
    iput-wide v3, p0, Lcom/android/systemui/k4/K4Flow;->unanswered:J

    iput-wide v3, p0, Lcom/android/systemui/k4/K4Flow;->waited:J

    .line 127
    if-lez p1, :cond_48

    iput-boolean v2, p0, Lcom/android/systemui/k4/K4Flow;->stalled:Z

    const-string p1, "ok"

    invoke-direct {p0, p1}, Lcom/android/systemui/k4/K4Flow;->report(Ljava/lang/String;)V

    .line 128
    :cond_48
    return-void
.end method

.method private start()V
    .registers 5

    .line 66
    iget-boolean v0, p0, Lcom/android/systemui/k4/K4Flow;->awake:Z

    if-eqz v0, :cond_1a

    iget-boolean v0, p0, Lcom/android/systemui/k4/K4Flow;->mobile:Z

    if-nez v0, :cond_d

    iget-boolean v0, p0, Lcom/android/systemui/k4/K4Flow;->wifi:Z

    if-nez v0, :cond_d

    goto :goto_1a

    .line 67
    :cond_d
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/android/systemui/k4/K4Flow;->running:Z

    .line 68
    iget-object v0, p0, Lcom/android/systemui/k4/K4Flow;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/android/systemui/k4/K4Flow;->tick:Ljava/lang/Runnable;

    const-wide/16 v2, 0x0

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 69
    return-void

    .line 66
    :cond_1a
    :goto_1a
    return-void
.end method


# virtual methods
.method synthetic lambda$new$0$com-android-systemui-k4-K4Flow()V
    .registers 1

    .line 28
    invoke-direct {p0}, Lcom/android/systemui/k4/K4Flow;->sample()V

    invoke-direct {p0}, Lcom/android/systemui/k4/K4Flow;->next()V

    return-void
.end method

.method mobile(Z)V
    .registers 3

    .line 50
    iget-boolean v0, p0, Lcom/android/systemui/k4/K4Flow;->mobile:Z

    if-ne p1, v0, :cond_5

    return-void

    .line 51
    :cond_5
    iput-boolean p1, p0, Lcom/android/systemui/k4/K4Flow;->mobile:Z

    .line 52
    invoke-virtual {p0}, Lcom/android/systemui/k4/K4Flow;->stop()V

    .line 53
    invoke-direct {p0}, Lcom/android/systemui/k4/K4Flow;->start()V

    .line 54
    return-void
.end method

.method screen(Z)V
    .registers 3

    .line 42
    if-nez p1, :cond_9

    iget-boolean v0, p0, Lcom/android/systemui/k4/K4Flow;->running:Z

    if-eqz v0, :cond_9

    invoke-direct {p0}, Lcom/android/systemui/k4/K4Flow;->sample()V

    .line 43
    :cond_9
    iput-boolean p1, p0, Lcom/android/systemui/k4/K4Flow;->awake:Z

    .line 44
    invoke-virtual {p0}, Lcom/android/systemui/k4/K4Flow;->stop()V

    .line 45
    invoke-direct {p0}, Lcom/android/systemui/k4/K4Flow;->start()V

    .line 46
    return-void
.end method

.method stop()V
    .registers 4

    .line 72
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/systemui/k4/K4Flow;->running:Z

    .line 73
    iput v0, p0, Lcom/android/systemui/k4/K4Flow;->step:I

    .line 74
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/android/systemui/k4/K4Flow;->last:Ljava/lang/String;

    iput-object v1, p0, Lcom/android/systemui/k4/K4Flow;->iface:Ljava/lang/String;

    .line 75
    const-wide/16 v1, 0x0

    iput-wide v1, p0, Lcom/android/systemui/k4/K4Flow;->unanswered:J

    iput-wide v1, p0, Lcom/android/systemui/k4/K4Flow;->waited:J

    .line 77
    iget-boolean v1, p0, Lcom/android/systemui/k4/K4Flow;->stalled:Z

    if-eqz v1, :cond_1f

    iput-boolean v0, p0, Lcom/android/systemui/k4/K4Flow;->stalled:Z

    iget-object v0, p0, Lcom/android/systemui/k4/K4Flow;->sink:Lcom/android/systemui/k4/K4Network$Sink;

    const-string v1, "wifi_rx"

    const-string v2, "unknown"

    invoke-interface {v0, v1, v2}, Lcom/android/systemui/k4/K4Network$Sink;->event(Ljava/lang/String;Ljava/lang/String;)V

    .line 78
    :cond_1f
    iget-object v0, p0, Lcom/android/systemui/k4/K4Flow;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/android/systemui/k4/K4Flow;->tick:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 79
    return-void
.end method

.method wifi(Z)V
    .registers 3

    .line 58
    iget-boolean v0, p0, Lcom/android/systemui/k4/K4Flow;->wifi:Z

    if-ne p1, v0, :cond_5

    return-void

    .line 59
    :cond_5
    iput-boolean p1, p0, Lcom/android/systemui/k4/K4Flow;->wifi:Z

    .line 60
    invoke-virtual {p0}, Lcom/android/systemui/k4/K4Flow;->stop()V

    .line 61
    invoke-direct {p0}, Lcom/android/systemui/k4/K4Flow;->start()V

    .line 62
    return-void
.end method
