.class public final Lcom/samsung/android/media/slowmo/TimeStretch;
.super Ljava/lang/Object;


# direct methods
.method private constructor blacklist <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static blacklist main([Ljava/lang/String;)V
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const/4 v0, 0x0

    aget-object v1, p0, v0

    new-array v2, v0, [Ljava/lang/String;

    invoke-static {v1, v2}, Ljava/nio/file/Paths;->get(Ljava/lang/String;[Ljava/lang/String;)Ljava/nio/file/Path;

    move-result-object v1

    invoke-static {v1}, Ljava/nio/file/Files;->readAllBytes(Ljava/nio/file/Path;)[B

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x2

    div-int/2addr v2, v3

    new-array v4, v2, [S

    invoke-static {v1}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v1

    sget-object v5, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v1, v5}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->asShortBuffer()Ljava/nio/ShortBuffer;

    move-result-object v1

    invoke-virtual {v1, v4}, Ljava/nio/ShortBuffer;->get([S)Ljava/nio/ShortBuffer;

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v5

    const/4 v1, 0x1

    aget-object v1, p0, v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    aget-object v7, p0, v3

    invoke-static {v7}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v7

    const/4 v8, 0x3

    aget-object v8, p0, v8

    invoke-static {v8}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v8

    invoke-static {v4, v1, v7, v8, v9}, Lcom/samsung/android/media/slowmo/TimeStretch;->stretch([SIID)[S

    move-result-object v1

    sget-object v4, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "stretched "

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v7, " -> "

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    array-length v7, v1

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v7, " samples in "

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v7

    sub-long/2addr v7, v5

    const-wide/32 v5, 0xf4240

    div-long/2addr v7, v5

    invoke-virtual {v2, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v5, " ms"

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    array-length v2, v1

    mul-int/2addr v2, v3

    invoke-static {v2}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v2

    sget-object v3, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->asShortBuffer()Ljava/nio/ShortBuffer;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/nio/ShortBuffer;->put([S)Ljava/nio/ShortBuffer;

    const/4 v1, 0x4

    aget-object p0, p0, v1

    new-array v1, v0, [Ljava/lang/String;

    invoke-static {p0, v1}, Ljava/nio/file/Paths;->get(Ljava/lang/String;[Ljava/lang/String;)Ljava/nio/file/Path;

    move-result-object p0

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v1

    new-array v0, v0, [Ljava/nio/file/OpenOption;

    invoke-static {p0, v1, v0}, Ljava/nio/file/Files;->write(Ljava/nio/file/Path;[B[Ljava/nio/file/OpenOption;)Ljava/nio/file/Path;

    return-void
.end method

.method private static blacklist pcm16(F)S
    .registers 2

    const/16 v0, 0x7fff

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    invoke-static {v0, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    const/16 v0, -0x8000

    invoke-static {v0, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    int-to-short p0, p0

    return p0
.end method

.method public static blacklist stretch([SIID)[S
    .registers 35

    move-object/from16 v0, p0

    move/from16 v1, p1

    array-length v2, v0

    div-int/2addr v2, v1

    mul-int/lit8 v3, p2, 0x28

    div-int/lit16 v3, v3, 0x3e8

    const/16 v4, 0x40

    invoke-static {v4, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    and-int/lit8 v3, v3, -0x2

    div-int/lit8 v4, v3, 0x2

    mul-int/lit8 v5, p2, 0xc

    div-int/lit16 v5, v5, 0x3e8

    int-to-double v6, v4

    div-double v6, v6, p3

    int-to-double v8, v2

    mul-double v8, v8, p3

    double-to-int v8, v8

    mul-int/lit8 v9, v3, 0x2

    if-lt v2, v9, :cond_1aa

    if-ge v8, v9, :cond_27

    goto/16 :goto_1aa

    :cond_27
    new-array v9, v2, [F

    const/4 v13, 0x2

    if-ne v1, v13, :cond_6e

    const/4 v13, 0x0

    const-wide/16 v14, 0x0

    const-wide/16 v16, 0x0

    :goto_31
    const/high16 v18, 0x3f000000    # 0.5f

    if-ge v13, v2, :cond_53

    mul-int/lit8 v19, v13, 0x2

    aget-short v20, v0, v19

    add-int/lit8 v19, v19, 0x1

    aget-short v19, v0, v19

    add-int v11, v20, v19

    int-to-float v11, v11

    mul-float v11, v11, v18

    sub-int v12, v20, v19

    int-to-float v12, v12

    mul-float v12, v12, v18

    aput v11, v9, v13

    mul-float/2addr v11, v11

    float-to-double v10, v11

    add-double/2addr v14, v10

    mul-float/2addr v12, v12

    float-to-double v10, v12

    add-double v16, v16, v10

    add-int/lit8 v13, v13, 0x1

    goto :goto_31

    :cond_53
    const-wide/high16 v10, 0x4050000000000000L    # 64.0

    mul-double/2addr v14, v10

    cmpg-double v10, v14, v16

    if-gez v10, :cond_79

    const/4 v10, 0x0

    :goto_5b
    if-ge v10, v2, :cond_79

    mul-int/lit8 v11, v10, 0x2

    aget-short v12, v0, v11

    add-int/lit8 v11, v11, 0x1

    aget-short v11, v0, v11

    sub-int/2addr v12, v11

    int-to-float v11, v12

    mul-float v11, v11, v18

    aput v11, v9, v10

    add-int/lit8 v10, v10, 0x1

    goto :goto_5b

    :cond_6e
    const/4 v10, 0x0

    :goto_6f
    if-ge v10, v2, :cond_79

    aget-short v11, v0, v10

    int-to-float v11, v11

    aput v11, v9, v10

    add-int/lit8 v10, v10, 0x1

    goto :goto_6f

    :cond_79
    new-array v10, v3, [F

    const/4 v11, 0x0

    :goto_7c
    if-ge v11, v3, :cond_9b

    int-to-double v12, v11

    const-wide/high16 v14, 0x3fe0000000000000L    # 0.5

    add-double/2addr v12, v14

    const-wide v16, 0x401921fb54442d18L    # 6.283185307179586

    mul-double v12, v12, v16

    move-wide/from16 v16, v14

    int-to-double v14, v3

    div-double/2addr v12, v14

    invoke-static {v12, v13}, Ljava/lang/Math;->cos(D)D

    move-result-wide v12

    mul-double v12, v12, v16

    sub-double v14, v16, v12

    double-to-float v12, v14

    aput v12, v10, v11

    add-int/lit8 v11, v11, 0x1

    goto :goto_7c

    :cond_9b
    mul-int v11, v8, v1

    new-array v12, v11, [S

    move/from16 v16, v5

    move-wide/from16 v17, v6

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    :goto_a6
    int-to-long v5, v13

    move-wide/from16 v21, v5

    int-to-long v5, v4

    mul-long v5, v5, v21

    move-wide/from16 v20, v5

    int-to-long v5, v3

    add-long v5, v20, v5

    add-int v7, v8, v4

    move-wide/from16 v20, v5

    int-to-long v5, v7

    cmp-long v5, v20, v5

    if-gtz v5, :cond_186

    int-to-double v5, v13

    mul-double v5, v5, v17

    invoke-static {v5, v6}, Ljava/lang/Math;->round(D)J

    move-result-wide v5

    long-to-int v5, v5

    if-lez v13, :cond_139

    add-int v6, v14, v4

    sub-int v7, v5, v16

    const/4 v0, 0x0

    invoke-static {v0, v7}, Ljava/lang/Math;->max(II)I

    move-result v7

    sub-int v0, v2, v3

    move/from16 p4, v6

    add-int v6, v5, v16

    invoke-static {v0, v6}, Ljava/lang/Math;->min(II)I

    move-result v6

    move-object/from16 v20, v9

    add-int v9, p4, v3

    if-gt v9, v2, :cond_12b

    if-le v6, v7, :cond_12b

    const-wide v21, -0x39d6c1a6c65f7316L    # -1.0E30

    :goto_e4
    if-gt v7, v6, :cond_126

    const-wide v23, 0x3f50624dd2f1a9fcL    # 0.001

    const/4 v0, 0x0

    const-wide/16 v25, 0x0

    :goto_ee
    if-ge v0, v3, :cond_10e

    add-int v9, v7, v0

    aget v9, v20, v9

    add-int v27, p4, v0

    aget v27, v20, v27

    move/from16 v28, v0

    mul-float v0, v9, v27

    move/from16 v27, v2

    move/from16 v29, v3

    float-to-double v2, v0

    add-double v25, v25, v2

    mul-float/2addr v9, v9

    float-to-double v2, v9

    add-double v23, v23, v2

    add-int/lit8 v0, v28, 0x4

    move/from16 v2, v27

    move/from16 v3, v29

    goto :goto_ee

    :cond_10e
    move/from16 v27, v2

    move/from16 v29, v3

    invoke-static/range {v23 .. v24}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v2

    div-double v25, v25, v2

    cmpl-double v0, v25, v21

    if-lez v0, :cond_11f

    move v5, v7

    move-wide/from16 v21, v25

    :cond_11f
    add-int/lit8 v7, v7, 0x2

    move/from16 v2, v27

    move/from16 v3, v29

    goto :goto_e4

    :cond_126
    move/from16 v27, v2

    move/from16 v29, v3

    goto :goto_13f

    :cond_12b
    move/from16 v27, v2

    move/from16 v29, v3

    invoke-static {v0, v5}, Ljava/lang/Math;->min(II)I

    move-result v0

    const/4 v2, 0x0

    invoke-static {v2, v0}, Ljava/lang/Math;->max(II)I

    move-result v5

    goto :goto_140

    :cond_139
    move/from16 v27, v2

    move/from16 v29, v3

    move-object/from16 v20, v9

    :goto_13f
    const/4 v2, 0x0

    :goto_140
    sub-int v0, v27, v29

    invoke-static {v0, v5}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v2, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    move v3, v2

    :goto_14b
    if-ge v3, v4, :cond_179

    move v5, v2

    :goto_14e
    if-ge v5, v1, :cond_176

    aget v6, v10, v3

    add-int v7, v0, v3

    mul-int/2addr v7, v1

    add-int/2addr v7, v5

    aget-short v7, p0, v7

    int-to-float v7, v7

    mul-float/2addr v6, v7

    if-lez v13, :cond_16a

    add-int v7, v4, v3

    aget v7, v10, v7

    add-int v9, v14, v4

    add-int/2addr v9, v3

    mul-int/2addr v9, v1

    add-int/2addr v9, v5

    aget-short v9, p0, v9

    int-to-float v9, v9

    mul-float/2addr v7, v9

    add-float/2addr v6, v7

    :cond_16a
    add-int/lit8 v7, v15, 0x1

    invoke-static {v6}, Lcom/samsung/android/media/slowmo/TimeStretch;->pcm16(F)S

    move-result v6

    aput-short v6, v12, v15

    add-int/lit8 v5, v5, 0x1

    move v15, v7

    goto :goto_14e

    :cond_176
    add-int/lit8 v3, v3, 0x1

    goto :goto_14b

    :cond_179
    add-int/lit8 v13, v13, 0x1

    move v14, v0

    move-object/from16 v9, v20

    move/from16 v2, v27

    move/from16 v3, v29

    move-object/from16 v0, p0

    goto/16 :goto_a6

    :cond_186
    const/4 v2, 0x0

    move v0, v2

    :goto_188
    if-ge v15, v11, :cond_1a9

    move v3, v2

    :goto_18b
    if-ge v3, v1, :cond_1a6

    add-int/lit8 v5, v15, 0x1

    add-int v6, v4, v0

    aget v6, v10, v6

    add-int v7, v14, v4

    add-int/2addr v7, v0

    mul-int/2addr v7, v1

    add-int/2addr v7, v3

    aget-short v7, p0, v7

    int-to-float v7, v7

    mul-float/2addr v6, v7

    invoke-static {v6}, Lcom/samsung/android/media/slowmo/TimeStretch;->pcm16(F)S

    move-result v6

    aput-short v6, v12, v15

    add-int/lit8 v3, v3, 0x1

    move v15, v5

    goto :goto_18b

    :cond_1a6
    add-int/lit8 v0, v0, 0x1

    goto :goto_188

    :cond_1a9
    return-object v12

    :cond_1aa
    :goto_1aa
    move/from16 v27, v2

    const/4 v2, 0x0

    mul-int v0, v8, v1

    new-array v0, v0, [S

    move v3, v2

    :goto_1b2
    if-ge v3, v8, :cond_1d0

    move v4, v2

    :goto_1b5
    if-ge v4, v1, :cond_1cd

    mul-int v5, v3, v1

    add-int/2addr v5, v4

    add-int/lit8 v6, v27, -0x1

    int-to-double v9, v3

    div-double v9, v9, p3

    double-to-int v7, v9

    invoke-static {v6, v7}, Ljava/lang/Math;->min(II)I

    move-result v6

    mul-int/2addr v6, v1

    add-int/2addr v6, v4

    aget-short v6, p0, v6

    aput-short v6, v0, v5

    add-int/lit8 v4, v4, 0x1

    goto :goto_1b5

    :cond_1cd
    add-int/lit8 v3, v3, 0x1

    goto :goto_1b2

    :cond_1d0
    return-object v0
.end method
