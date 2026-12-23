.class final Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Stepper;
.super Landroid/widget/LinearLayout;
.source "ShoalEditView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "Stepper"
.end annotation


# instance fields
.field private final label:Landroid/widget/TextView;

.field private max:I

.field private min:I

.field private final minus:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$RoundButton;

.field private final plus:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$RoundButton;

.field final synthetic this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

.field private v:I

.field private final value:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/function/IntConsumer;)V
    .registers 13
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            null,
            null,
            null,
            null,
            null,
            null
        }
    .end annotation

    .line 2416
    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Stepper;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    .line 2417
    invoke-direct {p0, p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 2418
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Stepper;->setOrientation(I)V

    .line 2419
    const/16 v1, 0x10

    invoke-virtual {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Stepper;->setGravity(I)V

    .line 2420
    const/16 v1, 0x190

    invoke-static {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts;->mono(I)Landroid/graphics/Typeface;

    move-result-object v1

    iget-object v2, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->pal:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;

    iget v2, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;->muted:I

    const/high16 v3, 0x41300000    # 11.0f

    const/4 v4, 0x1

    invoke-static {p2, v1, v3, v2, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts;->text(Landroid/content/Context;Landroid/graphics/Typeface;FII)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Stepper;->label:Landroid/widget/TextView;

    .line 2421
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Stepper;->label:Landroid/widget/TextView;

    const v2, 0x3da3d70a    # 0.08f

    invoke-static {v1, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts;->tracking(Landroid/widget/TextView;F)V

    .line 2422
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Stepper;->label:Landroid/widget/TextView;

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v2

    invoke-virtual {p3, v2}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {v1, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2424
    iget-object p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Stepper;->label:Landroid/widget/TextView;

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v2, 0x3f800000    # 1.0f

    const/4 v3, -0x2

    invoke-direct {v1, v3, v3, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {p0, p3, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Stepper;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2425
    new-instance p3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$RoundButton;

    iget-object v1, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->pal:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;

    invoke-direct {p3, p2, v4, p4, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$RoundButton;-><init>(Landroid/content/Context;ILjava/lang/String;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;)V

    iput-object p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Stepper;->minus:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$RoundButton;

    .line 2426
    iget-object p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Stepper;->minus:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$RoundButton;

    new-instance p4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Stepper$$ExternalSyntheticLambda0;

    invoke-direct {p4, p0, p6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Stepper$$ExternalSyntheticLambda0;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Stepper;Ljava/util/function/IntConsumer;)V

    invoke-virtual {p3, p4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$RoundButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2427
    new-instance p3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 p4, 0x42100000    # 36.0f

    invoke-static {p1, p4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$mpx(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;F)I

    move-result v1

    invoke-static {p1, p4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$mpx(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;F)I

    move-result v2

    invoke-direct {p3, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 2428
    const/high16 v1, 0x40c00000    # 6.0f

    invoke-static {p1, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$mpx(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;F)I

    move-result v2

    invoke-virtual {p3, v2}, Landroid/widget/LinearLayout$LayoutParams;->setMarginStart(I)V

    .line 2429
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Stepper;->minus:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$RoundButton;

    invoke-virtual {p0, v2, p3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Stepper;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2430
    const/16 p3, 0x1f4

    invoke-static {p3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts;->mono(I)Landroid/graphics/Typeface;

    move-result-object p3

    iget-object v2, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->pal:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;

    iget v2, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;->onTileOff:I

    const/high16 v5, 0x41500000    # 13.0f

    invoke-static {p2, p3, v5, v2, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts;->text(Landroid/content/Context;Landroid/graphics/Typeface;FII)Landroid/widget/TextView;

    move-result-object p3

    iput-object p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Stepper;->value:Landroid/widget/TextView;

    .line 2431
    iget-object p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Stepper;->value:Landroid/widget/TextView;

    const/16 v2, 0x11

    invoke-virtual {p3, v2}, Landroid/widget/TextView;->setGravity(I)V

    .line 2432
    new-instance p3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v2, 0x41a00000    # 20.0f

    invoke-static {p1, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$mpx(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;F)I

    move-result v2

    invoke-direct {p3, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 2433
    invoke-static {p1, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$mpx(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;F)I

    move-result v2

    invoke-virtual {p3, v2}, Landroid/widget/LinearLayout$LayoutParams;->setMarginStart(I)V

    .line 2434
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Stepper;->value:Landroid/widget/TextView;

    invoke-virtual {p0, v2, p3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Stepper;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2435
    new-instance p3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$RoundButton;

    iget-object v2, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->pal:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;

    invoke-direct {p3, p2, v0, p5, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$RoundButton;-><init>(Landroid/content/Context;ILjava/lang/String;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;)V

    iput-object p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Stepper;->plus:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$RoundButton;

    .line 2436
    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Stepper;->plus:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$RoundButton;

    new-instance p3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Stepper$$ExternalSyntheticLambda1;

    invoke-direct {p3, p0, p6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Stepper$$ExternalSyntheticLambda1;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Stepper;Ljava/util/function/IntConsumer;)V

    invoke-virtual {p2, p3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$RoundButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2437
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-static {p1, p4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$mpx(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;F)I

    move-result p3

    invoke-static {p1, p4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$mpx(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;F)I

    move-result p4

    invoke-direct {p2, p3, p4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 2438
    invoke-static {p1, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$mpx(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;F)I

    move-result p1

    invoke-virtual {p2, p1}, Landroid/widget/LinearLayout$LayoutParams;->setMarginStart(I)V

    .line 2439
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Stepper;->plus:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$RoundButton;

    invoke-virtual {p0, p1, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Stepper;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2440
    return-void
.end method


# virtual methods
.method bind(III)V
    .registers 7

    .line 2449
    iput p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Stepper;->v:I

    .line 2450
    iput p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Stepper;->min:I

    .line 2451
    iput p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Stepper;->max:I

    .line 2452
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Stepper;->value:Landroid/widget/TextView;

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2453
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Stepper;->value:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Stepper;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    iget-object v1, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->pal:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;

    iget v1, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;->onTileOff:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2454
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Stepper;->label:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Stepper;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    iget-object v1, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->pal:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;

    iget v1, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;->muted:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2455
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Stepper;->minus:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$RoundButton;

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-le p1, p2, :cond_2d

    move p2, v1

    goto :goto_2e

    :cond_2d
    move p2, v2

    :goto_2e
    invoke-virtual {v0, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$RoundButton;->setEnabled(Z)V

    .line 2456
    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Stepper;->plus:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$RoundButton;

    if-ge p1, p3, :cond_36

    goto :goto_37

    :cond_36
    move v1, v2

    :goto_37
    invoke-virtual {p2, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$RoundButton;->setEnabled(Z)V

    .line 2457
    return-void
.end method

.method synthetic lambda$new$0$com-android-systemui-samsung-quicksetting-shoal-ShoalEditView$Stepper(Ljava/util/function/IntConsumer;Landroid/view/View;)V
    .registers 3

    .line 2426
    iget p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Stepper;->v:I

    add-int/lit8 p2, p2, -0x1

    invoke-interface {p1, p2}, Ljava/util/function/IntConsumer;->accept(I)V

    return-void
.end method

.method synthetic lambda$new$1$com-android-systemui-samsung-quicksetting-shoal-ShoalEditView$Stepper(Ljava/util/function/IntConsumer;Landroid/view/View;)V
    .registers 3

    .line 2436
    iget p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Stepper;->v:I

    add-int/lit8 p2, p2, 0x1

    invoke-interface {p1, p2}, Ljava/util/function/IntConsumer;->accept(I)V

    return-void
.end method

.method relabel(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 6

    .line 2443
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Stepper;->label:Landroid/widget/TextView;

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2444
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Stepper;->minus:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$RoundButton;

    invoke-virtual {p1, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$RoundButton;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 2445
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Stepper;->plus:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$RoundButton;

    invoke-virtual {p1, p3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$RoundButton;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 2446
    return-void
.end method

.method restyle()V
    .registers 3

    .line 2460
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Stepper;->minus:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$RoundButton;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Stepper;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    iget-object v1, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->pal:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;

    invoke-virtual {v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$RoundButton;->restyle(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;)V

    .line 2461
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Stepper;->plus:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$RoundButton;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Stepper;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    iget-object v1, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->pal:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;

    invoke-virtual {v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$RoundButton;->restyle(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;)V

    .line 2462
    return-void
.end method
