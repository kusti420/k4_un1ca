.class final Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;
.super Landroid/view/View;
.source "ShoalPageDots.java"


# static fields
.field static final ACTIVE_WIDTH:F = 18.0f

.field static final DOT:F = 6.0f

.field static final SPACE:F = 6.0f


# instance fields
.field private final active:Landroid/graphics/Paint;

.field private count:I

.field private final density:F

.field private final inactive:Landroid/graphics/Paint;

.field pageTo:Ljava/util/function/IntConsumer;

.field private position:F

.field private final r:Landroid/graphics/RectF;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .registers 4

    .line 31
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 22
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;->active:Landroid/graphics/Paint;

    .line 23
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;->inactive:Landroid/graphics/Paint;

    .line 24
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;->r:Landroid/graphics/RectF;

    .line 32
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->density:F

    iput p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;->density:F

    .line 34
    invoke-virtual {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;->setImportantForAccessibility(I)V

    .line 35
    return-void
.end method

.method private page()I
    .registers 4

    .line 41
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;->position:F

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    iget v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;->count:I

    add-int/lit8 v1, v1, -0x1

    const/4 v2, 0x0

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v2, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    return v0
.end method


# virtual methods
.method naturalWidth()I
    .registers 3

    .line 87
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;->count:I

    if-gtz v0, :cond_6

    const/4 v0, 0x0

    goto :goto_18

    :cond_6
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;->count:I

    add-int/lit8 v0, v0, -0x1

    int-to-float v0, v0

    const/high16 v1, 0x41400000    # 12.0f

    mul-float/2addr v0, v1

    const/high16 v1, 0x41900000    # 18.0f

    add-float/2addr v0, v1

    iget v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;->density:F

    mul-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    :goto_18
    return v0
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 18

    .line 113
    move-object/from16 v0, p0

    iget v1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;->count:I

    const/4 v2, 0x1

    if-gt v1, v2, :cond_8

    return-void

    .line 114
    :cond_8
    iget v1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;->density:F

    const/high16 v3, 0x40c00000    # 6.0f

    mul-float/2addr v1, v3

    iget v4, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;->density:F

    mul-float/2addr v4, v3

    const/high16 v3, 0x41400000    # 12.0f

    iget v5, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;->density:F

    mul-float/2addr v5, v3

    .line 115
    iget v3, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;->count:I

    sub-int/2addr v3, v2

    int-to-float v3, v3

    add-float v6, v1, v4

    mul-float/2addr v3, v6

    add-float/2addr v3, v1

    add-float/2addr v3, v5

    .line 116
    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;->getLayoutDirection()I

    move-result v6

    const/4 v7, 0x0

    if-ne v6, v2, :cond_27

    move v6, v2

    goto :goto_28

    :cond_27
    move v6, v7

    .line 117
    :goto_28
    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;->getWidth()I

    move-result v8

    int-to-float v8, v8

    sub-float/2addr v8, v3

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v8, v3

    .line 118
    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;->getHeight()I

    move-result v9

    int-to-float v9, v9

    sub-float/2addr v9, v1

    div-float/2addr v9, v3

    .line 119
    iget v10, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;->position:F

    iget v11, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;->count:I

    sub-int/2addr v11, v2

    int-to-float v11, v11

    invoke-static {v10, v11}, Ljava/lang/Math;->min(FF)F

    move-result v10

    const/4 v11, 0x0

    invoke-static {v11, v10}, Ljava/lang/Math;->max(FF)F

    move-result v10

    .line 120
    nop

    :goto_48
    iget v12, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;->count:I

    if-ge v7, v12, :cond_88

    .line 121
    if-eqz v6, :cond_53

    iget v12, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;->count:I

    sub-int/2addr v12, v2

    sub-int/2addr v12, v7

    goto :goto_54

    :cond_53
    move v12, v7

    .line 122
    :goto_54
    int-to-float v12, v12

    sub-float v12, v10, v12

    invoke-static {v12}, Ljava/lang/Math;->abs(F)F

    move-result v12

    const/high16 v13, 0x3f800000    # 1.0f

    sub-float/2addr v13, v12

    invoke-static {v11, v13}, Ljava/lang/Math;->max(FF)F

    move-result v12

    .line 123
    mul-float v13, v5, v12

    add-float/2addr v13, v1

    .line 124
    iget-object v14, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;->r:Landroid/graphics/RectF;

    add-float v15, v8, v13

    add-float v2, v9, v1

    invoke-virtual {v14, v8, v9, v15, v2}, Landroid/graphics/RectF;->set(FFFF)V

    .line 125
    iget-object v2, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;->r:Landroid/graphics/RectF;

    div-float v14, v1, v3

    const/high16 v15, 0x3f000000    # 0.5f

    cmpl-float v12, v12, v15

    if-lez v12, :cond_7b

    iget-object v12, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;->active:Landroid/graphics/Paint;

    goto :goto_7d

    :cond_7b
    iget-object v12, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;->inactive:Landroid/graphics/Paint;

    :goto_7d
    move-object/from16 v15, p1

    invoke-virtual {v15, v2, v14, v14, v12}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 126
    add-float/2addr v13, v4

    add-float/2addr v8, v13

    .line 120
    add-int/lit8 v7, v7, 0x1

    const/4 v2, 0x1

    goto :goto_48

    .line 128
    :cond_88
    return-void
.end method

.method public onInitializeAccessibilityNodeInfo(Landroid/view/accessibility/AccessibilityNodeInfo;)V
    .registers 5

    .line 46
    invoke-super {p0, p1}, Landroid/view/View;->onInitializeAccessibilityNodeInfo(Landroid/view/accessibility/AccessibilityNodeInfo;)V

    .line 47
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;->count:I

    if-gtz v0, :cond_8

    return-void

    .line 48
    :cond_8
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;->page()I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;->count:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "Page %1$s of %2$s"

    invoke-static {v1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->setStateDescription(Ljava/lang/CharSequence;)V

    .line 49
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;->pageTo:Ljava/util/function/IntConsumer;

    if-eqz v0, :cond_5b

    .line 50
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;->page()I

    move-result v0

    if-lez v0, :cond_40

    .line 51
    new-instance v0, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    .line 52
    const-string v1, "Page left"

    invoke-static {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const v2, 0x1020048

    invoke-direct {v0, v2, v1}, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;-><init>(ILjava/lang/CharSequence;)V

    .line 51
    invoke-virtual {p1, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;)V

    .line 54
    :cond_40
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;->page()I

    move-result v0

    iget v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;->count:I

    add-int/lit8 v1, v1, -0x1

    if-ge v0, v1, :cond_5b

    .line 55
    new-instance v0, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    .line 56
    const-string v1, "Page right"

    invoke-static {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const v2, 0x1020049

    invoke-direct {v0, v2, v1}, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;-><init>(ILjava/lang/CharSequence;)V

    .line 55
    invoke-virtual {p1, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;)V

    .line 59
    :cond_5b
    return-void
.end method

.method protected onMeasure(II)V
    .registers 6

    .line 105
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;->naturalWidth()I

    move-result v0

    .line 106
    const/high16 v1, 0x40c00000    # 6.0f

    iget v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;->density:F

    mul-float/2addr v2, v1

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v1

    .line 107
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;->getPaddingLeft()I

    move-result v2

    add-int/2addr v0, v2

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;->getPaddingRight()I

    move-result v2

    add-int/2addr v0, v2

    invoke-static {v0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;->resolveSize(II)I

    move-result p1

    .line 108
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;->getPaddingTop()I

    move-result v0

    add-int/2addr v1, v0

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;->getPaddingBottom()I

    move-result v0

    add-int/2addr v1, v0

    invoke-static {v1, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;->resolveSize(II)I

    move-result p2

    .line 107
    invoke-virtual {p0, p1, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;->setMeasuredDimension(II)V

    .line 109
    return-void
.end method

.method public performAccessibilityAction(ILandroid/os/Bundle;)Z
    .registers 6

    .line 63
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;->pageTo:Ljava/util/function/IntConsumer;

    const/4 v1, 0x1

    if-eqz v0, :cond_1b

    const v0, 0x1020048

    if-ne p1, v0, :cond_1b

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;->page()I

    move-result v0

    if-lez v0, :cond_1b

    .line 64
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;->pageTo:Ljava/util/function/IntConsumer;

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;->page()I

    move-result p2

    sub-int/2addr p2, v1

    invoke-interface {p1, p2}, Ljava/util/function/IntConsumer;->accept(I)V

    .line 65
    return v1

    .line 67
    :cond_1b
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;->pageTo:Ljava/util/function/IntConsumer;

    if-eqz v0, :cond_38

    const v0, 0x1020049

    if-ne p1, v0, :cond_38

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;->page()I

    move-result v0

    iget v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;->count:I

    sub-int/2addr v2, v1

    if-ge v0, v2, :cond_38

    .line 68
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;->pageTo:Ljava/util/function/IntConsumer;

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;->page()I

    move-result p2

    add-int/2addr p2, v1

    invoke-interface {p1, p2}, Ljava/util/function/IntConsumer;->accept(I)V

    .line 69
    return v1

    .line 71
    :cond_38
    invoke-super {p0, p1, p2}, Landroid/view/View;->performAccessibilityAction(ILandroid/os/Bundle;)Z

    move-result p1

    return p1
.end method

.method setColor(I)V
    .registers 3

    .line 76
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;->inactive:Landroid/graphics/Paint;

    invoke-virtual {v0}, Landroid/graphics/Paint;->getColor()I

    move-result v0

    invoke-virtual {p0, p1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;->setColors(II)V

    .line 77
    return-void
.end method

.method setColors(II)V
    .registers 4

    .line 81
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;->active:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColor(I)V

    .line 82
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;->inactive:Landroid/graphics/Paint;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setColor(I)V

    .line 83
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;->invalidate()V

    .line 84
    return-void
.end method

.method setCount(I)V
    .registers 3

    .line 91
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;->count:I

    if-ne v0, p1, :cond_5

    return-void

    .line 92
    :cond_5
    iput p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;->count:I

    .line 93
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;->requestLayout()V

    .line 94
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;->invalidate()V

    .line 95
    return-void
.end method

.method setPosition(F)V
    .registers 3

    .line 98
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;->position:F

    cmpl-float v0, v0, p1

    if-nez v0, :cond_7

    return-void

    .line 99
    :cond_7
    iput p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;->position:F

    .line 100
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;->invalidate()V

    .line 101
    return-void
.end method
