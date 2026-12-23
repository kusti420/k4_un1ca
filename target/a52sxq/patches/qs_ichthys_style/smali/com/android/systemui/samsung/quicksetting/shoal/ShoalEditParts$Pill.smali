.class final Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pill;
.super Landroid/widget/TextView;
.source "ShoalEditParts.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Pill"
.end annotation


# instance fields
.field private final bg:Landroid/graphics/drawable/GradientDrawable;

.field final style:I


# direct methods
.method constructor <init>(Landroid/content/Context;Ljava/lang/String;ILcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;)V
    .registers 12

    .line 483
    const/high16 v5, 0x41000000    # 8.0f

    const/16 v6, 0x258

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    move-object v4, p4

    invoke-direct/range {v0 .. v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pill;-><init>(Landroid/content/Context;Ljava/lang/String;ILcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;FI)V

    .line 484
    return-void
.end method

.method constructor <init>(Landroid/content/Context;Ljava/lang/String;ILcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;FI)V
    .registers 8

    .line 463
    invoke-direct {p0, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 460
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pill;->bg:Landroid/graphics/drawable/GradientDrawable;

    .line 464
    iput p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pill;->style:I

    .line 465
    invoke-virtual {p0, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pill;->setText(Ljava/lang/CharSequence;)V

    .line 466
    invoke-static {p6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts;->text(I)Landroid/graphics/Typeface;

    move-result-object p2

    invoke-virtual {p0, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pill;->setTypeface(Landroid/graphics/Typeface;)V

    .line 467
    const/4 p2, 0x2

    const/high16 p3, 0x41500000    # 13.0f

    invoke-virtual {p0, p2, p3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pill;->setTextSize(IF)V

    .line 468
    const/4 p2, 0x0

    invoke-virtual {p0, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pill;->setIncludeFontPadding(Z)V

    .line 469
    const/4 p3, 0x1

    invoke-virtual {p0, p3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pill;->setSingleLine(Z)V

    .line 470
    sget-object p6, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {p0, p6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pill;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 471
    const/16 p6, 0x11

    invoke-virtual {p0, p6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pill;->setGravity(I)V

    .line 472
    invoke-static {p1, p5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts;->px(Landroid/content/Context;F)I

    move-result p1

    .line 473
    invoke-virtual {p0, p1, p2, p1, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pill;->setPadding(IIII)V

    .line 474
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pill;->bg:Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {p1, p2}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 475
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pill;->bg:Landroid/graphics/drawable/GradientDrawable;

    const p2, 0x461c4000    # 10000.0f

    invoke-virtual {p1, p2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 476
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pill;->bg:Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pill;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 477
    invoke-virtual {p0, p3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pill;->setClickable(Z)V

    .line 478
    invoke-virtual {p0, p3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pill;->setFocusable(Z)V

    .line 479
    invoke-virtual {p0, p4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pill;->restyle(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;)V

    .line 480
    return-void
.end method


# virtual methods
.method public getAccessibilityClassName()Ljava/lang/CharSequence;
    .registers 2

    .line 514
    const-class v0, Landroid/widget/Button;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method restyle(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;)V
    .registers 6

    .line 487
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pill;->style:I

    const/4 v1, 0x0

    if-nez v0, :cond_17

    .line 488
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pill;->bg:Landroid/graphics/drawable/GradientDrawable;

    iget v2, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;->accent:I

    invoke-virtual {v0, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 489
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pill;->bg:Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {v0, v1, v1}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 490
    iget p1, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;->onAccent:I

    invoke-virtual {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pill;->setTextColor(I)V

    goto :goto_4f

    .line 491
    :cond_17
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pill;->style:I

    const/4 v2, 0x1

    if-ne v0, v2, :cond_2e

    .line 492
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pill;->bg:Landroid/graphics/drawable/GradientDrawable;

    iget v2, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;->tileOff:I

    invoke-virtual {v0, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 493
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pill;->bg:Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {v0, v1, v1}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 494
    iget p1, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;->onTileOff:I

    invoke-virtual {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pill;->setTextColor(I)V

    goto :goto_4f

    .line 499
    :cond_2e
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pill;->bg:Landroid/graphics/drawable/GradientDrawable;

    iget v1, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;->track:I

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 500
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pill;->bg:Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pill;->getContext()Landroid/content/Context;

    move-result-object v1

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-static {v1, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts;->px(Landroid/content/Context;F)I

    move-result v1

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    iget v2, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;->hairline:I

    invoke-virtual {v0, v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 501
    iget p1, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;->label:I

    invoke-virtual {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pill;->setTextColor(I)V

    .line 504
    :goto_4f
    return-void
.end method

.method public setEnabled(Z)V
    .registers 2

    .line 508
    invoke-super {p0, p1}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 509
    if-eqz p1, :cond_8

    const/high16 p1, 0x3f800000    # 1.0f

    goto :goto_b

    :cond_8
    const p1, 0x3ec28f5c    # 0.38f

    :goto_b
    invoke-virtual {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pill;->setAlpha(F)V

    .line 510
    return-void
.end method
