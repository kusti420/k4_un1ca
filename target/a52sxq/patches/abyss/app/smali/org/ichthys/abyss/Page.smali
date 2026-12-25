.class final Lorg/ichthys/abyss/Page;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/ichthys/abyss/Page$Group;,
        Lorg/ichthys/abyss/Page$Result;,
        Lorg/ichthys/abyss/Page$Segments;,
        Lorg/ichthys/abyss/Page$Choice;
    }
.end annotation


# static fields
.field private static final FIRST_REQUEST:I = 0x64

.field static final INSTALL_UPDATE:I = 0x3

.field private static final KEY_FONT_DISPLAY:Ljava/lang/String; = "ichthys_theme_font_display"

.field private static final KEY_FONT_TEXT:Ljava/lang/String; = "ichthys_theme_font_text"

.field private static final KEY_SURFACE:Ljava/lang/String; = "ichthys_theme_surface"

.field private static final NEXT_REQUEST:Ljava/lang/String; = "abyss.page.next"

.field static final PICK_UPDATE:I = 0x2

.field static final SAVE_CAPTURES:I = 0x1

.field private static final TAG:Ljava/lang/String; = "AbyssEntry"


# instance fields
.field final a:Landroid/app/Activity;

.field private final mCol:Landroid/widget/LinearLayout;

.field private final mDisplay:Landroid/graphics/Typeface;

.field private final mError:Landroid/widget/TextView;

.field private final mHandlers:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Lorg/ichthys/abyss/Page$Result;",
            ">;"
        }
    .end annotation
.end field

.field private mLastTitle:Landroid/widget/TextView;

.field private mNextRequest:I

.field private final mPending:Landroid/util/SparseIntArray;

.field private final mRefreshers:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Runnable;",
            ">;"
        }
    .end annotation
.end field

.field private mResultKey:Ljava/lang/String;

.field private final mText:Landroid/graphics/Typeface;

.field private final mTextMedium:Landroid/graphics/Typeface;


# direct methods
.method static bridge synthetic -$$Nest$fgetmText(Lorg/ichthys/abyss/Page;)Landroid/graphics/Typeface;
    .registers 1

    iget-object p0, p0, Lorg/ichthys/abyss/Page;->mText:Landroid/graphics/Typeface;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmTextMedium(Lorg/ichthys/abyss/Page;)Landroid/graphics/Typeface;
    .registers 1

    iget-object p0, p0, Lorg/ichthys/abyss/Page;->mTextMedium:Landroid/graphics/Typeface;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mchipDrawable(Lorg/ichthys/abyss/Page;)Landroid/graphics/drawable/Drawable;
    .registers 1

    invoke-direct {p0}, Lorg/ichthys/abyss/Page;->chipDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object p0

    return-object p0
.end method

.method constructor <init>(Landroid/app/Activity;Ljava/lang/CharSequence;Z)V
    .registers 14

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/ichthys/abyss/Page;->mRefreshers:Ljava/util/List;

    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Lorg/ichthys/abyss/Page;->mHandlers:Landroid/util/SparseArray;

    new-instance v0, Landroid/util/SparseIntArray;

    invoke-direct {v0}, Landroid/util/SparseIntArray;-><init>()V

    iput-object v0, p0, Lorg/ichthys/abyss/Page;->mPending:Landroid/util/SparseIntArray;

    const/16 v0, 0x64

    iput v0, p0, Lorg/ichthys/abyss/Page;->mNextRequest:I

    iput-object p1, p0, Lorg/ichthys/abyss/Page;->a:Landroid/app/Activity;

    const/high16 v0, 0x7f040000

    const/16 v1, 0x258

    const-string v2, "ichthys_theme_font_display"

    invoke-static {p1, v2, v0, v1}, Lorg/ichthys/abyss/Page;->face(Landroid/content/Context;Ljava/lang/String;II)Landroid/graphics/Typeface;

    move-result-object v0

    iput-object v0, p0, Lorg/ichthys/abyss/Page;->mDisplay:Landroid/graphics/Typeface;

    const/16 v1, 0x190

    const-string v2, "ichthys_theme_font_text"

    const v3, 0x7f040001

    invoke-static {p1, v2, v3, v1}, Lorg/ichthys/abyss/Page;->face(Landroid/content/Context;Ljava/lang/String;II)Landroid/graphics/Typeface;

    move-result-object v1

    iput-object v1, p0, Lorg/ichthys/abyss/Page;->mText:Landroid/graphics/Typeface;

    const/16 v1, 0x1f4

    invoke-static {p1, v2, v3, v1}, Lorg/ichthys/abyss/Page;->face(Landroid/content/Context;Ljava/lang/String;II)Landroid/graphics/Typeface;

    move-result-object v1

    iput-object v1, p0, Lorg/ichthys/abyss/Page;->mTextMedium:Landroid/graphics/Typeface;

    new-instance v1, Landroid/widget/ScrollView;

    invoke-direct {v1, p1}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    const v2, 0x7f010002

    invoke-virtual {p1, v2}, Landroid/app/Activity;->getColor(I)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/ScrollView;->setBackgroundColor(I)V

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/ScrollView;->setFitsSystemWindows(Z)V

    invoke-virtual {v1, v2}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v3, p0, Lorg/ichthys/abyss/Page;->mCol:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v4, 0x41800000    # 16.0f

    invoke-virtual {p0, v4}, Lorg/ichthys/abyss/Page;->dp(F)I

    move-result v5

    const/high16 v6, 0x40800000    # 4.0f

    if-eqz p3, :cond_6b

    move v7, v6

    goto :goto_6d

    :cond_6b
    const/high16 v7, 0x41e00000    # 28.0f

    :goto_6d
    invoke-virtual {p0, v7}, Lorg/ichthys/abyss/Page;->dp(F)I

    move-result v7

    invoke-virtual {p0, v4}, Lorg/ichthys/abyss/Page;->dp(F)I

    move-result v4

    const/high16 v8, 0x42200000    # 40.0f

    invoke-virtual {p0, v8}, Lorg/ichthys/abyss/Page;->dp(F)I

    move-result v9

    invoke-virtual {v3, v5, v7, v4, v9}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    new-instance v4, Landroid/view/ViewGroup$LayoutParams;

    const/4 v5, -0x1

    const/4 v7, -0x2

    invoke-direct {v4, v5, v7}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v3, v4}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {p1, v1}, Landroid/app/Activity;->setContentView(Landroid/view/View;)V

    const v1, 0x7f010008

    if-eqz p3, :cond_ef

    new-instance v4, Landroid/widget/ImageButton;

    invoke-direct {v4, p1}, Landroid/widget/ImageButton;-><init>(Landroid/content/Context;)V

    new-instance v5, Landroid/util/TypedValue;

    invoke-direct {v5}, Landroid/util/TypedValue;-><init>()V

    invoke-virtual {p1}, Landroid/app/Activity;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v7

    const v9, 0x101030b

    invoke-virtual {v7, v9, v5, v2}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    iget v7, v5, Landroid/util/TypedValue;->resourceId:I

    invoke-virtual {v4, v7}, Landroid/widget/ImageButton;->setImageResource(I)V

    invoke-virtual {p1, v1}, Landroid/app/Activity;->getColor(I)I

    move-result v7

    invoke-static {v7}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v7

    invoke-virtual {v4, v7}, Landroid/widget/ImageButton;->setImageTintList(Landroid/content/res/ColorStateList;)V

    invoke-virtual {p1}, Landroid/app/Activity;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v7

    const v9, 0x101045c

    invoke-virtual {v7, v9, v5, v2}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    iget v5, v5, Landroid/util/TypedValue;->resourceId:I

    invoke-virtual {v4, v5}, Landroid/widget/ImageButton;->setBackgroundResource(I)V

    const v5, 0x7f04009c

    invoke-virtual {p1, v5}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/ImageButton;->setContentDescription(Ljava/lang/CharSequence;)V

    new-instance v5, Lorg/ichthys/abyss/Page$$ExternalSyntheticLambda0;

    invoke-direct {v5, p1}, Lorg/ichthys/abyss/Page$$ExternalSyntheticLambda0;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v4, v5}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v7, 0x42400000    # 48.0f

    invoke-virtual {p0, v7}, Lorg/ichthys/abyss/Page;->dp(F)I

    move-result v9

    invoke-virtual {p0, v7}, Lorg/ichthys/abyss/Page;->dp(F)I

    move-result v7

    invoke-direct {v5, v9, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v6}, Lorg/ichthys/abyss/Page;->dp(F)I

    move-result v7

    neg-int v7, v7

    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout$LayoutParams;->setMarginStart(I)V

    invoke-virtual {v3, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_ef
    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v4, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    if-eqz p3, :cond_fe

    const/high16 v8, 0x42000000    # 32.0f

    :cond_fe
    const/4 v0, 0x2

    invoke-virtual {v4, v0, v8}, Landroid/widget/TextView;->setTextSize(IF)V

    invoke-virtual {p1, v1}, Landroid/app/Activity;->getColor(I)I

    move-result v1

    invoke-virtual {v4, v1}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-virtual {p0, v6}, Lorg/ichthys/abyss/Page;->dp(F)I

    move-result v1

    if-eqz p3, :cond_112

    const/high16 p3, 0x41400000    # 12.0f

    goto :goto_113

    :cond_112
    const/4 p3, 0x0

    :goto_113
    invoke-virtual {p0, p3}, Lorg/ichthys/abyss/Page;->dp(F)I

    move-result p3

    invoke-virtual {p0, v6}, Lorg/ichthys/abyss/Page;->dp(F)I

    move-result v5

    const/4 v7, 0x0

    invoke-virtual {v4, v1, p3, v5, v7}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {v4, v2}, Landroid/widget/TextView;->setAccessibilityHeading(Z)V

    invoke-virtual {p0, v7}, Lorg/ichthys/abyss/Page;->lp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p3

    invoke-virtual {v3, v4, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {p1, p2}, Landroid/app/Activity;->setTitle(Ljava/lang/CharSequence;)V

    new-instance p2, Landroid/widget/TextView;

    invoke-direct {p2, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lorg/ichthys/abyss/Page;->mError:Landroid/widget/TextView;

    const p3, 0x7f01000a

    invoke-virtual {p1, p3}, Landroid/app/Activity;->getColor(I)I

    move-result p1

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 p1, 0x41700000    # 15.0f

    invoke-virtual {p2, v0, p1}, Landroid/widget/TextView;->setTextSize(IF)V

    invoke-virtual {p0, v6}, Lorg/ichthys/abyss/Page;->dp(F)I

    move-result p1

    invoke-virtual {p0, v6}, Lorg/ichthys/abyss/Page;->dp(F)I

    move-result p3

    invoke-virtual {p2, p1, v7, p3, v7}, Landroid/widget/TextView;->setPadding(IIII)V

    const/16 p1, 0x8

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setVisibility(I)V

    const/16 p1, 0xc

    invoke-virtual {p0, p1}, Lorg/ichthys/abyss/Page;->lp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p0

    invoke-virtual {v3, p2, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private chipDrawable()Landroid/graphics/drawable/Drawable;
    .registers 8

    const/high16 v0, 0x41b00000    # 22.0f

    invoke-virtual {p0, v0}, Lorg/ichthys/abyss/Page;->dp(F)I

    move-result v0

    int-to-float v0, v0

    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    invoke-virtual {v1, v0}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    iget-object v2, p0, Lorg/ichthys/abyss/Page;->a:Landroid/app/Activity;

    const v3, 0x7f010001

    invoke-virtual {v2, v3}, Landroid/app/Activity;->getColor(I)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {p0, v2}, Lorg/ichthys/abyss/Page;->dp(F)I

    move-result v3

    const/4 v4, 0x1

    invoke-static {v4, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    iget-object v5, p0, Lorg/ichthys/abyss/Page;->a:Landroid/app/Activity;

    const/high16 v6, 0x7f010000

    invoke-virtual {v5, v6}, Landroid/app/Activity;->getColor(I)I

    move-result v5

    invoke-virtual {v1, v3, v5}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    new-instance v3, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v3}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    invoke-virtual {v3, v0}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const/4 v5, 0x0

    invoke-virtual {v3, v5}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    invoke-virtual {p0, v2}, Lorg/ichthys/abyss/Page;->dp(F)I

    move-result v2

    invoke-static {v4, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    iget-object v4, p0, Lorg/ichthys/abyss/Page;->a:Landroid/app/Activity;

    const v6, 0x7f010006

    invoke-virtual {v4, v6}, Landroid/app/Activity;->getColor(I)I

    move-result v4

    invoke-virtual {v3, v2, v4}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    new-instance v2, Landroid/graphics/drawable/StateListDrawable;

    invoke-direct {v2}, Landroid/graphics/drawable/StateListDrawable;-><init>()V

    const v4, 0x10100a1

    filled-new-array {v4}, [I

    move-result-object v4

    invoke-virtual {v2, v4, v1}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    new-array v1, v5, [I

    invoke-virtual {v2, v1, v3}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    invoke-virtual {v1, v0}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const/4 v0, -0x1

    invoke-virtual {v1, v0}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    new-instance v0, Landroid/graphics/drawable/RippleDrawable;

    invoke-direct {p0}, Lorg/ichthys/abyss/Page;->ripple()I

    move-result p0

    invoke-static {p0}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object p0

    invoke-direct {v0, p0, v2, v1}, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    return-object v0
.end method

.method private static face(Landroid/content/Context;Ljava/lang/String;II)Landroid/graphics/Typeface;
    .registers 5

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    invoke-static {v0, p1}, Landroid/provider/Settings$Secure;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_14

    :try_start_e
    invoke-virtual {p0, p2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1
    :try_end_12
    .catch Ljava/lang/RuntimeException; {:try_start_e .. :try_end_12} :catch_13

    goto :goto_14

    :catch_13
    const/4 p1, 0x0

    :cond_14
    :goto_14
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    const/4 p2, 0x0

    if-eqz p0, :cond_1e

    sget-object p0, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    goto :goto_22

    :cond_1e
    invoke-static {p1, p2}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p0

    :goto_22
    invoke-static {p0, p3, p2}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;IZ)Landroid/graphics/Typeface;

    move-result-object p0

    return-object p0
.end method

.method static heading(Landroid/content/Context;Ljava/lang/CharSequence;)Ljava/lang/String;
    .registers 4

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Configuration;->getLocales()Landroid/os/LocaleList;

    move-result-object p0

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/os/LocaleList;->get(I)Ljava/util/Locale;

    move-result-object p0

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "tr"

    invoke-virtual {p0}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_22

    goto :goto_24

    :cond_22
    sget-object p0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    :goto_24
    invoke-virtual {p1, p0}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$new$0(Landroid/app/Activity;Landroid/view/View;)V
    .registers 2

    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    return-void
.end method

.method private radius()F
    .registers 2

    iget-object p0, p0, Lorg/ichthys/abyss/Page;->a:Landroid/app/Activity;

    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const/high16 v0, 0x7f020000

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getDimension(I)F

    move-result p0

    return p0
.end method

.method private ripple()I
    .registers 2

    iget-object p0, p0, Lorg/ichthys/abyss/Page;->a:Landroid/app/Activity;

    const v0, 0x7f010008

    invoke-virtual {p0, v0}, Landroid/app/Activity;->getColor(I)I

    move-result p0

    const v0, 0xffffff

    and-int/2addr p0, v0

    const/high16 v0, 0x1f000000

    or-int/2addr p0, v0

    return p0
.end method

.method static setOrHide(Landroid/widget/TextView;Ljava/lang/CharSequence;)V
    .registers 2

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_c

    const/16 p1, 0x8

    goto :goto_d

    :cond_c
    const/4 p1, 0x0

    :goto_d
    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setVisibility(I)V

    return-void
.end method

.method private tonal()Z
    .registers 2

    iget-object p0, p0, Lorg/ichthys/abyss/Page;->a:Landroid/app/Activity;

    invoke-virtual {p0}, Landroid/app/Activity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string v0, "ichthys_theme_surface"

    invoke-static {p0, v0}, Landroid/provider/Settings$Secure;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "tonal"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method


# virtual methods
.method addToPage(Landroid/view/View;I)V
    .registers 4

    iget-object v0, p0, Lorg/ichthys/abyss/Page;->mCol:Landroid/widget/LinearLayout;

    invoke-virtual {p0, p2}, Lorg/ichthys/abyss/Page;->lp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p0

    invoke-virtual {v0, p1, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method bodyFace(Z)Landroid/graphics/Typeface;
    .registers 2

    if-eqz p1, :cond_5

    iget-object p0, p0, Lorg/ichthys/abyss/Page;->mTextMedium:Landroid/graphics/Typeface;

    return-object p0

    :cond_5
    iget-object p0, p0, Lorg/ichthys/abyss/Page;->mText:Landroid/graphics/Typeface;

    return-object p0
.end method

.method cardDrawable()Landroid/graphics/drawable/Drawable;
    .registers 4

    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    iget-object v1, p0, Lorg/ichthys/abyss/Page;->a:Landroid/app/Activity;

    const v2, 0x7f010003

    invoke-virtual {v1, v2}, Landroid/app/Activity;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    invoke-direct {p0}, Lorg/ichthys/abyss/Page;->radius()F

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    invoke-direct {p0}, Lorg/ichthys/abyss/Page;->tonal()Z

    move-result v1

    if-nez v1, :cond_35

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {p0, v1}, Lorg/ichthys/abyss/Page;->dp(F)I

    move-result v1

    const/4 v2, 0x1

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    iget-object p0, p0, Lorg/ichthys/abyss/Page;->a:Landroid/app/Activity;

    const v2, 0x7f010007

    invoke-virtual {p0, v2}, Landroid/app/Activity;->getColor(I)I

    move-result p0

    invoke-virtual {v0, v1, p0}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    :cond_35
    return-object v0
.end method

.method dp(F)I
    .registers 2

    iget-object p0, p0, Lorg/ichthys/abyss/Page;->a:Landroid/app/Activity;

    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, p0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0
.end method

.method group(I)Lorg/ichthys/abyss/Page$Group;
    .registers 3

    if-nez p1, :cond_4

    const/4 p1, 0x0

    goto :goto_a

    :cond_4
    iget-object v0, p0, Lorg/ichthys/abyss/Page;->a:Landroid/app/Activity;

    invoke-virtual {v0, p1}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object p1

    :goto_a
    invoke-virtual {p0, p1}, Lorg/ichthys/abyss/Page;->group(Ljava/lang/CharSequence;)Lorg/ichthys/abyss/Page$Group;

    move-result-object p0

    return-object p0
.end method

.method group(Ljava/lang/CharSequence;)Lorg/ichthys/abyss/Page$Group;
    .registers 9

    const/4 v0, 0x0

    iput-object v0, p0, Lorg/ichthys/abyss/Page;->mLastTitle:Landroid/widget/TextView;

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-eqz p1, :cond_4e

    iget-object v2, p0, Lorg/ichthys/abyss/Page;->a:Landroid/app/Activity;

    invoke-static {v2, p1}, Lorg/ichthys/abyss/Page;->heading(Landroid/content/Context;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lorg/ichthys/abyss/Page;->a:Landroid/app/Activity;

    const v4, 0x7f040001

    const/16 v5, 0x258

    const-string v6, "ichthys_theme_font_text"

    invoke-static {v3, v6, v4, v5}, Lorg/ichthys/abyss/Page;->face(Landroid/content/Context;Ljava/lang/String;II)Landroid/graphics/Typeface;

    move-result-object v3

    const/high16 v4, 0x41400000    # 12.0f

    const v5, 0x7f010004

    invoke-virtual {p0, v2, v4, v5, v3}, Lorg/ichthys/abyss/Page;->text(Ljava/lang/CharSequence;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v2

    const v3, 0x3da3d70a    # 0.08f

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setLetterSpacing(F)V

    const/high16 v3, 0x41800000    # 16.0f

    invoke-virtual {p0, v3}, Lorg/ichthys/abyss/Page;->dp(F)I

    move-result v4

    invoke-virtual {p0, v3}, Lorg/ichthys/abyss/Page;->dp(F)I

    move-result v3

    invoke-virtual {v2, v4, v0, v3, v0}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setAccessibilityHeading(Z)V

    const/16 v3, 0x1c

    invoke-virtual {p0, v3}, Lorg/ichthys/abyss/Page;->lp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    const/high16 v4, 0x41000000    # 8.0f

    invoke-virtual {p0, v4}, Lorg/ichthys/abyss/Page;->dp(F)I

    move-result v4

    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    iget-object v4, p0, Lorg/ichthys/abyss/Page;->mCol:Landroid/widget/LinearLayout;

    invoke-virtual {v4, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iput-object v2, p0, Lorg/ichthys/abyss/Page;->mLastTitle:Landroid/widget/TextView;

    :cond_4e
    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v3, p0, Lorg/ichthys/abyss/Page;->a:Landroid/app/Activity;

    invoke-direct {v2, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    invoke-virtual {p0}, Lorg/ichthys/abyss/Page;->cardDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->setClipToOutline(Z)V

    iget-object v1, p0, Lorg/ichthys/abyss/Page;->mCol:Landroid/widget/LinearLayout;

    if-nez p1, :cond_68

    const/16 v0, 0x14

    :cond_68
    invoke-virtual {p0, v0}, Lorg/ichthys/abyss/Page;->lp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p1

    invoke-virtual {v1, v2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance p1, Lorg/ichthys/abyss/Page$Group;

    invoke-direct {p1, p0, v2}, Lorg/ichthys/abyss/Page$Group;-><init>(Lorg/ichthys/abyss/Page;Landroid/widget/LinearLayout;)V

    return-object p1
.end method

.method intro(Ljava/lang/CharSequence;)Landroid/widget/TextView;
    .registers 5

    const v0, 0x7f010004

    iget-object v1, p0, Lorg/ichthys/abyss/Page;->mText:Landroid/graphics/Typeface;

    const/high16 v2, 0x41700000    # 15.0f

    invoke-virtual {p0, p1, v2, v0, v1}, Lorg/ichthys/abyss/Page;->text(Ljava/lang/CharSequence;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object p1

    const/high16 v0, 0x40800000    # 4.0f

    invoke-virtual {p0, v0}, Lorg/ichthys/abyss/Page;->dp(F)I

    move-result v1

    const/4 v2, 0x0

    invoke-virtual {p0, v0}, Lorg/ichthys/abyss/Page;->dp(F)I

    move-result v0

    invoke-virtual {p1, v1, v2, v0, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    iget-object v0, p0, Lorg/ichthys/abyss/Page;->mCol:Landroid/widget/LinearLayout;

    const/16 v1, 0x8

    invoke-virtual {p0, v1}, Lorg/ichthys/abyss/Page;->lp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p0

    invoke-virtual {v0, p1, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object p1
.end method

.method lastGroupTitle()Landroid/widget/TextView;
    .registers 1

    iget-object p0, p0, Lorg/ichthys/abyss/Page;->mLastTitle:Landroid/widget/TextView;

    return-object p0
.end method

.method lp(I)Landroid/widget/LinearLayout$LayoutParams;
    .registers 5

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    int-to-float p1, p1

    invoke-virtual {p0, p1}, Lorg/ichthys/abyss/Page;->dp(F)I

    move-result p0

    iput p0, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    return-object v0
.end method

.method onActivityResult(IILandroid/content/Intent;)V
    .registers 6

    iget-object v0, p0, Lorg/ichthys/abyss/Page;->mPending:Landroid/util/SparseIntArray;

    const/4 v1, -0x1

    invoke-virtual {v0, p1, v1}, Landroid/util/SparseIntArray;->get(II)I

    move-result v0

    iget-object v1, p0, Lorg/ichthys/abyss/Page;->mPending:Landroid/util/SparseIntArray;

    invoke-virtual {v1, p1}, Landroid/util/SparseIntArray;->delete(I)V

    iget-object p0, p0, Lorg/ichthys/abyss/Page;->mHandlers:Landroid/util/SparseArray;

    invoke-virtual {p0, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lorg/ichthys/abyss/Page$Result;

    if-eqz p0, :cond_19

    invoke-interface {p0, p2, p3}, Lorg/ichthys/abyss/Page$Result;->onResult(ILandroid/content/Intent;)V

    :cond_19
    return-void
.end method

.method onRefresh(Ljava/lang/Runnable;)V
    .registers 2

    iget-object p0, p0, Lorg/ichthys/abyss/Page;->mRefreshers:Ljava/util/List;

    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method outlineDrawable()Landroid/graphics/drawable/Drawable;
    .registers 6

    const/high16 v0, 0x41b00000    # 22.0f

    invoke-virtual {p0, v0}, Lorg/ichthys/abyss/Page;->dp(F)I

    move-result v0

    int-to-float v0, v0

    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    invoke-virtual {v1, v0}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {p0, v2}, Lorg/ichthys/abyss/Page;->dp(F)I

    move-result v2

    const/4 v3, 0x1

    invoke-static {v3, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    iget-object v3, p0, Lorg/ichthys/abyss/Page;->a:Landroid/app/Activity;

    const v4, 0x7f010006

    invoke-virtual {v3, v4}, Landroid/app/Activity;->getColor(I)I

    move-result v3

    invoke-virtual {v1, v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    invoke-virtual {v2, v0}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const/4 v0, -0x1

    invoke-virtual {v2, v0}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    new-instance v0, Landroid/graphics/drawable/RippleDrawable;

    invoke-direct {p0}, Lorg/ichthys/abyss/Page;->ripple()I

    move-result p0

    invoke-static {p0}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object p0

    invoke-direct {v0, p0, v1, v2}, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    return-object v0
.end method

.method primaryDrawable()Landroid/graphics/drawable/Drawable;
    .registers 5

    const/high16 v0, 0x41e00000    # 28.0f

    invoke-virtual {p0, v0}, Lorg/ichthys/abyss/Page;->dp(F)I

    move-result v0

    int-to-float v0, v0

    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    invoke-virtual {v1, v0}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    iget-object v2, p0, Lorg/ichthys/abyss/Page;->a:Landroid/app/Activity;

    const/high16 v3, 0x7f010000

    invoke-virtual {v2, v3}, Landroid/app/Activity;->getColor(I)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    invoke-virtual {v2, v0}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    iget-object v0, p0, Lorg/ichthys/abyss/Page;->a:Landroid/app/Activity;

    const v3, 0x7f010009

    invoke-virtual {v0, v3}, Landroid/app/Activity;->getColor(I)I

    move-result v0

    invoke-virtual {v2, v0}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    new-instance v0, Landroid/graphics/drawable/StateListDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/StateListDrawable;-><init>()V

    const v3, -0x101009e

    filled-new-array {v3}, [I

    move-result-object v3

    invoke-virtual {v0, v3, v2}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    const/4 v2, 0x0

    new-array v2, v2, [I

    invoke-virtual {v0, v2, v1}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    new-instance v1, Landroid/graphics/drawable/RippleDrawable;

    invoke-direct {p0}, Lorg/ichthys/abyss/Page;->ripple()I

    move-result p0

    invoke-static {p0}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object p0

    const/4 v2, 0x0

    invoke-direct {v1, p0, v0, v2}, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    return-object v1
.end method

.method refresh()V
    .registers 2

    iget-object p0, p0, Lorg/ichthys/abyss/Page;->mRefreshers:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_6
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_16

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    goto :goto_6

    :cond_16
    return-void
.end method

.method registerResult(ILorg/ichthys/abyss/Page$Result;)V
    .registers 3

    iget-object p0, p0, Lorg/ichthys/abyss/Page;->mHandlers:Landroid/util/SparseArray;

    invoke-virtual {p0, p1, p2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    return-void
.end method

.method restoreResults(Landroid/os/Bundle;Ljava/lang/String;)V
    .registers 6

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "abyss.page.pending."

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lorg/ichthys/abyss/Page;->mResultKey:Ljava/lang/String;

    if-nez p1, :cond_13

    goto :goto_38

    :cond_13
    const-string p2, "abyss.page.next"

    const/16 v0, 0x64

    invoke-virtual {p1, p2, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result p2

    iput p2, p0, Lorg/ichthys/abyss/Page;->mNextRequest:I

    iget-object p2, p0, Lorg/ichthys/abyss/Page;->mResultKey:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Bundle;->getIntArray(Ljava/lang/String;)[I

    move-result-object p1

    if-nez p1, :cond_26

    goto :goto_38

    :cond_26
    const/4 p2, 0x0

    :goto_27
    add-int/lit8 v0, p2, 0x1

    array-length v1, p1

    if-ge v0, v1, :cond_38

    iget-object v1, p0, Lorg/ichthys/abyss/Page;->mPending:Landroid/util/SparseIntArray;

    aget v2, p1, p2

    aget v0, p1, v0

    invoke-virtual {v1, v2, v0}, Landroid/util/SparseIntArray;->put(II)V

    add-int/lit8 p2, p2, 0x2

    goto :goto_27

    :cond_38
    :goto_38
    return-void
.end method

.method saveResults(Landroid/os/Bundle;)V
    .registers 6

    iget-object v0, p0, Lorg/ichthys/abyss/Page;->mResultKey:Ljava/lang/String;

    if-nez v0, :cond_5

    return-void

    :cond_5
    const-string v0, "abyss.page.next"

    iget v1, p0, Lorg/ichthys/abyss/Page;->mNextRequest:I

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    iget-object v0, p0, Lorg/ichthys/abyss/Page;->mPending:Landroid/util/SparseIntArray;

    invoke-virtual {v0}, Landroid/util/SparseIntArray;->size()I

    move-result v0

    mul-int/lit8 v0, v0, 0x2

    new-array v0, v0, [I

    const/4 v1, 0x0

    :goto_17
    iget-object v2, p0, Lorg/ichthys/abyss/Page;->mPending:Landroid/util/SparseIntArray;

    invoke-virtual {v2}, Landroid/util/SparseIntArray;->size()I

    move-result v2

    if-ge v1, v2, :cond_36

    mul-int/lit8 v2, v1, 0x2

    iget-object v3, p0, Lorg/ichthys/abyss/Page;->mPending:Landroid/util/SparseIntArray;

    invoke-virtual {v3, v1}, Landroid/util/SparseIntArray;->keyAt(I)I

    move-result v3

    aput v3, v0, v2

    add-int/lit8 v2, v2, 0x1

    iget-object v3, p0, Lorg/ichthys/abyss/Page;->mPending:Landroid/util/SparseIntArray;

    invoke-virtual {v3, v1}, Landroid/util/SparseIntArray;->valueAt(I)I

    move-result v3

    aput v3, v0, v2

    add-int/lit8 v1, v1, 0x1

    goto :goto_17

    :cond_36
    iget-object p0, p0, Lorg/ichthys/abyss/Page;->mResultKey:Ljava/lang/String;

    invoke-virtual {p1, p0, v0}, Landroid/os/Bundle;->putIntArray(Ljava/lang/String;[I)V

    return-void
.end method

.method setProp(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 5

    :try_start_0
    invoke-static {p1, p2}, Landroid/os/SystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p2, p0, Lorg/ichthys/abyss/Page;->mError:Landroid/widget/TextView;

    const/16 v0, 0x8

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setVisibility(I)V
    :try_end_a
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_a} :catch_c

    const/4 p0, 0x1

    return p0

    :catch_c
    move-exception p2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "setprop "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " failed"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "AbyssEntry"

    invoke-static {v0, p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    iget-object p1, p0, Lorg/ichthys/abyss/Page;->mError:Landroid/widget/TextView;

    const p2, 0x7f0400ce

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(I)V

    iget-object p0, p0, Lorg/ichthys/abyss/Page;->mError:Landroid/widget/TextView;

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setVisibility(I)V

    return p1
.end method

.method start(Landroid/content/Intent;)V
    .registers 4

    :try_start_0
    iget-object p0, p0, Lorg/ichthys/abyss/Page;->a:Landroid/app/Activity;

    invoke-virtual {p0, p1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_5
    .catch Landroid/content/ActivityNotFoundException; {:try_start_0 .. :try_end_5} :catch_6

    return-void

    :catch_6
    move-exception p0

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "no activity for "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "AbyssEntry"

    invoke-static {v0, p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method startForResult(Landroid/content/Intent;I)V
    .registers 5

    iget v0, p0, Lorg/ichthys/abyss/Page;->mNextRequest:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lorg/ichthys/abyss/Page;->mNextRequest:I

    iget-object v1, p0, Lorg/ichthys/abyss/Page;->mPending:Landroid/util/SparseIntArray;

    invoke-virtual {v1, v0, p2}, Landroid/util/SparseIntArray;->put(II)V

    :try_start_b
    iget-object p2, p0, Lorg/ichthys/abyss/Page;->a:Landroid/app/Activity;

    invoke-virtual {p2, p1, v0}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_10
    .catch Ljava/lang/RuntimeException; {:try_start_b .. :try_end_10} :catch_11

    return-void

    :catch_11
    move-exception p1

    iget-object p0, p0, Lorg/ichthys/abyss/Page;->mPending:Landroid/util/SparseIntArray;

    invoke-virtual {p0, v0}, Landroid/util/SparseIntArray;->delete(I)V

    throw p1
.end method

.method summary(Ljava/lang/CharSequence;)Landroid/widget/TextView;
    .registers 5

    const v0, 0x7f010004

    iget-object v1, p0, Lorg/ichthys/abyss/Page;->mText:Landroid/graphics/Typeface;

    const/high16 v2, 0x41600000    # 14.0f

    invoke-virtual {p0, p1, v2, v0, v1}, Lorg/ichthys/abyss/Page;->text(Ljava/lang/CharSequence;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object p0

    const/4 p1, 0x0

    const v0, 0x3f8ccccd    # 1.1f

    invoke-virtual {p0, p1, v0}, Landroid/widget/TextView;->setLineSpacing(FF)V

    return-object p0
.end method

.method text(Ljava/lang/CharSequence;FILandroid/graphics/Typeface;)Landroid/widget/TextView;
    .registers 7

    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lorg/ichthys/abyss/Page;->a:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 p1, 0x2

    invoke-virtual {v0, p1, p2}, Landroid/widget/TextView;->setTextSize(IF)V

    if-eqz p3, :cond_19

    iget-object p0, p0, Lorg/ichthys/abyss/Page;->a:Landroid/app/Activity;

    invoke-virtual {p0, p3}, Landroid/app/Activity;->getColor(I)I

    move-result p0

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setTextColor(I)V

    :cond_19
    invoke-virtual {v0, p4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    return-object v0
.end method

.method title(Ljava/lang/CharSequence;)Landroid/widget/TextView;
    .registers 5

    const v0, 0x7f010008

    iget-object v1, p0, Lorg/ichthys/abyss/Page;->mTextMedium:Landroid/graphics/Typeface;

    const/high16 v2, 0x41840000    # 16.5f

    invoke-virtual {p0, p1, v2, v0, v1}, Lorg/ichthys/abyss/Page;->text(Ljava/lang/CharSequence;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object p0

    return-object p0
.end method
