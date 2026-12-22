.class final Lorg/ichthys/abyss/BatteryPeriod;
.super Ljava/lang/Object;


# static fields
.field static final KEYS:[Ljava/lang/String;


# instance fields
.field charging:J

.field clipped:Z

.field coarse:Z

.field crashed:Z

.field duration:J

.field final entries:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/ichthys/abyss/BatteryPeriod;",
            ">;"
        }
    .end annotation
.end field

.field hasCounter:Z

.field invalid:Z

.field final mah:[D

.field mixed:Z

.field final ms:[D

.field partial:Z

.field start:J

.field total:D

.field unavailable:Z


# direct methods
.method static constructor <clinit>()V
    .registers 11

    const-string v9, "standby"

    const-string v10, "unassigned"

    const-string v0, "screen"

    const-string v1, "audio"

    const-string v2, "bluetooth"

    const-string v3, "lte"

    const-string v4, "nr"

    const-string v5, "other"

    const-string v6, "mobile"

    const-string v7, "wifi"

    const-string v8, "cpu"

    filled-new-array/range {v0 .. v10}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lorg/ichthys/abyss/BatteryPeriod;->KEYS:[Ljava/lang/String;

    return-void
.end method

.method constructor <init>()V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    sget-object v0, Lorg/ichthys/abyss/BatteryPeriod;->KEYS:[Ljava/lang/String;

    array-length v1, v0

    new-array v1, v1, [D

    iput-object v1, p0, Lorg/ichthys/abyss/BatteryPeriod;->mah:[D

    array-length v0, v0

    new-array v0, v0, [D

    iput-object v0, p0, Lorg/ichthys/abyss/BatteryPeriod;->ms:[D

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/ichthys/abyss/BatteryPeriod;->entries:Ljava/util/List;

    return-void
.end method

.method static of(Ljava/util/List;JJ)Lorg/ichthys/abyss/BatteryPeriod;
    .registers 27
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/ichthys/abyss/BatterySession;",
            ">;JJ)",
            "Lorg/ichthys/abyss/BatteryPeriod;"
        }
    .end annotation

    move-wide/from16 v0, p1

    move-wide/from16 v2, p3

    new-instance v4, Lorg/ichthys/abyss/BatteryPeriod;

    invoke-direct {v4}, Lorg/ichthys/abyss/BatteryPeriod;-><init>()V

    iput-wide v0, v4, Lorg/ichthys/abyss/BatteryPeriod;->start:J

    const-wide/16 v5, 0x0

    cmp-long v5, v0, v5

    if-ltz v5, :cond_21c

    cmp-long v5, v2, v0

    if-gtz v5, :cond_17

    goto/16 :goto_21c

    :cond_17
    invoke-interface/range {p0 .. p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    move-wide v6, v2

    :goto_1c
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_21c

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lorg/ichthys/abyss/BatterySession;

    iget-boolean v9, v8, Lorg/ichthys/abyss/BatterySession;->clockShift:Z

    if-nez v9, :cond_20f

    iget-wide v11, v8, Lorg/ichthys/abyss/BatterySession;->duration:J

    const-wide v15, 0x7fffffffffffffffL

    iget-wide v13, v8, Lorg/ichthys/abyss/BatterySession;->start:J

    sub-long v13, v15, v13

    cmp-long v9, v11, v13

    if-gtz v9, :cond_20f

    iget-wide v11, v8, Lorg/ichthys/abyss/BatterySession;->total:D

    const-wide v13, 0x412e848000000000L    # 1000000.0

    cmpl-double v9, v11, v13

    if-lez v9, :cond_48

    goto/16 :goto_20f

    :cond_48
    iget-wide v11, v8, Lorg/ichthys/abyss/BatterySession;->start:J

    invoke-static {v11, v12, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v11

    iget-wide v13, v8, Lorg/ichthys/abyss/BatterySession;->start:J

    move-wide v15, v11

    iget-wide v10, v8, Lorg/ichthys/abyss/BatterySession;->duration:J

    add-long/2addr v13, v10

    invoke-static {v13, v14, v2, v3}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v9

    cmp-long v11, v9, v15

    if-gtz v11, :cond_60

    :goto_5c
    move-object/from16 v17, v5

    goto/16 :goto_214

    :cond_60
    cmp-long v11, v9, v6

    if-lez v11, :cond_6c

    const/4 v11, 0x1

    iput-boolean v11, v4, Lorg/ichthys/abyss/BatteryPeriod;->invalid:Z

    cmp-long v9, v6, v15

    if-gtz v9, :cond_6d

    goto :goto_5c

    :cond_6c
    move-wide v6, v9

    :cond_6d
    new-instance v9, Lorg/ichthys/abyss/BatteryPeriod;

    invoke-direct {v9}, Lorg/ichthys/abyss/BatteryPeriod;-><init>()V

    move-wide v10, v15

    iput-wide v10, v9, Lorg/ichthys/abyss/BatteryPeriod;->start:J

    sub-long/2addr v6, v10

    iput-wide v6, v9, Lorg/ichthys/abyss/BatteryPeriod;->duration:J

    long-to-double v6, v6

    iget-wide v12, v8, Lorg/ichthys/abyss/BatterySession;->duration:J

    long-to-double v12, v12

    div-double/2addr v6, v12

    iget-wide v12, v8, Lorg/ichthys/abyss/BatterySession;->total:D

    mul-double/2addr v12, v6

    iput-wide v12, v9, Lorg/ichthys/abyss/BatteryPeriod;->total:D

    iget-wide v12, v8, Lorg/ichthys/abyss/BatterySession;->charging:J

    long-to-double v12, v12

    mul-double/2addr v12, v6

    invoke-static {v12, v13}, Ljava/lang/Math;->round(D)J

    move-result-wide v12

    iput-wide v12, v9, Lorg/ichthys/abyss/BatteryPeriod;->charging:J

    iget-boolean v12, v8, Lorg/ichthys/abyss/BatterySession;->coarse:Z

    iput-boolean v12, v9, Lorg/ichthys/abyss/BatteryPeriod;->coarse:Z

    iget-boolean v12, v8, Lorg/ichthys/abyss/BatterySession;->mixed:Z

    iput-boolean v12, v9, Lorg/ichthys/abyss/BatteryPeriod;->mixed:Z

    iget-boolean v12, v8, Lorg/ichthys/abyss/BatterySession;->partial:Z

    iput-boolean v12, v9, Lorg/ichthys/abyss/BatteryPeriod;->partial:Z

    iget-boolean v12, v8, Lorg/ichthys/abyss/BatterySession;->unavailable:Z

    iput-boolean v12, v9, Lorg/ichthys/abyss/BatteryPeriod;->unavailable:Z

    iget-boolean v12, v8, Lorg/ichthys/abyss/BatterySession;->mixed:Z

    if-nez v12, :cond_ae

    iget-boolean v12, v8, Lorg/ichthys/abyss/BatterySession;->partial:Z

    if-nez v12, :cond_ae

    iget-boolean v12, v8, Lorg/ichthys/abyss/BatterySession;->unavailable:Z

    if-nez v12, :cond_ae

    iget-boolean v12, v8, Lorg/ichthys/abyss/BatterySession;->coarse:Z

    if-nez v12, :cond_ae

    const/4 v12, 0x1

    goto :goto_af

    :cond_ae
    const/4 v12, 0x0

    :goto_af
    iput-boolean v12, v9, Lorg/ichthys/abyss/BatteryPeriod;->hasCounter:Z

    iget-boolean v12, v8, Lorg/ichthys/abyss/BatterySession;->crashed:Z

    iput-boolean v12, v9, Lorg/ichthys/abyss/BatteryPeriod;->crashed:Z

    iget-wide v14, v9, Lorg/ichthys/abyss/BatteryPeriod;->duration:J

    move-wide/from16 v16, v14

    iget-wide v13, v8, Lorg/ichthys/abyss/BatterySession;->duration:J

    cmp-long v13, v16, v13

    if-eqz v13, :cond_c1

    const/4 v13, 0x1

    goto :goto_c2

    :cond_c1
    const/4 v13, 0x0

    :goto_c2
    iput-boolean v13, v9, Lorg/ichthys/abyss/BatteryPeriod;->clipped:Z

    invoke-virtual {v8}, Lorg/ichthys/abyss/BatterySession;->split()Z

    move-result v13

    iget-wide v14, v9, Lorg/ichthys/abyss/BatteryPeriod;->total:D

    const/4 v12, 0x0

    :goto_cb
    sget-object v0, Lorg/ichthys/abyss/BatteryPeriod;->KEYS:[Ljava/lang/String;

    array-length v1, v0

    if-ge v12, v1, :cond_197

    aget-object v0, v0, v12

    const/4 v1, 0x3

    if-lt v12, v1, :cond_da

    const/4 v1, 0x5

    if-gt v12, v1, :cond_da

    const/4 v1, 0x1

    goto :goto_db

    :cond_da
    const/4 v1, 0x0

    :goto_db
    if-eqz v1, :cond_df

    if-eqz v13, :cond_eb

    :cond_df
    move/from16 v17, v1

    const-string v1, "mobile"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v18

    if-eqz v18, :cond_ef

    if-eqz v13, :cond_ef

    :cond_eb
    move-object/from16 v17, v5

    goto/16 :goto_18f

    :cond_ef
    if-eqz v17, :cond_f2

    goto :goto_f3

    :cond_f2
    move-object v1, v0

    :goto_f3
    if-eqz v17, :cond_107

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "_"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_109

    :cond_107
    const-string v2, ""

    :goto_109
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v17, v5

    const-string v5, "mah"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v8, v1, v3}, Lorg/ichthys/abyss/BatterySession;->value(Ljava/lang/String;Ljava/lang/String;)D

    move-result-wide v18

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "ms"

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v8, v1, v2}, Lorg/ichthys/abyss/BatterySession;->value(Ljava/lang/String;Ljava/lang/String;)D

    move-result-wide v1

    const-string v3, "unassigned"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_150

    iget-object v0, v9, Lorg/ichthys/abyss/BatteryPeriod;->mah:[D

    const-wide v18, 0x3e45798ee2308c3aL    # 1.0E-8

    cmpl-double v3, v14, v18

    if-lez v3, :cond_14b

    move-wide/from16 v18, v14

    goto :goto_14d

    :cond_14b
    const-wide/16 v18, 0x0

    :goto_14d
    aput-wide v18, v0, v12

    goto :goto_164

    :cond_150
    invoke-static/range {v18 .. v19}, Ljava/lang/Double;->isFinite(D)Z

    move-result v0

    if-eqz v0, :cond_164

    iget-object v0, v9, Lorg/ichthys/abyss/BatteryPeriod;->mah:[D

    move-wide/from16 v20, v1

    move-object v2, v0

    mul-double v0, v18, v6

    invoke-static {v14, v15, v0, v1}, Ljava/lang/Math;->min(DD)D

    move-result-wide v0

    aput-wide v0, v2, v12

    goto :goto_166

    :cond_164
    :goto_164
    move-wide/from16 v20, v1

    :goto_166
    iget-object v0, v9, Lorg/ichthys/abyss/BatteryPeriod;->mah:[D

    aget-wide v0, v0, v12

    sub-double/2addr v14, v0

    invoke-static/range {v20 .. v21}, Ljava/lang/Double;->isFinite(D)Z

    move-result v0

    if-eqz v0, :cond_177

    iget-object v0, v9, Lorg/ichthys/abyss/BatteryPeriod;->ms:[D

    mul-double v1, v20, v6

    aput-wide v1, v0, v12

    :cond_177
    iget-object v0, v4, Lorg/ichthys/abyss/BatteryPeriod;->mah:[D

    aget-wide v1, v0, v12

    iget-object v3, v9, Lorg/ichthys/abyss/BatteryPeriod;->mah:[D

    aget-wide v18, v3, v12

    add-double v1, v1, v18

    aput-wide v1, v0, v12

    iget-object v0, v4, Lorg/ichthys/abyss/BatteryPeriod;->ms:[D

    aget-wide v1, v0, v12

    iget-object v3, v9, Lorg/ichthys/abyss/BatteryPeriod;->ms:[D

    aget-wide v18, v3, v12

    add-double v1, v1, v18

    aput-wide v1, v0, v12

    :goto_18f
    add-int/lit8 v12, v12, 0x1

    move-wide/from16 v2, p3

    move-object/from16 v5, v17

    goto/16 :goto_cb

    :cond_197
    move-object/from16 v17, v5

    iget-object v0, v4, Lorg/ichthys/abyss/BatteryPeriod;->entries:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1a5

    iget-boolean v0, v9, Lorg/ichthys/abyss/BatteryPeriod;->unavailable:Z

    iput-boolean v0, v4, Lorg/ichthys/abyss/BatteryPeriod;->unavailable:Z

    :cond_1a5
    iget-boolean v0, v4, Lorg/ichthys/abyss/BatteryPeriod;->partial:Z

    iget-boolean v1, v9, Lorg/ichthys/abyss/BatteryPeriod;->partial:Z

    if-nez v1, :cond_1b4

    iget-boolean v1, v4, Lorg/ichthys/abyss/BatteryPeriod;->unavailable:Z

    iget-boolean v2, v9, Lorg/ichthys/abyss/BatteryPeriod;->unavailable:Z

    if-eq v1, v2, :cond_1b2

    goto :goto_1b4

    :cond_1b2
    const/4 v1, 0x0

    goto :goto_1b5

    :cond_1b4
    :goto_1b4
    const/4 v1, 0x1

    :goto_1b5
    or-int/2addr v0, v1

    iput-boolean v0, v4, Lorg/ichthys/abyss/BatteryPeriod;->partial:Z

    iget-boolean v0, v4, Lorg/ichthys/abyss/BatteryPeriod;->unavailable:Z

    iget-boolean v1, v9, Lorg/ichthys/abyss/BatteryPeriod;->unavailable:Z

    and-int/2addr v0, v1

    iput-boolean v0, v4, Lorg/ichthys/abyss/BatteryPeriod;->unavailable:Z

    iget-object v0, v4, Lorg/ichthys/abyss/BatteryPeriod;->entries:Ljava/util/List;

    invoke-interface {v0, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-wide v0, v4, Lorg/ichthys/abyss/BatteryPeriod;->duration:J

    iget-wide v2, v9, Lorg/ichthys/abyss/BatteryPeriod;->duration:J

    add-long/2addr v0, v2

    iput-wide v0, v4, Lorg/ichthys/abyss/BatteryPeriod;->duration:J

    iget-wide v0, v4, Lorg/ichthys/abyss/BatteryPeriod;->charging:J

    iget-wide v2, v9, Lorg/ichthys/abyss/BatteryPeriod;->charging:J

    add-long/2addr v0, v2

    iput-wide v0, v4, Lorg/ichthys/abyss/BatteryPeriod;->charging:J

    iget-wide v0, v4, Lorg/ichthys/abyss/BatteryPeriod;->total:D

    iget-wide v2, v9, Lorg/ichthys/abyss/BatteryPeriod;->total:D

    add-double/2addr v0, v2

    iput-wide v0, v4, Lorg/ichthys/abyss/BatteryPeriod;->total:D

    iget-boolean v0, v4, Lorg/ichthys/abyss/BatteryPeriod;->coarse:Z

    iget-boolean v1, v9, Lorg/ichthys/abyss/BatteryPeriod;->coarse:Z

    or-int/2addr v0, v1

    iput-boolean v0, v4, Lorg/ichthys/abyss/BatteryPeriod;->coarse:Z

    iget-boolean v1, v4, Lorg/ichthys/abyss/BatteryPeriod;->hasCounter:Z

    iget-boolean v2, v9, Lorg/ichthys/abyss/BatteryPeriod;->hasCounter:Z

    or-int/2addr v1, v2

    iput-boolean v1, v4, Lorg/ichthys/abyss/BatteryPeriod;->hasCounter:Z

    iget-boolean v2, v4, Lorg/ichthys/abyss/BatteryPeriod;->mixed:Z

    iget-boolean v3, v9, Lorg/ichthys/abyss/BatteryPeriod;->mixed:Z

    if-nez v3, :cond_1f5

    if-eqz v0, :cond_1f2

    if-eqz v1, :cond_1f2

    goto :goto_1f5

    :cond_1f2
    const/16 v16, 0x0

    goto :goto_1f7

    :cond_1f5
    :goto_1f5
    const/16 v16, 0x1

    :goto_1f7
    or-int v0, v2, v16

    iput-boolean v0, v4, Lorg/ichthys/abyss/BatteryPeriod;->mixed:Z

    iget-boolean v0, v4, Lorg/ichthys/abyss/BatteryPeriod;->crashed:Z

    iget-boolean v1, v9, Lorg/ichthys/abyss/BatteryPeriod;->crashed:Z

    or-int/2addr v0, v1

    iput-boolean v0, v4, Lorg/ichthys/abyss/BatteryPeriod;->crashed:Z

    iget-boolean v0, v4, Lorg/ichthys/abyss/BatteryPeriod;->clipped:Z

    iget-boolean v1, v9, Lorg/ichthys/abyss/BatteryPeriod;->clipped:Z

    or-int/2addr v0, v1

    iput-boolean v0, v4, Lorg/ichthys/abyss/BatteryPeriod;->clipped:Z

    move-wide/from16 v0, p1

    move-wide/from16 v2, p3

    move-wide v6, v10

    goto :goto_218

    :cond_20f
    :goto_20f
    move-object/from16 v17, v5

    const/4 v11, 0x1

    iput-boolean v11, v4, Lorg/ichthys/abyss/BatteryPeriod;->invalid:Z

    :goto_214
    move-wide/from16 v0, p1

    move-wide/from16 v2, p3

    :goto_218
    move-object/from16 v5, v17

    goto/16 :goto_1c

    :cond_21c
    :goto_21c
    return-object v4
.end method


# virtual methods
.method tenths(D)[I
    .registers 16

    iget-object v0, p0, Lorg/ichthys/abyss/BatteryPeriod;->mah:[D

    array-length v1, v0

    new-array v2, v1, [I

    array-length v0, v0

    new-array v0, v0, [D

    iget-wide v3, p0, Lorg/ichthys/abyss/BatteryPeriod;->total:D

    mul-double/2addr v3, p1

    const-wide/high16 v5, 0x4024000000000000L    # 10.0

    mul-double/2addr v3, v5

    invoke-static {v3, v4}, Ljava/lang/Math;->round(D)J

    move-result-wide v3

    long-to-int v3, v3

    const/4 v4, 0x0

    move v7, v4

    :goto_15
    if-ge v7, v1, :cond_28

    iget-object v8, p0, Lorg/ichthys/abyss/BatteryPeriod;->mah:[D

    aget-wide v8, v8, v7

    mul-double/2addr v8, p1

    mul-double/2addr v8, v5

    double-to-int v10, v8

    aput v10, v2, v7

    int-to-double v11, v10

    sub-double/2addr v8, v11

    aput-wide v8, v0, v7

    sub-int/2addr v3, v10

    add-int/lit8 v7, v7, 0x1

    goto :goto_15

    :cond_28
    :goto_28
    add-int/lit8 p0, v3, -0x1

    if-lez v3, :cond_48

    const/4 p1, 0x1

    move p2, p1

    move v3, v4

    :goto_2f
    if-ge p2, v1, :cond_3d

    aget-wide v5, v0, p2

    aget-wide v7, v0, v3

    cmpl-double v5, v5, v7

    if-lez v5, :cond_3a

    move v3, p2

    :cond_3a
    add-int/lit8 p2, p2, 0x1

    goto :goto_2f

    :cond_3d
    aget p2, v2, v3

    add-int/2addr p2, p1

    aput p2, v2, v3

    const-wide/high16 p1, -0x4010000000000000L    # -1.0

    aput-wide p1, v0, v3

    move v3, p0

    goto :goto_28

    :cond_48
    return-object v2
.end method
