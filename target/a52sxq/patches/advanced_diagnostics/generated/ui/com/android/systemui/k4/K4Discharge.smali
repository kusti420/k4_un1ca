.class final Lcom/android/systemui/k4/K4Discharge;
.super Ljava/lang/Object;
.source "K4Discharge.java"


# static fields
.field static final HIGH_MA:J = 0x3e8L

.field static final MAX_MS:J = 0x1499700L

.field static final MIN_MS:J = 0x927c0L

.field private static final UNKNOWN:Ljava/lang/String; = "unknown"


# instance fields
.field private final context:Landroid/content/Context;

.field private from:J

.field private heatFrom:I

.field private heatTo:I

.field private plugged:I

.field private seconds:J

.field private final sink:Lcom/android/systemui/k4/K4Network$Sink;

.field private start:J

.field private startCharge:I

.field private startTemperature:I

.field private temperature:I

.field private to:J

.field private verdict:Ljava/lang/String;

.field private waiting:Z


# direct methods
.method constructor <init>(Landroid/content/Context;Lcom/android/systemui/k4/K4Network$Sink;)V
    .registers 5

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 18
    const/4 v0, -0x1

    iput v0, p0, Lcom/android/systemui/k4/K4Discharge;->plugged:I

    iput v0, p0, Lcom/android/systemui/k4/K4Discharge;->temperature:I

    .line 20
    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lcom/android/systemui/k4/K4Discharge;->start:J

    .line 27
    iput-object p1, p0, Lcom/android/systemui/k4/K4Discharge;->context:Landroid/content/Context;

    .line 28
    iput-object p2, p0, Lcom/android/systemui/k4/K4Discharge;->sink:Lcom/android/systemui/k4/K4Network$Sink;

    .line 29
    return-void
.end method

.method private begin()V
    .registers 4

    .line 81
    iget v0, p0, Lcom/android/systemui/k4/K4Discharge;->temperature:I

    if-gez v0, :cond_5

    return-void

    .line 82
    :cond_5
    invoke-direct {p0}, Lcom/android/systemui/k4/K4Discharge;->charge()I

    move-result v0

    .line 83
    if-gez v0, :cond_c

    return-void

    .line 84
    :cond_c
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/android/systemui/k4/K4Discharge;->waiting:Z

    .line 85
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    iput-wide v1, p0, Lcom/android/systemui/k4/K4Discharge;->start:J

    .line 86
    iput v0, p0, Lcom/android/systemui/k4/K4Discharge;->startCharge:I

    .line 87
    iget v0, p0, Lcom/android/systemui/k4/K4Discharge;->temperature:I

    iput v0, p0, Lcom/android/systemui/k4/K4Discharge;->startTemperature:I

    .line 88
    return-void
.end method

.method private charge()I
    .registers 4

    .line 93
    const/4 v0, -0x1

    :try_start_1
    iget-object v1, p0, Lcom/android/systemui/k4/K4Discharge;->context:Landroid/content/Context;

    const-class v2, Landroid/os/BatteryManager;

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/BatteryManager;

    .line 94
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/os/BatteryManager;->getIntProperty(I)I

    move-result v1
    :try_end_10
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_10} :catch_1c

    .line 95
    const v2, 0x186a0

    if-lt v1, v2, :cond_1b

    const v2, 0x1c9c380

    if-gt v1, v2, :cond_1b

    move v0, v1

    :cond_1b
    return v0

    .line 96
    :catch_1c
    move-exception v1

    .line 97
    return v0
.end method


# virtual methods
.method battery(II)V
    .registers 5

    .line 33
    iput p1, p0, Lcom/android/systemui/k4/K4Discharge;->plugged:I

    .line 34
    iput p2, p0, Lcom/android/systemui/k4/K4Discharge;->temperature:I

    .line 35
    if-eqz p1, :cond_1a

    .line 36
    iget-wide p1, p0, Lcom/android/systemui/k4/K4Discharge;->start:J

    const-wide/16 v0, 0x0

    cmp-long p1, p1, v0

    if-ltz p1, :cond_12

    const-string p1, "unknown"

    iput-object p1, p0, Lcom/android/systemui/k4/K4Discharge;->verdict:Ljava/lang/String;

    .line 37
    :cond_12
    const-wide/16 p1, -0x1

    iput-wide p1, p0, Lcom/android/systemui/k4/K4Discharge;->start:J

    .line 38
    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/android/systemui/k4/K4Discharge;->waiting:Z

    goto :goto_21

    .line 39
    :cond_1a
    iget-boolean p1, p0, Lcom/android/systemui/k4/K4Discharge;->waiting:Z

    if-eqz p1, :cond_21

    invoke-direct {p0}, Lcom/android/systemui/k4/K4Discharge;->begin()V

    .line 40
    :cond_21
    :goto_21
    return-void
.end method

.method sleep()V
    .registers 8

    .line 63
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/systemui/k4/K4Discharge;->waiting:Z

    .line 64
    iget-wide v0, p0, Lcom/android/systemui/k4/K4Discharge;->start:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-gez v0, :cond_c

    return-void

    .line 65
    :cond_c
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/android/systemui/k4/K4Discharge;->start:J

    sub-long/2addr v0, v2

    .line 66
    const-wide/16 v2, -0x1

    iput-wide v2, p0, Lcom/android/systemui/k4/K4Discharge;->start:J

    .line 67
    const-wide/32 v2, 0x927c0

    cmp-long v2, v0, v2

    if-gez v2, :cond_1f

    return-void

    .line 68
    :cond_1f
    invoke-direct {p0}, Lcom/android/systemui/k4/K4Discharge;->charge()I

    move-result v2

    .line 69
    const-string v3, "unknown"

    iput-object v3, p0, Lcom/android/systemui/k4/K4Discharge;->verdict:Ljava/lang/String;

    .line 70
    const-wide/32 v3, 0x1499700

    cmp-long v3, v0, v3

    if-gtz v3, :cond_6a

    iget v3, p0, Lcom/android/systemui/k4/K4Discharge;->plugged:I

    if-nez v3, :cond_6a

    iget v3, p0, Lcom/android/systemui/k4/K4Discharge;->temperature:I

    if-ltz v3, :cond_6a

    if-ltz v2, :cond_6a

    iget v3, p0, Lcom/android/systemui/k4/K4Discharge;->startCharge:I

    if-le v2, v3, :cond_3d

    goto :goto_6a

    .line 72
    :cond_3d
    iget v3, p0, Lcom/android/systemui/k4/K4Discharge;->startCharge:I

    sub-int/2addr v3, v2

    int-to-long v3, v3

    const-wide/16 v5, 0xe10

    mul-long/2addr v3, v5

    div-long/2addr v3, v0

    const-wide/16 v5, 0x3e8

    cmp-long v3, v3, v5

    if-ltz v3, :cond_4e

    const-string v3, "bad"

    goto :goto_50

    :cond_4e
    const-string v3, "ok"

    :goto_50
    iput-object v3, p0, Lcom/android/systemui/k4/K4Discharge;->verdict:Ljava/lang/String;

    .line 73
    div-long/2addr v0, v5

    iput-wide v0, p0, Lcom/android/systemui/k4/K4Discharge;->seconds:J

    .line 74
    iget v0, p0, Lcom/android/systemui/k4/K4Discharge;->startCharge:I

    div-int/lit16 v0, v0, 0x3e8

    int-to-long v0, v0

    iput-wide v0, p0, Lcom/android/systemui/k4/K4Discharge;->from:J

    .line 75
    div-int/lit16 v2, v2, 0x3e8

    int-to-long v0, v2

    iput-wide v0, p0, Lcom/android/systemui/k4/K4Discharge;->to:J

    .line 76
    iget v0, p0, Lcom/android/systemui/k4/K4Discharge;->startTemperature:I

    iput v0, p0, Lcom/android/systemui/k4/K4Discharge;->heatFrom:I

    .line 77
    iget v0, p0, Lcom/android/systemui/k4/K4Discharge;->temperature:I

    iput v0, p0, Lcom/android/systemui/k4/K4Discharge;->heatTo:I

    .line 78
    return-void

    .line 70
    :cond_6a
    :goto_6a
    return-void
.end method

.method wake()V
    .registers 5

    .line 44
    iget-object v0, p0, Lcom/android/systemui/k4/K4Discharge;->verdict:Ljava/lang/String;

    if-eqz v0, :cond_6a

    .line 45
    const-string v0, "bad"

    iget-object v1, p0, Lcom/android/systemui/k4/K4Discharge;->verdict:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v1, "drain"

    const-string v2, "unknown"

    if-eqz v0, :cond_17

    iget-object v0, p0, Lcom/android/systemui/k4/K4Discharge;->sink:Lcom/android/systemui/k4/K4Network$Sink;

    invoke-interface {v0, v1, v2}, Lcom/android/systemui/k4/K4Network$Sink;->event(Ljava/lang/String;Ljava/lang/String;)V

    .line 46
    :cond_17
    iget-object v0, p0, Lcom/android/systemui/k4/K4Discharge;->verdict:Ljava/lang/String;

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_60

    .line 47
    iget-object v0, p0, Lcom/android/systemui/k4/K4Discharge;->sink:Lcom/android/systemui/k4/K4Network$Sink;

    iget-wide v2, p0, Lcom/android/systemui/k4/K4Discharge;->seconds:J

    invoke-static {v2, v3}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v2

    const-string v3, "drain_s"

    invoke-interface {v0, v3, v2}, Lcom/android/systemui/k4/K4Network$Sink;->event(Ljava/lang/String;Ljava/lang/String;)V

    .line 48
    iget-object v0, p0, Lcom/android/systemui/k4/K4Discharge;->sink:Lcom/android/systemui/k4/K4Network$Sink;

    iget-wide v2, p0, Lcom/android/systemui/k4/K4Discharge;->from:J

    invoke-static {v2, v3}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v2

    const-string v3, "drain_q0"

    invoke-interface {v0, v3, v2}, Lcom/android/systemui/k4/K4Network$Sink;->event(Ljava/lang/String;Ljava/lang/String;)V

    .line 49
    iget-object v0, p0, Lcom/android/systemui/k4/K4Discharge;->sink:Lcom/android/systemui/k4/K4Network$Sink;

    iget-wide v2, p0, Lcom/android/systemui/k4/K4Discharge;->to:J

    invoke-static {v2, v3}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v2

    const-string v3, "drain_q1"

    invoke-interface {v0, v3, v2}, Lcom/android/systemui/k4/K4Network$Sink;->event(Ljava/lang/String;Ljava/lang/String;)V

    .line 50
    iget-object v0, p0, Lcom/android/systemui/k4/K4Discharge;->sink:Lcom/android/systemui/k4/K4Network$Sink;

    iget v2, p0, Lcom/android/systemui/k4/K4Discharge;->heatFrom:I

    invoke-static {v2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    const-string v3, "drain_c0"

    invoke-interface {v0, v3, v2}, Lcom/android/systemui/k4/K4Network$Sink;->event(Ljava/lang/String;Ljava/lang/String;)V

    .line 51
    iget-object v0, p0, Lcom/android/systemui/k4/K4Discharge;->sink:Lcom/android/systemui/k4/K4Network$Sink;

    iget v2, p0, Lcom/android/systemui/k4/K4Discharge;->heatTo:I

    invoke-static {v2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    const-string v3, "drain_c1"

    invoke-interface {v0, v3, v2}, Lcom/android/systemui/k4/K4Network$Sink;->event(Ljava/lang/String;Ljava/lang/String;)V

    .line 53
    :cond_60
    iget-object v0, p0, Lcom/android/systemui/k4/K4Discharge;->sink:Lcom/android/systemui/k4/K4Network$Sink;

    iget-object v2, p0, Lcom/android/systemui/k4/K4Discharge;->verdict:Ljava/lang/String;

    invoke-interface {v0, v1, v2}, Lcom/android/systemui/k4/K4Network$Sink;->event(Ljava/lang/String;Ljava/lang/String;)V

    .line 54
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/systemui/k4/K4Discharge;->verdict:Ljava/lang/String;

    .line 56
    :cond_6a
    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lcom/android/systemui/k4/K4Discharge;->start:J

    .line 57
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/android/systemui/k4/K4Discharge;->waiting:Z

    .line 58
    iget v0, p0, Lcom/android/systemui/k4/K4Discharge;->plugged:I

    if-nez v0, :cond_78

    invoke-direct {p0}, Lcom/android/systemui/k4/K4Discharge;->begin()V

    .line 59
    :cond_78
    return-void
.end method
