.class final Lcom/android/systemui/k4/K4Persist;
.super Ljava/lang/Object;
.source "K4Persist.java"


# static fields
.field private static final BOOT:Ljava/util/regex/Pattern;

.field static final EXPORT:I = 0xf000

.field private static final LINE:Ljava/util/regex/Pattern;

.field static final RESTORE:I = 0x8000

.field private static final SAME_START_S:J = 0x78L

.field static final SEGMENT:I = 0x80000

.field static final SYNC_MS:J = 0x7530L


# instance fields
.field private final DISK:Ljava/lang/Object;

.field private final dir:Ljava/io/File;

.field dropped:I

.field failures:I

.field private lastSync:J

.field private final pending:Ljava/lang/StringBuilder;

.field private ready:Z

.field private final segment:I

.field syncs:I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 24
    const-string v0, "[0-9]{1,16}\t[a-z0-9_]{1,40}\t[a-z0-9_]{1,40}\tunknown"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/android/systemui/k4/K4Persist;->LINE:Ljava/util/regex/Pattern;

    .line 25
    const-string v0, "([0-9a-f-]{1,40}|unknown) [0-9]{1,12}"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/android/systemui/k4/K4Persist;->BOOT:Ljava/util/regex/Pattern;

    return-void
.end method

.method constructor <init>(Ljava/io/File;)V
    .registers 3

    .line 39
    const/high16 v0, 0x80000

    invoke-direct {p0, p1, v0}, Lcom/android/systemui/k4/K4Persist;-><init>(Ljava/io/File;I)V

    return-void
.end method

.method constructor <init>(Ljava/io/File;I)V
    .registers 5

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 31
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iput-object v0, p0, Lcom/android/systemui/k4/K4Persist;->pending:Ljava/lang/StringBuilder;

    .line 32
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/android/systemui/k4/K4Persist;->DISK:Ljava/lang/Object;

    .line 34
    const-wide/high16 v0, -0x4000000000000000L    # -2.0

    iput-wide v0, p0, Lcom/android/systemui/k4/K4Persist;->lastSync:J

    .line 40
    iput-object p1, p0, Lcom/android/systemui/k4/K4Persist;->dir:Ljava/io/File;

    iput p2, p0, Lcom/android/systemui/k4/K4Persist;->segment:I

    return-void
.end method

.method static bootId()Ljava/lang/String;
    .registers 7

    .line 244
    const-string v0, "unknown"

    :try_start_2
    new-instance v1, Ljava/io/FileInputStream;

    const-string v2, "/proc/sys/kernel/random/boot_id"

    invoke-direct {v1, v2}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V
    :try_end_9
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_9} :catch_3a
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_9} :catch_3a

    .line 245
    const/16 v2, 0x40

    :try_start_b
    new-array v2, v2, [B

    .line 246
    invoke-virtual {v1, v2}, Ljava/io/FileInputStream;->read([B)I

    move-result v3

    .line 247
    if-gtz v3, :cond_16

    const-string v2, ""

    goto :goto_22

    :cond_16
    new-instance v4, Ljava/lang/String;

    sget-object v5, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    const/4 v6, 0x0

    invoke-direct {v4, v2, v6, v3, v5}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    .line 248
    :goto_22
    const-string v3, "[0-9a-f-]{1,40}"

    invoke-virtual {v2, v3}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v3
    :try_end_28
    .catchall {:try_start_b .. :try_end_28} :catchall_30

    if-eqz v3, :cond_2b

    goto :goto_2c

    :cond_2b
    move-object v2, v0

    .line 249
    :goto_2c
    :try_start_2c
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V
    :try_end_2f
    .catch Ljava/io/IOException; {:try_start_2c .. :try_end_2f} :catch_3a
    .catch Ljava/lang/RuntimeException; {:try_start_2c .. :try_end_2f} :catch_3a

    .line 248
    return-object v2

    .line 244
    :catchall_30
    move-exception v2

    :try_start_31
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V
    :try_end_34
    .catchall {:try_start_31 .. :try_end_34} :catchall_35

    goto :goto_39

    :catchall_35
    move-exception v1

    :try_start_36
    invoke-virtual {v2, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_39
    throw v2
    :try_end_3a
    .catch Ljava/io/IOException; {:try_start_36 .. :try_end_3a} :catch_3a
    .catch Ljava/lang/RuntimeException; {:try_start_36 .. :try_end_3a} :catch_3a

    .line 249
    :catch_3a
    move-exception v1

    .line 250
    return-object v0
.end method

.method private clearLocked()V
    .registers 10

    .line 192
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/systemui/k4/K4Persist;->ready:Z

    .line 193
    iput v0, p0, Lcom/android/systemui/k4/K4Persist;->dropped:I

    iput v0, p0, Lcom/android/systemui/k4/K4Persist;->failures:I

    .line 194
    const-string v7, "boot.prev"

    const-string v8, "boot.tmp"

    const-string v1, "boot.next"

    const-string v2, "cur.0"

    const-string v3, "cur.1"

    const-string v4, "prev.0"

    const-string v5, "prev.1"

    const-string v6, "boot"

    filled-new-array/range {v1 .. v8}, [Ljava/lang/String;

    move-result-object v1

    :goto_1b
    const/16 v2, 0x8

    if-ge v0, v2, :cond_2b

    aget-object v2, v1, v0

    invoke-direct {p0, v2}, Lcom/android/systemui/k4/K4Persist;->f(Ljava/lang/String;)Ljava/io/File;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    add-int/lit8 v0, v0, 0x1

    goto :goto_1b

    .line 195
    :cond_2b
    return-void
.end method

.method private static complete(Ljava/lang/String;I)Ljava/lang/String;
    .registers 4

    .line 220
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0xa

    if-le v0, p1, :cond_f

    invoke-virtual {p0, v1}, Ljava/lang/String;->indexOf(I)I

    move-result p1

    add-int/lit8 p1, p1, 0x1

    goto :goto_10

    :cond_f
    const/4 p1, 0x0

    .line 221
    :goto_10
    invoke-virtual {p0, v1}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {p0, p1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private f(Ljava/lang/String;)Ljava/io/File;
    .registers 4

    .line 42
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/android/systemui/k4/K4Persist;->dir:Ljava/io/File;

    invoke-direct {v0, v1, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method private finishRotation()V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 92
    sget-object v0, Lcom/android/systemui/k4/K4Persist;->BOOT:Ljava/util/regex/Pattern;

    const-string v1, "boot.next"

    invoke-direct {p0, v1}, Lcom/android/systemui/k4/K4Persist;->f(Ljava/lang/String;)Ljava/io/File;

    move-result-object v2

    const/16 v3, 0x80

    invoke-static {v2, v3}, Lcom/android/systemui/k4/K4Persist;->read(Ljava/io/File;I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/regex/Matcher;->matches()Z

    move-result v0

    if-eqz v0, :cond_85

    .line 93
    const-string v0, ".0"

    const-string v2, ".1"

    filled-new-array {v0, v2}, [Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x0

    :goto_21
    const/4 v3, 0x2

    if-ge v2, v3, :cond_60

    aget-object v3, v0, v2

    .line 94
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "cur"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v4}, Lcom/android/systemui/k4/K4Persist;->f(Ljava/lang/String;)Ljava/io/File;

    move-result-object v4

    .line 95
    invoke-virtual {v4}, Ljava/io/File;->exists()Z

    move-result v5

    if-eqz v5, :cond_5d

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "prev"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3}, Lcom/android/systemui/k4/K4Persist;->f(Ljava/lang/String;)Ljava/io/File;

    move-result-object v3

    invoke-static {v4, v3}, Lcom/android/systemui/k4/K4Persist;->move(Ljava/io/File;Ljava/io/File;)V

    .line 93
    :cond_5d
    add-int/lit8 v2, v2, 0x1

    goto :goto_21

    .line 97
    :cond_60
    const-string v0, "boot"

    invoke-direct {p0, v0}, Lcom/android/systemui/k4/K4Persist;->f(Ljava/lang/String;)Ljava/io/File;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_79

    invoke-direct {p0, v0}, Lcom/android/systemui/k4/K4Persist;->f(Ljava/lang/String;)Ljava/io/File;

    move-result-object v2

    const-string v3, "boot.prev"

    invoke-direct {p0, v3}, Lcom/android/systemui/k4/K4Persist;->f(Ljava/lang/String;)Ljava/io/File;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/android/systemui/k4/K4Persist;->move(Ljava/io/File;Ljava/io/File;)V

    .line 98
    :cond_79
    invoke-direct {p0, v1}, Lcom/android/systemui/k4/K4Persist;->f(Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    invoke-direct {p0, v0}, Lcom/android/systemui/k4/K4Persist;->f(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/android/systemui/k4/K4Persist;->move(Ljava/io/File;Ljava/io/File;)V

    .line 99
    return-void

    .line 92
    :cond_85
    new-instance v0, Ljava/io/IOException;

    const-string v1, "invalid pending header"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static move(Ljava/io/File;Ljava/io/File;)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 88
    invoke-virtual {p0, p1}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result p0

    if-eqz p0, :cond_7

    .line 89
    return-void

    .line 88
    :cond_7
    new-instance p0, Ljava/io/IOException;

    const-string p1, "rotation failed"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private openLocked(Ljava/lang/String;J)Ljava/lang/String;
    .registers 21

    .line 53
    move-object/from16 v1, p0

    move-object/from16 v0, p1

    move-wide/from16 v2, p2

    const-string v4, "boot.prev"

    const-string v5, "boot.tmp"

    const-string v6, "boot"

    const-string v7, "boot.next"

    const/4 v8, 0x0

    iput-boolean v8, v1, Lcom/android/systemui/k4/K4Persist;->ready:Z

    .line 55
    const/4 v9, 0x1

    :try_start_12
    iget-object v10, v1, Lcom/android/systemui/k4/K4Persist;->dir:Ljava/io/File;

    invoke-virtual {v10}, Ljava/io/File;->isDirectory()Z

    move-result v10

    if-nez v10, :cond_2b

    iget-object v10, v1, Lcom/android/systemui/k4/K4Persist;->dir:Ljava/io/File;

    invoke-virtual {v10}, Ljava/io/File;->mkdirs()Z

    move-result v10

    if-eqz v10, :cond_23

    goto :goto_2b

    :cond_23
    new-instance v0, Ljava/io/IOException;

    const-string v2, "no directory"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 56
    :cond_2b
    :goto_2b
    invoke-direct {v1, v7}, Lcom/android/systemui/k4/K4Persist;->f(Ljava/lang/String;)Ljava/io/File;

    move-result-object v10

    invoke-virtual {v10}, Ljava/io/File;->exists()Z

    move-result v10

    if-eqz v10, :cond_38

    invoke-direct {v1}, Lcom/android/systemui/k4/K4Persist;->finishRotation()V

    .line 57
    :cond_38
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, " "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    .line 58
    invoke-direct {v1, v6}, Lcom/android/systemui/k4/K4Persist;->f(Ljava/lang/String;)Ljava/io/File;

    move-result-object v11

    const/16 v12, 0x80

    invoke-static {v11, v12}, Lcom/android/systemui/k4/K4Persist;->read(Ljava/io/File;I)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v11

    .line 59
    invoke-static {v11, v0, v2, v3}, Lcom/android/systemui/k4/K4Persist;->same(Ljava/lang/String;Ljava/lang/String;J)Z

    move-result v0
    :try_end_61
    .catch Ljava/io/IOException; {:try_start_12 .. :try_end_61} :catch_137
    .catch Ljava/lang/RuntimeException; {:try_start_12 .. :try_end_61} :catch_137

    const-string v2, "cur"

    if-eqz v0, :cond_6f

    .line 60
    :try_start_65
    iput-boolean v9, v1, Lcom/android/systemui/k4/K4Persist;->ready:Z

    .line 61
    const v0, 0x8000

    invoke-direct {v1, v2, v0}, Lcom/android/systemui/k4/K4Persist;->tail(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 63
    :cond_6f
    const-string v11, "cur.0"

    const-string v12, "cur.1"

    const-string v13, "prev.0"

    const-string v14, "prev.1"

    const-string v15, "boot"

    const-string v16, "boot.prev"

    filled-new-array/range {v11 .. v16}, [Ljava/lang/String;

    move-result-object v0

    move v3, v8

    :goto_80
    const/4 v11, 0x6

    if-ge v3, v11, :cond_a1

    aget-object v11, v0, v3

    .line 64
    invoke-direct {v1, v11}, Lcom/android/systemui/k4/K4Persist;->f(Ljava/lang/String;)Ljava/io/File;

    move-result-object v11

    .line 65
    invoke-virtual {v11}, Ljava/io/File;->exists()Z

    move-result v12

    if-eqz v12, :cond_9e

    invoke-virtual {v11}, Ljava/io/File;->isFile()Z

    move-result v11

    if-eqz v11, :cond_96

    goto :goto_9e

    :cond_96
    new-instance v0, Ljava/io/IOException;

    const-string v2, "invalid segment"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 63
    :cond_9e
    :goto_9e
    add-int/lit8 v3, v3, 0x1

    goto :goto_80

    .line 67
    :cond_a1
    invoke-direct {v1, v5}, Lcom/android/systemui/k4/K4Persist;->f(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    invoke-static {v0, v10, v8}, Lcom/android/systemui/k4/K4Persist;->write(Ljava/io/File;Ljava/lang/String;Z)V

    .line 70
    const-string v0, ".0"

    const-string v3, ".1"

    filled-new-array {v0, v3}, [Ljava/lang/String;

    move-result-object v0

    :goto_b0
    const/4 v3, 0x2

    if-ge v8, v3, :cond_ff

    aget-object v3, v0, v8

    .line 71
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "prev"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-direct {v1, v10}, Lcom/android/systemui/k4/K4Persist;->f(Ljava/lang/String;)Ljava/io/File;

    move-result-object v10

    .line 72
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v3}, Lcom/android/systemui/k4/K4Persist;->f(Ljava/lang/String;)Ljava/io/File;

    move-result-object v3

    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v3

    if-nez v3, :cond_fc

    invoke-virtual {v10}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_fc

    invoke-virtual {v10}, Ljava/io/File;->delete()Z

    move-result v3

    if-eqz v3, :cond_f4

    goto :goto_fc

    .line 73
    :cond_f4
    new-instance v0, Ljava/io/IOException;

    const-string v2, "stale segment"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 70
    :cond_fc
    :goto_fc
    add-int/lit8 v8, v8, 0x1

    goto :goto_b0

    .line 75
    :cond_ff
    invoke-direct {v1, v6}, Lcom/android/systemui/k4/K4Persist;->f(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_126

    invoke-direct {v1, v4}, Lcom/android/systemui/k4/K4Persist;->f(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_126

    invoke-direct {v1, v4}, Lcom/android/systemui/k4/K4Persist;->f(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    move-result v0

    if-eqz v0, :cond_11e

    goto :goto_126

    .line 76
    :cond_11e
    new-instance v0, Ljava/io/IOException;

    const-string v2, "stale header"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 77
    :cond_126
    :goto_126
    invoke-direct {v1, v5}, Lcom/android/systemui/k4/K4Persist;->f(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    invoke-direct {v1, v7}, Lcom/android/systemui/k4/K4Persist;->f(Ljava/lang/String;)Ljava/io/File;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/android/systemui/k4/K4Persist;->move(Ljava/io/File;Ljava/io/File;)V

    .line 78
    invoke-direct {v1}, Lcom/android/systemui/k4/K4Persist;->finishRotation()V

    .line 79
    iput-boolean v9, v1, Lcom/android/systemui/k4/K4Persist;->ready:Z
    :try_end_136
    .catch Ljava/io/IOException; {:try_start_65 .. :try_end_136} :catch_137
    .catch Ljava/lang/RuntimeException; {:try_start_65 .. :try_end_136} :catch_137

    .line 82
    goto :goto_13d

    .line 80
    :catch_137
    move-exception v0

    .line 81
    iget v0, v1, Lcom/android/systemui/k4/K4Persist;->failures:I

    add-int/2addr v0, v9

    iput v0, v1, Lcom/android/systemui/k4/K4Persist;->failures:I

    .line 83
    :goto_13d
    const-string v0, ""

    return-object v0
.end method

.method private previousStartLocked()J
    .registers 7

    .line 177
    const-wide/16 v0, -0x1

    :try_start_2
    const-string v2, "boot.prev"

    invoke-direct {p0, v2}, Lcom/android/systemui/k4/K4Persist;->f(Ljava/lang/String;)Ljava/io/File;

    move-result-object v2

    const/16 v3, 0x80

    invoke-static {v2, v3}, Lcom/android/systemui/k4/K4Persist;->read(Ljava/io/File;I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    .line 178
    sget-object v3, Lcom/android/systemui/k4/K4Persist;->BOOT:Ljava/util/regex/Pattern;

    invoke-virtual {v3, v2}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/regex/Matcher;->matches()Z

    move-result v3

    if-nez v3, :cond_1f

    return-wide v0

    .line 179
    :cond_1f
    const/16 v3, 0x20

    invoke-virtual {v2, v3}, Ljava/lang/String;->indexOf(I)I

    move-result v3

    add-int/lit8 v3, v3, 0x1

    invoke-virtual {v2, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v2

    .line 180
    const-wide/16 v4, 0x3c

    rem-long v0, v2, v4
    :try_end_33
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_33} :catch_35
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_33} :catch_35

    sub-long/2addr v2, v0

    return-wide v2

    .line 181
    :catch_35
    move-exception v2

    .line 182
    return-wide v0
.end method

.method private static read(Ljava/io/File;I)Ljava/lang/String;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 225
    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v0

    if-nez v0, :cond_9

    const-string p0, ""

    return-object p0

    .line 226
    :cond_9
    new-instance v0, Ljava/io/RandomAccessFile;

    const-string v1, "r"

    invoke-direct {v0, p0, v1}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 227
    :try_start_10
    invoke-virtual {v0}, Ljava/io/RandomAccessFile;->length()J

    move-result-wide v1

    .line 228
    int-to-long p0, p1

    invoke-static {v1, v2, p0, p1}, Ljava/lang/Math;->min(JJ)J

    move-result-wide p0

    long-to-int p0, p0

    .line 229
    new-array p1, p0, [B

    .line 230
    int-to-long v3, p0

    sub-long/2addr v1, v3

    invoke-virtual {v0, v1, v2}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 231
    invoke-virtual {v0, p1}, Ljava/io/RandomAccessFile;->readFully([B)V

    .line 232
    new-instance p0, Ljava/lang/String;

    sget-object v1, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-direct {p0, p1, v1}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V
    :try_end_2b
    .catchall {:try_start_10 .. :try_end_2b} :catchall_2f

    .line 233
    invoke-virtual {v0}, Ljava/io/RandomAccessFile;->close()V

    .line 232
    return-object p0

    .line 226
    :catchall_2f
    move-exception p0

    :try_start_30
    invoke-virtual {v0}, Ljava/io/RandomAccessFile;->close()V
    :try_end_33
    .catchall {:try_start_30 .. :try_end_33} :catchall_34

    goto :goto_38

    :catchall_34
    move-exception p1

    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_38
    throw p0
.end method

.method private static same(Ljava/lang/String;Ljava/lang/String;J)Z
    .registers 7

    .line 102
    sget-object v0, Lcom/android/systemui/k4/K4Persist;->BOOT:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/regex/Matcher;->matches()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_e

    return v1

    .line 103
    :cond_e
    const/16 v0, 0x20

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    .line 104
    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1f

    return v1

    .line 105
    :cond_1f
    const-string v2, "unknown"

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    const/4 v2, 0x1

    if-nez p1, :cond_29

    return v2

    .line 106
    :cond_29
    add-int/2addr v0, v2

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide p0

    sub-long/2addr p0, p2

    invoke-static {p0, p1}, Ljava/lang/Math;->abs(J)J

    move-result-wide p0

    const-wide/16 p2, 0x78

    cmp-long p0, p0, p2

    if-gtz p0, :cond_3e

    move v1, v2

    :cond_3e
    return v1
.end method

.method private tail(Ljava/lang/String;I)Ljava/lang/String;
    .registers 7

    .line 203
    :try_start_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ".0"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/systemui/k4/K4Persist;->f(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    add-int/lit8 v1, p2, 0x1

    invoke-static {v0, v1}, Lcom/android/systemui/k4/K4Persist;->read(Ljava/io/File;I)Ljava/lang/String;

    move-result-object v0

    .line 204
    invoke-static {v0, p2}, Lcom/android/systemui/k4/K4Persist;->complete(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v1

    .line 205
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    sub-int/2addr p2, v0

    .line 206
    if-lez p2, :cond_5a

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, ".1"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/systemui/k4/K4Persist;->f(Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    add-int/lit8 v0, p2, 0x1

    invoke-static {p1, v0}, Lcom/android/systemui/k4/K4Persist;->read(Ljava/io/File;I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, p2}, Lcom/android/systemui/k4/K4Persist;->complete(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1
    :try_end_5a
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_5a} :catch_8d
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_5a} :catch_8d

    .line 210
    :cond_5a
    nop

    .line 211
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result p2

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 212
    const-string p2, "\n"

    invoke-virtual {v1, p2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p2

    array-length v0, p2

    const/4 v1, 0x0

    :goto_6c
    if-ge v1, v0, :cond_88

    aget-object v2, p2, v1

    .line 213
    sget-object v3, Lcom/android/systemui/k4/K4Persist;->LINE:Ljava/util/regex/Pattern;

    invoke-virtual {v3, v2}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/regex/Matcher;->matches()Z

    move-result v3

    if-eqz v3, :cond_85

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const/16 v3, 0xa

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 212
    :cond_85
    add-int/lit8 v1, v1, 0x1

    goto :goto_6c

    .line 215
    :cond_88
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 207
    :catch_8d
    move-exception p1

    .line 208
    iget p1, p0, Lcom/android/systemui/k4/K4Persist;->failures:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcom/android/systemui/k4/K4Persist;->failures:I

    .line 209
    const-string p1, ""

    return-object p1
.end method

.method private static write(Ljava/io/File;Ljava/lang/String;Z)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 237
    new-instance v0, Ljava/io/FileOutputStream;

    invoke-direct {v0, p0, p2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V

    .line 238
    :try_start_5
    sget-object p0, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-virtual {p1, p0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/io/FileOutputStream;->write([B)V

    .line 239
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->getFD()Ljava/io/FileDescriptor;

    move-result-object p0

    invoke-virtual {p0}, Ljava/io/FileDescriptor;->sync()V
    :try_end_15
    .catchall {:try_start_5 .. :try_end_15} :catchall_19

    .line 240
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V

    .line 241
    return-void

    .line 237
    :catchall_19
    move-exception p0

    :try_start_1a
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V
    :try_end_1d
    .catchall {:try_start_1a .. :try_end_1d} :catchall_1e

    goto :goto_22

    :catchall_1e
    move-exception p1

    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_22
    throw p0
.end method

.method private write(Ljava/lang/String;)Z
    .registers 8

    .line 146
    const/4 v0, 0x1

    :try_start_1
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    iget v2, p0, Lcom/android/systemui/k4/K4Persist;->segment:I

    if-le v1, v2, :cond_21

    .line 147
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    iget v2, p0, Lcom/android/systemui/k4/K4Persist;->segment:I

    sub-int/2addr v1, v2

    sub-int/2addr v1, v0

    const/16 v2, 0xa

    invoke-virtual {p1, v2, v1}, Ljava/lang/String;->indexOf(II)I

    move-result v1

    .line 148
    add-int/2addr v1, v0

    invoke-virtual {p1, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    .line 149
    iget v1, p0, Lcom/android/systemui/k4/K4Persist;->dropped:I

    add-int/2addr v1, v0

    iput v1, p0, Lcom/android/systemui/k4/K4Persist;->dropped:I

    .line 151
    :cond_21
    const-string v1, "cur.0"

    invoke-direct {p0, v1}, Lcom/android/systemui/k4/K4Persist;->f(Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    .line 152
    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v2

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v4

    int-to-long v4, v4

    add-long/2addr v2, v4

    iget v4, p0, Lcom/android/systemui/k4/K4Persist;->segment:I

    int-to-long v4, v4

    cmp-long v2, v2, v4

    if-lez v2, :cond_41

    .line 153
    const-string v2, "cur.1"

    invoke-direct {p0, v2}, Lcom/android/systemui/k4/K4Persist;->f(Ljava/lang/String;)Ljava/io/File;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/android/systemui/k4/K4Persist;->move(Ljava/io/File;Ljava/io/File;)V

    .line 155
    :cond_41
    invoke-static {v1, p1, v0}, Lcom/android/systemui/k4/K4Persist;->write(Ljava/io/File;Ljava/lang/String;Z)V

    .line 156
    iget p1, p0, Lcom/android/systemui/k4/K4Persist;->syncs:I

    add-int/2addr p1, v0

    iput p1, p0, Lcom/android/systemui/k4/K4Persist;->syncs:I
    :try_end_49
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_49} :catch_4a
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_49} :catch_4a

    .line 157
    return v0

    .line 158
    :catch_4a
    move-exception p1

    .line 159
    iget p1, p0, Lcom/android/systemui/k4/K4Persist;->failures:I

    add-int/2addr p1, v0

    iput p1, p0, Lcom/android/systemui/k4/K4Persist;->failures:I

    .line 160
    const/4 p1, 0x0

    return p1
.end method


# virtual methods
.method declared-synchronized append(Ljava/lang/String;)V
    .registers 3

    monitor-enter p0

    .line 115
    :try_start_1
    iget-object v0, p0, Lcom/android/systemui/k4/K4Persist;->pending:Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_6
    .catchall {:try_start_1 .. :try_end_6} :catchall_8

    monitor-exit p0

    return-void

    .line 115
    :catchall_8
    move-exception p1

    :try_start_9
    monitor-exit p0
    :try_end_a
    .catchall {:try_start_9 .. :try_end_a} :catchall_8

    throw p1
.end method

.method clear()V
    .registers 3

    .line 187
    monitor-enter p0

    :try_start_1
    iget-object v0, p0, Lcom/android/systemui/k4/K4Persist;->pending:Ljava/lang/StringBuilder;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->setLength(I)V

    monitor-exit p0
    :try_end_8
    .catchall {:try_start_1 .. :try_end_8} :catchall_13

    .line 188
    iget-object v0, p0, Lcom/android/systemui/k4/K4Persist;->DISK:Ljava/lang/Object;

    monitor-enter v0

    :try_start_b
    invoke-direct {p0}, Lcom/android/systemui/k4/K4Persist;->clearLocked()V

    monitor-exit v0

    .line 189
    return-void

    .line 188
    :catchall_10
    move-exception v1

    monitor-exit v0
    :try_end_12
    .catchall {:try_start_b .. :try_end_12} :catchall_10

    throw v1

    .line 187
    :catchall_13
    move-exception v0

    :try_start_14
    monitor-exit p0
    :try_end_15
    .catchall {:try_start_14 .. :try_end_15} :catchall_13

    throw v0
.end method

.method current()Ljava/lang/String;
    .registers 4

    .line 165
    iget-object v0, p0, Lcom/android/systemui/k4/K4Persist;->DISK:Ljava/lang/Object;

    monitor-enter v0

    :try_start_3
    iget-boolean v1, p0, Lcom/android/systemui/k4/K4Persist;->ready:Z

    if-eqz v1, :cond_11

    const-string v1, "cur"

    const v2, 0xf000

    invoke-direct {p0, v1, v2}, Lcom/android/systemui/k4/K4Persist;->tail(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v1

    goto :goto_13

    :cond_11
    const-string v1, ""

    :goto_13
    monitor-exit v0

    return-object v1

    :catchall_15
    move-exception v1

    monitor-exit v0
    :try_end_17
    .catchall {:try_start_3 .. :try_end_17} :catchall_15

    throw v1
.end method

.method declared-synchronized dirty()Z
    .registers 2

    monitor-enter p0

    .line 116
    :try_start_1
    iget-object v0, p0, Lcom/android/systemui/k4/K4Persist;->pending:Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v0
    :try_end_7
    .catchall {:try_start_1 .. :try_end_7} :catchall_e

    if-lez v0, :cond_b

    const/4 v0, 0x1

    goto :goto_c

    :cond_b
    const/4 v0, 0x0

    :goto_c
    monitor-exit p0

    return v0

    .line 116
    :catchall_e
    move-exception v0

    :try_start_f
    monitor-exit p0
    :try_end_10
    .catchall {:try_start_f .. :try_end_10} :catchall_e

    throw v0
.end method

.method flush(JZ)Z
    .registers 11

    .line 120
    iget-object v0, p0, Lcom/android/systemui/k4/K4Persist;->DISK:Ljava/lang/Object;

    monitor-enter v0

    .line 122
    :try_start_3
    monitor-enter p0
    :try_end_4
    .catchall {:try_start_3 .. :try_end_4} :catchall_5f

    .line 123
    :try_start_4
    iget-object v1, p0, Lcom/android/systemui/k4/K4Persist;->pending:Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_10

    monitor-exit p0
    :try_end_e
    .catchall {:try_start_4 .. :try_end_e} :catchall_5c

    :try_start_e
    monitor-exit v0
    :try_end_f
    .catchall {:try_start_e .. :try_end_f} :catchall_5f

    return v2

    .line 124
    :cond_10
    :try_start_10
    iget-boolean v1, p0, Lcom/android/systemui/k4/K4Persist;->ready:Z

    if-nez v1, :cond_39

    .line 126
    iget-object p1, p0, Lcom/android/systemui/k4/K4Persist;->pending:Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->length()I

    move-result p1

    iget p2, p0, Lcom/android/systemui/k4/K4Persist;->segment:I

    sub-int/2addr p1, p2

    .line 127
    if-lez p1, :cond_36

    .line 128
    iget-object p2, p0, Lcom/android/systemui/k4/K4Persist;->pending:Ljava/lang/StringBuilder;

    iget-object p3, p0, Lcom/android/systemui/k4/K4Persist;->pending:Ljava/lang/StringBuilder;

    const-string v1, "\n"

    add-int/lit8 p1, p1, -0x1

    invoke-virtual {p3, v1, p1}, Ljava/lang/StringBuilder;->indexOf(Ljava/lang/String;I)I

    move-result p1

    add-int/lit8 p1, p1, 0x1

    invoke-virtual {p2, v2, p1}, Ljava/lang/StringBuilder;->delete(II)Ljava/lang/StringBuilder;

    .line 129
    iget p1, p0, Lcom/android/systemui/k4/K4Persist;->dropped:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcom/android/systemui/k4/K4Persist;->dropped:I

    .line 131
    :cond_36
    monitor-exit p0
    :try_end_37
    .catchall {:try_start_10 .. :try_end_37} :catchall_5c

    :try_start_37
    monitor-exit v0
    :try_end_38
    .catchall {:try_start_37 .. :try_end_38} :catchall_5f

    return v2

    .line 133
    :cond_39
    if-nez p3, :cond_48

    :try_start_3b
    iget-wide v3, p0, Lcom/android/systemui/k4/K4Persist;->lastSync:J

    sub-long v3, p1, v3

    const-wide/16 v5, 0x7530

    cmp-long p3, v3, v5

    if-gez p3, :cond_48

    monitor-exit p0
    :try_end_46
    .catchall {:try_start_3b .. :try_end_46} :catchall_5c

    :try_start_46
    monitor-exit v0
    :try_end_47
    .catchall {:try_start_46 .. :try_end_47} :catchall_5f

    return v2

    .line 134
    :cond_48
    :try_start_48
    iget-object p3, p0, Lcom/android/systemui/k4/K4Persist;->pending:Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    .line 135
    iget-object v1, p0, Lcom/android/systemui/k4/K4Persist;->pending:Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 136
    iput-wide p1, p0, Lcom/android/systemui/k4/K4Persist;->lastSync:J

    .line 137
    monitor-exit p0
    :try_end_56
    .catchall {:try_start_48 .. :try_end_56} :catchall_5c

    .line 138
    :try_start_56
    invoke-direct {p0, p3}, Lcom/android/systemui/k4/K4Persist;->write(Ljava/lang/String;)Z

    move-result p1

    monitor-exit v0
    :try_end_5b
    .catchall {:try_start_56 .. :try_end_5b} :catchall_5f

    return p1

    .line 137
    :catchall_5c
    move-exception p1

    :try_start_5d
    monitor-exit p0
    :try_end_5e
    .catchall {:try_start_5d .. :try_end_5e} :catchall_5c

    :try_start_5e
    throw p1

    .line 139
    :catchall_5f
    move-exception p1

    monitor-exit v0
    :try_end_61
    .catchall {:try_start_5e .. :try_end_61} :catchall_5f

    throw p1
.end method

.method lost()I
    .registers 4

    .line 113
    iget-object v0, p0, Lcom/android/systemui/k4/K4Persist;->DISK:Ljava/lang/Object;

    monitor-enter v0

    :try_start_3
    iget v1, p0, Lcom/android/systemui/k4/K4Persist;->failures:I

    iget v2, p0, Lcom/android/systemui/k4/K4Persist;->dropped:I

    add-int/2addr v1, v2

    monitor-exit v0

    return v1

    :catchall_a
    move-exception v1

    monitor-exit v0
    :try_end_c
    .catchall {:try_start_3 .. :try_end_c} :catchall_a

    throw v1
.end method

.method open(Ljava/lang/String;J)Ljava/lang/String;
    .registers 5

    .line 49
    iget-object v0, p0, Lcom/android/systemui/k4/K4Persist;->DISK:Ljava/lang/Object;

    monitor-enter v0

    :try_start_3
    invoke-direct {p0, p1, p2, p3}, Lcom/android/systemui/k4/K4Persist;->openLocked(Ljava/lang/String;J)Ljava/lang/String;

    move-result-object p1

    monitor-exit v0

    return-object p1

    :catchall_9
    move-exception p1

    monitor-exit v0
    :try_end_b
    .catchall {:try_start_3 .. :try_end_b} :catchall_9

    throw p1
.end method

.method previous()Ljava/lang/String;
    .registers 4

    .line 168
    iget-object v0, p0, Lcom/android/systemui/k4/K4Persist;->DISK:Ljava/lang/Object;

    monitor-enter v0

    :try_start_3
    const-string v1, "boot.next"

    invoke-direct {p0, v1}, Lcom/android/systemui/k4/K4Persist;->f(Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_12

    const-string v1, ""

    goto :goto_1b

    :cond_12
    const-string v1, "prev"

    const v2, 0xf000

    invoke-direct {p0, v1, v2}, Lcom/android/systemui/k4/K4Persist;->tail(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v1

    :goto_1b
    monitor-exit v0

    return-object v1

    :catchall_1d
    move-exception v1

    monitor-exit v0
    :try_end_1f
    .catchall {:try_start_3 .. :try_end_1f} :catchall_1d

    throw v1
.end method

.method previousStart()J
    .registers 4

    .line 172
    iget-object v0, p0, Lcom/android/systemui/k4/K4Persist;->DISK:Ljava/lang/Object;

    monitor-enter v0

    :try_start_3
    const-string v1, "boot.next"

    invoke-direct {p0, v1}, Lcom/android/systemui/k4/K4Persist;->f(Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_12

    const-wide/16 v1, -0x1

    goto :goto_16

    :cond_12
    invoke-direct {p0}, Lcom/android/systemui/k4/K4Persist;->previousStartLocked()J

    move-result-wide v1

    :goto_16
    monitor-exit v0

    return-wide v1

    :catchall_18
    move-exception v1

    monitor-exit v0
    :try_end_1a
    .catchall {:try_start_3 .. :try_end_1a} :catchall_18

    throw v1
.end method

.method ready()Z
    .registers 3

    .line 110
    iget-object v0, p0, Lcom/android/systemui/k4/K4Persist;->DISK:Ljava/lang/Object;

    monitor-enter v0

    :try_start_3
    iget-boolean v1, p0, Lcom/android/systemui/k4/K4Persist;->ready:Z

    monitor-exit v0

    return v1

    :catchall_7
    move-exception v1

    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw v1
.end method
