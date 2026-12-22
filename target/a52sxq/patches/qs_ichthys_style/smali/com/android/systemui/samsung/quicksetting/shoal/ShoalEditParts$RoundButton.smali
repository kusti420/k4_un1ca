.class final Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$RoundButton;
.super Landroid/view/View;
.source "ShoalEditParts.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "RoundButton"
.end annotation


# instance fields
.field private final glyph:I

.field private glyphColor:I

.field private final ground:Landroid/graphics/Paint;

.field private final ring:Landroid/graphics/Paint;


# direct methods
.method constructor <init>(Landroid/content/Context;ILjava/lang/String;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;)V
    .registers 7

    .line 342
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 338
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$RoundButton;->ring:Landroid/graphics/Paint;

    .line 354
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$RoundButton;->ground:Landroid/graphics/Paint;

    .line 343
    iput p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$RoundButton;->glyph:I

    .line 344
    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$RoundButton;->ring:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 345
    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$RoundButton;->ring:Landroid/graphics/Paint;

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {p1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts;->px(Landroid/content/Context;F)I

    move-result p1

    invoke-static {v1, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    int-to-float p1, p1

    invoke-virtual {p2, p1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 346
    invoke-virtual {p0, p3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$RoundButton;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 347
    invoke-virtual {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$RoundButton;->setClickable(Z)V

    .line 348
    invoke-virtual {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$RoundButton;->setFocusable(Z)V

    .line 349
    invoke-virtual {p0, p4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$RoundButton;->restyle(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;)V

    .line 350
    return-void
.end method


# virtual methods
.method public getAccessibilityClassName()Ljava/lang/CharSequence;
    .registers 2

    .line 383
    const-class v0, Landroid/widget/Button;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 14

    .line 372
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$RoundButton;->getWidth()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$RoundButton;->getHeight()I

    move-result v1

    int-to-float v1, v1

    .line 373
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$RoundButton;->ring:Landroid/graphics/Paint;

    invoke-virtual {v2}, Landroid/graphics/Paint;->getStrokeWidth()F

    move-result v2

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v2, v3

    .line 374
    div-float v4, v0, v3

    div-float v5, v1, v3

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v6

    div-float/2addr v6, v3

    sub-float/2addr v6, v2

    iget-object v7, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$RoundButton;->ground:Landroid/graphics/Paint;

    invoke-virtual {p1, v4, v5, v6, v7}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 375
    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v6

    div-float/2addr v6, v3

    sub-float/2addr v6, v2

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$RoundButton;->ring:Landroid/graphics/Paint;

    invoke-virtual {p1, v4, v5, v6, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 377
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$RoundButton;->getContext()Landroid/content/Context;

    move-result-object v2

    iget v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$RoundButton;->glyph:I

    const/4 v5, 0x4

    if-ne v4, v5, :cond_39

    const/high16 v4, 0x41900000    # 18.0f

    goto :goto_3b

    :cond_39
    const/high16 v4, 0x41800000    # 16.0f

    :goto_3b
    invoke-static {v2, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts;->dp(Landroid/content/Context;F)F

    move-result v10

    .line 378
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$RoundButton;->getContext()Landroid/content/Context;

    move-result-object v6

    iget v7, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$RoundButton;->glyph:I

    sub-float/2addr v0, v10

    div-float v8, v0, v3

    sub-float/2addr v1, v10

    div-float v9, v1, v3

    iget v11, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$RoundButton;->glyphColor:I

    move-object v5, p1

    invoke-static/range {v5 .. v11}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts;->glyph(Landroid/graphics/Canvas;Landroid/content/Context;IFFFI)V

    .line 379
    return-void
.end method

.method restyle(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;)V
    .registers 4

    .line 357
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$RoundButton;->ring:Landroid/graphics/Paint;

    iget v1, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;->hairline:I

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 358
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$RoundButton;->ground:Landroid/graphics/Paint;

    iget v1, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;->track:I

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 359
    iget p1, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;->label:I

    iput p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$RoundButton;->glyphColor:I

    .line 360
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$RoundButton;->invalidate()V

    .line 361
    return-void
.end method

.method public setEnabled(Z)V
    .registers 2

    .line 366
    invoke-super {p0, p1}, Landroid/view/View;->setEnabled(Z)V

    .line 367
    if-eqz p1, :cond_8

    const/high16 p1, 0x3f800000    # 1.0f

    goto :goto_b

    :cond_8
    const p1, 0x3ec28f5c    # 0.38f

    :goto_b
    invoke-virtual {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$RoundButton;->setAlpha(F)V

    .line 368
    return-void
.end method
