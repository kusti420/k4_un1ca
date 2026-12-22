.class final Lorg/ichthys/abyss/WelcomeBack;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/ichthys/abyss/WelcomeBack$Card;,
        Lorg/ichthys/abyss/WelcomeBack$NoPace;
    }
.end annotation


# static fields
.field static final LAST_LEAVE:Ljava/lang/String; = "/data/misc/abyss/last_leave"

.field static final LEDGER:Ljava/lang/String; = "/data/misc/abyss/out/energy.jsonl"

.field static final LIVE:Ljava/lang/String; = "/data/misc/abyss/out/energy_live.json"

.field static final LOG_TAIL_LINES:I = 0x6

.field static final MIN_COMPARE_MAH:D = 9.0

.field static final MIN_COMPARE_MS:J = 0x927c0L

.field static final MIN_MODE_SHARE:D = 0.7

.field static final SAFE:Ljava/lang/String; = "/data/misc/abyss/out/safe.json"

.field static final SAFE_AFTER:I = 0x2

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

    const p1, 0x7f040104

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

    const p2, 0x7f040102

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

    const p2, 0x7f0400fe

    invoke-virtual {p0, p2, p1}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static fromRecord(Ljava/util/Map;Z)Lorg/ichthys/abyss/WelcomeBack$Card;
    .registers 12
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

    if-eqz p0, :cond_198

    const-string v1, "version"

    invoke-interface {p0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lorg/ichthys/abyss/WelcomeBack;->lng(Ljava/lang/Object;)J

    move-result-wide v1

    const-wide/16 v3, 0x1

    cmp-long v1, v1, v3

    if-eqz v1, :cond_15

    goto/16 :goto_198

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

    if-nez v2, :cond_8b

    move-object p1, v0

    goto :goto_98

    :cond_8b
    invoke-virtual {v2}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Math;->round(D)J

    move-result-wide v2

    long-to-int p1, v2

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    :goto_98
    iput-object p1, v1, Lorg/ichthys/abyss/WelcomeBack$Card;->levelEnd:Ljava/lang/Integer;

    const-string p1, "measured_mah"

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lorg/ichthys/abyss/WelcomeBack;->num(Ljava/lang/Object;)Ljava/lang/Double;

    move-result-object p1

    iput-object p1, v1, Lorg/ichthys/abyss/WelcomeBack$Card;->measuredMah:Ljava/lang/Double;

    const-string p1, "estimate"

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    instance-of v2, p1, Ljava/util/Map;

    if-eqz v2, :cond_fd

    check-cast p1, Ljava/util/Map;

    const-string v2, "first"

    invoke-interface {p1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    instance-of v2, p1, Ljava/util/Map;

    if-eqz v2, :cond_fd

    check-cast p1, Ljava/util/Map;

    const-string v2, "hours"

    invoke-interface {p1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Lorg/ichthys/abyss/WelcomeBack;->num(Ljava/lang/Object;)Ljava/lang/Double;

    move-result-object v2

    iput-object v2, v1, Lorg/ichthys/abyss/WelcomeBack$Card;->estHours:Ljava/lang/Double;

    const-string v2, "hours_lo"

    invoke-interface {p1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Lorg/ichthys/abyss/WelcomeBack;->num(Ljava/lang/Object;)Ljava/lang/Double;

    move-result-object v2

    iput-object v2, v1, Lorg/ichthys/abyss/WelcomeBack$Card;->estLo:Ljava/lang/Double;

    const-string v2, "hours_hi"

    invoke-interface {p1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Lorg/ichthys/abyss/WelcomeBack;->num(Ljava/lang/Object;)Ljava/lang/Double;

    move-result-object v2

    iput-object v2, v1, Lorg/ichthys/abyss/WelcomeBack$Card;->estHi:Ljava/lang/Double;

    const-string v2, "ma"

    invoke-interface {p1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Lorg/ichthys/abyss/WelcomeBack;->num(Ljava/lang/Object;)Ljava/lang/Double;

    move-result-object v2

    iput-object v2, v1, Lorg/ichthys/abyss/WelcomeBack$Card;->estMa:Ljava/lang/Double;

    const-string v2, "mode"

    invoke-interface {p1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    instance-of v2, p1, Ljava/lang/String;

    if-eqz v2, :cond_fb

    move-object v0, p1

    check-cast v0, Ljava/lang/String;

    :cond_fb
    iput-object v0, v1, Lorg/ichthys/abyss/WelcomeBack$Card;->estMode:Ljava/lang/String;

    :cond_fd
    iget-wide v2, v1, Lorg/ichthys/abyss/WelcomeBack$Card;->durationMs:J

    iget-wide v4, v1, Lorg/ichthys/abyss/WelcomeBack$Card;->chargingMs:J

    sub-long/2addr v2, v4

    iget-object p1, v1, Lorg/ichthys/abyss/WelcomeBack$Card;->estHours:Ljava/lang/Double;

    if-eqz p1, :cond_197

    iget-object p1, v1, Lorg/ichthys/abyss/WelcomeBack$Card;->estMa:Ljava/lang/Double;

    if-eqz p1, :cond_197

    iget-object p1, v1, Lorg/ichthys/abyss/WelcomeBack$Card;->estMa:Ljava/lang/Double;

    invoke-virtual {p1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v4

    const-wide/16 v6, 0x0

    cmpg-double p1, v4, v6

    if-gtz p1, :cond_118

    goto/16 :goto_197

    :cond_118
    iget-object p1, v1, Lorg/ichthys/abyss/WelcomeBack$Card;->measuredMah:Ljava/lang/Double;

    if-eqz p1, :cond_193

    iget-object p1, v1, Lorg/ichthys/abyss/WelcomeBack$Card;->measuredMah:Ljava/lang/Double;

    invoke-virtual {p1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v4

    const-wide/high16 v8, 0x4022000000000000L    # 9.0

    cmpg-double p1, v4, v8

    if-ltz p1, :cond_193

    const-wide/32 v4, 0x927c0

    cmp-long p1, v2, v4

    if-gez p1, :cond_130

    goto :goto_193

    :cond_130
    const-string p1, "modes"

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    instance-of p1, p0, Ljava/util/Map;

    if-eqz p1, :cond_14b

    iget-object p1, v1, Lorg/ichthys/abyss/WelcomeBack$Card;->estMode:Ljava/lang/String;

    if-eqz p1, :cond_14b

    check-cast p0, Ljava/util/Map;

    iget-object p1, v1, Lorg/ichthys/abyss/WelcomeBack$Card;->estMode:Ljava/lang/String;

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lorg/ichthys/abyss/WelcomeBack;->lng(Ljava/lang/Object;)J

    move-result-wide p0

    goto :goto_14d

    :cond_14b
    const-wide/16 p0, 0x0

    :goto_14d
    iget-object v0, v1, Lorg/ichthys/abyss/WelcomeBack$Card;->estMode:Ljava/lang/String;

    if-eqz v0, :cond_18e

    iget-object v0, v1, Lorg/ichthys/abyss/WelcomeBack$Card;->estMode:Ljava/lang/String;

    const-string v4, "idle"

    invoke-virtual {v0, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_18e

    long-to-double p0, p0

    long-to-double v2, v2

    const-wide v4, 0x3fe6666666666666L    # 0.7

    mul-double/2addr v4, v2

    cmpg-double p0, p0, v4

    if-gez p0, :cond_168

    goto :goto_18e

    :cond_168
    iget-object p0, v1, Lorg/ichthys/abyss/WelcomeBack$Card;->measuredMah:Ljava/lang/Double;

    invoke-virtual {p0}, Ljava/lang/Double;->doubleValue()D

    move-result-wide p0

    const-wide v4, 0x414b774000000000L    # 3600000.0

    div-double/2addr v2, v4

    div-double/2addr p0, v2

    cmpl-double v0, p0, v6

    if-lez v0, :cond_197

    iget-object v0, v1, Lorg/ichthys/abyss/WelcomeBack$Card;->estHours:Ljava/lang/Double;

    invoke-virtual {v0}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v2

    iget-object v0, v1, Lorg/ichthys/abyss/WelcomeBack$Card;->estMa:Ljava/lang/Double;

    invoke-virtual {v0}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v4

    mul-double/2addr v2, v4

    div-double/2addr v2, p0

    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    iput-object p0, v1, Lorg/ichthys/abyss/WelcomeBack$Card;->paceHours:Ljava/lang/Double;

    return-object v1

    :cond_18e
    :goto_18e
    sget-object p0, Lorg/ichthys/abyss/WelcomeBack$NoPace;->MIXED:Lorg/ichthys/abyss/WelcomeBack$NoPace;

    iput-object p0, v1, Lorg/ichthys/abyss/WelcomeBack$Card;->noPace:Lorg/ichthys/abyss/WelcomeBack$NoPace;

    return-object v1

    :cond_193
    :goto_193
    sget-object p0, Lorg/ichthys/abyss/WelcomeBack$NoPace;->SHORT:Lorg/ichthys/abyss/WelcomeBack$NoPace;

    iput-object p0, v1, Lorg/ichthys/abyss/WelcomeBack$Card;->noPace:Lorg/ichthys/abyss/WelcomeBack$NoPace;

    :cond_197
    :goto_197
    return-object v1

    :cond_198
    :goto_198
    return-object v0
.end method

.method static hours(Landroid/content/Context;D)Ljava/lang/String;
    .registers 5

    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    cmpl-double v0, p1, v0

    if-ltz v0, :cond_1a

    invoke-static {p1, p2}, Ljava/lang/Math;->round(D)J

    move-result-wide p1

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const p2, 0x7f0400ff

    invoke-virtual {p0, p2, p1}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1a
    const-wide/high16 v0, 0x404e000000000000L    # 60.0

    mul-double/2addr p1, v0

    invoke-static {p1, p2}, Ljava/lang/Math;->round(D)J

    move-result-wide p1

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const p2, 0x7f040102

    invoke-virtual {p0, p2, p1}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static inside(Lorg/ichthys/abyss/WelcomeBack$Card;)Ljava/lang/Boolean;
    .registers 5

    iget-object v0, p0, Lorg/ichthys/abyss/WelcomeBack$Card;->paceHours:Ljava/lang/Double;

    if-eqz v0, :cond_35

    iget-object v0, p0, Lorg/ichthys/abyss/WelcomeBack$Card;->estLo:Ljava/lang/Double;

    if-eqz v0, :cond_35

    iget-object v0, p0, Lorg/ichthys/abyss/WelcomeBack$Card;->estHi:Ljava/lang/Double;

    if-nez v0, :cond_d

    goto :goto_35

    :cond_d
    iget-object v0, p0, Lorg/ichthys/abyss/WelcomeBack$Card;->paceHours:Ljava/lang/Double;

    invoke-virtual {v0}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v0

    iget-object v2, p0, Lorg/ichthys/abyss/WelcomeBack$Card;->estLo:Ljava/lang/Double;

    invoke-virtual {v2}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v2

    cmpl-double v0, v0, v2

    if-ltz v0, :cond_2f

    iget-object v0, p0, Lorg/ichthys/abyss/WelcomeBack$Card;->paceHours:Ljava/lang/Double;

    invoke-virtual {v0}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v0

    iget-object p0, p0, Lorg/ichthys/abyss/WelcomeBack$Card;->estHi:Ljava/lang/Double;

    invoke-virtual {p0}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v2

    cmpg-double p0, v0, v2

    if-gtz p0, :cond_2f

    const/4 p0, 0x1

    goto :goto_30

    :cond_2f
    const/4 p0, 0x0

    :goto_30
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0

    :cond_35
    :goto_35
    const/4 p0, 0x0

    return-object p0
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

.method static modeLabel(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    if-eqz p1, :cond_6b

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_9

    goto :goto_6b

    :cond_9
    const-string v0, "idle"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_19

    const p1, 0x7f040100

    invoke-virtual {p0, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_19
    const-string v0, "/"

    const/4 v1, 0x2

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    aget-object v1, p1, v0

    const-string v2, "jack"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_33

    const v0, 0x7f040101

    :goto_2e
    invoke-virtual {p0, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_50

    :cond_33
    aget-object v1, p1, v0

    const-string v2, "usb"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_41

    const v0, 0x7f040105

    goto :goto_2e

    :cond_41
    aget-object v1, p1, v0

    const-string v2, "bt"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4e

    const-string v0, "Bluetooth"

    goto :goto_50

    :cond_4e
    aget-object v0, p1, v0

    :goto_50
    array-length v1, p1

    const/4 v2, 0x1

    if-le v1, v2, :cond_6a

    aget-object p1, p1, v2

    const-string v1, "stream"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_6a

    const p1, 0x7f040103

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_6a
    return-object v0

    :cond_6b
    :goto_6b
    const/4 p0, 0x0

    return-object p0
.end method

.method static musicOnlyNext(Ljava/lang/String;Z)Z
    .registers 8

    const/4 v0, 0x0

    if-eqz p0, :cond_47

    if-eqz p1, :cond_6

    goto :goto_47

    :cond_6
    :try_start_6
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lorg/ichthys/abyss/ModJson;->parse(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    instance-of p1, p0, Ljava/util/Map;

    if-nez p1, :cond_13

    return v0

    :cond_13
    check-cast p0, Ljava/util/Map;

    const-string p1, "v"

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lorg/ichthys/abyss/WelcomeBack;->lng(Ljava/lang/Object;)J

    move-result-wide v1

    const-wide/16 v3, 0x1

    cmp-long p1, v1, v3

    if-eqz p1, :cond_26

    return v0

    :cond_26
    const-string p1, "crashes"

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lorg/ichthys/abyss/WelcomeBack;->lng(Ljava/lang/Object;)J

    move-result-wide v1

    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const-string v5, "running"

    invoke-interface {p0, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result p0
    :try_end_3c
    .catch Ljava/lang/RuntimeException; {:try_start_6 .. :try_end_3c} :catch_47

    if-eqz p0, :cond_3f

    add-long/2addr v1, v3

    :cond_3f
    const-wide/16 p0, 0x2

    cmp-long p0, v1, p0

    if-ltz p0, :cond_47

    const/4 p0, 0x1

    return p0

    :catch_47
    :cond_47
    :goto_47
    return v0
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
