.class final Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$Slot;
.super Landroid/view/View;
.source "ShoalEditBoxes.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Slot"
.end annotation


# instance fields
.field private dash:Landroid/graphics/Paint;

.field private final description:Ljava/lang/String;


# direct methods
.method constructor <init>(Landroid/content/Context;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;Ljava/lang/String;)V
    .registers 4

    .line 395
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 396
    iput-object p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$Slot;->description:Ljava/lang/String;

    .line 397
    invoke-virtual {p0, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$Slot;->restyle(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;)V

    .line 398
    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 7

    .line 408
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$Slot;->getWidth()I

    move-result v0

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$Slot;->getHeight()I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    int-to-float v0, v0

    .line 409
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$Slot;->getWidth()I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$Slot;->getHeight()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v3, v2

    div-float/2addr v0, v2

    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$Slot;->dash:Landroid/graphics/Paint;

    invoke-virtual {v4}, Landroid/graphics/Paint;->getStrokeWidth()F

    move-result v4

    div-float/2addr v4, v2

    sub-float/2addr v0, v4

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$Slot;->dash:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v3, v0, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 410
    return-void
.end method

.method public onInitializeAccessibilityNodeInfo(Landroid/view/accessibility/AccessibilityNodeInfo;)V
    .registers 3

    .line 414
    invoke-super {p0, p1}, Landroid/view/View;->onInitializeAccessibilityNodeInfo(Landroid/view/accessibility/AccessibilityNodeInfo;)V

    .line 415
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$Slot;->description:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 416
    return-void
.end method

.method restyle(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;)V
    .registers 3

    .line 401
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$Slot;->getContext()Landroid/content/Context;

    move-result-object v0

    iget p1, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;->muted:I

    invoke-static {v0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts;->dashed(Landroid/content/Context;I)Landroid/graphics/Paint;

    move-result-object p1

    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$Slot;->dash:Landroid/graphics/Paint;

    .line 402
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$Slot;->dash:Landroid/graphics/Paint;

    const/high16 v0, 0x43190000    # 153.0f

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 403
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$Slot;->invalidate()V

    .line 404
    return-void
.end method
