.class final Lorg/ichthys/abyss/ComingNext;
.super Ljava/lang/Object;


# direct methods
.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static add(Lorg/ichthys/abyss/Page;Lorg/ichthys/abyss/Page$Group;ILjava/lang/String;III)V
    .registers 10

    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lorg/ichthys/abyss/Page;->a:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    iget-object v2, p0, Lorg/ichthys/abyss/Page;->a:Landroid/app/Activity;

    invoke-virtual {v2, p2}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p2}, Lorg/ichthys/abyss/Page;->title(Ljava/lang/CharSequence;)Landroid/widget/TextView;

    move-result-object p2

    invoke-virtual {v0, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    iget-object p2, p0, Lorg/ichthys/abyss/Page;->a:Landroid/app/Activity;

    const v2, 0x7f040040

    filled-new-array {p3}, [Ljava/lang/Object;

    move-result-object p3

    invoke-virtual {p2, v2, p3}, Landroid/app/Activity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p2}, Lorg/ichthys/abyss/Page;->summary(Ljava/lang/CharSequence;)Landroid/widget/TextView;

    move-result-object p2

    iget-object p3, p0, Lorg/ichthys/abyss/Page;->a:Landroid/app/Activity;

    const v2, 0x7f01000a

    invoke-virtual {p3, v2}, Landroid/app/Activity;->getColor(I)I

    move-result p3

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 p3, 0x2

    invoke-virtual {p0, p3}, Lorg/ichthys/abyss/Page;->lp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p3

    invoke-virtual {v0, p2, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object p2, p0, Lorg/ichthys/abyss/Page;->a:Landroid/app/Activity;

    invoke-virtual {p2, p4}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p2}, Lorg/ichthys/abyss/Page;->summary(Ljava/lang/CharSequence;)Landroid/widget/TextView;

    move-result-object p2

    const/4 p3, 0x6

    invoke-virtual {p0, p3}, Lorg/ichthys/abyss/Page;->lp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p3

    invoke-virtual {v0, p2, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object p2, p0, Lorg/ichthys/abyss/Page;->a:Landroid/app/Activity;

    invoke-virtual {p2, p5}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p2}, Lorg/ichthys/abyss/Page;->summary(Ljava/lang/CharSequence;)Landroid/widget/TextView;

    move-result-object p2

    const/16 p3, 0x8

    invoke-virtual {p0, p3}, Lorg/ichthys/abyss/Page;->lp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p3

    invoke-virtual {v0, p2, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {p1, v0}, Lorg/ichthys/abyss/Page$Group;->view(Landroid/view/View;)Landroid/widget/LinearLayout;

    iget-object p1, p0, Lorg/ichthys/abyss/Page;->a:Landroid/app/Activity;

    const p3, 0x7f04004a

    invoke-virtual {p1, p3}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p3

    if-eqz p3, :cond_79

    return-void

    :cond_79
    const-string p3, "/+$"

    const-string p4, ""

    invoke-virtual {p1, p3, p4}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iget-object p3, p0, Lorg/ichthys/abyss/Page;->a:Landroid/app/Activity;

    invoke-virtual {p3, p6}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object p3

    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "/"

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    iget-object p3, p0, Lorg/ichthys/abyss/Page;->a:Landroid/app/Activity;

    const/high16 p4, 0x7f010000

    invoke-virtual {p3, p4}, Landroid/app/Activity;->getColor(I)I

    move-result p3

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-virtual {p2, v1}, Landroid/widget/TextView;->setClickable(Z)V

    new-instance p3, Lorg/ichthys/abyss/ComingNext$$ExternalSyntheticLambda0;

    invoke-direct {p3, p0, p1}, Lorg/ichthys/abyss/ComingNext$$ExternalSyntheticLambda0;-><init>(Lorg/ichthys/abyss/Page;Landroid/net/Uri;)V

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method static synthetic lambda$add$0(Lorg/ichthys/abyss/Page;Landroid/net/Uri;Landroid/view/View;)V
    .registers 4

    new-instance p2, Landroid/content/Intent;

    const-string v0, "android.intent.action.VIEW"

    invoke-direct {p2, v0, p1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {p0, p2}, Lorg/ichthys/abyss/Page;->start(Landroid/content/Intent;)V

    return-void
.end method
