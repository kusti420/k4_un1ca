.class final Lcom/samsung/android/settings/extended/ui/K4Page;
.super Ljava/lang/Object;
.source "K4Page.java"


# instance fields
.field private final host:Landroid/app/Activity;

.field private final night:Z


# direct methods
.method constructor <init>(Landroid/app/Activity;)V
    .registers 3

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 25
    iput-object p1, p0, Lcom/samsung/android/settings/extended/ui/K4Page;->host:Landroid/app/Activity;

    .line 26
    invoke-virtual {p1}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p1

    iget p1, p1, Landroid/content/res/Configuration;->uiMode:I

    and-int/lit8 p1, p1, 0x30

    const/16 v0, 0x20

    if-ne p1, v0, :cond_17

    const/4 p1, 0x1

    goto :goto_18

    :cond_17
    const/4 p1, 0x0

    :goto_18
    iput-boolean p1, p0, Lcom/samsung/android/settings/extended/ui/K4Page;->night:Z

    .line 27
    return-void
.end method

.method private color(Ljava/lang/String;)I
    .registers 4

    .line 37
    iget-boolean v0, p0, Lcom/samsung/android/settings/extended/ui/K4Page;->night:Z

    if-eqz v0, :cond_7

    const-string v0, "_dark"

    goto :goto_9

    :cond_7
    const-string v0, "_light"

    :goto_9
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/samsung/android/settings/extended/ui/K4Page;->named(Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method private dp(I)I
    .registers 3

    .line 29
    int-to-float p1, p1

    iget-object v0, p0, Lcom/samsung/android/settings/extended/ui/K4Page;->host:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    return p1
.end method

.method private named(Ljava/lang/String;)I
    .registers 6

    .line 32
    iget-object v0, p0, Lcom/samsung/android/settings/extended/ui/K4Page;->host:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    iget-object v1, p0, Lcom/samsung/android/settings/extended/ui/K4Page;->host:Landroid/app/Activity;

    .line 33
    invoke-virtual {v1}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    iget-object v2, p0, Lcom/samsung/android/settings/extended/ui/K4Page;->host:Landroid/app/Activity;

    invoke-virtual {v2}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    const-string v3, "color"

    invoke-virtual {v1, p1, v3, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    iget-object v1, p0, Lcom/samsung/android/settings/extended/ui/K4Page;->host:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v1

    .line 32
    invoke-virtual {v0, p1, v1}, Landroid/content/res/Resources;->getColor(ILandroid/content/res/Resources$Theme;)I

    move-result p1

    return p1
.end method

.method private shape(I)Landroid/graphics/drawable/GradientDrawable;
    .registers 3

    .line 43
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 44
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 45
    const/16 p1, 0x1a

    invoke-direct {p0, p1}, Lcom/samsung/android/settings/extended/ui/K4Page;->dp(I)I

    move-result p1

    int-to-float p1, p1

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 46
    return-object v0
.end method

.method private static states(I)Landroid/content/res/ColorStateList;
    .registers 5

    .line 133
    new-instance v0, Landroid/content/res/ColorStateList;

    const v1, -0x101009e

    filled-new-array {v1}, [I

    move-result-object v1

    const/4 v2, 0x0

    new-array v2, v2, [I

    filled-new-array {v1, v2}, [[I

    move-result-object v1

    const v2, 0xffffff

    and-int/2addr v2, p0

    const/high16 v3, 0x66000000

    or-int/2addr v2, v3

    filled-new-array {v2, p0}, [I

    move-result-object p0

    invoke-direct {v0, v1, p0}, Landroid/content/res/ColorStateList;-><init>([[I[I)V

    return-object v0
.end method

.method private wide(III)Landroid/widget/LinearLayout$LayoutParams;
    .registers 7

    .line 50
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 51
    invoke-direct {p0, p3}, Lcom/samsung/android/settings/extended/ui/K4Page;->dp(I)I

    move-result v1

    invoke-direct {p0, p1}, Lcom/samsung/android/settings/extended/ui/K4Page;->dp(I)I

    move-result p1

    invoke-direct {p0, p3}, Lcom/samsung/android/settings/extended/ui/K4Page;->dp(I)I

    move-result p3

    invoke-direct {p0, p2}, Lcom/samsung/android/settings/extended/ui/K4Page;->dp(I)I

    move-result p2

    invoke-virtual {v0, v1, p1, p3, p2}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 52
    return-object v0
.end method


# virtual methods
.method accent()I
    .registers 2

    .line 40
    const-string v0, "sesl_primary_color"

    invoke-direct {p0, v0}, Lcom/samsung/android/settings/extended/ui/K4Page;->color(Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method background()I
    .registers 2

    .line 39
    const-string v0, "sec_widget_round_and_bgcolor"

    invoke-direct {p0, v0}, Lcom/samsung/android/settings/extended/ui/K4Page;->named(Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method button(Landroid/widget/LinearLayout;Landroid/widget/Button;Z)V
    .registers 9

    .line 108
    if-eqz p3, :cond_5

    const-string v0, "sesl_primary_dark_color"

    goto :goto_7

    :cond_5
    const-string v0, "sesl_background_color"

    :goto_7
    invoke-direct {p0, v0}, Lcom/samsung/android/settings/extended/ui/K4Page;->color(Ljava/lang/String;)I

    move-result v0

    .line 109
    if-eqz p3, :cond_f

    const/4 p3, -0x1

    goto :goto_15

    :cond_f
    const-string p3, "sesl_primary_text_color"

    invoke-direct {p0, p3}, Lcom/samsung/android/settings/extended/ui/K4Page;->color(Ljava/lang/String;)I

    move-result p3

    .line 110
    :goto_15
    invoke-direct {p0, v0}, Lcom/samsung/android/settings/extended/ui/K4Page;->shape(I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    .line 111
    invoke-static {v0}, Lcom/samsung/android/settings/extended/ui/K4Page;->states(I)Landroid/content/res/ColorStateList;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/graphics/drawable/GradientDrawable;->setColor(Landroid/content/res/ColorStateList;)V

    .line 112
    new-instance v0, Landroid/graphics/drawable/RippleDrawable;

    const v2, 0x33808080

    invoke-static {v2}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v2

    const/4 v3, 0x0

    invoke-direct {v0, v2, v1, v3}, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {p2, v0}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 113
    invoke-static {p3}, Lcom/samsung/android/settings/extended/ui/K4Page;->states(I)Landroid/content/res/ColorStateList;

    move-result-object p3

    invoke-virtual {p2, p3}, Landroid/widget/Button;->setTextColor(Landroid/content/res/ColorStateList;)V

    .line 114
    const/high16 p3, 0x41800000    # 16.0f

    invoke-virtual {p2, p3}, Landroid/widget/Button;->setTextSize(F)V

    .line 115
    sget-object p3, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {p2, p3}, Landroid/widget/Button;->setTypeface(Landroid/graphics/Typeface;)V

    .line 116
    const/4 p3, 0x0

    invoke-virtual {p2, p3}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 117
    invoke-virtual {p2, v3}, Landroid/widget/Button;->setStateListAnimator(Landroid/animation/StateListAnimator;)V

    .line 118
    const/16 v0, 0x34

    invoke-direct {p0, v0}, Lcom/samsung/android/settings/extended/ui/K4Page;->dp(I)I

    move-result v0

    invoke-virtual {p2, v0}, Landroid/widget/Button;->setMinHeight(I)V

    .line 120
    const v0, 0x7fffffff

    invoke-virtual {p2, v0}, Landroid/widget/Button;->setMaxLines(I)V

    .line 121
    invoke-virtual {p2, v3}, Landroid/widget/Button;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 122
    const/16 v0, 0x14

    invoke-direct {p0, v0}, Lcom/samsung/android/settings/extended/ui/K4Page;->dp(I)I

    move-result v1

    const/16 v2, 0xc

    invoke-direct {p0, v2}, Lcom/samsung/android/settings/extended/ui/K4Page;->dp(I)I

    move-result v3

    invoke-direct {p0, v0}, Lcom/samsung/android/settings/extended/ui/K4Page;->dp(I)I

    move-result v0

    invoke-direct {p0, v2}, Lcom/samsung/android/settings/extended/ui/K4Page;->dp(I)I

    move-result v4

    invoke-virtual {p2, v1, v3, v0, v4}, Landroid/widget/Button;->setPadding(IIII)V

    .line 123
    invoke-direct {p0, p3, v2, v2}, Lcom/samsung/android/settings/extended/ui/K4Page;->wide(III)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p3

    invoke-virtual {p1, p2, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 124
    return-void
.end method

.method card(Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;
    .registers 7

    .line 76
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/samsung/android/settings/extended/ui/K4Page;->host:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 77
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 78
    const-string v1, "sesl_background_color"

    invoke-direct {p0, v1}, Lcom/samsung/android/settings/extended/ui/K4Page;->color(Ljava/lang/String;)I

    move-result v1

    invoke-direct {p0, v1}, Lcom/samsung/android/settings/extended/ui/K4Page;->shape(I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 79
    const/16 v1, 0x14

    invoke-direct {p0, v1}, Lcom/samsung/android/settings/extended/ui/K4Page;->dp(I)I

    move-result v2

    const/4 v3, 0x6

    invoke-direct {p0, v3}, Lcom/samsung/android/settings/extended/ui/K4Page;->dp(I)I

    move-result v4

    invoke-direct {p0, v1}, Lcom/samsung/android/settings/extended/ui/K4Page;->dp(I)I

    move-result v1

    invoke-direct {p0, v3}, Lcom/samsung/android/settings/extended/ui/K4Page;->dp(I)I

    move-result v3

    invoke-virtual {v0, v2, v4, v1, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 80
    const/4 v1, 0x0

    const/16 v2, 0xc

    invoke-direct {p0, v1, v2, v1}, Lcom/samsung/android/settings/extended/ui/K4Page;->wide(III)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 81
    return-object v0
.end method

.method category(Landroid/widget/LinearLayout;Ljava/lang/String;)V
    .registers 6

    .line 69
    const/16 v0, 0xe

    const/4 v1, 0x0

    invoke-virtual {p0, p1, p2, v0, v1}, Lcom/samsung/android/settings/extended/ui/K4Page;->text(Landroid/widget/LinearLayout;Ljava/lang/String;IZ)Landroid/widget/TextView;

    move-result-object p1

    .line 70
    sget-object p2, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 71
    const-string p2, "sesl_secondary_text_color"

    invoke-direct {p0, p2}, Lcom/samsung/android/settings/extended/ui/K4Page;->color(Ljava/lang/String;)I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 72
    const/16 p2, 0x18

    invoke-direct {p0, p2}, Lcom/samsung/android/settings/extended/ui/K4Page;->dp(I)I

    move-result v0

    invoke-direct {p0, p2}, Lcom/samsung/android/settings/extended/ui/K4Page;->dp(I)I

    move-result p2

    const/16 v2, 0x8

    invoke-direct {p0, v2}, Lcom/samsung/android/settings/extended/ui/K4Page;->dp(I)I

    move-result v2

    invoke-virtual {p1, v0, v1, p2, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 73
    return-void
.end method

.method divider(Landroid/widget/LinearLayout;)V
    .registers 6

    .line 101
    new-instance v0, Landroid/view/View;

    iget-object v1, p0, Lcom/samsung/android/settings/extended/ui/K4Page;->host:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 102
    new-instance v1, Landroid/graphics/drawable/ColorDrawable;

    const-string v2, "sesl_list_divider_color"

    invoke-direct {p0, v2}, Lcom/samsung/android/settings/extended/ui/K4Page;->color(Ljava/lang/String;)I

    move-result v2

    invoke-direct {v1, v2}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 103
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, 0x1

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 104
    return-void
.end method

.method progress(Landroid/widget/LinearLayout;Landroid/view/View;)V
    .registers 5

    .line 128
    const/4 v0, 0x0

    const/16 v1, 0xc

    invoke-direct {p0, v0, v1, v1}, Lcom/samsung/android/settings/extended/ui/K4Page;->wide(III)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {p1, p2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 129
    return-void
.end method

.method row(Landroid/widget/TextView;)V
    .registers 5

    .line 96
    const-string v0, "sesl_primary_text_color"

    invoke-direct {p0, v0}, Lcom/samsung/android/settings/extended/ui/K4Page;->color(Ljava/lang/String;)I

    move-result v0

    invoke-static {v0}, Lcom/samsung/android/settings/extended/ui/K4Page;->states(I)Landroid/content/res/ColorStateList;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(Landroid/content/res/ColorStateList;)V

    .line 97
    const/16 v0, 0xa

    invoke-direct {p0, v0}, Lcom/samsung/android/settings/extended/ui/K4Page;->dp(I)I

    move-result v1

    invoke-direct {p0, v0}, Lcom/samsung/android/settings/extended/ui/K4Page;->dp(I)I

    move-result v0

    const/4 v2, 0x0

    invoke-virtual {p1, v2, v1, v2, v0}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 98
    return-void
.end method

.method text(Landroid/widget/LinearLayout;Ljava/lang/String;IZ)Landroid/widget/TextView;
    .registers 7

    .line 85
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/samsung/android/settings/extended/ui/K4Page;->host:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 86
    int-to-float p3, p3

    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 87
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 88
    if-eqz p4, :cond_13

    const-string p2, "sesl_secondary_text_color"

    goto :goto_15

    :cond_13
    const-string p2, "sesl_primary_text_color"

    :goto_15
    invoke-direct {p0, p2}, Lcom/samsung/android/settings/extended/ui/K4Page;->color(Ljava/lang/String;)I

    move-result p2

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 89
    const/16 p2, 0xa

    invoke-direct {p0, p2}, Lcom/samsung/android/settings/extended/ui/K4Page;->dp(I)I

    move-result p3

    invoke-direct {p0, p2}, Lcom/samsung/android/settings/extended/ui/K4Page;->dp(I)I

    move-result p2

    const/4 p4, 0x0

    invoke-virtual {v0, p4, p3, p4, p2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 90
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 91
    return-object v0
.end method

.method title(Landroid/widget/LinearLayout;Ljava/lang/String;)V
    .registers 7

    .line 57
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/samsung/android/settings/extended/ui/K4Page;->host:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 58
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 59
    iget-object p2, p0, Lcom/samsung/android/settings/extended/ui/K4Page;->host:Landroid/app/Activity;

    invoke-virtual {p2}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p2

    iget p2, p2, Landroid/content/res/Configuration;->fontScale:F

    const v1, 0x3fa66666    # 1.3f

    invoke-static {v1, p2}, Ljava/lang/Math;->min(FF)F

    move-result p2

    const/high16 v1, 0x41f00000    # 30.0f

    mul-float/2addr p2, v1

    const/4 v1, 0x1

    invoke-virtual {v0, v1, p2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 60
    const-string p2, "sesl_primary_text_color"

    invoke-direct {p0, p2}, Lcom/samsung/android/settings/extended/ui/K4Page;->color(Ljava/lang/String;)I

    move-result p2

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 61
    sget-object p2, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 62
    const/16 p2, 0x11

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setGravity(I)V

    .line 63
    const/16 p2, 0x8

    invoke-direct {p0, p2}, Lcom/samsung/android/settings/extended/ui/K4Page;->dp(I)I

    move-result v1

    const/16 v2, 0xc

    invoke-direct {p0, v2}, Lcom/samsung/android/settings/extended/ui/K4Page;->dp(I)I

    move-result v2

    invoke-direct {p0, p2}, Lcom/samsung/android/settings/extended/ui/K4Page;->dp(I)I

    move-result p2

    const/16 v3, 0x14

    invoke-direct {p0, v3}, Lcom/samsung/android/settings/extended/ui/K4Page;->dp(I)I

    move-result v3

    invoke-virtual {v0, v1, v2, p2, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 64
    const/4 p2, 0x0

    invoke-direct {p0, p2, p2, p2}, Lcom/samsung/android/settings/extended/ui/K4Page;->wide(III)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p2

    invoke-virtual {p1, v0, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 65
    return-void
.end method

.method window(Landroid/widget/LinearLayout;)V
    .registers 4

    .line 138
    iget-object p1, p0, Lcom/samsung/android/settings/extended/ui/K4Page;->host:Landroid/app/Activity;

    invoke-virtual {p1}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p1

    new-instance v0, Landroid/graphics/drawable/ColorDrawable;

    invoke-virtual {p0}, Lcom/samsung/android/settings/extended/ui/K4Page;->background()I

    move-result v1

    invoke-direct {v0, v1}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {p1, v0}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 139
    iget-object p1, p0, Lcom/samsung/android/settings/extended/ui/K4Page;->host:Landroid/app/Activity;

    invoke-virtual {p1}, Landroid/app/Activity;->getActionBar()Landroid/app/ActionBar;

    move-result-object p1

    if-nez p1, :cond_1b

    return-void

    .line 140
    :cond_1b
    iget-object p1, p0, Lcom/samsung/android/settings/extended/ui/K4Page;->host:Landroid/app/Activity;

    invoke-virtual {p1}, Landroid/app/Activity;->getActionBar()Landroid/app/ActionBar;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/app/ActionBar;->setDisplayShowTitleEnabled(Z)V

    .line 141
    iget-object p1, p0, Lcom/samsung/android/settings/extended/ui/K4Page;->host:Landroid/app/Activity;

    invoke-virtual {p1}, Landroid/app/Activity;->getActionBar()Landroid/app/ActionBar;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/app/ActionBar;->setElevation(F)V

    .line 142
    iget-object p1, p0, Lcom/samsung/android/settings/extended/ui/K4Page;->host:Landroid/app/Activity;

    invoke-virtual {p1}, Landroid/app/Activity;->getActionBar()Landroid/app/ActionBar;

    move-result-object p1

    new-instance v0, Landroid/graphics/drawable/ColorDrawable;

    invoke-virtual {p0}, Lcom/samsung/android/settings/extended/ui/K4Page;->background()I

    move-result v1

    invoke-direct {v0, v1}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {p1, v0}, Landroid/app/ActionBar;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 143
    return-void
.end method
