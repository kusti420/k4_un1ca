.class final Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;
.super Landroid/view/ViewGroup;
.source "ShoalHeader.java"

# interfaces
.implements Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Restylable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Footer"
.end annotation


# static fields
.field private static final BOTTOM:F = 4.0f

.field private static final BUTTON:F = 44.0f

.field private static final BUTTON_PAD:F = 4.0f

.field private static final DOTS_ROW:F = 36.0f

.field private static final TOP:F = 8.0f


# instance fields
.field private final density:F

.field private final dots:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;

.field private final edit:Landroid/view/View;

.field private final indicator:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost$Indicator;

.field private ownRow:Z

.field private final power:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RoundButton;

.field private final settings:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RoundButton;

.field private final side:I


# direct methods
.method constructor <init>(Landroid/content/Context;ILandroid/view/View;Landroid/view/View;Landroid/view/View;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RoundButton;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RoundButton;)V
    .registers 9

    .line 560
    invoke-direct {p0, p1}, Landroid/view/ViewGroup;-><init>(Landroid/content/Context;)V

    .line 561
    iput p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->side:I

    .line 562
    iput-object p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->edit:Landroid/view/View;

    .line 563
    move-object p2, p4

    check-cast p2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;

    iput-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->dots:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;

    .line 564
    move-object p2, p5

    check-cast p2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost$Indicator;

    iput-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->indicator:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost$Indicator;

    .line 565
    iput-object p6, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->settings:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RoundButton;

    .line 566
    iput-object p7, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->power:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RoundButton;

    .line 567
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->density:F

    iput p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->density:F

    .line 568
    const/4 p1, 0x5

    new-array p2, p1, [Landroid/view/View;

    const/4 v0, 0x0

    aput-object p3, p2, v0

    const/4 p3, 0x1

    aput-object p4, p2, p3

    const/4 p3, 0x2

    aput-object p5, p2, p3

    const/4 p3, 0x3

    aput-object p6, p2, p3

    const/4 p3, 0x4

    aput-object p7, p2, p3

    :goto_33
    if-ge v0, p1, :cond_3f

    aget-object p3, p2, v0

    if-eqz p3, :cond_3c

    invoke-virtual {p0, p3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->addView(Landroid/view/View;)V

    :cond_3c
    add-int/lit8 v0, v0, 0x1

    goto :goto_33

    .line 569
    :cond_3f
    return-void
.end method

.method private middle()Landroid/view/View;
    .registers 3

    .line 583
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->indicator:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost$Indicator;

    const/16 v1, 0x8

    if-eqz v0, :cond_11

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->indicator:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost$Indicator;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost$Indicator;->getVisibility()I

    move-result v0

    if-eq v0, v1, :cond_11

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->indicator:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost$Indicator;

    goto :goto_1d

    .line 584
    :cond_11
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->dots:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;->getVisibility()I

    move-result v0

    if-eq v0, v1, :cond_1c

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->dots:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;

    goto :goto_1d

    :cond_1c
    const/4 v0, 0x0

    .line 583
    :goto_1d
    return-object v0
.end method

.method private px(F)I
    .registers 3

    .line 572
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->density:F

    mul-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    return p1
.end method


# virtual methods
.method protected onLayout(ZIIII)V
    .registers 12

    .line 607
    sub-int/2addr p4, p2

    const/high16 p1, 0x42300000    # 44.0f

    invoke-direct {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->px(F)I

    move-result p1

    iget-boolean p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->ownRow:Z

    const/4 p3, 0x0

    if-eqz p2, :cond_13

    const/high16 p2, 0x42100000    # 36.0f

    invoke-direct {p0, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->px(F)I

    move-result p2

    goto :goto_14

    :cond_13
    move p2, p3

    :goto_14
    const/high16 p5, 0x41000000    # 8.0f

    invoke-direct {p0, p5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->px(F)I

    move-result v0

    add-int/2addr p2, v0

    .line 608
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->getLayoutDirection()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_23

    goto :goto_24

    :cond_23
    move v1, p3

    .line 610
    :goto_24
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->side:I

    if-eqz v1, :cond_29

    goto :goto_2c

    :cond_29
    sub-int v0, p4, v0

    sub-int/2addr v0, p1

    .line 611
    :goto_2c
    const/high16 v2, 0x40800000    # 4.0f

    if-eqz v1, :cond_3a

    add-int v3, v0, p1

    invoke-direct {p0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->px(F)I

    move-result v2

    mul-int/lit8 v2, v2, 0x2

    add-int/2addr v3, v2

    goto :goto_44

    :cond_3a
    invoke-direct {p0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->px(F)I

    move-result v2

    mul-int/lit8 v2, v2, 0x2

    sub-int v2, v0, v2

    sub-int v3, v2, p1

    .line 612
    :goto_44
    if-eqz v1, :cond_4c

    iget v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->side:I

    sub-int v1, p4, v1

    sub-int/2addr v1, p1

    goto :goto_4e

    :cond_4c
    iget v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->side:I

    .line 613
    :goto_4e
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->power:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RoundButton;

    if-eqz v2, :cond_5b

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->power:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RoundButton;

    add-int v4, v0, p1

    add-int v5, p2, p1

    invoke-virtual {v2, v0, p2, v4, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RoundButton;->layout(IIII)V

    .line 614
    :cond_5b
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->settings:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RoundButton;

    if-eqz v0, :cond_68

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->settings:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RoundButton;

    add-int v2, v3, p1

    add-int v4, p2, p1

    invoke-virtual {v0, v3, p2, v2, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RoundButton;->layout(IIII)V

    .line 615
    :cond_68
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->edit:Landroid/view/View;

    add-int v2, v1, p1

    add-int v3, p2, p1

    invoke-virtual {v0, v1, p2, v2, v3}, Landroid/view/View;->layout(IIII)V

    .line 616
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->middle()Landroid/view/View;

    move-result-object p2

    .line 617
    if-eqz p2, :cond_9e

    .line 618
    invoke-virtual {p2}, Landroid/view/View;->getMeasuredWidth()I

    move-result v0

    sub-int/2addr p4, v0

    div-int/lit8 p4, p4, 0x2

    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->ownRow:Z

    if-eqz v0, :cond_83

    goto :goto_91

    :cond_83
    invoke-direct {p0, p5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->px(F)I

    move-result p3

    div-int/lit8 p1, p1, 0x2

    add-int/2addr p3, p1

    invoke-virtual {p2}, Landroid/view/View;->getMeasuredHeight()I

    move-result p1

    div-int/lit8 p1, p1, 0x2

    sub-int/2addr p3, p1

    .line 619
    :goto_91
    invoke-virtual {p2}, Landroid/view/View;->getMeasuredWidth()I

    move-result p1

    add-int/2addr p1, p4

    invoke-virtual {p2}, Landroid/view/View;->getMeasuredHeight()I

    move-result p5

    add-int/2addr p5, p3

    invoke-virtual {p2, p4, p3, p1, p5}, Landroid/view/View;->layout(IIII)V

    .line 621
    :cond_9e
    return-void
.end method

.method protected onMeasure(II)V
    .registers 12

    .line 589
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p1

    const/high16 p2, 0x42300000    # 44.0f

    invoke-direct {p0, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->px(F)I

    move-result v0

    const/high16 v1, 0x40000000    # 2.0f

    invoke-static {v0, v1}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v0

    .line 590
    const/4 v2, 0x3

    new-array v3, v2, [Landroid/view/View;

    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->edit:Landroid/view/View;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->settings:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RoundButton;

    const/4 v6, 0x1

    aput-object v4, v3, v6

    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->power:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RoundButton;

    const/4 v7, 0x2

    aput-object v4, v3, v7

    move v4, v5

    :goto_23
    if-ge v4, v2, :cond_2f

    aget-object v8, v3, v4

    if-eqz v8, :cond_2c

    invoke-virtual {v8, v0, v0}, Landroid/view/View;->measure(II)V

    :cond_2c
    add-int/lit8 v4, v4, 0x1

    goto :goto_23

    .line 591
    :cond_2f
    const/high16 v0, 0x41000000    # 8.0f

    invoke-direct {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->px(F)I

    move-result v0

    invoke-direct {p0, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->px(F)I

    move-result v2

    add-int/2addr v0, v2

    const/high16 v2, 0x40800000    # 4.0f

    invoke-direct {p0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->px(F)I

    move-result v3

    add-int/2addr v0, v3

    .line 592
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->middle()Landroid/view/View;

    move-result-object v3

    .line 593
    iput-boolean v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->ownRow:Z

    .line 594
    if-eqz v3, :cond_9b

    .line 595
    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->dots:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;

    if-ne v3, v4, :cond_54

    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->dots:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;

    invoke-virtual {v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;->naturalWidth()I

    move-result v4

    goto :goto_5a

    :cond_54
    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->indicator:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost$Indicator;

    invoke-virtual {v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost$Indicator;->naturalWidth()I

    move-result v4

    .line 596
    :goto_5a
    iget v8, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->side:I

    invoke-direct {p0, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->px(F)I

    move-result p2

    invoke-direct {p0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->px(F)I

    move-result v2

    invoke-static {p1, v8, p2, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalLayout;->footerMiddle(IIII)I

    move-result p2

    .line 597
    if-le v4, p2, :cond_6b

    goto :goto_6c

    :cond_6b
    move v6, v5

    :goto_6c
    iput-boolean v6, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->ownRow:Z

    .line 598
    iget-boolean v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->ownRow:Z

    if-eqz v2, :cond_7b

    iget p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->side:I

    mul-int/2addr p2, v7

    sub-int p2, p1, p2

    invoke-static {v5, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    :cond_7b
    invoke-static {p2, v1}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p2

    .line 599
    iget-boolean v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->ownRow:Z

    const/high16 v4, 0x42100000    # 36.0f

    if-eqz v2, :cond_8a

    invoke-direct {p0, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->px(F)I

    move-result v2

    goto :goto_8b

    :cond_8a
    move v2, v0

    :goto_8b
    invoke-static {v2, v1}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v1

    .line 598
    invoke-virtual {v3, p2, v1}, Landroid/view/View;->measure(II)V

    .line 600
    iget-boolean p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->ownRow:Z

    if-eqz p2, :cond_9b

    invoke-direct {p0, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->px(F)I

    move-result p2

    add-int/2addr v0, p2

    .line 602
    :cond_9b
    invoke-virtual {p0, p1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->setMeasuredDimension(II)V

    .line 603
    return-void
.end method

.method public restyle()V
    .registers 2

    .line 577
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->settings:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RoundButton;

    if-eqz v0, :cond_9

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->settings:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RoundButton;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RoundButton;->restyle()V

    .line 578
    :cond_9
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->power:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RoundButton;

    if-eqz v0, :cond_12

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->power:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RoundButton;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RoundButton;->restyle()V

    .line 579
    :cond_12
    return-void
.end method
