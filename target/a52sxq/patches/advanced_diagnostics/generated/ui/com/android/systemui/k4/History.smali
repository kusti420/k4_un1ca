.class final Lcom/android/systemui/k4/History;
.super Ljava/lang/Object;
.source "History.java"


# static fields
.field private static final CAP:I = 0x1b000


# instance fields
.field private flagged:I

.field private gaps:J

.field private incident:Ljava/lang/String;

.field private lost:J

.field private final records:Ljava/util/ArrayDeque;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayDeque<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private rowEvents:I

.field private running:Z

.field private sampledOut:J

.field private size:I

.field private start:J

.field private total:J


# direct methods
.method constructor <init>()V
    .registers 2

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 9
    new-instance v0, Ljava/util/ArrayDeque;

    invoke-direct {v0}, Ljava/util/ArrayDeque;-><init>()V

    iput-object v0, p0, Lcom/android/systemui/k4/History;->records:Ljava/util/ArrayDeque;

    return-void
.end method

.method static check(IIIIZI)Ljava/lang/String;
    .registers 6

    .line 70
    if-ltz p2, :cond_2f

    if-ltz p3, :cond_2f

    if-gt p3, p2, :cond_2f

    if-gt p5, p3, :cond_2f

    if-gez p5, :cond_b

    goto :goto_2f

    .line 71
    :cond_b
    if-nez p2, :cond_10

    const-string p0, "no_eligible"

    return-object p0

    .line 72
    :cond_10
    if-nez p4, :cond_15

    const-string p0, "ancestor_hidden"

    return-object p0

    .line 73
    :cond_15
    if-lez p0, :cond_2c

    if-gtz p1, :cond_1a

    goto :goto_2c

    .line 74
    :cond_1a
    if-nez p3, :cond_1f

    const-string p0, "none_visible"

    return-object p0

    .line 75
    :cond_1f
    if-ge p5, p3, :cond_24

    const-string p0, "hidden_or_clipped"

    return-object p0

    .line 76
    :cond_24
    if-ge p3, p2, :cond_29

    const-string p0, "overflow_or_dot"

    goto :goto_2b

    :cond_29
    const-string p0, "ok"

    :goto_2b
    return-object p0

    .line 73
    :cond_2c
    :goto_2c
    const-string p0, "zero_budget"

    return-object p0

    .line 70
    :cond_2f
    :goto_2f
    const-string p0, "bad_counts"

    return-object p0
.end method


# virtual methods
.method declared-synchronized active(J)Z
    .registers 5

    monitor-enter p0

    .line 36
    :try_start_1
    iget-boolean v0, p0, Lcom/android/systemui/k4/History;->running:Z

    if-eqz v0, :cond_d

    iget-wide v0, p0, Lcom/android/systemui/k4/History;->start:J
    :try_end_7
    .catchall {:try_start_1 .. :try_end_7} :catchall_10

    cmp-long p1, p1, v0

    if-ltz p1, :cond_d

    const/4 p1, 0x1

    goto :goto_e

    :cond_d
    const/4 p1, 0x0

    :goto_e
    monitor-exit p0

    return p1

    .line 36
    :catchall_10
    move-exception p1

    :try_start_11
    monitor-exit p0
    :try_end_12
    .catchall {:try_start_11 .. :try_end_12} :catchall_10

    throw p1
.end method

.method declared-synchronized clear()V
    .registers 3

    monitor-enter p0

    .line 25
    :try_start_1
    iget-object v0, p0, Lcom/android/systemui/k4/History;->records:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->clear()V

    .line 26
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/systemui/k4/History;->incident:Ljava/lang/String;

    .line 27
    const/4 v0, 0x0

    iput v0, p0, Lcom/android/systemui/k4/History;->flagged:I

    iput v0, p0, Lcom/android/systemui/k4/History;->rowEvents:I

    .line 28
    iput-boolean v0, p0, Lcom/android/systemui/k4/History;->running:Z

    .line 29
    iput v0, p0, Lcom/android/systemui/k4/History;->size:I

    int-to-long v0, v0

    iput-wide v0, p0, Lcom/android/systemui/k4/History;->sampledOut:J

    iput-wide v0, p0, Lcom/android/systemui/k4/History;->gaps:J

    iput-wide v0, p0, Lcom/android/systemui/k4/History;->lost:J

    iput-wide v0, p0, Lcom/android/systemui/k4/History;->total:J

    iput-wide v0, p0, Lcom/android/systemui/k4/History;->start:J
    :try_end_1d
    .catchall {:try_start_1 .. :try_end_1d} :catchall_1f

    .line 30
    monitor-exit p0

    return-void

    .line 24
    :catchall_1f
    move-exception v0

    :try_start_20
    monitor-exit p0
    :try_end_21
    .catchall {:try_start_20 .. :try_end_21} :catchall_1f

    throw v0
.end method

.method declared-synchronized dropped()J
    .registers 3

    monitor-enter p0

    .line 19
    :try_start_1
    iget-wide v0, p0, Lcom/android/systemui/k4/History;->lost:J
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_5

    monitor-exit p0

    return-wide v0

    .line 19
    :catchall_5
    move-exception v0

    :try_start_6
    monitor-exit p0
    :try_end_7
    .catchall {:try_start_6 .. :try_end_7} :catchall_5

    throw v0
.end method

.method declared-synchronized flagged()I
    .registers 2

    monitor-enter p0

    .line 12
    :try_start_1
    iget v0, p0, Lcom/android/systemui/k4/History;->flagged:I
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_5

    monitor-exit p0

    return v0

    .line 12
    :catchall_5
    move-exception v0

    :try_start_6
    monitor-exit p0
    :try_end_7
    .catchall {:try_start_6 .. :try_end_7} :catchall_5

    throw v0
.end method

.method declared-synchronized gap()V
    .registers 5

    monitor-enter p0

    .line 39
    :try_start_1
    iget-wide v0, p0, Lcom/android/systemui/k4/History;->gaps:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/android/systemui/k4/History;->gaps:J
    :try_end_8
    .catchall {:try_start_1 .. :try_end_8} :catchall_a

    monitor-exit p0

    return-void

    .line 39
    :catchall_a
    move-exception v0

    :try_start_b
    monitor-exit p0
    :try_end_c
    .catchall {:try_start_b .. :try_end_c} :catchall_a

    throw v0
.end method

.method declared-synchronized incident()Ljava/lang/String;
    .registers 2

    monitor-enter p0

    .line 17
    :try_start_1
    iget-object v0, p0, Lcom/android/systemui/k4/History;->incident:Ljava/lang/String;
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_5

    monitor-exit p0

    return-object v0

    .line 17
    :catchall_5
    move-exception v0

    :try_start_6
    monitor-exit p0
    :try_end_7
    .catchall {:try_start_6 .. :try_end_7} :catchall_5

    throw v0
.end method

.method declared-synchronized incomplete()J
    .registers 3

    monitor-enter p0

    .line 20
    :try_start_1
    iget-wide v0, p0, Lcom/android/systemui/k4/History;->gaps:J
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_5

    monitor-exit p0

    return-wide v0

    .line 20
    :catchall_5
    move-exception v0

    :try_start_6
    monitor-exit p0
    :try_end_7
    .catchall {:try_start_6 .. :try_end_7} :catchall_5

    throw v0
.end method

.method declared-synchronized preserve(J)V
    .registers 4

    monitor-enter p0

    .line 15
    :try_start_1
    iget-object v0, p0, Lcom/android/systemui/k4/History;->incident:Ljava/lang/String;

    if-nez v0, :cond_15

    invoke-virtual {p0, p1, p2}, Lcom/android/systemui/k4/History;->active(J)Z

    move-result v0

    if-eqz v0, :cond_15

    iget v0, p0, Lcom/android/systemui/k4/History;->rowEvents:I

    if-lez v0, :cond_15

    invoke-virtual {p0, p1, p2}, Lcom/android/systemui/k4/History;->snapshot(J)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/android/systemui/k4/History;->incident:Ljava/lang/String;
    :try_end_15
    .catchall {:try_start_1 .. :try_end_15} :catchall_17

    .line 16
    :cond_15
    monitor-exit p0

    return-void

    .line 14
    :catchall_17
    move-exception p1

    :try_start_18
    monitor-exit p0
    :try_end_19
    .catchall {:try_start_18 .. :try_end_19} :catchall_17

    throw p1
.end method

.method declared-synchronized record(JLjava/lang/String;)V
    .registers 5

    monitor-enter p0

    .line 41
    const/4 v0, 0x0

    :try_start_2
    invoke-virtual {p0, p1, p2, p3, v0}, Lcom/android/systemui/k4/History;->record(JLjava/lang/String;Z)Z
    :try_end_5
    .catchall {:try_start_2 .. :try_end_5} :catchall_7

    monitor-exit p0

    return-void

    .line 41
    :catchall_7
    move-exception p1

    :try_start_8
    monitor-exit p0
    :try_end_9
    .catchall {:try_start_8 .. :try_end_9} :catchall_7

    throw p1
.end method

.method declared-synchronized record(JLjava/lang/String;Z)Z
    .registers 12

    monitor-enter p0

    .line 43
    :try_start_1
    invoke-virtual {p0, p1, p2}, Lcom/android/systemui/k4/History;->active(J)Z

    move-result v0
    :try_end_5
    .catchall {:try_start_1 .. :try_end_5} :catchall_bb

    const/4 v1, 0x0

    if-nez v0, :cond_a

    monitor-exit p0

    return v1

    .line 44
    :cond_a
    :try_start_a
    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result v0

    const-string v2, "kind=row "

    invoke-virtual {p3, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_19

    const/16 v2, 0x2000

    goto :goto_1b

    :cond_19
    const/16 v2, 0x800

    :goto_1b
    const-wide/16 v3, 0x1

    if-le v0, v2, :cond_26

    iget-wide p1, p0, Lcom/android/systemui/k4/History;->gaps:J

    add-long/2addr p1, v3

    iput-wide p1, p0, Lcom/android/systemui/k4/History;->gaps:J
    :try_end_24
    .catchall {:try_start_a .. :try_end_24} :catchall_bb

    monitor-exit p0

    return v1

    .line 45
    :cond_26
    const/4 v0, 0x1

    if-eqz p4, :cond_2e

    :try_start_29
    iget p4, p0, Lcom/android/systemui/k4/History;->flagged:I

    add-int/2addr p4, v0

    iput p4, p0, Lcom/android/systemui/k4/History;->flagged:I

    .line 46
    :cond_2e
    iget-wide v1, p0, Lcom/android/systemui/k4/History;->total:J

    add-long/2addr v1, v3

    iput-wide v1, p0, Lcom/android/systemui/k4/History;->total:J

    iget-wide v5, p0, Lcom/android/systemui/k4/History;->start:J

    sub-long/2addr p1, v5

    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "seq="

    invoke-virtual {p4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    invoke-virtual {p4, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p4

    const-string v1, " ms="

    invoke-virtual {p4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    invoke-virtual {p4, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "\n"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 47
    :goto_63
    iget p2, p0, Lcom/android/systemui/k4/History;->size:I

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p4

    add-int/2addr p2, p4

    const p4, 0x1b000

    if-gt p2, p4, :cond_97

    iget-object p2, p0, Lcom/android/systemui/k4/History;->records:Ljava/util/ArrayDeque;

    invoke-virtual {p2}, Ljava/util/ArrayDeque;->size()I

    move-result p2

    const/16 p4, 0x200

    if-lt p2, p4, :cond_7a

    goto :goto_97

    .line 53
    :cond_7a
    const-string p2, "kind=row "

    invoke-virtual {p3, p2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_87

    iget p2, p0, Lcom/android/systemui/k4/History;->rowEvents:I

    add-int/2addr p2, v0

    iput p2, p0, Lcom/android/systemui/k4/History;->rowEvents:I

    .line 54
    :cond_87
    iget-object p2, p0, Lcom/android/systemui/k4/History;->records:Ljava/util/ArrayDeque;

    invoke-virtual {p2, p1}, Ljava/util/ArrayDeque;->addLast(Ljava/lang/Object;)V

    .line 55
    iget p2, p0, Lcom/android/systemui/k4/History;->size:I

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    add-int/2addr p2, p1

    iput p2, p0, Lcom/android/systemui/k4/History;->size:I
    :try_end_95
    .catchall {:try_start_29 .. :try_end_95} :catchall_bb

    .line 56
    monitor-exit p0

    return v0

    .line 48
    :cond_97
    :goto_97
    :try_start_97
    iget-object p2, p0, Lcom/android/systemui/k4/History;->records:Ljava/util/ArrayDeque;

    invoke-virtual {p2}, Ljava/util/ArrayDeque;->removeFirst()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    .line 49
    const-string p4, " kind=row "

    invoke-virtual {p2, p4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p4

    if-eqz p4, :cond_ac

    iget p4, p0, Lcom/android/systemui/k4/History;->rowEvents:I

    sub-int/2addr p4, v0

    iput p4, p0, Lcom/android/systemui/k4/History;->rowEvents:I

    .line 50
    :cond_ac
    iget p4, p0, Lcom/android/systemui/k4/History;->size:I

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p2

    sub-int/2addr p4, p2

    iput p4, p0, Lcom/android/systemui/k4/History;->size:I

    .line 51
    iget-wide v1, p0, Lcom/android/systemui/k4/History;->lost:J

    add-long/2addr v1, v3

    iput-wide v1, p0, Lcom/android/systemui/k4/History;->lost:J

    .line 52
    goto :goto_63

    .line 42
    :catchall_bb
    move-exception p1

    monitor-exit p0
    :try_end_bd
    .catchall {:try_start_97 .. :try_end_bd} :catchall_bb

    throw p1
.end method

.method declared-synchronized remaining(J)J
    .registers 3

    monitor-enter p0

    .line 37
    :try_start_1
    invoke-virtual {p0, p1, p2}, Lcom/android/systemui/k4/History;->active(J)Z

    move-result p1
    :try_end_5
    .catchall {:try_start_1 .. :try_end_5} :catchall_e

    if-eqz p1, :cond_a

    const-wide/16 p1, 0x1

    goto :goto_c

    :cond_a
    const-wide/16 p1, 0x0

    :goto_c
    monitor-exit p0

    return-wide p1

    .line 37
    :catchall_e
    move-exception p1

    :try_start_f
    monitor-exit p0
    :try_end_10
    .catchall {:try_start_f .. :try_end_10} :catchall_e

    throw p1
.end method

.method declared-synchronized retained()I
    .registers 2

    monitor-enter p0

    .line 18
    :try_start_1
    iget-object v0, p0, Lcom/android/systemui/k4/History;->records:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->size()I

    move-result v0
    :try_end_7
    .catchall {:try_start_1 .. :try_end_7} :catchall_9

    monitor-exit p0

    return v0

    .line 18
    :catchall_9
    move-exception v0

    :try_start_a
    monitor-exit p0
    :try_end_b
    .catchall {:try_start_a .. :try_end_b} :catchall_9

    throw v0
.end method

.method declared-synchronized rows()I
    .registers 2

    monitor-enter p0

    .line 22
    :try_start_1
    iget v0, p0, Lcom/android/systemui/k4/History;->rowEvents:I
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_5

    monitor-exit p0

    return v0

    .line 22
    :catchall_5
    move-exception v0

    :try_start_6
    monitor-exit p0
    :try_end_7
    .catchall {:try_start_6 .. :try_end_7} :catchall_5

    throw v0
.end method

.method declared-synchronized sampled()V
    .registers 5

    monitor-enter p0

    .line 40
    :try_start_1
    iget-wide v0, p0, Lcom/android/systemui/k4/History;->sampledOut:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/android/systemui/k4/History;->sampledOut:J
    :try_end_8
    .catchall {:try_start_1 .. :try_end_8} :catchall_a

    monitor-exit p0

    return-void

    .line 40
    :catchall_a
    move-exception v0

    :try_start_b
    monitor-exit p0
    :try_end_c
    .catchall {:try_start_b .. :try_end_c} :catchall_a

    throw v0
.end method

.method declared-synchronized snapshot(J)Ljava/lang/String;
    .registers 9

    monitor-enter p0

    .line 59
    :try_start_1
    new-instance v0, Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/systemui/k4/History;->size:I

    add-int/lit16 v1, v1, 0x100

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 60
    const-string v1, "K4TRACE v1\nactive="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0, p1, p2}, Lcom/android/systemui/k4/History;->active(J)Z

    move-result v2

    const/4 v3, 0x1

    if-eqz v2, :cond_19

    move v2, v3

    goto :goto_1a

    :cond_19
    const/4 v2, 0x0

    :goto_1a
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " lost="

    .line 61
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-wide v4, p0, Lcom/android/systemui/k4/History;->lost:J

    invoke-virtual {v1, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " events="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-wide v4, p0, Lcom/android/systemui/k4/History;->total:J

    invoke-virtual {v1, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " gaps="

    .line 62
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-wide v4, p0, Lcom/android/systemui/k4/History;->gaps:J

    invoke-virtual {v1, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " sampledOut="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-wide v4, p0, Lcom/android/systemui/k4/History;->sampledOut:J

    invoke-virtual {v1, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " rows="

    .line 63
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/android/systemui/k4/History;->rowEvents:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " startElapsed="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-wide v4, p0, Lcom/android/systemui/k4/History;->start:J

    invoke-virtual {v1, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " nowElapsed="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    const/16 p2, 0xa

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 64
    iget-object p1, p0, Lcom/android/systemui/k4/History;->records:Ljava/util/ArrayDeque;

    invoke-virtual {p1}, Ljava/util/ArrayDeque;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_7b
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_8b

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_7b

    .line 65
    :cond_8b
    const-string p1, "END count="

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v0, p0, Lcom/android/systemui/k4/History;->records:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->size()I

    move-result v0

    add-int/2addr v0, v3

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1
    :try_end_a4
    .catchall {:try_start_1 .. :try_end_a4} :catchall_a6

    monitor-exit p0

    return-object p1

    .line 58
    :catchall_a6
    move-exception p1

    :try_start_a7
    monitor-exit p0
    :try_end_a8
    .catchall {:try_start_a7 .. :try_end_a8} :catchall_a6

    throw p1
.end method

.method declared-synchronized start(J)V
    .registers 3

    monitor-enter p0

    .line 32
    :try_start_1
    invoke-virtual {p0}, Lcom/android/systemui/k4/History;->clear()V

    .line 33
    iput-wide p1, p0, Lcom/android/systemui/k4/History;->start:J

    .line 34
    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/android/systemui/k4/History;->running:Z
    :try_end_9
    .catchall {:try_start_1 .. :try_end_9} :catchall_b

    .line 35
    monitor-exit p0

    return-void

    .line 31
    :catchall_b
    move-exception p1

    :try_start_c
    monitor-exit p0
    :try_end_d
    .catchall {:try_start_c .. :try_end_d} :catchall_b

    throw p1
.end method

.method declared-synchronized stop()V
    .registers 2

    monitor-enter p0

    .line 38
    const/4 v0, 0x0

    :try_start_2
    iput-boolean v0, p0, Lcom/android/systemui/k4/History;->running:Z
    :try_end_4
    .catchall {:try_start_2 .. :try_end_4} :catchall_6

    monitor-exit p0

    return-void

    .line 38
    :catchall_6
    move-exception v0

    :try_start_7
    monitor-exit p0
    :try_end_8
    .catchall {:try_start_7 .. :try_end_8} :catchall_6

    throw v0
.end method

.method declared-synchronized throttled()J
    .registers 3

    monitor-enter p0

    .line 21
    :try_start_1
    iget-wide v0, p0, Lcom/android/systemui/k4/History;->sampledOut:J
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_5

    monitor-exit p0

    return-wide v0

    .line 21
    :catchall_5
    move-exception v0

    :try_start_6
    monitor-exit p0
    :try_end_7
    .catchall {:try_start_6 .. :try_end_7} :catchall_5

    throw v0
.end method
