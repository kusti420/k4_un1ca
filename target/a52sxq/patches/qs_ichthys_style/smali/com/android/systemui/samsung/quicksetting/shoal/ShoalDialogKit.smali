.class final Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit;
.super Ljava/lang/Object;
.source "ShoalDialogKit.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$PillSlider;,
        Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$Segmented;
    }
.end annotation


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static dp(Landroid/content/Context;F)F
    .registers 2

    .line 35
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, p0

    return p1
.end method

.method static gap(Landroid/widget/LinearLayout;F)V
    .registers 5

    .line 479
    new-instance v0, Landroid/view/View;

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 480
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit;->dp(Landroid/content/Context;F)F

    move-result p1

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    const/4 v2, 0x1

    invoke-direct {v1, v2, p1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 481
    return-void
.end method

.method private static ground(Landroid/content/Context;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;)I
    .registers 5

    .line 429
    new-instance v0, Landroid/util/TypedValue;

    invoke-direct {v0}, Landroid/util/TypedValue;-><init>()V

    .line 430
    invoke-virtual {p0}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object p0

    const v1, 0x10104e2

    const/4 v2, 0x1

    invoke-virtual {p0, v1, v0, v2}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    move-result p0

    if-eqz p0, :cond_22

    iget p0, v0, Landroid/util/TypedValue;->type:I

    const/16 v1, 0x1c

    if-lt p0, v1, :cond_22

    iget p0, v0, Landroid/util/TypedValue;->type:I

    const/16 v1, 0x1f

    if-gt p0, v1, :cond_22

    .line 431
    iget p0, v0, Landroid/util/TypedValue;->data:I

    return p0

    .line 432
    :cond_22
    iget p0, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->notesCard:I

    return p0
.end method

.method static synthetic lambda$switchRow$0(Landroid/widget/Switch;Landroid/view/View;)V
    .registers 2

    .line 421
    invoke-virtual {p0}, Landroid/widget/Switch;->toggle()V

    return-void
.end method

.method static link(Landroid/widget/LinearLayout;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;Ljava/lang/CharSequence;Landroid/view/View$OnClickListener;)Landroid/widget/TextView;
    .registers 8

    .line 437
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 440
    iget v1, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->accent:I

    invoke-static {v0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit;->ground(Landroid/content/Context;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;)I

    move-result v2

    iget p1, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->notesCard:I

    filled-new-array {v2, p1}, [I

    move-result-object p1

    const-wide v2, 0x4012666666666666L    # 4.6

    invoke-static {v1, v2, v3, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColor;->readable(ID[I)I

    move-result p1

    const/4 v1, 0x1

    const/high16 v2, 0x41600000    # 14.0f

    invoke-static {v0, p2, v2, p1, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;

    move-result-object p1

    .line 441
    const/high16 p2, 0x42400000    # 48.0f

    invoke-static {v0, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit;->dp(Landroid/content/Context;F)F

    move-result p2

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setMinHeight(I)V

    .line 442
    const/16 p2, 0x10

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setGravity(I)V

    .line 443
    const/high16 p2, 0x40800000    # 4.0f

    invoke-static {v0, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit;->dp(Landroid/content/Context;F)F

    move-result p2

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p2

    .line 444
    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0, p2, v0}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 445
    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 446
    new-instance p2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$1;

    invoke-direct {p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$1;-><init>()V

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setAccessibilityDelegate(Landroid/view/View$AccessibilityDelegate;)V

    .line 453
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p3, -0x1

    const/4 v0, -0x2

    invoke-direct {p2, p3, v0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 455
    return-object p1
.end method

.method static onScreenChange(Landroid/widget/LinearLayout;Ljava/lang/Runnable;)V
    .registers 4

    .line 464
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$2;

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$2;-><init>(Landroid/content/Context;Ljava/lang/Runnable;)V

    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, 0x0

    invoke-direct {p1, v1, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 476
    return-void
.end method

.method static str(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/CharSequence;
    .registers 6

    .line 59
    const-string v0, "string"

    :try_start_2
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, p1, v0, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    .line 60
    if-eqz v1, :cond_15

    invoke-virtual {p0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 61
    :cond_15
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v2, "android"

    invoke-virtual {v1, p1, v0, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 62
    if-eqz p1, :cond_26

    invoke-virtual {p0, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0
    :try_end_25
    .catchall {:try_start_2 .. :try_end_25} :catchall_27

    return-object p0

    .line 64
    :cond_26
    goto :goto_28

    .line 63
    :catchall_27
    move-exception p0

    .line 65
    :goto_28
    return-object p2
.end method

.method static switchRow(Landroid/widget/LinearLayout;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;Ljava/lang/CharSequence;ZLandroid/widget/CompoundButton$OnCheckedChangeListener;)Landroid/widget/Switch;
    .registers 10

    .line 408
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 409
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 410
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 411
    const/16 v3, 0x10

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 412
    const/high16 v3, 0x42400000    # 48.0f

    invoke-static {v0, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit;->dp(Landroid/content/Context;F)F

    move-result v3

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setMinimumHeight(I)V

    .line 413
    const/high16 v3, 0x40800000    # 4.0f

    invoke-static {v0, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit;->dp(Landroid/content/Context;F)F

    move-result v3

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    .line 414
    invoke-virtual {v1, v3, v2, v3, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 415
    iget p1, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->text:I

    const/4 v3, 0x1

    const/high16 v4, 0x41700000    # 15.0f

    invoke-static {v0, p2, v4, p1, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit;->text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;

    move-result-object p1

    .line 416
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x3f800000    # 1.0f

    const/4 v4, -0x2

    invoke-direct {p2, v2, v4, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 417
    new-instance p1, Landroid/widget/Switch;

    invoke-direct {p1, v0}, Landroid/widget/Switch;-><init>(Landroid/content/Context;)V

    .line 418
    invoke-virtual {p1, p3}, Landroid/widget/Switch;->setChecked(Z)V

    .line 419
    invoke-virtual {p1, p4}, Landroid/widget/Switch;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 420
    invoke-virtual {v1, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 421
    new-instance p2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$$ExternalSyntheticLambda0;

    invoke-direct {p2, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$$ExternalSyntheticLambda0;-><init>(Landroid/widget/Switch;)V

    invoke-virtual {v1, p2}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 422
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p3, -0x1

    invoke-direct {p2, p3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 424
    return-object p1
.end method

.method static text(Landroid/content/Context;Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;
    .registers 6

    .line 48
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 49
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 50
    const/4 p0, 0x2

    invoke-virtual {v0, p0, p2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 51
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 52
    if-eqz p4, :cond_14

    const/16 p0, 0x1f4

    goto :goto_16

    :cond_14
    const/16 p0, 0x190

    :goto_16
    invoke-static {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->text(I)Landroid/graphics/Typeface;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 53
    return-object v0
.end method

.method static theme(Landroid/content/Context;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;
    .registers 2

    .line 39
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;

    invoke-direct {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;-><init>()V

    .line 41
    :try_start_5
    invoke-virtual {v0, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->load(Landroid/content/Context;)V
    :try_end_8
    .catchall {:try_start_5 .. :try_end_8} :catchall_9

    .line 43
    goto :goto_a

    .line 42
    :catchall_9
    move-exception p0

    .line 44
    :goto_a
    return-object v0
.end method
