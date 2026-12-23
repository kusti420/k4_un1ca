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
.field beside:Z

.field private final density:F

.field private final dots:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;

.field private final edit:Landroid/view/View;

.field private final indicator:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost$Indicator;

.field private offCentre:Z

.field private ownRow:Z

.field private final power:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RoundButton;

.field private final settings:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RoundButton;

.field private final side:I

.field withDock:Z


# direct methods
.method constructor <init>(Landroid/content/Context;ILandroid/view/View;Landroid/view/View;Landroid/view/View;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RoundButton;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RoundButton;)V
    .registers 9

    .line 638
    invoke-direct {p0, p1}, Landroid/view/ViewGroup;-><init>(Landroid/content/Context;)V

    .line 639
    iput p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->side:I

    .line 640
    iput-object p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->edit:Landroid/view/View;

    .line 641
    move-object p2, p4

    check-cast p2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;

    iput-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->dots:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;

    .line 642
    move-object p2, p5

    check-cast p2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost$Indicator;

    iput-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->indicator:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost$Indicator;

    .line 643
    iput-object p6, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->settings:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RoundButton;

    .line 644
    iput-object p7, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->power:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RoundButton;

    .line 645
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->density:F

    iput p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->density:F

    .line 646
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

    .line 647
    :cond_3f
    return-void
.end method

.method private editSpace()I
    .registers 4

    .line 673
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->side:I

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->edit:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getVisibility()I

    move-result v1

    const/16 v2, 0x8

    if-ne v1, v2, :cond_e

    const/4 v1, 0x0

    goto :goto_1d

    :cond_e
    const/high16 v1, 0x42300000    # 44.0f

    invoke-direct {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->px(F)I

    move-result v1

    const/high16 v2, 0x40800000    # 4.0f

    invoke-direct {p0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->px(F)I

    move-result v2

    mul-int/lit8 v2, v2, 0x2

    add-int/2addr v1, v2

    :goto_1d
    add-int/2addr v0, v1

    return v0
.end method

.method private middle()Landroid/view/View;
    .registers 3

    .line 661
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->indicator:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost$Indicator;

    const/16 v1, 0x8

    if-eqz v0, :cond_11

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->indicator:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost$Indicator;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost$Indicator;->getVisibility()I

    move-result v0

    if-eq v0, v1, :cond_11

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->indicator:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost$Indicator;

    goto :goto_1d

    .line 662
    :cond_11
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->dots:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;->getVisibility()I

    move-result v0

    if-eq v0, v1, :cond_1c

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->dots:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;

    goto :goto_1d

    :cond_1c
    const/4 v0, 0x0

    .line 661
    :goto_1d
    return-object v0
.end method

.method private middleWidth(Landroid/view/View;)I
    .registers 4

    .line 678
    const/high16 v0, 0x42400000    # 48.0f

    invoke-direct {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->px(F)I

    move-result v0

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->dots:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;

    if-ne p1, v1, :cond_11

    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->dots:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;

    invoke-virtual {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;->naturalWidth()I

    move-result p1

    goto :goto_17

    :cond_11
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->indicator:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost$Indicator;

    invoke-virtual {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost$Indicator;->naturalWidth()I

    move-result p1

    :goto_17
    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    return p1
.end method

.method private px(F)I
    .registers 3

    .line 650
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->density:F

    mul-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    return p1
.end method


# virtual methods
.method centreY()I
    .registers 3

    .line 698
    const/high16 v0, 0x41000000    # 8.0f

    invoke-direct {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->px(F)I

    move-result v0

    const/high16 v1, 0x42300000    # 44.0f

    invoke-direct {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->px(F)I

    move-result v1

    div-int/lit8 v1, v1, 0x2

    add-int/2addr v0, v1

    return v0
.end method

.method dockPlace(I)[I
    .registers 11

    .line 686
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->middle()Landroid/view/View;

    move-result-object v0

    .line 687
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->editSpace()I

    move-result v1

    iget v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->side:I

    sub-int v2, p1, v2

    const/high16 v3, 0x42300000    # 44.0f

    invoke-direct {p0, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->px(F)I

    move-result v4

    mul-int/lit8 v4, v4, 0x2

    sub-int/2addr v2, v4

    const/high16 v4, 0x40800000    # 4.0f

    invoke-direct {p0, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->px(F)I

    move-result v5

    mul-int/lit8 v5, v5, 0x4

    sub-int/2addr v2, v5

    .line 688
    const/4 v5, 0x0

    if-eqz v0, :cond_53

    .line 689
    iget-object v6, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->dots:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;

    if-ne v0, v6, :cond_2c

    iget-object v6, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->dots:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;

    invoke-virtual {v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;->naturalWidth()I

    move-result v6

    goto :goto_32

    :cond_2c
    iget-object v6, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->indicator:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost$Indicator;

    invoke-virtual {v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost$Indicator;->naturalWidth()I

    move-result v6

    .line 690
    :goto_32
    iget v7, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->side:I

    invoke-direct {p0, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->px(F)I

    move-result v3

    invoke-direct {p0, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->px(F)I

    move-result v8

    invoke-static {p1, v7, v3, v8}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalLayout;->footerMiddle(IIII)I

    move-result p1

    if-le v6, p1, :cond_47

    filled-new-array {v1, v5}, [I

    move-result-object p1

    return-object p1

    .line 691
    :cond_47
    invoke-direct {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->middleWidth(Landroid/view/View;)I

    move-result p1

    invoke-direct {p0, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->px(F)I

    move-result v0

    mul-int/lit8 v0, v0, 0x2

    add-int/2addr p1, v0

    add-int/2addr v1, p1

    .line 693
    :cond_53
    sub-int/2addr v2, v1

    invoke-static {v5, v2}, Ljava/lang/Math;->max(II)I

    move-result p1

    filled-new-array {v1, p1}, [I

    move-result-object p1

    return-object p1
.end method

.method protected onLayout(ZIIII)V
    .registers 14

    .line 729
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

    .line 730
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->getLayoutDirection()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_23

    goto :goto_24

    :cond_23
    move v1, p3

    .line 732
    :goto_24
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->side:I

    if-eqz v1, :cond_29

    goto :goto_2c

    :cond_29
    sub-int v0, p4, v0

    sub-int/2addr v0, p1

    .line 733
    :goto_2c
    const/high16 v2, 0x40800000    # 4.0f

    if-eqz v1, :cond_3a

    add-int v3, v0, p1

    invoke-direct {p0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->px(F)I

    move-result v4

    mul-int/lit8 v4, v4, 0x2

    add-int/2addr v3, v4

    goto :goto_43

    :cond_3a
    invoke-direct {p0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->px(F)I

    move-result v3

    mul-int/lit8 v3, v3, 0x2

    sub-int v3, v0, v3

    sub-int/2addr v3, p1

    .line 734
    :goto_43
    iget v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->side:I

    if-eqz v1, :cond_4a

    sub-int v4, p4, v4

    sub-int/2addr v4, p1

    .line 735
    :cond_4a
    iget-object v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->power:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RoundButton;

    if-eqz v5, :cond_57

    iget-object v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->power:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RoundButton;

    add-int v6, v0, p1

    add-int v7, p2, p1

    invoke-virtual {v5, v0, p2, v6, v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RoundButton;->layout(IIII)V

    .line 736
    :cond_57
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->settings:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RoundButton;

    if-eqz v0, :cond_64

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->settings:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RoundButton;

    add-int v5, v3, p1

    add-int v6, p2, p1

    invoke-virtual {v0, v3, p2, v5, v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RoundButton;->layout(IIII)V

    .line 737
    :cond_64
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->edit:Landroid/view/View;

    add-int v3, v4, p1

    add-int v5, p2, p1

    invoke-virtual {v0, v4, p2, v3, v5}, Landroid/view/View;->layout(IIII)V

    .line 738
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->middle()Landroid/view/View;

    move-result-object p2

    .line 739
    if-eqz p2, :cond_d9

    .line 740
    invoke-virtual {p2}, Landroid/view/View;->getMeasuredWidth()I

    move-result v0

    sub-int v0, p4, v0

    div-int/lit8 v0, v0, 0x2

    iget-boolean v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->ownRow:Z

    if-eqz v3, :cond_80

    goto :goto_8e

    :cond_80
    invoke-direct {p0, p5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->px(F)I

    move-result p3

    div-int/lit8 p5, p1, 0x2

    add-int/2addr p3, p5

    invoke-virtual {p2}, Landroid/view/View;->getMeasuredHeight()I

    move-result p5

    div-int/lit8 p5, p5, 0x2

    sub-int/2addr p3, p5

    .line 741
    :goto_8e
    iget-boolean p5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->withDock:Z

    if-eqz p5, :cond_a2

    .line 742
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->editSpace()I

    move-result p1

    if-eqz v1, :cond_a0

    sub-int/2addr p4, p1

    invoke-virtual {p2}, Landroid/view/View;->getMeasuredWidth()I

    move-result p1

    sub-int/2addr p4, p1

    move v0, p4

    goto :goto_cc

    :cond_a0
    move v0, p1

    goto :goto_cc

    .line 743
    :cond_a2
    iget-boolean p5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->offCentre:Z

    if-eqz p5, :cond_cc

    .line 744
    iget p5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->side:I

    add-int/2addr p5, p1

    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->side:I

    mul-int/lit8 v0, v0, 0x2

    sub-int v0, p4, v0

    mul-int/lit8 p1, p1, 0x3

    sub-int/2addr v0, p1

    invoke-direct {p0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->px(F)I

    move-result p1

    mul-int/lit8 p1, p1, 0x2

    sub-int/2addr v0, p1

    invoke-virtual {p2}, Landroid/view/View;->getMeasuredWidth()I

    move-result p1

    sub-int/2addr v0, p1

    div-int/lit8 v0, v0, 0x2

    add-int/2addr p5, v0

    .line 745
    if-eqz v1, :cond_cb

    sub-int/2addr p4, p5

    invoke-virtual {p2}, Landroid/view/View;->getMeasuredWidth()I

    move-result p1

    sub-int/2addr p4, p1

    move v0, p4

    goto :goto_cc

    :cond_cb
    move v0, p5

    .line 747
    :cond_cc
    :goto_cc
    invoke-virtual {p2}, Landroid/view/View;->getMeasuredWidth()I

    move-result p1

    add-int/2addr p1, v0

    invoke-virtual {p2}, Landroid/view/View;->getMeasuredHeight()I

    move-result p4

    add-int/2addr p4, p3

    invoke-virtual {p2, v0, p3, p1, p4}, Landroid/view/View;->layout(IIII)V

    .line 749
    :cond_d9
    return-void
.end method

.method protected onMeasure(II)V
    .registers 15

    .line 703
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p1

    const/high16 p2, 0x42300000    # 44.0f

    invoke-direct {p0, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->px(F)I

    move-result v0

    const/high16 v1, 0x40000000    # 2.0f

    invoke-static {v0, v1}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v0

    .line 704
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

    .line 705
    :cond_2f
    const/high16 v0, 0x41000000    # 8.0f

    invoke-direct {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->px(F)I

    move-result v0

    invoke-direct {p0, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->px(F)I

    move-result v3

    add-int/2addr v0, v3

    const/high16 v3, 0x40800000    # 4.0f

    invoke-direct {p0, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->px(F)I

    move-result v4

    add-int/2addr v0, v4

    .line 706
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->middle()Landroid/view/View;

    move-result-object v4

    .line 707
    iput-boolean v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->ownRow:Z

    .line 708
    if-eqz v4, :cond_d0

    .line 709
    iget-object v8, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->dots:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;

    if-ne v4, v8, :cond_54

    iget-object v8, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->dots:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;

    invoke-virtual {v8}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;->naturalWidth()I

    move-result v8

    goto :goto_5a

    :cond_54
    iget-object v8, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->indicator:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost$Indicator;

    invoke-virtual {v8}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost$Indicator;->naturalWidth()I

    move-result v8

    .line 710
    :goto_5a
    iget v9, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->side:I

    invoke-direct {p0, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->px(F)I

    move-result v10

    invoke-direct {p0, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->px(F)I

    move-result v11

    invoke-static {p1, v9, v10, v11}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalLayout;->footerMiddle(IIII)I

    move-result v9

    .line 712
    iget v10, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->side:I

    mul-int/2addr v10, v7

    sub-int v10, p1, v10

    invoke-direct {p0, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->px(F)I

    move-result p2

    mul-int/2addr p2, v2

    sub-int/2addr v10, p2

    invoke-direct {p0, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->px(F)I

    move-result p2

    mul-int/2addr p2, v7

    sub-int/2addr v10, p2

    invoke-static {v5, v10}, Ljava/lang/Math;->max(II)I

    move-result p2

    .line 716
    iget-boolean v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->beside:Z

    if-eqz v2, :cond_85

    if-le v8, v9, :cond_85

    move v2, v6

    goto :goto_86

    :cond_85
    move v2, v5

    :goto_86
    iput-boolean v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->offCentre:Z

    .line 717
    iget-boolean v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->offCentre:Z

    if-eqz v2, :cond_8d

    move v9, p2

    .line 718
    :cond_8d
    iget-boolean p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->withDock:Z

    if-eqz p2, :cond_95

    invoke-direct {p0, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->middleWidth(Landroid/view/View;)I

    move-result v9

    .line 719
    :cond_95
    iget-boolean p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->beside:Z

    if-nez p2, :cond_a0

    iget-boolean p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->withDock:Z

    if-nez p2, :cond_a0

    if-le v8, v9, :cond_a0

    goto :goto_a1

    :cond_a0
    move v6, v5

    :goto_a1
    iput-boolean v6, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->ownRow:Z

    .line 720
    iget-boolean p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->ownRow:Z

    if-eqz p2, :cond_b0

    iget p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->side:I

    mul-int/2addr p2, v7

    sub-int p2, p1, p2

    invoke-static {v5, p2}, Ljava/lang/Math;->max(II)I

    move-result v9

    :cond_b0
    invoke-static {v9, v1}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p2

    .line 721
    iget-boolean v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->ownRow:Z

    const/high16 v3, 0x42100000    # 36.0f

    if-eqz v2, :cond_bf

    invoke-direct {p0, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->px(F)I

    move-result v2

    goto :goto_c0

    :cond_bf
    move v2, v0

    :goto_c0
    invoke-static {v2, v1}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v1

    .line 720
    invoke-virtual {v4, p2, v1}, Landroid/view/View;->measure(II)V

    .line 722
    iget-boolean p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->ownRow:Z

    if-eqz p2, :cond_d0

    invoke-direct {p0, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->px(F)I

    move-result p2

    add-int/2addr v0, p2

    .line 724
    :cond_d0
    invoke-virtual {p0, p1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->setMeasuredDimension(II)V

    .line 725
    return-void
.end method

.method public restyle()V
    .registers 2

    .line 655
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->settings:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RoundButton;

    if-eqz v0, :cond_9

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->settings:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RoundButton;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RoundButton;->restyle()V

    .line 656
    :cond_9
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->power:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RoundButton;

    if-eqz v0, :cond_12

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->power:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RoundButton;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RoundButton;->restyle()V

    .line 657
    :cond_12
    return-void
.end method
