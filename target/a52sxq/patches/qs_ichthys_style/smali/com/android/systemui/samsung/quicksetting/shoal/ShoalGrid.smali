.class final Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;
.super Landroid/view/ViewGroup;
.source "ShoalGrid.java"


# instance fields
.field private final density:F

.field private fit:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;

.field private honey:[I

.field private honeyTop:I

.field private innerLeft:I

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

.method private cells(II)[I
    .registers 9

    .line 57
    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalLayout;->rows(I)[[I

    move-result-object v0

    const/high16 v1, 0x42400000    # 48.0f

    iget v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->density:F

    mul-float v3, v2, v1

    .line 58
    const/high16 v1, 0x41000000    # 8.0f

    invoke-direct {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->px(F)I

    move-result v4

    const/high16 v1, 0x40d00000    # 6.5f

    iget v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->density:F

    mul-float v5, v2, v1

    .line 57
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

    .line 175
    const/4 v0, 0x0

    return v0
.end method

.method protected onLayout(ZIIII)V
    .registers 16

    .line 139
    iget p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->layoutGeneration:I

    const/4 p2, 0x1

    add-int/2addr p1, p2

    iput p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->layoutGeneration:I

    .line 140
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->getChildCount()I

    move-result p1

    .line 141
    iget p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->wideCount:I

    invoke-static {p3, p1}, Ljava/lang/Math;->min(II)I

    move-result p3

    .line 142
    iget p4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->junctions:I

    add-int/2addr p4, p3

    invoke-static {p4, p1}, Ljava/lang/Math;->min(II)I

    move-result p4

    .line 143
    const/high16 p5, 0x41000000    # 8.0f

    invoke-direct {p0, p5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->px(F)I

    move-result p5

    .line 144
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->fit:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;

    iget v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;->wide:I

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->fit:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;

    iget v1, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;->rowGap:I

    .line 145
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->getLayoutDirection()I

    move-result v2

    const/4 v3, 0x0

    if-ne v2, p2, :cond_2e

    move v2, p2

    goto :goto_2f

    :cond_2e
    move v2, v3

    .line 146
    :goto_2f
    move v4, v3

    :goto_30
    if-ge v4, p3, :cond_58

    .line 148
    rem-int/lit8 v5, v4, 0x2

    if-eqz v2, :cond_38

    rsub-int/lit8 v5, v5, 0x1

    .line 149
    :cond_38
    iget v6, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->innerLeft:I

    iget v7, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->wideWidth:I

    add-int/2addr v7, p5

    mul-int/2addr v5, v7

    add-int/2addr v6, v5

    .line 150
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->getPaddingTop()I

    move-result v5

    div-int/lit8 v7, v4, 0x2

    add-int v8, v0, v1

    mul-int/2addr v7, v8

    add-int/2addr v5, v7

    .line 151
    invoke-virtual {p0, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->getChildAt(I)Landroid/view/View;

    move-result-object v7

    iget v8, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->wideWidth:I

    add-int/2addr v8, v6

    add-int v9, v5, v0

    invoke-virtual {v7, v6, v5, v8, v9}, Landroid/view/View;->layout(IIII)V

    .line 146
    add-int/lit8 v4, v4, 0x1

    goto :goto_30

    .line 153
    :cond_58
    const/high16 v2, 0x42380000    # 46.0f

    invoke-direct {p0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->px(F)I

    move-result v2

    .line 154
    move v4, p3

    :goto_5f
    if-ge v4, p4, :cond_95

    .line 156
    iget-object v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->junctionAt:[I

    sub-int v6, v4, p3

    aget v5, v5, v6

    iget v6, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->wideWidth:I

    invoke-static {v5, v6, v0, p5, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalLayout;->junctionCentre(IIIII)[F

    move-result-object v5

    .line 157
    iget v6, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->innerLeft:I

    aget v7, v5, v3

    int-to-float v8, v2

    const/high16 v9, 0x40000000    # 2.0f

    div-float/2addr v8, v9

    sub-float/2addr v7, v8

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v7

    add-int/2addr v6, v7

    .line 158
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->getPaddingTop()I

    move-result v7

    aget v5, v5, p2

    sub-float/2addr v5, v8

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    add-int/2addr v7, v5

    .line 159
    invoke-virtual {p0, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->getChildAt(I)Landroid/view/View;

    move-result-object v5

    add-int v8, v6, v2

    add-int v9, v7, v2

    invoke-virtual {v5, v6, v7, v8, v9}, Landroid/view/View;->layout(IIII)V

    .line 154
    add-int/lit8 v4, v4, 0x1

    goto :goto_5f

    .line 161
    :cond_95
    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->honey:[I

    .line 162
    if-nez p2, :cond_9a

    return-void

    .line 163
    :cond_9a
    move p3, p4

    :goto_9b
    if-ge p3, p1, :cond_c3

    .line 164
    sub-int p5, p3, p4

    mul-int/lit8 p5, p5, 0x2

    add-int/lit8 p5, p5, 0x2

    .line 165
    add-int/lit8 v0, p5, 0x1

    array-length v1, p2

    if-lt v0, v1, :cond_a9

    goto :goto_c3

    .line 166
    :cond_a9
    invoke-virtual {p0, p3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    .line 168
    iget v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->innerLeft:I

    aget p5, p2, p5

    add-int/2addr v2, p5

    iget p5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->honeyTop:I

    aget v0, p2, v0

    add-int/2addr p5, v0

    .line 169
    aget v0, p2, v3

    add-int/2addr v0, v2

    aget v4, p2, v3

    add-int/2addr v4, p5

    invoke-virtual {v1, v2, p5, v0, v4}, Landroid/view/View;->layout(IIII)V

    .line 163
    add-int/lit8 p3, p3, 0x1

    goto :goto_9b

    .line 171
    :cond_c3
    :goto_c3
    return-void
.end method

.method protected onMeasure(II)V
    .registers 28

    .line 70
    move-object/from16 v0, p0

    invoke-static/range {p1 .. p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v1

    .line 71
    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->getPaddingLeft()I

    move-result v2

    sub-int v2, v1, v2

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->getPaddingRight()I

    move-result v3

    sub-int/2addr v2, v3

    const/4 v3, 0x0

    invoke-static {v3, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    .line 72
    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-static {v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->contentCapPx(Landroid/content/Context;)I

    move-result v4

    invoke-static {v2, v4}, Ljava/lang/Math;->min(II)I

    move-result v4

    .line 73
    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->getPaddingLeft()I

    move-result v5

    sub-int/2addr v2, v4

    const/4 v6, 0x2

    div-int/2addr v2, v6

    add-int/2addr v5, v2

    iput v5, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->innerLeft:I

    .line 74
    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->getChildCount()I

    move-result v2

    .line 75
    iget v5, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->wideCount:I

    invoke-static {v5, v2}, Ljava/lang/Math;->min(II)I

    move-result v5

    .line 76
    iget-object v7, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->junctionAt:[I

    array-length v7, v7

    sub-int v8, v2, v5

    invoke-static {v7, v8}, Ljava/lang/Math;->min(II)I

    move-result v7

    iput v7, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->junctions:I

    .line 77
    iget v7, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->junctions:I

    add-int/2addr v7, v5

    .line 78
    sub-int v8, v2, v7

    .line 79
    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->getPaddingTop()I

    move-result v9

    .line 80
    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->getLayoutDirection()I

    move-result v10

    const/4 v11, 0x1

    if-ne v10, v11, :cond_53

    move v10, v11

    goto :goto_54

    :cond_53
    move v10, v3

    .line 83
    :goto_54
    const/high16 v12, 0x41000000    # 8.0f

    invoke-direct {v0, v12}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->px(F)I

    move-result v12

    .line 84
    iget-object v13, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->fit:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;

    iget v13, v13, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;->wide:I

    iget-object v14, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->fit:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;

    iget v14, v14, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;->rowGap:I

    .line 85
    sub-int v15, v4, v12

    div-int/2addr v15, v6

    invoke-static {v3, v15}, Ljava/lang/Math;->max(II)I

    move-result v15

    iput v15, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->wideWidth:I

    .line 86
    iget v15, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->density:F

    move/from16 p1, v6

    const/high16 v6, 0x42380000    # 46.0f

    mul-float/2addr v15, v6

    const/high16 v16, 0x40000000    # 2.0f

    div-float v22, v15, v16

    .line 87
    iget v15, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->junctions:I

    new-array v15, v15, [I

    .line 88
    move/from16 p2, v11

    iget-object v11, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->junctionAt:[I

    iget v6, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->junctions:I

    invoke-static {v11, v3, v15, v3, v6}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 89
    move v6, v3

    :goto_84
    const/high16 v11, 0x40000000    # 2.0f

    if-ge v6, v5, :cond_e8

    .line 90
    move/from16 v23, v3

    invoke-virtual {v0, v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    .line 91
    move/from16 v24, v6

    iget v6, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->wideWidth:I

    invoke-static {v6, v11}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v6

    .line 92
    invoke-static {v13, v11}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v11

    .line 91
    invoke-virtual {v3, v6, v11}, Landroid/view/View;->measure(II)V

    .line 93
    instance-of v6, v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;

    if-eqz v6, :cond_e3

    .line 94
    div-int/lit8 v6, v24, 0x2

    .line 95
    add-int/lit8 v11, v6, -0x1

    invoke-static {v11, v15}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalLayout;->scooped(I[I)Z

    move-result v11

    .line 96
    invoke-static {v6, v15}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalLayout;->scooped(I[I)Z

    move-result v6

    .line 98
    rem-int/lit8 v17, v24, 0x2

    if-nez v17, :cond_b6

    move-object/from16 v17, v3

    move/from16 v3, p2

    goto :goto_ba

    :cond_b6
    move-object/from16 v17, v3

    move/from16 v3, v23

    :goto_ba
    if-eq v3, v10, :cond_bf

    move/from16 v3, p2

    goto :goto_c1

    :cond_bf
    move/from16 v3, v23

    .line 99
    :goto_c1
    move/from16 v18, v6

    iget v6, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->wideWidth:I

    invoke-static {v6, v13, v12, v14, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalLayout;->scoopCentres(IIIIZ)[F

    move-result-object v3

    .line 100
    check-cast v17, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;

    const/high16 v6, 0x7fc00000    # Float.NaN

    if-eqz v11, :cond_d4

    aget v11, v3, p2

    move/from16 v19, v11

    goto :goto_d6

    :cond_d4
    move/from16 v19, v6

    .line 101
    :goto_d6
    if-eqz v18, :cond_da

    aget v6, v3, p1

    :cond_da
    move/from16 v20, v6

    aget v21, v3, v23

    .line 100
    const/16 v18, 0x0

    invoke-virtual/range {v17 .. v22}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->setShape(IFFFF)V

    .line 89
    :cond_e3
    add-int/lit8 v6, v24, 0x1

    move/from16 v3, v23

    goto :goto_84

    .line 104
    :cond_e8
    move/from16 v23, v3

    const/high16 v3, 0x42380000    # 46.0f

    invoke-direct {v0, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->px(F)I

    move-result v3

    .line 105
    move v6, v5

    :goto_f1
    if-ge v6, v7, :cond_119

    .line 106
    invoke-virtual {v0, v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->getChildAt(I)Landroid/view/View;

    move-result-object v10

    .line 107
    invoke-static {v3, v11}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v12

    .line 108
    invoke-static {v3, v11}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v15

    .line 107
    invoke-virtual {v10, v12, v15}, Landroid/view/View;->measure(II)V

    .line 109
    instance-of v12, v10, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;

    if-eqz v12, :cond_116

    .line 110
    move-object v15, v10

    check-cast v15, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v16, 0x2

    const/high16 v17, 0x7fc00000    # Float.NaN

    const/high16 v18, 0x7fc00000    # Float.NaN

    invoke-virtual/range {v15 .. v20}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->setShape(IFFFF)V

    .line 105
    :cond_116
    add-int/lit8 v6, v6, 0x1

    goto :goto_f1

    .line 113
    :cond_119
    if-lez v5, :cond_127

    .line 114
    invoke-static {v5, v13, v14}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalLayout;->wideBlockHeight(III)I

    move-result v3

    add-int/2addr v9, v3

    .line 115
    if-lez v8, :cond_127

    iget-object v3, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->fit:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;

    iget v3, v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;->sectionGap:I

    add-int/2addr v9, v3

    .line 117
    :cond_127
    iput v9, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->honeyTop:I

    .line 118
    if-lez v8, :cond_15d

    .line 119
    invoke-direct {v0, v8, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->cells(II)[I

    move-result-object v3

    iput-object v3, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->honey:[I

    .line 120
    iget-object v3, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->honey:[I

    aget v3, v3, v23

    invoke-static {v3, v11}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v3

    .line 121
    nop

    :goto_13a
    if-ge v7, v2, :cond_157

    .line 122
    invoke-virtual {v0, v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    .line 123
    invoke-virtual {v4, v3, v3}, Landroid/view/View;->measure(II)V

    .line 124
    instance-of v5, v4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;

    if-eqz v5, :cond_154

    .line 125
    move-object v10, v4

    check-cast v10, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/4 v11, 0x1

    const/high16 v12, 0x7fc00000    # Float.NaN

    const/high16 v13, 0x7fc00000    # Float.NaN

    invoke-virtual/range {v10 .. v15}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->setShape(IFFFF)V

    .line 121
    :cond_154
    add-int/lit8 v7, v7, 0x1

    goto :goto_13a

    .line 128
    :cond_157
    iget-object v2, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->honey:[I

    aget v2, v2, p2

    add-int/2addr v9, v2

    .line 129
    goto :goto_160

    .line 130
    :cond_15d
    const/4 v2, 0x0

    iput-object v2, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->honey:[I

    .line 132
    :goto_160
    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->getPaddingBottom()I

    move-result v2

    add-int/2addr v9, v2

    invoke-virtual {v0, v1, v9}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->setMeasuredDimension(II)V

    .line 133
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

    .line 63
    const/4 v0, 0x0

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->wideCount:I

    .line 64
    if-eqz p2, :cond_a

    goto :goto_c

    :cond_a
    new-array p2, v0, [I

    :goto_c
    iput-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->junctionAt:[I

    .line 65
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->requestLayout()V

    .line 66
    return-void
.end method
