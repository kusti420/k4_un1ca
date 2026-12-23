.class final Lcom/android/systemui/samsung/quicksetting/shoal/ShoalLayout;
.super Ljava/lang/Object;
.source "ShoalLayout.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/systemui/samsung/quicksetting/shoal/ShoalLayout$Search;
    }
.end annotation


# static fields
.field static final MATERIAL_LIVE:F = 0.8333333f

.field static final MAX_PER_ROW:I = 0x6

.field static final MONO_ASCENT:F = 1.02f

.field static final MONO_DESCENT:F = 0.3f

.field static final SEARCH_LIMIT:I = 0x30

.field static final TEXT_ASCENT:F = 0.97f

.field static final TEXT_DESCENT:F = 0.25f

.field private static sCachedCount:I

.field private static sCachedRows:[[I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 14
    const/4 v0, -0x1

    sput v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalLayout;->sCachedCount:I

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static alphaBox([IIII)[F
    .registers 13

    .line 337
    nop

    .line 338
    const/4 v0, -0x1

    const/4 v1, 0x0

    move v4, p1

    move v5, p2

    move v2, v0

    move v3, v1

    :goto_7
    if-ge v3, p2, :cond_26

    .line 339
    mul-int v6, v3, p1

    .line 340
    move v7, v1

    :goto_c
    if-ge v7, p1, :cond_23

    .line 341
    add-int v8, v6, v7

    aget v8, p0, v8

    ushr-int/lit8 v8, v8, 0x18

    if-le v8, p3, :cond_20

    .line 342
    if-ge v7, v4, :cond_19

    move v4, v7

    .line 343
    :cond_19
    if-le v7, v0, :cond_1c

    move v0, v7

    .line 344
    :cond_1c
    if-ge v3, v5, :cond_1f

    move v5, v3

    .line 345
    :cond_1f
    move v2, v3

    .line 340
    :cond_20
    add-int/lit8 v7, v7, 0x1

    goto :goto_c

    .line 338
    :cond_23
    add-int/lit8 v3, v3, 0x1

    goto :goto_7

    .line 349
    :cond_26
    if-gez v0, :cond_2a

    const/4 p0, 0x0

    return-object p0

    .line 350
    :cond_2a
    int-to-float p0, v4

    int-to-float p1, p1

    div-float/2addr p0, p1

    int-to-float p3, v5

    int-to-float p2, p2

    div-float/2addr p3, p2

    const/4 v3, 0x1

    add-int/2addr v0, v3

    int-to-float v0, v0

    div-float/2addr v0, p1

    add-int/2addr v2, v3

    int-to-float p1, v2

    div-float/2addr p1, p2

    const/4 p2, 0x4

    new-array p2, p2, [F

    aput p0, p2, v1

    aput p3, p2, v3

    const/4 p0, 0x2

    aput v0, p2, p0

    const/4 p0, 0x3

    aput p1, p2, p0

    return-object p2
.end method

.method static alternating(II)[[I
    .registers 9

    .line 46
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 47
    nop

    .line 48
    const/4 v1, 0x0

    move v2, v1

    :goto_8
    if-lez p0, :cond_3a

    .line 49
    rem-int/lit8 v3, v2, 0x2

    if-nez v3, :cond_10

    move v3, p1

    goto :goto_12

    :cond_10
    add-int/lit8 v3, p1, -0x1

    :goto_12
    invoke-static {p0, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    .line 51
    sub-int v4, p1, v3

    .line 52
    if-lez v2, :cond_2f

    add-int/lit8 v5, v2, -0x1

    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [I

    const/4 v6, 0x1

    aget v5, v5, v6

    sub-int v5, v4, v5

    rem-int/lit8 v5, v5, 0x2

    if-nez v5, :cond_2f

    if-lez v4, :cond_2e

    const/4 v6, -0x1

    :cond_2e
    add-int/2addr v4, v6

    .line 53
    :cond_2f
    filled-new-array {v3, v4}, [I

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 54
    sub-int/2addr p0, v3

    .line 48
    add-int/lit8 v2, v2, 0x1

    goto :goto_8

    .line 56
    :cond_3a
    new-array p0, v1, [[I

    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [[I

    return-object p0
.end method

.method static detailHeight(I)I
    .registers 2

    .line 24
    int-to-float p0, p0

    const v0, 0x3f19999a    # 0.6f

    mul-float/2addr p0, v0

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0
.end method

.method static editInGrid(II)Z
    .registers 3

    .line 32
    const/4 v0, 0x1

    if-ne p0, v0, :cond_12

    add-int/lit8 p0, p1, 0x1

    invoke-static {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalLayout;->rows(I)[[I

    move-result-object p0

    array-length p0, p0

    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalLayout;->rows(I)[[I

    move-result-object p1

    array-length p1, p1

    if-ne p0, p1, :cond_12

    goto :goto_13

    :cond_12
    const/4 v0, 0x0

    :goto_13
    return v0
.end method

.method static footerMiddle(IIII)I
    .registers 4

    .line 281
    mul-int/lit8 p2, p2, 0x2

    add-int/2addr p1, p2

    mul-int/lit8 p3, p3, 0x4

    add-int/2addr p1, p3

    mul-int/lit8 p1, p1, 0x2

    sub-int/2addr p0, p1

    const/4 p1, 0x0

    invoke-static {p1, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0
.end method

.method static glyphPlacement([FFFFFFFF)Z
    .registers 12

    .line 323
    sub-float v0, p3, p1

    sub-float v1, p4, p2

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 324
    const/4 v1, 0x0

    cmpl-float v2, v0, v1

    const/4 v3, 0x0

    if-lez v2, :cond_27

    cmpg-float v1, p7, v1

    if-gtz v1, :cond_13

    goto :goto_27

    .line 325
    :cond_13
    div-float/2addr p7, v0

    .line 326
    add-float/2addr p1, p3

    mul-float/2addr p1, p7

    const/high16 p3, 0x40000000    # 2.0f

    div-float/2addr p1, p3

    sub-float/2addr p5, p1

    aput p5, p0, v3

    .line 327
    add-float/2addr p2, p4

    mul-float/2addr p2, p7

    div-float/2addr p2, p3

    sub-float/2addr p6, p2

    const/4 p1, 0x1

    aput p6, p0, p1

    .line 328
    const/4 p2, 0x2

    aput p7, p0, p2

    .line 329
    return p1

    .line 324
    :cond_27
    :goto_27
    return v3
.end method

.method static headerLines(FFFF)[F
    .registers 7

    .line 372
    const v0, 0x3fa8f5c2    # 1.3199999f

    mul-float/2addr v0, p1

    .line 373
    const v1, 0x3f9c28f6    # 1.22f

    mul-float/2addr v1, p2

    .line 374
    add-float/2addr v1, v0

    .line 375
    invoke-static {v1, p3}, Ljava/lang/Math;->max(FF)F

    move-result p3

    .line 376
    sub-float v1, p3, v1

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    add-float/2addr p0, v1

    .line 377
    const v1, 0x3f828f5c    # 1.02f

    mul-float/2addr p1, v1

    add-float/2addr p1, p0

    add-float/2addr p0, v0

    const v0, 0x3f7851ec    # 0.97f

    mul-float/2addr p2, v0

    add-float/2addr p0, p2

    const/4 p2, 0x3

    new-array p2, p2, [F

    const/4 v0, 0x0

    aput p1, p2, v0

    const/4 p1, 0x1

    aput p0, p2, p1

    const/4 p0, 0x2

    aput p3, p2, p0

    return-object p2
.end method

.method static honeycomb([[IIIFIF)[I
    .registers 13

    .line 182
    const/4 v6, 0x6

    move-object v0, p0

    move v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move v5, p5

    invoke-static/range {v0 .. v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalLayout;->honeycomb([[IIIFIFI)[I

    move-result-object p0

    return-object p0
.end method

.method static honeycomb([[IIIFIFI)[I
    .registers 26

    .line 187
    move-object/from16 v0, p0

    move/from16 v1, p1

    invoke-static/range {p3 .. p3}, Ljava/lang/Math;->round(F)I

    move-result v2

    add-int/lit8 v3, p6, -0x1

    mul-int v3, v3, p4

    sub-int v4, p2, v3

    div-int v4, v4, p6

    invoke-static {v2, v4}, Ljava/lang/Math;->min(II)I

    move-result v2

    const/4 v4, 0x1

    invoke-static {v4, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    .line 188
    int-to-float v5, v2

    mul-float v5, v5, p5

    div-float v5, v5, p3

    float-to-int v5, v5

    .line 189
    add-int v6, v2, p4

    .line 190
    mul-int v7, p6, v2

    add-int/2addr v7, v3

    sub-int v3, p2, v7

    div-int/lit8 v3, v3, 0x2

    .line 191
    sub-int v7, v2, v5

    invoke-static {v4, v7}, Ljava/lang/Math;->max(II)I

    move-result v7

    .line 192
    mul-int/lit8 v8, v1, 0x2

    add-int/lit8 v8, v8, 0x2

    new-array v8, v8, [I

    .line 193
    nop

    .line 194
    const/4 v9, 0x0

    const/4 v10, -0x1

    move v11, v9

    move v12, v11

    :goto_39
    array-length v13, v0

    if-ge v11, v13, :cond_69

    if-ge v12, v1, :cond_69

    .line 195
    aget-object v13, v0, v11

    aget v13, v13, v4

    mul-int/2addr v13, v6

    div-int/lit8 v13, v13, 0x2

    add-int/2addr v13, v3

    .line 196
    move v14, v9

    :goto_47
    aget-object v15, v0, v11

    aget v15, v15, v9

    if-ge v14, v15, :cond_66

    if-ge v12, v1, :cond_66

    .line 197
    mul-int/lit8 v10, v12, 0x2

    add-int/lit8 v15, v10, 0x2

    mul-int v16, v14, v6

    add-int v16, v13, v16

    aput v16, v8, v15

    .line 198
    add-int/lit8 v10, v10, 0x3

    mul-int v15, v11, v7

    aput v15, v8, v10

    .line 199
    add-int/lit8 v12, v12, 0x1

    .line 200
    nop

    .line 196
    add-int/lit8 v14, v14, 0x1

    move v10, v11

    goto :goto_47

    .line 194
    :cond_66
    add-int/lit8 v11, v11, 0x1

    goto :goto_39

    .line 204
    :cond_69
    array-length v11, v0

    move v13, v9

    .line 205
    :goto_6b
    if-ge v12, v1, :cond_9f

    .line 206
    array-length v10, v0

    sub-int v10, v11, v10

    .line 207
    mul-int/lit8 v14, v12, 0x2

    add-int/lit8 v15, v14, 0x2

    rem-int/lit8 v10, v10, 0x2

    if-nez v10, :cond_7b

    move/from16 v16, v9

    goto :goto_7d

    :cond_7b
    div-int/lit8 v16, v6, 0x2

    :goto_7d
    add-int v16, v3, v16

    mul-int v17, v13, v6

    add-int v16, v16, v17

    aput v16, v8, v15

    .line 208
    add-int/lit8 v14, v14, 0x3

    mul-int v15, v11, v7

    aput v15, v8, v14

    .line 209
    add-int/lit8 v12, v12, 0x1

    .line 210
    nop

    .line 211
    add-int/2addr v13, v4

    sub-int v10, p6, v10

    if-ne v13, v10, :cond_98

    .line 212
    nop

    .line 213
    add-int/lit8 v10, v11, 0x1

    move v13, v9

    goto :goto_99

    .line 211
    :cond_98
    move v10, v11

    .line 215
    :goto_99
    move/from16 v18, v11

    move v11, v10

    move/from16 v10, v18

    goto :goto_6b

    .line 216
    :cond_9f
    aput v2, v8, v9

    .line 217
    if-gez v10, :cond_a4

    goto :goto_a8

    :cond_a4
    add-int/2addr v10, v4

    mul-int/2addr v10, v7

    add-int v9, v10, v5

    :goto_a8
    aput v9, v8, v4

    .line 218
    return-object v8
.end method

.method static honeycombRows(II)[[I
    .registers 8

    .line 64
    const/4 v0, 0x0

    if-gtz p0, :cond_6

    new-array p0, v0, [[I

    return-object p0

    .line 65
    :cond_6
    add-int v1, p0, p1

    add-int/lit8 v1, v1, -0x1

    div-int/2addr v1, p1

    .line 66
    new-instance v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalLayout$Search;

    invoke-direct {v2, p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalLayout$Search;-><init>(II)V

    .line 67
    move v3, v1

    :goto_11
    add-int/lit8 v4, v1, 0x3

    if-gt v3, v4, :cond_28

    .line 68
    invoke-virtual {v2, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalLayout$Search;->run(I)V

    .line 69
    iget-object v4, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalLayout$Search;->best:[[I

    if-eqz v4, :cond_25

    iget v4, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalLayout$Search;->bestScore:I

    add-int/lit8 v5, v3, 0x1

    mul-int/lit16 v5, v5, 0x3e8

    if-ge v4, v5, :cond_25

    goto :goto_28

    .line 67
    :cond_25
    add-int/lit8 v3, v3, 0x1

    goto :goto_11

    .line 71
    :cond_28
    :goto_28
    iget-object v3, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalLayout$Search;->best:[[I

    if-eqz v3, :cond_2f

    iget-object p0, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalLayout$Search;->best:[[I

    return-object p0

    .line 72
    :cond_2f
    new-array v2, v1, [[I

    .line 73
    nop

    :goto_32
    if-ge v0, v1, :cond_47

    .line 74
    mul-int v3, v0, p1

    sub-int v3, p0, v3

    invoke-static {p1, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    .line 75
    sub-int v4, p1, v3

    filled-new-array {v3, v4}, [I

    move-result-object v3

    aput-object v3, v2, v0

    .line 73
    add-int/lit8 v0, v0, 0x1

    goto :goto_32

    .line 77
    :cond_47
    return-object v2
.end method

.method static insetOverlap(II)I
    .registers 3

    .line 293
    const/4 v0, 0x0

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    sub-int/2addr p0, p1

    invoke-static {v0, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0
.end method

.method static junctionCentre(IIIII)[F
    .registers 6

    .line 253
    invoke-static {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalJunctions;->rowAbove(I)I

    move-result p0

    .line 254
    int-to-float p1, p1

    int-to-float p3, p3

    const/high16 v0, 0x40000000    # 2.0f

    div-float/2addr p3, v0

    add-float/2addr p1, p3

    add-int/lit8 p3, p0, 0x1

    mul-int/2addr p3, p2

    mul-int/2addr p0, p4

    add-int/2addr p3, p0

    int-to-float p0, p3

    int-to-float p2, p4

    div-float/2addr p2, v0

    add-float/2addr p0, p2

    const/4 p2, 0x2

    new-array p2, p2, [F

    const/4 p3, 0x0

    aput p1, p2, p3

    const/4 p1, 0x1

    aput p0, p2, p1

    return-object p2
.end method

.method static materialCanvas(FF)Z
    .registers 3

    .line 312
    const/high16 v0, 0x41800000    # 16.0f

    cmpl-float v0, p0, v0

    if-ltz v0, :cond_19

    const/high16 v0, 0x42000000    # 32.0f

    cmpg-float v0, p0, v0

    if-gtz v0, :cond_19

    sub-float/2addr p0, p1

    invoke-static {p0}, Ljava/lang/Math;->abs(F)F

    move-result p0

    const/high16 p1, 0x3f000000    # 0.5f

    cmpg-float p0, p0, p1

    if-gez p0, :cond_19

    const/4 p0, 0x1

    goto :goto_1a

    :cond_19
    const/4 p0, 0x0

    :goto_1a
    return p0
.end method

.method static replaceTree(FF)Z
    .registers 3

    .line 20
    const/4 v0, 0x0

    cmpl-float v0, p1, v0

    if-lez v0, :cond_11

    invoke-static {p1}, Ljava/lang/Float;->isFinite(F)Z

    move-result v0

    if-eqz v0, :cond_11

    cmpl-float p0, p1, p0

    if-eqz p0, :cond_11

    const/4 p0, 0x1

    goto :goto_12

    :cond_11
    const/4 p0, 0x0

    :goto_12
    return p0
.end method

.method static rows(I)[[I
    .registers 3

    .line 37
    sget v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalLayout;->sCachedCount:I

    if-ne p0, v0, :cond_8

    sget-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalLayout;->sCachedRows:[[I

    if-nez v0, :cond_1a

    .line 38
    :cond_8
    const/16 v0, 0x30

    const/4 v1, 0x6

    if-le p0, v0, :cond_12

    invoke-static {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalLayout;->alternating(II)[[I

    move-result-object v0

    goto :goto_16

    :cond_12
    invoke-static {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalLayout;->honeycombRows(II)[[I

    move-result-object v0

    :goto_16
    sput-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalLayout;->sCachedRows:[[I

    .line 39
    sput p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalLayout;->sCachedCount:I

    .line 41
    :cond_1a
    sget-object p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalLayout;->sCachedRows:[[I

    return-object p0
.end method

.method static scoopCentres(IIIIZ)[F
    .registers 6

    .line 272
    int-to-float p2, p2

    const/high16 v0, 0x40000000    # 2.0f

    div-float/2addr p2, v0

    int-to-float p3, p3

    div-float/2addr p3, v0

    .line 273
    if-eqz p4, :cond_b

    int-to-float p0, p0

    add-float/2addr p0, p2

    goto :goto_c

    :cond_b
    neg-float p0, p2

    :goto_c
    neg-float p2, p3

    int-to-float p1, p1

    add-float/2addr p1, p3

    const/4 p3, 0x3

    new-array p3, p3, [F

    const/4 p4, 0x0

    aput p0, p3, p4

    const/4 p0, 0x1

    aput p2, p3, p0

    const/4 p0, 0x2

    aput p1, p3, p0

    return-object p3
.end method

.method static scooped(I[I)Z
    .registers 6

    .line 259
    invoke-static {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalJunctions;->below(I)I

    move-result p0

    .line 260
    const/4 v0, -0x1

    const/4 v1, 0x0

    if-eq p0, v0, :cond_19

    if-nez p1, :cond_b

    goto :goto_19

    .line 261
    :cond_b
    array-length v0, p1

    move v2, v1

    :goto_d
    if-ge v2, v0, :cond_18

    aget v3, p1, v2

    if-ne v3, p0, :cond_15

    const/4 p0, 0x1

    return p0

    :cond_15
    add-int/lit8 v2, v2, 0x1

    goto :goto_d

    .line 262
    :cond_18
    return v1

    .line 260
    :cond_19
    :goto_19
    return v1
.end method

.method static textCentres([FFFFFF)V
    .registers 10

    .line 230
    invoke-static {p4}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    const/high16 v3, 0x40000000    # 2.0f

    if-eqz v0, :cond_12

    .line 231
    div-float/2addr p1, v3

    aput p1, p0, v2

    .line 232
    const/high16 p1, 0x7fc00000    # Float.NaN

    aput p1, p0, v1

    .line 233
    return-void

    .line 235
    :cond_12
    add-float/2addr p2, p3

    div-float/2addr p2, v3

    add-float/2addr p5, p4

    div-float/2addr p5, v3

    add-float/2addr p5, p2

    sub-float/2addr p1, p5

    div-float/2addr p1, v3

    .line 236
    div-float/2addr p3, v3

    add-float/2addr p3, p1

    aput p3, p0, v2

    .line 237
    add-float/2addr p1, p2

    div-float/2addr p4, v3

    add-float/2addr p1, p4

    aput p1, p0, v1

    .line 238
    return-void
.end method

.method static wideBlockHeight(III)I
    .registers 4

    .line 244
    const/4 v0, 0x0

    invoke-static {p0, v0}, Ljava/lang/Math;->max(II)I

    move-result p0

    add-int/lit8 p0, p0, 0x1

    div-int/lit8 p0, p0, 0x2

    .line 245
    if-nez p0, :cond_c

    goto :goto_12

    :cond_c
    mul-int/2addr p1, p0

    add-int/lit8 p0, p0, -0x1

    mul-int/2addr p0, p2

    add-int v0, p1, p0

    :goto_12
    return v0
.end method
