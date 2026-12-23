.class final Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Chip;
.super Landroid/widget/TextView;
.source "ShoalEditParts.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Chip"
.end annotation


# instance fields
.field private final bg:Landroid/graphics/drawable/GradientDrawable;

.field chosen:Z


# direct methods
.method constructor <init>(Landroid/content/Context;Ljava/lang/String;)V
    .registers 6

    .line 655
    invoke-direct {p0, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 651
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Chip;->bg:Landroid/graphics/drawable/GradientDrawable;

    .line 656
    invoke-virtual {p0, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Chip;->setText(Ljava/lang/CharSequence;)V

    .line 657
    const/4 p2, 0x2

    const/high16 v0, 0x41400000    # 12.0f

    invoke-virtual {p0, p2, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Chip;->setTextSize(IF)V

    .line 658
    const/4 p2, 0x0

    invoke-virtual {p0, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Chip;->setIncludeFontPadding(Z)V

    .line 659
    const/4 v1, 0x1

    invoke-virtual {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Chip;->setSingleLine(Z)V

    .line 660
    const/16 v2, 0x11

    invoke-virtual {p0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Chip;->setGravity(I)V

    .line 661
    invoke-static {p1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts;->px(Landroid/content/Context;F)I

    move-result p1

    .line 662
    invoke-virtual {p0, p1, p2, p1, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Chip;->setPadding(IIII)V

    .line 663
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Chip;->bg:Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {p1, p2}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 664
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Chip;->bg:Landroid/graphics/drawable/GradientDrawable;

    const p2, 0x461c4000    # 10000.0f

    invoke-virtual {p1, p2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 665
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Chip;->bg:Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Chip;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 666
    invoke-virtual {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Chip;->setClickable(Z)V

    .line 667
    invoke-virtual {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Chip;->setFocusable(Z)V

    .line 668
    return-void
.end method


# virtual methods
.method apply(ZLcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;)V
    .registers 5

    .line 697
    iput-boolean p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Chip;->chosen:Z

    .line 698
    invoke-virtual {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Chip;->setSelected(Z)V

    .line 699
    if-eqz p1, :cond_23

    .line 700
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Chip;->bg:Landroid/graphics/drawable/GradientDrawable;

    iget v0, p2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;->accent:I

    invoke-virtual {p1, v0}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 701
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Chip;->bg:Landroid/graphics/drawable/GradientDrawable;

    const/4 v0, 0x0

    invoke-virtual {p1, v0, v0}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 702
    iget p1, p2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;->onAccent:I

    invoke-virtual {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Chip;->setTextColor(I)V

    .line 703
    const/16 p1, 0x258

    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts;->text(I)Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Chip;->setTypeface(Landroid/graphics/Typeface;)V

    goto :goto_4e

    .line 705
    :cond_23
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Chip;->bg:Landroid/graphics/drawable/GradientDrawable;

    iget v0, p2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;->track:I

    invoke-virtual {p1, v0}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 706
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Chip;->bg:Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Chip;->getContext()Landroid/content/Context;

    move-result-object v0

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts;->px(Landroid/content/Context;F)I

    move-result v0

    const/4 v1, 0x1

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    iget v1, p2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;->hairline:I

    invoke-virtual {p1, v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 707
    iget p1, p2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;->label:I

    invoke-virtual {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Chip;->setTextColor(I)V

    .line 708
    const/16 p1, 0x1f4

    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts;->text(I)Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Chip;->setTypeface(Landroid/graphics/Typeface;)V

    .line 710
    :goto_4e
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 5

    .line 676
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Chip;->getLayout()Landroid/text/Layout;

    move-result-object v0

    .line 677
    if-nez v0, :cond_8

    const/4 v0, 0x0

    goto :goto_1b

    :cond_8
    invoke-virtual {v0}, Landroid/text/Layout;->getHeight()I

    move-result v0

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Chip;->getHeight()I

    move-result v1

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Chip;->getCompoundPaddingTop()I

    move-result v2

    sub-int/2addr v1, v2

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Chip;->getCompoundPaddingBottom()I

    move-result v2

    sub-int/2addr v1, v2

    sub-int/2addr v0, v1

    .line 678
    :goto_1b
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    move-result v1

    .line 679
    if-lez v0, :cond_29

    div-int/lit8 v0, v0, 0x2

    neg-int v0, v0

    int-to-float v0, v0

    const/4 v2, 0x0

    invoke-virtual {p1, v2, v0}, Landroid/graphics/Canvas;->translate(FF)V

    .line 680
    :cond_29
    invoke-super {p0, p1}, Landroid/widget/TextView;->onDraw(Landroid/graphics/Canvas;)V

    .line 681
    invoke-virtual {p1, v1}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 682
    return-void
.end method

.method public onInitializeAccessibilityNodeInfo(Landroid/view/accessibility/AccessibilityNodeInfo;)V
    .registers 4

    .line 687
    invoke-super {p0, p1}, Landroid/widget/TextView;->onInitializeAccessibilityNodeInfo(Landroid/view/accessibility/AccessibilityNodeInfo;)V

    .line 689
    :try_start_3
    const-string v0, "android.widget.Button"

    invoke-virtual {p1, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->setClassName(Ljava/lang/CharSequence;)V

    .line 690
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Chip;->chosen:Z

    invoke-virtual {p1, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->setSelected(Z)V

    .line 691
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->getExtras()Landroid/os/Bundle;

    move-result-object p1

    const-string v0, "AccessibilityNodeInfo.roleDescription"

    const-string v1, "Tab"

    invoke-static {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putCharSequence(Ljava/lang/String;Ljava/lang/CharSequence;)V
    :try_end_1c
    .catchall {:try_start_3 .. :try_end_1c} :catchall_1d

    .line 693
    goto :goto_1e

    .line 692
    :catchall_1d
    move-exception p1

    .line 694
    :goto_1e
    return-void
.end method
