.class final Lorg/ichthys/abyss/ModuleUi;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/ichthys/abyss/ModuleUi$HoldToApprove;,
        Lorg/ichthys/abyss/ModuleUi$SettingsForm;
    }
.end annotation


# direct methods
.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static body(Landroid/view/ViewGroup;Ljava/lang/CharSequence;)Landroid/widget/TextView;
    .registers 4

    const v0, 0x7f050001

    const/4 v1, 0x6

    invoke-static {p0, v0, p1, v1}, Lorg/ichthys/abyss/ModuleUi;->text(Landroid/view/ViewGroup;ILjava/lang/CharSequence;I)Landroid/widget/TextView;

    move-result-object p0

    return-object p0
.end method

.method static button(Landroid/view/ViewGroup;Ljava/lang/CharSequence;Landroid/view/View$OnClickListener;I)Landroid/widget/Button;
    .registers 9

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v0

    new-instance v1, Landroid/widget/Button;

    const/4 v2, 0x0

    const v3, 0x7f050002

    const/4 v4, 0x0

    invoke-direct {v1, v0, v4, v2, v3}, Landroid/widget/Button;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    invoke-virtual {v1, p1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v1, p2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-static {v0, p3}, Lorg/ichthys/abyss/ModuleUi;->lp(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p1

    invoke-virtual {p0, v1, p1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v1
.end method

.method static card(Landroid/view/ViewGroup;)Landroid/widget/LinearLayout;
    .registers 6

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v0

    new-instance v1, Landroid/widget/LinearLayout;

    const v2, 0x7f050003

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-direct {v1, v0, v3, v4, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const v2, 0x7f030004

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setBackgroundResource(I)V

    const/high16 v2, 0x41800000    # 16.0f

    invoke-static {v0, v2}, Lorg/ichthys/abyss/ModuleUi;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-virtual {v1, v2, v2, v2, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    invoke-static {v0, v4}, Lorg/ichthys/abyss/ModuleUi;->lp(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {p0, v1, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v1
.end method

.method static dim(Landroid/view/ViewGroup;Ljava/lang/CharSequence;)Landroid/widget/TextView;
    .registers 4

    const v0, 0x7f050006

    const/4 v1, 0x6

    invoke-static {p0, v0, p1, v1}, Lorg/ichthys/abyss/ModuleUi;->text(Landroid/view/ViewGroup;ILjava/lang/CharSequence;I)Landroid/widget/TextView;

    move-result-object p0

    return-object p0
.end method

.method static dp(Landroid/content/Context;F)I
    .registers 3

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    const/4 v0, 0x1

    invoke-static {v0, p1, p0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p0

    float-to-int p0, p0

    return p0
.end method

.method static hold(Landroid/view/ViewGroup;Ljava/lang/CharSequence;Lorg/ichthys/abyss/ModuleUi$HoldToApprove$Done;)Lorg/ichthys/abyss/ModuleUi$HoldToApprove;
    .registers 5

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v0

    new-instance v1, Lorg/ichthys/abyss/ModuleUi$HoldToApprove;

    invoke-direct {v1, v0, p1, p2}, Lorg/ichthys/abyss/ModuleUi$HoldToApprove;-><init>(Landroid/content/Context;Ljava/lang/CharSequence;Lorg/ichthys/abyss/ModuleUi$HoldToApprove$Done;)V

    const/16 p1, 0x12

    invoke-static {v0, p1}, Lorg/ichthys/abyss/ModuleUi;->lp(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p1

    const/high16 p2, 0x42800000    # 64.0f

    invoke-static {v0, p2}, Lorg/ichthys/abyss/ModuleUi;->dp(Landroid/content/Context;F)I

    move-result p2

    invoke-virtual {v1, p2}, Lorg/ichthys/abyss/ModuleUi$HoldToApprove;->setMinHeight(I)V

    invoke-virtual {p0, v1, p1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v1
.end method

.method static lp(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;
    .registers 5

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    int-to-float p1, p1

    invoke-static {p0, p1}, Lorg/ichthys/abyss/ModuleUi;->dp(Landroid/content/Context;F)I

    move-result p0

    iput p0, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    return-object v0
.end method

.method static page(Landroid/app/Activity;Z)Landroid/widget/LinearLayout;
    .registers 7

    if-eqz p1, :cond_b

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/16 v0, 0x2000

    invoke-virtual {p1, v0}, Landroid/view/Window;->addFlags(I)V

    :cond_b
    new-instance p1, Landroid/widget/ScrollView;

    invoke-direct {p1, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    const v0, 0x7f010002

    invoke-virtual {p0, v0}, Landroid/app/Activity;->getColor(I)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/ScrollView;->setBackgroundColor(I)V

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroid/widget/ScrollView;->setFitsSystemWindows(Z)V

    invoke-virtual {p1, v0}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v0, 0x41a00000    # 20.0f

    invoke-static {p0, v0}, Lorg/ichthys/abyss/ModuleUi;->dp(Landroid/content/Context;F)I

    move-result v2

    const/high16 v3, 0x41e00000    # 28.0f

    invoke-static {p0, v3}, Lorg/ichthys/abyss/ModuleUi;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-static {p0, v0}, Lorg/ichthys/abyss/ModuleUi;->dp(Landroid/content/Context;F)I

    move-result v0

    const/high16 v4, 0x42200000    # 40.0f

    invoke-static {p0, v4}, Lorg/ichthys/abyss/ModuleUi;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-virtual {v1, v2, v3, v0, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    new-instance v0, Landroid/view/ViewGroup$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, -0x2

    invoke-direct {v0, v2, v3}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v1, v0}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {p0, p1}, Landroid/app/Activity;->setContentView(Landroid/view/View;)V

    return-object v1
.end method

.method static row(Landroid/view/ViewGroup;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Landroid/view/View$OnClickListener;)Landroid/widget/LinearLayout;
    .registers 11

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v0

    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const v3, 0x7f030005

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setBackgroundResource(I)V

    const/high16 v3, 0x40800000    # 4.0f

    invoke-static {v0, v3}, Lorg/ichthys/abyss/ModuleUi;->dp(Landroid/content/Context;F)I

    move-result v4

    const/high16 v5, 0x41400000    # 12.0f

    invoke-static {v0, v5}, Lorg/ichthys/abyss/ModuleUi;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-static {v0, v3}, Lorg/ichthys/abyss/ModuleUi;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-static {v0, v5}, Lorg/ichthys/abyss/ModuleUi;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-virtual {v1, v4, v6, v3, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setClickable(Z)V

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setFocusable(Z)V

    invoke-virtual {v1, p3}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p3, 0x7f050007

    const/4 v2, 0x0

    invoke-static {v1, p3, p1, v2}, Lorg/ichthys/abyss/ModuleUi;->text(Landroid/view/ViewGroup;ILjava/lang/CharSequence;I)Landroid/widget/TextView;

    if-eqz p2, :cond_46

    invoke-static {v1, p2}, Lorg/ichthys/abyss/ModuleUi;->dim(Landroid/view/ViewGroup;Ljava/lang/CharSequence;)Landroid/widget/TextView;

    move-result-object p1

    const/4 p2, 0x2

    const/high16 p3, 0x41500000    # 13.0f

    invoke-virtual {p1, p2, p3}, Landroid/widget/TextView;->setTextSize(IF)V

    :cond_46
    invoke-static {v0, v2}, Lorg/ichthys/abyss/ModuleUi;->lp(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p1

    invoke-virtual {p0, v1, p1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v1
.end method

.method static section(Landroid/view/ViewGroup;Ljava/lang/CharSequence;)Landroid/widget/TextView;
    .registers 4

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, p1}, Lorg/ichthys/abyss/Page;->heading(Landroid/content/Context;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    const/16 v0, 0x1c

    const v1, 0x7f050008

    invoke-static {p0, v1, p1, v0}, Lorg/ichthys/abyss/ModuleUi;->text(Landroid/view/ViewGroup;ILjava/lang/CharSequence;I)Landroid/widget/TextView;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p0

    const/high16 v1, 0x41200000    # 10.0f

    invoke-static {p0, v1}, Lorg/ichthys/abyss/ModuleUi;->dp(Landroid/content/Context;F)I

    move-result p0

    iput p0, v0, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    return-object p1
.end method

.method static text(Landroid/view/ViewGroup;ILjava/lang/CharSequence;I)Landroid/widget/TextView;
    .registers 8

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v0

    new-instance v1, Landroid/widget/TextView;

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-direct {v1, v0, v2, v3, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    invoke-virtual {v1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-static {v0, p3}, Lorg/ichthys/abyss/ModuleUi;->lp(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p1

    invoke-virtual {p0, v1, p1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v1
.end method

.method static title(Landroid/view/ViewGroup;Ljava/lang/CharSequence;)Landroid/widget/TextView;
    .registers 4

    const v0, 0x7f050007

    const/4 v1, 0x0

    invoke-static {p0, v0, p1, v1}, Lorg/ichthys/abyss/ModuleUi;->text(Landroid/view/ViewGroup;ILjava/lang/CharSequence;I)Landroid/widget/TextView;

    move-result-object p0

    const/4 p1, 0x2

    const/high16 v0, 0x42000000    # 32.0f

    invoke-virtual {p0, p1, v0}, Landroid/widget/TextView;->setTextSize(IF)V

    return-object p0
.end method

.method static warn(Landroid/view/ViewGroup;Ljava/lang/CharSequence;)Landroid/widget/TextView;
    .registers 3

    invoke-static {p0, p1}, Lorg/ichthys/abyss/ModuleUi;->dim(Landroid/view/ViewGroup;Ljava/lang/CharSequence;)Landroid/widget/TextView;

    move-result-object p1

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p0

    const v0, 0x7f01000a

    invoke-virtual {p0, v0}, Landroid/content/Context;->getColor(I)I

    move-result p0

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setTextColor(I)V

    return-object p1
.end method
