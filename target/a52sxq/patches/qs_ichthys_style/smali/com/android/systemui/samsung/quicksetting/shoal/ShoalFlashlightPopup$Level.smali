.class final Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Level;
.super Landroid/view/View;
.source "ShoalFlashlightPopup.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "Level"
.end annotation


# instance fields
.field private final bounds:[F

.field private final fillPaint:Landroid/graphics/Paint;

.field private final fillPath:Landroid/graphics/Path;

.field private final fillRect:Landroid/graphics/Path;

.field private final hairlinePaint:Landroid/graphics/Paint;

.field private final labelPaint:Landroid/graphics/Paint;

.field private final metrics:Landroid/graphics/Paint$FontMetrics;

.field final synthetic this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;

.field private final tickPaint:Landroid/graphics/Paint;

.field private final touchSlop:I

.field private final trackPaint:Landroid/graphics/Paint;

.field private final trackPath:Landroid/graphics/Path;

.field private final valuePaint:Landroid/graphics/Paint;


# direct methods
.method constructor <init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;Landroid/content/Context;)V
    .registers 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010,
            0x0
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 691
    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Level;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;

    .line 692
    invoke-direct {p0, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 680
    const/4 v0, 0x2

    new-array v0, v0, [F

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Level;->bounds:[F

    .line 681
    new-instance v0, Landroid/graphics/Paint$FontMetrics;

    invoke-direct {v0}, Landroid/graphics/Paint$FontMetrics;-><init>()V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Level;->metrics:Landroid/graphics/Paint$FontMetrics;

    .line 682
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Level;->trackPaint:Landroid/graphics/Paint;

    .line 683
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Level;->fillPaint:Landroid/graphics/Paint;

    .line 684
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Level;->hairlinePaint:Landroid/graphics/Paint;

    .line 685
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Level;->tickPaint:Landroid/graphics/Paint;

    .line 686
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Level;->labelPaint:Landroid/graphics/Paint;

    .line 687
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Level;->valuePaint:Landroid/graphics/Paint;

    .line 688
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Level;->trackPath:Landroid/graphics/Path;

    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Level;->fillRect:Landroid/graphics/Path;

    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Level;->fillPath:Landroid/graphics/Path;

    .line 693
    invoke-static {p2}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result v0

    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Level;->touchSlop:I

    .line 694
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Level;->labelPaint:Landroid/graphics/Paint;

    const/16 v2, 0x1f4

    invoke-static {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->text(I)Landroid/graphics/Typeface;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 695
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Level;->valuePaint:Landroid/graphics/Paint;

    const/16 v2, 0x190

    invoke-static {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->mono(I)Landroid/graphics/Typeface;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 696
    invoke-virtual {p2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p2

    iget p2, p2, Landroid/util/DisplayMetrics;->scaledDensity:F

    .line 697
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Level;->labelPaint:Landroid/graphics/Paint;

    const/high16 v2, 0x41500000    # 13.0f

    mul-float/2addr v2, p2

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 698
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Level;->valuePaint:Landroid/graphics/Paint;

    const/high16 v2, 0x41480000    # 12.5f

    mul-float/2addr p2, v2

    invoke-virtual {v0, p2}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 699
    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Level;->hairlinePaint:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 700
    invoke-virtual {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Level;->setFocusable(Z)V

    .line 701
    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->-$$Nest$fgetsliderLabel(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Level;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 702
    return-void
.end method

.method private edge()F
    .registers 3

    .line 723
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Level;->trackHeight()F

    move-result v0

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v0, v1

    return v0
.end method

.method private rtl()Z
    .registers 3

    .line 727
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Level;->getLayoutDirection()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_8

    goto :goto_9

    :cond_8
    const/4 v1, 0x0

    :goto_9
    return v1
.end method

.method private trackHeight()F
    .registers 3

    .line 719
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Level;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->-$$Nest$fgetdensity(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;)F

    move-result v0

    const/high16 v1, 0x42600000    # 56.0f

    mul-float/2addr v0, v1

    return v0
.end method

.method private trackTop()F
    .registers 3

    .line 715
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Level;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->-$$Nest$fgetdensity(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;)F

    move-result v0

    const/high16 v1, 0x42180000    # 38.0f

    mul-float/2addr v0, v1

    return v0
.end method


# virtual methods
.method public getAccessibilityClassName()Ljava/lang/CharSequence;
    .registers 2

    .line 814
    const-string v0, "android.widget.SeekBar"

    return-object v0
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 21

    .line 741
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    :try_start_4
    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Level;->getWidth()I

    move-result v2

    .line 742
    if-gtz v2, :cond_b

    return-void

    .line 743
    :cond_b
    invoke-direct {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Level;->rtl()Z

    move-result v3

    .line 744
    iget-object v4, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Level;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;

    invoke-static {v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->-$$Nest$mstep(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;)I

    move-result v4

    .line 746
    iget-object v5, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Level;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;

    invoke-static {v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->-$$Nest$fgetdensity(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;)F

    move-result v5

    const/high16 v6, 0x41e00000    # 28.0f

    mul-float/2addr v5, v6

    iget-object v6, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Level;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;

    invoke-static {v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->-$$Nest$fgetdensity(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;)F

    move-result v6

    const/high16 v7, 0x40800000    # 4.0f

    mul-float/2addr v6, v7

    iget-object v7, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Level;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;

    invoke-static {v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->-$$Nest$fgetdensity(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;)F

    move-result v7

    const/high16 v8, 0x41000000    # 8.0f

    mul-float/2addr v7, v8

    .line 747
    iget-object v8, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Level;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;

    invoke-static {v8}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->-$$Nest$fgetsliderLabel(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;)Ljava/lang/CharSequence;

    move-result-object v8

    invoke-interface {v8}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v8

    iget-object v9, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Level;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;

    invoke-static {v9, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->-$$Nest$mvalueText(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;I)Ljava/lang/CharSequence;

    move-result-object v9

    invoke-interface {v9}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v9

    .line 748
    iget-object v10, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Level;->labelPaint:Landroid/graphics/Paint;

    invoke-virtual {v10, v8}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v10

    iget-object v11, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Level;->valuePaint:Landroid/graphics/Paint;

    invoke-virtual {v11, v9}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v11

    .line 749
    iget-object v12, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Level;->labelPaint:Landroid/graphics/Paint;

    iget-object v13, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Level;->metrics:Landroid/graphics/Paint$FontMetrics;

    invoke-virtual {v12, v13}, Landroid/graphics/Paint;->getFontMetrics(Landroid/graphics/Paint$FontMetrics;)F

    .line 750
    const/high16 v12, 0x40000000    # 2.0f

    div-float/2addr v5, v12

    iget-object v13, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Level;->metrics:Landroid/graphics/Paint$FontMetrics;

    iget v13, v13, Landroid/graphics/Paint$FontMetrics;->ascent:F

    iget-object v14, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Level;->metrics:Landroid/graphics/Paint$FontMetrics;

    iget v14, v14, Landroid/graphics/Paint$FontMetrics;->descent:F

    add-float/2addr v13, v14

    div-float/2addr v13, v12

    sub-float v13, v5, v13

    .line 751
    iget-object v14, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Level;->valuePaint:Landroid/graphics/Paint;

    iget-object v15, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Level;->metrics:Landroid/graphics/Paint$FontMetrics;

    invoke-virtual {v14, v15}, Landroid/graphics/Paint;->getFontMetrics(Landroid/graphics/Paint$FontMetrics;)F

    .line 752
    iget-object v14, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Level;->metrics:Landroid/graphics/Paint$FontMetrics;

    iget v14, v14, Landroid/graphics/Paint$FontMetrics;->ascent:F

    iget-object v15, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Level;->metrics:Landroid/graphics/Paint$FontMetrics;

    iget v15, v15, Landroid/graphics/Paint$FontMetrics;->descent:F

    add-float/2addr v14, v15

    div-float/2addr v14, v12

    sub-float/2addr v5, v14

    .line 753
    if-eqz v3, :cond_8a

    .line 754
    int-to-float v14, v2

    sub-float/2addr v14, v6

    sub-float/2addr v14, v10

    iget-object v6, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Level;->labelPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v8, v14, v13, v6}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 755
    sub-float/2addr v14, v7

    sub-float/2addr v14, v11

    iget-object v6, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Level;->valuePaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v9, v14, v5, v6}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    goto :goto_96

    .line 757
    :cond_8a
    iget-object v11, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Level;->labelPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v8, v6, v13, v11}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 758
    add-float/2addr v6, v10

    add-float/2addr v6, v7

    iget-object v7, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Level;->valuePaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v9, v6, v5, v7}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 761
    :goto_96
    invoke-direct {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Level;->trackTop()F

    move-result v15

    invoke-direct {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Level;->trackHeight()F

    move-result v5

    invoke-direct {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Level;->edge()F

    move-result v6

    .line 762
    iget-object v7, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Level;->trackPath:Landroid/graphics/Path;

    iget-object v8, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Level;->trackPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v7, v8}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 763
    iget-object v7, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Level;->bounds:[F

    .line 764
    iget-object v8, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Level;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;

    invoke-static {v8}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->-$$Nest$fgetlevels(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;)I

    move-result v8

    invoke-static {v4, v8}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTorchLevels;->frac(II)F

    move-result v8

    int-to-float v2, v2

    invoke-static {v8, v2, v6, v3, v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTrack;->fill(FFFZ[F)V

    .line 765
    const/4 v8, 0x1

    aget v9, v7, v8

    const/4 v10, 0x0

    aget v11, v7, v10

    cmpl-float v9, v9, v11

    if-lez v9, :cond_ea

    .line 766
    iget-object v9, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Level;->fillRect:Landroid/graphics/Path;

    invoke-virtual {v9}, Landroid/graphics/Path;->reset()V

    .line 767
    iget-object v13, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Level;->fillRect:Landroid/graphics/Path;

    aget v14, v7, v10

    aget v16, v7, v8

    add-float v17, v15, v5

    sget-object v18, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual/range {v13 .. v18}, Landroid/graphics/Path;->addRect(FFFFLandroid/graphics/Path$Direction;)V

    .line 768
    iget-object v7, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Level;->fillPath:Landroid/graphics/Path;

    iget-object v9, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Level;->trackPath:Landroid/graphics/Path;

    iget-object v11, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Level;->fillRect:Landroid/graphics/Path;

    sget-object v13, Landroid/graphics/Path$Op;->INTERSECT:Landroid/graphics/Path$Op;

    invoke-virtual {v7, v9, v11, v13}, Landroid/graphics/Path;->op(Landroid/graphics/Path;Landroid/graphics/Path;Landroid/graphics/Path$Op;)Z

    move-result v7

    if-eqz v7, :cond_ea

    iget-object v7, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Level;->fillPath:Landroid/graphics/Path;

    iget-object v9, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Level;->fillPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v7, v9}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 771
    :cond_ea
    iget-object v7, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Level;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;

    invoke-static {v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->-$$Nest$fgetpanel(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    move-result-object v7

    iget-object v7, v7, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->theme:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;

    .line 772
    move v9, v10

    :goto_f3
    iget-object v11, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Level;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;

    invoke-static {v11}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->-$$Nest$fgetlevels(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;)I

    move-result v11

    if-gt v9, v11, :cond_13a

    .line 773
    iget-object v11, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Level;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;

    invoke-static {v11}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->-$$Nest$fgetlevels(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;)I

    move-result v11

    invoke-static {v9, v11}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTorchLevels;->frac(II)F

    move-result v11

    invoke-static {v11, v2, v6, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTrack;->xOf(FFFZ)F

    move-result v11

    .line 774
    if-ge v9, v4, :cond_10d

    move v13, v8

    goto :goto_10e

    :cond_10d
    move v13, v10

    .line 775
    :goto_10e
    if-ne v9, v4, :cond_113

    if-lez v4, :cond_113

    goto :goto_136

    .line 776
    :cond_113
    iget-object v14, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Level;->tickPaint:Landroid/graphics/Paint;

    if-eqz v13, :cond_11a

    iget v13, v7, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->brightnessAccentGraphic:I

    goto :goto_122

    :cond_11a
    iget v13, v7, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->brightnessLabel:I

    const/high16 v8, 0x3f000000    # 0.5f

    invoke-static {v13, v8}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColor;->withAlpha(IF)I

    move-result v13

    :goto_122
    invoke-virtual {v14, v13}, Landroid/graphics/Paint;->setColor(I)V

    .line 777
    div-float v8, v5, v12

    add-float/2addr v8, v15

    iget-object v13, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Level;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;

    invoke-static {v13}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->-$$Nest$fgetdensity(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;)F

    move-result v13

    const/high16 v14, 0x3fc00000    # 1.5f

    mul-float/2addr v13, v14

    iget-object v14, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Level;->tickPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v11, v8, v13, v14}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 772
    :goto_136
    add-int/lit8 v9, v9, 0x1

    const/4 v8, 0x1

    goto :goto_f3

    .line 779
    :cond_13a
    iget-object v3, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Level;->hairlinePaint:Landroid/graphics/Paint;

    invoke-virtual {v3}, Landroid/graphics/Paint;->getStrokeWidth()F

    move-result v3

    div-float/2addr v3, v12

    .line 780
    move v4, v2

    add-float v2, v15, v3

    sub-float/2addr v4, v3

    add-float/2addr v15, v5

    sub-float/2addr v15, v3

    div-float/2addr v5, v12

    sub-float/2addr v5, v3

    iget-object v7, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Level;->hairlinePaint:Landroid/graphics/Paint;

    move v6, v5

    move-object v0, v1

    move v1, v3

    move v3, v4

    move v4, v15

    invoke-virtual/range {v0 .. v7}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V
    :try_end_153
    .catchall {:try_start_4 .. :try_end_153} :catchall_154

    .line 783
    goto :goto_15c

    .line 781
    :catchall_154
    move-exception v0

    .line 782
    const-string v1, "ShoalQs"

    const-string v2, "flashlight: slider draw"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 784
    :goto_15c
    return-void
.end method

.method public onInitializeAccessibilityNodeInfo(Landroid/view/accessibility/AccessibilityNodeInfo;)V
    .registers 7

    .line 819
    invoke-super {p0, p1}, Landroid/view/View;->onInitializeAccessibilityNodeInfo(Landroid/view/accessibility/AccessibilityNodeInfo;)V

    .line 821
    :try_start_3
    new-instance v0, Landroid/view/accessibility/AccessibilityNodeInfo$RangeInfo;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Level;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;

    invoke-static {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->-$$Nest$fgetlevels(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;)I

    move-result v1

    int-to-float v1, v1

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Level;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;

    .line 822
    invoke-static {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->-$$Nest$mstep(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;)I

    move-result v2

    int-to-float v2, v2

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-direct {v0, v3, v4, v1, v2}, Landroid/view/accessibility/AccessibilityNodeInfo$RangeInfo;-><init>(IFFF)V

    .line 821
    invoke-virtual {p1, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->setRangeInfo(Landroid/view/accessibility/AccessibilityNodeInfo$RangeInfo;)V

    .line 823
    sget-object v0, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;->ACTION_SCROLL_FORWARD:Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    invoke-virtual {p1, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;)V

    .line 824
    sget-object v0, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;->ACTION_SCROLL_BACKWARD:Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    invoke-virtual {p1, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;)V

    .line 825
    sget-object v0, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;->ACTION_SET_PROGRESS:Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    invoke-virtual {p1, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;)V
    :try_end_2a
    .catchall {:try_start_3 .. :try_end_2a} :catchall_2b

    .line 828
    goto :goto_33

    .line 826
    :catchall_2b
    move-exception p1

    .line 827
    const-string v0, "ShoalQs"

    const-string v1, "flashlight: accessibility info"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 829
    :goto_33
    return-void
.end method

.method protected onSizeChanged(IIII)V
    .registers 13

    .line 732
    invoke-super {p0, p1, p2, p3, p4}, Landroid/view/View;->onSizeChanged(IIII)V

    .line 733
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Level;->trackTop()F

    move-result v2

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Level;->trackHeight()F

    move-result p2

    .line 734
    iget-object p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Level;->trackPath:Landroid/graphics/Path;

    invoke-virtual {p3}, Landroid/graphics/Path;->reset()V

    .line 735
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Level;->trackPath:Landroid/graphics/Path;

    int-to-float v3, p1

    add-float v4, v2, p2

    const/high16 p1, 0x40000000    # 2.0f

    div-float v5, p2, p1

    sget-object v7, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    const/4 v1, 0x0

    move v6, v5

    invoke-virtual/range {v0 .. v7}, Landroid/graphics/Path;->addRoundRect(FFFFFFLandroid/graphics/Path$Direction;)V

    .line 736
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 10

    .line 789
    :try_start_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    packed-switch v0, :pswitch_data_72

    goto :goto_65

    .line 800
    :pswitch_8
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Level;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;

    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->-$$Nest$fgetmodel(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTorchDrag;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTorchDrag;->cancel()V

    .line 801
    goto :goto_65

    .line 794
    :pswitch_12
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Level;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->-$$Nest$fgetmodel(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTorchDrag;

    move-result-object v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v3

    iget p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Level;->touchSlop:I

    int-to-float v4, p1

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Level;->getWidth()I

    move-result p1

    int-to-float v5, p1

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Level;->edge()F

    move-result v6

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Level;->rtl()Z

    move-result v7

    invoke-virtual/range {v1 .. v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTorchDrag;->move(FFFFFZ)V

    .line 795
    goto :goto_65

    .line 797
    :pswitch_34
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Level;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->-$$Nest$fgetmodel(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTorchDrag;

    move-result-object v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Level;->getWidth()I

    move-result v1

    int-to-float v1, v1

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Level;->edge()F

    move-result v2

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Level;->rtl()Z

    move-result v3

    invoke-virtual {v0, p1, v1, v2, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTorchDrag;->up(FFFZ)V

    .line 798
    goto :goto_65

    .line 791
    :pswitch_4f
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Level;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->-$$Nest$fgetmodel(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTorchDrag;

    move-result-object v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Level;->trackTop()F

    move-result v2

    invoke-virtual {v0, v1, p1, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTorchDrag;->down(FFF)V
    :try_end_64
    .catchall {:try_start_0 .. :try_end_64} :catchall_67

    .line 792
    nop

    .line 805
    :goto_65
    const/4 p1, 0x1

    return p1

    .line 806
    :catchall_67
    move-exception v0

    move-object p1, v0

    .line 807
    const-string v0, "ShoalQs"

    const-string v1, "flashlight: slider touch"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 808
    const/4 p1, 0x0

    return p1

    :pswitch_data_72
    .packed-switch 0x0
        :pswitch_4f
        :pswitch_34
        :pswitch_12
        :pswitch_8
    .end packed-switch
.end method

.method public performAccessibilityAction(ILandroid/os/Bundle;)Z
    .registers 6

    .line 835
    const/16 v0, 0x1000

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-ne p1, v0, :cond_10

    .line 836
    :try_start_6
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Level;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;

    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->-$$Nest$mstep(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;)I

    move-result p1

    add-int/2addr p1, v2

    goto :goto_34

    .line 847
    :catchall_e
    move-exception p1

    goto :goto_4e

    .line 837
    :cond_10
    const/16 v0, 0x2000

    if-ne p1, v0, :cond_1c

    .line 838
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Level;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;

    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->-$$Nest$mstep(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;)I

    move-result p1

    sub-int/2addr p1, v2

    goto :goto_34

    .line 839
    :cond_1c
    const v0, 0x102003d

    if-ne p1, v0, :cond_49

    if-eqz p2, :cond_49

    .line 840
    const-string p1, "android.view.accessibility.action.ARGUMENT_PROGRESS_VALUE"

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Level;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->-$$Nest$mstep(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;)I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p2, p1, v0}, Landroid/os/Bundle;->getFloat(Ljava/lang/String;F)F

    move-result p1

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    .line 844
    :goto_34
    if-lez p1, :cond_3f

    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Level;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;

    invoke-virtual {p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->usable()Z

    move-result p2

    if-nez p2, :cond_3f

    return v1

    .line 845
    :cond_3f
    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Level;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;

    invoke-static {p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->-$$Nest$fgetmodel(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTorchDrag;

    move-result-object p2

    invoke-virtual {p2, p1, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTorchDrag;->choose(IZ)V

    .line 846
    return v2

    .line 842
    :cond_49
    invoke-super {p0, p1, p2}, Landroid/view/View;->performAccessibilityAction(ILandroid/os/Bundle;)Z

    move-result p1
    :try_end_4d
    .catchall {:try_start_6 .. :try_end_4d} :catchall_e

    return p1

    .line 848
    :goto_4e
    const-string p2, "ShoalQs"

    const-string v0, "flashlight: accessibility action"

    invoke-static {p2, v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 849
    return v1
.end method

.method restyle()V
    .registers 5

    .line 705
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Level;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->-$$Nest$fgetpanel(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    move-result-object v0

    iget-object v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->theme:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;

    .line 706
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Level;->trackPaint:Landroid/graphics/Paint;

    iget v2, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->brightnessTrack:I

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 707
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Level;->fillPaint:Landroid/graphics/Paint;

    iget v2, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->brightnessFill:I

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 708
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Level;->hairlinePaint:Landroid/graphics/Paint;

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Level;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;

    invoke-static {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->-$$Nest$fgetdensity(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;)F

    move-result v2

    const/high16 v3, 0x3f800000    # 1.0f

    mul-float/2addr v2, v3

    invoke-static {v3, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 709
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Level;->hairlinePaint:Landroid/graphics/Paint;

    iget v2, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->brightnessHairline:I

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 710
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Level;->labelPaint:Landroid/graphics/Paint;

    iget v2, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->brightnessLabel:I

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 711
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Level;->valuePaint:Landroid/graphics/Paint;

    iget v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->brightnessValue:I

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 712
    return-void
.end method
