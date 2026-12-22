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

    .line 1425
    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    .line 1426
    invoke-direct {p0, p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1415
    const/4 v0, -0x1

    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;->category:I

    .line 1417
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    iput-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;->handleBg:Landroid/graphics/drawable/GradientDrawable;

    .line 1423
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;->views:Ljava/util/HashMap;

    .line 1427
    iput-object p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;->page:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Page;

    .line 1428
    const/4 p3, 0x1

    invoke-virtual {p0, p3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;->setOrientation(I)V

    .line 1429
    const/high16 v1, 0x41800000    # 16.0f

    invoke-static {p1, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$mpx(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;F)I

    move-result v1

    .line 1430
    new-instance v2, Landroid/view/View;

    invoke-direct {v2, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;->handle:Landroid/view/View;

    .line 1431
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;->handleBg:Landroid/graphics/drawable/GradientDrawable;

    const v3, 0x461c4000    # 10000.0f

    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 1432
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;->handle:Landroid/view/View;

    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;->handleBg:Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {v2, v3}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1433
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x42100000    # 36.0f

    invoke-static {p1, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$mpx(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;F)I

    move-result v3

    const/high16 v4, 0x40800000    # 4.0f

    invoke-static {p1, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$mpx(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;F)I

    move-result v4

    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1434
    iput p3, v2, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    .line 1435
    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;->handle:Landroid/view/View;

    invoke-virtual {p0, v3, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1436
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1437
    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1438
    const/16 v4, 0x10

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1439
    invoke-virtual {v2, v1, v3, v1, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1440
    const/16 v4, 0x258

    invoke-static {v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts;->display(I)Landroid/graphics/Typeface;

    move-result-object v4

    iget-object v5, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->pal:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;

    iget v5, v5, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;->onTileOff:I

    const/high16 v6, 0x41700000    # 15.0f

    invoke-static {p2, v4, v6, v5, p3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts;->text(Landroid/content/Context;Landroid/graphics/Typeface;FII)Landroid/widget/TextView;

    move-result-object v4

    iput-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;->title:Landroid/widget/TextView;

    .line 1441
    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;->title:Landroid/widget/TextView;

    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$fgetstrings(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;

    move-result-object v5

    iget-object v5, v5, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;->available:Ljava/lang/String;

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1442
    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;->title:Landroid/widget/TextView;

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1443
    const/16 v4, 0x190

    invoke-static {v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts;->mono(I)Landroid/graphics/Typeface;

    move-result-object v5

    iget-object v6, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->pal:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;

    iget v6, v6, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;->accentText:I

    const/high16 v7, 0x41300000    # 11.0f

    invoke-static {p2, v5, v7, v6, p3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts;->text(Landroid/content/Context;Landroid/graphics/Typeface;FII)Landroid/widget/TextView;

    move-result-object v5

    iput-object v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;->count:Landroid/widget/TextView;

    .line 1444
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x2

    invoke-direct {v5, v6, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1445
    const/high16 v8, 0x41000000    # 8.0f

    invoke-static {p1, v8}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$mpx(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;F)I

    move-result v8

    invoke-virtual {v5, v8}, Landroid/widget/LinearLayout$LayoutParams;->setMarginStart(I)V

    .line 1446
    iget-object v8, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;->count:Landroid/widget/TextView;

    invoke-virtual {v2, v8, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1447
    new-instance v5, Landroid/view/View;

    invoke-direct {v5, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 1448
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v9, 0x0

    invoke-direct {v8, v3, p3, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 1449
    invoke-virtual {v2, v5, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1450
    invoke-static {v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts;->mono(I)Landroid/graphics/Typeface;

    move-result-object v4

    iget-object v5, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->pal:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;

    iget v5, v5, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;->muted:I

    invoke-static {p2, v4, v7, v5, p3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts;->text(Landroid/content/Context;Landroid/graphics/Typeface;FII)Landroid/widget/TextView;

    move-result-object p3

    iput-object p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;->hint:Landroid/widget/TextView;

    .line 1452
    iget-object p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;->hint:Landroid/widget/TextView;

    const v4, 0x800015

    invoke-virtual {p3, v4}, Landroid/widget/TextView;->setGravity(I)V

    .line 1453
    new-instance p3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {p3, v3, v6, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 1454
    const/high16 v4, 0x41400000    # 12.0f

    invoke-static {p1, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$mpx(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;F)I

    move-result v5

    invoke-virtual {p3, v5}, Landroid/widget/LinearLayout$LayoutParams;->setMarginStart(I)V

    .line 1455
    iget-object v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;->hint:Landroid/widget/TextView;

    invoke-virtual {v2, v5, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1456
    new-instance p3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p3, v0, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1457
    invoke-static {p1, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$mpx(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;F)I

    move-result v5

    iput v5, p3, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1458
    invoke-virtual {p0, v2, p3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1459
    new-instance p3, Landroid/widget/HorizontalScrollView;

    invoke-direct {p3, p2}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;)V

    iput-object p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;->chipsScroll:Landroid/widget/HorizontalScrollView;

    .line 1460
    iget-object p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;->chipsScroll:Landroid/widget/HorizontalScrollView;

    invoke-virtual {p3, v3}, Landroid/widget/HorizontalScrollView;->setHorizontalScrollBarEnabled(Z)V

    .line 1461
    iget-object p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;->chipsScroll:Landroid/widget/HorizontalScrollView;

    const/4 v2, 0x2

    invoke-virtual {p3, v2}, Landroid/widget/HorizontalScrollView;->setOverScrollMode(I)V

    .line 1462
    new-instance p3, Landroid/widget/LinearLayout;

    invoke-direct {p3, p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;->chips:Landroid/widget/LinearLayout;

    .line 1463
    iget-object p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;->chips:Landroid/widget/LinearLayout;

    invoke-virtual {p3, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1464
    iget-object p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;->chips:Landroid/widget/LinearLayout;

    invoke-virtual {p3, v1, v3, v1, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1465
    iget-object p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;->chipsScroll:Landroid/widget/HorizontalScrollView;

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;->chips:Landroid/widget/LinearLayout;

    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    .line 1466
    const/high16 v7, 0x41f00000    # 30.0f

    invoke-static {p1, v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$mpx(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;F)I

    move-result v8

    invoke-direct {v5, v6, v8}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 1465
    invoke-virtual {p3, v2, v5}, Landroid/widget/HorizontalScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1467
    new-instance p3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-static {p1, v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$mpx(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;F)I

    move-result v2

    invoke-direct {p3, v0, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1468
    invoke-static {p1, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$mpx(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;F)I

    move-result v2

    iput v2, p3, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1469
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;->chipsScroll:Landroid/widget/HorizontalScrollView;

    invoke-virtual {p0, v2, p3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1470
    new-instance p3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CappedScroll;

    const/high16 v2, 0x43540000    # 212.0f

    invoke-static {p1, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$mpx(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;F)I

    move-result v2

    invoke-direct {p3, p2, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CappedScroll;-><init>(Landroid/content/Context;I)V

    iput-object p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;->gridScroll:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CappedScroll;

    .line 1471
    new-instance p3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$TrayGrid;

    invoke-direct {p3, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$TrayGrid;-><init>(Landroid/content/Context;)V

    iput-object p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;->grid:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$TrayGrid;

    .line 1472
    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;->grid:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$TrayGrid;

    invoke-virtual {p2, v1, v3, v1, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$TrayGrid;->setPadding(IIII)V

    .line 1473
    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;->gridScroll:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CappedScroll;

    iget-object p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;->grid:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$TrayGrid;

    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v1, v0, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p2, p3, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CappedScroll;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1475
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p2, v0, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1476
    invoke-static {p1, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$mpx(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;F)I

    move-result p1

    iput p1, p2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1477
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;->gridScroll:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CappedScroll;

    invoke-virtual {p0, p1, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1478
    return-void
.end method

.method private addChip(Ljava/lang/String;ZIZ)V
    .registers 7

    .line 1533
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Chip;

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Chip;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 1534
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    iget-object p1, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->pal:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;

    invoke-virtual {v0, p2, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Chip;->apply(ZLcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;)V

    .line 1535
    new-instance p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available$$ExternalSyntheticLambda0;

    invoke-direct {p1, p0, p3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available$$ExternalSyntheticLambda0;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;I)V

    invoke-virtual {v0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Chip;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1539
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    .line 1540
    const/high16 p3, 0x41f00000    # 30.0f

    invoke-static {p2, p3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$mpx(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;F)I

    move-result p2

    const/4 p3, -0x2

    invoke-direct {p1, p3, p2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1541
    if-nez p4, :cond_33

    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    const/high16 p3, 0x40c00000    # 6.0f

    invoke-static {p2, p3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$mpx(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;F)I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout$LayoutParams;->setMarginStart(I)V

    .line 1542
    :cond_33
    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;->chips:Landroid/widget/LinearLayout;

    invoke-virtual {p2, v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1543
    return-void
.end method


# virtual methods
.method bind(Ljava/util/List;ZLjava/lang/String;Z)V
    .registers 10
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

    .line 1482
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    const/high16 v1, 0x41000000    # 8.0f

    invoke-static {v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$mpx(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;F)I

    move-result v0

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    if-eqz p2, :cond_f

    const/high16 v2, 0x41400000    # 12.0f

    goto :goto_11

    :cond_f
    const/high16 v2, 0x41b00000    # 22.0f

    :goto_11
    invoke-static {v1, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$mpx(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;F)I

    move-result v1

    const/4 v2, 0x0

    invoke-virtual {p0, v2, v0, v2, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;->setPadding(IIII)V

    .line 1483
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;->handleBg:Landroid/graphics/drawable/GradientDrawable;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    iget-object v1, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->pal:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;

    iget v1, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;->dotInactive:I

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 1484
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;->title:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    iget-object v1, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->pal:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;

    iget v1, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;->onTileOff:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1485
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;->count:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    iget-object v1, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->pal:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;

    iget v1, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;->accentText:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1486
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;->count:Landroid/widget/TextView;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1487
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;->hint:Landroid/widget/TextView;

    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1488
    iget-object p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;->hint:Landroid/widget/TextView;

    if-eqz p4, :cond_57

    iget-object p4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    iget-object p4, p4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->pal:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;

    iget p4, p4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;->accentText:I

    goto :goto_5d

    :cond_57
    iget-object p4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    iget-object p4, p4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->pal:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;

    iget p4, p4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;->muted:I

    :goto_5d
    invoke-virtual {p3, p4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1489
    iget-object p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;->chipsScroll:Landroid/widget/HorizontalScrollView;

    const/16 p4, 0x8

    if-eqz p2, :cond_68

    move v0, p4

    goto :goto_69

    :cond_68
    move v0, v2

    :goto_69
    invoke-virtual {p3, v0}, Landroid/widget/HorizontalScrollView;->setVisibility(I)V

    .line 1490
    iget-object p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;->gridScroll:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CappedScroll;

    if-eqz p2, :cond_71

    goto :goto_72

    :cond_71
    move p4, v2

    :goto_72
    invoke-virtual {p3, p4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CappedScroll;->setVisibility(I)V

    .line 1491
    if-eqz p2, :cond_78

    return-void

    .line 1493
    :cond_78
    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileRules;->groupAndSort(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    .line 1494
    iget p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;->category:I

    const/4 p3, -0x1

    if-ltz p2, :cond_92

    iget p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;->category:I

    invoke-interface {p1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/util/List;

    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_92

    iget p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;->category:I

    goto :goto_93

    :cond_92
    move p2, p3

    .line 1495
    :goto_93
    new-instance p4, Ljava/util/ArrayList;

    invoke-direct {p4}, Ljava/util/ArrayList;-><init>()V

    .line 1496
    if-gez p2, :cond_ae

    .line 1497
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_9e
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_b7

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    invoke-virtual {p4, v1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    goto :goto_9e

    .line 1499
    :cond_ae
    invoke-interface {p1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Collection;

    invoke-virtual {p4, v0}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 1501
    :cond_b7
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;->chips:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 1502
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    invoke-static {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$fgetstrings(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;

    move-result-object v1

    iget-object v1, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;->all:Ljava/lang/String;

    const-string v3, "ichthys_qs_edit_category_all"

    invoke-static {v0, v3, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts;->str(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    if-gez p2, :cond_d3

    move v3, v1

    goto :goto_d4

    :cond_d3
    move v3, v2

    :goto_d4
    invoke-direct {p0, v0, v3, p3, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;->addChip(Ljava/lang/String;ZIZ)V

    .line 1503
    move p3, v2

    :goto_d8
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-ge p3, v0, :cond_10a

    .line 1504
    invoke-interface {p1, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_eb

    goto :goto_107

    .line 1505
    :cond_eb
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;->getContext()Landroid/content/Context;

    move-result-object v0

    sget-object v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileRules;->CATEGORY_LABEL_RES:[Ljava/lang/String;

    aget-object v3, v3, p3

    sget-object v4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileRules;->CATEGORY_LABEL_EN:[Ljava/lang/String;

    aget-object v4, v4, p3

    .line 1506
    invoke-static {v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 1505
    invoke-static {v0, v3, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts;->str(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-ne p2, p3, :cond_103

    move v3, v1

    goto :goto_104

    :cond_103
    move v3, v2

    :goto_104
    invoke-direct {p0, v0, v3, p3, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;->addChip(Ljava/lang/String;ZIZ)V

    .line 1503
    :goto_107
    add-int/lit8 p3, p3, 0x1

    goto :goto_d8

    .line 1508
    :cond_10a
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 1509
    new-instance p2, Ljava/util/HashSet;

    invoke-direct {p2}, Ljava/util/HashSet;-><init>()V

    .line 1510
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;->getContext()Landroid/content/Context;

    move-result-object p3

    .line 1511
    const-string v0, "Add %1$s to the last position"

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1510
    const-string v1, "accessibility_qs_edit_named_tile_add_action"

    invoke-static {p3, v1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts;->str(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    .line 1512
    invoke-virtual {p4}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p4

    :goto_128
    invoke-interface {p4}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_169

    invoke-interface {p4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$Tile;

    .line 1513
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;->page:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Page;

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;->views:Ljava/util/HashMap;

    iget-object v3, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$Tile;->spec:Ljava/lang/String;

    const/4 v4, 0x2

    invoke-virtual {v1, v2, v3, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Page;->tileView(Ljava/util/HashMap;Ljava/lang/String;I)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;

    move-result-object v1

    .line 1514
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    iget-object v2, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->pal:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;

    invoke-virtual {v1, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->restyle(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;)V

    .line 1515
    iget-object v2, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$Tile;->label:Ljava/lang/CharSequence;

    invoke-interface {v2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v2

    iput-object v2, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->description:Ljava/lang/String;

    .line 1516
    iget-object v2, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$Tile;->label:Ljava/lang/CharSequence;

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {p3, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$smfmt(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    .line 1517
    new-instance v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available$1;

    invoke-direct {v3, p0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available$1;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;Ljava/lang/String;)V

    invoke-virtual {v1, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->setAccessibilityDelegate(Landroid/view/View$AccessibilityDelegate;)V

    .line 1525
    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1526
    iget-object v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$Tile;->spec:Ljava/lang/String;

    invoke-virtual {p2, v0}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 1527
    goto :goto_128

    .line 1528
    :cond_169
    iget-object p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;->views:Ljava/util/HashMap;

    invoke-virtual {p3}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    move-result-object p3

    invoke-interface {p3, p2}, Ljava/util/Set;->retainAll(Ljava/util/Collection;)Z

    .line 1529
    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;->grid:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$TrayGrid;

    invoke-virtual {p2, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$TrayGrid;->setChildren(Ljava/util/List;)V

    .line 1530
    return-void
.end method

.method synthetic lambda$addChip$0$com-android-systemui-samsung-quicksetting-shoal-ShoalEditView$Available(ILandroid/view/View;)V
    .registers 3

    .line 1536
    iput p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;->category:I

    .line 1537
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;->page:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Page;

    invoke-virtual {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Page;->render()V

    .line 1538
    return-void
.end method
