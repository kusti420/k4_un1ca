.class final Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$BoxSpan;
.super Landroid/text/style/ReplacementSpan;
.source "ShoalNotesPage.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "BoxSpan"
.end annotation


# instance fields
.field private final done:Z

.field final synthetic this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;


# direct methods
.method constructor <init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;Z)V
    .registers 3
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

    .line 1766
    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$BoxSpan;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;

    invoke-direct {p0}, Landroid/text/style/ReplacementSpan;-><init>()V

    .line 1767
    iput-boolean p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$BoxSpan;->done:Z

    .line 1768
    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;Ljava/lang/CharSequence;IIFIIILandroid/graphics/Paint;)V
    .registers 14

    .line 1777
    invoke-virtual {p9}, Landroid/graphics/Paint;->getTextSize()F

    move-result p2

    const p3, 0x3f666666    # 0.9f

    mul-float/2addr p2, p3

    .line 1778
    add-int/2addr p6, p8

    int-to-float p3, p6

    const/high16 p4, 0x40000000    # 2.0f

    div-float/2addr p3, p4

    .line 1779
    new-instance p6, Landroid/graphics/RectF;

    div-float p7, p2, p4

    sub-float p8, p3, p7

    add-float v0, p5, p2

    add-float/2addr p3, p7

    invoke-direct {p6, p5, p8, v0, p3}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 1780
    invoke-virtual {p9}, Landroid/graphics/Paint;->getColor()I

    move-result p3

    .line 1781
    invoke-virtual {p9}, Landroid/graphics/Paint;->getStyle()Landroid/graphics/Paint$Style;

    move-result-object p5

    .line 1782
    invoke-virtual {p9}, Landroid/graphics/Paint;->getStrokeWidth()F

    move-result p7

    .line 1783
    sget-object p8, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p9, p8}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1784
    iget-object p8, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$BoxSpan;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;

    invoke-static {p8}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$fgetdensity(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;)F

    move-result p8

    const/high16 v0, 0x3fc00000    # 1.5f

    mul-float/2addr p8, v0

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {p8, v0}, Ljava/lang/Math;->max(FF)F

    move-result p8

    invoke-virtual {p9, p8}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1785
    iget-boolean p8, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$BoxSpan;->done:Z

    if-eqz p8, :cond_49

    iget-object p8, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$BoxSpan;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;

    invoke-static {p8}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$fgett(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;

    move-result-object p8

    iget p8, p8, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->shoalAccentGraphic:I

    goto :goto_4f

    :cond_49
    iget-object p8, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$BoxSpan;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;

    invoke-static {p8}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$mcMuted(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;)I

    move-result p8

    :goto_4f
    invoke-virtual {p9, p8}, Landroid/graphics/Paint;->setColor(I)V

    .line 1786
    const p8, 0x3e99999a    # 0.3f

    mul-float/2addr p8, p2

    invoke-virtual {p1, p6, p8, p8, p9}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 1787
    iget-boolean p8, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$BoxSpan;->done:Z

    if-eqz p8, :cond_a1

    .line 1788
    sget-object p8, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p9, p8}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1789
    iget-object p8, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$BoxSpan;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;

    invoke-static {p8}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$fgett(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;

    move-result-object p8

    iget p8, p8, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->shoalAccentGraphic:I

    invoke-virtual {p9, p8}, Landroid/graphics/Paint;->setColor(I)V

    .line 1790
    new-instance p8, Landroid/graphics/RectF;

    iget v0, p6, Landroid/graphics/RectF;->left:F

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$BoxSpan;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;

    invoke-static {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$fgetdensity(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;)F

    move-result v1

    mul-float/2addr v1, p4

    add-float/2addr v0, v1

    iget v1, p6, Landroid/graphics/RectF;->top:F

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$BoxSpan;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;

    invoke-static {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$fgetdensity(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;)F

    move-result v2

    mul-float/2addr v2, p4

    add-float/2addr v1, v2

    iget v2, p6, Landroid/graphics/RectF;->right:F

    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$BoxSpan;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;

    invoke-static {v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$fgetdensity(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;)F

    move-result v3

    mul-float/2addr v3, p4

    sub-float/2addr v2, v3

    iget p6, p6, Landroid/graphics/RectF;->bottom:F

    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$BoxSpan;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;

    invoke-static {v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$fgetdensity(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;)F

    move-result v3

    mul-float/2addr v3, p4

    sub-float/2addr p6, v3

    invoke-direct {p8, v0, v1, v2, p6}, Landroid/graphics/RectF;-><init>(FFFF)V

    const p4, 0x3e4ccccd    # 0.2f

    mul-float/2addr p2, p4

    invoke-virtual {p1, p8, p2, p2, p9}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 1793
    :cond_a1
    invoke-virtual {p9, p3}, Landroid/graphics/Paint;->setColor(I)V

    .line 1794
    invoke-virtual {p9, p5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1795
    invoke-virtual {p9, p7}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1796
    return-void
.end method

.method public getSize(Landroid/graphics/Paint;Ljava/lang/CharSequence;IILandroid/graphics/Paint$FontMetricsInt;)I
    .registers 6

    .line 1772
    invoke-virtual {p1}, Landroid/graphics/Paint;->getTextSize()F

    move-result p1

    const p2, 0x3fb33333    # 1.4f

    mul-float/2addr p1, p2

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    return p1
.end method
