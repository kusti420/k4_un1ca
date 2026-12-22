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

.field private static final TOP:F = 8.0f


# instance fields
.field private final density:F

.field private final power:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RoundButton;

.field private final settings:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RoundButton;

.field private final side:I


# direct methods
.method constructor <init>(Landroid/content/Context;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;I)V
    .registers 16

    .line 546
    invoke-direct {p0, p1}, Landroid/view/ViewGroup;-><init>(Landroid/content/Context;)V

    .line 547
    iput p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->side:I

    .line 548
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p3

    invoke-virtual {p3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p3

    iget p3, p3, Landroid/util/DisplayMetrics;->density:F

    iput p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->density:F

    .line 549
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RoundButton;

    .line 550
    const-string p3, "accessibility_quick_settings_settings"

    const-string v1, "Settings"

    invoke-static {p1, p3, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->-$$Nest$smstring(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v3, "ic_settings"

    const v4, 0x1080049

    move-object v1, p1

    move-object v2, p2

    invoke-direct/range {v0 .. v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RoundButton;-><init>(Landroid/content/Context;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;Ljava/lang/String;ILjava/lang/String;)V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->settings:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RoundButton;

    .line 551
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->settings:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RoundButton;

    new-instance p2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer$$ExternalSyntheticLambda1;

    invoke-direct {p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer$$ExternalSyntheticLambda1;-><init>()V

    invoke-virtual {p1, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RoundButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 552
    new-instance v6, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RoundButton;

    .line 553
    const-string p1, "accessibility_quick_settings_power_menu"

    const-string p2, "Power menu"

    invoke-static {v1, p1, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->-$$Nest$smstring(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    const-string v9, "ic_qs_footer_power"

    const v10, 0x1080030

    move-object v7, v1

    move-object v8, v2

    invoke-direct/range {v6 .. v11}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RoundButton;-><init>(Landroid/content/Context;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;Ljava/lang/String;ILjava/lang/String;)V

    iput-object v6, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->power:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RoundButton;

    .line 554
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->power:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RoundButton;

    new-instance p2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer$$ExternalSyntheticLambda2;

    invoke-direct {p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer$$ExternalSyntheticLambda2;-><init>()V

    invoke-virtual {p1, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RoundButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 555
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->settings:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RoundButton;

    invoke-virtual {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->addView(Landroid/view/View;)V

    .line 556
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->power:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RoundButton;

    invoke-virtual {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->addView(Landroid/view/View;)V

    .line 557
    return-void
.end method

.method static synthetic lambda$new$0(Landroid/view/View;)V
    .registers 2

    .line 551
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer$$ExternalSyntheticLambda3;-><init>(Landroid/view/View;)V

    const-string p0, "settings"

    invoke-static {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->-$$Nest$smguarded(Ljava/lang/String;Ljava/lang/Runnable;)V

    return-void
.end method

.method static synthetic lambda$new$1(Landroid/view/View;)V
    .registers 1

    .line 551
    invoke-static {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->-$$Nest$smopenSettings(Landroid/view/View;)V

    return-void
.end method

.method static synthetic lambda$new$2(Landroid/view/View;)V
    .registers 2

    .line 554
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer$$ExternalSyntheticLambda0;-><init>(Landroid/view/View;)V

    const-string p0, "power"

    invoke-static {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->-$$Nest$smguarded(Ljava/lang/String;Ljava/lang/Runnable;)V

    return-void
.end method

.method static synthetic lambda$new$3(Landroid/view/View;)V
    .registers 1

    .line 554
    invoke-static {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->-$$Nest$smopenPowerMenu(Landroid/view/View;)V

    return-void
.end method

.method private px(F)I
    .registers 3

    .line 560
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->density:F

    mul-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    return p1
.end method


# virtual methods
.method protected onLayout(ZIIII)V
    .registers 8

    .line 579
    sub-int/2addr p4, p2

    const/high16 p1, 0x42300000    # 44.0f

    invoke-direct {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->px(F)I

    move-result p1

    const/high16 p2, 0x41000000    # 8.0f

    invoke-direct {p0, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->px(F)I

    move-result p2

    .line 580
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->getLayoutDirection()I

    move-result p3

    const/4 p5, 0x1

    if-ne p3, p5, :cond_15

    goto :goto_16

    :cond_15
    const/4 p5, 0x0

    .line 582
    :goto_16
    iget p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->side:I

    if-eqz p5, :cond_1b

    goto :goto_1e

    :cond_1b
    sub-int/2addr p4, p3

    sub-int p3, p4, p1

    .line 583
    :goto_1e
    const/high16 p4, 0x40800000    # 4.0f

    if-eqz p5, :cond_2c

    add-int p5, p3, p1

    invoke-direct {p0, p4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->px(F)I

    move-result p4

    mul-int/lit8 p4, p4, 0x2

    add-int/2addr p5, p4

    goto :goto_36

    :cond_2c
    invoke-direct {p0, p4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->px(F)I

    move-result p4

    mul-int/lit8 p4, p4, 0x2

    sub-int p4, p3, p4

    sub-int p5, p4, p1

    .line 584
    :goto_36
    iget-object p4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->power:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RoundButton;

    add-int v0, p3, p1

    add-int v1, p2, p1

    invoke-virtual {p4, p3, p2, v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RoundButton;->layout(IIII)V

    .line 585
    iget-object p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->settings:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RoundButton;

    add-int/2addr p1, p5

    invoke-virtual {p3, p5, p2, p1, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RoundButton;->layout(IIII)V

    .line 586
    return-void
.end method

.method protected onMeasure(II)V
    .registers 5

    .line 571
    const/high16 p2, 0x42300000    # 44.0f

    invoke-direct {p0, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->px(F)I

    move-result v0

    const/high16 v1, 0x40000000    # 2.0f

    invoke-static {v0, v1}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v0

    .line 572
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->settings:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RoundButton;

    invoke-virtual {v1, v0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RoundButton;->measure(II)V

    .line 573
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->power:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RoundButton;

    invoke-virtual {v1, v0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RoundButton;->measure(II)V

    .line 574
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p1

    const/high16 v0, 0x41000000    # 8.0f

    invoke-direct {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->px(F)I

    move-result v0

    invoke-direct {p0, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->px(F)I

    move-result p2

    add-int/2addr v0, p2

    const/high16 p2, 0x40800000    # 4.0f

    invoke-direct {p0, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->px(F)I

    move-result p2

    add-int/2addr v0, p2

    invoke-virtual {p0, p1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->setMeasuredDimension(II)V

    .line 575
    return-void
.end method

.method public restyle()V
    .registers 2

    .line 565
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->settings:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RoundButton;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RoundButton;->restyle()V

    .line 566
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->power:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RoundButton;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RoundButton;->restyle()V

    .line 567
    return-void
.end method
