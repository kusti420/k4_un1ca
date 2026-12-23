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

.method static synthetic lambda$words$0(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    .registers 3

    invoke-static {p0, p1, p2}, Lorg/ichthys/abyss/ModuleUi;->say(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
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

.method private static say(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    .registers 5

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/4 v1, -0x1

    sparse-switch v0, :sswitch_data_1cc

    goto/16 :goto_11a

    :sswitch_d
    const-string v0, "%1$s: pick at least %2$s"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_17

    goto/16 :goto_11a

    :cond_17
    const/16 v1, 0x14

    goto/16 :goto_11a

    :sswitch_1b
    const-string v0, "Network: only %1$s, on the internet. Links it hands back must point to the same address."

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_25

    goto/16 :goto_11a

    :cond_25
    const/16 v1, 0x13

    goto/16 :goto_11a

    :sswitch_29
    const-string v0, "%1$s doesn\'t look right"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_33

    goto/16 :goto_11a

    :cond_33
    const/16 v1, 0x12

    goto/16 :goto_11a

    :sswitch_37
    const-string v0, "Saves the song you hear when you press Volume Down + Power (to Captures)."

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_41

    goto/16 :goto_11a

    :cond_41
    const/16 v1, 0x11

    goto/16 :goto_11a

    :sswitch_45
    const-string v0, "%1$s must be a list of choices"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4f

    goto/16 :goto_11a

    :cond_4f
    const/16 v1, 0x10

    goto/16 :goto_11a

    :sswitch_53
    const-string v0, "Network: only %1$s, on your home network. Links it hands back must point to the same address."

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5d

    goto/16 :goto_11a

    :cond_5d
    const/16 v1, 0xf

    goto/16 :goto_11a

    :sswitch_61
    const-string v0, "Runs no code of its own: Abyss draws its screens and plays its audio. It can\'t read your files, other modules or your keys."

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_6b

    goto/16 :goto_11a

    :cond_6b
    const/16 v1, 0xe

    goto/16 :goto_11a

    :sswitch_6f
    const-string v0, "%1$s: not one of the choices"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_79

    goto/16 :goto_11a

    :cond_79
    const/16 v1, 0xd

    goto/16 :goto_11a

    :sswitch_7d
    const-string v0, "Wi-Fi in Abyss the whole time it plays: a live stream keeps Wi-Fi on, so it uses more battery than music on the phone."

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_87

    goto/16 :goto_11a

    :cond_87
    const/16 v1, 0xc

    goto/16 :goto_11a

    :sswitch_8b
    const-string v0, "%1$s must be %2$s to %3$s %4$s"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_95

    goto/16 :goto_11a

    :cond_95
    const/16 v1, 0xb

    goto/16 :goto_11a

    :sswitch_99
    const-string v0, "%1$s: %2$s to %3$s characters"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_a3

    goto/16 :goto_11a

    :cond_a3
    const/16 v1, 0xa

    goto/16 :goto_11a

    :sswitch_a7
    const-string v0, "%1$s must be a whole number"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_b1

    goto/16 :goto_11a

    :cond_b1
    const/16 v1, 0x9

    goto/16 :goto_11a

    :sswitch_b5
    const-string v0, "%1$s must be text"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_bf

    goto/16 :goto_11a

    :cond_bf
    const/16 v1, 0x8

    goto/16 :goto_11a

    :sswitch_c3
    const-string v0, "Plays audio through your headphones."

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_cc

    goto :goto_11a

    :cond_cc
    const/4 v1, 0x7

    goto :goto_11a

    :sswitch_ce
    const-string v0, "%1$s: pick at most %2$s"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_d7

    goto :goto_11a

    :cond_d7
    const/4 v1, 0x6

    goto :goto_11a

    :sswitch_d9
    const-string v0, "%1$s must be on or off"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_e2

    goto :goto_11a

    :cond_e2
    const/4 v1, 0x5

    goto :goto_11a

    :sswitch_e4
    const-string v0, "Wi-Fi in Abyss for a moment when you open one of its lists."

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_ed

    goto :goto_11a

    :cond_ed
    const/4 v1, 0x4

    goto :goto_11a

    :sswitch_ef
    const-string v0, "Wi-Fi in Abyss while it plays: a short burst every so often (15 seconds to a few minutes), not all the time."

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_f8

    goto :goto_11a

    :cond_f8
    const/4 v1, 0x3

    goto :goto_11a

    :sswitch_fa
    const-string v0, "%1$s must be a number"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_103

    goto :goto_11a

    :cond_103
    const/4 v1, 0x2

    goto :goto_11a

    :sswitch_105
    const-string v0, "%1$s is needed"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_10e

    goto :goto_11a

    :cond_10e
    const/4 v1, 0x1

    goto :goto_11a

    :sswitch_110
    const-string v0, "%1$s must be %2$s to %3$s"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_119

    goto :goto_11a

    :cond_119
    const/4 v1, 0x0

    :goto_11a
    packed-switch v1, :pswitch_data_222

    sget-object p0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-static {p0, p1, p2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :pswitch_124
    const p1, 0x7f040156

    invoke-virtual {p0, p1, p2}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :pswitch_12c
    const p1, 0x7f040151

    invoke-virtual {p0, p1, p2}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :pswitch_134
    const p1, 0x7f04014e

    invoke-virtual {p0, p1, p2}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :pswitch_13c
    const p1, 0x7f040148

    invoke-virtual {p0, p1, p2}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :pswitch_144
    const p1, 0x7f04014a

    invoke-virtual {p0, p1, p2}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :pswitch_14c
    const p1, 0x7f040152

    invoke-virtual {p0, p1, p2}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :pswitch_154
    const p1, 0x7f040157

    invoke-virtual {p0, p1, p2}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :pswitch_15c
    const p1, 0x7f040149

    invoke-virtual {p0, p1, p2}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :pswitch_164
    const p1, 0x7f04014b

    invoke-virtual {p0, p1, p2}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :pswitch_16c
    const p1, 0x7f040159

    invoke-virtual {p0, p1, p2}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :pswitch_174
    const p1, 0x7f04014c

    invoke-virtual {p0, p1, p2}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :pswitch_17c
    const p1, 0x7f04015b

    invoke-virtual {p0, p1, p2}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :pswitch_184
    const p1, 0x7f04015a

    invoke-virtual {p0, p1, p2}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :pswitch_18c
    const p1, 0x7f04014f

    invoke-virtual {p0, p1, p2}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :pswitch_194
    const p1, 0x7f040155

    invoke-virtual {p0, p1, p2}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :pswitch_19c
    const p1, 0x7f040154

    invoke-virtual {p0, p1, p2}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :pswitch_1a4
    const p1, 0x7f04014d

    invoke-virtual {p0, p1, p2}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :pswitch_1ac
    const p1, 0x7f040147

    invoke-virtual {p0, p1, p2}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :pswitch_1b4
    const p1, 0x7f040153

    invoke-virtual {p0, p1, p2}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :pswitch_1bc
    const p1, 0x7f040150

    invoke-virtual {p0, p1, p2}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :pswitch_1c4
    const p1, 0x7f040158

    invoke-virtual {p0, p1, p2}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :sswitch_data_1cc
    .sparse-switch
        -0x60091037 -> :sswitch_110
        -0x5a840bfa -> :sswitch_105
        -0x4811fd6d -> :sswitch_fa
        -0x34614d19 -> :sswitch_ef
        -0x25a7f6f8 -> :sswitch_e4
        -0x200e7a38 -> :sswitch_d9
        -0x2004ca16 -> :sswitch_ce
        -0x18e5189e -> :sswitch_c3
        -0x16e5eea8 -> :sswitch_b5
        -0xc6ca264 -> :sswitch_a7
        0xf73452b -> :sswitch_99
        0x18d90fb5 -> :sswitch_8b
        0x1cd6a12d -> :sswitch_7d
        0x212ab502 -> :sswitch_6f
        0x244393cc -> :sswitch_61
        0x2f8e889e -> :sswitch_53
        0x420b5e61 -> :sswitch_45
        0x43e95e3c -> :sswitch_37
        0x58f694fe -> :sswitch_29
        0x5af06f24 -> :sswitch_1b
        0x6cc53e82 -> :sswitch_d
    .end sparse-switch

    :pswitch_data_222
    .packed-switch 0x0
        :pswitch_1c4
        :pswitch_1bc
        :pswitch_1b4
        :pswitch_1ac
        :pswitch_1a4
        :pswitch_19c
        :pswitch_194
        :pswitch_18c
        :pswitch_184
        :pswitch_17c
        :pswitch_174
        :pswitch_16c
        :pswitch_164
        :pswitch_15c
        :pswitch_154
        :pswitch_14c
        :pswitch_144
        :pswitch_13c
        :pswitch_134
        :pswitch_12c
        :pswitch_124
    .end packed-switch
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

.method static words(Landroid/content/Context;)Lorg/ichthys/abyss/ModuleSpec$Words;
    .registers 2

    new-instance v0, Lorg/ichthys/abyss/ModuleUi$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lorg/ichthys/abyss/ModuleUi$$ExternalSyntheticLambda0;-><init>(Landroid/content/Context;)V

    return-object v0
.end method
