.class final Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;
.super Landroid/widget/LinearLayout;
.source "ShoalEditView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x10
    name = "Available"
.end annotation


# instance fields
.field category:I

.field private final chips:Landroid/widget/LinearLayout;

.field private final chipsScroll:Landroid/widget/HorizontalScrollView;

.field private final count:Landroid/widget/TextView;

.field private final grid:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$TrayGrid;

.field private final gridScroll:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CappedScroll;

.field private final handle:Landroid/view/View;

.field private final handleBg:Landroid/graphics/drawable/GradientDrawable;

.field private final hint:Landroid/widget/TextView;

.field final page:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Page;

.field final synthetic this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

.field private final title:Landroid/widget/TextView;

.field final views:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static bridge synthetic -$$Nest$fgetgridScroll(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CappedScroll;
    .registers 1

    iget-object p0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;->gridScroll:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CappedScroll;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgettitle(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;)Landroid/widget/TextView;
    .registers 1

    iget-object p0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;->title:Landroid/widget/TextView;

    return-object p0
.end method

.method constructor <init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;Landroid/content/Context;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Page;)V
    .registers 14
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0,
            0x0
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .line 1444
    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    .line 1445
    invoke-direct {p0, p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1434
    const/4 v0, -0x1

    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;->category:I

    .line 1436
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    iput-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;->handleBg:Landroid/graphics/drawable/GradientDrawable;

    .line 1442
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;->views:Ljava/util/HashMap;

    .line 1446
    iput-object p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;->page:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Page;

    .line 1447
    const/4 p3, 0x1

    invoke-virtual {p0, p3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;->setOrientation(I)V

    .line 1448
    const/high16 v1, 0x41800000    # 16.0f

    invoke-static {p1, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$mpx(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;F)I

    move-result v1

    .line 1449
    new-instance v2, Landroid/view/View;

    invoke-direct {v2, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;->handle:Landroid/view/View;

    .line 1450
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;->handleBg:Landroid/graphics/drawable/GradientDrawable;

    const v3, 0x461c4000    # 10000.0f

    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 1451
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;->handle:Landroid/view/View;

    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;->handleBg:Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {v2, v3}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1452
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x42100000    # 36.0f

    invoke-static {p1, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$mpx(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;F)I

    move-result v3

    const/high16 v4, 0x40800000    # 4.0f

    invoke-static {p1, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$mpx(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;F)I

    move-result v4

    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1453
    iput p3, v2, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    .line 1454
    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;->handle:Landroid/view/View;

    invoke-virtual {p0, v3, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1455
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1456
    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1457
    const/16 v4, 0x10

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1458
    invoke-virtual {v2, v1, v3, v1, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1459
    const/16 v4, 0x258

    invoke-static {v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts;->display(I)Landroid/graphics/Typeface;

    move-result-object v4

    iget-object v5, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->pal:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;

    iget v5, v5, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;->onTileOff:I

    const/high16 v6, 0x41700000    # 15.0f

    invoke-static {p2, v4, v6, v5, p3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts;->text(Landroid/content/Context;Landroid/graphics/Typeface;FII)Landroid/widget/TextView;

    move-result-object v4

    iput-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;->title:Landroid/widget/TextView;

    .line 1460
    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;->title:Landroid/widget/TextView;

    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$fgetstrings(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;

    move-result-object v5

    iget-object v5, v5, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;->available:Ljava/lang/String;

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1461
    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;->title:Landroid/widget/TextView;

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1462
    const/16 v4, 0x190

    invoke-static {v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts;->mono(I)Landroid/graphics/Typeface;

    move-result-object v5

    iget-object v6, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->pal:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;

    iget v6, v6, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;->accentText:I

    const/high16 v7, 0x41300000    # 11.0f

    invoke-static {p2, v5, v7, v6, p3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts;->text(Landroid/content/Context;Landroid/graphics/Typeface;FII)Landroid/widget/TextView;

    move-result-object v5

    iput-object v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;->count:Landroid/widget/TextView;

    .line 1463
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x2

    invoke-direct {v5, v6, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1464
    const/high16 v8, 0x41000000    # 8.0f

    invoke-static {p1, v8}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$mpx(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;F)I

    move-result v8

    invoke-virtual {v5, v8}, Landroid/widget/LinearLayout$LayoutParams;->setMarginStart(I)V

    .line 1465
    iget-object v8, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;->count:Landroid/widget/TextView;

    invoke-virtual {v2, v8, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1466
    new-instance v5, Landroid/view/View;

    invoke-direct {v5, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 1467
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v9, 0x0

    invoke-direct {v8, v3, p3, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 1468
    invoke-virtual {v2, v5, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1469
    invoke-static {v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts;->mono(I)Landroid/graphics/Typeface;

    move-result-object p3

    iget-object v4, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->pal:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;

    iget v4, v4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;->muted:I

    const/4 v5, 0x3

    invoke-static {p2, p3, v7, v4, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts;->text(Landroid/content/Context;Landroid/graphics/Typeface;FII)Landroid/widget/TextView;

    move-result-object p3

    iput-object p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;->hint:Landroid/widget/TextView;

    .line 1471
    iget-object p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;->hint:Landroid/widget/TextView;

    const v4, 0x800015

    invoke-virtual {p3, v4}, Landroid/widget/TextView;->setGravity(I)V

    .line 1472
    new-instance p3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {p3, v3, v6, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 1473
    const/high16 v4, 0x41400000    # 12.0f

    invoke-static {p1, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$mpx(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;F)I

    move-result v5

    invoke-virtual {p3, v5}, Landroid/widget/LinearLayout$LayoutParams;->setMarginStart(I)V

    .line 1474
    iget-object v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;->hint:Landroid/widget/TextView;

    invoke-virtual {v2, v5, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1475
    new-instance p3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p3, v0, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1476
    invoke-static {p1, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$mpx(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;F)I

    move-result v5

    iput v5, p3, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1477
    invoke-virtual {p0, v2, p3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1478
    new-instance p3, Landroid/widget/HorizontalScrollView;

    invoke-direct {p3, p2}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;)V

    iput-object p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;->chipsScroll:Landroid/widget/HorizontalScrollView;

    .line 1479
    iget-object p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;->chipsScroll:Landroid/widget/HorizontalScrollView;

    invoke-virtual {p3, v3}, Landroid/widget/HorizontalScrollView;->setHorizontalScrollBarEnabled(Z)V

    .line 1480
    iget-object p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;->chipsScroll:Landroid/widget/HorizontalScrollView;

    const/4 v2, 0x2

    invoke-virtual {p3, v2}, Landroid/widget/HorizontalScrollView;->setOverScrollMode(I)V

    .line 1481
    new-instance p3, Landroid/widget/LinearLayout;

    invoke-direct {p3, p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;->chips:Landroid/widget/LinearLayout;

    .line 1482
    iget-object p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;->chips:Landroid/widget/LinearLayout;

    invoke-virtual {p3, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1484
    iget-object p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;->chips:Landroid/widget/LinearLayout;

    invoke-virtual {p3, v3}, Landroid/widget/LinearLayout;->setBaselineAligned(Z)V

    .line 1485
    iget-object p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;->chips:Landroid/widget/LinearLayout;

    invoke-virtual {p3, v1, v3, v1, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1486
    iget-object p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;->chipsScroll:Landroid/widget/HorizontalScrollView;

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;->chips:Landroid/widget/LinearLayout;

    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    .line 1487
    const/high16 v7, 0x41f00000    # 30.0f

    invoke-static {p1, v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$mpx(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;F)I

    move-result v8

    invoke-direct {v5, v6, v8}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 1486
    invoke-virtual {p3, v2, v5}, Landroid/widget/HorizontalScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1488
    new-instance p3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-static {p1, v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$mpx(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;F)I

    move-result v2

    invoke-direct {p3, v0, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1489
    invoke-static {p1, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$mpx(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;F)I

    move-result v2

    iput v2, p3, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1490
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;->chipsScroll:Landroid/widget/HorizontalScrollView;

    invoke-virtual {p0, v2, p3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1491
    new-instance p3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CappedScroll;

    const/high16 v2, 0x43540000    # 212.0f

    invoke-static {p1, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$mpx(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;F)I

    move-result v2

    invoke-direct {p3, p2, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CappedScroll;-><init>(Landroid/content/Context;I)V

    iput-object p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;->gridScroll:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CappedScroll;

    .line 1492
    new-instance p3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$TrayGrid;

    invoke-direct {p3, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$TrayGrid;-><init>(Landroid/content/Context;)V

    iput-object p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;->grid:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$TrayGrid;

    .line 1493
    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;->grid:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$TrayGrid;

    invoke-virtual {p2, v1, v3, v1, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$TrayGrid;->setPadding(IIII)V

    .line 1494
    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;->gridScroll:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CappedScroll;

    iget-object p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;->grid:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$TrayGrid;

    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v1, v0, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p2, p3, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CappedScroll;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1496
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p2, v0, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1497
    invoke-static {p1, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$mpx(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;F)I

    move-result p1

    iput p1, p2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1498
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;->gridScroll:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CappedScroll;

    invoke-virtual {p0, p1, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1499
    return-void
.end method

.method private addChip(Ljava/lang/String;ZIZ)V
    .registers 7

    .line 1561
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Chip;

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Chip;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 1562
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    iget-object p1, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->pal:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;

    invoke-virtual {v0, p2, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Chip;->apply(ZLcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;)V

    .line 1563
    new-instance p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available$$ExternalSyntheticLambda0;

    invoke-direct {p1, p0, p3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available$$ExternalSyntheticLambda0;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;I)V

    invoke-virtual {v0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Chip;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1567
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    .line 1568
    const/high16 p3, 0x41f00000    # 30.0f

    invoke-static {p2, p3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$mpx(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;F)I

    move-result p2

    const/4 p3, -0x2

    invoke-direct {p1, p3, p2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1569
    if-nez p4, :cond_33

    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    const/high16 p3, 0x40c00000    # 6.0f

    invoke-static {p2, p3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$mpx(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;F)I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout$LayoutParams;->setMarginStart(I)V

    .line 1570
    :cond_33
    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;->chips:Landroid/widget/LinearLayout;

    invoke-virtual {p2, v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1571
    return-void
.end method


# virtual methods
.method bind(Ljava/util/List;ZLjava/lang/String;Z)V
    .registers 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$Tile;",
            ">;Z",
            "Ljava/lang/String;",
            "Z)V"
        }
    .end annotation

    .line 1504
    const/4 v0, 0x2

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-nez p2, :cond_1a

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_18

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p2

    iget p2, p2, Landroid/content/res/Configuration;->orientation:I

    if-ne p2, v0, :cond_18

    goto :goto_1a

    :cond_18
    move p2, v2

    goto :goto_1b

    :cond_1a
    :goto_1a
    move p2, v1

    .line 1507
    :goto_1b
    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    const/high16 v4, 0x41000000    # 8.0f

    invoke-static {v3, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$mpx(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;F)I

    move-result v3

    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    if-eqz p2, :cond_2a

    const/high16 v5, 0x41400000    # 12.0f

    goto :goto_2c

    :cond_2a
    const/high16 v5, 0x41b00000    # 22.0f

    :goto_2c
    invoke-static {v4, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$mpx(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;F)I

    move-result v4

    invoke-virtual {p0, v2, v3, v2, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;->setPadding(IIII)V

    .line 1508
    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;->handleBg:Landroid/graphics/drawable/GradientDrawable;

    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    iget-object v4, v4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->pal:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;

    iget v4, v4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;->dotInactive:I

    invoke-virtual {v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 1509
    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;->title:Landroid/widget/TextView;

    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    iget-object v4, v4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->pal:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;

    iget v4, v4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;->onTileOff:I

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1510
    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;->count:Landroid/widget/TextView;

    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    iget-object v4, v4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->pal:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;

    iget v4, v4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;->accentText:I

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1511
    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;->count:Landroid/widget/TextView;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v4

    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1512
    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;->hint:Landroid/widget/TextView;

    invoke-virtual {v3, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1513
    iget-object p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;->hint:Landroid/widget/TextView;

    if-eqz p4, :cond_71

    iget-object p4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    iget-object p4, p4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->pal:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;

    iget p4, p4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;->accentText:I

    goto :goto_77

    :cond_71
    iget-object p4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    iget-object p4, p4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->pal:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;

    iget p4, p4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;->muted:I

    :goto_77
    invoke-virtual {p3, p4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1514
    iget-object p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;->chipsScroll:Landroid/widget/HorizontalScrollView;

    const/16 p4, 0x8

    if-eqz p2, :cond_82

    move v3, p4

    goto :goto_83

    :cond_82
    move v3, v2

    :goto_83
    invoke-virtual {p3, v3}, Landroid/widget/HorizontalScrollView;->setVisibility(I)V

    .line 1515
    iget-object p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;->gridScroll:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CappedScroll;

    if-eqz p2, :cond_8b

    goto :goto_8c

    :cond_8b
    move p4, v2

    :goto_8c
    invoke-virtual {p3, p4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CappedScroll;->setVisibility(I)V

    .line 1516
    if-eqz p2, :cond_92

    return-void

    .line 1518
    :cond_92
    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileRules;->groupAndSort(Ljava/util/List;)Ljava/util/List;

    move-result-object p2

    .line 1519
    iget p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;->category:I

    const/4 p4, -0x1

    if-ltz p3, :cond_ac

    iget p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;->category:I

    invoke-interface {p2, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/util/List;

    invoke-interface {p3}, Ljava/util/List;->isEmpty()Z

    move-result p3

    if-nez p3, :cond_ac

    iget p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;->category:I

    goto :goto_ad

    :cond_ac
    move p3, p4

    .line 1520
    :goto_ad
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 1521
    if-gez p3, :cond_c8

    .line 1522
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_b8
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_d1

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    goto :goto_b8

    .line 1524
    :cond_c8
    invoke-interface {p2, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Collection;

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 1526
    :cond_d1
    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;->chips:Landroid/widget/LinearLayout;

    invoke-virtual {v4}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 1527
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;->getContext()Landroid/content/Context;

    move-result-object v4

    iget-object v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    invoke-static {v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$fgetstrings(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;

    move-result-object v5

    iget-object v5, v5, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;->all:Ljava/lang/String;

    const-string v6, "ichthys_qs_edit_category_all"

    invoke-static {v4, v6, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts;->str(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-gez p3, :cond_ec

    move v5, v1

    goto :goto_ed

    :cond_ec
    move v5, v2

    :goto_ed
    invoke-direct {p0, v4, v5, p4, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;->addChip(Ljava/lang/String;ZIZ)V

    .line 1528
    move p4, v2

    :goto_f1
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v4

    if-ge p4, v4, :cond_123

    .line 1529
    invoke-interface {p2, p4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_104

    goto :goto_120

    .line 1530
    :cond_104
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;->getContext()Landroid/content/Context;

    move-result-object v4

    sget-object v5, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileRules;->CATEGORY_LABEL_RES:[Ljava/lang/String;

    aget-object v5, v5, p4

    sget-object v6, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileRules;->CATEGORY_LABEL_EN:[Ljava/lang/String;

    aget-object v6, v6, p4

    .line 1531
    invoke-static {v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 1530
    invoke-static {v4, v5, v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts;->str(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-ne p3, p4, :cond_11c

    move v5, v1

    goto :goto_11d

    :cond_11c
    move v5, v2

    :goto_11d
    invoke-direct {p0, v4, v5, p4, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;->addChip(Ljava/lang/String;ZIZ)V

    .line 1528
    :goto_120
    add-int/lit8 p4, p4, 0x1

    goto :goto_f1

    .line 1533
    :cond_123
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    .line 1534
    new-instance p3, Ljava/util/HashSet;

    invoke-direct {p3}, Ljava/util/HashSet;-><init>()V

    .line 1535
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;->getContext()Landroid/content/Context;

    move-result-object p4

    .line 1536
    const-string v1, "Add %1$s to the last position"

    invoke-static {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 1535
    const-string v2, "accessibility_qs_edit_named_tile_add_action"

    invoke-static {p4, v2, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts;->str(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p4

    .line 1537
    invoke-virtual {v3}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_141
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_181

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$Tile;

    .line 1538
    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;->page:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Page;

    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;->views:Ljava/util/HashMap;

    iget-object v5, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$Tile;->spec:Ljava/lang/String;

    invoke-virtual {v3, v4, v5, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Page;->tileView(Ljava/util/HashMap;Ljava/lang/String;I)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;

    move-result-object v3

    .line 1539
    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    iget-object v4, v4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->pal:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;

    invoke-virtual {v3, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->restyle(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;)V

    .line 1540
    iget-object v4, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$Tile;->label:Ljava/lang/CharSequence;

    invoke-interface {v4}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v4

    iput-object v4, v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->description:Ljava/lang/String;

    .line 1541
    iget-object v4, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$Tile;->label:Ljava/lang/CharSequence;

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v4

    invoke-static {p4, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$smfmt(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    .line 1542
    new-instance v5, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available$1;

    invoke-direct {v5, p0, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available$1;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;Ljava/lang/String;)V

    invoke-virtual {v3, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->setAccessibilityDelegate(Landroid/view/View$AccessibilityDelegate;)V

    .line 1550
    invoke-virtual {p2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1551
    iget-object v2, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$Tile;->spec:Ljava/lang/String;

    invoke-virtual {p3, v2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 1552
    goto :goto_141

    .line 1553
    :cond_181
    iget-object p4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;->views:Ljava/util/HashMap;

    invoke-virtual {p4}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    move-result-object p4

    invoke-interface {p4, p3}, Ljava/util/Set;->retainAll(Ljava/util/Collection;)Z

    .line 1554
    new-instance p3, Ljava/util/ArrayList;

    invoke-direct {p3}, Ljava/util/ArrayList;-><init>()V

    .line 1555
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_193
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p4

    if-eqz p4, :cond_1a5

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$Tile;

    iget-object p4, p4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$Tile;->label:Ljava/lang/CharSequence;

    invoke-virtual {p3, p4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_193

    .line 1556
    :cond_1a5
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;->grid:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$TrayGrid;

    invoke-virtual {p1, p3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$TrayGrid;->setNames(Ljava/util/List;)V

    .line 1557
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;->grid:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$TrayGrid;

    invoke-virtual {p1, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$TrayGrid;->setChildren(Ljava/util/List;)V

    .line 1558
    return-void
.end method

.method synthetic lambda$addChip$0$com-android-systemui-samsung-quicksetting-shoal-ShoalEditView$Available(ILandroid/view/View;)V
    .registers 3

    .line 1564
    iput p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;->category:I

    .line 1565
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;->page:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Page;

    invoke-virtual {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Page;->render()V

    .line 1566
    return-void
.end method
