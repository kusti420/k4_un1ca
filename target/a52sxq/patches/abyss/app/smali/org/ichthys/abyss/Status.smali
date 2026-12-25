.class final Lorg/ichthys/abyss/Status;
.super Ljava/lang/Object;


# static fields
.field private static final DESIGN_MAH:D = 4500.0

.field private static final LAST_STREAM:Ljava/lang/String; = "/data/misc/abyss/out/last_stream.json"

.field private static final OFF_DRAW:Ljava/lang/String; = "/data/misc/abyss/out/screen_off_draw"

.field private static final RESERVE:D = 0.97

.field private static final STATE:Ljava/lang/String; = "/data/misc/abyss/out/state.json"

.field private static final STATE_POS:Ljava/lang/String; = "/data/misc/abyss/out/state_pos.json"

.field private static final TAG:Ljava/lang/String; = "AbyssEntry"


# direct methods
.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static battery(Landroid/content/Context;)Ljava/lang/String;
    .registers 6

    invoke-static {p0}, Lorg/ichthys/abyss/Status;->capacity(Landroid/content/Context;)I

    move-result v0

    if-gez v0, :cond_e

    const v0, 0x7f0400d4

    invoke-virtual {p0, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_e
    invoke-static {}, Lorg/ichthys/abyss/Status;->offDraw()D

    move-result-wide v1

    const-wide/16 v3, 0x0

    cmpg-double v3, v1, v3

    if-gtz v3, :cond_28

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const v1, 0x7f0400d1

    invoke-virtual {p0, v1, v0}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_28
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v0, v1, v2}, Lorg/ichthys/abyss/Status;->hours(ID)Ljava/lang/String;

    move-result-object v0

    filled-new-array {v3, v0}, [Ljava/lang/Object;

    move-result-object v0

    const v1, 0x7f0400d2

    invoke-virtual {p0, v1, v0}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static batteryDetail(Landroid/content/Context;)Ljava/lang/String;
    .registers 7

    invoke-static {p0}, Lorg/ichthys/abyss/Status;->capacity(Landroid/content/Context;)I

    move-result v0

    invoke-static {}, Lorg/ichthys/abyss/Status;->offDraw()D

    move-result-wide v1

    if-gez v0, :cond_12

    const v0, 0x7f0400d4

    invoke-virtual {p0, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_12
    const-wide/16 v3, 0x0

    cmpg-double v3, v1, v3

    if-gtz v3, :cond_28

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const v1, 0x7f040013

    invoke-virtual {p0, v1, v0}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_28
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v1, v2}, Ljava/lang/Math;->round(D)J

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-static {v0, v1, v2}, Lorg/ichthys/abyss/Status;->hours(ID)Ljava/lang/String;

    move-result-object v0

    filled-new-array {v3, v4, v0}, [Ljava/lang/Object;

    move-result-object v0

    const v1, 0x7f040012

    invoke-virtual {p0, v1, v0}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static capacity(Landroid/content/Context;)I
    .registers 3

    const-class v0, Landroid/os/BatteryManager;

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/os/BatteryManager;

    const/4 v0, -0x1

    if-nez p0, :cond_d

    move p0, v0

    goto :goto_12

    :cond_d
    const/4 v1, 0x4

    invoke-virtual {p0, v1}, Landroid/os/BatteryManager;->getIntProperty(I)I

    move-result p0

    :goto_12
    if-ltz p0, :cond_1a

    const/16 v1, 0x64

    if-le p0, v1, :cond_19

    goto :goto_1a

    :cond_19
    return p0

    :cond_1a
    :goto_1a
    return v0
.end method

.method private static hours(ID)Ljava/lang/String;
    .registers 7

    int-to-double v0, p0

    const-wide/high16 v2, 0x4059000000000000L    # 100.0

    div-double/2addr v0, v2

    const-wide v2, 0x40b1940000000000L    # 4500.0

    mul-double/2addr v0, v2

    const-wide v2, 0x3fef0a3d70a3d70aL    # 0.97

    mul-double/2addr v0, v2

    div-double/2addr v0, p1

    const-wide/high16 p0, 0x4024000000000000L    # 10.0

    cmpl-double p0, v0, p0

    if-ltz p0, :cond_20

    invoke-static {v0, v1}, Ljava/lang/Math;->round(D)J

    move-result-wide p0

    invoke-static {p0, p1}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_20
    sget-object p0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string p2, "%.1f"

    invoke-static {p0, p2, p1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static musicNow(Landroid/content/Context;)Ljava/lang/String;
    .registers 12

    const-string v0, "/data/misc/abyss/out/state.json"

    invoke-static {v0}, Lorg/ichthys/abyss/Status;->readJson(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "track"

    invoke-static {v0, v1}, Lorg/ichthys/abyss/Status;->stringValue(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_1a

    const v0, 0x7f0400da

    invoke-virtual {p0, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1a
    const-string v3, "position_ms"

    const-wide/16 v4, 0x0

    invoke-static {v0, v3, v4, v5}, Lorg/ichthys/abyss/Status;->unsignedValue(Lorg/json/JSONObject;Ljava/lang/String;J)J

    move-result-wide v6

    const-string v8, "/data/misc/abyss/out/state_pos.json"

    invoke-static {v8}, Lorg/ichthys/abyss/Status;->readJson(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v8

    invoke-static {v8, v1}, Lorg/ichthys/abyss/Status;->stringValue(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_46

    const-wide/16 v9, -0x1

    const-string v1, "seq"

    invoke-static {v8, v1, v9, v10}, Lorg/ichthys/abyss/Status;->unsignedValue(Lorg/json/JSONObject;Ljava/lang/String;J)J

    move-result-wide v9

    invoke-static {v0, v1, v4, v5}, Lorg/ichthys/abyss/Status;->unsignedValue(Lorg/json/JSONObject;Ljava/lang/String;J)J

    move-result-wide v4

    cmp-long v1, v9, v4

    if-nez v1, :cond_46

    invoke-static {v8, v3, v6, v7}, Lorg/ichthys/abyss/Status;->unsignedValue(Lorg/json/JSONObject;Ljava/lang/String;J)J

    move-result-wide v6

    :cond_46
    const-wide/16 v3, 0x3e8

    div-long/2addr v6, v3

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const-wide/16 v3, 0x3c

    div-long v8, v6, v3

    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    rem-long/2addr v6, v3

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    filled-new-array {v5, v3}, [Ljava/lang/Object;

    move-result-object v3

    const-string v4, "%d:%02d"

    invoke-static {v1, v4, v3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    const-string v3, "shuffle"

    const/4 v4, 0x0

    invoke-virtual {v0, v3, v4}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v3

    if-eqz v3, :cond_6f

    const v3, 0x7f040095

    goto :goto_72

    :cond_6f
    const v3, 0x7f040093

    :goto_72
    invoke-static {v2}, Lorg/ichthys/abyss/Status;->songName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    filled-new-array {v2, v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {p0, v3, v1}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "source"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v2, "stream"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a8

    const v0, 0x7f040094

    invoke-virtual {p0, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_a8
    return-object v1
.end method

.method private static offDraw()D
    .registers 6

    const-wide/16 v0, 0x0

    :try_start_2
    new-instance v2, Ljava/lang/String;

    new-instance v3, Ljava/io/File;

    const-string v4, "/data/misc/abyss/out/screen_off_draw"

    invoke-direct {v3, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v3

    invoke-static {v3}, Ljava/nio/file/Files;->readAllBytes(Ljava/nio/file/Path;)[B

    move-result-object v3

    sget-object v4, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v2, v3, v4}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    const-string v3, "\\s+"

    invoke-virtual {v2, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    aget-object v2, v2, v3

    invoke-static {v2}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v2
    :try_end_29
    .catch Ljava/nio/file/NoSuchFileException; {:try_start_2 .. :try_end_29} :catch_42
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_29} :catch_3a

    const-wide/high16 v4, 0x3ff0000000000000L    # 1.0

    cmpl-double v4, v2, v4

    if-ltz v4, :cond_39

    const-wide v4, 0x409f400000000000L    # 2000.0

    cmpg-double v4, v2, v4

    if-gez v4, :cond_39

    return-wide v2

    :cond_39
    return-wide v0

    :catch_3a
    move-exception v2

    const-string v3, "AbyssEntry"

    const-string v4, "read /data/misc/abyss/out/screen_off_draw"

    invoke-static {v3, v4, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :catch_42
    return-wide v0
.end method

.method static output(Landroid/content/Context;Landroid/media/AudioManager;)Ljava/lang/String;
    .registers 3

    invoke-static {p1}, Lorg/ichthys/abyss/Status;->wired(Landroid/media/AudioManager;)Z

    move-result p1

    if-eqz p1, :cond_e

    const p1, 0x7f0400d8

    invoke-virtual {p0, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_e
    invoke-static {}, Lorg/ichthys/abyss/BluetoothRows;->lastName()Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_16

    const/4 p0, 0x0

    return-object p0

    :cond_16
    const v0, 0x7f0400d5

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static plays(Landroid/content/Context;)Ljava/lang/String;
    .registers 4

    const-string v0, "/data/misc/abyss/out/state.json"

    invoke-static {v0}, Lorg/ichthys/abyss/Status;->readJson(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    if-eqz v0, :cond_38

    const-string v1, "source"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "stream"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_38

    const-string v1, "/data/misc/abyss/out/last_stream.json"

    invoke-static {v1}, Lorg/ichthys/abyss/Status;->readJson(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    const-string v2, "title"

    invoke-static {v1, v2}, Lorg/ichthys/abyss/Status;->stringValue(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_38

    const v0, 0x7f0400db

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_38
    const-string v1, "track"

    invoke-static {v0, v1}, Lorg/ichthys/abyss/Status;->stringValue(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_54

    invoke-static {v0}, Lorg/ichthys/abyss/Status;->songName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const v1, 0x7f0400dc

    invoke-virtual {p0, v1, v0}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_54
    const v0, 0x7f0400da

    invoke-virtual {p0, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static readJson(Ljava/lang/String;)Lorg/json/JSONObject;
    .registers 6

    const/4 v0, 0x0

    :try_start_1
    new-instance v1, Lorg/json/JSONObject;

    new-instance v2, Ljava/lang/String;

    new-instance v3, Ljava/io/File;

    invoke-direct {v3, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v3

    invoke-static {v3}, Ljava/nio/file/Files;->readAllBytes(Ljava/nio/file/Path;)[B

    move-result-object v3

    sget-object v4, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v2, v3, v4}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-direct {v1, v2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_1a
    .catch Ljava/nio/file/NoSuchFileException; {:try_start_1 .. :try_end_1a} :catch_2f
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1a} :catch_1b

    return-object v1

    :catch_1b
    move-exception v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "read "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v2, "AbyssEntry"

    invoke-static {v2, p0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :catch_2f
    return-object v0
.end method

.method static songName(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p0

    const/16 v0, 0x2e

    invoke-virtual {p0, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    if-lez v0, :cond_16

    const/4 v1, 0x0

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    :cond_16
    const-string v0, "^\\d+\\s*[.)_-]\\s*"

    const-string v1, ""

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceFirst(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static stringValue(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    if-nez p0, :cond_4

    const/4 p0, 0x0

    goto :goto_8

    :cond_4
    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    :goto_8
    instance-of p1, p0, Ljava/lang/String;

    if-eqz p1, :cond_f

    check-cast p0, Ljava/lang/String;

    return-object p0

    :cond_f
    const-string p0, ""

    return-object p0
.end method

.method private static unsignedValue(Lorg/json/JSONObject;Ljava/lang/String;J)J
    .registers 6

    if-nez p0, :cond_4

    const/4 p0, 0x0

    goto :goto_8

    :cond_4
    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    :goto_8
    instance-of p1, p0, Ljava/lang/Integer;

    if-nez p1, :cond_11

    instance-of p1, p0, Ljava/lang/Long;

    if-nez p1, :cond_11

    goto :goto_1e

    :cond_11
    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->longValue()J

    move-result-wide p0

    const-wide/16 v0, 0x0

    cmp-long v0, p0, v0

    if-ltz v0, :cond_1e

    return-wide p0

    :cond_1e
    :goto_1e
    return-wide p2
.end method

.method static wired(Landroid/media/AudioManager;)Z
    .registers 6

    const/4 v0, 0x2

    invoke-virtual {p0, v0}, Landroid/media/AudioManager;->getDevices(I)[Landroid/media/AudioDeviceInfo;

    move-result-object p0

    array-length v0, p0

    const/4 v1, 0x0

    move v2, v1

    :goto_8
    if-ge v2, v0, :cond_24

    aget-object v3, p0, v2

    invoke-virtual {v3}, Landroid/media/AudioDeviceInfo;->getType()I

    move-result v3

    const/4 v4, 0x4

    if-eq v3, v4, :cond_22

    const/4 v4, 0x3

    if-eq v3, v4, :cond_22

    const/16 v4, 0x16

    if-eq v3, v4, :cond_22

    const/16 v4, 0xb

    if-ne v3, v4, :cond_1f

    goto :goto_22

    :cond_1f
    add-int/lit8 v2, v2, 0x1

    goto :goto_8

    :cond_22
    :goto_22
    const/4 p0, 0x1

    return p0

    :cond_24
    return v1
.end method
