.class final Lcom/android/systemui/k4/K4StepMap;
.super Ljava/lang/Object;
.source "K4StepMap.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/systemui/k4/K4StepMap$Sink;
    }
.end annotation


# instance fields
.field private final calls:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Object;",
            "[I>;"
        }
    .end annotation
.end field

.field private inCall:Z

.field private last:J

.field private final open:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Object;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final sink:Lcom/android/systemui/k4/K4StepMap$Sink;


# direct methods
.method constructor <init>(Lcom/android/systemui/k4/K4StepMap$Sink;)V
    .registers 3

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 16
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/android/systemui/k4/K4StepMap;->open:Ljava/util/Map;

    .line 17
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/android/systemui/k4/K4StepMap;->calls:Ljava/util/Map;

    .line 21
    iput-object p1, p0, Lcom/android/systemui/k4/K4StepMap;->sink:Lcom/android/systemui/k4/K4StepMap$Sink;

    return-void
.end method

.method private begin(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/String;J)V
    .registers 11

    .line 27
    iget-wide v0, p0, Lcom/android/systemui/k4/K4StepMap;->last:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    invoke-static {p4, p5, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/systemui/k4/K4StepMap;->last:J

    .line 28
    iget-object v0, p0, Lcom/android/systemui/k4/K4StepMap;->open:Ljava/util/Map;

    invoke-static {p1, p2}, Lcom/android/systemui/k4/K4StepMap;->key(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    iget-wide v2, p0, Lcom/android/systemui/k4/K4StepMap;->last:J

    const/16 v4, 0x24

    invoke-static {v2, v3, v4}, Ljava/lang/Long;->toString(JI)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 29
    invoke-direct/range {p0 .. p5}, Lcom/android/systemui/k4/K4StepMap;->step(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/String;J)V

    .line 30
    return-void
.end method

.method private static busy(I)Z
    .registers 2

    .line 41
    if-lez p0, :cond_7

    const/4 v0, 0x7

    if-eq p0, v0, :cond_7

    const/4 p0, 0x1

    goto :goto_8

    :cond_7
    const/4 p0, 0x0

    :goto_8
    return p0
.end method

.method private end(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/String;J)V
    .registers 6

    .line 36
    invoke-direct/range {p0 .. p5}, Lcom/android/systemui/k4/K4StepMap;->step(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/String;J)V

    .line 37
    move-object p3, p2

    move-object p2, p1

    move-object p1, p0

    iget-object p1, p1, Lcom/android/systemui/k4/K4StepMap;->open:Ljava/util/Map;

    invoke-static {p2, p3}, Lcom/android/systemui/k4/K4StepMap;->key(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    invoke-interface {p1, p2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 38
    return-void
.end method

.method private hangUp(Ljava/lang/String;IIJ)V
    .registers 16

    .line 69
    if-ne p2, p3, :cond_3

    return-void

    .line 70
    :cond_3
    const/16 p2, 0x8

    if-ne p3, p2, :cond_12

    const-string v1, "call_end"

    const-string v3, "ending"

    move-object v0, p0

    move-object v2, p1

    move-wide v4, p4

    invoke-direct/range {v0 .. v5}, Lcom/android/systemui/k4/K4StepMap;->begin(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/String;J)V

    goto :goto_28

    .line 72
    :cond_12
    move-object v6, p1

    move-wide v8, p4

    const/4 p1, 0x7

    if-ne p3, p1, :cond_20

    const-string v5, "call_end"

    const-string v7, "ended"

    move-object v4, p0

    invoke-direct/range {v4 .. v9}, Lcom/android/systemui/k4/K4StepMap;->step(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/String;J)V

    goto :goto_28

    .line 73
    :cond_20
    const-string v5, "call_end"

    const-string v7, "idle"

    move-object v4, p0

    invoke-direct/range {v4 .. v9}, Lcom/android/systemui/k4/K4StepMap;->end(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/String;J)V

    .line 74
    :goto_28
    return-void
.end method

.method private static key(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    .line 23
    new-instance v0, Ljava/util/AbstractMap$SimpleEntry;

    invoke-direct {v0, p0, p1}, Ljava/util/AbstractMap$SimpleEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v0
.end method

.method private running(Ljava/lang/String;Ljava/lang/Object;)Z
    .registers 4

    .line 24
    iget-object v0, p0, Lcom/android/systemui/k4/K4StepMap;->open:Ljava/util/Map;

    invoke-static {p1, p2}, Lcom/android/systemui/k4/K4StepMap;->key(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method private step(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/String;J)V
    .registers 8

    .line 32
    iget-object v0, p0, Lcom/android/systemui/k4/K4StepMap;->open:Ljava/util/Map;

    invoke-static {p1, p2}, Lcom/android/systemui/k4/K4StepMap;->key(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    invoke-interface {v0, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    .line 33
    if-eqz p2, :cond_2a

    iget-object v0, p0, Lcom/android/systemui/k4/K4StepMap;->sink:Lcom/android/systemui/k4/K4StepMap$Sink;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v1, "_"

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-interface {v0, p4, p5, p1, p2}, Lcom/android/systemui/k4/K4StepMap$Sink;->line(JLjava/lang/String;Ljava/lang/String;)V

    .line 34
    :cond_2a
    return-void
.end method


# virtual methods
.method audio(IJ)V
    .registers 12

    .line 85
    const/4 v0, 0x2

    const/4 v1, 0x0

    if-ne p1, v0, :cond_6

    const/4 p1, 0x1

    goto :goto_7

    :cond_6
    move p1, v1

    :goto_7
    iput-boolean p1, p0, Lcom/android/systemui/k4/K4StepMap;->inCall:Z

    .line 86
    iget-boolean p1, p0, Lcom/android/systemui/k4/K4StepMap;->inCall:Z

    if-nez p1, :cond_1a

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const-string v5, "audio_normal"

    const-string v3, "audio_release"

    move-object v2, p0

    move-wide v6, p2

    invoke-direct/range {v2 .. v7}, Lcom/android/systemui/k4/K4StepMap;->end(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/String;J)V

    .line 87
    :cond_1a
    return-void
.end method

.method bluetooth(Ljava/lang/String;Ljava/lang/Object;IJ)V
    .registers 17

    .line 94
    const/4 v0, 0x1

    if-ne p3, v0, :cond_13

    invoke-direct/range {p0 .. p2}, Lcom/android/systemui/k4/K4StepMap;->running(Ljava/lang/String;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_13

    const-string v4, "connecting"

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-wide v5, p4

    invoke-direct/range {v1 .. v6}, Lcom/android/systemui/k4/K4StepMap;->begin(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/String;J)V

    goto :goto_38

    .line 95
    :cond_13
    const/4 v0, 0x2

    if-ne p3, v0, :cond_20

    const-string v8, "connected"

    move-object v5, p0

    move-object v6, p1

    move-object v7, p2

    move-wide v9, p4

    invoke-direct/range {v5 .. v10}, Lcom/android/systemui/k4/K4StepMap;->end(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/String;J)V

    goto :goto_38

    .line 96
    :cond_20
    const/4 v0, 0x3

    if-ne p3, v0, :cond_2d

    const-string v8, "c_disconnected"

    move-object v5, p0

    move-object v6, p1

    move-object v7, p2

    move-wide v9, p4

    invoke-direct/range {v5 .. v10}, Lcom/android/systemui/k4/K4StepMap;->end(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/String;J)V

    goto :goto_38

    .line 97
    :cond_2d
    if-nez p3, :cond_38

    const-string v8, "u_no_connection"

    move-object v5, p0

    move-object v6, p1

    move-object v7, p2

    move-wide v9, p4

    invoke-direct/range {v5 .. v10}, Lcom/android/systemui/k4/K4StepMap;->end(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/String;J)V

    .line 98
    :cond_38
    :goto_38
    return-void
.end method

.method bluetoothSwitch(IJ)V
    .registers 14

    .line 101
    const/16 v0, 0xa

    if-eq p1, v0, :cond_9

    const/16 v0, 0xd

    if-eq p1, v0, :cond_9

    return-void

    .line 102
    :cond_9
    iget-object p1, p0, Lcom/android/systemui/k4/K4StepMap;->open:Ljava/util/Map;

    invoke-interface {p1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->toArray()[Ljava/lang/Object;

    move-result-object p1

    array-length v0, p1

    const/4 v1, 0x0

    :goto_15
    if-ge v1, v0, :cond_44

    aget-object v2, p1, v1

    .line 103
    check-cast v2, Ljava/util/Map$Entry;

    .line 104
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "bt_"

    invoke-virtual {v3, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_3f

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v6

    const-string v7, "c_switched_off"

    move-object v4, p0

    move-wide v8, p2

    invoke-direct/range {v4 .. v9}, Lcom/android/systemui/k4/K4StepMap;->end(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/String;J)V

    goto :goto_40

    :cond_3f
    move-wide v8, p2

    .line 102
    :goto_40
    add-int/lit8 v1, v1, 0x1

    move-wide p2, v8

    goto :goto_15

    .line 106
    :cond_44
    return-void
.end method

.method call(Ljava/lang/Object;IIIJ)V
    .registers 19

    .line 45
    const/4 v6, 0x0

    .line 64
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    .line 45
    invoke-static {p2, v6}, Ljava/lang/Math;->max(II)I

    move-result v1

    invoke-static {p3, v6}, Ljava/lang/Math;->max(II)I

    move-result v3

    move/from16 v4, p4

    invoke-static {v4, v6}, Ljava/lang/Math;->max(II)I

    move-result v4

    filled-new-array {v1, v3, v4}, [I

    move-result-object v8

    iget-object v1, p0, Lcom/android/systemui/k4/K4StepMap;->calls:Ljava/util/Map;

    invoke-interface {v1, p1, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [I

    .line 46
    if-nez v1, :cond_24

    const/4 v1, 0x3

    new-array v1, v1, [I

    :cond_24
    move-object v9, v1

    .line 47
    const/4 v10, 0x1

    aget v1, v8, v10

    aget v3, v9, v10

    const/4 v11, 0x2

    if-eq v1, v3, :cond_6e

    .line 48
    aget v1, v8, v10

    invoke-static {v1}, Lcom/android/systemui/k4/K4StepMap;->busy(I)Z

    move-result v1

    if-eqz v1, :cond_4f

    aget v1, v8, v10

    const/16 v3, 0x8

    if-eq v1, v3, :cond_4f

    aget v1, v9, v10

    invoke-static {v1}, Lcom/android/systemui/k4/K4StepMap;->busy(I)Z

    move-result v1

    if-nez v1, :cond_6e

    const-string v1, "call_answer"

    const-string v3, "ringing"

    move-object v0, p0

    move-object v2, p1

    move-wide/from16 v4, p5

    invoke-direct/range {v0 .. v5}, Lcom/android/systemui/k4/K4StepMap;->begin(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/String;J)V

    goto :goto_6e

    .line 50
    :cond_4f
    aget v0, v8, v6

    if-ne v0, v10, :cond_62

    aget v0, v9, v6

    if-ne v0, v10, :cond_5f

    aget v0, v8, v11

    if-ne v0, v11, :cond_62

    aget v0, v9, v11

    if-eq v0, v11, :cond_62

    :cond_5f
    const-string v0, "answered"

    goto :goto_64

    :cond_62
    const-string v0, "c_hung_up"

    :goto_64
    move-object v3, v0

    const-string v1, "call_answer"

    move-object v0, p0

    move-object v2, p1

    move-wide/from16 v4, p5

    invoke-direct/range {v0 .. v5}, Lcom/android/systemui/k4/K4StepMap;->end(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/String;J)V

    .line 52
    :cond_6e
    :goto_6e
    aget v0, v8, v6

    aget v1, v9, v6

    if-eq v0, v1, :cond_b1

    aget v0, v8, v6

    packed-switch v0, :pswitch_data_15e

    .line 57
    const-string v1, "call_start"

    const-string v3, "c_hung_up"

    move-object v0, p0

    move-object v2, p1

    move-wide/from16 v4, p5

    invoke-direct/range {v0 .. v5}, Lcom/android/systemui/k4/K4StepMap;->end(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/String;J)V

    goto :goto_b1

    .line 54
    :pswitch_85
    const-string v1, "call_start"

    const-string v3, "alerting"

    move-object v0, p0

    move-object v2, p1

    move-wide/from16 v4, p5

    invoke-direct/range {v0 .. v5}, Lcom/android/systemui/k4/K4StepMap;->step(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/String;J)V

    goto :goto_b1

    .line 53
    :pswitch_91
    const-string v1, "call_start"

    invoke-direct {p0, v1, p1}, Lcom/android/systemui/k4/K4StepMap;->running(Ljava/lang/String;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_b1

    const-string v1, "call_start"

    const-string v3, "dialing"

    move-object v0, p0

    move-object v2, p1

    move-wide/from16 v4, p5

    invoke-direct/range {v0 .. v5}, Lcom/android/systemui/k4/K4StepMap;->begin(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/String;J)V

    goto :goto_b1

    .line 56
    :pswitch_a5
    goto :goto_b1

    .line 55
    :pswitch_a6
    const-string v1, "call_start"

    const-string v3, "answered"

    move-object v0, p0

    move-object v2, p1

    move-wide/from16 v4, p5

    invoke-direct/range {v0 .. v5}, Lcom/android/systemui/k4/K4StepMap;->end(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/String;J)V

    .line 59
    :cond_b1
    :goto_b1
    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/f"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    aget v2, v9, v6

    aget v3, v8, v6

    move-object v0, p0

    move-wide/from16 v4, p5

    invoke-direct/range {v0 .. v5}, Lcom/android/systemui/k4/K4StepMap;->hangUp(Ljava/lang/String;IIJ)V

    .line 60
    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/b"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    aget v2, v9, v11

    aget v3, v8, v11

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/android/systemui/k4/K4StepMap;->hangUp(Ljava/lang/String;IIJ)V

    .line 61
    nop

    .line 62
    iget-object v1, p0, Lcom/android/systemui/k4/K4StepMap;->calls:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    move v2, v6

    :goto_fd
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_127

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [I

    aget v4, v3, v6

    invoke-static {v4}, Lcom/android/systemui/k4/K4StepMap;->busy(I)Z

    move-result v4

    if-nez v4, :cond_124

    aget v4, v3, v10

    invoke-static {v4}, Lcom/android/systemui/k4/K4StepMap;->busy(I)Z

    move-result v4

    if-nez v4, :cond_124

    aget v3, v3, v11

    invoke-static {v3}, Lcom/android/systemui/k4/K4StepMap;->busy(I)Z

    move-result v3

    if-eqz v3, :cond_122

    goto :goto_124

    :cond_122
    move v3, v6

    goto :goto_125

    :cond_124
    :goto_124
    move v3, v10

    :goto_125
    or-int/2addr v2, v3

    goto :goto_fd

    .line 64
    :cond_127
    if-eqz v2, :cond_135

    const-string v3, "c_new_call"

    const-string v1, "audio_release"

    move-object v0, p0

    move-wide/from16 v4, p5

    move-object v2, v7

    invoke-direct/range {v0 .. v5}, Lcom/android/systemui/k4/K4StepMap;->end(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/String;J)V

    goto :goto_15c

    .line 66
    :cond_135
    move-object v2, v7

    iget-boolean v1, p0, Lcom/android/systemui/k4/K4StepMap;->inCall:Z

    if-eqz v1, :cond_15c

    aget v1, v9, v6

    invoke-static {v1}, Lcom/android/systemui/k4/K4StepMap;->busy(I)Z

    move-result v1

    if-nez v1, :cond_152

    aget v1, v9, v10

    invoke-static {v1}, Lcom/android/systemui/k4/K4StepMap;->busy(I)Z

    move-result v1

    if-nez v1, :cond_152

    aget v1, v9, v11

    invoke-static {v1}, Lcom/android/systemui/k4/K4StepMap;->busy(I)Z

    move-result v1

    if-eqz v1, :cond_15c

    :cond_152
    const-string v3, "ended"

    const-string v1, "audio_release"

    move-object v0, p0

    move-wide/from16 v4, p5

    invoke-direct/range {v0 .. v5}, Lcom/android/systemui/k4/K4StepMap;->begin(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/String;J)V

    .line 67
    :cond_15c
    :goto_15c
    return-void

    nop

    :pswitch_data_15e
    .packed-switch 0x1
        :pswitch_a6
        :pswitch_a5
        :pswitch_91
        :pswitch_85
    .end packed-switch
.end method

.method gone(Ljava/lang/Object;J)V
    .registers 12

    .line 77
    iget-object v1, p0, Lcom/android/systemui/k4/K4StepMap;->calls:Ljava/util/Map;

    invoke-interface {v1, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 78
    const-string v1, "call_start"

    const-string v3, "call_answer"

    filled-new-array {v1, v3}, [Ljava/lang/String;

    move-result-object v6

    const/4 v1, 0x0

    move v7, v1

    :goto_f
    const/4 v1, 0x2

    if-ge v7, v1, :cond_1f

    aget-object v1, v6, v7

    const-string v3, "u_sim_gone"

    move-object v0, p0

    move-object v2, p1

    move-wide v4, p2

    invoke-direct/range {v0 .. v5}, Lcom/android/systemui/k4/K4StepMap;->end(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/String;J)V

    add-int/lit8 v7, v7, 0x1

    goto :goto_f

    .line 79
    :cond_1f
    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/f"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "u_sim_gone"

    const-string v1, "call_end"

    move-object v0, p0

    move-wide v4, p2

    invoke-direct/range {v0 .. v5}, Lcom/android/systemui/k4/K4StepMap;->end(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/String;J)V

    .line 80
    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/b"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "u_sim_gone"

    const-string v1, "call_end"

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/android/systemui/k4/K4StepMap;->end(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/String;J)V

    .line 81
    return-void
.end method

.method installed(IZJ)V
    .registers 11

    .line 134
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    if-eqz p2, :cond_9

    const-string p1, "installed"

    goto :goto_b

    :cond_9
    const-string p1, "c_not_installed"

    :goto_b
    move-object v3, p1

    const-string v1, "install"

    move-object v0, p0

    move-wide v4, p3

    invoke-direct/range {v0 .. v5}, Lcom/android/systemui/k4/K4StepMap;->end(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/String;J)V

    return-void
.end method

.method installing(IJ)V
    .registers 11

    .line 132
    const-string v0, "install"

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-direct {p0, v0, v1}, Lcom/android/systemui/k4/K4StepMap;->running(Ljava/lang/String;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_19

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const-string v4, "created"

    const-string v2, "install"

    move-object v1, p0

    move-wide v5, p2

    invoke-direct/range {v1 .. v6}, Lcom/android/systemui/k4/K4StepMap;->begin(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/String;J)V

    :cond_19
    return-void
.end method

.method nfc(IJ)V
    .registers 12

    .line 125
    const/4 v0, 0x2

    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    if-ne p1, v0, :cond_21

    const-string v5, "c_replaced"

    const-string v3, "nfc_off"

    move-object v2, p0

    move-wide v6, p2

    invoke-direct/range {v2 .. v7}, Lcom/android/systemui/k4/K4StepMap;->end(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/String;J)V

    const-string p2, "nfc_on"

    invoke-direct {p0, p2, v4}, Lcom/android/systemui/k4/K4StepMap;->running(Ljava/lang/String;Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_22

    const-string v5, "turning_on"

    const-string v3, "nfc_on"

    invoke-direct/range {v2 .. v7}, Lcom/android/systemui/k4/K4StepMap;->begin(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/String;J)V

    goto :goto_22

    :cond_21
    move-wide v6, p2

    .line 126
    :cond_22
    :goto_22
    const/4 p2, 0x4

    if-ne p1, p2, :cond_3c

    const-string v5, "c_replaced"

    const-string v3, "nfc_on"

    move-object v2, p0

    invoke-direct/range {v2 .. v7}, Lcom/android/systemui/k4/K4StepMap;->end(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/String;J)V

    const-string p2, "nfc_off"

    invoke-direct {p0, p2, v4}, Lcom/android/systemui/k4/K4StepMap;->running(Ljava/lang/String;Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_3c

    const-string v5, "turning_off"

    const-string v3, "nfc_off"

    invoke-direct/range {v2 .. v7}, Lcom/android/systemui/k4/K4StepMap;->begin(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/String;J)V

    .line 127
    :cond_3c
    const/4 p2, 0x3

    if-ne p1, p2, :cond_47

    const-string v5, "on"

    const-string v3, "nfc_on"

    move-object v2, p0

    invoke-direct/range {v2 .. v7}, Lcom/android/systemui/k4/K4StepMap;->end(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/String;J)V

    .line 129
    :cond_47
    const/4 p2, 0x1

    if-ne p1, p2, :cond_59

    const-string v5, "off"

    const-string v3, "nfc_off"

    move-object v2, p0

    invoke-direct/range {v2 .. v7}, Lcom/android/systemui/k4/K4StepMap;->end(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/String;J)V

    const-string v5, "u_turned_off"

    const-string v3, "nfc_on"

    invoke-direct/range {v2 .. v7}, Lcom/android/systemui/k4/K4StepMap;->end(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/String;J)V

    .line 130
    :cond_59
    return-void
.end method

.method unlocked(J)V
    .registers 10

    .line 136
    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const-string v4, "unlocked"

    const-string v2, "unlock"

    move-object v1, p0

    move-wide v5, p1

    invoke-direct/range {v1 .. v6}, Lcom/android/systemui/k4/K4StepMap;->begin(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/String;J)V

    iget-object p1, v1, Lcom/android/systemui/k4/K4StepMap;->open:Ljava/util/Map;

    const-string p2, "unlock"

    invoke-static {p2, v3}, Lcom/android/systemui/k4/K4StepMap;->key(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    invoke-interface {p1, p2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method wifi(Ljava/lang/String;J)V
    .registers 12

    .line 109
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/4 v1, 0x0

    .line 111
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    .line 109
    sparse-switch v0, :sswitch_data_88

    :cond_c
    goto :goto_52

    :sswitch_d
    const-string v0, "FAILED"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_c

    const/4 v1, 0x5

    goto :goto_53

    :sswitch_17
    const-string v0, "DISCONNECTED"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_c

    const/4 v1, 0x4

    goto :goto_53

    :sswitch_21
    const-string v0, "BLOCKED"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_c

    const/4 v1, 0x6

    goto :goto_53

    :sswitch_2b
    const-string v0, "CONNECTING"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_c

    goto :goto_53

    :sswitch_34
    const-string v0, "OBTAINING_IPADDR"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_c

    const/4 v1, 0x2

    goto :goto_53

    :sswitch_3e
    const-string v0, "AUTHENTICATING"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_c

    const/4 v1, 0x1

    goto :goto_53

    :sswitch_48
    const-string v0, "CONNECTED"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_c

    const/4 v1, 0x3

    goto :goto_53

    :goto_52
    const/4 v1, -0x1

    :goto_53
    packed-switch v1, :pswitch_data_a6

    goto :goto_86

    .line 116
    :pswitch_57
    const-string v5, "u_no_connection"

    const-string v3, "wifi"

    move-object v2, p0

    move-wide v6, p2

    invoke-direct/range {v2 .. v7}, Lcom/android/systemui/k4/K4StepMap;->end(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/String;J)V

    goto :goto_86

    .line 114
    :pswitch_61
    move-wide v6, p2

    const-string v5, "connected"

    const-string v3, "wifi"

    move-object v2, p0

    invoke-direct/range {v2 .. v7}, Lcom/android/systemui/k4/K4StepMap;->end(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/String;J)V

    goto :goto_86

    .line 113
    :pswitch_6b
    move-wide v6, p2

    const-string v5, "address"

    const-string v3, "wifi"

    move-object v2, p0

    invoke-direct/range {v2 .. v7}, Lcom/android/systemui/k4/K4StepMap;->step(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/String;J)V

    goto :goto_86

    .line 111
    :pswitch_75
    move-object v2, p0

    move-wide v6, p2

    const-string p1, "wifi"

    invoke-direct {p0, p1, v4}, Lcom/android/systemui/k4/K4StepMap;->running(Ljava/lang/String;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_86

    const-string v5, "connecting"

    const-string v3, "wifi"

    invoke-direct/range {v2 .. v7}, Lcom/android/systemui/k4/K4StepMap;->begin(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/String;J)V

    .line 119
    :cond_86
    :goto_86
    return-void

    nop

    :sswitch_data_88
    .sparse-switch
        -0x7c6dfd17 -> :sswitch_48
        -0x685339ae -> :sswitch_3e
        -0x364380e6 -> :sswitch_34
        -0x11519548 -> :sswitch_2b
        0x29846dcc -> :sswitch_21
        0x37c8963b -> :sswitch_17
        0x7b29883d -> :sswitch_d
    .end sparse-switch

    :pswitch_data_a6
    .packed-switch 0x0
        :pswitch_75
        :pswitch_75
        :pswitch_6b
        :pswitch_61
        :pswitch_57
        :pswitch_57
        :pswitch_57
    .end packed-switch
.end method

.method wifiSwitch(IJ)V
    .registers 10

    .line 121
    if-eqz p1, :cond_5

    const/4 v0, 0x1

    if-ne p1, v0, :cond_13

    :cond_5
    const/4 p1, 0x0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-string v3, "c_switched_off"

    const-string v1, "wifi"

    move-object v0, p0

    move-wide v4, p2

    invoke-direct/range {v0 .. v5}, Lcom/android/systemui/k4/K4StepMap;->end(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/String;J)V

    :cond_13
    return-void
.end method
