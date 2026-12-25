.class final Lorg/ichthys/abyss/WelcomeBack;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/ichthys/abyss/WelcomeBack$Card;
    }
.end annotation


# static fields
.field static final LAST_LEAVE:Ljava/lang/String; = "/data/misc/abyss/last_leave"

.field static final LEDGER:Ljava/lang/String; = "/data/misc/abyss/out/energy.jsonl"

.field static final LIVE:Ljava/lang/String; = "/data/misc/abyss/out/energy_live.json"

.field static final LOG_TAIL_LINES:I = 0x6

.field static final SESSION_LOG:Ljava/lang/String; = "/data/misc/abyss/out/session.log"


# direct methods
.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static duration(Landroid/content/Context;J)Ljava/lang/String;
    .registers 7

    const-wide/32 v0, 0xea60

    div-long/2addr p1, v0

    const-wide/16 v0, 0x1

    cmp-long v0, p1, v0

    if-gez v0, :cond_12

    const p1, 0x7f0400f9

    invoke-virtual {p0, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_12
    const-wide/16 v0, 0x3c

    cmp-long v2, p1, v0

    if-gez v2, :cond_28

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const p2, 0x7f0400f8

    invoke-virtual {p0, p2, p1}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_28
    div-long v2, p1, v0

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    rem-long/2addr p1, v0

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    filled-new-array {v2, p1}, [Ljava/lang/Object;

    move-result-object p1

    const p2, 0x7f0400f7

    invoke-virtual {p0, p2, p1}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static fromRecord(Ljava/util/Map;Z)Lorg/ichthys/abyss/WelcomeBack$Card;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;Z)",
            "Lorg/ichthys/abyss/WelcomeBack$Card;"
        }
    .end annotation

    const/4 v0, 0x0

    if-eqz p0, :cond_a6

    const-string v1, "version"

    invoke-interface {p0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lorg/ichthys/abyss/WelcomeBack;->lng(Ljava/lang/Object;)J

    move-result-wide v1

    const-wide/16 v3, 0x1

    cmp-long v1, v1, v3

    if-eqz v1, :cond_15

    goto/16 :goto_a6

    :cond_15
    new-instance v1, Lorg/ichthys/abyss/WelcomeBack$Card;

    invoke-direct {v1}, Lorg/ichthys/abyss/WelcomeBack$Card;-><init>()V

    const-string v2, "start_ms"

    invoke-interface {p0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Lorg/ichthys/abyss/WelcomeBack;->lng(Ljava/lang/Object;)J

    move-result-wide v2

    iput-wide v2, v1, Lorg/ichthys/abyss/WelcomeBack$Card;->startMs:J

    const-string v2, "end_ms"

    invoke-interface {p0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Lorg/ichthys/abyss/WelcomeBack;->lng(Ljava/lang/Object;)J

    move-result-wide v2

    iput-wide v2, v1, Lorg/ichthys/abyss/WelcomeBack$Card;->endMs:J

    const-string v2, "duration_ms"

    invoke-interface {p0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Lorg/ichthys/abyss/WelcomeBack;->lng(Ljava/lang/Object;)J

    move-result-wide v2

    iput-wide v2, v1, Lorg/ichthys/abyss/WelcomeBack$Card;->durationMs:J

    const-string v2, "charging_ms"

    invoke-interface {p0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Lorg/ichthys/abyss/WelcomeBack;->lng(Ljava/lang/Object;)J

    move-result-wide v2

    iput-wide v2, v1, Lorg/ichthys/abyss/WelcomeBack$Card;->chargingMs:J

    if-nez p1, :cond_5d

    const-string p1, "end_reason"

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    const-string v2, "crash"

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_5b

    goto :goto_5d

    :cond_5b
    const/4 p1, 0x0

    goto :goto_5e

    :cond_5d
    :goto_5d
    const/4 p1, 0x1

    :goto_5e
    iput-boolean p1, v1, Lorg/ichthys/abyss/WelcomeBack$Card;->crashed:Z

    const-string p1, "level_start"

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lorg/ichthys/abyss/WelcomeBack;->num(Ljava/lang/Object;)Ljava/lang/Double;

    move-result-object p1

    const-string v2, "level_end"

    invoke-interface {p0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Lorg/ichthys/abyss/WelcomeBack;->num(Ljava/lang/Object;)Ljava/lang/Double;

    move-result-object v2

    if-nez p1, :cond_78

    move-object p1, v0

    goto :goto_85

    :cond_78
    invoke-virtual {p1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Math;->round(D)J

    move-result-wide v3

    long-to-int p1, v3

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    :goto_85
    iput-object p1, v1, Lorg/ichthys/abyss/WelcomeBack$Card;->levelStart:Ljava/lang/Integer;

    if-nez v2, :cond_8a

    goto :goto_97

    :cond_8a
    invoke-virtual {v2}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Math;->round(D)J

    move-result-wide v2

    long-to-int p1, v2

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    :goto_97
    iput-object v0, v1, Lorg/ichthys/abyss/WelcomeBack$Card;->levelEnd:Ljava/lang/Integer;

    const-string p1, "measured_mah"

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lorg/ichthys/abyss/WelcomeBack;->num(Ljava/lang/Object;)Ljava/lang/Double;

    move-result-object p0

    iput-object p0, v1, Lorg/ichthys/abyss/WelcomeBack$Card;->measuredMah:Ljava/lang/Double;

    return-object v1

    :cond_a6
    :goto_a6
    return-object v0
.end method

.method static leaveWhy(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    const-string v0, ""

    if-nez p0, :cond_5

    return-object v0

    :cond_5
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    const-string v1, "[a-z-]{1,32}"

    invoke-virtual {p0, v1}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_12

    return-object p0

    :cond_12
    return-object v0
.end method

.method private static lng(Ljava/lang/Object;)J
    .registers 3

    instance-of v0, p0, Ljava/lang/Number;

    if-eqz v0, :cond_b

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->longValue()J

    move-result-wide v0

    return-wide v0

    :cond_b
    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method static newest(Ljava/lang/String;Ljava/lang/String;Z)Lorg/ichthys/abyss/WelcomeBack$Card;
    .registers 9

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eqz p1, :cond_10

    if-eqz p2, :cond_7

    goto :goto_10

    :cond_7
    invoke-static {p1}, Lorg/ichthys/abyss/WelcomeBack;->record(Ljava/lang/String;)Ljava/util/Map;

    move-result-object p1

    invoke-static {p1, v0}, Lorg/ichthys/abyss/WelcomeBack;->fromRecord(Ljava/util/Map;Z)Lorg/ichthys/abyss/WelcomeBack$Card;

    move-result-object p1

    goto :goto_11

    :cond_10
    :goto_10
    move-object p1, v1

    :goto_11
    if-eqz p0, :cond_46

    const-string p2, "\n"

    invoke-virtual {p0, p2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    array-length p2, p0

    sub-int/2addr p2, v0

    :goto_1b
    if-ltz p2, :cond_46

    aget-object v0, p0, p2

    invoke-static {v0}, Lorg/ichthys/abyss/WelcomeBack;->record(Ljava/lang/String;)Ljava/util/Map;

    move-result-object v0

    if-nez v0, :cond_26

    goto :goto_42

    :cond_26
    if-nez v1, :cond_2d

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lorg/ichthys/abyss/WelcomeBack;->fromRecord(Ljava/util/Map;Z)Lorg/ichthys/abyss/WelcomeBack$Card;

    move-result-object v1

    :cond_2d
    if-eqz p1, :cond_45

    iget-wide v2, p1, Lorg/ichthys/abyss/WelcomeBack$Card;->startMs:J

    const-string v4, "start_ms"

    invoke-interface {v0, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lorg/ichthys/abyss/WelcomeBack;->lng(Ljava/lang/Object;)J

    move-result-wide v4

    invoke-static {v2, v3, v4, v5}, Lorg/ichthys/abyss/BatterySession;->pending(JJ)Z

    move-result v0

    if-nez v0, :cond_42

    goto :goto_45

    :cond_42
    :goto_42
    add-int/lit8 p2, p2, -0x1

    goto :goto_1b

    :cond_45
    :goto_45
    return-object v1

    :cond_46
    return-object p1
.end method

.method private static num(Ljava/lang/Object;)Ljava/lang/Double;
    .registers 3

    instance-of v0, p0, Ljava/lang/Number;

    if-eqz v0, :cond_f

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    return-object p0

    :cond_f
    const/4 p0, 0x0

    return-object p0
.end method

.method private static record(Ljava/lang/String;)Ljava/util/Map;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    :try_start_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lorg/ichthys/abyss/ModJson;->parse(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    instance-of v0, p0, Ljava/util/Map;

    if-eqz v0, :cond_35

    move-object v0, p0

    check-cast v0, Ljava/util/Map;

    const-string v1, "version"

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lorg/ichthys/abyss/WelcomeBack;->lng(Ljava/lang/Object;)J

    move-result-wide v0

    const-wide/16 v2, 0x1

    cmp-long v0, v0, v2

    if-nez v0, :cond_35

    move-object v0, p0

    check-cast v0, Ljava/util/Map;

    const-string v1, "start_ms"

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lorg/ichthys/abyss/WelcomeBack;->lng(Ljava/lang/Object;)J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-lez v0, :cond_35

    check-cast p0, Ljava/util/Map;
    :try_end_34
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_34} :catch_35

    return-object p0

    :catch_35
    :cond_35
    const/4 p0, 0x0

    return-object p0
.end method

.method static tail(Ljava/lang/String;I)Ljava/lang/String;
    .registers 11

    const-string v0, ""

    if-nez p0, :cond_5

    return-object v0

    :cond_5
    const-string v1, "\n"

    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    array-length v3, p0

    add-int/lit8 v3, v3, -0x1

    const/4 v4, 0x0

    move v5, v4

    :goto_15
    if-ltz v3, :cond_5f

    if-ge v5, p1, :cond_5f

    aget-object v6, p0, v3

    invoke-virtual {v6}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_26

    goto :goto_5c

    :cond_26
    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v7

    const/16 v8, 0xa0

    if-le v7, v8, :cond_43

    invoke-virtual {v6, v4, v8}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, "\u2026"

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    :cond_43
    if-lez v5, :cond_47

    move-object v7, v1

    goto :goto_48

    :cond_47
    move-object v7, v0

    :goto_48
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2, v4, v6}, Ljava/lang/StringBuilder;->insert(ILjava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v5, v5, 0x1

    :goto_5c
    add-int/lit8 v3, v3, -0x1

    goto :goto_15

    :cond_5f
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static unexpected(Ljava/lang/String;)Z
    .registers 2

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_18

    const-string v0, "user"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_18

    const-string v0, "guard-hold"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_18

    const/4 p0, 0x1

    return p0

    :cond_18
    const/4 p0, 0x0

    return p0
.end method
