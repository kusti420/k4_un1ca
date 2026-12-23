.class final Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;
.super Landroid/view/View;
.source "ShoalPageDots.java"


# static fields
.field static final ACTIVE_WIDTH:F = 18.0f

.field static final DOT:F = 6.0f

.field static final SPACE:F = 6.0f

.field private static final SPACE_MIN:F = 3.0f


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

    .line 32
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 23
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;->active:Landroid/graphics/Paint;

    .line 24
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;->inactive:Landroid/graphics/Paint;

    .line 25
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;->r:Landroid/graphics/RectF;

    .line 33
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->density:F

    iput p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;->density:F

    .line 35
    invoke-virtual {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;->setImportantForAccessibility(I)V

    .line 36
    return-void
.end method

.method private fit()F
    .registers 6

    .line 122
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;->count:I

    add-int/lit8 v0, v0, -0x1

    int-to-float v0, v0

    const/high16 v1, 0x40c00000    # 6.0f

    mul-float/2addr v0, v1

    const/high16 v2, 0x41900000    # 18.0f

    add-float/2addr v0, v2

    iget v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;->density:F

    mul-float/2addr v0, v2

    .line 123
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;->getWidth()I

    move-result v2

    int-to-float v2, v2

    iget v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;->count:I

    iget v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;->density:F

    mul-float/2addr v4, v1

    invoke-static {v2, v0, v3, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;->spacing(FFIF)F

    move-result v2

    .line 124
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;->getWidth()I

    move-result v3

    int-to-float v3, v3

    iget v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;->count:I

    add-int/lit8 v4, v4, -0x1

    int-to-float v4, v4

    mul-float/2addr v4, v2

    add-float/2addr v0, v4

    iget v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;->density:F

    mul-float/2addr v4, v1

    cmpg-float v1, v2, v4

    if-gez v1, :cond_30

    goto :goto_31

    :cond_30
    const/4 v2, 0x0

    :goto_31
    add-float/2addr v0, v2

    div-float/2addr v3, v0

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {v0, v3}, Ljava/lang/Math;->min(FF)F

    move-result v0

    return v0
.end method

.method private page()I
    .registers 4

    .line 42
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

.method static spacing(FFIF)F
    .registers 6

    .line 117
    const/high16 v0, 0x40400000    # 3.0f

    mul-float/2addr v0, p3

    const/high16 v1, 0x40c00000    # 6.0f

    div-float/2addr v0, v1

    sub-float/2addr p0, p1

    int-to-float p1, p2

    div-float/2addr p0, p1

    invoke-static {p3, p0}, Ljava/lang/Math;->min(FF)F

    move-result p0

    invoke-static {v0, p0}, Ljava/lang/Math;->max(FF)F

    move-result p0

    return p0
.end method


# virtual methods
.method drawnDot()F
    .registers 3

    .line 129
    const/high16 v0, 0x40c00000    # 6.0f

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;->fit()F

    move-result v1

    mul-float/2addr v1, v0

    return v1
.end method

.method naturalWidth()I
    .registers 3

    .line 88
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
    .registers 19

    .line 134
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget v2, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;->count:I

    const/4 v3, 0x1

    if-gt v2, v3, :cond_a

    return-void

    .line 135
    :cond_a
    iget v2, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;->density:F

    const/high16 v4, 0x40c00000    # 6.0f

    mul-float/2addr v2, v4

    const/high16 v5, 0x41400000    # 12.0f

    iget v6, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;->density:F

    mul-float/2addr v6, v5

    .line 136
    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;->getWidth()I

    move-result v5

    int-to-float v5, v5

    iget v7, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;->count:I

    int-to-float v7, v7

    mul-float/2addr v7, v2

    add-float/2addr v7, v6

    iget v8, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;->count:I

    iget v9, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;->density:F

    mul-float/2addr v9, v4

    invoke-static {v5, v7, v8, v9}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;->spacing(FFIF)F

    move-result v4

    .line 137
    iget v5, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;->count:I

    sub-int/2addr v5, v3

    int-to-float v5, v5

    add-float v7, v2, v4

    mul-float/2addr v5, v7

    add-float/2addr v5, v2

    add-float/2addr v5, v6

    .line 138
    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;->getLayoutDirection()I

    move-result v7

    const/4 v8, 0x0

    if-ne v7, v3, :cond_39

    move v7, v3

    goto :goto_3a

    :cond_39
    move v7, v8

    .line 139
    :goto_3a
    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;->getWidth()I

    move-result v9

    int-to-float v9, v9

    sub-float/2addr v9, v5

    const/high16 v5, 0x40000000    # 2.0f

    div-float/2addr v9, v5

    .line 140
    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;->getHeight()I

    move-result v10

    int-to-float v10, v10

    sub-float/2addr v10, v2

    div-float/2addr v10, v5

    .line 141
    iget v11, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;->position:F

    iget v12, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;->count:I

    sub-int/2addr v12, v3

    int-to-float v12, v12

    invoke-static {v11, v12}, Ljava/lang/Math;->min(FF)F

    move-result v11

    const/4 v12, 0x0

    invoke-static {v12, v11}, Ljava/lang/Math;->max(FF)F

    move-result v11

    .line 142
    invoke-direct {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;->fit()F

    move-result v13

    .line 143
    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;->getWidth()I

    move-result v14

    int-to-float v14, v14

    div-float/2addr v14, v5

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;->getHeight()I

    move-result v15

    int-to-float v15, v15

    div-float/2addr v15, v5

    invoke-virtual {v1, v13, v13, v14, v15}, Landroid/graphics/Canvas;->scale(FFFF)V

    .line 144
    nop

    :goto_6d
    iget v13, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;->count:I

    if-ge v8, v13, :cond_af

    .line 145
    if-eqz v7, :cond_78

    iget v13, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;->count:I

    sub-int/2addr v13, v3

    sub-int/2addr v13, v8

    goto :goto_79

    :cond_78
    move v13, v8

    .line 146
    :goto_79
    int-to-float v13, v13

    sub-float v13, v11, v13

    invoke-static {v13}, Ljava/lang/Math;->abs(F)F

    move-result v13

    const/high16 v14, 0x3f800000    # 1.0f

    sub-float/2addr v14, v13

    invoke-static {v12, v14}, Ljava/lang/Math;->max(FF)F

    move-result v13

    .line 147
    mul-float v14, v6, v13

    add-float/2addr v14, v2

    .line 148
    iget-object v15, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;->r:Landroid/graphics/RectF;

    add-float v3, v9, v14

    move/from16 v16, v5

    add-float v5, v10, v2

    invoke-virtual {v15, v9, v10, v3, v5}, Landroid/graphics/RectF;->set(FFFF)V

    .line 149
    iget-object v3, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;->r:Landroid/graphics/RectF;

    div-float v5, v2, v16

    const/high16 v15, 0x3f000000    # 0.5f

    cmpl-float v13, v13, v15

    if-lez v13, :cond_a2

    iget-object v13, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;->active:Landroid/graphics/Paint;

    goto :goto_a4

    :cond_a2
    iget-object v13, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;->inactive:Landroid/graphics/Paint;

    :goto_a4
    invoke-virtual {v1, v3, v5, v5, v13}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 150
    add-float/2addr v14, v4

    add-float/2addr v9, v14

    .line 144
    add-int/lit8 v8, v8, 0x1

    move/from16 v5, v16

    const/4 v3, 0x1

    goto :goto_6d

    .line 152
    :cond_af
    return-void
.end method

.method public onInitializeAccessibilityNodeInfo(Landroid/view/accessibility/AccessibilityNodeInfo;)V
    .registers 5

    .line 47
    invoke-super {p0, p1}, Landroid/view/View;->onInitializeAccessibilityNodeInfo(Landroid/view/accessibility/AccessibilityNodeInfo;)V

    .line 48
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;->count:I

    if-gtz v0, :cond_8

    return-void

    .line 49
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

    .line 50
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;->pageTo:Ljava/util/function/IntConsumer;

    if-eqz v0, :cond_5b

    .line 51
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;->page()I

    move-result v0

    if-lez v0, :cond_40

    .line 52
    new-instance v0, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    .line 53
    const-string v1, "Page left"

    invoke-static {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const v2, 0x1020048

    invoke-direct {v0, v2, v1}, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;-><init>(ILjava/lang/CharSequence;)V

    .line 52
    invoke-virtual {p1, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;)V

    .line 55
    :cond_40
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;->page()I

    move-result v0

    iget v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;->count:I

    add-int/lit8 v1, v1, -0x1

    if-ge v0, v1, :cond_5b

    .line 56
    new-instance v0, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    .line 57
    const-string v1, "Page right"

    invoke-static {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const v2, 0x1020049

    invoke-direct {v0, v2, v1}, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;-><init>(ILjava/lang/CharSequence;)V

    .line 56
    invoke-virtual {p1, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;)V

    .line 60
    :cond_5b
    return-void
.end method

.method protected onMeasure(II)V
    .registers 6

    .line 106
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;->naturalWidth()I

    move-result v0

    .line 107
    const/high16 v1, 0x40c00000    # 6.0f

    iget v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;->density:F

    mul-float/2addr v2, v1

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v1

    .line 108
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;->getPaddingLeft()I

    move-result v2

    add-int/2addr v0, v2

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;->getPaddingRight()I

    move-result v2

    add-int/2addr v0, v2

    invoke-static {v0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;->resolveSize(II)I

    move-result p1

    .line 109
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;->getPaddingTop()I

    move-result v0

    add-int/2addr v1, v0

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;->getPaddingBottom()I

    move-result v0

    add-int/2addr v1, v0

    invoke-static {v1, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;->resolveSize(II)I

    move-result p2

    .line 108
    invoke-virtual {p0, p1, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;->setMeasuredDimension(II)V

    .line 110
    return-void
.end method

.method public performAccessibilityAction(ILandroid/os/Bundle;)Z
    .registers 6

    .line 64
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;->pageTo:Ljava/util/function/IntConsumer;

    const/4 v1, 0x1

    if-eqz v0, :cond_1b

    const v0, 0x1020048

    if-ne p1, v0, :cond_1b

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;->page()I

    move-result v0

    if-lez v0, :cond_1b

    .line 65
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;->pageTo:Ljava/util/function/IntConsumer;

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;->page()I

    move-result p2

    sub-int/2addr p2, v1

    invoke-interface {p1, p2}, Ljava/util/function/IntConsumer;->accept(I)V

    .line 66
    return v1

    .line 68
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

    .line 69
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;->pageTo:Ljava/util/function/IntConsumer;

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;->page()I

    move-result p2

    add-int/2addr p2, v1

    invoke-interface {p1, p2}, Ljava/util/function/IntConsumer;->accept(I)V

    .line 70
    return v1

    .line 72
    :cond_38
    invoke-super {p0, p1, p2}, Landroid/view/View;->performAccessibilityAction(ILandroid/os/Bundle;)Z

    move-result p1

    return p1
.end method

.method setColor(I)V
    .registers 3

    .line 77
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;->inactive:Landroid/graphics/Paint;

    invoke-virtual {v0}, Landroid/graphics/Paint;->getColor()I

    move-result v0

    invoke-virtual {p0, p1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;->setColors(II)V

    .line 78
    return-void
.end method

.method setColors(II)V
    .registers 4

    .line 82
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;->active:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColor(I)V

    .line 83
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;->inactive:Landroid/graphics/Paint;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setColor(I)V

    .line 84
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;->invalidate()V

    .line 85
    return-void
.end method

.method setCount(I)V
    .registers 3

    .line 92
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;->count:I

    if-ne v0, p1, :cond_5

    return-void

    .line 93
    :cond_5
    iput p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;->count:I

    .line 94
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;->requestLayout()V

    .line 95
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;->invalidate()V

    .line 96
    return-void
.end method

.method setPosition(F)V
    .registers 3

    .line 99
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;->position:F

    cmpl-float v0, v0, p1

    if-nez v0, :cond_7

    return-void

    .line 100
    :cond_7
    iput p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;->position:F

    .line 101
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;->invalidate()V

    .line 102
    return-void
.end method
