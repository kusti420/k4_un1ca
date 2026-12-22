.class final Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTooltip;
.super Ljava/lang/Object;
.source "ShoalEditTooltip.java"


# static fields
.field static final DELAY_MS:J = 0x7d0L

.field private static final KEY:Ljava/lang/String; = "edit_tooltip_shown"

.field private static final MAIN:Landroid/os/Handler;

.field private static final PREFS:Ljava/lang/String; = "shoal_edit"

.field private static pending:Ljava/lang/Runnable;

.field private static shown:Landroid/widget/PopupWindow;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 26
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTooltip;->MAIN:Landroid/os/Handler;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static dismiss(Z)V
    .registers 3

    .line 117
    sget-object p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTooltip;->pending:Ljava/lang/Runnable;

    const/4 v0, 0x0

    if-eqz p0, :cond_e

    .line 118
    sget-object p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTooltip;->MAIN:Landroid/os/Handler;

    sget-object v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTooltip;->pending:Ljava/lang/Runnable;

    invoke-virtual {p0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 119
    sput-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTooltip;->pending:Ljava/lang/Runnable;

    .line 121
    :cond_e
    sget-object p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTooltip;->shown:Landroid/widget/PopupWindow;

    .line 122
    if-nez p0, :cond_13

    return-void

    .line 124
    :cond_13
    :try_start_13
    invoke-virtual {p0}, Landroid/widget/PopupWindow;->dismiss()V
    :try_end_16
    .catchall {:try_start_13 .. :try_end_16} :catchall_17

    .line 127
    goto :goto_1a

    .line 125
    :catchall_17
    move-exception p0

    .line 126
    sput-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTooltip;->shown:Landroid/widget/PopupWindow;

    .line 128
    :goto_1a
    return-void
.end method

.method static synthetic lambda$panelListening$0([Landroid/view/View;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V
    .registers 6

    .line 45
    const/4 v0, 0x0

    sput-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTooltip;->pending:Ljava/lang/Runnable;

    .line 47
    :try_start_3
    array-length v0, p0

    const/4 v1, 0x0

    :goto_5
    if-ge v1, v0, :cond_28

    aget-object v2, p0, v1

    .line 48
    if-eqz v2, :cond_25

    invoke-virtual {v2}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v3

    if-eqz v3, :cond_25

    invoke-virtual {v2}, Landroid/view/View;->isShown()Z

    move-result v3

    if-eqz v3, :cond_25

    invoke-virtual {v2}, Landroid/view/View;->getWidth()I

    move-result v3

    if-lez v3, :cond_25

    .line 49
    invoke-virtual {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTooltip;->show(Landroid/content/Context;Landroid/view/View;)V
    :try_end_24
    .catchall {:try_start_3 .. :try_end_24} :catchall_29

    .line 50
    return-void

    .line 47
    :cond_25
    add-int/lit8 v1, v1, 0x1

    goto :goto_5

    .line 55
    :cond_28
    goto :goto_31

    .line 53
    :catchall_29
    move-exception p0

    .line 54
    const-string p1, "ShoalQs"

    const-string v0, "edit tooltip"

    invoke-static {p1, v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 56
    :goto_31
    return-void
.end method

.method static synthetic lambda$show$0(Landroid/widget/PopupWindow;Landroid/content/Context;)V
    .registers 3

    .line 93
    sget-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTooltip;->shown:Landroid/widget/PopupWindow;

    if-ne v0, p0, :cond_a

    .line 94
    const/4 p0, 0x0

    sput-object p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTooltip;->shown:Landroid/widget/PopupWindow;

    .line 95
    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTooltip;->remember(Landroid/content/Context;)V

    .line 97
    :cond_a
    return-void
.end method

.method static synthetic lambda$show$1(Landroid/view/View;)V
    .registers 1

    .line 98
    const/4 p0, 0x1

    invoke-static {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTooltip;->dismiss(Z)V

    return-void
.end method

.method static varargs panelListening(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;Z[Landroid/view/View;)V
    .registers 5

    .line 39
    const/4 v0, 0x0

    if-nez p1, :cond_c

    .line 40
    :try_start_3
    sget-object p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTooltip;->shown:Landroid/widget/PopupWindow;

    if-eqz p0, :cond_8

    const/4 v0, 0x1

    :cond_8
    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTooltip;->dismiss(Z)V

    .line 41
    return-void

    .line 43
    :cond_c
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTooltip;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    const-string v1, "edit_tooltip_shown"

    invoke-interface {p1, v1, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    if-nez p1, :cond_36

    sget-object p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTooltip;->pending:Ljava/lang/Runnable;

    if-nez p1, :cond_36

    sget-object p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTooltip;->shown:Landroid/widget/PopupWindow;

    if-eqz p1, :cond_25

    goto :goto_36

    .line 44
    :cond_25
    new-instance p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTooltip$$ExternalSyntheticLambda0;

    invoke-direct {p1, p2, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTooltip$$ExternalSyntheticLambda0;-><init>([Landroid/view/View;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    sput-object p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTooltip;->pending:Ljava/lang/Runnable;

    .line 57
    sget-object p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTooltip;->MAIN:Landroid/os/Handler;

    sget-object p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTooltip;->pending:Ljava/lang/Runnable;

    const-wide/16 v0, 0x7d0

    invoke-virtual {p0, p1, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_35
    .catchall {:try_start_3 .. :try_end_35} :catchall_37

    .line 60
    goto :goto_3f

    .line 43
    :cond_36
    :goto_36
    return-void

    .line 58
    :catchall_37
    move-exception p0

    .line 59
    const-string p1, "ShoalQs"

    const-string p2, "edit tooltip"

    invoke-static {p1, p2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 61
    :goto_3f
    return-void
.end method

.method private static prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .registers 3

    .line 33
    invoke-virtual {p0}, Landroid/content/Context;->createDeviceProtectedStorageContext()Landroid/content/Context;

    move-result-object p0

    const-string v0, "shoal_edit"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method

.method private static remember(Landroid/content/Context;)V
    .registers 3

    .line 109
    :try_start_0
    invoke-static {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTooltip;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "edit_tooltip_shown"

    const/4 v1, 0x1

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_12
    .catchall {:try_start_0 .. :try_end_12} :catchall_13

    .line 112
    goto :goto_1b

    .line 110
    :catchall_13
    move-exception p0

    .line 111
    const-string v0, "ShoalQs"

    const-string v1, "edit tooltip remember"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 113
    :goto_1b
    return-void
.end method

.method private static show(Landroid/content/Context;Landroid/view/View;)V
    .registers 10

    .line 64
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    .line 65
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 66
    const-string v2, "Tap to edit tiles"

    invoke-static {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 67
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const-string v4, "string"

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v5

    const-string v6, "qs_edit_mode_tooltip"

    invoke-virtual {v3, v6, v4, v5}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v3

    .line 68
    if-eqz v3, :cond_2b

    invoke-virtual {p0, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    .line 69
    :cond_2b
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 70
    const/4 v2, 0x2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 71
    const/16 v3, 0x11

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setGravity(I)V

    .line 72
    const/high16 v3, 0x41600000    # 14.0f

    invoke-virtual {v1, v2, v3}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 73
    const/16 v3, 0x1f4

    invoke-static {v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->text(I)Landroid/graphics/Typeface;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 74
    const/high16 v3, 0x43700000    # 240.0f

    mul-float/2addr v3, v0

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setMaxWidth(I)V

    .line 75
    const/high16 v3, 0x41000000    # 8.0f

    mul-float/2addr v3, v0

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v4

    const/high16 v5, 0x41400000    # 12.0f

    mul-float/2addr v5, v0

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v6

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v7

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    invoke-virtual {v1, v4, v6, v7, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 77
    nop

    .line 79
    const v4, 0x1060059

    :try_start_6c
    invoke-virtual {p0, v4}, Landroid/content/Context;->getColor(I)I

    move-result v4
    :try_end_70
    .catchall {:try_start_6c .. :try_end_70} :catchall_7a

    .line 80
    const v5, 0x1060052

    :try_start_73
    invoke-virtual {p0, v5}, Landroid/content/Context;->getColor(I)I

    move-result v5
    :try_end_77
    .catchall {:try_start_73 .. :try_end_77} :catchall_78

    .line 82
    goto :goto_7f

    .line 81
    :catchall_78
    move-exception v5

    goto :goto_7e

    :catchall_7a
    move-exception v4

    const v4, -0x82ada0

    :goto_7e
    const/4 v5, -0x1

    .line 83
    :goto_7f
    new-instance v6, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v6}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 84
    const/high16 v7, 0x41800000    # 16.0f

    mul-float/2addr v7, v0

    invoke-virtual {v6, v7}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 85
    invoke-virtual {v6, v4}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 86
    invoke-virtual {v1, v6}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 87
    invoke-virtual {v1, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 88
    new-instance v4, Landroid/widget/PopupWindow;

    const/4 v5, -0x2

    const/4 v6, 0x0

    invoke-direct {v4, v1, v5, v5, v6}, Landroid/widget/PopupWindow;-><init>(Landroid/view/View;IIZ)V

    .line 90
    const/4 v5, 0x1

    invoke-virtual {v4, v5}, Landroid/widget/PopupWindow;->setOutsideTouchable(Z)V

    .line 91
    const/high16 v5, 0x40400000    # 3.0f

    mul-float/2addr v0, v5

    invoke-virtual {v4, v0}, Landroid/widget/PopupWindow;->setElevation(F)V

    .line 92
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTooltip$$ExternalSyntheticLambda1;

    invoke-direct {v0, v4, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTooltip$$ExternalSyntheticLambda1;-><init>(Landroid/widget/PopupWindow;Landroid/content/Context;)V

    invoke-virtual {v4, v0}, Landroid/widget/PopupWindow;->setOnDismissListener(Landroid/widget/PopupWindow$OnDismissListener;)V

    .line 98
    new-instance p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTooltip$$ExternalSyntheticLambda2;

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTooltip$$ExternalSyntheticLambda2;-><init>()V

    invoke-virtual {v1, p0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 99
    invoke-virtual {v1, v6, v6}, Landroid/widget/TextView;->measure(II)V

    .line 101
    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result p0

    invoke-virtual {v1}, Landroid/widget/TextView;->getMeasuredWidth()I

    move-result v0

    sub-int/2addr p0, v0

    div-int/2addr p0, v2

    .line 102
    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result v0

    neg-int v0, v0

    invoke-virtual {v1}, Landroid/widget/TextView;->getMeasuredHeight()I

    move-result v1

    sub-int/2addr v0, v1

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v1

    sub-int/2addr v0, v1

    .line 103
    sput-object v4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTooltip;->shown:Landroid/widget/PopupWindow;

    .line 104
    const v1, 0x800033

    invoke-virtual {v4, p1, p0, v0, v1}, Landroid/widget/PopupWindow;->showAsDropDown(Landroid/view/View;III)V

    .line 105
    return-void
.end method
