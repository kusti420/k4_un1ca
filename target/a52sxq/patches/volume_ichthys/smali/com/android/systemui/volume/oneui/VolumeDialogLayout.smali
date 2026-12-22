.class final Lcom/android/systemui/volume/oneui/VolumeDialogLayout;
.super Landroid/view/ViewGroup;
.source "VolumeDialogLayout.java"


# static fields
.field static final VOLUME_DIALOG_FLOATING_SLIDERS_HORIZONTAL_PADDING_DP:F = 4.0f

.field static final VOLUME_DIALOG_FLOATING_SLIDERS_SPACING_DP:F = 8.0f

.field static final VOLUME_DIALOG_FLOATING_SLIDERS_VERTICAL_PADDING_DP:F = 10.0f

.field static final VOLUME_DIALOG_FLOATING_SLIDERS_VERTICAL_PADDING_NEGATIVE_DP:F = -6.0f

.field static final VOLUME_DIALOG_SLIDER_HEIGHT_DP:F = 254.0f

.field static final VOLUME_DIALOG_SLIDER_MAX_DEVIATION_DP:F = 56.0f

.field static final VOLUME_DIALOG_SLIDER_WIDTH_DP:F = 52.0f

.field static final VOLUME_DIALOG_WIDTH_DP:F = 60.0f

.field static final VOLUME_DIALOG_WINDOW_MARGIN_DP:F = 12.0f

.field static final VOLUME_DIALOG_WINDOW_WIDTH_DP:F = 176.0f


# instance fields
.field final background:Landroid/view/View;

.field private backgroundWidth:I

.field final floatingSlidersContainer:Landroid/widget/LinearLayout;

.field private floatingVerticalMarginNegative:I

.field mainMarginEnd:I

.field mainMarginStart:I

.field mainMatchConstraintMaxHeight:I

.field final mainSlider:Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;

.field final mainSliderContainer:Landroid/widget/FrameLayout;

.field mainVerticalBias:F

.field private minWidth:I


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .registers 8

    .line 57
    invoke-direct {p0, p1}, Landroid/view/ViewGroup;-><init>(Landroid/content/Context;)V

    .line 48
    const/high16 v0, 0x3f000000    # 0.5f

    iput v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogLayout;->mainVerticalBias:F

    .line 58
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/android/systemui/volume/oneui/VolumeDialogLayout;->setClipChildren(Z)V

    .line 59
    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Lcom/android/systemui/volume/oneui/VolumeDialogLayout;->setAlpha(F)V

    .line 60
    invoke-direct {p0, p1}, Lcom/android/systemui/volume/oneui/VolumeDialogLayout;->refreshDimensions(Landroid/content/Context;)V

    .line 61
    const/high16 v1, 0x437e0000    # 254.0f

    invoke-static {p1, v1}, Lcom/android/systemui/volume/oneui/VolumeDialogLayout;->dimen(Landroid/content/Context;F)I

    move-result v1

    iput v1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogLayout;->mainMatchConstraintMaxHeight:I

    .line 62
    const/high16 v1, 0x41400000    # 12.0f

    invoke-static {p1, v1}, Lcom/android/systemui/volume/oneui/VolumeDialogLayout;->dimen(Landroid/content/Context;F)I

    move-result v1

    iput v1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogLayout;->mainMarginEnd:I

    .line 64
    new-instance v1, Landroid/view/View;

    invoke-direct {v1, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogLayout;->background:Landroid/view/View;

    .line 65
    iget-object v1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogLayout;->background:Landroid/view/View;

    new-instance v2, Landroid/view/ViewGroup$LayoutParams;

    iget v3, p0, Lcom/android/systemui/volume/oneui/VolumeDialogLayout;->backgroundWidth:I

    invoke-direct {v2, v3, v0}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v1, v2}, Lcom/android/systemui/volume/oneui/VolumeDialogLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 67
    new-instance v1, Landroid/widget/FrameLayout;

    invoke-direct {v1, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogLayout;->mainSliderContainer:Landroid/widget/FrameLayout;

    .line 68
    new-instance v1, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;

    invoke-direct {v1, p1}, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogLayout;->mainSlider:Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;

    .line 69
    iget-object v1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogLayout;->mainSliderContainer:Landroid/widget/FrameLayout;

    iget-object v2, p0, Lcom/android/systemui/volume/oneui/VolumeDialogLayout;->mainSlider:Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v4, -0x1

    const/16 v5, 0x11

    invoke-direct {v3, v4, v4, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v1, v2, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 71
    iget-object v1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogLayout;->mainSliderContainer:Landroid/widget/FrameLayout;

    new-instance v2, Landroid/view/ViewGroup$LayoutParams;

    const/high16 v3, 0x42500000    # 52.0f

    invoke-static {p1, v3}, Lcom/android/systemui/volume/oneui/VolumeDialogLayout;->dimen(Landroid/content/Context;F)I

    move-result v3

    invoke-direct {v2, v3, v0}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v1, v2}, Lcom/android/systemui/volume/oneui/VolumeDialogLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 73
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogLayout;->floatingSlidersContainer:Landroid/widget/LinearLayout;

    .line 74
    iget-object v1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogLayout;->floatingSlidersContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 75
    iget-object v1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogLayout;->floatingSlidersContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setClipChildren(Z)V

    .line 76
    iget-object v1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogLayout;->floatingSlidersContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setClipToOutline(Z)V

    .line 77
    iget-object v1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogLayout;->floatingSlidersContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setClipToPadding(Z)V

    .line 78
    const/high16 v1, 0x41000000    # 8.0f

    invoke-static {p1, v1}, Lcom/android/systemui/volume/oneui/VolumeDialogLayout;->dimen(Landroid/content/Context;F)I

    move-result p1

    invoke-direct {p0, p1}, Lcom/android/systemui/volume/oneui/VolumeDialogLayout;->setRowDivider(I)V

    .line 79
    iget-object p1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogLayout;->floatingSlidersContainer:Landroid/widget/LinearLayout;

    const/16 v1, 0x50

    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 80
    iget-object p1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogLayout;->floatingSlidersContainer:Landroid/widget/LinearLayout;

    const/4 v1, 0x7

    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->setShowDividers(I)V

    .line 82
    iget-object p1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogLayout;->floatingSlidersContainer:Landroid/widget/LinearLayout;

    new-instance v1, Landroid/view/ViewGroup$LayoutParams;

    const/4 v2, -0x2

    invoke-direct {v1, v2, v0}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {p0, p1, v1}, Lcom/android/systemui/volume/oneui/VolumeDialogLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 83
    return-void
.end method

.method static biased(IIIF)I
    .registers 6

    .line 138
    const/high16 v0, 0x3f000000    # 0.5f

    int-to-float v1, p0

    add-float/2addr v1, v0

    sub-int/2addr p1, p0

    sub-int/2addr p1, p2

    int-to-float p0, p1

    mul-float/2addr p0, p3

    add-float/2addr v1, p0

    float-to-int p0, v1

    return p0
.end method

.method static dimen(Landroid/content/Context;F)I
    .registers 3

    .line 125
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    const/4 v0, 0x1

    invoke-static {v0, p1, p0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p0

    .line 126
    invoke-static {p0, p1}, Lcom/android/systemui/volume/oneui/VolumeDialogLayout;->dimensionPixelSize(FF)I

    move-result p0

    return p0
.end method

.method static dimensionPixelSize(FF)I
    .registers 5

    .line 130
    const/4 v0, 0x0

    cmpl-float v1, p0, v0

    const/high16 v2, 0x3f000000    # 0.5f

    if-ltz v1, :cond_9

    add-float/2addr p0, v2

    goto :goto_a

    :cond_9
    sub-float/2addr p0, v2

    :goto_a
    float-to-int p0, p0

    .line 131
    if-eqz p0, :cond_e

    return p0

    .line 132
    :cond_e
    cmpl-float p0, p1, v0

    if-nez p0, :cond_14

    const/4 p0, 0x0

    return p0

    .line 133
    :cond_14
    if-lez p0, :cond_18

    const/4 p0, 0x1

    goto :goto_19

    :cond_18
    const/4 p0, -0x1

    :goto_19
    return p0
.end method

.method static inflateFloatingRow(Landroid/content/Context;)Landroid/widget/FrameLayout;
    .registers 7

    .line 111
    new-instance v0, Landroid/widget/FrameLayout;

    invoke-direct {v0, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 112
    const/high16 v1, 0x40800000    # 4.0f

    invoke-static {p0, v1}, Lcom/android/systemui/volume/oneui/VolumeDialogLayout;->dimen(Landroid/content/Context;F)I

    move-result v1

    .line 113
    const/high16 v2, 0x41200000    # 10.0f

    invoke-static {p0, v2}, Lcom/android/systemui/volume/oneui/VolumeDialogLayout;->dimen(Landroid/content/Context;F)I

    move-result v2

    .line 114
    invoke-virtual {v0, v1, v2, v1, v2}, Landroid/widget/FrameLayout;->setPadding(IIII)V

    .line 115
    new-instance v1, Landroid/widget/FrameLayout;

    invoke-direct {v1, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 116
    new-instance v2, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;

    invoke-direct {v2, p0}, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;-><init>(Landroid/content/Context;)V

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v4, 0x11

    const/4 v5, -0x1

    invoke-direct {v3, v5, v5, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v1, v2, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 118
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v3, 0x42500000    # 52.0f

    invoke-static {p0, v3}, Lcom/android/systemui/volume/oneui/VolumeDialogLayout;->dimen(Landroid/content/Context;F)I

    move-result p0

    invoke-direct {v2, p0, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 120
    return-object v0
.end method

.method private measureInternal(II)V
    .registers 16

    .line 179
    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p2

    .line 180
    invoke-virtual {p0}, Lcom/android/systemui/volume/oneui/VolumeDialogLayout;->getPaddingTop()I

    move-result v0

    sub-int v0, p2, v0

    invoke-virtual {p0}, Lcom/android/systemui/volume/oneui/VolumeDialogLayout;->getPaddingBottom()I

    move-result v1

    sub-int/2addr v0, v1

    const/4 v1, 0x0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 181
    iget-object v2, p0, Lcom/android/systemui/volume/oneui/VolumeDialogLayout;->mainSliderContainer:Landroid/widget/FrameLayout;

    invoke-virtual {v2}, Landroid/widget/FrameLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    iget v2, v2, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 182
    iget v3, p0, Lcom/android/systemui/volume/oneui/VolumeDialogLayout;->mainMatchConstraintMaxHeight:I

    invoke-static {v3, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 183
    iget-object v3, p0, Lcom/android/systemui/volume/oneui/VolumeDialogLayout;->mainSliderContainer:Landroid/widget/FrameLayout;

    const/high16 v4, 0x40000000    # 2.0f

    invoke-static {v2, v4}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v5

    .line 184
    invoke-static {v0, v4}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v6

    .line 183
    invoke-virtual {v3, v5, v6}, Landroid/widget/FrameLayout;->measure(II)V

    .line 185
    iget-object v3, p0, Lcom/android/systemui/volume/oneui/VolumeDialogLayout;->background:Landroid/view/View;

    iget v5, p0, Lcom/android/systemui/volume/oneui/VolumeDialogLayout;->backgroundWidth:I

    invoke-static {v5, v4}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v5

    .line 186
    invoke-static {v0, v4}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v6

    .line 185
    invoke-virtual {v3, v5, v6}, Landroid/view/View;->measure(II)V

    .line 187
    iget v3, p0, Lcom/android/systemui/volume/oneui/VolumeDialogLayout;->floatingVerticalMarginNegative:I

    mul-int/lit8 v3, v3, 0x2

    sub-int/2addr v0, v3

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 188
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v3

    .line 189
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p1

    .line 191
    iget v5, p0, Lcom/android/systemui/volume/oneui/VolumeDialogLayout;->backgroundWidth:I

    sub-int/2addr v5, v2

    const/4 v6, 0x1

    add-int/2addr v5, v6

    div-int/lit8 v5, v5, 0x2

    invoke-static {v1, v5}, Ljava/lang/Math;->max(II)I

    move-result v5

    .line 194
    iget-object v7, p0, Lcom/android/systemui/volume/oneui/VolumeDialogLayout;->floatingSlidersContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v7}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v7

    .line 195
    nop

    .line 196
    invoke-virtual {p0}, Lcom/android/systemui/volume/oneui/VolumeDialogLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v8

    invoke-virtual {v8}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v8

    iget v8, v8, Landroid/util/DisplayMetrics;->density:F

    const/high16 v9, 0x41500000    # 13.0f

    mul-float/2addr v8, v9

    float-to-int v8, v8

    .line 197
    invoke-virtual {p0}, Lcom/android/systemui/volume/oneui/VolumeDialogLayout;->getPaddingLeft()I

    move-result v9

    sub-int v9, p1, v9

    invoke-virtual {p0}, Lcom/android/systemui/volume/oneui/VolumeDialogLayout;->getPaddingRight()I

    move-result v10

    sub-int/2addr v9, v10

    iget v10, p0, Lcom/android/systemui/volume/oneui/VolumeDialogLayout;->mainMarginStart:I

    sub-int/2addr v9, v10

    iget v10, p0, Lcom/android/systemui/volume/oneui/VolumeDialogLayout;->mainMarginEnd:I

    sub-int/2addr v9, v10

    sub-int/2addr v9, v2

    sub-int/2addr v9, v5

    .line 198
    invoke-virtual {p0}, Lcom/android/systemui/volume/oneui/VolumeDialogLayout;->getContext()Landroid/content/Context;

    move-result-object v10

    const/high16 v11, 0x41000000    # 8.0f

    invoke-static {v10, v11}, Lcom/android/systemui/volume/oneui/VolumeDialogLayout;->dimen(Landroid/content/Context;F)I

    move-result v10

    .line 199
    if-nez v3, :cond_91

    goto :goto_92

    :cond_91
    move v6, v1

    .line 200
    :goto_92
    if-eqz v6, :cond_95

    goto :goto_99

    :cond_95
    invoke-static {v9, v7, v2, v10}, Lcom/android/systemui/volume/oneui/VolumeDialogLayout;->rowDivider(IIII)I

    move-result v10

    .line 201
    :goto_99
    invoke-direct {p0, v10}, Lcom/android/systemui/volume/oneui/VolumeDialogLayout;->setRowDivider(I)V

    .line 202
    if-eqz v6, :cond_a0

    move v11, v2

    goto :goto_a4

    :cond_a0
    invoke-static {v9, v7, v2, v10}, Lcom/android/systemui/volume/oneui/VolumeDialogLayout;->rowWidth(IIII)I

    move-result v11

    .line 203
    :goto_a4
    if-eqz v6, :cond_a7

    goto :goto_ab

    :cond_a7
    invoke-static {v9, v7, v11, v10, v8}, Lcom/android/systemui/volume/oneui/VolumeDialogLayout;->rowPadding(IIIII)I

    move-result v8

    .line 204
    :goto_ab
    move v6, v1

    :goto_ac
    if-ge v6, v7, :cond_ed

    .line 205
    iget-object v9, p0, Lcom/android/systemui/volume/oneui/VolumeDialogLayout;->floatingSlidersContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v9, v6}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v9

    check-cast v9, Landroid/view/ViewGroup;

    .line 206
    invoke-virtual {v9, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v10

    .line 207
    invoke-virtual {v10}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v12

    iget v12, v12, Landroid/view/ViewGroup$LayoutParams;->width:I

    if-eq v12, v11, :cond_d3

    .line 208
    invoke-virtual {v10}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v12

    iput v11, v12, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 209
    invoke-virtual {v10}, Landroid/view/View;->forceLayout()V

    .line 210
    invoke-virtual {v9}, Landroid/view/ViewGroup;->forceLayout()V

    .line 211
    iget-object v10, p0, Lcom/android/systemui/volume/oneui/VolumeDialogLayout;->floatingSlidersContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v10}, Landroid/widget/LinearLayout;->forceLayout()V

    .line 213
    :cond_d3
    invoke-virtual {v9}, Landroid/view/ViewGroup;->getPaddingLeft()I

    move-result v10

    if-ne v10, v8, :cond_df

    invoke-virtual {v9}, Landroid/view/ViewGroup;->getPaddingRight()I

    move-result v10

    if-eq v10, v8, :cond_ea

    .line 214
    :cond_df
    invoke-virtual {v9}, Landroid/view/ViewGroup;->getPaddingTop()I

    move-result v10

    invoke-virtual {v9}, Landroid/view/ViewGroup;->getPaddingBottom()I

    move-result v12

    invoke-virtual {v9, v8, v10, v8, v12}, Landroid/view/ViewGroup;->setPadding(IIII)V

    .line 204
    :cond_ea
    add-int/lit8 v6, v6, 0x1

    goto :goto_ac

    .line 217
    :cond_ed
    iget-object v6, p0, Lcom/android/systemui/volume/oneui/VolumeDialogLayout;->floatingSlidersContainer:Landroid/widget/LinearLayout;

    .line 218
    const/high16 v7, -0x80000000

    if-nez v3, :cond_f8

    invoke-static {v1, v1}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v1

    goto :goto_fc

    .line 219
    :cond_f8
    invoke-static {p1, v7}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v1

    :goto_fc
    nop

    .line 220
    invoke-static {v0, v4}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v0

    .line 217
    invoke-virtual {v6, v1, v0}, Landroid/widget/LinearLayout;->measure(II)V

    .line 221
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogLayout;->floatingSlidersContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getMeasuredWidth()I

    move-result v0

    .line 222
    invoke-virtual {p0}, Lcom/android/systemui/volume/oneui/VolumeDialogLayout;->getPaddingLeft()I

    move-result v1

    invoke-virtual {p0}, Lcom/android/systemui/volume/oneui/VolumeDialogLayout;->getPaddingRight()I

    move-result v6

    add-int/2addr v1, v6

    iget v6, p0, Lcom/android/systemui/volume/oneui/VolumeDialogLayout;->mainMarginStart:I

    add-int/2addr v1, v6

    iget v6, p0, Lcom/android/systemui/volume/oneui/VolumeDialogLayout;->mainMarginEnd:I

    add-int/2addr v1, v6

    add-int/2addr v1, v2

    add-int/2addr v1, v5

    add-int/2addr v1, v0

    .line 224
    iget v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogLayout;->minWidth:I

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 225
    if-ne v3, v4, :cond_125

    goto :goto_12d

    .line 226
    :cond_125
    if-ne v3, v7, :cond_12c

    invoke-static {v0, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    goto :goto_12d

    :cond_12c
    move p1, v0

    .line 227
    :goto_12d
    invoke-virtual {p0, p1, p2}, Lcom/android/systemui/volume/oneui/VolumeDialogLayout;->setMeasuredDimension(II)V

    .line 228
    return-void
.end method

.method private refreshDimensions(Landroid/content/Context;)V
    .registers 3

    .line 86
    const/high16 v0, 0x43300000    # 176.0f

    invoke-static {p1, v0}, Lcom/android/systemui/volume/oneui/VolumeDialogLayout;->dimen(Landroid/content/Context;F)I

    move-result v0

    iput v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogLayout;->minWidth:I

    .line 87
    const/high16 v0, 0x42700000    # 60.0f

    invoke-static {p1, v0}, Lcom/android/systemui/volume/oneui/VolumeDialogLayout;->dimen(Landroid/content/Context;F)I

    move-result v0

    iput v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogLayout;->backgroundWidth:I

    .line 88
    const/high16 v0, -0x3f400000    # -6.0f

    invoke-static {p1, v0}, Lcom/android/systemui/volume/oneui/VolumeDialogLayout;->dimen(Landroid/content/Context;F)I

    move-result p1

    iput p1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogLayout;->floatingVerticalMarginNegative:I

    .line 89
    return-void
.end method

.method static rowDivider(IIII)I
    .registers 6

    .line 161
    if-nez p1, :cond_3

    return p3

    .line 162
    :cond_3
    div-int/lit8 v0, p3, 0x4

    const/4 v1, 0x1

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    mul-int/2addr p2, p1

    sub-int/2addr p0, p2

    add-int/2addr p1, v1

    div-int/2addr p0, p1

    invoke-static {v0, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    invoke-static {p3, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    return p0
.end method

.method static rowPadding(IIIII)I
    .registers 5

    .line 173
    if-nez p1, :cond_3

    return p4

    .line 174
    :cond_3
    mul-int/2addr p2, p1

    sub-int/2addr p0, p2

    add-int/lit8 p2, p1, 0x1

    mul-int/2addr p2, p3

    sub-int/2addr p0, p2

    .line 175
    mul-int/lit8 p1, p1, 0x2

    div-int/2addr p0, p1

    invoke-static {p4, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    const/4 p1, 0x0

    invoke-static {p1, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0
.end method

.method static rowWidth(IIII)I
    .registers 5

    .line 166
    if-nez p1, :cond_3

    return p2

    .line 167
    :cond_3
    add-int/lit8 v0, p1, 0x1

    mul-int/2addr v0, p3

    sub-int/2addr p0, v0

    div-int/2addr p0, p1

    invoke-static {p2, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    const/4 p1, 0x1

    invoke-static {p1, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0
.end method

.method private setRowDivider(I)V
    .registers 3

    .line 150
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogLayout;->floatingSlidersContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getDividerDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    if-eqz v0, :cond_15

    iget-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogLayout;->floatingSlidersContainer:Landroid/widget/LinearLayout;

    .line 151
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getDividerDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v0

    if-ne v0, p1, :cond_15

    return-void

    .line 152
    :cond_15
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 153
    invoke-virtual {v0, p1, p1}, Landroid/graphics/drawable/GradientDrawable;->setSize(II)V

    .line 154
    const/4 p1, 0x0

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 155
    iget-object p1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogLayout;->floatingSlidersContainer:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setDividerDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 156
    return-void
.end method


# virtual methods
.method synthetic lambda$onConfigurationChanged$0$com-android-systemui-volume-oneui-VolumeDialogLayout()V
    .registers 6

    .line 97
    invoke-virtual {p0}, Lcom/android/systemui/volume/oneui/VolumeDialogLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/systemui/volume/oneui/VolumeDialogLayout;->refreshDimensions(Landroid/content/Context;)V

    .line 98
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogLayout;->background:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    iget v1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogLayout;->backgroundWidth:I

    iput v1, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 99
    invoke-virtual {p0}, Lcom/android/systemui/volume/oneui/VolumeDialogLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    const/high16 v1, 0x41200000    # 10.0f

    invoke-static {v0, v1}, Lcom/android/systemui/volume/oneui/VolumeDialogLayout;->dimen(Landroid/content/Context;F)I

    move-result v0

    .line 100
    const/4 v1, 0x0

    :goto_1c
    iget-object v2, p0, Lcom/android/systemui/volume/oneui/VolumeDialogLayout;->floatingSlidersContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v2}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v2

    if-ge v1, v2, :cond_38

    .line 101
    iget-object v2, p0, Lcom/android/systemui/volume/oneui/VolumeDialogLayout;->floatingSlidersContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 102
    invoke-virtual {v2}, Landroid/view/View;->getPaddingLeft()I

    move-result v3

    invoke-virtual {v2}, Landroid/view/View;->getPaddingRight()I

    move-result v4

    invoke-virtual {v2, v3, v0, v4, v0}, Landroid/view/View;->setPadding(IIII)V

    .line 100
    add-int/lit8 v1, v1, 0x1

    goto :goto_1c

    .line 104
    :cond_38
    invoke-static {p0}, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersViewBinder;->resize(Lcom/android/systemui/volume/oneui/VolumeDialogLayout;)V

    .line 105
    invoke-virtual {p0}, Lcom/android/systemui/volume/oneui/VolumeDialogLayout;->requestLayout()V

    .line 106
    return-void
.end method

.method synthetic lambda$onLayout$0$com-android-systemui-volume-oneui-VolumeDialogLayout(IIII)V
    .registers 7

    .line 233
    sub-int/2addr p1, p2

    .line 234
    sub-int/2addr p3, p4

    .line 235
    iget-object p2, p0, Lcom/android/systemui/volume/oneui/VolumeDialogLayout;->mainSliderContainer:Landroid/widget/FrameLayout;

    invoke-virtual {p2}, Landroid/widget/FrameLayout;->getMeasuredWidth()I

    move-result p2

    .line 236
    iget-object p4, p0, Lcom/android/systemui/volume/oneui/VolumeDialogLayout;->mainSliderContainer:Landroid/widget/FrameLayout;

    invoke-virtual {p4}, Landroid/widget/FrameLayout;->getMeasuredHeight()I

    move-result p4

    .line 237
    invoke-virtual {p0}, Lcom/android/systemui/volume/oneui/VolumeDialogLayout;->getPaddingRight()I

    move-result v0

    sub-int/2addr p1, v0

    iget v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogLayout;->mainMarginEnd:I

    sub-int/2addr p1, v0

    .line 238
    sub-int p2, p1, p2

    .line 239
    invoke-virtual {p0}, Lcom/android/systemui/volume/oneui/VolumeDialogLayout;->getPaddingTop()I

    move-result v0

    .line 240
    invoke-virtual {p0}, Lcom/android/systemui/volume/oneui/VolumeDialogLayout;->getPaddingBottom()I

    move-result v1

    sub-int/2addr p3, v1

    .line 241
    iget v1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogLayout;->mainVerticalBias:F

    invoke-static {v0, p3, p4, v1}, Lcom/android/systemui/volume/oneui/VolumeDialogLayout;->biased(IIIF)I

    move-result p3

    .line 242
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogLayout;->mainSliderContainer:Landroid/widget/FrameLayout;

    add-int/2addr p4, p3

    invoke-virtual {v0, p2, p3, p1, p4}, Landroid/widget/FrameLayout;->layout(IIII)V

    .line 243
    iget v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogLayout;->backgroundWidth:I

    const/high16 v1, 0x3f000000    # 0.5f

    invoke-static {p2, p1, v0, v1}, Lcom/android/systemui/volume/oneui/VolumeDialogLayout;->biased(IIIF)I

    move-result p1

    .line 244
    iget-object p2, p0, Lcom/android/systemui/volume/oneui/VolumeDialogLayout;->background:Landroid/view/View;

    iget v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogLayout;->backgroundWidth:I

    add-int/2addr v0, p1

    invoke-virtual {p2, p1, p3, v0, p4}, Landroid/view/View;->layout(IIII)V

    .line 245
    nop

    .line 246
    iget-object p2, p0, Lcom/android/systemui/volume/oneui/VolumeDialogLayout;->floatingSlidersContainer:Landroid/widget/LinearLayout;

    invoke-virtual {p2}, Landroid/widget/LinearLayout;->getMeasuredWidth()I

    move-result p2

    .line 247
    iget p4, p0, Lcom/android/systemui/volume/oneui/VolumeDialogLayout;->floatingVerticalMarginNegative:I

    add-int/2addr p3, p4

    .line 248
    iget-object p4, p0, Lcom/android/systemui/volume/oneui/VolumeDialogLayout;->floatingSlidersContainer:Landroid/widget/LinearLayout;

    sub-int p2, p1, p2

    iget-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogLayout;->floatingSlidersContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getMeasuredHeight()I

    move-result v0

    add-int/2addr v0, p3

    invoke-virtual {p4, p2, p3, p1, v0}, Landroid/widget/LinearLayout;->layout(IIII)V

    .line 249
    return-void
.end method

.method synthetic lambda$onMeasure$0$com-android-systemui-volume-oneui-VolumeDialogLayout(II)V
    .registers 3

    .line 143
    invoke-direct {p0, p1, p2}, Lcom/android/systemui/volume/oneui/VolumeDialogLayout;->measureInternal(II)V

    return-void
.end method

.method protected onConfigurationChanged(Landroid/content/res/Configuration;)V
    .registers 2

    .line 93
    invoke-super {p0, p1}, Landroid/view/ViewGroup;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 96
    new-instance p1, Lcom/android/systemui/volume/oneui/VolumeDialogLayout$$ExternalSyntheticLambda1;

    invoke-direct {p1, p0}, Lcom/android/systemui/volume/oneui/VolumeDialogLayout$$ExternalSyntheticLambda1;-><init>(Lcom/android/systemui/volume/oneui/VolumeDialogLayout;)V

    invoke-static {p1}, Lcom/android/systemui/volume/oneui/OneUiVolume;->safe(Ljava/lang/Runnable;)V

    .line 107
    return-void
.end method

.method protected onLayout(ZIIII)V
    .registers 12

    .line 232
    new-instance v0, Lcom/android/systemui/volume/oneui/VolumeDialogLayout$$ExternalSyntheticLambda2;

    move-object v1, p0

    move v3, p2

    move v5, p3

    move v2, p4

    move v4, p5

    invoke-direct/range {v0 .. v5}, Lcom/android/systemui/volume/oneui/VolumeDialogLayout$$ExternalSyntheticLambda2;-><init>(Lcom/android/systemui/volume/oneui/VolumeDialogLayout;IIII)V

    invoke-static {v0}, Lcom/android/systemui/volume/oneui/OneUiVolume;->safe(Ljava/lang/Runnable;)V

    .line 250
    return-void
.end method

.method protected onMeasure(II)V
    .registers 4

    .line 143
    new-instance v0, Lcom/android/systemui/volume/oneui/VolumeDialogLayout$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, p1, p2}, Lcom/android/systemui/volume/oneui/VolumeDialogLayout$$ExternalSyntheticLambda0;-><init>(Lcom/android/systemui/volume/oneui/VolumeDialogLayout;II)V

    invoke-static {v0}, Lcom/android/systemui/volume/oneui/OneUiVolume;->safe(Ljava/lang/Runnable;)V

    .line 144
    invoke-virtual {p0}, Lcom/android/systemui/volume/oneui/VolumeDialogLayout;->getMeasuredWidth()I

    move-result p1

    if-nez p1, :cond_1d

    invoke-virtual {p0}, Lcom/android/systemui/volume/oneui/VolumeDialogLayout;->getMeasuredHeight()I

    move-result p1

    if-nez p1, :cond_1d

    .line 145
    iget p1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogLayout;->minWidth:I

    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p2

    invoke-virtual {p0, p1, p2}, Lcom/android/systemui/volume/oneui/VolumeDialogLayout;->setMeasuredDimension(II)V

    .line 147
    :cond_1d
    return-void
.end method
