.class final Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Toggle;
.super Landroid/view/View;
.source "ShoalFlashlightPopup.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "Toggle"
.end annotation


# instance fields
.field private final paint:Landroid/graphics/Paint;

.field private final r:Landroid/graphics/RectF;

.field shown:Z

.field final synthetic this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;


# direct methods
.method constructor <init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;Landroid/content/Context;)V
    .registers 4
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

    .line 617
    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Toggle;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;

    .line 618
    invoke-direct {p0, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 613
    new-instance p2, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p2, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Toggle;->paint:Landroid/graphics/Paint;

    .line 614
    new-instance p2, Landroid/graphics/RectF;

    invoke-direct {p2}, Landroid/graphics/RectF;-><init>()V

    iput-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Toggle;->r:Landroid/graphics/RectF;

    .line 619
    invoke-virtual {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Toggle;->setClickable(Z)V

    .line 620
    invoke-virtual {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Toggle;->setFocusable(Z)V

    .line 621
    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->-$$Nest$fgetname(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;)Ljava/lang/CharSequence;

    move-result-object p2

    invoke-virtual {p0, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Toggle;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 622
    new-instance p2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Toggle$$ExternalSyntheticLambda0;

    invoke-direct {p2, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Toggle$$ExternalSyntheticLambda0;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;)V

    invoke-virtual {p0, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Toggle;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 629
    return-void
.end method

.method static synthetic lambda$new$0(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;Landroid/view/View;)V
    .registers 3

    .line 624
    :try_start_0
    invoke-static {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->-$$Nest$fgetmodel(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTorchDrag;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTorchDrag;->toggle()V
    :try_end_7
    .catchall {:try_start_0 .. :try_end_7} :catchall_8

    .line 627
    goto :goto_10

    .line 625
    :catchall_8
    move-exception p0

    .line 626
    const-string p1, "ShoalQs"

    const-string v0, "flashlight: toggle"

    invoke-static {p1, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 628
    :goto_10
    return-void
.end method


# virtual methods
.method public getAccessibilityClassName()Ljava/lang/CharSequence;
    .registers 2

    .line 662
    const-string v0, "android.widget.Switch"

    return-object v0
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 10

    .line 634
    :try_start_0
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Toggle;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->-$$Nest$fgetpanel(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    move-result-object v0

    iget-object v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->theme:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;

    .line 635
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Toggle;->getWidth()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Toggle;->getHeight()I

    move-result v2

    int-to-float v2, v2

    .line 636
    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Toggle;->paint:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 637
    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Toggle;->paint:Landroid/graphics/Paint;

    iget-boolean v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Toggle;->shown:Z

    if-eqz v4, :cond_22

    iget v4, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->tileActiveFill:I

    goto :goto_24

    :cond_22
    iget v4, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->tileInactiveFill:I

    :goto_24
    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 638
    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Toggle;->r:Landroid/graphics/RectF;

    const/4 v4, 0x0

    invoke-virtual {v3, v4, v4, v1, v2}, Landroid/graphics/RectF;->set(FFFF)V

    .line 639
    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Toggle;->r:Landroid/graphics/RectF;

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v2, v4

    iget-object v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Toggle;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v3, v2, v2, v5}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 640
    iget-boolean v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Toggle;->shown:Z

    if-eqz v3, :cond_3e

    iget v3, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->tileActiveStroke:I

    goto :goto_40

    :cond_3e
    iget v3, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->tileInactiveStroke:I

    .line 641
    :goto_40
    invoke-static {v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColor;->alpha(I)I

    move-result v5

    if-eqz v5, :cond_73

    .line 642
    iget-object v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Toggle;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;

    invoke-static {v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->-$$Nest$fgetdensity(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;)F

    move-result v5

    const/high16 v6, 0x3f800000    # 1.0f

    mul-float/2addr v5, v6

    invoke-static {v6, v5}, Ljava/lang/Math;->max(FF)F

    move-result v5

    .line 643
    iget-object v6, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Toggle;->paint:Landroid/graphics/Paint;

    sget-object v7, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v6, v7}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 644
    iget-object v6, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Toggle;->paint:Landroid/graphics/Paint;

    invoke-virtual {v6, v5}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 645
    iget-object v6, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Toggle;->paint:Landroid/graphics/Paint;

    invoke-virtual {v6, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 646
    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Toggle;->r:Landroid/graphics/RectF;

    div-float/2addr v5, v4

    invoke-virtual {v3, v5, v5}, Landroid/graphics/RectF;->inset(FF)V

    .line 647
    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Toggle;->r:Landroid/graphics/RectF;

    sub-float v4, v2, v5

    iget-object v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Toggle;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v3, v4, v4, v5}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 649
    :cond_73
    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Toggle;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;

    invoke-static {v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->-$$Nest$fgetdensity(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;)F

    move-result v3

    const/high16 v4, 0x40800000    # 4.0f

    mul-float/2addr v3, v4

    sub-float v3, v2, v3

    .line 650
    iget-boolean v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Toggle;->shown:Z

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Toggle;->getLayoutDirection()I

    move-result v5

    const/4 v6, 0x0

    const/4 v7, 0x1

    if-ne v5, v7, :cond_8a

    move v5, v7

    goto :goto_8b

    :cond_8a
    move v5, v6

    :goto_8b
    if-eq v4, v5, :cond_8e

    move v6, v7

    .line 651
    :cond_8e
    if-eqz v6, :cond_92

    sub-float/2addr v1, v2

    goto :goto_93

    :cond_92
    move v1, v2

    .line 652
    :goto_93
    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Toggle;->paint:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 653
    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Toggle;->paint:Landroid/graphics/Paint;

    iget-boolean v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Toggle;->shown:Z

    if-eqz v5, :cond_a3

    iget v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->tileActiveContent:I

    goto :goto_a5

    :cond_a3
    iget v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->tileInactiveContent:I

    :goto_a5
    invoke-virtual {v4, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 654
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Toggle;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v2, v3, v0}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V
    :try_end_ad
    .catchall {:try_start_0 .. :try_end_ad} :catchall_ae

    .line 657
    goto :goto_b6

    .line 655
    :catchall_ae
    move-exception p1

    .line 656
    const-string v0, "ShoalQs"

    const-string v1, "flashlight: toggle draw"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 658
    :goto_b6
    return-void
.end method

.method public onInitializeAccessibilityNodeInfo(Landroid/view/accessibility/AccessibilityNodeInfo;)V
    .registers 3

    .line 667
    invoke-super {p0, p1}, Landroid/view/View;->onInitializeAccessibilityNodeInfo(Landroid/view/accessibility/AccessibilityNodeInfo;)V

    .line 668
    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->setCheckable(Z)V

    .line 669
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Toggle;->shown:Z

    invoke-virtual {p1, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->setChecked(Z)V

    .line 670
    return-void
.end method
