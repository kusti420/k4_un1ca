.class final Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Options;
.super Landroid/widget/LinearLayout;
.source "ShoalEditView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x10
    name = "Options"
.end annotation


# instance fields
.field final actions:Landroid/widget/LinearLayout;

.field private final chevron:Landroid/view/View;

.field private final deselect:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$RoundButton;

.field private final folded:Landroid/widget/LinearLayout;

.field private final foldedBg:Landroid/graphics/drawable/GradientDrawable;

.field private final foldedCount:Landroid/widget/TextView;

.field private final foldedLabel:Landroid/widget/TextView;

.field private final name:Landroid/widget/TextView;

.field private final place:Landroid/widget/TextView;

.field private final ring:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$IconRing;

.field final synthetic this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;


# direct methods
.method constructor <init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;Landroid/content/Context;Ljava/lang/Runnable;)V
    .registers 22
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

    .line 1576
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    iput-object v1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Options;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    .line 1577
    invoke-direct {v0, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1573
    new-instance v4, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v4}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    iput-object v4, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Options;->foldedBg:Landroid/graphics/drawable/GradientDrawable;

    .line 1578
    const/4 v4, 0x1

    invoke-virtual {v0, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Options;->setOrientation(I)V

    .line 1579
    const/high16 v5, 0x41800000    # 16.0f

    invoke-static {v1, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$mpx(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;F)I

    move-result v6

    .line 1581
    const/high16 v7, 0x41600000    # 14.0f

    invoke-static {v1, v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$mpx(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;F)I

    move-result v8

    const/high16 v9, 0x41900000    # 18.0f

    invoke-static {v1, v9}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$mpx(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;F)I

    move-result v9

    invoke-virtual {v0, v6, v8, v6, v9}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Options;->setPadding(IIII)V

    .line 1582
    new-instance v6, Landroid/widget/LinearLayout;

    invoke-direct {v6, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1583
    const/4 v8, 0x0

    invoke-virtual {v6, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1584
    const/16 v9, 0x10

    invoke-virtual {v6, v9}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1585
    new-instance v10, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$IconRing;

    invoke-direct {v10, v1, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$IconRing;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;Landroid/content/Context;)V

    iput-object v10, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Options;->ring:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$IconRing;

    .line 1586
    iget-object v10, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Options;->ring:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$IconRing;

    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v12, 0x42200000    # 40.0f

    invoke-static {v1, v12}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$mpx(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;F)I

    move-result v13

    invoke-static {v1, v12}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$mpx(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;F)I

    move-result v12

    invoke-direct {v11, v13, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v10, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1587
    new-instance v10, Landroid/widget/LinearLayout;

    invoke-direct {v10, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1588
    invoke-virtual {v10, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1589
    const/16 v11, 0x258

    invoke-static {v11}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts;->text(I)Landroid/graphics/Typeface;

    move-result-object v12

    iget-object v13, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->pal:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;

    iget v13, v13, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;->onTileOff:I

    const/high16 v14, 0x41700000    # 15.0f

    invoke-static {v2, v12, v14, v13, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts;->text(Landroid/content/Context;Landroid/graphics/Typeface;FII)Landroid/widget/TextView;

    move-result-object v12

    iput-object v12, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Options;->name:Landroid/widget/TextView;

    .line 1590
    iget-object v12, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Options;->name:Landroid/widget/TextView;

    invoke-virtual {v10, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1591
    const/16 v12, 0x190

    invoke-static {v12}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts;->mono(I)Landroid/graphics/Typeface;

    move-result-object v13

    iget-object v14, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->pal:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;

    iget v14, v14, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;->muted:I

    const/high16 v15, 0x41300000    # 11.0f

    invoke-static {v2, v13, v15, v14, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts;->text(Landroid/content/Context;Landroid/graphics/Typeface;FII)Landroid/widget/TextView;

    move-result-object v13

    iput-object v13, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Options;->place:Landroid/widget/TextView;

    .line 1592
    new-instance v13, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v14, -0x2

    invoke-direct {v13, v14, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1593
    move/from16 v16, v11

    const/high16 v11, 0x40000000    # 2.0f

    invoke-static {v1, v11}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$mpx(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;F)I

    move-result v11

    iput v11, v13, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1594
    iget-object v11, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Options;->place:Landroid/widget/TextView;

    invoke-virtual {v10, v11, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1595
    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v13, 0x3f800000    # 1.0f

    invoke-direct {v11, v8, v14, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 1596
    move/from16 v17, v12

    const/high16 v12, 0x41400000    # 12.0f

    invoke-static {v1, v12}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$mpx(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;F)I

    move-result v13

    invoke-virtual {v11, v13}, Landroid/widget/LinearLayout$LayoutParams;->setMarginStart(I)V

    .line 1597
    invoke-virtual {v6, v10, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1598
    new-instance v10, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$RoundButton;

    invoke-static {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$fgetstrings(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;

    move-result-object v11

    iget-object v11, v11, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;->deselect:Ljava/lang/String;

    iget-object v13, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->pal:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;

    const/4 v14, 0x2

    invoke-direct {v10, v2, v14, v11, v13}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$RoundButton;-><init>(Landroid/content/Context;ILjava/lang/String;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;)V

    iput-object v10, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Options;->deselect:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$RoundButton;

    .line 1599
    iget-object v10, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Options;->deselect:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$RoundButton;

    new-instance v11, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Options$$ExternalSyntheticLambda0;

    invoke-direct {v11, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Options$$ExternalSyntheticLambda0;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v10, v11}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$RoundButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1600
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v11, 0x42100000    # 36.0f

    invoke-static {v1, v11}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$mpx(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;F)I

    move-result v13

    invoke-static {v1, v11}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$mpx(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;F)I

    move-result v11

    invoke-direct {v10, v13, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1601
    invoke-static {v1, v12}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$mpx(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;F)I

    move-result v11

    invoke-virtual {v10, v11}, Landroid/widget/LinearLayout$LayoutParams;->setMarginStart(I)V

    .line 1602
    iget-object v11, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Options;->deselect:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$RoundButton;

    invoke-virtual {v6, v11, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1603
    invoke-virtual {v0, v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Options;->addView(Landroid/view/View;)V

    .line 1604
    new-instance v6, Landroid/widget/LinearLayout;

    invoke-direct {v6, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v6, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Options;->actions:Landroid/widget/LinearLayout;

    .line 1605
    iget-object v6, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Options;->actions:Landroid/widget/LinearLayout;

    invoke-virtual {v6, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1606
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v10, 0x42300000    # 44.0f

    invoke-static {v1, v10}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$mpx(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;F)I

    move-result v11

    const/4 v12, -0x1

    invoke-direct {v6, v12, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1607
    invoke-static {v1, v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$mpx(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;F)I

    move-result v11

    iput v11, v6, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1608
    iget-object v11, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Options;->actions:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v11, v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Options;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1610
    new-instance v6, Landroid/widget/LinearLayout;

    invoke-direct {v6, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v6, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Options;->folded:Landroid/widget/LinearLayout;

    .line 1611
    iget-object v6, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Options;->folded:Landroid/widget/LinearLayout;

    invoke-virtual {v6, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1612
    iget-object v6, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Options;->folded:Landroid/widget/LinearLayout;

    invoke-virtual {v6, v9}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1613
    iget-object v6, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Options;->folded:Landroid/widget/LinearLayout;

    invoke-static {v1, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$mpx(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;F)I

    move-result v9

    invoke-static {v1, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$mpx(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;F)I

    move-result v11

    invoke-virtual {v6, v9, v8, v11, v8}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1614
    iget-object v6, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Options;->foldedBg:Landroid/graphics/drawable/GradientDrawable;

    const v9, 0x461c4000    # 10000.0f

    invoke-virtual {v6, v9}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 1615
    iget-object v6, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Options;->folded:Landroid/widget/LinearLayout;

    iget-object v9, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Options;->foldedBg:Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {v6, v9}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1616
    iget-object v6, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Options;->folded:Landroid/widget/LinearLayout;

    invoke-virtual {v6, v4}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 1617
    iget-object v6, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Options;->folded:Landroid/widget/LinearLayout;

    new-instance v9, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Options$$ExternalSyntheticLambda1;

    invoke-direct {v9, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Options$$ExternalSyntheticLambda1;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v6, v9}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1618
    invoke-static/range {v16 .. v16}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts;->text(I)Landroid/graphics/Typeface;

    move-result-object v3

    iget-object v6, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->pal:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;

    iget v6, v6, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;->label:I

    const/high16 v9, 0x41500000    # 13.0f

    invoke-static {v2, v3, v9, v6, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts;->text(Landroid/content/Context;Landroid/graphics/Typeface;FII)Landroid/widget/TextView;

    move-result-object v3

    iput-object v3, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Options;->foldedLabel:Landroid/widget/TextView;

    .line 1619
    iget-object v3, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Options;->foldedLabel:Landroid/widget/TextView;

    invoke-static {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$fgetstrings(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;

    move-result-object v6

    iget-object v6, v6, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;->available:Ljava/lang/String;

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1620
    iget-object v3, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Options;->folded:Landroid/widget/LinearLayout;

    iget-object v6, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Options;->foldedLabel:Landroid/widget/TextView;

    invoke-virtual {v3, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1621
    invoke-static/range {v17 .. v17}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts;->mono(I)Landroid/graphics/Typeface;

    move-result-object v3

    iget-object v6, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->pal:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;

    iget v6, v6, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;->accentText:I

    invoke-static {v2, v3, v15, v6, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts;->text(Landroid/content/Context;Landroid/graphics/Typeface;FII)Landroid/widget/TextView;

    move-result-object v3

    iput-object v3, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Options;->foldedCount:Landroid/widget/TextView;

    .line 1622
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x2

    invoke-direct {v3, v6, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1623
    const/high16 v6, 0x41000000    # 8.0f

    invoke-static {v1, v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$mpx(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;F)I

    move-result v9

    invoke-virtual {v3, v9}, Landroid/widget/LinearLayout$LayoutParams;->setMarginStart(I)V

    .line 1624
    iget-object v9, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Options;->folded:Landroid/widget/LinearLayout;

    iget-object v11, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Options;->foldedCount:Landroid/widget/TextView;

    invoke-virtual {v9, v11, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1625
    new-instance v3, Landroid/view/View;

    invoke-direct {v3, v2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 1626
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v11, 0x3f800000    # 1.0f

    invoke-direct {v9, v8, v4, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 1627
    invoke-static {v1, v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$mpx(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;F)I

    move-result v4

    invoke-virtual {v9, v4}, Landroid/widget/LinearLayout$LayoutParams;->setMarginStart(I)V

    .line 1628
    iget-object v4, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Options;->folded:Landroid/widget/LinearLayout;

    invoke-virtual {v4, v3, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1629
    new-instance v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$GlyphView;

    const/4 v4, 0x3

    invoke-direct {v3, v1, v2, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$GlyphView;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;Landroid/content/Context;I)V

    iput-object v3, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Options;->chevron:Landroid/view/View;

    .line 1630
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-static {v1, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$mpx(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;F)I

    move-result v3

    invoke-static {v1, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$mpx(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;F)I

    move-result v4

    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1631
    invoke-static {v1, v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$mpx(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;F)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout$LayoutParams;->setMarginStart(I)V

    .line 1632
    iget-object v3, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Options;->folded:Landroid/widget/LinearLayout;

    iget-object v4, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Options;->chevron:Landroid/view/View;

    invoke-virtual {v3, v4, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1633
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-static {v1, v10}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$mpx(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;F)I

    move-result v3

    invoke-direct {v2, v12, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1634
    invoke-static {v1, v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$mpx(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;F)I

    move-result v1

    iput v1, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1635
    iget-object v1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Options;->folded:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Options;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1636
    return-void
.end method

.method static synthetic lambda$new$0(Ljava/lang/Runnable;Landroid/view/View;)V
    .registers 2

    .line 1599
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method static synthetic lambda$new$1(Ljava/lang/Runnable;Landroid/view/View;)V
    .registers 2

    .line 1617
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method


# virtual methods
.method bind(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$Tile;Ljava/lang/String;I)V
    .registers 5

    .line 1644
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Options;->ring:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$IconRing;

    invoke-virtual {v0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$IconRing;->bind(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$Tile;)V

    .line 1645
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Options;->name:Landroid/widget/TextView;

    iget-object p1, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$Tile;->label:Ljava/lang/CharSequence;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1646
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Options;->name:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Options;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    iget-object v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->pal:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;

    iget v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;->onTileOff:I

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1647
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Options;->place:Landroid/widget/TextView;

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1648
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Options;->place:Landroid/widget/TextView;

    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Options;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    iget-object p2, p2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->pal:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;

    iget p2, p2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;->muted:I

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1649
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Options;->deselect:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$RoundButton;

    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Options;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    iget-object p2, p2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->pal:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;

    invoke-virtual {p1, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$RoundButton;->restyle(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;)V

    .line 1650
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Options;->foldedBg:Landroid/graphics/drawable/GradientDrawable;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 1651
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Options;->foldedBg:Landroid/graphics/drawable/GradientDrawable;

    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Options;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {p2, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$mpx(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;F)I

    move-result p2

    const/4 v0, 0x1

    invoke-static {v0, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Options;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    iget-object v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->pal:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;

    iget v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;->hairline:I

    invoke-virtual {p1, p2, v0}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 1652
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Options;->foldedLabel:Landroid/widget/TextView;

    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Options;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    iget-object p2, p2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->pal:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;

    iget p2, p2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;->label:I

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1653
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Options;->foldedCount:Landroid/widget/TextView;

    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Options;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    iget-object p2, p2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->pal:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;

    iget p2, p2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;->accentText:I

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1654
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Options;->foldedCount:Landroid/widget/TextView;

    invoke-static {p3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1655
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Options;->chevron:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->invalidate()V

    .line 1656
    return-void
.end method

.method relabel()V
    .registers 3

    .line 1639
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Options;->foldedLabel:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Options;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    invoke-static {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$fgetstrings(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;

    move-result-object v1

    iget-object v1, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;->available:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1640
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Options;->deselect:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$RoundButton;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Options;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    invoke-static {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$fgetstrings(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;

    move-result-object v1

    iget-object v1, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;->deselect:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$RoundButton;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 1641
    return-void
.end method

.method varargs setActions([Landroid/view/View;)V
    .registers 7

    .line 1660
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Options;->actions:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 1661
    const/4 v0, 0x0

    move v1, v0

    :goto_7
    array-length v2, p1

    if-ge v1, v2, :cond_29

    .line 1662
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {v2, v0, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 1663
    if-lez v1, :cond_1f

    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Options;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    const/high16 v4, 0x41000000    # 8.0f

    invoke-static {v3, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$mpx(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;F)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout$LayoutParams;->setMarginStart(I)V

    .line 1664
    :cond_1f
    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Options;->actions:Landroid/widget/LinearLayout;

    aget-object v4, p1, v1

    invoke-virtual {v3, v4, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1661
    add-int/lit8 v1, v1, 0x1

    goto :goto_7

    .line 1666
    :cond_29
    return-void
.end method
