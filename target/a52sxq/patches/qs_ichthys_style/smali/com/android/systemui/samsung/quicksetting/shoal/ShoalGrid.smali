.class final Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;
.super Landroid/view/ViewGroup;
.source "ShoalGrid.java"


# instance fields
.field private final density:F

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
    .registers 3

    .line 33
    invoke-direct {p0, p1}, Landroid/view/ViewGroup;-><init>(Landroid/content/Context;)V

    .line 26
    const/4 v0, 0x0

    new-array v0, v0, [I

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->junctionAt:[I

    .line 34
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->density:F

    iput p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->density:F

    .line 35
    return-void
.end method

.method private px(F)I
    .registers 3

    .line 38
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->density:F

    mul-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    return p1
.end method


# virtual methods
.method public hasOverlappingRendering()Z
    .registers 2

    .line 156
    const/4 v0, 0x0

    return v0
.end method

.method protected onLayout(ZIIII)V
    .registers 15

    .line 120
    iget p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->layoutGeneration:I

    const/4 p2, 0x1

    add-int/2addr p1, p2

    iput p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->layoutGeneration:I

    .line 121
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->getChildCount()I

    move-result p1

    .line 122
    iget p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->wideCount:I

    invoke-static {p3, p1}, Ljava/lang/Math;->min(II)I

    move-result p3

    .line 123
    iget p4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->junctions:I

    add-int/2addr p4, p3

    invoke-static {p4, p1}, Ljava/lang/Math;->min(II)I

    move-result p4

    .line 124
    const/high16 p5, 0x41000000    # 8.0f

    invoke-direct {p0, p5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->px(F)I

    move-result p5

    .line 125
    const/high16 v0, 0x42500000    # 52.0f

    invoke-direct {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->px(F)I

    move-result v0

    .line 126
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->getLayoutDirection()I

    move-result v1

    const/4 v2, 0x0

    if-ne v1, p2, :cond_2c

    move v1, p2

    goto :goto_2d

    :cond_2c
    move v1, v2

    .line 127
    :goto_2d
    move v3, v2

    :goto_2e
    if-ge v3, p3, :cond_56

    .line 129
    rem-int/lit8 v4, v3, 0x2

    if-eqz v1, :cond_36

    rsub-int/lit8 v4, v4, 0x1

    .line 130
    :cond_36
    iget v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->innerLeft:I

    iget v6, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->wideWidth:I

    add-int/2addr v6, p5

    mul-int/2addr v4, v6

    add-int/2addr v5, v4

    .line 131
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->getPaddingTop()I

    move-result v4

    div-int/lit8 v6, v3, 0x2

    add-int v7, v0, p5

    mul-int/2addr v6, v7

    add-int/2addr v4, v6

    .line 132
    invoke-virtual {p0, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->getChildAt(I)Landroid/view/View;

    move-result-object v6

    iget v7, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->wideWidth:I

    add-int/2addr v7, v5

    add-int v8, v4, v0

    invoke-virtual {v6, v5, v4, v7, v8}, Landroid/view/View;->layout(IIII)V

    .line 127
    add-int/lit8 v3, v3, 0x1

    goto :goto_2e

    .line 134
    :cond_56
    const/high16 v1, 0x42380000    # 46.0f

    invoke-direct {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->px(F)I

    move-result v1

    .line 135
    move v3, p3

    :goto_5d
    if-ge v3, p4, :cond_93

    .line 137
    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->junctionAt:[I

    sub-int v5, v3, p3

    aget v4, v4, v5

    iget v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->wideWidth:I

    invoke-static {v4, v5, v0, p5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalLayout;->junctionCentre(IIII)[F

    move-result-object v4

    .line 138
    iget v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->innerLeft:I

    aget v6, v4, v2

    int-to-float v7, v1

    const/high16 v8, 0x40000000    # 2.0f

    div-float/2addr v7, v8

    sub-float/2addr v6, v7

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v6

    add-int/2addr v5, v6

    .line 139
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->getPaddingTop()I

    move-result v6

    aget v4, v4, p2

    sub-float/2addr v4, v7

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    add-int/2addr v6, v4

    .line 140
    invoke-virtual {p0, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    add-int v7, v5, v1

    add-int v8, v6, v1

    invoke-virtual {v4, v5, v6, v7, v8}, Landroid/view/View;->layout(IIII)V

    .line 135
    add-int/lit8 v3, v3, 0x1

    goto :goto_5d

    .line 142
    :cond_93
    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->honey:[I

    .line 143
    if-nez p2, :cond_98

    return-void

    .line 144
    :cond_98
    move p3, p4

    :goto_99
    if-ge p3, p1, :cond_c1

    .line 145
    sub-int p5, p3, p4

    mul-int/lit8 p5, p5, 0x2

    add-int/lit8 p5, p5, 0x2

    .line 146
    add-int/lit8 v0, p5, 0x1

    array-length v1, p2

    if-lt v0, v1, :cond_a7

    goto :goto_c1

    .line 147
    :cond_a7
    invoke-virtual {p0, p3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    .line 149
    iget v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->innerLeft:I

    aget p5, p2, p5

    add-int/2addr v3, p5

    iget p5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->honeyTop:I

    aget v0, p2, v0

    add-int/2addr p5, v0

    .line 150
    aget v0, p2, v2

    add-int/2addr v0, v3

    aget v4, p2, v2

    add-int/2addr v4, p5

    invoke-virtual {v1, v3, p5, v0, v4}, Landroid/view/View;->layout(IIII)V

    .line 144
    add-int/lit8 p3, p3, 0x1

    goto :goto_99

    .line 152
    :cond_c1
    :goto_c1
    return-void
.end method

.method protected onMeasure(II)V
    .registers 27

    .line 50
    move-object/from16 v0, p0

    invoke-static/range {p1 .. p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v1

    .line 51
    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->getPaddingLeft()I

    move-result v2

    sub-int v2, v1, v2

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->getPaddingRight()I

    move-result v3

    sub-int/2addr v2, v3

    const/4 v3, 0x0

    invoke-static {v3, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    .line 52
    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-static {v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->contentCapPx(Landroid/content/Context;)I

    move-result v4

    invoke-static {v2, v4}, Ljava/lang/Math;->min(II)I

    move-result v7

    .line 53
    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->getPaddingLeft()I

    move-result v4

    sub-int/2addr v2, v7

    const/4 v5, 0x2

    div-int/2addr v2, v5

    add-int/2addr v4, v2

    iput v4, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->innerLeft:I

    .line 54
    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->getChildCount()I

    move-result v2

    .line 55
    iget v4, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->wideCount:I

    invoke-static {v4, v2}, Ljava/lang/Math;->min(II)I

    move-result v4

    .line 56
    iget-object v6, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->junctionAt:[I

    array-length v6, v6

    sub-int v8, v2, v4

    invoke-static {v6, v8}, Ljava/lang/Math;->min(II)I

    move-result v6

    iput v6, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->junctions:I

    .line 57
    iget v6, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->junctions:I

    add-int v11, v4, v6

    .line 58
    sub-int v6, v2, v11

    .line 59
    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->getPaddingTop()I

    move-result v8

    .line 60
    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->getLayoutDirection()I

    move-result v9

    const/4 v12, 0x1

    if-ne v9, v12, :cond_54

    move v9, v12

    goto :goto_55

    :cond_54
    move v9, v3

    .line 63
    :goto_55
    const/high16 v10, 0x41000000    # 8.0f

    invoke-direct {v0, v10}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->px(F)I

    move-result v13

    .line 64
    const/high16 v14, 0x42500000    # 52.0f

    invoke-direct {v0, v14}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->px(F)I

    move-result v14

    .line 65
    sub-int v15, v7, v13

    div-int/2addr v15, v5

    invoke-static {v3, v15}, Ljava/lang/Math;->max(II)I

    move-result v15

    iput v15, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->wideWidth:I

    .line 66
    iget v15, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->density:F

    move/from16 p1, v5

    const/high16 v5, 0x42380000    # 46.0f

    mul-float/2addr v15, v5

    const/high16 v16, 0x40000000    # 2.0f

    div-float v22, v15, v16

    .line 67
    iget v15, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->junctions:I

    new-array v15, v15, [I

    .line 68
    move/from16 p2, v12

    iget-object v12, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->junctionAt:[I

    iget v10, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->junctions:I

    invoke-static {v12, v3, v15, v3, v10}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 69
    move v10, v3

    :goto_83
    const/high16 v12, 0x40000000    # 2.0f

    if-ge v10, v4, :cond_e7

    .line 70
    move/from16 v23, v3

    invoke-virtual {v0, v10}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    .line 71
    iget v5, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->wideWidth:I

    invoke-static {v5, v12}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v5

    .line 72
    invoke-static {v14, v12}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v12

    .line 71
    invoke-virtual {v3, v5, v12}, Landroid/view/View;->measure(II)V

    .line 73
    instance-of v5, v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;

    if-eqz v5, :cond_e0

    .line 74
    div-int/lit8 v5, v10, 0x2

    .line 75
    add-int/lit8 v12, v5, -0x1

    invoke-static {v12, v15}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalLayout;->scooped(I[I)Z

    move-result v12

    .line 76
    invoke-static {v5, v15}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalLayout;->scooped(I[I)Z

    move-result v5

    .line 78
    rem-int/lit8 v17, v10, 0x2

    if-nez v17, :cond_b3

    move-object/from16 v17, v3

    move/from16 v3, p2

    goto :goto_b7

    :cond_b3
    move-object/from16 v17, v3

    move/from16 v3, v23

    :goto_b7
    if-eq v3, v9, :cond_bc

    move/from16 v3, p2

    goto :goto_be

    :cond_bc
    move/from16 v3, v23

    .line 79
    :goto_be
    move/from16 v18, v5

    iget v5, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->wideWidth:I

    invoke-static {v5, v14, v13, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalLayout;->scoopCentres(IIIZ)[F

    move-result-object v3

    .line 80
    check-cast v17, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;

    const/high16 v5, 0x7fc00000    # Float.NaN

    if-eqz v12, :cond_d1

    aget v12, v3, p2

    move/from16 v19, v12

    goto :goto_d3

    :cond_d1
    move/from16 v19, v5

    .line 81
    :goto_d3
    if-eqz v18, :cond_d7

    aget v5, v3, p1

    :cond_d7
    move/from16 v20, v5

    aget v21, v3, v23

    .line 80
    const/16 v18, 0x0

    invoke-virtual/range {v17 .. v22}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->setShape(IFFFF)V

    .line 69
    :cond_e0
    add-int/lit8 v10, v10, 0x1

    move/from16 v3, v23

    const/high16 v5, 0x42380000    # 46.0f

    goto :goto_83

    .line 84
    :cond_e7
    move/from16 v23, v3

    const/high16 v3, 0x42380000    # 46.0f

    invoke-direct {v0, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->px(F)I

    move-result v3

    .line 85
    move v5, v4

    :goto_f0
    if-ge v5, v11, :cond_119

    .line 86
    invoke-virtual {v0, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->getChildAt(I)Landroid/view/View;

    move-result-object v9

    .line 87
    invoke-static {v3, v12}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v10

    .line 88
    invoke-static {v3, v12}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v15

    .line 87
    invoke-virtual {v9, v10, v15}, Landroid/view/View;->measure(II)V

    .line 89
    instance-of v10, v9, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;

    if-eqz v10, :cond_116

    .line 90
    move-object/from16 v17, v9

    check-cast v17, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v18, 0x2

    const/high16 v19, 0x7fc00000    # Float.NaN

    const/high16 v20, 0x7fc00000    # Float.NaN

    invoke-virtual/range {v17 .. v22}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->setShape(IFFFF)V

    .line 85
    :cond_116
    add-int/lit8 v5, v5, 0x1

    goto :goto_f0

    .line 93
    :cond_119
    if-lez v4, :cond_12b

    .line 94
    invoke-static {v4, v14, v13}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalLayout;->wideBlockHeight(III)I

    move-result v3

    add-int/2addr v8, v3

    .line 95
    if-lez v6, :cond_129

    const/high16 v3, 0x41400000    # 12.0f

    invoke-direct {v0, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->px(F)I

    move-result v3

    add-int/2addr v8, v3

    :cond_129
    move v3, v8

    goto :goto_12c

    .line 93
    :cond_12b
    move v3, v8

    .line 97
    :goto_12c
    iput v3, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->honeyTop:I

    .line 98
    if-lez v6, :cond_178

    .line 99
    invoke-static {v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalLayout;->rows(I)[[I

    move-result-object v5

    const/high16 v4, 0x42400000    # 48.0f

    iget v8, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->density:F

    mul-float/2addr v8, v4

    .line 100
    const/high16 v4, 0x41000000    # 8.0f

    invoke-direct {v0, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->px(F)I

    move-result v9

    const/high16 v4, 0x40d00000    # 6.5f

    iget v10, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->density:F

    mul-float/2addr v10, v4

    .line 99
    invoke-static/range {v5 .. v10}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalLayout;->honeycomb([[IIIFIF)[I

    move-result-object v4

    iput-object v4, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->honey:[I

    .line 101
    iget-object v4, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->honey:[I

    aget v4, v4, v23

    invoke-static {v4, v12}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v4

    .line 102
    nop

    :goto_153
    if-ge v11, v2, :cond_172

    .line 103
    invoke-virtual {v0, v11}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->getChildAt(I)Landroid/view/View;

    move-result-object v5

    .line 104
    invoke-virtual {v5, v4, v4}, Landroid/view/View;->measure(II)V

    .line 105
    instance-of v6, v5, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;

    if-eqz v6, :cond_16f

    .line 106
    move-object v12, v5

    check-cast v12, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/4 v13, 0x1

    const/high16 v14, 0x7fc00000    # Float.NaN

    const/high16 v15, 0x7fc00000    # Float.NaN

    invoke-virtual/range {v12 .. v17}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->setShape(IFFFF)V

    .line 102
    :cond_16f
    add-int/lit8 v11, v11, 0x1

    goto :goto_153

    .line 109
    :cond_172
    iget-object v2, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->honey:[I

    aget v2, v2, p2

    add-int/2addr v3, v2

    .line 110
    goto :goto_17b

    .line 111
    :cond_178
    const/4 v2, 0x0

    iput-object v2, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->honey:[I

    .line 113
    :goto_17b
    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->getPaddingBottom()I

    move-result v2

    add-int/2addr v3, v2

    invoke-virtual {v0, v1, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->setMeasuredDimension(II)V

    .line 114
    return-void
.end method

.method setStructure(I[I)V
    .registers 4

    .line 43
    const/4 v0, 0x0

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->wideCount:I

    .line 44
    if-eqz p2, :cond_a

    goto :goto_c

    :cond_a
    new-array p2, v0, [I

    :goto_c
    iput-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->junctionAt:[I

    .line 45
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->requestLayout()V

    .line 46
    return-void
.end method
