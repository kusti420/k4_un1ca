.class final Lorg/ichthys/abyss/Captures;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/ichthys/abyss/Captures$Loaded;,
        Lorg/ichthys/abyss/Captures$Item;
    }
.end annotation


# static fields
.field static final DIR:Ljava/lang/String; = "/data/misc/abyss/out"

.field static final FILE:Ljava/lang/String; = "/data/misc/abyss/out/captures.jsonl"

.field private static final MAX_SHOWN:I = 0x7d0

.field static final OWNER_MUSIC:Ljava/lang/String; = "builtin:music"

.field private static final TAG:Ljava/lang/String; = "AbyssEntry"

.field private static final TMP:Ljava/lang/String; = "/data/misc/abyss/out/captures.jsonl.entry-tmp"


# direct methods
.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static asText(Ljava/util/List;)Ljava/lang/String;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/ichthys/abyss/Captures$Item;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_9
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_20

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/ichthys/abyss/Captures$Item;

    iget-object v1, v1, Lorg/ichthys/abyss/Captures$Item;->line:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0xa

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_9

    :cond_20
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static counts(Ljava/util/List;)Ljava/util/Map;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_9
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1e

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    const/4 v2, 0x0

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_9

    :cond_1e
    new-instance p0, Lorg/ichthys/abyss/Captures$$ExternalSyntheticLambda0;

    invoke-direct {p0, v0}, Lorg/ichthys/abyss/Captures$$ExternalSyntheticLambda0;-><init>(Ljava/util/Map;)V

    invoke-static {p0}, Lorg/ichthys/abyss/Captures;->scan(Ljava/util/function/Supplier;)[B

    return-object v0
.end method

.method static synthetic lambda$counts$0(Ljava/util/Map;)Ljava/util/function/Predicate;
    .registers 2

    new-instance v0, Lorg/ichthys/abyss/Captures$1;

    invoke-direct {v0, p0}, Lorg/ichthys/abyss/Captures$1;-><init>(Ljava/util/Map;)V

    return-object v0
.end method

.method static synthetic lambda$load$0(Ljava/util/function/Supplier;Ljava/util/List;)Ljava/util/function/Predicate;
    .registers 3

    invoke-interface {p0}, Ljava/util/function/Supplier;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/function/Predicate;

    new-instance v0, Lorg/ichthys/abyss/Captures$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0, p1}, Lorg/ichthys/abyss/Captures$$ExternalSyntheticLambda2;-><init>(Ljava/util/function/Predicate;Ljava/util/List;)V

    return-object v0
.end method

.method static synthetic lambda$load$1(Ljava/util/function/Predicate;Ljava/util/List;Lorg/ichthys/abyss/Captures$Item;)Z
    .registers 3

    invoke-interface {p0, p2}, Ljava/util/function/Predicate;->test(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_9

    invoke-interface {p1, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_9
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p0

    const/16 p1, 0x7d0

    if-ge p0, p1, :cond_13

    const/4 p0, 0x1

    return p0

    :cond_13
    const/4 p0, 0x0

    return p0
.end method

.method static load(Ljava/util/function/Supplier;)Lorg/ichthys/abyss/Captures$Loaded;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Supplier<",
            "Ljava/util/function/Predicate<",
            "Lorg/ichthys/abyss/Captures$Item;",
            ">;>;)",
            "Lorg/ichthys/abyss/Captures$Loaded;"
        }
    .end annotation

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    new-instance v1, Lorg/ichthys/abyss/Captures$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, v0}, Lorg/ichthys/abyss/Captures$$ExternalSyntheticLambda1;-><init>(Ljava/util/function/Supplier;Ljava/util/List;)V

    invoke-static {v1}, Lorg/ichthys/abyss/Captures;->scan(Ljava/util/function/Supplier;)[B

    move-result-object p0

    new-instance v1, Lorg/ichthys/abyss/Captures$Loaded;

    const/4 v2, 0x0

    if-nez p0, :cond_16

    new-array v3, v2, [B

    goto :goto_17

    :cond_16
    move-object v3, p0

    :goto_17
    if-nez p0, :cond_1a

    const/4 v2, 0x1

    :cond_1a
    invoke-direct {v1, v3, v0, v2}, Lorg/ichthys/abyss/Captures$Loaded;-><init>([BLjava/util/List;Z)V

    return-object v1
.end method

.method static owner(Ljava/lang/String;Lorg/json/JSONObject;)Ljava/lang/String;
    .registers 8

    const-string v0, "builtin:music"

    const-string v1, ""

    if-eqz p1, :cond_2d

    const-string v2, "module"

    const-string v3, "source"

    filled-new-array {v2, v3}, [Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    :goto_f
    const/4 v4, 0x2

    if-ge v3, v4, :cond_2d

    aget-object v4, v2, v3

    invoke-virtual {p1, v4, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_2a

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_29

    return-object v1

    :cond_29
    return-object v4

    :cond_2a
    add-int/lit8 v3, v3, 0x1

    goto :goto_f

    :cond_2d
    const-string p1, "music"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_36

    return-object v0

    :cond_36
    return-object v1
.end method

.method private static parse(Ljava/lang/String;II)Lorg/ichthys/abyss/Captures$Item;
    .registers 15

    const-string v0, "time_ms"

    const-string v1, ""

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_10

    return-object v3

    :cond_10
    :try_start_10
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p0, "line"

    invoke-virtual {v2, p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_26

    return-object v3

    :cond_26
    invoke-virtual {v2, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_31

    invoke-virtual {v2, v0}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    goto :goto_37

    :cond_31
    const-string p0, "ts"

    invoke-virtual {v2, p0}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    :goto_37
    const-string v0, "kind"

    invoke-virtual {v2, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    new-instance v4, Lorg/ichthys/abyss/Captures$Item;

    invoke-static {p0}, Lorg/ichthys/abyss/Captures;->tsMillis(Ljava/lang/Object;)J

    move-result-wide v9

    const-string p0, "fields"

    invoke-virtual {v2, p0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    invoke-static {v7, p0}, Lorg/ichthys/abyss/Captures;->owner(Ljava/lang/String;Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v11

    move v5, p1

    move v6, p2

    invoke-direct/range {v4 .. v11}, Lorg/ichthys/abyss/Captures$Item;-><init>(IILjava/lang/String;Ljava/lang/String;JLjava/lang/String;)V
    :try_end_52
    .catch Lorg/json/JSONException; {:try_start_10 .. :try_end_52} :catch_53

    return-object v4

    :catch_53
    const-string p0, "AbyssEntry"

    const-string p1, "skipping a broken captures line"

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-object v3
.end method

.method static declared-synchronized remove(Lorg/ichthys/abyss/Captures$Loaded;Ljava/util/List;)Z
    .registers 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/ichthys/abyss/Captures$Loaded;",
            "Ljava/util/List<",
            "Lorg/ichthys/abyss/Captures$Item;",
            ">;)Z"
        }
    .end annotation

    const-class v1, Lorg/ichthys/abyss/Captures;

    monitor-enter v1

    :try_start_3
    iget-boolean v0, p0, Lorg/ichthys/abyss/Captures$Loaded;->error:Z

    const/4 v2, 0x0

    if-nez v0, :cond_dc

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_10

    goto/16 :goto_dc

    :cond_10
    new-instance v0, Ljava/io/File;

    const-string v3, "/data/misc/abyss/out/captures.jsonl"

    invoke-direct {v0, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    new-instance v3, Ljava/io/File;

    const-string v4, "/data/misc/abyss/out/captures.jsonl.entry-tmp"

    invoke-direct {v3, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V
    :try_end_1e
    .catchall {:try_start_3 .. :try_end_1e} :catchall_de

    :try_start_1e
    invoke-virtual {v0}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v4

    invoke-static {v4}, Ljava/nio/file/Files;->readAllBytes(Ljava/nio/file/Path;)[B

    move-result-object v8

    iget-object v4, p0, Lorg/ichthys/abyss/Captures$Loaded;->source:[B

    array-length v7, v4

    array-length v4, v8

    if-lt v4, v7, :cond_c2

    iget-object v5, p0, Lorg/ichthys/abyss/Captures$Loaded;->source:[B

    const/4 v6, 0x0

    const/4 v9, 0x0

    move v10, v7

    invoke-static/range {v5 .. v10}, Ljava/util/Arrays;->equals([BII[BII)Z

    move-result p0

    if-nez p0, :cond_39

    goto/16 :goto_c2

    :cond_39
    array-length p0, v8

    if-le p0, v7, :cond_4b

    if-lez v7, :cond_4b

    add-int/lit8 p0, v7, -0x1

    aget-byte p0, v8, p0
    :try_end_42
    .catch Ljava/io/IOException; {:try_start_1e .. :try_end_42} :catch_ca
    .catch Landroid/system/ErrnoException; {:try_start_1e .. :try_end_42} :catch_ca
    .catch Ljava/lang/SecurityException; {:try_start_1e .. :try_end_42} :catch_ca
    .catchall {:try_start_1e .. :try_end_42} :catchall_c7

    const/16 v4, 0xa

    if-eq p0, v4, :cond_4b

    :try_start_46
    invoke-virtual {v3}, Ljava/io/File;->delete()Z
    :try_end_49
    .catchall {:try_start_46 .. :try_end_49} :catchall_de

    monitor-exit v1

    return v2

    :cond_4b
    :try_start_4b
    new-instance p0, Ljava/io/FileOutputStream;

    invoke-direct {p0, v3}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_50
    .catch Ljava/io/IOException; {:try_start_4b .. :try_end_50} :catch_ca
    .catch Landroid/system/ErrnoException; {:try_start_4b .. :try_end_50} :catch_ca
    .catch Ljava/lang/SecurityException; {:try_start_4b .. :try_end_50} :catch_ca
    .catchall {:try_start_4b .. :try_end_50} :catchall_c7

    :try_start_50
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v4

    const/4 v5, 0x1

    sub-int/2addr v4, v5

    move v6, v2

    :goto_57
    if-ltz v4, :cond_81

    invoke-interface {p1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lorg/ichthys/abyss/Captures$Item;

    iget v10, v9, Lorg/ichthys/abyss/Captures$Item;->start:I

    if-lt v10, v6, :cond_79

    iget v10, v9, Lorg/ichthys/abyss/Captures$Item;->end:I

    iget v11, v9, Lorg/ichthys/abyss/Captures$Item;->start:I

    if-le v10, v11, :cond_79

    iget v10, v9, Lorg/ichthys/abyss/Captures$Item;->end:I

    if-le v10, v7, :cond_6e

    goto :goto_79

    :cond_6e
    iget v10, v9, Lorg/ichthys/abyss/Captures$Item;->start:I

    sub-int/2addr v10, v6

    invoke-virtual {p0, v8, v6, v10}, Ljava/io/FileOutputStream;->write([BII)V

    iget v6, v9, Lorg/ichthys/abyss/Captures$Item;->end:I
    :try_end_76
    .catchall {:try_start_50 .. :try_end_76} :catchall_b6

    add-int/lit8 v4, v4, -0x1

    goto :goto_57

    :cond_79
    :goto_79
    :try_start_79
    invoke-virtual {p0}, Ljava/io/FileOutputStream;->close()V
    :try_end_7c
    .catch Ljava/io/IOException; {:try_start_79 .. :try_end_7c} :catch_ca
    .catch Landroid/system/ErrnoException; {:try_start_79 .. :try_end_7c} :catch_ca
    .catch Ljava/lang/SecurityException; {:try_start_79 .. :try_end_7c} :catch_ca
    .catchall {:try_start_79 .. :try_end_7c} :catchall_c7

    :try_start_7c
    invoke-virtual {v3}, Ljava/io/File;->delete()Z
    :try_end_7f
    .catchall {:try_start_7c .. :try_end_7f} :catchall_de

    monitor-exit v1

    return v2

    :cond_81
    :try_start_81
    array-length p1, v8

    sub-int/2addr p1, v6

    invoke-virtual {p0, v8, v6, p1}, Ljava/io/FileOutputStream;->write([BII)V

    invoke-virtual {p0}, Ljava/io/FileOutputStream;->getFD()Ljava/io/FileDescriptor;

    move-result-object p1

    invoke-virtual {p1}, Ljava/io/FileDescriptor;->sync()V
    :try_end_8d
    .catchall {:try_start_81 .. :try_end_8d} :catchall_b6

    :try_start_8d
    invoke-virtual {p0}, Ljava/io/FileOutputStream;->close()V

    const-string p0, "/data/misc/abyss/out/captures.jsonl.entry-tmp"

    const/16 p1, 0x1b0

    invoke-static {p0, p1}, Landroid/system/Os;->chmod(Ljava/lang/String;I)V

    invoke-virtual {v0}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object p0

    invoke-static {p0}, Ljava/nio/file/Files;->readAllBytes(Ljava/nio/file/Path;)[B

    move-result-object p0

    invoke-static {v8, p0}, Ljava/util/Arrays;->equals([B[B)Z

    move-result p0
    :try_end_a3
    .catch Ljava/io/IOException; {:try_start_8d .. :try_end_a3} :catch_ca
    .catch Landroid/system/ErrnoException; {:try_start_8d .. :try_end_a3} :catch_ca
    .catch Ljava/lang/SecurityException; {:try_start_8d .. :try_end_a3} :catch_ca
    .catchall {:try_start_8d .. :try_end_a3} :catchall_c7

    if-nez p0, :cond_aa

    :try_start_a5
    invoke-virtual {v3}, Ljava/io/File;->delete()Z
    :try_end_a8
    .catchall {:try_start_a5 .. :try_end_a8} :catchall_de

    monitor-exit v1

    return v2

    :cond_aa
    :try_start_aa
    const-string p0, "/data/misc/abyss/out/captures.jsonl.entry-tmp"

    const-string p1, "/data/misc/abyss/out/captures.jsonl"

    invoke-static {p0, p1}, Landroid/system/Os;->rename(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_b1
    .catch Ljava/io/IOException; {:try_start_aa .. :try_end_b1} :catch_ca
    .catch Landroid/system/ErrnoException; {:try_start_aa .. :try_end_b1} :catch_ca
    .catch Ljava/lang/SecurityException; {:try_start_aa .. :try_end_b1} :catch_ca
    .catchall {:try_start_aa .. :try_end_b1} :catchall_c7

    :try_start_b1
    invoke-virtual {v3}, Ljava/io/File;->delete()Z
    :try_end_b4
    .catchall {:try_start_b1 .. :try_end_b4} :catchall_de

    monitor-exit v1

    return v5

    :catchall_b6
    move-exception v0

    move-object p1, v0

    :try_start_b8
    invoke-virtual {p0}, Ljava/io/FileOutputStream;->close()V
    :try_end_bb
    .catchall {:try_start_b8 .. :try_end_bb} :catchall_bc

    goto :goto_c1

    :catchall_bc
    move-exception v0

    move-object p0, v0

    :try_start_be
    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_c1
    throw p1
    :try_end_c2
    .catch Ljava/io/IOException; {:try_start_be .. :try_end_c2} :catch_ca
    .catch Landroid/system/ErrnoException; {:try_start_be .. :try_end_c2} :catch_ca
    .catch Ljava/lang/SecurityException; {:try_start_be .. :try_end_c2} :catch_ca
    .catchall {:try_start_be .. :try_end_c2} :catchall_c7

    :cond_c2
    :goto_c2
    :try_start_c2
    invoke-virtual {v3}, Ljava/io/File;->delete()Z
    :try_end_c5
    .catchall {:try_start_c2 .. :try_end_c5} :catchall_de

    monitor-exit v1

    return v2

    :catchall_c7
    move-exception v0

    move-object p0, v0

    goto :goto_d8

    :catch_ca
    move-exception v0

    move-object p0, v0

    :try_start_cc
    const-string p1, "AbyssEntry"

    const-string v0, "change /data/misc/abyss/out/captures.jsonl"

    invoke-static {p1, v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_d3
    .catchall {:try_start_cc .. :try_end_d3} :catchall_c7

    :try_start_d3
    invoke-virtual {v3}, Ljava/io/File;->delete()Z
    :try_end_d6
    .catchall {:try_start_d3 .. :try_end_d6} :catchall_de

    monitor-exit v1

    return v2

    :goto_d8
    :try_start_d8
    invoke-virtual {v3}, Ljava/io/File;->delete()Z

    throw p0
    :try_end_dc
    .catchall {:try_start_d8 .. :try_end_dc} :catchall_de

    :cond_dc
    :goto_dc
    monitor-exit v1

    return v2

    :catchall_de
    move-exception v0

    move-object p0, v0

    :try_start_e0
    monitor-exit v1
    :try_end_e1
    .catchall {:try_start_e0 .. :try_end_e1} :catchall_de

    throw p0
.end method

.method private static scan(Ljava/util/function/Supplier;)[B
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Supplier<",
            "Ljava/util/function/Predicate<",
            "Lorg/ichthys/abyss/Captures$Item;",
            ">;>;)[B"
        }
    .end annotation

    const-string v0, "AbyssEntry"

    const/4 v1, 0x0

    :try_start_3
    new-instance v2, Ljava/io/File;

    const-string v3, "/data/misc/abyss/out/captures.jsonl"

    invoke-direct {v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v2

    invoke-static {v2}, Ljava/nio/file/Files;->readAllBytes(Ljava/nio/file/Path;)[B

    move-result-object v2
    :try_end_12
    .catch Ljava/nio/file/NoSuchFileException; {:try_start_3 .. :try_end_12} :catch_73
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_12} :catch_6c
    .catch Ljava/lang/SecurityException; {:try_start_3 .. :try_end_12} :catch_6c

    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v3}, Ljava/nio/charset/Charset;->newDecoder()Ljava/nio/charset/CharsetDecoder;

    move-result-object v3

    array-length v4, v2

    :goto_19
    if-lez v4, :cond_6b

    add-int/lit8 v5, v4, -0x1

    aget-byte v5, v2, v5

    const/16 v6, 0xa

    if-ne v5, v6, :cond_26

    add-int/lit8 v5, v4, -0x1

    goto :goto_27

    :cond_26
    move v5, v4

    :goto_27
    const/16 v7, 0xd

    if-lez v5, :cond_33

    add-int/lit8 v8, v5, -0x1

    aget-byte v8, v2, v8

    if-ne v8, v7, :cond_33

    add-int/lit8 v5, v5, -0x1

    :cond_33
    move v8, v5

    :goto_34
    if-lez v8, :cond_41

    add-int/lit8 v9, v8, -0x1

    aget-byte v9, v2, v9

    if-eq v9, v6, :cond_41

    if-eq v9, v7, :cond_41

    add-int/lit8 v8, v8, -0x1

    goto :goto_34

    :cond_41
    sub-int/2addr v5, v8

    :try_start_42
    invoke-static {v2, v8, v5}, Ljava/nio/ByteBuffer;->wrap([BII)Ljava/nio/ByteBuffer;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/nio/charset/CharsetDecoder;->decode(Ljava/nio/ByteBuffer;)Ljava/nio/CharBuffer;

    move-result-object v5

    invoke-virtual {v5}, Ljava/nio/CharBuffer;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5, v8, v4}, Lorg/ichthys/abyss/Captures;->parse(Ljava/lang/String;II)Lorg/ichthys/abyss/Captures$Item;

    move-result-object v4

    if-eqz v4, :cond_69

    if-nez v1, :cond_5d

    invoke-interface {p0}, Ljava/util/function/Supplier;->get()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/function/Predicate;

    move-object v1, v5

    :cond_5d
    invoke-interface {v1, v4}, Ljava/util/function/Predicate;->test(Ljava/lang/Object;)Z

    move-result v4
    :try_end_61
    .catch Ljava/nio/charset/CharacterCodingException; {:try_start_42 .. :try_end_61} :catch_64

    if-nez v4, :cond_69

    goto :goto_6b

    :catch_64
    const-string v4, "skipping an invalid UTF-8 capture line"

    invoke-static {v0, v4}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_69
    move v4, v8

    goto :goto_19

    :cond_6b
    :goto_6b
    return-object v2

    :catch_6c
    move-exception p0

    const-string v2, "read /data/misc/abyss/out/captures.jsonl"

    invoke-static {v0, v2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-object v1

    :catch_73
    const/4 p0, 0x0

    new-array p0, p0, [B

    return-object p0
.end method

.method static tsMillis(Ljava/lang/Object;)J
    .registers 8

    instance-of v0, p0, Ljava/lang/Number;

    const-wide/16 v1, 0x0

    if-eqz v0, :cond_d

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v3

    goto :goto_1b

    :cond_d
    instance-of v0, p0, Ljava/lang/String;

    if-eqz v0, :cond_35

    :try_start_11
    check-cast p0, Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v3
    :try_end_1b
    .catch Ljava/lang/NumberFormatException; {:try_start_11 .. :try_end_1b} :catch_35

    :goto_1b
    const-wide/16 v5, 0x0

    cmpl-double p0, v3, v5

    if-gtz p0, :cond_22

    return-wide v1

    :cond_22
    const-wide v0, 0x42374876e8000000L    # 1.0E11

    cmpg-double p0, v3, v0

    if-gez p0, :cond_33

    const-wide v0, 0x408f400000000000L    # 1000.0

    mul-double/2addr v3, v0

    double-to-long v0, v3

    return-wide v0

    :cond_33
    double-to-long v0, v3

    return-wide v0

    :catch_35
    :cond_35
    return-wide v1
.end method
