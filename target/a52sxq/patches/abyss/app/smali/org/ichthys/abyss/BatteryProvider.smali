.class public final Lorg/ichthys/abyss/BatteryProvider;
.super Landroid/content/ContentProvider;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Landroid/content/ContentProvider;-><init>()V

    return-void
.end method


# virtual methods
.method public call(Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;
    .registers 8

    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result p0

    const/4 p2, 0x0

    const/16 v0, 0x3e8

    if-ne p0, v0, :cond_a2

    invoke-static {}, Landroid/os/Process;->myUid()I

    move-result p0

    if-ne p0, v0, :cond_a2

    const-string p0, "usage"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_a2

    if-nez p3, :cond_1b

    goto/16 :goto_a2

    :cond_1b
    const-string p0, "start_ms"

    const-wide/16 v0, -0x1

    invoke-virtual {p3, p0, v0, v1}, Landroid/os/Bundle;->getLong(Ljava/lang/String;J)J

    move-result-wide p0

    const-string v2, "end_ms"

    invoke-virtual {p3, v2, v0, v1}, Landroid/os/Bundle;->getLong(Ljava/lang/String;J)J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v2, p0, v2

    if-ltz v2, :cond_a2

    cmp-long v2, v0, p0

    if-gtz v2, :cond_34

    goto :goto_a2

    :cond_34
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    new-instance v2, Ljava/io/File;

    const-string v3, "/data/misc/abyss/out"

    invoke-direct {v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lorg/ichthys/abyss/Enter;->state()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3, p2}, Lorg/ichthys/abyss/BatterySession;->read(Ljava/io/File;Ljava/lang/String;Ljava/util/List;)Z

    move-result v2

    invoke-static {p2, p0, p1, v0, v1}, Lorg/ichthys/abyss/BatteryPeriod;->of(Ljava/util/List;JJ)Lorg/ichthys/abyss/BatteryPeriod;

    move-result-object p0

    new-instance p1, Landroid/os/Bundle;

    invoke-direct {p1}, Landroid/os/Bundle;-><init>()V

    const-string p2, "mah"

    iget-wide v0, p0, Lorg/ichthys/abyss/BatteryPeriod;->total:D

    invoke-virtual {p1, p2, v0, v1}, Landroid/os/Bundle;->putDouble(Ljava/lang/String;D)V

    const-string p2, "duration_ms"

    iget-wide v0, p0, Lorg/ichthys/abyss/BatteryPeriod;->duration:J

    invoke-virtual {p1, p2, v0, v1}, Landroid/os/Bundle;->putLong(Ljava/lang/String;J)V

    if-nez v2, :cond_70

    iget-boolean p2, p0, Lorg/ichthys/abyss/BatteryPeriod;->invalid:Z

    if-nez p2, :cond_70

    iget-boolean p2, p0, Lorg/ichthys/abyss/BatteryPeriod;->partial:Z

    if-nez p2, :cond_70

    iget-boolean p2, p0, Lorg/ichthys/abyss/BatteryPeriod;->unavailable:Z

    if-eqz p2, :cond_6e

    goto :goto_70

    :cond_6e
    const/4 p2, 0x0

    goto :goto_71

    :cond_70
    :goto_70
    const/4 p2, 0x1

    :goto_71
    const-string v0, "partial"

    invoke-virtual {p1, v0, p2}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    const-string p2, "percent_per_mah"

    const-wide/high16 v0, 0x7ff8000000000000L    # Double.NaN

    invoke-virtual {p3, p2, v0, v1}, Landroid/os/Bundle;->getDouble(Ljava/lang/String;D)D

    move-result-wide p2

    invoke-static {p2, p3}, Ljava/lang/Double;->isFinite(D)Z

    move-result v0

    if-eqz v0, :cond_a1

    const-wide/16 v0, 0x0

    cmpl-double v0, p2, v0

    if-ltz v0, :cond_a1

    iget-wide v0, p0, Lorg/ichthys/abyss/BatteryPeriod;->total:D

    mul-double/2addr v0, p2

    const-wide/high16 p2, 0x4059000000000000L    # 100.0

    invoke-static {p2, p3, v0, v1}, Ljava/lang/Math;->min(DD)D

    move-result-wide p2

    const-wide/high16 v0, 0x4024000000000000L    # 10.0

    mul-double/2addr p2, v0

    invoke-static {p2, p3}, Ljava/lang/Math;->round(D)J

    move-result-wide p2

    long-to-double p2, p2

    div-double/2addr p2, v0

    const-string p0, "percent"

    invoke-virtual {p1, p0, p2, p3}, Landroid/os/Bundle;->putDouble(Ljava/lang/String;D)V

    :cond_a1
    return-object p1

    :cond_a2
    :goto_a2
    return-object p2
.end method

.method public delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I
    .registers 4

    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p0
.end method

.method public getType(Landroid/net/Uri;)Ljava/lang/String;
    .registers 2

    const/4 p0, 0x0

    return-object p0
.end method

.method public insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;
    .registers 3

    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p0
.end method

.method public onCreate()Z
    .registers 1

    const/4 p0, 0x1

    return p0
.end method

.method public query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
    .registers 6

    const/4 p0, 0x0

    return-object p0
.end method

.method public update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I
    .registers 5

    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p0
.end method
