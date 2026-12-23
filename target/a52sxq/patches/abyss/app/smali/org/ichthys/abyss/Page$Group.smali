.class final Lorg/ichthys/abyss/Page$Group;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/ichthys/abyss/Page;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x10
    name = "Group"
.end annotation


# instance fields
.field final card:Landroid/widget/LinearLayout;

.field final synthetic this$0:Lorg/ichthys/abyss/Page;


# direct methods
.method public static synthetic $r8$lambda$1-PlcW5EtVyu-SRT2flYF27S17U(Lorg/ichthys/abyss/Page$Group;[ZLjava/lang/String;Landroid/widget/CompoundButton;Z)V
    .registers 5

    invoke-direct {p0, p1, p2, p3, p4}, Lorg/ichthys/abyss/Page$Group;->lambda$toggle$0([ZLjava/lang/String;Landroid/widget/CompoundButton;Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$IiqzzHexXuZFkKPUPEU53Ikp0mM(Lorg/ichthys/abyss/Page$Group;Lorg/ichthys/abyss/Page$Choice;Landroid/widget/LinearLayout;Landroid/widget/TextView;)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Lorg/ichthys/abyss/Page$Group;->lambda$choice$0(Lorg/ichthys/abyss/Page$Choice;Landroid/widget/LinearLayout;Landroid/widget/TextView;)V

    return-void
.end method

.method public static synthetic $r8$lambda$mibi9zJH3ZtKBrnK81a1QT3z8FA(Lorg/ichthys/abyss/Page$Group;Lorg/ichthys/abyss/Page$Choice;Ljava/lang/String;Ljava/lang/Runnable;Landroid/view/View;)V
    .registers 5

    invoke-direct {p0, p1, p2, p3, p4}, Lorg/ichthys/abyss/Page$Group;->lambda$choice$1(Lorg/ichthys/abyss/Page$Choice;Ljava/lang/String;Ljava/lang/Runnable;Landroid/view/View;)V

    return-void
.end method

.method constructor <init>(Lorg/ichthys/abyss/Page;Landroid/widget/LinearLayout;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0
        }
        names = {
            null,
            null
        }
    .end annotation

    iput-object p1, p0, Lorg/ichthys/abyss/Page$Group;->this$0:Lorg/ichthys/abyss/Page;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lorg/ichthys/abyss/Page$Group;->card:Landroid/widget/LinearLayout;

    return-void
.end method

.method private add(Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;
    .registers 7

    iget-object v0, p0, Lorg/ichthys/abyss/Page$Group;->card:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v0

    const/4 v1, -0x1

    if-lez v0, :cond_4b

    new-instance v0, Landroid/view/View;

    iget-object v2, p0, Lorg/ichthys/abyss/Page$Group;->this$0:Lorg/ichthys/abyss/Page;

    iget-object v2, v2, Lorg/ichthys/abyss/Page;->a:Landroid/app/Activity;

    invoke-direct {v0, v2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    iget-object v2, p0, Lorg/ichthys/abyss/Page$Group;->this$0:Lorg/ichthys/abyss/Page;

    iget-object v2, v2, Lorg/ichthys/abyss/Page;->a:Landroid/app/Activity;

    const v3, 0x7f010007

    invoke-virtual {v2, v3}, Landroid/app/Activity;->getColor(I)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/view/View;->setBackgroundColor(I)V

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v3, p0, Lorg/ichthys/abyss/Page$Group;->this$0:Lorg/ichthys/abyss/Page;

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-virtual {v3, v4}, Lorg/ichthys/abyss/Page;->dp(F)I

    move-result v3

    const/4 v4, 0x1

    invoke-static {v4, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    invoke-direct {v2, v1, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    iget-object v3, p0, Lorg/ichthys/abyss/Page$Group;->this$0:Lorg/ichthys/abyss/Page;

    const/high16 v4, 0x41800000    # 16.0f

    invoke-virtual {v3, v4}, Lorg/ichthys/abyss/Page;->dp(F)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout$LayoutParams;->setMarginStart(I)V

    iget-object v3, p0, Lorg/ichthys/abyss/Page$Group;->this$0:Lorg/ichthys/abyss/Page;

    invoke-virtual {v3, v4}, Lorg/ichthys/abyss/Page;->dp(F)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout$LayoutParams;->setMarginEnd(I)V

    iget-object v3, p0, Lorg/ichthys/abyss/Page$Group;->card:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_4b
    iget-object p0, p0, Lorg/ichthys/abyss/Page$Group;->card:Landroid/widget/LinearLayout;

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x2

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object p1
.end method

.method private clickable(Landroid/view/View;Landroid/view/View$OnClickListener;)V
    .registers 6

    new-instance v0, Landroid/util/TypedValue;

    invoke-direct {v0}, Landroid/util/TypedValue;-><init>()V

    iget-object p0, p0, Lorg/ichthys/abyss/Page$Group;->this$0:Lorg/ichthys/abyss/Page;

    iget-object p0, p0, Lorg/ichthys/abyss/Page;->a:Landroid/app/Activity;

    invoke-virtual {p0}, Landroid/app/Activity;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object p0

    const v1, 0x101030e

    const/4 v2, 0x1

    invoke-virtual {p0, v1, v0, v2}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    iget p0, v0, Landroid/util/TypedValue;->resourceId:I

    invoke-virtual {p1, p0}, Landroid/view/View;->setBackgroundResource(I)V

    invoke-virtual {p1, v2}, Landroid/view/View;->setClickable(Z)V

    invoke-virtual {p1, v2}, Landroid/view/View;->setFocusable(Z)V

    invoke-virtual {p1, p2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private column()Landroid/widget/LinearLayout;
    .registers 7

    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lorg/ichthys/abyss/Page$Group;->this$0:Lorg/ichthys/abyss/Page;

    iget-object v1, v1, Lorg/ichthys/abyss/Page;->a:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    iget-object v1, p0, Lorg/ichthys/abyss/Page$Group;->this$0:Lorg/ichthys/abyss/Page;

    const/high16 v2, 0x41800000    # 16.0f

    invoke-virtual {v1, v2}, Lorg/ichthys/abyss/Page;->dp(F)I

    move-result v1

    iget-object v3, p0, Lorg/ichthys/abyss/Page$Group;->this$0:Lorg/ichthys/abyss/Page;

    const/high16 v4, 0x41600000    # 14.0f

    invoke-virtual {v3, v4}, Lorg/ichthys/abyss/Page;->dp(F)I

    move-result v3

    iget-object v5, p0, Lorg/ichthys/abyss/Page$Group;->this$0:Lorg/ichthys/abyss/Page;

    invoke-virtual {v5, v2}, Lorg/ichthys/abyss/Page;->dp(F)I

    move-result v2

    iget-object p0, p0, Lorg/ichthys/abyss/Page$Group;->this$0:Lorg/ichthys/abyss/Page;

    invoke-virtual {p0, v4}, Lorg/ichthys/abyss/Page;->dp(F)I

    move-result p0

    invoke-virtual {v0, v1, v3, v2, p0}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    return-object v0
.end method

.method private synthetic lambda$choice$0(Lorg/ichthys/abyss/Page$Choice;Landroid/widget/LinearLayout;Landroid/widget/TextView;)V
    .registers 10

    iget-object v0, p1, Lorg/ichthys/abyss/Page$Choice;->prop:Ljava/lang/String;

    const-string v1, ""

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lorg/ichthys/abyss/Page$Choice;->resolve(Ljava/lang/String;)I

    move-result v1

    const/4 v2, 0x0

    move v3, v2

    :goto_e
    invoke-virtual {p2}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v4

    if-ge v3, v4, :cond_37

    invoke-virtual {p2, v3}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/TextView;

    if-ne v3, v1, :cond_1e

    const/4 v5, 0x1

    goto :goto_1f

    :cond_1e
    move v5, v2

    :goto_1f
    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setSelected(Z)V

    if-eqz v5, :cond_2b

    iget-object v5, p0, Lorg/ichthys/abyss/Page$Group;->this$0:Lorg/ichthys/abyss/Page;

    invoke-static {v5}, Lorg/ichthys/abyss/Page;->-$$Nest$fgetmTextMedium(Lorg/ichthys/abyss/Page;)Landroid/graphics/Typeface;

    move-result-object v5

    goto :goto_31

    :cond_2b
    iget-object v5, p0, Lorg/ichthys/abyss/Page$Group;->this$0:Lorg/ichthys/abyss/Page;

    invoke-static {v5}, Lorg/ichthys/abyss/Page;->-$$Nest$fgetmText(Lorg/ichthys/abyss/Page;)Landroid/graphics/Typeface;

    move-result-object v5

    :goto_31
    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_e

    :cond_37
    if-gez v1, :cond_42

    iget-object p0, p0, Lorg/ichthys/abyss/Page$Group;->this$0:Lorg/ichthys/abyss/Page;

    iget-object p0, p0, Lorg/ichthys/abyss/Page;->a:Landroid/app/Activity;

    invoke-virtual {p1, p0, v0}, Lorg/ichthys/abyss/Page$Choice;->otherText(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object p0

    goto :goto_43

    :cond_42
    const/4 p0, 0x0

    :goto_43
    invoke-static {p3, p0}, Lorg/ichthys/abyss/Page;->setOrHide(Landroid/widget/TextView;Ljava/lang/CharSequence;)V

    return-void
.end method

.method private synthetic lambda$choice$1(Lorg/ichthys/abyss/Page$Choice;Ljava/lang/String;Ljava/lang/Runnable;Landroid/view/View;)V
    .registers 5

    iget-object p0, p0, Lorg/ichthys/abyss/Page$Group;->this$0:Lorg/ichthys/abyss/Page;

    iget-object p1, p1, Lorg/ichthys/abyss/Page$Choice;->prop:Ljava/lang/String;

    invoke-virtual {p0, p1, p2}, Lorg/ichthys/abyss/Page;->setProp(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_d

    invoke-interface {p3}, Ljava/lang/Runnable;->run()V

    :cond_d
    return-void
.end method

.method static synthetic lambda$navRow$0(Ljava/lang/Runnable;Landroid/view/View;)V
    .registers 2

    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method static synthetic lambda$navRow$1(Landroid/widget/TextView;Ljava/util/function/Supplier;)V
    .registers 2

    invoke-interface {p1}, Ljava/util/function/Supplier;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p0, p1}, Lorg/ichthys/abyss/Page;->setOrHide(Landroid/widget/TextView;Ljava/lang/CharSequence;)V

    return-void
.end method

.method static synthetic lambda$slider$0(IILjava/lang/String;ILandroid/widget/SeekBar;Landroid/widget/TextView;Ljava/util/function/IntFunction;)V
    .registers 7

    invoke-static {p2, p3}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result p2

    invoke-static {p1, p2}, Ljava/lang/Math;->min(II)I

    move-result p1

    invoke-static {p0, p1}, Ljava/lang/Math;->max(II)I

    move-result p0

    invoke-virtual {p4, p0}, Landroid/widget/SeekBar;->setProgress(I)V

    invoke-interface {p6, p0}, Ljava/util/function/IntFunction;->apply(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/CharSequence;

    invoke-virtual {p5, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private synthetic lambda$toggle$0([ZLjava/lang/String;Landroid/widget/CompoundButton;Z)V
    .registers 7

    const/4 v0, 0x0

    aget-boolean v1, p1, v0

    if-eqz v1, :cond_6

    goto :goto_1e

    :cond_6
    iget-object p0, p0, Lorg/ichthys/abyss/Page$Group;->this$0:Lorg/ichthys/abyss/Page;

    if-eqz p4, :cond_d

    const-string v1, "1"

    goto :goto_f

    :cond_d
    const-string v1, "0"

    :goto_f
    invoke-virtual {p0, p2, v1}, Lorg/ichthys/abyss/Page;->setProp(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_1e

    const/4 p0, 0x1

    aput-boolean p0, p1, v0

    xor-int/2addr p0, p4

    invoke-virtual {p3, p0}, Landroid/widget/CompoundButton;->setChecked(Z)V

    aput-boolean v0, p1, v0

    :cond_1e
    :goto_1e
    return-void
.end method

.method static synthetic lambda$toggle$1(Landroid/widget/Switch;Landroid/view/View;)V
    .registers 2

    invoke-virtual {p0}, Landroid/widget/Switch;->toggle()V

    return-void
.end method

.method static synthetic lambda$toggle$2([ZLandroid/widget/Switch;Ljava/lang/String;Z)V
    .registers 6

    const/4 v0, 0x1

    const/4 v1, 0x0

    aput-boolean v0, p0, v1

    invoke-static {p2, p3}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result p2

    invoke-virtual {p1, p2}, Landroid/widget/Switch;->setChecked(Z)V

    aput-boolean v1, p0, v1

    return-void
.end method

.method private navRow(Ljava/lang/CharSequence;Ljava/util/function/Supplier;Ljava/lang/CharSequence;Ljava/lang/Runnable;)Landroid/widget/LinearLayout;
    .registers 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/CharSequence;",
            "Ljava/util/function/Supplier<",
            "Ljava/lang/CharSequence;",
            ">;",
            "Ljava/lang/CharSequence;",
            "Ljava/lang/Runnable;",
            ")",
            "Landroid/widget/LinearLayout;"
        }
    .end annotation

    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lorg/ichthys/abyss/Page$Group;->this$0:Lorg/ichthys/abyss/Page;

    iget-object v1, v1, Lorg/ichthys/abyss/Page;->a:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x10

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    iget-object v2, p0, Lorg/ichthys/abyss/Page$Group;->this$0:Lorg/ichthys/abyss/Page;

    const/high16 v3, 0x41800000    # 16.0f

    invoke-virtual {v2, v3}, Lorg/ichthys/abyss/Page;->dp(F)I

    move-result v2

    iget-object v3, p0, Lorg/ichthys/abyss/Page$Group;->this$0:Lorg/ichthys/abyss/Page;

    const/high16 v4, 0x41600000    # 14.0f

    invoke-virtual {v3, v4}, Lorg/ichthys/abyss/Page;->dp(F)I

    move-result v3

    iget-object v5, p0, Lorg/ichthys/abyss/Page$Group;->this$0:Lorg/ichthys/abyss/Page;

    const/high16 v6, 0x41400000    # 12.0f

    invoke-virtual {v5, v6}, Lorg/ichthys/abyss/Page;->dp(F)I

    move-result v5

    iget-object v7, p0, Lorg/ichthys/abyss/Page$Group;->this$0:Lorg/ichthys/abyss/Page;

    invoke-virtual {v7, v4}, Lorg/ichthys/abyss/Page;->dp(F)I

    move-result v4

    invoke-virtual {v0, v2, v3, v5, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    iget-object v2, p0, Lorg/ichthys/abyss/Page$Group;->this$0:Lorg/ichthys/abyss/Page;

    const/high16 v3, 0x42800000    # 64.0f

    invoke-virtual {v2, v3}, Lorg/ichthys/abyss/Page;->dp(F)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setMinimumHeight(I)V

    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v3, p0, Lorg/ichthys/abyss/Page$Group;->this$0:Lorg/ichthys/abyss/Page;

    iget-object v3, v3, Lorg/ichthys/abyss/Page;->a:Landroid/app/Activity;

    invoke-direct {v2, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    iget-object v3, p0, Lorg/ichthys/abyss/Page$Group;->this$0:Lorg/ichthys/abyss/Page;

    invoke-virtual {v3, p1}, Lorg/ichthys/abyss/Page;->title(Ljava/lang/CharSequence;)Landroid/widget/TextView;

    move-result-object p1

    invoke-virtual {v2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    iget-object p1, p0, Lorg/ichthys/abyss/Page$Group;->this$0:Lorg/ichthys/abyss/Page;

    const/4 v3, 0x0

    invoke-virtual {p1, v3}, Lorg/ichthys/abyss/Page;->summary(Ljava/lang/CharSequence;)Landroid/widget/TextView;

    move-result-object p1

    iget-object v3, p0, Lorg/ichthys/abyss/Page$Group;->this$0:Lorg/ichthys/abyss/Page;

    const/4 v4, 0x2

    invoke-virtual {v3, v4}, Lorg/ichthys/abyss/Page;->lp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v2, p1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x2

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-direct {v3, v1, v5, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v2, p0, Lorg/ichthys/abyss/Page$Group;->this$0:Lorg/ichthys/abyss/Page;

    const v3, 0x7f010004

    invoke-static {v2}, Lorg/ichthys/abyss/Page;->-$$Nest$fgetmText(Lorg/ichthys/abyss/Page;)Landroid/graphics/Typeface;

    move-result-object v5

    const-string v7, "\u203a"

    const/high16 v8, 0x41d00000    # 26.0f

    invoke-virtual {v2, v7, v8, v3, v5}, Lorg/ichthys/abyss/Page;->text(Ljava/lang/CharSequence;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setImportantForAccessibility(I)V

    iget-object v3, p0, Lorg/ichthys/abyss/Page$Group;->this$0:Lorg/ichthys/abyss/Page;

    invoke-virtual {v3, v6}, Lorg/ichthys/abyss/Page;->dp(F)I

    move-result v3

    iget-object v4, p0, Lorg/ichthys/abyss/Page$Group;->this$0:Lorg/ichthys/abyss/Page;

    const/high16 v5, 0x40800000    # 4.0f

    invoke-virtual {v4, v5}, Lorg/ichthys/abyss/Page;->dp(F)I

    move-result v4

    iget-object v5, p0, Lorg/ichthys/abyss/Page$Group;->this$0:Lorg/ichthys/abyss/Page;

    const/high16 v6, 0x40400000    # 3.0f

    invoke-virtual {v5, v6}, Lorg/ichthys/abyss/Page;->dp(F)I

    move-result v5

    invoke-virtual {v2, v3, v1, v4, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v1, Lorg/ichthys/abyss/Page$Group$$ExternalSyntheticLambda6;

    invoke-direct {v1, p4}, Lorg/ichthys/abyss/Page$Group$$ExternalSyntheticLambda6;-><init>(Ljava/lang/Runnable;)V

    invoke-direct {p0, v0, v1}, Lorg/ichthys/abyss/Page$Group;->clickable(Landroid/view/View;Landroid/view/View$OnClickListener;)V

    if-eqz p2, :cond_b5

    iget-object p3, p0, Lorg/ichthys/abyss/Page$Group;->this$0:Lorg/ichthys/abyss/Page;

    new-instance p4, Lorg/ichthys/abyss/Page$Group$$ExternalSyntheticLambda7;

    invoke-direct {p4, p1, p2}, Lorg/ichthys/abyss/Page$Group$$ExternalSyntheticLambda7;-><init>(Landroid/widget/TextView;Ljava/util/function/Supplier;)V

    invoke-virtual {p3, p4}, Lorg/ichthys/abyss/Page;->onRefresh(Ljava/lang/Runnable;)V

    goto :goto_b8

    :cond_b5
    invoke-static {p1, p3}, Lorg/ichthys/abyss/Page;->setOrHide(Landroid/widget/TextView;Ljava/lang/CharSequence;)V

    :goto_b8
    invoke-direct {p0, v0}, Lorg/ichthys/abyss/Page$Group;->add(Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method choice(IILorg/ichthys/abyss/Page$Choice;)Landroid/widget/LinearLayout;
    .registers 20

    move-object/from16 v0, p0

    move/from16 v1, p2

    move-object/from16 v2, p3

    invoke-direct {v0}, Lorg/ichthys/abyss/Page$Group;->column()Landroid/widget/LinearLayout;

    move-result-object v3

    iget-object v4, v0, Lorg/ichthys/abyss/Page$Group;->this$0:Lorg/ichthys/abyss/Page;

    iget-object v5, v4, Lorg/ichthys/abyss/Page;->a:Landroid/app/Activity;

    move/from16 v6, p1

    invoke-virtual {v5, v6}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Lorg/ichthys/abyss/Page;->title(Ljava/lang/CharSequence;)Landroid/widget/TextView;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    if-eqz v1, :cond_33

    iget-object v4, v0, Lorg/ichthys/abyss/Page$Group;->this$0:Lorg/ichthys/abyss/Page;

    iget-object v5, v4, Lorg/ichthys/abyss/Page;->a:Landroid/app/Activity;

    invoke-virtual {v5, v1}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1}, Lorg/ichthys/abyss/Page;->summary(Ljava/lang/CharSequence;)Landroid/widget/TextView;

    move-result-object v1

    iget-object v4, v0, Lorg/ichthys/abyss/Page$Group;->this$0:Lorg/ichthys/abyss/Page;

    const/4 v5, 0x2

    invoke-virtual {v4, v5}, Lorg/ichthys/abyss/Page;->lp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v3, v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_33
    new-instance v1, Lorg/ichthys/abyss/Page$Segments;

    iget-object v4, v0, Lorg/ichthys/abyss/Page$Group;->this$0:Lorg/ichthys/abyss/Page;

    iget-object v4, v4, Lorg/ichthys/abyss/Page;->a:Landroid/app/Activity;

    iget-object v5, v0, Lorg/ichthys/abyss/Page$Group;->this$0:Lorg/ichthys/abyss/Page;

    invoke-static {v5}, Lorg/ichthys/abyss/Page;->-$$Nest$fgetmTextMedium(Lorg/ichthys/abyss/Page;)Landroid/graphics/Typeface;

    move-result-object v5

    invoke-direct {v1, v4, v5}, Lorg/ichthys/abyss/Page$Segments;-><init>(Landroid/content/Context;Landroid/graphics/Typeface;)V

    const/4 v4, 0x0

    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->setBaselineAligned(Z)V

    iget-object v5, v0, Lorg/ichthys/abyss/Page$Group;->this$0:Lorg/ichthys/abyss/Page;

    const/4 v6, 0x0

    invoke-virtual {v5, v6}, Lorg/ichthys/abyss/Page;->summary(Ljava/lang/CharSequence;)Landroid/widget/TextView;

    move-result-object v5

    const/16 v6, 0x8

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setVisibility(I)V

    new-instance v7, Lorg/ichthys/abyss/Page$Group$$ExternalSyntheticLambda4;

    invoke-direct {v7, v0, v2, v1, v5}, Lorg/ichthys/abyss/Page$Group$$ExternalSyntheticLambda4;-><init>(Lorg/ichthys/abyss/Page$Group;Lorg/ichthys/abyss/Page$Choice;Landroid/widget/LinearLayout;Landroid/widget/TextView;)V

    move v8, v4

    :goto_58
    invoke-virtual {v2}, Lorg/ichthys/abyss/Page$Choice;->size()I

    move-result v9

    if-ge v8, v9, :cond_dc

    iget-object v9, v2, Lorg/ichthys/abyss/Page$Choice;->values:[Ljava/lang/String;

    aget-object v9, v9, v8

    iget-object v10, v0, Lorg/ichthys/abyss/Page$Group;->this$0:Lorg/ichthys/abyss/Page;

    iget-object v11, v10, Lorg/ichthys/abyss/Page;->a:Landroid/app/Activity;

    invoke-virtual {v2, v11, v8}, Lorg/ichthys/abyss/Page$Choice;->label(Landroid/content/Context;I)Ljava/lang/CharSequence;

    move-result-object v11

    iget-object v12, v0, Lorg/ichthys/abyss/Page$Group;->this$0:Lorg/ichthys/abyss/Page;

    invoke-static {v12}, Lorg/ichthys/abyss/Page;->-$$Nest$fgetmText(Lorg/ichthys/abyss/Page;)Landroid/graphics/Typeface;

    move-result-object v12

    const/high16 v13, 0x41600000    # 14.0f

    const v14, 0x7f010008

    invoke-virtual {v10, v11, v13, v14, v12}, Lorg/ichthys/abyss/Page;->text(Ljava/lang/CharSequence;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v10

    const/16 v11, 0x11

    invoke-virtual {v10, v11}, Landroid/widget/TextView;->setGravity(I)V

    iget-object v11, v0, Lorg/ichthys/abyss/Page$Group;->this$0:Lorg/ichthys/abyss/Page;

    const/high16 v12, 0x42300000    # 44.0f

    invoke-virtual {v11, v12}, Lorg/ichthys/abyss/Page;->dp(F)I

    move-result v11

    invoke-virtual {v10, v11}, Landroid/widget/TextView;->setMinHeight(I)V

    iget-object v11, v0, Lorg/ichthys/abyss/Page$Group;->this$0:Lorg/ichthys/abyss/Page;

    const/high16 v12, 0x41000000    # 8.0f

    invoke-virtual {v11, v12}, Lorg/ichthys/abyss/Page;->dp(F)I

    move-result v11

    iget-object v13, v0, Lorg/ichthys/abyss/Page$Group;->this$0:Lorg/ichthys/abyss/Page;

    const/high16 v14, 0x40c00000    # 6.0f

    invoke-virtual {v13, v14}, Lorg/ichthys/abyss/Page;->dp(F)I

    move-result v13

    iget-object v15, v0, Lorg/ichthys/abyss/Page$Group;->this$0:Lorg/ichthys/abyss/Page;

    invoke-virtual {v15, v12}, Lorg/ichthys/abyss/Page;->dp(F)I

    move-result v15

    iget-object v6, v0, Lorg/ichthys/abyss/Page$Group;->this$0:Lorg/ichthys/abyss/Page;

    invoke-virtual {v6, v14}, Lorg/ichthys/abyss/Page;->dp(F)I

    move-result v6

    invoke-virtual {v10, v11, v13, v15, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    iget-object v6, v0, Lorg/ichthys/abyss/Page$Group;->this$0:Lorg/ichthys/abyss/Page;

    invoke-static {v6}, Lorg/ichthys/abyss/Page;->-$$Nest$mchipDrawable(Lorg/ichthys/abyss/Page;)Landroid/graphics/drawable/Drawable;

    move-result-object v6

    invoke-virtual {v10, v6}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/4 v6, 0x1

    invoke-virtual {v10, v6}, Landroid/widget/TextView;->setClickable(Z)V

    invoke-virtual {v10, v6}, Landroid/widget/TextView;->setFocusable(Z)V

    new-instance v6, Lorg/ichthys/abyss/Page$Group$$ExternalSyntheticLambda5;

    invoke-direct {v6, v0, v2, v9, v7}, Lorg/ichthys/abyss/Page$Group$$ExternalSyntheticLambda5;-><init>(Lorg/ichthys/abyss/Page$Group;Lorg/ichthys/abyss/Page$Choice;Ljava/lang/String;Ljava/lang/Runnable;)V

    invoke-virtual {v10, v6}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v9, -0x1

    const/high16 v11, 0x3f800000    # 1.0f

    invoke-direct {v6, v4, v9, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    if-lez v8, :cond_d3

    iget-object v9, v0, Lorg/ichthys/abyss/Page$Group;->this$0:Lorg/ichthys/abyss/Page;

    invoke-virtual {v9, v12}, Lorg/ichthys/abyss/Page;->dp(F)I

    move-result v9

    invoke-virtual {v6, v9}, Landroid/widget/LinearLayout$LayoutParams;->setMarginStart(I)V

    :cond_d3
    invoke-virtual {v1, v10, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v8, v8, 0x1

    const/16 v6, 0x8

    goto/16 :goto_58

    :cond_dc
    iget-object v2, v0, Lorg/ichthys/abyss/Page$Group;->this$0:Lorg/ichthys/abyss/Page;

    const/16 v4, 0xc

    invoke-virtual {v2, v4}, Lorg/ichthys/abyss/Page;->lp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v3, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v1, v0, Lorg/ichthys/abyss/Page$Group;->this$0:Lorg/ichthys/abyss/Page;

    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Lorg/ichthys/abyss/Page;->lp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v3, v5, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v1, v0, Lorg/ichthys/abyss/Page$Group;->this$0:Lorg/ichthys/abyss/Page;

    invoke-virtual {v1, v7}, Lorg/ichthys/abyss/Page;->onRefresh(Ljava/lang/Runnable;)V

    invoke-direct {v0, v3}, Lorg/ichthys/abyss/Page$Group;->add(Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;

    move-result-object v0

    return-object v0
.end method

.method clear()V
    .registers 1

    iget-object p0, p0, Lorg/ichthys/abyss/Page$Group;->card:Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->removeAllViews()V

    return-void
.end method

.method info(II)Landroid/widget/LinearLayout;
    .registers 4

    iget-object v0, p0, Lorg/ichthys/abyss/Page$Group;->this$0:Lorg/ichthys/abyss/Page;

    iget-object v0, v0, Lorg/ichthys/abyss/Page;->a:Landroid/app/Activity;

    invoke-virtual {v0, p2}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lorg/ichthys/abyss/Page$Group;->info(ILjava/lang/CharSequence;)Landroid/widget/LinearLayout;

    move-result-object p0

    return-object p0
.end method

.method info(ILjava/lang/CharSequence;)Landroid/widget/LinearLayout;
    .registers 6

    invoke-direct {p0}, Lorg/ichthys/abyss/Page$Group;->column()Landroid/widget/LinearLayout;

    move-result-object v0

    iget-object v1, p0, Lorg/ichthys/abyss/Page$Group;->this$0:Lorg/ichthys/abyss/Page;

    iget-object v2, v1, Lorg/ichthys/abyss/Page;->a:Landroid/app/Activity;

    invoke-virtual {v2, p1}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Lorg/ichthys/abyss/Page;->title(Ljava/lang/CharSequence;)Landroid/widget/TextView;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    iget-object p1, p0, Lorg/ichthys/abyss/Page$Group;->this$0:Lorg/ichthys/abyss/Page;

    invoke-virtual {p1, p2}, Lorg/ichthys/abyss/Page;->summary(Ljava/lang/CharSequence;)Landroid/widget/TextView;

    move-result-object p1

    iget-object p2, p0, Lorg/ichthys/abyss/Page$Group;->this$0:Lorg/ichthys/abyss/Page;

    const/4 v1, 0x2

    invoke-virtual {p2, v1}, Lorg/ichthys/abyss/Page;->lp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p2

    invoke-virtual {v0, p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-direct {p0, v0}, Lorg/ichthys/abyss/Page$Group;->add(Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;

    move-result-object p0

    return-object p0
.end method

.method link(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/Runnable;)Landroid/widget/LinearLayout;
    .registers 5

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0, p2, p3}, Lorg/ichthys/abyss/Page$Group;->navRow(Ljava/lang/CharSequence;Ljava/util/function/Supplier;Ljava/lang/CharSequence;Ljava/lang/Runnable;)Landroid/widget/LinearLayout;

    move-result-object p0

    return-object p0
.end method

.method nav(ILjava/util/function/Supplier;Ljava/lang/Runnable;)Landroid/widget/LinearLayout;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/function/Supplier<",
            "Ljava/lang/CharSequence;",
            ">;",
            "Ljava/lang/Runnable;",
            ")",
            "Landroid/widget/LinearLayout;"
        }
    .end annotation

    iget-object v0, p0, Lorg/ichthys/abyss/Page$Group;->this$0:Lorg/ichthys/abyss/Page;

    iget-object v0, v0, Lorg/ichthys/abyss/Page;->a:Landroid/app/Activity;

    invoke-virtual {v0, p1}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1, p2, p3}, Lorg/ichthys/abyss/Page$Group;->nav(Ljava/lang/CharSequence;Ljava/util/function/Supplier;Ljava/lang/Runnable;)Landroid/widget/LinearLayout;

    move-result-object p0

    return-object p0
.end method

.method nav(Ljava/lang/CharSequence;Ljava/util/function/Supplier;Ljava/lang/Runnable;)Landroid/widget/LinearLayout;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/CharSequence;",
            "Ljava/util/function/Supplier<",
            "Ljava/lang/CharSequence;",
            ">;",
            "Ljava/lang/Runnable;",
            ")",
            "Landroid/widget/LinearLayout;"
        }
    .end annotation

    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0, p3}, Lorg/ichthys/abyss/Page$Group;->navRow(Ljava/lang/CharSequence;Ljava/util/function/Supplier;Ljava/lang/CharSequence;Ljava/lang/Runnable;)Landroid/widget/LinearLayout;

    move-result-object p0

    return-object p0
.end method

.method paragraph(ILjava/lang/CharSequence;)Landroid/widget/TextView;
    .registers 9

    invoke-direct {p0}, Lorg/ichthys/abyss/Page$Group;->column()Landroid/widget/LinearLayout;

    move-result-object v0

    const/high16 v1, 0x41700000    # 15.0f

    if-eqz p1, :cond_1f

    iget-object v2, p0, Lorg/ichthys/abyss/Page$Group;->this$0:Lorg/ichthys/abyss/Page;

    iget-object v3, v2, Lorg/ichthys/abyss/Page;->a:Landroid/app/Activity;

    invoke-virtual {v3, p1}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lorg/ichthys/abyss/Page$Group;->this$0:Lorg/ichthys/abyss/Page;

    invoke-static {v4}, Lorg/ichthys/abyss/Page;->-$$Nest$fgetmTextMedium(Lorg/ichthys/abyss/Page;)Landroid/graphics/Typeface;

    move-result-object v4

    const/high16 v5, 0x7f010000

    invoke-virtual {v2, v3, v1, v5, v4}, Lorg/ichthys/abyss/Page;->text(Ljava/lang/CharSequence;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :cond_1f
    iget-object v2, p0, Lorg/ichthys/abyss/Page$Group;->this$0:Lorg/ichthys/abyss/Page;

    const v3, 0x7f010008

    invoke-static {v2}, Lorg/ichthys/abyss/Page;->-$$Nest$fgetmText(Lorg/ichthys/abyss/Page;)Landroid/graphics/Typeface;

    move-result-object v4

    invoke-virtual {v2, p2, v1, v3, v4}, Lorg/ichthys/abyss/Page;->text(Ljava/lang/CharSequence;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object p2

    const/4 v1, 0x0

    const v2, 0x3f933333    # 1.15f

    invoke-virtual {p2, v1, v2}, Landroid/widget/TextView;->setLineSpacing(FF)V

    iget-object v1, p0, Lorg/ichthys/abyss/Page$Group;->this$0:Lorg/ichthys/abyss/Page;

    if-nez p1, :cond_39

    const/4 p1, 0x0

    goto :goto_3a

    :cond_39
    const/4 p1, 0x4

    :goto_3a
    invoke-virtual {v1, p1}, Lorg/ichthys/abyss/Page;->lp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p1

    invoke-virtual {v0, p2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-direct {p0, v0}, Lorg/ichthys/abyss/Page$Group;->add(Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;

    return-object p2
.end method

.method slider(ILjava/lang/String;IIILjava/util/function/IntFunction;)Landroid/widget/LinearLayout;
    .registers 20
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/String;",
            "III",
            "Ljava/util/function/IntFunction<",
            "Ljava/lang/CharSequence;",
            ">;)",
            "Landroid/widget/LinearLayout;"
        }
    .end annotation

    invoke-direct {p0}, Lorg/ichthys/abyss/Page$Group;->column()Landroid/widget/LinearLayout;

    move-result-object v1

    iget-object v2, p0, Lorg/ichthys/abyss/Page$Group;->this$0:Lorg/ichthys/abyss/Page;

    iget-object v3, v2, Lorg/ichthys/abyss/Page;->a:Landroid/app/Activity;

    invoke-virtual {v3, p1}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lorg/ichthys/abyss/Page;->title(Ljava/lang/CharSequence;)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    iget-object v2, p0, Lorg/ichthys/abyss/Page$Group;->this$0:Lorg/ichthys/abyss/Page;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Lorg/ichthys/abyss/Page;->summary(Ljava/lang/CharSequence;)Landroid/widget/TextView;

    move-result-object v10

    iget-object v2, p0, Lorg/ichthys/abyss/Page$Group;->this$0:Lorg/ichthys/abyss/Page;

    const/4 v3, 0x2

    invoke-virtual {v2, v3}, Lorg/ichthys/abyss/Page;->lp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v1, v10, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v2, Landroid/widget/SeekBar;

    iget-object v3, p0, Lorg/ichthys/abyss/Page$Group;->this$0:Lorg/ichthys/abyss/Page;

    iget-object v3, v3, Lorg/ichthys/abyss/Page;->a:Landroid/app/Activity;

    invoke-direct {v2, v3}, Landroid/widget/SeekBar;-><init>(Landroid/content/Context;)V

    move/from16 v3, p3

    invoke-virtual {v2, v3}, Landroid/widget/SeekBar;->setMin(I)V

    move/from16 v11, p4

    invoke-virtual {v2, v11}, Landroid/widget/SeekBar;->setMax(I)V

    iget-object v4, p0, Lorg/ichthys/abyss/Page$Group;->this$0:Lorg/ichthys/abyss/Page;

    iget-object v4, v4, Lorg/ichthys/abyss/Page;->a:Landroid/app/Activity;

    invoke-virtual {v4, p1}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/widget/SeekBar;->setContentDescription(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lorg/ichthys/abyss/Page$Group;->this$0:Lorg/ichthys/abyss/Page;

    iget-object v0, v0, Lorg/ichthys/abyss/Page;->a:Landroid/app/Activity;

    const/high16 v4, 0x7f010000

    invoke-virtual {v0, v4}, Landroid/app/Activity;->getColor(I)I

    move-result v0

    invoke-static {v0}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/widget/SeekBar;->setProgressTintList(Landroid/content/res/ColorStateList;)V

    iget-object v0, p0, Lorg/ichthys/abyss/Page$Group;->this$0:Lorg/ichthys/abyss/Page;

    iget-object v0, v0, Lorg/ichthys/abyss/Page;->a:Landroid/app/Activity;

    invoke-virtual {v0, v4}, Landroid/app/Activity;->getColor(I)I

    move-result v0

    invoke-static {v0}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/widget/SeekBar;->setThumbTintList(Landroid/content/res/ColorStateList;)V

    iget-object v0, p0, Lorg/ichthys/abyss/Page$Group;->this$0:Lorg/ichthys/abyss/Page;

    iget-object v0, v0, Lorg/ichthys/abyss/Page;->a:Landroid/app/Activity;

    const v4, 0x7f010009

    invoke-virtual {v0, v4}, Landroid/app/Activity;->getColor(I)I

    move-result v0

    invoke-static {v0}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/widget/SeekBar;->setProgressBackgroundTintList(Landroid/content/res/ColorStateList;)V

    const/4 v0, 0x1

    new-array v8, v0, [Z

    const/4 v0, 0x0

    aput-boolean v0, v8, v0

    new-instance v4, Lorg/ichthys/abyss/Page$Group$1;

    move-object v5, p0

    move-object v9, p2

    move-object/from16 v7, p6

    move-object v6, v10

    invoke-direct/range {v4 .. v9}, Lorg/ichthys/abyss/Page$Group$1;-><init>(Lorg/ichthys/abyss/Page$Group;Landroid/widget/TextView;Ljava/util/function/IntFunction;[ZLjava/lang/String;)V

    invoke-virtual {v2, v4}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    iget-object v4, p0, Lorg/ichthys/abyss/Page$Group;->this$0:Lorg/ichthys/abyss/Page;

    const/16 v5, 0x8

    invoke-virtual {v4, v5}, Lorg/ichthys/abyss/Page;->lp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    iget-object v5, p0, Lorg/ichthys/abyss/Page$Group;->this$0:Lorg/ichthys/abyss/Page;

    const/high16 v6, 0x41400000    # 12.0f

    invoke-virtual {v5, v6}, Lorg/ichthys/abyss/Page;->dp(F)I

    move-result v5

    neg-int v5, v5

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout$LayoutParams;->setMarginStart(I)V

    iget-object v5, p0, Lorg/ichthys/abyss/Page$Group;->this$0:Lorg/ichthys/abyss/Page;

    invoke-virtual {v5, v6}, Lorg/ichthys/abyss/Page;->dp(F)I

    move-result v5

    neg-int v5, v5

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout$LayoutParams;->setMarginEnd(I)V

    invoke-virtual {v1, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v12, p0, Lorg/ichthys/abyss/Page$Group;->this$0:Lorg/ichthys/abyss/Page;

    new-instance v4, Lorg/ichthys/abyss/Page$Group$$ExternalSyntheticLambda0;

    move-object v7, p2

    move/from16 v8, p5

    move-object v9, v2

    move v5, v3

    move v6, v11

    move-object/from16 v11, p6

    invoke-direct/range {v4 .. v11}, Lorg/ichthys/abyss/Page$Group$$ExternalSyntheticLambda0;-><init>(IILjava/lang/String;ILandroid/widget/SeekBar;Landroid/widget/TextView;Ljava/util/function/IntFunction;)V

    invoke-virtual {v12, v4}, Lorg/ichthys/abyss/Page;->onRefresh(Ljava/lang/Runnable;)V

    invoke-direct {p0, v1}, Lorg/ichthys/abyss/Page$Group;->add(Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;

    move-result-object p0

    return-object p0
.end method

.method toggle(IILjava/lang/String;ZZ)Landroid/widget/LinearLayout;
    .registers 14

    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lorg/ichthys/abyss/Page$Group;->this$0:Lorg/ichthys/abyss/Page;

    iget-object v1, v1, Lorg/ichthys/abyss/Page;->a:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x10

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    iget-object v2, p0, Lorg/ichthys/abyss/Page$Group;->this$0:Lorg/ichthys/abyss/Page;

    const/high16 v3, 0x41800000    # 16.0f

    invoke-virtual {v2, v3}, Lorg/ichthys/abyss/Page;->dp(F)I

    move-result v2

    iget-object v4, p0, Lorg/ichthys/abyss/Page$Group;->this$0:Lorg/ichthys/abyss/Page;

    const/high16 v5, 0x41600000    # 14.0f

    invoke-virtual {v4, v5}, Lorg/ichthys/abyss/Page;->dp(F)I

    move-result v4

    iget-object v6, p0, Lorg/ichthys/abyss/Page$Group;->this$0:Lorg/ichthys/abyss/Page;

    invoke-virtual {v6, v3}, Lorg/ichthys/abyss/Page;->dp(F)I

    move-result v6

    iget-object v7, p0, Lorg/ichthys/abyss/Page$Group;->this$0:Lorg/ichthys/abyss/Page;

    invoke-virtual {v7, v5}, Lorg/ichthys/abyss/Page;->dp(F)I

    move-result v5

    invoke-virtual {v0, v2, v4, v6, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v4, p0, Lorg/ichthys/abyss/Page$Group;->this$0:Lorg/ichthys/abyss/Page;

    iget-object v4, v4, Lorg/ichthys/abyss/Page;->a:Landroid/app/Activity;

    invoke-direct {v2, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v4, 0x1

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    iget-object v5, p0, Lorg/ichthys/abyss/Page$Group;->this$0:Lorg/ichthys/abyss/Page;

    iget-object v6, v5, Lorg/ichthys/abyss/Page;->a:Landroid/app/Activity;

    invoke-virtual {v6, p1}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Lorg/ichthys/abyss/Page;->title(Ljava/lang/CharSequence;)Landroid/widget/TextView;

    move-result-object v5

    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    if-eqz p2, :cond_75

    iget-object v5, p0, Lorg/ichthys/abyss/Page$Group;->this$0:Lorg/ichthys/abyss/Page;

    iget-object v6, v5, Lorg/ichthys/abyss/Page;->a:Landroid/app/Activity;

    invoke-virtual {v6, p2}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v5, p2}, Lorg/ichthys/abyss/Page;->summary(Ljava/lang/CharSequence;)Landroid/widget/TextView;

    move-result-object p2

    if-eqz p5, :cond_6b

    iget-object p5, p0, Lorg/ichthys/abyss/Page$Group;->this$0:Lorg/ichthys/abyss/Page;

    iget-object p5, p5, Lorg/ichthys/abyss/Page;->a:Landroid/app/Activity;

    const v5, 0x7f01000a

    invoke-virtual {p5, v5}, Landroid/app/Activity;->getColor(I)I

    move-result p5

    invoke-virtual {p2, p5}, Landroid/widget/TextView;->setTextColor(I)V

    :cond_6b
    iget-object p5, p0, Lorg/ichthys/abyss/Page$Group;->this$0:Lorg/ichthys/abyss/Page;

    const/4 v5, 0x2

    invoke-virtual {p5, v5}, Lorg/ichthys/abyss/Page;->lp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p5

    invoke-virtual {v2, p2, p5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_75
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p5, -0x2

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-direct {p2, v1, p5, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v2, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance p2, Landroid/widget/Switch;

    iget-object p5, p0, Lorg/ichthys/abyss/Page$Group;->this$0:Lorg/ichthys/abyss/Page;

    iget-object p5, p5, Lorg/ichthys/abyss/Page;->a:Landroid/app/Activity;

    invoke-direct {p2, p5}, Landroid/widget/Switch;-><init>(Landroid/content/Context;)V

    iget-object p5, p0, Lorg/ichthys/abyss/Page$Group;->this$0:Lorg/ichthys/abyss/Page;

    invoke-virtual {p5, v3}, Lorg/ichthys/abyss/Page;->dp(F)I

    move-result p5

    invoke-virtual {p2, p5, v1, v1, v1}, Landroid/widget/Switch;->setPadding(IIII)V

    iget-object p5, p0, Lorg/ichthys/abyss/Page$Group;->this$0:Lorg/ichthys/abyss/Page;

    iget-object p5, p5, Lorg/ichthys/abyss/Page;->a:Landroid/app/Activity;

    invoke-virtual {p5, p1}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/widget/Switch;->setContentDescription(Ljava/lang/CharSequence;)V

    invoke-virtual {v0, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-array p1, v4, [Z

    aput-boolean v1, p1, v1

    new-instance p5, Lorg/ichthys/abyss/Page$Group$$ExternalSyntheticLambda1;

    invoke-direct {p5, p0, p1, p3}, Lorg/ichthys/abyss/Page$Group$$ExternalSyntheticLambda1;-><init>(Lorg/ichthys/abyss/Page$Group;[ZLjava/lang/String;)V

    invoke-virtual {p2, p5}, Landroid/widget/Switch;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    new-instance p5, Lorg/ichthys/abyss/Page$Group$$ExternalSyntheticLambda2;

    invoke-direct {p5, p2}, Lorg/ichthys/abyss/Page$Group$$ExternalSyntheticLambda2;-><init>(Landroid/widget/Switch;)V

    invoke-direct {p0, v0, p5}, Lorg/ichthys/abyss/Page$Group;->clickable(Landroid/view/View;Landroid/view/View$OnClickListener;)V

    iget-object p5, p0, Lorg/ichthys/abyss/Page$Group;->this$0:Lorg/ichthys/abyss/Page;

    new-instance v1, Lorg/ichthys/abyss/Page$Group$$ExternalSyntheticLambda3;

    invoke-direct {v1, p1, p2, p3, p4}, Lorg/ichthys/abyss/Page$Group$$ExternalSyntheticLambda3;-><init>([ZLandroid/widget/Switch;Ljava/lang/String;Z)V

    invoke-virtual {p5, v1}, Lorg/ichthys/abyss/Page;->onRefresh(Ljava/lang/Runnable;)V

    invoke-direct {p0, v0}, Lorg/ichthys/abyss/Page$Group;->add(Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;

    move-result-object p0

    return-object p0
.end method

.method view(Landroid/view/View;)Landroid/widget/LinearLayout;
    .registers 5

    invoke-direct {p0}, Lorg/ichthys/abyss/Page$Group;->column()Landroid/widget/LinearLayout;

    move-result-object v0

    iget-object v1, p0, Lorg/ichthys/abyss/Page$Group;->this$0:Lorg/ichthys/abyss/Page;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lorg/ichthys/abyss/Page;->lp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-direct {p0, v0}, Lorg/ichthys/abyss/Page$Group;->add(Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;

    move-result-object p0

    return-object p0
.end method
