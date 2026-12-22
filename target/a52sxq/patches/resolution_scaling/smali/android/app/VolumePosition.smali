.class final Landroid/app/VolumePosition;
.super Ljava/lang/Object;
.source "VolumePosition.java"

# interfaces
.implements Landroid/content/SharedPreferences;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/app/VolumePosition$PositionEditor;
    }
.end annotation


# static fields
.field private static final BASIS:Ljava/lang/String; = "k4.volumestar.origin.v1"

.field private static final Y:Ljava/lang/String; = "VolumeStarYLocation"


# instance fields
.field private final raw:Landroid/content/SharedPreferences;

.field private final size:Ljava/util/function/IntSupplier;


# direct methods
.method static bridge synthetic -$$Nest$mheight(Landroid/app/VolumePosition;)I
    .registers 1

    invoke-direct {p0}, Landroid/app/VolumePosition;->height()I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$smorigin(II)J
    .registers 2

    invoke-static {p0, p1}, Landroid/app/VolumePosition;->origin(II)J

    move-result-wide p0

    return-wide p0
.end method

.method constructor <init>(Landroid/content/SharedPreferences;Ljava/util/function/IntSupplier;)V
    .registers 3

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 35
    iput-object p1, p0, Landroid/app/VolumePosition;->raw:Landroid/content/SharedPreferences;

    .line 36
    iput-object p2, p0, Landroid/app/VolumePosition;->size:Ljava/util/function/IntSupplier;

    .line 37
    return-void
.end method

.method private height()I
    .registers 4

    .line 41
    const/4 v0, 0x0

    :try_start_1
    iget-object v1, p0, Landroid/app/VolumePosition;->size:Ljava/util/function/IntSupplier;

    invoke-interface {v1}, Ljava/util/function/IntSupplier;->getAsInt()I

    move-result v1
    :try_end_7
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_7} :catch_15

    .line 42
    const/16 v2, 0x4b0

    if-eq v1, v2, :cond_13

    const/16 v2, 0x640

    if-eq v1, v2, :cond_13

    const/16 v2, 0x960

    if-ne v1, v2, :cond_14

    :cond_13
    move v0, v1

    :cond_14
    return v0

    .line 43
    :catch_15
    move-exception v1

    .line 44
    return v0
.end method

.method static synthetic lambda$wrap$0(Landroid/content/Context;)I
    .registers 4

    .line 24
    const-class v0, Landroid/hardware/display/DisplayManager;

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/hardware/display/DisplayManager;

    .line 25
    const/4 v0, 0x0

    if-nez p0, :cond_d

    const/4 p0, 0x0

    goto :goto_11

    :cond_d
    invoke-virtual {p0, v0}, Landroid/hardware/display/DisplayManager;->getDisplay(I)Landroid/view/Display;

    move-result-object p0

    .line 26
    :goto_11
    if-nez p0, :cond_14

    return v0

    .line 27
    :cond_14
    new-instance v1, Landroid/graphics/Point;

    invoke-direct {v1}, Landroid/graphics/Point;-><init>()V

    .line 28
    invoke-virtual {p0, v1}, Landroid/view/Display;->getRealSize(Landroid/graphics/Point;)V

    .line 29
    iget p0, v1, Landroid/graphics/Point;->x:I

    iget v2, v1, Landroid/graphics/Point;->y:I

    invoke-static {p0, v2}, Ljava/lang/Math;->max(II)I

    move-result p0

    .line 30
    iget v2, v1, Landroid/graphics/Point;->x:I

    iget v1, v1, Landroid/graphics/Point;->y:I

    invoke-static {v2, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    mul-int/lit8 v1, v1, 0x14

    mul-int/lit8 v2, p0, 0x9

    if-ne v1, v2, :cond_33

    move v0, p0

    :cond_33
    return v0
.end method

.method private static origin(II)J
    .registers 4

    .line 50
    int-to-long v0, p0

    const/16 p0, 0x20

    shl-long/2addr v0, p0

    int-to-long p0, p1

    or-long/2addr p0, v0

    return-wide p0
.end method

.method static wrap(Landroid/content/Context;Landroid/content/SharedPreferences;)Landroid/content/SharedPreferences;
    .registers 4

    .line 20
    const-string v0, "com.samsung.android.soundassistant"

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_d

    return-object p1

    .line 21
    :cond_d
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    .line 22
    if-nez p0, :cond_14

    return-object p1

    .line 23
    :cond_14
    new-instance v0, Landroid/app/VolumePosition;

    new-instance v1, Landroid/app/VolumePosition$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Landroid/app/VolumePosition$$ExternalSyntheticLambda0;-><init>(Landroid/content/Context;)V

    invoke-direct {v0, p1, v1}, Landroid/app/VolumePosition;-><init>(Landroid/content/SharedPreferences;Ljava/util/function/IntSupplier;)V

    return-object v0
.end method


# virtual methods
.method public contains(Ljava/lang/String;)Z
    .registers 3

    .line 110
    iget-object v0, p0, Landroid/app/VolumePosition;->raw:Landroid/content/SharedPreferences;

    invoke-interface {v0, p1}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public edit()Landroid/content/SharedPreferences$Editor;
    .registers 3

    .line 81
    new-instance v0, Landroid/app/VolumePosition$PositionEditor;

    iget-object v1, p0, Landroid/app/VolumePosition;->raw:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Landroid/app/VolumePosition$PositionEditor;-><init>(Landroid/app/VolumePosition;Landroid/content/SharedPreferences$Editor;)V

    return-object v0
.end method

.method public getAll()Ljava/util/Map;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "*>;"
        }
    .end annotation

    .line 111
    iget-object v0, p0, Landroid/app/VolumePosition;->raw:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;

    move-result-object v0

    return-object v0
.end method

.method public getBoolean(Ljava/lang/String;Z)Z
    .registers 4

    .line 112
    iget-object v0, p0, Landroid/app/VolumePosition;->raw:Landroid/content/SharedPreferences;

    invoke-interface {v0, p1, p2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    return p1
.end method

.method public getFloat(Ljava/lang/String;F)F
    .registers 4

    .line 113
    iget-object v0, p0, Landroid/app/VolumePosition;->raw:Landroid/content/SharedPreferences;

    invoke-interface {v0, p1, p2}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result p1

    return p1
.end method

.method public getInt(Ljava/lang/String;I)I
    .registers 8

    .line 54
    const-string v0, "VolumeStarYLocation"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_f

    iget-object v0, p0, Landroid/app/VolumePosition;->raw:Landroid/content/SharedPreferences;

    invoke-interface {v0, p1, p2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p1

    return p1

    .line 55
    :cond_f
    invoke-direct {p0}, Landroid/app/VolumePosition;->height()I

    move-result v0

    .line 56
    if-nez v0, :cond_1c

    iget-object v0, p0, Landroid/app/VolumePosition;->raw:Landroid/content/SharedPreferences;

    invoke-interface {v0, p1, p2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p1

    return p1

    .line 57
    :cond_1c
    iget-object v1, p0, Landroid/app/VolumePosition;->raw:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;

    move-result-object v1

    .line 58
    invoke-interface {v1, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 59
    instance-of v3, v2, Ljava/lang/Integer;

    if-nez v3, :cond_31

    iget-object v0, p0, Landroid/app/VolumePosition;->raw:Landroid/content/SharedPreferences;

    invoke-interface {v0, p1, p2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p1

    return p1

    .line 60
    :cond_31
    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result p1

    .line 61
    if-gtz p1, :cond_3a

    return p1

    .line 62
    :cond_3a
    const-string p2, "k4.volumestar.origin.v1"

    invoke-interface {v1, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    .line 63
    if-nez p2, :cond_75

    .line 65
    if-ge p1, v0, :cond_74

    .line 66
    const-class p2, Landroid/app/VolumePosition;

    monitor-enter p2

    .line 67
    :try_start_47
    iget-object v1, p0, Landroid/app/VolumePosition;->raw:Landroid/content/SharedPreferences;

    const-string v2, "k4.volumestar.origin.v1"

    invoke-interface {v1, v2}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_6f

    iget-object v1, p0, Landroid/app/VolumePosition;->raw:Landroid/content/SharedPreferences;

    const-string v2, "VolumeStarYLocation"

    const/4 v3, -0x1

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    if-ne v1, p1, :cond_6f

    .line 68
    iget-object v1, p0, Landroid/app/VolumePosition;->raw:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "k4.volumestar.origin.v1"

    invoke-static {p1, v0}, Landroid/app/VolumePosition;->origin(II)J

    move-result-wide v3

    invoke-interface {v1, v2, v3, v4}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 69
    :cond_6f
    monitor-exit p2

    goto :goto_74

    :catchall_71
    move-exception p1

    monitor-exit p2
    :try_end_73
    .catchall {:try_start_47 .. :try_end_73} :catchall_71

    throw p1

    .line 71
    :cond_74
    :goto_74
    return p1

    .line 73
    :cond_75
    instance-of v1, p2, Ljava/lang/Long;

    if-nez v1, :cond_7a

    return p1

    .line 74
    :cond_7a
    check-cast p2, Ljava/lang/Long;

    invoke-virtual {p2}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    .line 75
    long-to-int p2, v1

    .line 76
    const/16 v3, 0x20

    ushr-long/2addr v1, v3

    int-to-long v3, p1

    cmp-long v1, v1, v3

    if-nez v1, :cond_9e

    if-ge p1, p2, :cond_9e

    const/16 v1, 0x4b0

    if-eq p2, v1, :cond_98

    const/16 v1, 0x640

    if-eq p2, v1, :cond_98

    const/16 v1, 0x960

    if-eq p2, v1, :cond_98

    goto :goto_9e

    .line 78
    :cond_98
    mul-int/2addr p1, v0

    div-int/lit8 v0, p2, 0x2

    add-int/2addr p1, v0

    div-int/2addr p1, p2

    return p1

    .line 77
    :cond_9e
    :goto_9e
    return p1
.end method

.method public getLong(Ljava/lang/String;J)J
    .registers 5

    .line 114
    iget-object v0, p0, Landroid/app/VolumePosition;->raw:Landroid/content/SharedPreferences;

    invoke-interface {v0, p1, p2, p3}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide p1

    return-wide p1
.end method

.method public getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 115
    iget-object v0, p0, Landroid/app/VolumePosition;->raw:Landroid/content/SharedPreferences;

    invoke-interface {v0, p1, p2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getStringSet(Ljava/lang/String;Ljava/util/Set;)Ljava/util/Set;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 116
    iget-object v0, p0, Landroid/app/VolumePosition;->raw:Landroid/content/SharedPreferences;

    invoke-interface {v0, p1, p2}, Landroid/content/SharedPreferences;->getStringSet(Ljava/lang/String;Ljava/util/Set;)Ljava/util/Set;

    move-result-object p1

    return-object p1
.end method

.method public registerOnSharedPreferenceChangeListener(Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;)V
    .registers 3

    .line 118
    iget-object v0, p0, Landroid/app/VolumePosition;->raw:Landroid/content/SharedPreferences;

    invoke-interface {v0, p1}, Landroid/content/SharedPreferences;->registerOnSharedPreferenceChangeListener(Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;)V

    .line 119
    return-void
.end method

.method public unregisterOnSharedPreferenceChangeListener(Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;)V
    .registers 3

    .line 121
    iget-object v0, p0, Landroid/app/VolumePosition;->raw:Landroid/content/SharedPreferences;

    invoke-interface {v0, p1}, Landroid/content/SharedPreferences;->unregisterOnSharedPreferenceChangeListener(Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;)V

    .line 122
    return-void
.end method
