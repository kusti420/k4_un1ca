.class final Lorg/ichthys/cause/RilCause;
.super Ljava/lang/Object;
.source "RilCause.java"


# static fields
.field private static mCauseStep:Ljava/lang/String;

.field private static mCauseTime:J


# direct methods
.method constructor <init>()V
    .registers 1

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static logCause(Ljava/lang/String;)V
    .registers 11

    .line 16
    :try_start_0
    const-string v0, "unknown"

    const-string v1, "answer"

    .line 17
    const-string v2, "No Response for "

    invoke-virtual {p0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_3a

    .line 18
    const/16 v0, 0x28

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    const/16 v1, 0x10

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    const-string v1, "no_answer"

    const-string v2, "answer_in_600000ms"

    .line 19
    const-string v3, ") during "

    invoke-virtual {p0, v3}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v3

    add-int/lit8 v3, v3, 0x9

    const-string v4, "ms"

    invoke-virtual {p0, v4}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v4

    invoke-virtual {p0, v3, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object p0

    move-object v9, v2

    move-object v2, v1

    move-object v1, v9

    goto :goto_49

    .line 20
    :cond_3a
    const-string v2, "RESET_BY_TIME_OUT"

    invoke-virtual {p0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_a2

    .line 21
    const-string p0, "status_request"

    const-string v2, "no_answer_10_times"

    move-object v9, v0

    move-object v0, p0

    move-object p0, v9

    .line 23
    :goto_49
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    .line 24
    sget-object v5, Lorg/ichthys/cause/RilCause;->mCauseStep:Ljava/lang/String;

    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_61

    sget-wide v5, Lorg/ichthys/cause/RilCause;->mCauseTime:J

    sub-long v5, v3, v5

    const-wide/32 v7, 0x927c0

    cmp-long v5, v5, v7

    if-gez v5, :cond_61

    return-void

    .line 25
    :cond_61
    sput-object v0, Lorg/ichthys/cause/RilCause;->mCauseStep:Ljava/lang/String;

    sput-wide v3, Lorg/ichthys/cause/RilCause;->mCauseTime:J

    .line 26
    const-string v3, "K4CAUSE"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "K4CAUSE action=radio_restart step=rild/"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, " expected="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " got="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " waiting_on=rild since="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " last_good=unknown src=cause_line"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v3, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_a1
    .catchall {:try_start_0 .. :try_end_a1} :catchall_a3

    goto :goto_a4

    .line 22
    :cond_a2
    return-void

    .line 27
    :catchall_a3
    move-exception p0

    :goto_a4
    nop

    .line 28
    return-void
.end method
