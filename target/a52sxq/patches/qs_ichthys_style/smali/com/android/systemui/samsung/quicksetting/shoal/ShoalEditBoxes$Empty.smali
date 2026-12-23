.class final Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$Empty;
.super Landroid/view/View;
.source "ShoalEditBoxes.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Empty"
.end annotation


# instance fields
.field private dash:Landroid/graphics/Paint;

.field private final r:Landroid/graphics/RectF;

.field private final text:Ljava/lang/String;

.field private final tp:Landroid/text/TextPaint;


# direct methods
.method constructor <init>(Landroid/content/Context;Ljava/lang/String;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;)V
    .registers 6

    .line 362
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 358
    new-instance v0, Landroid/text/TextPaint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/text/TextPaint;-><init>(I)V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$Empty;->tp:Landroid/text/TextPaint;

    .line 359
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$Empty;->r:Landroid/graphics/RectF;

    .line 363
    iput-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$Empty;->text:Ljava/lang/String;

    .line 364
    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$Empty;->tp:Landroid/text/TextPaint;

    const/16 v0, 0x190

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts;->mono(I)Landroid/graphics/Typeface;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 365
    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$Empty;->tp:Landroid/text/TextPaint;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    const/4 v0, 0x2

    const/high16 v1, 0x41300000    # 11.0f

    invoke-static {v0, v1, p1}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p1

    invoke-virtual {p2, p1}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 366
    invoke-virtual {p0, p3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$Empty;->restyle(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;)V

    .line 367
    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 14

    .line 378
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$Empty;->dash:Landroid/graphics/Paint;

    invoke-virtual {v0}, Landroid/graphics/Paint;->getStrokeWidth()F

    move-result v0

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v0, v1

    .line 379
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$Empty;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->density:F

    const/high16 v3, 0x41b00000    # 22.0f

    mul-float/2addr v2, v3

    sub-float/2addr v2, v0

    .line 380
    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$Empty;->r:Landroid/graphics/RectF;

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$Empty;->getWidth()I

    move-result v4

    int-to-float v4, v4

    sub-float/2addr v4, v0

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$Empty;->getHeight()I

    move-result v5

    int-to-float v5, v5

    sub-float/2addr v5, v0

    invoke-virtual {v3, v0, v0, v4, v5}, Landroid/graphics/RectF;->set(FFFF)V

    .line 381
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$Empty;->r:Landroid/graphics/RectF;

    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$Empty;->dash:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v2, v2, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 382
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$Empty;->text:Ljava/lang/String;

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$Empty;->tp:Landroid/text/TextPaint;

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$Empty;->getWidth()I

    move-result v3

    int-to-float v3, v3

    sget-object v4, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-static {v0, v2, v3, v4}, Landroid/text/TextUtils;->ellipsize(Ljava/lang/CharSequence;Landroid/text/TextPaint;FLandroid/text/TextUtils$TruncateAt;)Ljava/lang/CharSequence;

    move-result-object v6

    .line 383
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$Empty;->getWidth()I

    move-result v0

    int-to-float v0, v0

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$Empty;->tp:Landroid/text/TextPaint;

    const/4 v3, 0x0

    invoke-interface {v6}, Ljava/lang/CharSequence;->length()I

    move-result v4

    invoke-virtual {v2, v6, v3, v4}, Landroid/text/TextPaint;->measureText(Ljava/lang/CharSequence;II)F

    move-result v2

    sub-float/2addr v0, v2

    div-float v9, v0, v1

    .line 384
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$Empty;->tp:Landroid/text/TextPaint;

    invoke-virtual {v0}, Landroid/text/TextPaint;->getFontMetrics()Landroid/graphics/Paint$FontMetrics;

    move-result-object v0

    .line 385
    invoke-interface {v6}, Ljava/lang/CharSequence;->length()I

    move-result v8

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$Empty;->getHeight()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v2, v1

    iget v3, v0, Landroid/graphics/Paint$FontMetrics;->ascent:F

    iget v0, v0, Landroid/graphics/Paint$FontMetrics;->descent:F

    add-float/2addr v3, v0

    div-float/2addr v3, v1

    sub-float v10, v2, v3

    iget-object v11, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$Empty;->tp:Landroid/text/TextPaint;

    const/4 v7, 0x0

    move-object v5, p1

    invoke-virtual/range {v5 .. v11}, Landroid/graphics/Canvas;->drawText(Ljava/lang/CharSequence;IIFFLandroid/graphics/Paint;)V

    .line 386
    return-void
.end method

.method restyle(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;)V
    .registers 4

    .line 370
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$Empty;->getContext()Landroid/content/Context;

    move-result-object v0

    iget v1, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;->muted:I

    invoke-static {v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts;->dashed(Landroid/content/Context;I)Landroid/graphics/Paint;

    move-result-object v0

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$Empty;->dash:Landroid/graphics/Paint;

    .line 371
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$Empty;->dash:Landroid/graphics/Paint;

    const/high16 v1, 0x43190000    # 153.0f

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 372
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$Empty;->tp:Landroid/text/TextPaint;

    iget p1, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;->muted:I

    invoke-virtual {v0, p1}, Landroid/text/TextPaint;->setColor(I)V

    .line 373
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$Empty;->invalidate()V

    .line 374
    return-void
.end method
