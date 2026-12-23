.class final Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;
.super Landroid/view/ViewGroup;
.source "ShoalGrid.java"


# instance fields
.field private blockLeft:I

.field private final density:F

.field private fit:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;

.field private honey:[I

.field private honeyLeft:I

.field private honeyTop:I

.field private honeyWidth:I

.field junctionAt:[I

.field private junctions:I

.field layoutGeneration:I

.field wideCount:I

.field private wideWidth:I


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .registers 4

    .line 35
    invoke-direct {p0, p1}, Landroid/view/ViewGroup;-><init>(Landroid/content/Context;)V

    .line 26
    const/4 v0, 0x0

    new-array v1, v0, [I

    iput-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->junctionAt:[I

    .line 36
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->density:F

    iput p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->density:F

    .line 37
    iget p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->density:F

    invoke-static {v0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;->of(IF)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;

    move-result-object p1

    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->fit:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;

    .line 38
    return-void
.end method

.method private besideCells(II)[I
    .registers 10

    .line 76
    invoke-static {p1, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalLayout;->honeycombRows(II)[[I

    move-result-object v0

    invoke-direct {p0, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->besideWidth(I)I

    move-result v2

    const/high16 v1, 0x42400000    # 48.0f

    iget v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->density:F

    mul-float/2addr v3, v1

    .line 77
    const/high16 v1, 0x41000000    # 8.0f

    invoke-direct {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->px(F)I

    move-result v4

    const/high16 v1, 0x40d00000    # 6.5f

    iget v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->density:F

    mul-float/2addr v5, v1

    .line 76
    move v1, p1

    move v6, p2

    invoke-static/range {v0 .. v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalLayout;->honeycomb([[IIIFIFI)[I

    move-result-object p1

    return-object p1
.end method

.method private besideWidth(I)I
    .registers 4

    .line 81
    const/high16 v0, 0x42400000    # 48.0f

    invoke-direct {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->px(F)I

    move-result v0

    mul-int/2addr v0, p1

    add-int/lit8 p1, p1, -0x1

    const/high16 v1, 0x41000000    # 8.0f

    invoke-direct {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->px(F)I

    move-result v1

    mul-int/2addr p1, v1

    add-int/2addr v0, p1

    return v0
.end method

.method private cells(II)[I
    .registers 9

    .line 85
    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalLayout;->rows(I)[[I

    move-result-object v0

    const/high16 v1, 0x42400000    # 48.0f

    iget v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->density:F

    mul-float v3, v2, v1

    .line 86
    const/high16 v1, 0x41000000    # 8.0f

    invoke-direct {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->px(F)I

    move-result v4

    const/high16 v1, 0x40d00000    # 6.5f

    iget v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->density:F

    mul-float v5, v2, v1

    .line 85
    move v1, p1

    move v2, p2

    invoke-static/range {v0 .. v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalLayout;->honeycomb([[IIIFIF)[I

    move-result-object p1

    return-object p1
.end method

.method private px(F)I
    .registers 3

    .line 41
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->density:F

    mul-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    return p1
.end method


# virtual methods
.method fitBeside(I)[I
    .registers 5

    .line 58
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->getChildCount()I

    move-result v0

    iget v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->wideCount:I

    invoke-static {v1, v0}, Ljava/lang/Math;->min(II)I

    move-result v1

    sub-int/2addr v0, v1

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->junctionAt:[I

    array-length v2, v2

    invoke-static {v2, v0}, Ljava/lang/Math;->min(II)I

    move-result v2

    sub-int/2addr v0, v2

    .line 59
    if-lez v0, :cond_1d

    invoke-direct {p0, v0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->besideCells(II)[I

    move-result-object p1

    const/4 v0, 0x1

    aget p1, p1, v0

    goto :goto_1e

    :cond_1d
    const/4 p1, 0x0

    :goto_1e
    filled-new-array {v1, p1}, [I

    move-result-object p1

    return-object p1
.end method

.method fitPage(I)[I
    .registers 5

    .line 52
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->getChildCount()I

    move-result v0

    iget v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->wideCount:I

    invoke-static {v1, v0}, Ljava/lang/Math;->min(II)I

    move-result v1

    sub-int/2addr v0, v1

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->junctionAt:[I

    array-length v2, v2

    invoke-static {v2, v0}, Ljava/lang/Math;->min(II)I

    move-result v2

    sub-int/2addr v0, v2

    .line 53
    if-lez v0, :cond_29

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->contentCapPx(Landroid/content/Context;)I

    move-result v2

    invoke-static {p1, v2}, Ljava/lang/Math;->min(II)I

    move-result p1

    invoke-direct {p0, v0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->cells(II)[I

    move-result-object p1

    const/4 v0, 0x1

    aget p1, p1, v0

    goto :goto_2a

    :cond_29
    const/4 p1, 0x0

    :goto_2a
    filled-new-array {v1, p1}, [I

    move-result-object p1

    return-object p1
.end method

.method public hasOverlappingRendering()Z
    .registers 2

    .line 223
    const/4 v0, 0x0

    return v0
.end method

.method namesFit(III)Z
    .registers 8

    .line 64
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->getChildCount()I

    move-result v0

    iget v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->wideCount:I

    invoke-static {v1, v0}, Ljava/lang/Math;->min(II)I

    move-result v1

    sub-int/2addr v0, v1

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->junctionAt:[I

    array-length v2, v2

    invoke-static {v2, v0}, Ljava/lang/Math;->min(II)I

    move-result v2

    sub-int/2addr v0, v2

    .line 65
    const/4 v2, 0x1

    if-eqz v1, :cond_4b

    if-nez v0, :cond_19

    goto :goto_4b

    .line 66
    :cond_19
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->getPaddingLeft()I

    move-result v0

    sub-int/2addr p1, v0

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->getPaddingRight()I

    move-result v0

    sub-int/2addr p1, v0

    invoke-direct {p0, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->besideWidth(I)I

    move-result p2

    sub-int/2addr p1, p2

    sub-int/2addr p1, p3

    .line 67
    const/high16 p2, 0x41000000    # 8.0f

    invoke-direct {p0, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->px(F)I

    move-result p2

    sub-int/2addr p1, p2

    div-int/lit8 p1, p1, 0x2

    .line 68
    const/4 p2, 0x0

    move p3, p2

    :goto_34
    if-ge p3, v1, :cond_4a

    .line 69
    invoke-virtual {p0, p3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    .line 70
    instance-of v3, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;

    if-eqz v3, :cond_47

    check-cast v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;

    invoke-virtual {v0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->nameFits(I)Z

    move-result v0

    if-nez v0, :cond_47

    return p2

    .line 68
    :cond_47
    add-int/lit8 p3, p3, 0x1

    goto :goto_34

    .line 72
    :cond_4a
    return v2

    .line 65
    :cond_4b
    :goto_4b
    return v2
.end method

.method protected onLayout(ZIIII)V
    .registers 23

    .line 186
    move-object/from16 v0, p0

    iget v1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->layoutGeneration:I

    const/4 v2, 0x1

    add-int/2addr v1, v2

    iput v1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->layoutGeneration:I

    .line 187
    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->getChildCount()I

    move-result v1

    .line 188
    iget v3, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->wideCount:I

    invoke-static {v3, v1}, Ljava/lang/Math;->min(II)I

    move-result v3

    .line 189
    iget v4, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->junctions:I

    add-int/2addr v4, v3

    invoke-static {v4, v1}, Ljava/lang/Math;->min(II)I

    move-result v4

    .line 190
    const/high16 v5, 0x41000000    # 8.0f

    invoke-direct {v0, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->px(F)I

    move-result v5

    .line 191
    iget-object v6, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->fit:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;

    iget v6, v6, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;->wide:I

    iget-object v7, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->fit:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;

    iget v7, v7, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;->rowGap:I

    .line 192
    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->getLayoutDirection()I

    move-result v8

    const/4 v9, 0x0

    if-ne v8, v2, :cond_30

    move v8, v2

    goto :goto_31

    :cond_30
    move v8, v9

    .line 193
    :goto_31
    move v10, v9

    :goto_32
    if-ge v10, v3, :cond_5a

    .line 195
    rem-int/lit8 v11, v10, 0x2

    if-eqz v8, :cond_3a

    rsub-int/lit8 v11, v11, 0x1

    .line 196
    :cond_3a
    iget v12, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->blockLeft:I

    iget v13, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->wideWidth:I

    add-int/2addr v13, v5

    mul-int/2addr v11, v13

    add-int/2addr v12, v11

    .line 197
    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->getPaddingTop()I

    move-result v11

    div-int/lit8 v13, v10, 0x2

    add-int v14, v6, v7

    mul-int/2addr v13, v14

    add-int/2addr v11, v13

    .line 198
    invoke-virtual {v0, v10}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->getChildAt(I)Landroid/view/View;

    move-result-object v13

    iget v14, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->wideWidth:I

    add-int/2addr v14, v12

    add-int v15, v11, v6

    invoke-virtual {v13, v12, v11, v14, v15}, Landroid/view/View;->layout(IIII)V

    .line 193
    add-int/lit8 v10, v10, 0x1

    goto :goto_32

    .line 200
    :cond_5a
    const/high16 v10, 0x42380000    # 46.0f

    invoke-direct {v0, v10}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->px(F)I

    move-result v10

    .line 201
    move v11, v3

    :goto_61
    if-ge v11, v4, :cond_99

    .line 203
    iget-object v12, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->junctionAt:[I

    sub-int v13, v11, v3

    aget v12, v12, v13

    iget v13, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->wideWidth:I

    invoke-static {v12, v13, v6, v5, v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalLayout;->junctionCentre(IIIII)[F

    move-result-object v12

    .line 204
    iget v13, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->blockLeft:I

    aget v14, v12, v9

    int-to-float v15, v10

    const/high16 v16, 0x40000000    # 2.0f

    div-float v15, v15, v16

    sub-float/2addr v14, v15

    invoke-static {v14}, Ljava/lang/Math;->round(F)I

    move-result v14

    add-int/2addr v13, v14

    .line 205
    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->getPaddingTop()I

    move-result v14

    aget v12, v12, v2

    sub-float/2addr v12, v15

    invoke-static {v12}, Ljava/lang/Math;->round(F)I

    move-result v12

    add-int/2addr v14, v12

    .line 206
    invoke-virtual {v0, v11}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->getChildAt(I)Landroid/view/View;

    move-result-object v12

    add-int v15, v13, v10

    add-int v2, v14, v10

    invoke-virtual {v12, v13, v14, v15, v2}, Landroid/view/View;->layout(IIII)V

    .line 201
    add-int/lit8 v11, v11, 0x1

    const/4 v2, 0x1

    goto :goto_61

    .line 208
    :cond_99
    iget-object v2, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->honey:[I

    .line 209
    if-nez v2, :cond_9e

    return-void

    .line 210
    :cond_9e
    move v3, v4

    :goto_9f
    if-ge v3, v1, :cond_d2

    .line 211
    sub-int v5, v3, v4

    mul-int/lit8 v5, v5, 0x2

    add-int/lit8 v5, v5, 0x2

    .line 212
    add-int/lit8 v6, v5, 0x1

    array-length v7, v2

    if-lt v6, v7, :cond_ad

    goto :goto_d2

    .line 213
    :cond_ad
    invoke-virtual {v0, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->getChildAt(I)Landroid/view/View;

    move-result-object v7

    .line 216
    iget v10, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->honeyLeft:I

    if-eqz v8, :cond_be

    iget v11, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->honeyWidth:I

    aget v5, v2, v5

    sub-int/2addr v11, v5

    aget v5, v2, v9

    sub-int/2addr v11, v5

    goto :goto_c0

    :cond_be
    aget v11, v2, v5

    :goto_c0
    add-int/2addr v10, v11

    iget v5, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->honeyTop:I

    aget v6, v2, v6

    add-int/2addr v5, v6

    .line 217
    aget v6, v2, v9

    add-int/2addr v6, v10

    aget v11, v2, v9

    add-int/2addr v11, v5

    invoke-virtual {v7, v10, v5, v6, v11}, Landroid/view/View;->layout(IIII)V

    .line 210
    add-int/lit8 v3, v3, 0x1

    goto :goto_9f

    .line 219
    :cond_d2
    :goto_d2
    return-void
.end method

.method protected onMeasure(II)V
    .registers 33

    .line 98
    move-object/from16 v0, p0

    invoke-static/range {p1 .. p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v1

    .line 99
    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->getPaddingLeft()I

    move-result v2

    sub-int v2, v1, v2

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->getPaddingRight()I

    move-result v3

    sub-int/2addr v2, v3

    const/4 v3, 0x0

    invoke-static {v3, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    .line 100
    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-static {v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->contentCapPx(Landroid/content/Context;)I

    move-result v4

    invoke-static {v2, v4}, Ljava/lang/Math;->min(II)I

    move-result v4

    .line 101
    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->getPaddingLeft()I

    move-result v5

    sub-int/2addr v2, v4

    const/4 v6, 0x2

    div-int/2addr v2, v6

    add-int/2addr v5, v2

    .line 102
    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->getChildCount()I

    move-result v2

    .line 103
    iget v7, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->wideCount:I

    invoke-static {v7, v2}, Ljava/lang/Math;->min(II)I

    move-result v7

    .line 104
    iget-object v8, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->junctionAt:[I

    array-length v8, v8

    sub-int v9, v2, v7

    invoke-static {v8, v9}, Ljava/lang/Math;->min(II)I

    move-result v8

    iput v8, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->junctions:I

    .line 105
    iget v8, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->junctions:I

    add-int/2addr v8, v7

    .line 106
    sub-int v9, v2, v8

    .line 107
    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->getPaddingTop()I

    move-result v10

    .line 108
    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->getLayoutDirection()I

    move-result v11

    const/4 v12, 0x1

    if-ne v11, v12, :cond_51

    move v11, v12

    goto :goto_52

    :cond_51
    move v11, v3

    .line 111
    :goto_52
    const/high16 v13, 0x41000000    # 8.0f

    invoke-direct {v0, v13}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->px(F)I

    move-result v13

    .line 112
    iget-object v14, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->fit:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;

    iget v14, v14, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;->wide:I

    iget-object v15, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->fit:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;

    iget v15, v15, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;->rowGap:I

    .line 114
    move/from16 p1, v6

    iget-object v6, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->fit:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;

    iget v6, v6, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;->perRow:I

    if-lez v6, :cond_6e

    if-lez v7, :cond_6e

    if-lez v9, :cond_6e

    move v6, v12

    goto :goto_6f

    :cond_6e
    move v6, v3

    .line 115
    :goto_6f
    if-eqz v6, :cond_7c

    move/from16 p2, v12

    iget-object v12, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->fit:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;

    iget v12, v12, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;->perRow:I

    invoke-direct {v0, v12}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->besideWidth(I)I

    move-result v12

    goto :goto_7f

    :cond_7c
    move/from16 p2, v12

    move v12, v4

    .line 116
    :goto_7f
    if-eqz v6, :cond_91

    sub-int v16, v4, v12

    iget-object v3, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->fit:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;

    iget v3, v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;->sectionGap:I

    sub-int v3, v16, v3

    move/from16 v16, v5

    const/4 v5, 0x0

    invoke-static {v5, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    goto :goto_94

    :cond_91
    move/from16 v16, v5

    move v3, v4

    .line 117
    :goto_94
    if-eqz v6, :cond_9b

    if-eqz v11, :cond_9b

    sub-int v5, v4, v3

    goto :goto_9c

    :cond_9b
    const/4 v5, 0x0

    :goto_9c
    add-int v5, v16, v5

    iput v5, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->blockLeft:I

    .line 118
    if-eqz v6, :cond_a7

    if-nez v11, :cond_a7

    sub-int v5, v4, v12

    goto :goto_a8

    :cond_a7
    const/4 v5, 0x0

    :goto_a8
    add-int v5, v16, v5

    iput v5, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->honeyLeft:I

    .line 119
    iput v12, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->honeyWidth:I

    .line 120
    sub-int/2addr v3, v13

    div-int/lit8 v3, v3, 0x2

    const/4 v5, 0x0

    invoke-static {v5, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    iput v3, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->wideWidth:I

    .line 121
    iget v3, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->density:F

    const/high16 v5, 0x42380000    # 46.0f

    mul-float/2addr v3, v5

    const/high16 v12, 0x40000000    # 2.0f

    div-float v23, v3, v12

    .line 123
    nop

    .line 124
    if-eqz v6, :cond_fd

    iget v12, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->wideWidth:I

    int-to-float v12, v12

    const/high16 v16, 0x43160000    # 150.0f

    iget v3, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->density:F

    mul-float v3, v3, v16

    cmpg-float v3, v12, v3

    if-gez v3, :cond_fd

    .line 125
    const/high16 v3, 0x3f800000    # 1.0f

    const/4 v12, 0x0

    :goto_d4
    if-ge v12, v7, :cond_fa

    invoke-virtual {v0, v12}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->getChildAt(I)Landroid/view/View;

    move-result-object v5

    instance-of v5, v5, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;

    if-eqz v5, :cond_f1

    .line 126
    invoke-virtual {v0, v12}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->getChildAt(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;

    move/from16 v24, v6

    iget v6, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->wideWidth:I

    invoke-virtual {v5, v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->wordScale(I)F

    move-result v5

    invoke-static {v3, v5}, Ljava/lang/Math;->min(FF)F

    move-result v3

    goto :goto_f3

    .line 125
    :cond_f1
    move/from16 v24, v6

    :goto_f3
    add-int/lit8 v12, v12, 0x1

    move/from16 v6, v24

    const/high16 v5, 0x42380000    # 46.0f

    goto :goto_d4

    :cond_fa
    move/from16 v24, v6

    goto :goto_101

    .line 124
    :cond_fd
    move/from16 v24, v6

    .line 129
    const/high16 v3, 0x3f800000    # 1.0f

    :goto_101
    iget v5, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->junctions:I

    new-array v5, v5, [I

    .line 130
    iget-object v6, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->junctionAt:[I

    iget v12, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->junctions:I

    move/from16 v25, v10

    const/4 v10, 0x0

    invoke-static {v6, v10, v5, v10, v12}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 131
    const/4 v6, 0x0

    :goto_110
    const/high16 v10, 0x40000000    # 2.0f

    if-ge v6, v7, :cond_17c

    .line 132
    invoke-virtual {v0, v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->getChildAt(I)Landroid/view/View;

    move-result-object v12

    .line 133
    move/from16 v26, v6

    iget v6, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->wideWidth:I

    invoke-static {v6, v10}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v6

    .line 134
    invoke-static {v14, v10}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v10

    .line 133
    invoke-virtual {v12, v6, v10}, Landroid/view/View;->measure(II)V

    .line 135
    instance-of v6, v12, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;

    if-eqz v6, :cond_171

    .line 136
    check-cast v12, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;

    invoke-virtual {v12, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->setTextScale(F)V

    .line 137
    div-int/lit8 v6, v26, 0x2

    .line 138
    add-int/lit8 v10, v6, -0x1

    invoke-static {v10, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalLayout;->scooped(I[I)Z

    move-result v10

    .line 139
    invoke-static {v6, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalLayout;->scooped(I[I)Z

    move-result v6

    .line 141
    rem-int/lit8 v18, v26, 0x2

    move/from16 v27, v3

    if-nez v18, :cond_145

    move/from16 v3, p2

    goto :goto_146

    :cond_145
    const/4 v3, 0x0

    :goto_146
    if-eq v3, v11, :cond_14b

    move/from16 v3, p2

    goto :goto_14c

    :cond_14b
    const/4 v3, 0x0

    .line 142
    :goto_14c
    move-object/from16 v28, v5

    iget v5, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->wideWidth:I

    invoke-static {v5, v14, v13, v15, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalLayout;->scoopCentres(IIIIZ)[F

    move-result-object v3

    .line 143
    const/high16 v5, 0x7fc00000    # Float.NaN

    if-eqz v10, :cond_15d

    aget v10, v3, p2

    move/from16 v20, v10

    goto :goto_15f

    :cond_15d
    move/from16 v20, v5

    .line 144
    :goto_15f
    if-eqz v6, :cond_163

    aget v5, v3, p1

    :cond_163
    move/from16 v21, v5

    const/16 v17, 0x0

    aget v22, v3, v17

    .line 143
    const/16 v19, 0x0

    move-object/from16 v18, v12

    invoke-virtual/range {v18 .. v23}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->setShape(IFFFF)V

    goto :goto_175

    .line 135
    :cond_171
    move/from16 v27, v3

    move-object/from16 v28, v5

    .line 131
    :goto_175
    add-int/lit8 v6, v26, 0x1

    move/from16 v3, v27

    move-object/from16 v5, v28

    goto :goto_110

    .line 147
    :cond_17c
    const/high16 v3, 0x42380000    # 46.0f

    invoke-direct {v0, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->px(F)I

    move-result v3

    .line 148
    move v5, v7

    :goto_183
    if-ge v5, v8, :cond_1ac

    .line 149
    invoke-virtual {v0, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->getChildAt(I)Landroid/view/View;

    move-result-object v6

    .line 150
    invoke-static {v3, v10}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v11

    .line 151
    invoke-static {v3, v10}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v12

    .line 150
    invoke-virtual {v6, v11, v12}, Landroid/view/View;->measure(II)V

    .line 152
    instance-of v11, v6, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;

    if-eqz v11, :cond_1a9

    .line 153
    move-object/from16 v18, v6

    check-cast v18, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v19, 0x2

    const/high16 v20, 0x7fc00000    # Float.NaN

    const/high16 v21, 0x7fc00000    # Float.NaN

    invoke-virtual/range {v18 .. v23}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->setShape(IFFFF)V

    .line 148
    :cond_1a9
    add-int/lit8 v5, v5, 0x1

    goto :goto_183

    .line 156
    :cond_1ac
    nop

    .line 157
    if-lez v7, :cond_1c5

    .line 158
    invoke-static {v7, v14, v15}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalLayout;->wideBlockHeight(III)I

    move-result v3

    add-int v3, v25, v3

    .line 159
    nop

    .line 160
    if-lez v9, :cond_1c3

    iget-object v5, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->fit:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;

    iget v5, v5, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;->sectionGap:I

    add-int/2addr v5, v3

    move/from16 v29, v5

    move v5, v3

    move/from16 v3, v29

    goto :goto_1c8

    :cond_1c3
    move v5, v3

    goto :goto_1c8

    .line 157
    :cond_1c5
    move/from16 v3, v25

    move v5, v3

    .line 162
    :goto_1c8
    if-eqz v24, :cond_1ce

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->getPaddingTop()I

    move-result v3

    .line 163
    :cond_1ce
    iput v3, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->honeyTop:I

    .line 164
    if-lez v9, :cond_211

    .line 165
    if-eqz v24, :cond_1dd

    iget-object v4, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->fit:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;

    iget v4, v4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;->perRow:I

    invoke-direct {v0, v9, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->besideCells(II)[I

    move-result-object v4

    goto :goto_1e1

    :cond_1dd
    invoke-direct {v0, v9, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->cells(II)[I

    move-result-object v4

    :goto_1e1
    iput-object v4, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->honey:[I

    .line 166
    iget-object v4, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->honey:[I

    const/16 v17, 0x0

    aget v4, v4, v17

    invoke-static {v4, v10}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v4

    .line 167
    nop

    :goto_1ee
    if-ge v8, v2, :cond_20b

    .line 168
    invoke-virtual {v0, v8}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->getChildAt(I)Landroid/view/View;

    move-result-object v6

    .line 169
    invoke-virtual {v6, v4, v4}, Landroid/view/View;->measure(II)V

    .line 170
    instance-of v7, v6, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;

    if-eqz v7, :cond_208

    .line 171
    move-object v9, v6

    check-cast v9, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v10, 0x1

    const/high16 v11, 0x7fc00000    # Float.NaN

    const/high16 v12, 0x7fc00000    # Float.NaN

    invoke-virtual/range {v9 .. v14}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->setShape(IFFFF)V

    .line 167
    :cond_208
    add-int/lit8 v8, v8, 0x1

    goto :goto_1ee

    .line 174
    :cond_20b
    iget-object v2, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->honey:[I

    aget v2, v2, p2

    add-int/2addr v3, v2

    .line 175
    goto :goto_214

    .line 176
    :cond_211
    const/4 v2, 0x0

    iput-object v2, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->honey:[I

    .line 178
    :goto_214
    if-eqz v24, :cond_21a

    invoke-static {v3, v5}, Ljava/lang/Math;->max(II)I

    move-result v3

    .line 179
    :cond_21a
    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->getPaddingBottom()I

    move-result v2

    add-int/2addr v3, v2

    invoke-virtual {v0, v1, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->setMeasuredDimension(II)V

    .line 180
    return-void
.end method

.method setFit(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;)V
    .registers 3

    .line 45
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->fit:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;

    if-ne p1, v0, :cond_5

    return-void

    .line 46
    :cond_5
    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->fit:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;

    .line 47
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->requestLayout()V

    .line 48
    return-void
.end method

.method setStructure(I[I)V
    .registers 4

    .line 91
    const/4 v0, 0x0

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->wideCount:I

    .line 92
    if-eqz p2, :cond_a

    goto :goto_c

    :cond_a
    new-array p2, v0, [I

    :goto_c
    iput-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->junctionAt:[I

    .line 93
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->requestLayout()V

    .line 94
    return-void
.end method
