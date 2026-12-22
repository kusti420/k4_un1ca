.class final Lorg/ichthys/abyss/CapturesRows;
.super Ljava/lang/Object;


# static fields
.field private static final TAG:Ljava/lang/String; = "AbyssEntry"


# instance fields
.field private final mA:Landroid/app/Activity;

.field private mActions:Landroid/view/View;

.field private mCaptures:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/ichthys/abyss/Captures$Item;",
            ">;"
        }
    .end annotation
.end field

.field private mCard:Landroid/view/View;

.field private final mFilter:Ljava/util/function/Supplier;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/Supplier<",
            "Ljava/util/function/Predicate<",
            "Lorg/ichthys/abyss/Captures$Item;",
            ">;>;"
        }
    .end annotation
.end field

.field private mHeader:Landroid/widget/TextView;

.field private final mHideWhenEmpty:Z

.field private mInfo:Landroid/widget/TextView;

.field private mList:Landroid/widget/LinearLayout;

.field private final mPage:Lorg/ichthys/abyss/Page;

.field private mShown:Lorg/ichthys/abyss/Captures$Loaded;


# direct methods
.method public static synthetic $r8$lambda$3twxrLuxXcB4faw59wE4rlFF-t8(Lorg/ichthys/abyss/CapturesRows;Landroid/view/View;)V
    .registers 2

    invoke-direct {p0, p1}, Lorg/ichthys/abyss/CapturesRows;->lambda$build$2(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$7Ozrb2-kV_FP-0WYR8NpZosvRI0(Lorg/ichthys/abyss/CapturesRows;)V
    .registers 1

    invoke-direct {p0}, Lorg/ichthys/abyss/CapturesRows;->refresh()V

    return-void
.end method

.method public static synthetic $r8$lambda$IpZBrGKQG_0vs98yc3iYVYlCOzs(Lorg/ichthys/abyss/CapturesRows;ILandroid/content/Intent;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lorg/ichthys/abyss/CapturesRows;->onSaved(ILandroid/content/Intent;)V

    return-void
.end method

.method public static synthetic $r8$lambda$UDUEPgIF5kjZyCOqXJY6E9bJ3kI(Lorg/ichthys/abyss/CapturesRows;Lorg/ichthys/abyss/Captures$Loaded;Lorg/ichthys/abyss/Captures$Item;Landroid/view/View;)Z
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Lorg/ichthys/abyss/CapturesRows;->lambda$row$1(Lorg/ichthys/abyss/Captures$Loaded;Lorg/ichthys/abyss/Captures$Item;Landroid/view/View;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$ZXimdNIXBNIm5dVSY8EtvkCJyf4(Lorg/ichthys/abyss/CapturesRows;Landroid/view/View;)V
    .registers 2

    invoke-direct {p0, p1}, Lorg/ichthys/abyss/CapturesRows;->lambda$build$1(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$_FM7gD3JP1Abq3OQtw84W6aPyE4(Lorg/ichthys/abyss/CapturesRows;Landroid/view/View;)V
    .registers 2

    invoke-direct {p0, p1}, Lorg/ichthys/abyss/CapturesRows;->lambda$build$0(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$dRliXUmAMLSjssPls2935Ld1fdA(Lorg/ichthys/abyss/CapturesRows;Lorg/ichthys/abyss/Captures$Item;Lorg/ichthys/abyss/Captures$Loaded;Landroid/content/DialogInterface;I)V
    .registers 5

    invoke-direct {p0, p1, p2, p3, p4}, Lorg/ichthys/abyss/CapturesRows;->lambda$actions$0(Lorg/ichthys/abyss/Captures$Item;Lorg/ichthys/abyss/Captures$Loaded;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$mdU5umN30VCE4ZIu82IezjKydXQ(Lorg/ichthys/abyss/CapturesRows;Lorg/ichthys/abyss/Captures$Item;Landroid/view/View;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lorg/ichthys/abyss/CapturesRows;->lambda$row$0(Lorg/ichthys/abyss/Captures$Item;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$pd9DUO2ix2aJIDYBwNrHl3zL58E(Lorg/ichthys/abyss/CapturesRows;Lorg/ichthys/abyss/Captures$Loaded;Ljava/util/List;Landroid/content/DialogInterface;I)V
    .registers 5

    invoke-direct {p0, p1, p2, p3, p4}, Lorg/ichthys/abyss/CapturesRows;->lambda$confirmClearAll$0(Lorg/ichthys/abyss/Captures$Loaded;Ljava/util/List;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method constructor <init>(Lorg/ichthys/abyss/Page;Ljava/util/function/Predicate;Z)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/ichthys/abyss/Page;",
            "Ljava/util/function/Predicate<",
            "Lorg/ichthys/abyss/Captures$Item;",
            ">;Z)V"
        }
    .end annotation

    new-instance v0, Lorg/ichthys/abyss/CapturesRows$$ExternalSyntheticLambda2;

    invoke-direct {v0, p2}, Lorg/ichthys/abyss/CapturesRows$$ExternalSyntheticLambda2;-><init>(Ljava/util/function/Predicate;)V

    invoke-direct {p0, p1, v0, p3}, Lorg/ichthys/abyss/CapturesRows;-><init>(Lorg/ichthys/abyss/Page;Ljava/util/function/Supplier;Z)V

    return-void
.end method

.method constructor <init>(Lorg/ichthys/abyss/Page;Ljava/util/function/Supplier;Z)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/ichthys/abyss/Page;",
            "Ljava/util/function/Supplier<",
            "Ljava/util/function/Predicate<",
            "Lorg/ichthys/abyss/Captures$Item;",
            ">;>;Z)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/ichthys/abyss/CapturesRows;->mCaptures:Ljava/util/List;

    iput-object p1, p0, Lorg/ichthys/abyss/CapturesRows;->mPage:Lorg/ichthys/abyss/Page;

    iget-object p1, p1, Lorg/ichthys/abyss/Page;->a:Landroid/app/Activity;

    iput-object p1, p0, Lorg/ichthys/abyss/CapturesRows;->mA:Landroid/app/Activity;

    iput-object p2, p0, Lorg/ichthys/abyss/CapturesRows;->mFilter:Ljava/util/function/Supplier;

    iput-boolean p3, p0, Lorg/ichthys/abyss/CapturesRows;->mHideWhenEmpty:Z

    return-void
.end method

.method private action(IIILandroid/view/View$OnClickListener;)Landroid/widget/TextView;
    .registers 9

    iget-object v0, p0, Lorg/ichthys/abyss/CapturesRows;->mPage:Lorg/ichthys/abyss/Page;

    iget-object v1, p0, Lorg/ichthys/abyss/CapturesRows;->mA:Landroid/app/Activity;

    invoke-virtual {v1, p1}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object p1

    iget-object v1, p0, Lorg/ichthys/abyss/CapturesRows;->mPage:Lorg/ichthys/abyss/Page;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Lorg/ichthys/abyss/Page;->bodyFace(Z)Landroid/graphics/Typeface;

    move-result-object v1

    const/high16 v3, 0x41700000    # 15.0f

    invoke-virtual {v0, p1, v3, p2, v1}, Lorg/ichthys/abyss/Page;->text(Ljava/lang/CharSequence;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object p1

    const/16 p2, 0x11

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setGravity(I)V

    iget-object p2, p0, Lorg/ichthys/abyss/CapturesRows;->mPage:Lorg/ichthys/abyss/Page;

    const/high16 v0, 0x42400000    # 48.0f

    invoke-virtual {p2, v0}, Lorg/ichthys/abyss/Page;->dp(F)I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setMinHeight(I)V

    iget-object p2, p0, Lorg/ichthys/abyss/CapturesRows;->mPage:Lorg/ichthys/abyss/Page;

    const/high16 v0, 0x40c00000    # 6.0f

    invoke-virtual {p2, v0}, Lorg/ichthys/abyss/Page;->dp(F)I

    move-result p2

    iget-object v1, p0, Lorg/ichthys/abyss/CapturesRows;->mPage:Lorg/ichthys/abyss/Page;

    invoke-virtual {v1, v0}, Lorg/ichthys/abyss/Page;->dp(F)I

    move-result v0

    const/4 v1, 0x0

    invoke-virtual {p1, p2, v1, v0, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    iget-object p2, p0, Lorg/ichthys/abyss/CapturesRows;->mPage:Lorg/ichthys/abyss/Page;

    invoke-virtual {p2}, Lorg/ichthys/abyss/Page;->outlineDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setClickable(Z)V

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setFocusable(Z)V

    invoke-virtual {p1, p4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p4, -0x2

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-direct {p2, v1, p4, v0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    iget-object p0, p0, Lorg/ichthys/abyss/CapturesRows;->mPage:Lorg/ichthys/abyss/Page;

    int-to-float p3, p3

    invoke-virtual {p0, p3}, Lorg/ichthys/abyss/Page;->dp(F)I

    move-result p0

    invoke-virtual {p2, p0}, Landroid/widget/LinearLayout$LayoutParams;->setMarginStart(I)V

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-object p1
.end method

.method private actions(Lorg/ichthys/abyss/Captures$Loaded;Lorg/ichthys/abyss/Captures$Item;)V
    .registers 6

    const/4 v0, 0x3

    new-array v0, v0, [Ljava/lang/CharSequence;

    iget-object v1, p0, Lorg/ichthys/abyss/CapturesRows;->mA:Landroid/app/Activity;

    const v2, 0x7f04002e

    invoke-virtual {v1, v2}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    iget-object v1, p0, Lorg/ichthys/abyss/CapturesRows;->mA:Landroid/app/Activity;

    const v2, 0x7f040030

    invoke-virtual {v1, v2}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    aput-object v1, v0, v2

    iget-object v1, p0, Lorg/ichthys/abyss/CapturesRows;->mA:Landroid/app/Activity;

    const v2, 0x7f04002f

    invoke-virtual {v1, v2}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x2

    aput-object v1, v0, v2

    new-instance v1, Landroid/app/AlertDialog$Builder;

    iget-object v2, p0, Lorg/ichthys/abyss/CapturesRows;->mA:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    iget-object v2, p2, Lorg/ichthys/abyss/Captures$Item;->line:Ljava/lang/String;

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v2, Lorg/ichthys/abyss/CapturesRows$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0, p2, p1}, Lorg/ichthys/abyss/CapturesRows$$ExternalSyntheticLambda0;-><init>(Lorg/ichthys/abyss/CapturesRows;Lorg/ichthys/abyss/Captures$Item;Lorg/ichthys/abyss/Captures$Loaded;)V

    invoke-virtual {v1, v0, v2}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    const p1, 0x7f04002d

    const/4 p2, 0x0

    invoke-virtual {p0, p1, p2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private confirmClearAll()V
    .registers 7

    iget-object v0, p0, Lorg/ichthys/abyss/CapturesRows;->mShown:Lorg/ichthys/abyss/Captures$Loaded;

    iget-object v1, p0, Lorg/ichthys/abyss/CapturesRows;->mCaptures:Ljava/util/List;

    new-instance v2, Landroid/app/AlertDialog$Builder;

    iget-object v3, p0, Lorg/ichthys/abyss/CapturesRows;->mA:Landroid/app/Activity;

    invoke-direct {v2, v3}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const v3, 0x7f040034

    invoke-virtual {v2, v3}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    iget-object v3, p0, Lorg/ichthys/abyss/CapturesRows;->mA:Landroid/app/Activity;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v4

    const v5, 0x7f040032

    invoke-virtual {v3, v5, v4}, Landroid/app/Activity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    new-instance v3, Lorg/ichthys/abyss/CapturesRows$$ExternalSyntheticLambda1;

    invoke-direct {v3, p0, v0, v1}, Lorg/ichthys/abyss/CapturesRows$$ExternalSyntheticLambda1;-><init>(Lorg/ichthys/abyss/CapturesRows;Lorg/ichthys/abyss/Captures$Loaded;Ljava/util/List;)V

    const p0, 0x7f040033

    invoke-virtual {v2, p0, v3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    const v0, 0x7f04002d

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private copy(Ljava/lang/String;)V
    .registers 4

    iget-object v0, p0, Lorg/ichthys/abyss/CapturesRows;->mA:Landroid/app/Activity;

    const-class v1, Landroid/content/ClipboardManager;

    invoke-virtual {v0, v1}, Landroid/app/Activity;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/ClipboardManager;

    iget-object p0, p0, Lorg/ichthys/abyss/CapturesRows;->mA:Landroid/app/Activity;

    const v1, 0x7f04003d

    invoke-virtual {p0, v1}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, p1}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V

    return-void
.end method

.method private synthetic lambda$actions$0(Lorg/ichthys/abyss/Captures$Item;Lorg/ichthys/abyss/Captures$Loaded;Landroid/content/DialogInterface;I)V
    .registers 5

    if-nez p4, :cond_8

    iget-object p1, p1, Lorg/ichthys/abyss/Captures$Item;->line:Ljava/lang/String;

    invoke-direct {p0, p1}, Lorg/ichthys/abyss/CapturesRows;->copy(Ljava/lang/String;)V

    return-void

    :cond_8
    const/4 p3, 0x1

    if-ne p4, p3, :cond_11

    iget-object p1, p1, Lorg/ichthys/abyss/Captures$Item;->line:Ljava/lang/String;

    invoke-direct {p0, p1}, Lorg/ichthys/abyss/CapturesRows;->shareText(Ljava/lang/String;)V

    return-void

    :cond_11
    invoke-static {p1}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    const p3, 0x7f040036

    invoke-direct {p0, p2, p1, p3}, Lorg/ichthys/abyss/CapturesRows;->remove(Lorg/ichthys/abyss/Captures$Loaded;Ljava/util/List;I)V

    return-void
.end method

.method private synthetic lambda$build$0(Landroid/view/View;)V
    .registers 2

    iget-object p1, p0, Lorg/ichthys/abyss/CapturesRows;->mCaptures:Ljava/util/List;

    invoke-static {p1}, Lorg/ichthys/abyss/Captures;->asText(Ljava/util/List;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lorg/ichthys/abyss/CapturesRows;->shareText(Ljava/lang/String;)V

    return-void
.end method

.method private synthetic lambda$build$1(Landroid/view/View;)V
    .registers 2

    invoke-direct {p0}, Lorg/ichthys/abyss/CapturesRows;->saveToFile()V

    return-void
.end method

.method private synthetic lambda$build$2(Landroid/view/View;)V
    .registers 2

    invoke-direct {p0}, Lorg/ichthys/abyss/CapturesRows;->confirmClearAll()V

    return-void
.end method

.method private synthetic lambda$confirmClearAll$0(Lorg/ichthys/abyss/Captures$Loaded;Ljava/util/List;Landroid/content/DialogInterface;I)V
    .registers 5

    const/4 p3, 0x0

    invoke-direct {p0, p1, p2, p3}, Lorg/ichthys/abyss/CapturesRows;->remove(Lorg/ichthys/abyss/Captures$Loaded;Ljava/util/List;I)V

    return-void
.end method

.method static synthetic lambda$new$0(Ljava/util/function/Predicate;)Ljava/util/function/Predicate;
    .registers 1

    return-object p0
.end method

.method static synthetic lambda$of$0(Ljava/lang/String;Lorg/ichthys/abyss/Captures$Item;)Z
    .registers 2

    iget-object p1, p1, Lorg/ichthys/abyss/Captures$Item;->owner:Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method private synthetic lambda$row$0(Lorg/ichthys/abyss/Captures$Item;Landroid/view/View;)V
    .registers 3

    iget-object p1, p1, Lorg/ichthys/abyss/Captures$Item;->line:Ljava/lang/String;

    invoke-direct {p0, p1}, Lorg/ichthys/abyss/CapturesRows;->copy(Ljava/lang/String;)V

    return-void
.end method

.method private synthetic lambda$row$1(Lorg/ichthys/abyss/Captures$Loaded;Lorg/ichthys/abyss/Captures$Item;Landroid/view/View;)Z
    .registers 4

    invoke-direct {p0, p1, p2}, Lorg/ichthys/abyss/CapturesRows;->actions(Lorg/ichthys/abyss/Captures$Loaded;Lorg/ichthys/abyss/Captures$Item;)V

    const/4 p0, 0x1

    return p0
.end method

.method private metaOf(Lorg/ichthys/abyss/Captures$Item;)Ljava/lang/String;
    .registers 7

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iget-object v1, p1, Lorg/ichthys/abyss/Captures$Item;->kind:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_12

    iget-object v1, p1, Lorg/ichthys/abyss/Captures$Item;->kind:Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_12
    iget-wide v1, p1, Lorg/ichthys/abyss/Captures$Item;->tsMs:J

    const-wide/16 v3, 0x0

    cmp-long v1, v1, v3

    if-lez v1, :cond_28

    iget-object p0, p0, Lorg/ichthys/abyss/CapturesRows;->mA:Landroid/app/Activity;

    iget-wide v1, p1, Lorg/ichthys/abyss/Captures$Item;->tsMs:J

    const p1, 0x10011

    invoke-static {p0, v1, v2, p1}, Landroid/text/format/DateUtils;->formatDateTime(Landroid/content/Context;JI)Ljava/lang/String;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_28
    const-string p0, " \u00b7 "

    invoke-static {p0, v0}, Landroid/text/TextUtils;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static of(Ljava/lang/String;)Ljava/util/function/Predicate;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/function/Predicate<",
            "Lorg/ichthys/abyss/Captures$Item;",
            ">;"
        }
    .end annotation

    new-instance v0, Lorg/ichthys/abyss/CapturesRows$$ExternalSyntheticLambda10;

    invoke-direct {v0, p0}, Lorg/ichthys/abyss/CapturesRows$$ExternalSyntheticLambda10;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method private onSaved(ILandroid/content/Intent;)V
    .registers 8

    const-string v0, "no stream for "

    const/4 v1, -0x1

    if-ne p1, v1, :cond_a9

    if-eqz p2, :cond_a9

    invoke-virtual {p2}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    if-nez p1, :cond_f

    goto/16 :goto_a9

    :cond_f
    invoke-virtual {p2}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    iget-object p2, p0, Lorg/ichthys/abyss/CapturesRows;->mFilter:Ljava/util/function/Supplier;

    invoke-static {p2}, Lorg/ichthys/abyss/Captures;->load(Ljava/util/function/Supplier;)Lorg/ichthys/abyss/Captures$Loaded;

    move-result-object p2

    iget-boolean v1, p2, Lorg/ichthys/abyss/Captures$Loaded;->error:Z

    const/4 v2, 0x0

    if-eqz v1, :cond_2b

    iget-object p0, p0, Lorg/ichthys/abyss/CapturesRows;->mA:Landroid/app/Activity;

    const p1, 0x7f04003e

    :goto_23
    invoke-static {p0, p1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p0

    :goto_27
    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void

    :cond_2b
    iget-object p2, p2, Lorg/ichthys/abyss/Captures$Loaded;->items:Ljava/util/List;

    :try_start_2d
    iget-object v1, p0, Lorg/ichthys/abyss/CapturesRows;->mA:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const-string v3, "wt"

    invoke-virtual {v1, p1, v3}, Landroid/content/ContentResolver;->openOutputStream(Landroid/net/Uri;Ljava/lang/String;)Ljava/io/OutputStream;

    move-result-object v1
    :try_end_39
    .catch Ljava/io/IOException; {:try_start_2d .. :try_end_39} :catch_8a
    .catch Ljava/lang/RuntimeException; {:try_start_2d .. :try_end_39} :catch_8a

    if-eqz v1, :cond_69

    :try_start_3b
    invoke-static {p2}, Lorg/ichthys/abyss/Captures;->asText(Ljava/util/List;)Ljava/lang/String;

    move-result-object v0

    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v0, v3}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/io/OutputStream;->write([B)V
    :try_end_48
    .catchall {:try_start_3b .. :try_end_48} :catchall_67

    if-eqz v1, :cond_4d

    :try_start_4a
    invoke-virtual {v1}, Ljava/io/OutputStream;->close()V
    :try_end_4d
    .catch Ljava/io/IOException; {:try_start_4a .. :try_end_4d} :catch_8a
    .catch Ljava/lang/RuntimeException; {:try_start_4a .. :try_end_4d} :catch_8a

    :cond_4d
    iget-object p0, p0, Lorg/ichthys/abyss/CapturesRows;->mA:Landroid/app/Activity;

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const p2, 0x7f04003b

    invoke-virtual {p0, p2, p1}, Landroid/app/Activity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    goto :goto_27

    :catchall_67
    move-exception p2

    goto :goto_7f

    :cond_69
    :try_start_69
    new-instance p2, Ljava/io/IOException;

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p2, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p2
    :try_end_7f
    .catchall {:try_start_69 .. :try_end_7f} :catchall_67

    :goto_7f
    if-eqz v1, :cond_89

    :try_start_81
    invoke-virtual {v1}, Ljava/io/OutputStream;->close()V
    :try_end_84
    .catchall {:try_start_81 .. :try_end_84} :catchall_85

    goto :goto_89

    :catchall_85
    move-exception v0

    :try_start_86
    invoke-virtual {p2, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_89
    :goto_89
    throw p2
    :try_end_8a
    .catch Ljava/io/IOException; {:try_start_86 .. :try_end_8a} :catch_8a
    .catch Ljava/lang/RuntimeException; {:try_start_86 .. :try_end_8a} :catch_8a

    :catch_8a
    move-exception p2

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "save captures to "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "AbyssEntry"

    invoke-static {v0, p1, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    iget-object p0, p0, Lorg/ichthys/abyss/CapturesRows;->mA:Landroid/app/Activity;

    const p1, 0x7f04003f

    goto/16 :goto_23

    :cond_a9
    :goto_a9
    return-void
.end method

.method private refresh()V
    .registers 8

    iget-object v0, p0, Lorg/ichthys/abyss/CapturesRows;->mFilter:Ljava/util/function/Supplier;

    invoke-static {v0}, Lorg/ichthys/abyss/Captures;->load(Ljava/util/function/Supplier;)Lorg/ichthys/abyss/Captures$Loaded;

    move-result-object v0

    iput-object v0, p0, Lorg/ichthys/abyss/CapturesRows;->mShown:Lorg/ichthys/abyss/Captures$Loaded;

    iget-object v1, v0, Lorg/ichthys/abyss/Captures$Loaded;->items:Ljava/util/List;

    iput-object v1, p0, Lorg/ichthys/abyss/CapturesRows;->mCaptures:Ljava/util/List;

    iget-object v1, p0, Lorg/ichthys/abyss/CapturesRows;->mList:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->removeAllViews()V

    iget-object v1, p0, Lorg/ichthys/abyss/CapturesRows;->mCaptures:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    iget-boolean v2, p0, Lorg/ichthys/abyss/CapturesRows;->mHideWhenEmpty:Z

    const/4 v3, 0x0

    if-eqz v2, :cond_24

    if-nez v1, :cond_24

    iget-boolean v2, v0, Lorg/ichthys/abyss/Captures$Loaded;->error:Z

    if-nez v2, :cond_24

    const/4 v2, 0x1

    goto :goto_25

    :cond_24
    move v2, v3

    :goto_25
    iget-object v4, p0, Lorg/ichthys/abyss/CapturesRows;->mCard:Landroid/view/View;

    const/16 v5, 0x8

    if-eqz v2, :cond_2d

    move v6, v5

    goto :goto_2e

    :cond_2d
    move v6, v3

    :goto_2e
    invoke-virtual {v4, v6}, Landroid/view/View;->setVisibility(I)V

    iget-object v4, p0, Lorg/ichthys/abyss/CapturesRows;->mHeader:Landroid/widget/TextView;

    if-eqz v4, :cond_3d

    if-eqz v2, :cond_39

    move v2, v5

    goto :goto_3a

    :cond_39
    move v2, v3

    :goto_3a
    invoke-virtual {v4, v2}, Landroid/widget/TextView;->setVisibility(I)V

    :cond_3d
    iget-boolean v2, v0, Lorg/ichthys/abyss/Captures$Loaded;->error:Z

    if-eqz v2, :cond_58

    iget-object v2, p0, Lorg/ichthys/abyss/CapturesRows;->mInfo:Landroid/widget/TextView;

    const v4, 0x7f04003e

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setText(I)V

    iget-object v2, p0, Lorg/ichthys/abyss/CapturesRows;->mInfo:Landroid/widget/TextView;

    iget-object v4, p0, Lorg/ichthys/abyss/CapturesRows;->mA:Landroid/app/Activity;

    const v6, 0x7f01000a

    :goto_50
    invoke-virtual {v4, v6}, Landroid/app/Activity;->getColor(I)I

    move-result v4

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_74

    :cond_58
    iget-object v2, p0, Lorg/ichthys/abyss/CapturesRows;->mInfo:Landroid/widget/TextView;

    if-nez v1, :cond_60

    const v4, 0x7f040037

    goto :goto_63

    :cond_60
    const v4, 0x7f040039

    :goto_63
    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setText(I)V

    iget-object v2, p0, Lorg/ichthys/abyss/CapturesRows;->mInfo:Landroid/widget/TextView;

    iget-object v4, p0, Lorg/ichthys/abyss/CapturesRows;->mA:Landroid/app/Activity;

    if-nez v1, :cond_70

    const v6, 0x7f010008

    goto :goto_50

    :cond_70
    const v6, 0x7f010004

    goto :goto_50

    :goto_74
    iget-object v2, p0, Lorg/ichthys/abyss/CapturesRows;->mList:Landroid/widget/LinearLayout;

    if-nez v1, :cond_7a

    move v4, v5

    goto :goto_7b

    :cond_7a
    move v4, v3

    :goto_7b
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setVisibility(I)V

    iget-object v2, p0, Lorg/ichthys/abyss/CapturesRows;->mActions:Landroid/view/View;

    if-nez v1, :cond_83

    move v3, v5

    :cond_83
    invoke-virtual {v2, v3}, Landroid/view/View;->setVisibility(I)V

    iget-object v1, p0, Lorg/ichthys/abyss/CapturesRows;->mCaptures:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_8c
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_a2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/ichthys/abyss/Captures$Item;

    iget-object v3, p0, Lorg/ichthys/abyss/CapturesRows;->mList:Landroid/widget/LinearLayout;

    invoke-direct {p0, v0, v2}, Lorg/ichthys/abyss/CapturesRows;->row(Lorg/ichthys/abyss/Captures$Loaded;Lorg/ichthys/abyss/Captures$Item;)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto :goto_8c

    :cond_a2
    return-void
.end method

.method private remove(Lorg/ichthys/abyss/Captures$Loaded;Ljava/util/List;I)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/ichthys/abyss/Captures$Loaded;",
            "Ljava/util/List<",
            "Lorg/ichthys/abyss/Captures$Item;",
            ">;I)V"
        }
    .end annotation

    invoke-static {p1, p2}, Lorg/ichthys/abyss/Captures;->remove(Lorg/ichthys/abyss/Captures$Loaded;Ljava/util/List;)Z

    move-result p1

    const/4 p2, 0x0

    if-eqz p1, :cond_c

    if-eqz p3, :cond_18

    iget-object p1, p0, Lorg/ichthys/abyss/CapturesRows;->mA:Landroid/app/Activity;

    goto :goto_11

    :cond_c
    iget-object p1, p0, Lorg/ichthys/abyss/CapturesRows;->mA:Landroid/app/Activity;

    const p3, 0x7f04003f

    :goto_11
    invoke-static {p1, p3, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    :cond_18
    invoke-direct {p0}, Lorg/ichthys/abyss/CapturesRows;->refresh()V

    return-void
.end method

.method private row(Lorg/ichthys/abyss/Captures$Loaded;Lorg/ichthys/abyss/Captures$Item;)Landroid/view/View;
    .registers 10

    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lorg/ichthys/abyss/CapturesRows;->mA:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    new-instance v2, Landroid/util/TypedValue;

    invoke-direct {v2}, Landroid/util/TypedValue;-><init>()V

    iget-object v3, p0, Lorg/ichthys/abyss/CapturesRows;->mA:Landroid/app/Activity;

    invoke-virtual {v3}, Landroid/app/Activity;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v3

    const v4, 0x101030e

    invoke-virtual {v3, v4, v2, v1}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    iget v2, v2, Landroid/util/TypedValue;->resourceId:I

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackgroundResource(I)V

    iget-object v2, p0, Lorg/ichthys/abyss/CapturesRows;->mPage:Lorg/ichthys/abyss/Page;

    const/high16 v3, 0x41200000    # 10.0f

    invoke-virtual {v2, v3}, Lorg/ichthys/abyss/Page;->dp(F)I

    move-result v2

    iget-object v4, p0, Lorg/ichthys/abyss/CapturesRows;->mPage:Lorg/ichthys/abyss/Page;

    invoke-virtual {v4, v3}, Lorg/ichthys/abyss/Page;->dp(F)I

    move-result v3

    const/4 v4, 0x0

    invoke-virtual {v0, v4, v2, v4, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setClickable(Z)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setFocusable(Z)V

    iget-object v1, p0, Lorg/ichthys/abyss/CapturesRows;->mPage:Lorg/ichthys/abyss/Page;

    iget-object v2, p2, Lorg/ichthys/abyss/Captures$Item;->line:Ljava/lang/String;

    iget-object v3, p0, Lorg/ichthys/abyss/CapturesRows;->mPage:Lorg/ichthys/abyss/Page;

    invoke-virtual {v3, v4}, Lorg/ichthys/abyss/Page;->bodyFace(Z)Landroid/graphics/Typeface;

    move-result-object v3

    const/high16 v5, 0x41800000    # 16.0f

    const v6, 0x7f010008

    invoke-virtual {v1, v2, v5, v6, v3}, Lorg/ichthys/abyss/Page;->text(Ljava/lang/CharSequence;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-direct {p0, p2}, Lorg/ichthys/abyss/CapturesRows;->metaOf(Lorg/ichthys/abyss/Captures$Item;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_76

    iget-object v2, p0, Lorg/ichthys/abyss/CapturesRows;->mPage:Lorg/ichthys/abyss/Page;

    const v3, 0x7f010004

    invoke-virtual {v2, v4}, Lorg/ichthys/abyss/Page;->bodyFace(Z)Landroid/graphics/Typeface;

    move-result-object v5

    const/high16 v6, 0x41500000    # 13.0f

    invoke-virtual {v2, v1, v6, v3, v5}, Lorg/ichthys/abyss/Page;->text(Ljava/lang/CharSequence;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v1

    iget-object v2, p0, Lorg/ichthys/abyss/CapturesRows;->mPage:Lorg/ichthys/abyss/Page;

    const/high16 v3, 0x40000000    # 2.0f

    invoke-virtual {v2, v3}, Lorg/ichthys/abyss/Page;->dp(F)I

    move-result v2

    invoke-virtual {v1, v4, v2, v4, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :cond_76
    new-instance v1, Lorg/ichthys/abyss/CapturesRows$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0, p2}, Lorg/ichthys/abyss/CapturesRows$$ExternalSyntheticLambda3;-><init>(Lorg/ichthys/abyss/CapturesRows;Lorg/ichthys/abyss/Captures$Item;)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v1, Lorg/ichthys/abyss/CapturesRows$$ExternalSyntheticLambda4;

    invoke-direct {v1, p0, p1, p2}, Lorg/ichthys/abyss/CapturesRows$$ExternalSyntheticLambda4;-><init>(Lorg/ichthys/abyss/CapturesRows;Lorg/ichthys/abyss/Captures$Loaded;Lorg/ichthys/abyss/Captures$Item;)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    iget-object p0, p2, Lorg/ichthys/abyss/Captures$Item;->line:Ljava/lang/String;

    invoke-virtual {v0, p0}, Landroid/widget/LinearLayout;->setContentDescription(Ljava/lang/CharSequence;)V

    return-object v0
.end method

.method private saveToFile()V
    .registers 4

    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.CREATE_DOCUMENT"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v1, "android.intent.category.OPENABLE"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    const-string v1, "text/plain"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    iget-object v1, p0, Lorg/ichthys/abyss/CapturesRows;->mA:Landroid/app/Activity;

    const v2, 0x7f040038

    invoke-virtual {v1, v2}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "android.intent.extra.TITLE"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    :try_start_22
    iget-object v1, p0, Lorg/ichthys/abyss/CapturesRows;->mPage:Lorg/ichthys/abyss/Page;

    const/4 v2, 0x1

    invoke-virtual {v1, v0, v2}, Lorg/ichthys/abyss/Page;->startForResult(Landroid/content/Intent;I)V
    :try_end_28
    .catch Ljava/lang/RuntimeException; {:try_start_22 .. :try_end_28} :catch_29

    return-void

    :catch_29
    move-exception v0

    const-string v1, "AbyssEntry"

    const-string v2, "could not open document picker"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    iget-object p0, p0, Lorg/ichthys/abyss/CapturesRows;->mA:Landroid/app/Activity;

    const v0, 0x7f04003f

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method private shareText(Ljava/lang/String;)V
    .registers 4

    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.SEND"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v1, "text/plain"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    const-string v1, "android.intent.extra.TEXT"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    iget-object v0, p0, Lorg/ichthys/abyss/CapturesRows;->mA:Landroid/app/Activity;

    const v1, 0x7f04003d

    invoke-virtual {v0, v1}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-string v1, "android.intent.extra.SUBJECT"

    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    :try_start_22
    iget-object p0, p0, Lorg/ichthys/abyss/CapturesRows;->mA:Landroid/app/Activity;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Landroid/content/Intent;->createChooser(Landroid/content/Intent;Ljava/lang/CharSequence;)Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_2c
    .catch Landroid/content/ActivityNotFoundException; {:try_start_22 .. :try_end_2c} :catch_2d

    return-void

    :catch_2d
    move-exception p0

    const-string p1, "AbyssEntry"

    const-string v0, "no share target"

    invoke-static {p1, v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method


# virtual methods
.method build(Ljava/lang/CharSequence;)V
    .registers 7

    iget-object v0, p0, Lorg/ichthys/abyss/CapturesRows;->mPage:Lorg/ichthys/abyss/Page;

    new-instance v1, Lorg/ichthys/abyss/CapturesRows$$ExternalSyntheticLambda5;

    invoke-direct {v1, p0}, Lorg/ichthys/abyss/CapturesRows$$ExternalSyntheticLambda5;-><init>(Lorg/ichthys/abyss/CapturesRows;)V

    const/4 v2, 0x1

    invoke-virtual {v0, v2, v1}, Lorg/ichthys/abyss/Page;->registerResult(ILorg/ichthys/abyss/Page$Result;)V

    iget-object v0, p0, Lorg/ichthys/abyss/CapturesRows;->mPage:Lorg/ichthys/abyss/Page;

    invoke-virtual {v0, p1}, Lorg/ichthys/abyss/Page;->group(Ljava/lang/CharSequence;)Lorg/ichthys/abyss/Page$Group;

    move-result-object p1

    iget-object v0, p0, Lorg/ichthys/abyss/CapturesRows;->mPage:Lorg/ichthys/abyss/Page;

    invoke-virtual {v0}, Lorg/ichthys/abyss/Page;->lastGroupTitle()Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, p0, Lorg/ichthys/abyss/CapturesRows;->mHeader:Landroid/widget/TextView;

    iget-object v0, p1, Lorg/ichthys/abyss/Page$Group;->card:Landroid/widget/LinearLayout;

    iput-object v0, p0, Lorg/ichthys/abyss/CapturesRows;->mCard:Landroid/view/View;

    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lorg/ichthys/abyss/CapturesRows;->mA:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    iget-object v1, p0, Lorg/ichthys/abyss/CapturesRows;->mPage:Lorg/ichthys/abyss/Page;

    const/4 v3, 0x0

    invoke-virtual {v1, v3}, Lorg/ichthys/abyss/Page;->summary(Ljava/lang/CharSequence;)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, p0, Lorg/ichthys/abyss/CapturesRows;->mInfo:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v3, p0, Lorg/ichthys/abyss/CapturesRows;->mA:Landroid/app/Activity;

    invoke-direct {v1, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lorg/ichthys/abyss/CapturesRows;->mList:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    iget-object v1, p0, Lorg/ichthys/abyss/CapturesRows;->mList:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lorg/ichthys/abyss/CapturesRows;->mPage:Lorg/ichthys/abyss/Page;

    const/16 v3, 0x8

    invoke-virtual {v2, v3}, Lorg/ichthys/abyss/Page;->lp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {p1, v0}, Lorg/ichthys/abyss/Page$Group;->view(Landroid/view/View;)Landroid/widget/LinearLayout;

    new-instance p1, Landroid/widget/LinearLayout;

    iget-object v0, p0, Lorg/ichthys/abyss/CapturesRows;->mA:Landroid/app/Activity;

    invoke-direct {p1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    new-instance v1, Lorg/ichthys/abyss/CapturesRows$$ExternalSyntheticLambda6;

    invoke-direct {v1, p0}, Lorg/ichthys/abyss/CapturesRows$$ExternalSyntheticLambda6;-><init>(Lorg/ichthys/abyss/CapturesRows;)V

    const v2, 0x7f04003c

    const v4, 0x7f010008

    invoke-direct {p0, v2, v4, v0, v1}, Lorg/ichthys/abyss/CapturesRows;->action(IIILandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v0, Lorg/ichthys/abyss/CapturesRows$$ExternalSyntheticLambda7;

    invoke-direct {v0, p0}, Lorg/ichthys/abyss/CapturesRows$$ExternalSyntheticLambda7;-><init>(Lorg/ichthys/abyss/CapturesRows;)V

    const v1, 0x7f04003a

    invoke-direct {p0, v1, v4, v3, v0}, Lorg/ichthys/abyss/CapturesRows;->action(IIILandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v0, Lorg/ichthys/abyss/CapturesRows$$ExternalSyntheticLambda8;

    invoke-direct {v0, p0}, Lorg/ichthys/abyss/CapturesRows$$ExternalSyntheticLambda8;-><init>(Lorg/ichthys/abyss/CapturesRows;)V

    const v1, 0x7f040031

    const v2, 0x7f01000a

    invoke-direct {p0, v1, v2, v3, v0}, Lorg/ichthys/abyss/CapturesRows;->action(IIILandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    iput-object p1, p0, Lorg/ichthys/abyss/CapturesRows;->mActions:Landroid/view/View;

    iget-object v0, p0, Lorg/ichthys/abyss/CapturesRows;->mPage:Lorg/ichthys/abyss/Page;

    const/16 v1, 0x10

    invoke-virtual {v0, p1, v1}, Lorg/ichthys/abyss/Page;->addToPage(Landroid/view/View;I)V

    iget-object p1, p0, Lorg/ichthys/abyss/CapturesRows;->mPage:Lorg/ichthys/abyss/Page;

    new-instance v0, Lorg/ichthys/abyss/CapturesRows$$ExternalSyntheticLambda9;

    invoke-direct {v0, p0}, Lorg/ichthys/abyss/CapturesRows$$ExternalSyntheticLambda9;-><init>(Lorg/ichthys/abyss/CapturesRows;)V

    invoke-virtual {p1, v0}, Lorg/ichthys/abyss/Page;->onRefresh(Ljava/lang/Runnable;)V

    return-void
.end method
