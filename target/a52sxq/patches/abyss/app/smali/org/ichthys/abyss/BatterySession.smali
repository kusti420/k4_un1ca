.class final Lorg/ichthys/abyss/BatterySession;
.super Ljava/lang/Object;


# instance fields
.field final charging:J

.field final clockShift:Z

.field final coarse:Z

.field final crashed:Z

.field final duration:J

.field final mixed:Z

.field final partial:Z

.field private final parts:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "**>;"
        }
    .end annotation
.end field

.field final start:J

.field final total:D

.field final unavailable:Z


# direct methods
.method private constructor <init>(Ljava/util/Map;Z)V
    .registers 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "**>;Z)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "start_ms"

    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lorg/ichthys/abyss/BatterySession;->number(Ljava/lang/Object;)D

    move-result-wide v0

    double-to-long v0, v0

    iput-wide v0, p0, Lorg/ichthys/abyss/BatterySession;->start:J

    const-string v2, "duration_ms"

    invoke-interface {p1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Lorg/ichthys/abyss/BatterySession;->number(Ljava/lang/Object;)D

    move-result-wide v2

    double-to-long v2, v2

    iput-wide v2, p0, Lorg/ichthys/abyss/BatterySession;->duration:J

    const-string v4, "charging_ms"

    invoke-interface {p1, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    invoke-static {v4}, Lorg/ichthys/abyss/BatterySession;->number(Ljava/lang/Object;)D

    move-result-wide v4

    double-to-long v4, v4

    iput-wide v4, p0, Lorg/ichthys/abyss/BatterySession;->charging:J

    const-string v4, "measured_mah"

    invoke-interface {p1, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    invoke-static {v4}, Lorg/ichthys/abyss/BatterySession;->number(Ljava/lang/Object;)D

    move-result-wide v4

    iput-wide v4, p0, Lorg/ichthys/abyss/BatterySession;->total:D

    const-string v4, "measured_source"

    invoke-interface {p1, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    const-string v5, "mixed"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    iput-boolean v5, p0, Lorg/ichthys/abyss/BatterySession;->mixed:Z

    const-string v6, "partial"

    invoke-virtual {v6, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    iput-boolean v6, p0, Lorg/ichthys/abyss/BatterySession;->partial:Z

    const-string v7, "unavailable"

    invoke-virtual {v7, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    iput-boolean v7, p0, Lorg/ichthys/abyss/BatterySession;->unavailable:Z

    const/4 v8, 0x1

    const/4 v9, 0x0

    if-nez v5, :cond_66

    if-nez v6, :cond_66

    if-nez v7, :cond_66

    const-string v5, "charge_counter"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_66

    move v4, v8

    goto :goto_67

    :cond_66
    move v4, v9

    :goto_67
    iput-boolean v4, p0, Lorg/ichthys/abyss/BatterySession;->coarse:Z

    const-string v4, "end_ms"

    invoke-interface {p1, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    invoke-static {v5}, Lorg/ichthys/abyss/BatterySession;->number(Ljava/lang/Object;)D

    move-result-wide v5

    invoke-interface {p1, v4}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_92

    invoke-static {v5, v6}, Ljava/lang/Double;->isFinite(D)Z

    move-result v4

    if-eqz v4, :cond_90

    long-to-double v0, v0

    sub-double/2addr v5, v0

    long-to-double v0, v2

    sub-double/2addr v5, v0

    invoke-static {v5, v6}, Ljava/lang/Math;->abs(D)D

    move-result-wide v0

    const-wide v2, 0x409f400000000000L    # 2000.0

    cmpl-double v0, v0, v2

    if-lez v0, :cond_92

    :cond_90
    move v0, v8

    goto :goto_93

    :cond_92
    move v0, v9

    :goto_93
    iput-boolean v0, p0, Lorg/ichthys/abyss/BatterySession;->clockShift:Z

    if-nez p2, :cond_a7

    const-string p2, "end_reason"

    invoke-interface {p1, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    const-string v0, "crash"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_a6

    goto :goto_a7

    :cond_a6
    move v8, v9

    :cond_a7
    :goto_a7
    iput-boolean v8, p0, Lorg/ichthys/abyss/BatterySession;->crashed:Z

    const-string p2, "parts"

    invoke-interface {p1, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Map;

    iput-object p1, p0, Lorg/ichthys/abyss/BatterySession;->parts:Ljava/util/Map;

    return-void
.end method

.method static hasLedger(Ljava/io/File;)Z
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    :try_start_0
    invoke-virtual {p0}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object p0

    const-class v0, Ljava/nio/file/attribute/BasicFileAttributes;

    sget-object v1, Ljava/nio/file/LinkOption;->NOFOLLOW_LINKS:Ljava/nio/file/LinkOption;

    filled-new-array {v1}, [Ljava/nio/file/LinkOption;

    move-result-object v1

    invoke-static {p0, v0, v1}, Ljava/nio/file/Files;->readAttributes(Ljava/nio/file/Path;Ljava/lang/Class;[Ljava/nio/file/LinkOption;)Ljava/nio/file/attribute/BasicFileAttributes;

    move-result-object p0
    :try_end_10
    .catch Ljava/nio/file/NoSuchFileException; {:try_start_0 .. :try_end_10} :catch_2b

    invoke-interface {p0}, Ljava/nio/file/attribute/BasicFileAttributes;->isRegularFile()Z

    move-result v0

    if-eqz v0, :cond_23

    invoke-interface {p0}, Ljava/nio/file/attribute/BasicFileAttributes;->size()J

    move-result-wide v0

    const-wide/32 v2, 0x400000

    cmp-long p0, v0, v2

    if-gtz p0, :cond_23

    const/4 p0, 0x1

    return p0

    :cond_23
    new-instance p0, Ljava/io/IOException;

    const-string v0, "Invalid ledger"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :catch_2b
    const/4 p0, 0x0

    return p0
.end method

.method private static number(Ljava/lang/Object;)D
    .registers 8

    instance-of v0, p0, Ljava/lang/Number;

    const-wide/high16 v1, 0x7ff8000000000000L    # Double.NaN

    if-eqz v0, :cond_d

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v3

    goto :goto_e

    :cond_d
    move-wide v3, v1

    :goto_e
    invoke-static {v3, v4}, Ljava/lang/Double;->isFinite(D)Z

    move-result p0

    if-eqz p0, :cond_1b

    const-wide/16 v5, 0x0

    cmpl-double p0, v3, v5

    if-ltz p0, :cond_1b

    return-wide v3

    :cond_1b
    return-wide v1
.end method

.method static parse(Ljava/lang/String;)Lorg/ichthys/abyss/BatterySession;
    .registers 2

    const/4 v0, 0x0

    invoke-static {p0, v0}, Lorg/ichthys/abyss/BatterySession;->parse(Ljava/lang/String;Z)Lorg/ichthys/abyss/BatterySession;

    move-result-object p0

    return-object p0
.end method

.method private static parse(Ljava/lang/String;Z)Lorg/ichthys/abyss/BatterySession;
    .registers 11

    const-string v0, "charging_ms"

    const/4 v1, 0x0

    :try_start_3
    invoke-static {p0}, Lorg/ichthys/abyss/ModJson;->parse(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/Map;

    if-eqz p0, :cond_d0

    const-string v2, "version"

    invoke-interface {p0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Lorg/ichthys/abyss/BatterySession;->number(Ljava/lang/Object;)D

    move-result-wide v2

    const-wide/high16 v4, 0x3ff0000000000000L    # 1.0

    cmpl-double v2, v2, v4

    if-nez v2, :cond_d0

    const-string v2, "start_ms"

    invoke-interface {p0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Lorg/ichthys/abyss/BatterySession;->positiveMillis(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_d0

    const-string v2, "duration_ms"

    invoke-interface {p0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Lorg/ichthys/abyss/BatterySession;->positiveMillis(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_35

    goto/16 :goto_d0

    :cond_35
    invoke-interface {p0, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_52

    invoke-interface {p0, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lorg/ichthys/abyss/BatterySession;->number(Ljava/lang/Object;)D

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Double;->isFinite(D)Z

    move-result v0

    if-eqz v0, :cond_51

    invoke-static {v2, v3}, Ljava/lang/Math;->floor(D)D

    move-result-wide v4

    cmpl-double v0, v2, v4

    if-eqz v0, :cond_52

    :cond_51
    return-object v1

    :cond_52
    new-instance v0, Lorg/ichthys/abyss/BatterySession;

    invoke-direct {v0, p0, p1}, Lorg/ichthys/abyss/BatterySession;-><init>(Ljava/util/Map;Z)V

    iget-wide p0, v0, Lorg/ichthys/abyss/BatterySession;->start:J

    const-wide/16 v2, 0x0

    cmp-long p0, p0, v2

    if-lez p0, :cond_d0

    iget-wide p0, v0, Lorg/ichthys/abyss/BatterySession;->charging:J

    iget-wide v2, v0, Lorg/ichthys/abyss/BatterySession;->duration:J

    cmp-long p0, p0, v2

    if-gtz p0, :cond_d0

    iget-wide p0, v0, Lorg/ichthys/abyss/BatterySession;->total:D

    invoke-static {p0, p1}, Ljava/lang/Double;->isFinite(D)Z

    move-result p0

    if-eqz p0, :cond_d0

    iget-object p0, v0, Lorg/ichthys/abyss/BatterySession;->parts:Ljava/util/Map;

    if-eqz p0, :cond_d0

    invoke-interface {p0}, Ljava/util/Map;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_7a

    goto :goto_d0

    :cond_7a
    const-string v2, "screen"

    const-string v3, "cpu"

    const-string v4, "mobile"

    const-string v5, "wifi"

    const-string v6, "bluetooth"

    const-string v7, "audio"

    const-string v8, "standby"

    filled-new-array/range {v2 .. v8}, [Ljava/lang/String;

    move-result-object p0

    const/4 p1, 0x0

    const-wide/16 v2, 0x0

    move-wide v3, v2

    move v2, p1

    :goto_91
    const/4 v5, 0x7

    if-ge p1, v5, :cond_b2

    aget-object v5, p0, p1

    iget-object v6, v0, Lorg/ichthys/abyss/BatterySession;->parts:Ljava/util/Map;

    invoke-interface {v6, v5}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_9f

    goto :goto_af

    :cond_9f
    const-string v6, "mah"

    invoke-virtual {v0, v5, v6}, Lorg/ichthys/abyss/BatterySession;->value(Ljava/lang/String;Ljava/lang/String;)D

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/lang/Double;->isFinite(D)Z

    move-result v7

    if-nez v7, :cond_ac

    return-object v1

    :cond_ac
    add-int/lit8 v2, v2, 0x1

    add-double/2addr v3, v5

    :goto_af
    add-int/lit8 p1, p1, 0x1

    goto :goto_91

    :cond_b2
    if-eqz v2, :cond_d0

    const-wide p0, 0x3f50624dd2f1a9fcL    # 0.001

    if-ne v2, v5, :cond_c8

    iget-wide v5, v0, Lorg/ichthys/abyss/BatterySession;->total:D

    sub-double v5, v3, v5

    invoke-static {v5, v6}, Ljava/lang/Math;->abs(D)D

    move-result-wide v5

    cmpl-double v2, v5, p0

    if-lez v2, :cond_c8

    goto :goto_d0

    :cond_c8
    iget-wide v5, v0, Lorg/ichthys/abyss/BatterySession;->total:D
    :try_end_ca
    .catch Ljava/lang/RuntimeException; {:try_start_3 .. :try_end_ca} :catch_d0

    add-double/2addr v5, p0

    cmpg-double p0, v3, v5

    if-gtz p0, :cond_d0

    return-object v0

    :catch_d0
    :cond_d0
    :goto_d0
    return-object v1
.end method

.method static pending(JJ)Z
    .registers 4

    cmp-long p0, p0, p2

    if-lez p0, :cond_6

    const/4 p0, 0x1

    return p0

    :cond_6
    const/4 p0, 0x0

    return p0
.end method

.method private static positiveMillis(Ljava/lang/Object;)Z
    .registers 5

    invoke-static {p0}, Lorg/ichthys/abyss/BatterySession;->number(Ljava/lang/Object;)D

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmpl-double p0, v0, v2

    if-lez p0, :cond_1a

    const-wide/high16 v2, 0x4340000000000000L    # 9.007199254740992E15

    cmpg-double p0, v0, v2

    if-gez p0, :cond_1a

    invoke-static {v0, v1}, Ljava/lang/Math;->floor(D)D

    move-result-wide v2

    cmpl-double p0, v0, v2

    if-nez p0, :cond_1a

    const/4 p0, 0x1

    return p0

    :cond_1a
    const/4 p0, 0x0

    return p0
.end method

.method static read(Ljava/io/File;Ljava/lang/String;Ljava/util/List;)Z
    .registers 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lorg/ichthys/abyss/BatterySession;",
            ">;)Z"
        }
    .end annotation

    new-instance v0, Ljava/util/TreeMap;

    invoke-direct {v0}, Ljava/util/TreeMap;-><init>()V

    new-instance v1, Ljava/io/File;

    const-string v2, "energy.jsonl"

    invoke-direct {v1, p0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance v2, Ljava/io/File;

    const-string v3, "energy_live.json"

    invoke-direct {v2, p0, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const/4 p0, 0x1

    :try_start_14
    invoke-static {v1}, Lorg/ichthys/abyss/BatterySession;->hasLedger(Ljava/io/File;)Z

    move-result v3

    const/4 v4, 0x0

    if-eqz v3, :cond_58

    invoke-virtual {v1}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v1

    invoke-static {v1}, Ljava/nio/file/Files;->newBufferedReader(Ljava/nio/file/Path;)Ljava/io/BufferedReader;

    move-result-object v1
    :try_end_23
    .catch Ljava/io/IOException; {:try_start_14 .. :try_end_23} :catch_bd
    .catch Ljava/lang/SecurityException; {:try_start_14 .. :try_end_23} :catch_bd

    :cond_23
    :goto_23
    :try_start_23
    invoke-virtual {v1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_46

    invoke-static {v3}, Lorg/ichthys/abyss/BatterySession;->parse(Ljava/lang/String;)Lorg/ichthys/abyss/BatterySession;

    move-result-object v3

    if-nez v3, :cond_31

    :goto_2f
    move v4, p0

    goto :goto_23

    :cond_31
    iget-wide v5, v3, Lorg/ichthys/abyss/BatterySession;->start:J

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-virtual {v0, v5, v3}, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/util/TreeMap;->size()I

    move-result v3

    const/16 v5, 0xc8

    if-le v3, v5, :cond_23

    invoke-virtual {v0}, Ljava/util/TreeMap;->pollFirstEntry()Ljava/util/Map$Entry;
    :try_end_45
    .catchall {:try_start_23 .. :try_end_45} :catchall_4c

    goto :goto_2f

    :cond_46
    if-eqz v1, :cond_58

    :try_start_48
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_4b
    .catch Ljava/io/IOException; {:try_start_48 .. :try_end_4b} :catch_bd
    .catch Ljava/lang/SecurityException; {:try_start_48 .. :try_end_4b} :catch_bd

    goto :goto_58

    :catchall_4c
    move-exception p1

    if-eqz v1, :cond_57

    :try_start_4f
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_52
    .catchall {:try_start_4f .. :try_end_52} :catchall_53

    goto :goto_57

    :catchall_53
    move-exception v1

    :try_start_54
    invoke-virtual {p1, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_57
    :goto_57
    throw p1

    :cond_58
    :goto_58
    const-string v1, "off"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_68

    const-string v1, ""

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_bc

    :cond_68
    invoke-virtual {v2}, Ljava/io/File;->isFile()Z

    move-result p1

    if-eqz p1, :cond_bc

    invoke-virtual {v2}, Ljava/io/File;->length()J

    move-result-wide v5

    const-wide/32 v7, 0x400000

    cmp-long p1, v5, v7

    if-gtz p1, :cond_b4

    new-instance p1, Ljava/lang/String;

    invoke-virtual {v2}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v1

    invoke-static {v1}, Ljava/nio/file/Files;->readAllBytes(Ljava/nio/file/Path;)[B

    move-result-object v1

    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {p1, v1, v2}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-static {p1, p0}, Lorg/ichthys/abyss/BatterySession;->parse(Ljava/lang/String;Z)Lorg/ichthys/abyss/BatterySession;

    move-result-object p1

    if-nez p1, :cond_8f

    goto :goto_bd

    :cond_8f
    iget-wide v1, p1, Lorg/ichthys/abyss/BatterySession;->start:J

    invoke-virtual {v0}, Ljava/util/TreeMap;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_9a

    const-wide/16 v5, 0x0

    goto :goto_a4

    :cond_9a
    invoke-virtual {v0}, Ljava/util/TreeMap;->lastKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Long;

    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    move-result-wide v5

    :goto_a4
    invoke-static {v1, v2, v5, v6}, Lorg/ichthys/abyss/BatterySession;->pending(JJ)Z

    move-result v1

    if-eqz v1, :cond_bc

    iget-wide v1, p1, Lorg/ichthys/abyss/BatterySession;->start:J

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_bc

    :cond_b4
    new-instance p1, Ljava/io/IOException;

    const-string v1, "Oversized snapshot"

    invoke-direct {p1, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_bc
    .catch Ljava/io/IOException; {:try_start_54 .. :try_end_bc} :catch_bd
    .catch Ljava/lang/SecurityException; {:try_start_54 .. :try_end_bc} :catch_bd

    :cond_bc
    :goto_bc
    move p0, v4

    :catch_bd
    :goto_bd
    invoke-virtual {v0}, Ljava/util/TreeMap;->descendingMap()Ljava/util/NavigableMap;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/NavigableMap;->values()Ljava/util/Collection;

    move-result-object p1

    invoke-interface {p2, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    return p0
.end method


# virtual methods
.method split()Z
    .registers 12

    const-string v0, "nr"

    const-string v1, "other"

    const-string v2, "lte"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    const-wide/16 v1, 0x0

    const/4 v3, 0x0

    move-wide v4, v1

    move v6, v3

    :goto_f
    const-string v7, "mobile"

    const/4 v8, 0x3

    if-ge v6, v8, :cond_45

    aget-object v8, v0, v6

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v10, "_ms"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {p0, v7, v9}, Lorg/ichthys/abyss/BatterySession;->value(Ljava/lang/String;Ljava/lang/String;)D

    move-result-wide v9

    add-double/2addr v1, v9

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, "_mah"

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {p0, v7, v8}, Lorg/ichthys/abyss/BatterySession;->value(Ljava/lang/String;Ljava/lang/String;)D

    move-result-wide v7

    add-double/2addr v4, v7

    add-int/lit8 v6, v6, 0x1

    goto :goto_f

    :cond_45
    const-string v0, "ms"

    invoke-virtual {p0, v7, v0}, Lorg/ichthys/abyss/BatterySession;->value(Ljava/lang/String;Ljava/lang/String;)D

    move-result-wide v8

    cmpl-double v0, v1, v8

    if-nez v0, :cond_65

    const-string v0, "mah"

    invoke-virtual {p0, v7, v0}, Lorg/ichthys/abyss/BatterySession;->value(Ljava/lang/String;Ljava/lang/String;)D

    move-result-wide v0

    sub-double/2addr v4, v0

    invoke-static {v4, v5}, Ljava/lang/Math;->abs(D)D

    move-result-wide v0

    const-wide v4, 0x3f50624dd2f1a9fcL    # 0.001

    cmpg-double p0, v0, v4

    if-gez p0, :cond_65

    const/4 p0, 0x1

    return p0

    :cond_65
    return v3
.end method

.method value(Ljava/lang/String;Ljava/lang/String;)D
    .registers 3

    iget-object p0, p0, Lorg/ichthys/abyss/BatterySession;->parts:Ljava/util/Map;

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    instance-of p1, p0, Ljava/util/Map;

    if-eqz p1, :cond_15

    check-cast p0, Ljava/util/Map;

    invoke-interface {p0, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lorg/ichthys/abyss/BatterySession;->number(Ljava/lang/Object;)D

    move-result-wide p0

    return-wide p0

    :cond_15
    const-wide/high16 p0, 0x7ff8000000000000L    # Double.NaN

    return-wide p0
.end method
