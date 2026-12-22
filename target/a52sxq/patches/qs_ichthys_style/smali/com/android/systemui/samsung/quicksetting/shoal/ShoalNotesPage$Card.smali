.class final Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Card;
.super Landroid/widget/LinearLayout;
.source "ShoalNotesPage.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "Card"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;


# direct methods
.method constructor <init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;Landroid/content/Context;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;)V
    .registers 31
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010,
            0x0,
            0x0
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .line 575
    move-object/from16 v0, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v7, p3

    iput-object v2, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Card;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;

    .line 576
    invoke-direct {v0, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 577
    const/4 v8, 0x1

    invoke-virtual {v0, v8}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Card;->setOrientation(I)V

    .line 578
    invoke-static {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$fgetheldId(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;)J

    move-result-wide v4

    iget-wide v9, v7, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->id:J

    cmp-long v1, v4, v9

    const/4 v9, 0x0

    if-nez v1, :cond_1e

    move v10, v8

    goto :goto_1f

    :cond_1e
    move v10, v9

    :goto_1f
    invoke-static {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$fgetdrafts(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;

    move-result-object v1

    iget-object v1, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;->active:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;

    iget-wide v4, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;->editingId:J

    iget-wide v11, v7, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->id:J

    cmp-long v1, v4, v11

    if-nez v1, :cond_2f

    move v1, v8

    goto :goto_30

    :cond_2f
    move v1, v9

    .line 579
    :goto_30
    invoke-static {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$fgetheldId(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;)J

    move-result-wide v4

    const-wide/16 v11, 0x0

    cmp-long v4, v4, v11

    const/high16 v11, 0x3f800000    # 1.0f

    if-ltz v4, :cond_42

    if-nez v10, :cond_42

    const v4, 0x3ecccccd    # 0.4f

    goto :goto_43

    :cond_42
    move v4, v11

    :goto_43
    invoke-virtual {v0, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Card;->setAlpha(F)V

    .line 580
    iget v4, v7, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->tint:I

    invoke-static {v2, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$mmark(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;I)I

    move-result v12

    .line 581
    new-instance v13, Landroid/widget/LinearLayout;

    invoke-direct {v13, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 582
    invoke-virtual {v13, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 583
    if-nez v10, :cond_60

    if-eqz v1, :cond_59

    goto :goto_60

    :cond_59
    invoke-static {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$fgett(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;

    move-result-object v1

    iget v1, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->hairline:I

    goto :goto_66

    :cond_60
    :goto_60
    invoke-static {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$fgett(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;

    move-result-object v1

    iget v1, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->shoalAccentGraphic:I

    :goto_66
    const/high16 v4, 0x41a00000    # 20.0f

    invoke-static {v2, v1, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$msurface(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v13, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 584
    invoke-static {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$fgetgrid(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;)Z

    move-result v1

    const/high16 v4, 0x41800000    # 16.0f

    if-eqz v1, :cond_7a

    const/high16 v1, 0x41600000    # 14.0f

    goto :goto_7b

    :cond_7a
    move v1, v4

    :goto_7b
    invoke-static {v2, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$mpx(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;F)I

    move-result v1

    const/high16 v15, 0x41500000    # 13.0f

    invoke-static {v2, v15}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$mpx(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;F)I

    move-result v5

    invoke-static {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$fgetgrid(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;)Z

    move-result v6

    if-eqz v6, :cond_8d

    const/high16 v4, 0x41600000    # 14.0f

    :cond_8d
    invoke-static {v2, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$mpx(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;F)I

    move-result v4

    invoke-static {v2, v15}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$mpx(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;F)I

    move-result v6

    invoke-virtual {v13, v1, v5, v4, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 585
    new-instance v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Card$$ExternalSyntheticLambda2;

    invoke-direct {v1, v2, v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Card$$ExternalSyntheticLambda2;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;)V

    invoke-virtual {v13, v1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 590
    new-instance v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Card$$ExternalSyntheticLambda3;

    invoke-direct {v1, v2, v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Card$$ExternalSyntheticLambda3;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;)V

    invoke-virtual {v13, v1}, Landroid/widget/LinearLayout;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 600
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 601
    invoke-virtual {v1, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 602
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 603
    invoke-virtual {v4, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 604
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x2

    invoke-direct {v5, v9, v6, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 605
    invoke-virtual {v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->title()Ljava/lang/String;

    move-result-object v5

    .line 606
    invoke-static {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$fgetcolours(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;)Z

    move-result v16

    if-eqz v16, :cond_d1

    iget v8, v7, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->tint:I

    if-lez v8, :cond_d1

    const/4 v8, 0x1

    goto :goto_d2

    :cond_d1
    move v8, v9

    .line 607
    :goto_d2
    const/16 v11, 0x10

    if-eqz v5, :cond_114

    .line 608
    new-instance v9, Landroid/widget/LinearLayout;

    invoke-direct {v9, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 609
    invoke-virtual {v9, v11}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 610
    if-eqz v8, :cond_eb

    invoke-static {v2, v3, v12}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$mtintDot(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;Landroid/content/Context;I)Landroid/view/View;

    move-result-object v15

    invoke-static {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$mdotParams(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v14

    invoke-virtual {v9, v15, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 611
    :cond_eb
    invoke-static {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$fgetgrid(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;)Z

    move-result v14

    if-eqz v14, :cond_f4

    const/high16 v14, 0x41600000    # 14.0f

    goto :goto_f6

    :cond_f4
    const/high16 v14, 0x41700000    # 15.0f

    :goto_f6
    const/16 v15, 0x258

    invoke-static {v2, v3, v5, v14, v15}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$mtext(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;Landroid/content/Context;Ljava/lang/CharSequence;FI)Landroid/widget/TextView;

    move-result-object v14

    .line 612
    invoke-static {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$fgett(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;

    move-result-object v15

    iget v15, v15, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->text:I

    invoke-virtual {v14, v15}, Landroid/widget/TextView;->setTextColor(I)V

    .line 613
    const/4 v15, 0x2

    invoke-virtual {v14, v15}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 614
    sget-object v15, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v14, v15}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 615
    invoke-virtual {v9, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 616
    invoke-virtual {v4, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 618
    :cond_114
    invoke-virtual {v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->bodyLines()Ljava/util/List;

    move-result-object v9

    .line 619
    invoke-interface {v9}, Ljava/util/List;->isEmpty()Z

    move-result v14

    move-object/from16 v18, v5

    const/4 v5, -0x1

    if-nez v14, :cond_15a

    .line 620
    new-instance v14, Landroid/widget/LinearLayout;

    invoke-direct {v14, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 621
    if-nez v18, :cond_13d

    if-eqz v8, :cond_13d

    .line 622
    invoke-static {v2, v3, v12}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$mtintDot(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;Landroid/content/Context;I)Landroid/view/View;

    move-result-object v8

    .line 623
    invoke-static {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$mdotParams(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v11

    .line 624
    const/high16 v15, 0x40e00000    # 7.0f

    invoke-static {v2, v15}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$mpx(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;F)I

    move-result v15

    iput v15, v11, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 625
    invoke-virtual {v14, v8, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 627
    :cond_13d
    invoke-static {v2, v3, v9, v12, v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$mentityText(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;Landroid/content/Context;Ljava/util/List;ILcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;)Landroid/widget/TextView;

    move-result-object v8

    .line 628
    invoke-virtual {v14, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 629
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v8, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 630
    invoke-virtual {v4}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v9

    if-lez v9, :cond_157

    const/high16 v9, 0x40800000    # 4.0f

    invoke-static {v2, v9}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$mpx(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;F)I

    move-result v11

    iput v11, v8, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 631
    :cond_157
    invoke-virtual {v4, v14, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 633
    :cond_15a
    iget-boolean v4, v7, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->pinned:Z

    const/high16 v8, 0x41000000    # 8.0f

    const/high16 v9, 0x40c00000    # 6.0f

    if-nez v4, :cond_16b

    iget-boolean v4, v7, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->onLock:Z

    if-eqz v4, :cond_167

    goto :goto_16b

    :cond_167
    move-object v15, v1

    move v14, v6

    goto/16 :goto_1f0

    .line 634
    :cond_16b
    :goto_16b
    new-instance v11, Landroid/widget/LinearLayout;

    invoke-direct {v11, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 635
    const/16 v4, 0x10

    invoke-virtual {v11, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 636
    iget-boolean v4, v7, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->onLock:Z

    if-eqz v4, :cond_1a7

    .line 637
    move-object v4, v1

    new-instance v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$GlyphView;

    move v14, v6

    new-instance v6, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Card$$ExternalSyntheticLambda4;

    invoke-direct {v6, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Card$$ExternalSyntheticLambda4;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;)V

    move-object v15, v4

    const/4 v4, 0x2

    move/from16 v19, v5

    const/high16 v5, 0x41600000    # 14.0f

    invoke-direct/range {v1 .. v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$GlyphView;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;Landroid/content/Context;IFLcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$ColorOf;)V

    .line 638
    const-string v3, "Readable on the lock screen"

    invoke-static {v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$GlyphView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 639
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x41600000    # 14.0f

    invoke-static {v2, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$mpx(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;F)I

    move-result v5

    invoke-static {v2, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$mpx(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;F)I

    move-result v6

    invoke-direct {v3, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v11, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_1a9

    .line 636
    :cond_1a7
    move-object v15, v1

    move v14, v6

    .line 641
    :goto_1a9
    iget-boolean v1, v7, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->pinned:Z

    if-eqz v1, :cond_1df

    .line 642
    new-instance v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$GlyphView;

    new-instance v6, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Card$$ExternalSyntheticLambda5;

    invoke-direct {v6, v12}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Card$$ExternalSyntheticLambda5;-><init>(I)V

    const/4 v4, 0x0

    const/high16 v5, 0x41500000    # 13.0f

    move-object/from16 v3, p2

    invoke-direct/range {v1 .. v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$GlyphView;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;Landroid/content/Context;IFLcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$ColorOf;)V

    .line 643
    const-string v4, "Pinned"

    invoke-static {v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$GlyphView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 644
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x41500000    # 13.0f

    invoke-static {v2, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$mpx(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;F)I

    move-result v6

    invoke-static {v2, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$mpx(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;F)I

    move-result v5

    invoke-direct {v4, v6, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 645
    invoke-static {v2, v9}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$mpx(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;F)I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout$LayoutParams;->setMarginStart(I)V

    .line 646
    invoke-virtual {v11, v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_1e1

    .line 641
    :cond_1df
    move-object/from16 v3, p2

    .line 648
    :goto_1e1
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v14, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 649
    invoke-static {v2, v8}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$mpx(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;F)I

    move-result v4

    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout$LayoutParams;->setMarginStart(I)V

    .line 650
    invoke-virtual {v15, v11, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 652
    :goto_1f0
    invoke-virtual {v13, v15}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 654
    invoke-virtual {v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->items()Ljava/util/List;

    move-result-object v11

    .line 655
    invoke-interface {v11}, Ljava/util/List;->isEmpty()Z

    move-result v1

    const/high16 v15, 0x41300000    # 11.0f

    const/16 v4, 0x190

    if-nez v1, :cond_276

    .line 656
    invoke-static {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$fgetticked(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;)I

    move-result v1

    invoke-static {v11, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes;->shownItems(Ljava/util/List;I)Ljava/util/List;

    move-result-object v1

    .line 657
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v5

    invoke-static {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$fgetgrid(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;)Z

    move-result v6

    if-eqz v6, :cond_215

    const/4 v6, 0x4

    goto :goto_216

    :cond_215
    const/4 v6, 0x6

    :goto_216
    invoke-static {v5, v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes;->fitItems(II)I

    move-result v5

    .line 658
    const/4 v6, 0x0

    :goto_21b
    if-ge v6, v5, :cond_231

    invoke-interface {v1, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v17

    move-object/from16 v8, v17

    check-cast v8, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Item;

    invoke-static {v2, v3, v7, v8, v12}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$mitemRow(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;Landroid/content/Context;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Item;I)Landroid/view/View;

    move-result-object v8

    invoke-virtual {v13, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    add-int/lit8 v6, v6, 0x1

    const/high16 v8, 0x41000000    # 8.0f

    goto :goto_21b

    .line 659
    :cond_231
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v6

    if-ge v5, v6, :cond_276

    .line 660
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    sub-int/2addr v1, v5

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "+"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v3, v1, v15, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$mtext(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;Landroid/content/Context;Ljava/lang/CharSequence;FI)Landroid/widget/TextView;

    move-result-object v1

    .line 661
    invoke-static {v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->mono(I)Landroid/graphics/Typeface;

    move-result-object v5

    invoke-virtual {v1, v5}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 662
    invoke-static {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$fgett(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;

    move-result-object v5

    iget v5, v5, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->muted:I

    invoke-virtual {v1, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 663
    const/high16 v5, 0x41d00000    # 26.0f

    invoke-static {v2, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$mpx(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;F)I

    move-result v5

    const/high16 v6, 0x40000000    # 2.0f

    invoke-static {v2, v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$mpx(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;F)I

    move-result v6

    const/4 v8, 0x0

    invoke-virtual {v1, v5, v6, v8, v8}, Landroid/widget/TextView;->setPaddingRelative(IIII)V

    .line 664
    invoke-virtual {v13, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 667
    :cond_276
    invoke-interface {v11}, Ljava/util/List;->isEmpty()Z

    move-result v1

    invoke-static {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$fgetcopiedId(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;)J

    move-result-wide v5

    move-wide/from16 v20, v5

    iget-wide v4, v7, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->id:J

    cmp-long v4, v20, v4

    if-nez v4, :cond_289

    const/16 v17, 0x1

    goto :goto_28b

    :cond_289
    const/16 v17, 0x0

    .line 668
    :goto_28b
    if-eqz v1, :cond_295

    invoke-static {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$fgettime(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;)Z

    move-result v4

    if-nez v4, :cond_295

    if-eqz v17, :cond_39c

    .line 669
    :cond_295
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 670
    const/16 v5, 0x10

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 671
    invoke-static {v2, v9}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$mpx(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;F)I

    move-result v5

    const/4 v6, 0x0

    invoke-virtual {v4, v6, v5, v6, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 672
    if-nez v1, :cond_30f

    .line 673
    new-instance v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Ring;

    move-object v5, v4

    invoke-virtual {v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->doneCount()I

    move-result v4

    move-object v6, v5

    invoke-interface {v11}, Ljava/util/List;->size()I

    move-result v5

    move-object v8, v6

    move v6, v12

    const/16 v12, 0x190

    invoke-direct/range {v1 .. v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Ring;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;Landroid/content/Context;III)V

    move-object v4, v1

    move v1, v6

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x41600000    # 14.0f

    invoke-static {v2, v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$mpx(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;F)I

    move-result v14

    invoke-static {v2, v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$mpx(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;F)I

    move-result v6

    invoke-direct {v5, v14, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v8, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 674
    invoke-virtual {v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->doneCount()I

    move-result v4

    invoke-interface {v11}, Ljava/util/List;->size()I

    move-result v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, "/"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v3, v4, v15, v12}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$mtext(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;Landroid/content/Context;Ljava/lang/CharSequence;FI)Landroid/widget/TextView;

    move-result-object v4

    .line 675
    invoke-static {v12}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->mono(I)Landroid/graphics/Typeface;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 676
    invoke-static {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$fgett(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;

    move-result-object v5

    iget v5, v5, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->muted:I

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 677
    invoke-static {v2, v9}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$mpx(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;F)I

    move-result v5

    const/4 v6, 0x0

    invoke-virtual {v4, v5, v6, v6, v6}, Landroid/widget/TextView;->setPaddingRelative(IIII)V

    .line 678
    invoke-virtual {v8, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto :goto_314

    .line 672
    :cond_30f
    move-object v8, v4

    move v1, v12

    const/4 v6, 0x0

    const/16 v12, 0x190

    .line 680
    :goto_314
    new-instance v4, Landroid/view/View;

    invoke-direct {v4, v3}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v9, 0x3f800000    # 1.0f

    const/4 v11, 0x1

    invoke-direct {v5, v6, v11, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v8, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 681
    if-eqz v17, :cond_369

    .line 682
    new-instance v4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$GlyphView;

    new-instance v6, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Card$$ExternalSyntheticLambda6;

    invoke-direct {v6, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Card$$ExternalSyntheticLambda6;-><init>(I)V

    move v5, v1

    move-object v1, v4

    const/16 v4, 0x9

    move v9, v5

    const/high16 v5, 0x41400000    # 12.0f

    invoke-direct/range {v1 .. v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$GlyphView;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;Landroid/content/Context;IFLcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$ColorOf;)V

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-static {v2, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$mpx(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;F)I

    move-result v6

    invoke-static {v2, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$mpx(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;F)I

    move-result v5

    invoke-direct {v4, v6, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v8, v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 683
    const-string v1, "Copied"

    invoke-static {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v3, v1, v15, v12}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$mtext(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;Landroid/content/Context;Ljava/lang/CharSequence;FI)Landroid/widget/TextView;

    move-result-object v1

    .line 684
    invoke-static {v12}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->mono(I)Landroid/graphics/Typeface;

    move-result-object v4

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 685
    invoke-virtual {v1, v9}, Landroid/widget/TextView;->setTextColor(I)V

    .line 686
    const/high16 v9, 0x40800000    # 4.0f

    invoke-static {v2, v9}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$mpx(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;F)I

    move-result v4

    const/4 v6, 0x0

    invoke-virtual {v1, v4, v6, v6, v6}, Landroid/widget/TextView;->setPaddingRelative(IIII)V

    .line 687
    invoke-virtual {v8, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto :goto_398

    .line 688
    :cond_369
    invoke-static {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$fgettime(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;)Z

    move-result v1

    if-eqz v1, :cond_398

    .line 689
    iget-wide v4, v7, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->updatedAt:J

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v22

    const-wide/32 v24, 0xea60

    const/high16 v26, 0x40000

    move-wide/from16 v20, v4

    invoke-static/range {v20 .. v26}, Landroid/text/format/DateUtils;->getRelativeTimeSpanString(JJJI)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-static {v2, v3, v1, v15, v12}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$mtext(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;Landroid/content/Context;Ljava/lang/CharSequence;FI)Landroid/widget/TextView;

    move-result-object v1

    .line 691
    invoke-static {v12}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->mono(I)Landroid/graphics/Typeface;

    move-result-object v4

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 692
    invoke-static {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$fgett(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;

    move-result-object v4

    iget v4, v4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->muted:I

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 693
    invoke-virtual {v8, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto :goto_399

    .line 688
    :cond_398
    :goto_398
    nop

    .line 695
    :goto_399
    invoke-virtual {v13, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 697
    :cond_39c
    invoke-virtual {v0, v13}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Card;->addView(Landroid/view/View;)V

    .line 698
    if-eqz v10, :cond_3bd

    invoke-static {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$fgetlocked(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;)Z

    move-result v1

    if-nez v1, :cond_3bd

    .line 699
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x1

    const/4 v14, -0x2

    invoke-direct {v1, v4, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 700
    const/high16 v4, 0x41000000    # 8.0f

    invoke-static {v2, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$mpx(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;F)I

    move-result v4

    iput v4, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 701
    invoke-static/range {p1 .. p3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$mactionsRow(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;Landroid/content/Context;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v0, v2, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Card;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 703
    :cond_3bd
    return-void
.end method

.method static synthetic lambda$new$0(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;Landroid/view/View;)V
    .registers 3

    .line 585
    new-instance p2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Card$$ExternalSyntheticLambda0;

    invoke-direct {p2, p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Card$$ExternalSyntheticLambda0;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;)V

    invoke-static {p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->guarded(Ljava/lang/Runnable;)V

    return-void
.end method

.method static synthetic lambda$new$1(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;)V
    .registers 6

    .line 586
    invoke-static {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$fgetheldId(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;)J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-ltz v0, :cond_10

    const-wide/16 v0, -0x1

    invoke-static {p0, v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$fputheldId(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;J)V

    goto :goto_19

    .line 587
    :cond_10
    invoke-static {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$fgetlocked(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;)Z

    move-result v0

    if-nez v0, :cond_19

    invoke-static {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$medit(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;)V

    .line 588
    :cond_19
    :goto_19
    invoke-static {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$mrender(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;)V

    .line 589
    return-void
.end method

.method static synthetic lambda$new$2(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;Landroid/view/View;)Z
    .registers 4

    .line 591
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Card$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0, p1, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Card$$ExternalSyntheticLambda1;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;Landroid/view/View;)V

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->guarded(Ljava/lang/Runnable;)V

    .line 597
    const/4 p0, 0x1

    return p0
.end method

.method static synthetic lambda$new$3(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;Landroid/view/View;)V
    .registers 7

    .line 592
    invoke-static {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$fgetlocked(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;)Z

    move-result v0

    if-nez v0, :cond_27

    invoke-static {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$mcurrentCard(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;)Z

    move-result v0

    if-nez v0, :cond_d

    goto :goto_27

    .line 593
    :cond_d
    const/4 v0, 0x0

    invoke-virtual {p2, v0}, Landroid/view/View;->performHapticFeedback(I)Z

    .line 594
    invoke-static {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$fgetheldId(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;)J

    move-result-wide v0

    iget-wide v2, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->id:J

    cmp-long p2, v0, v2

    if-nez p2, :cond_1e

    const-wide/16 p1, -0x1

    goto :goto_20

    :cond_1e
    iget-wide p1, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->id:J

    :goto_20
    invoke-static {p0, p1, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$fputheldId(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;J)V

    .line 595
    invoke-static {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$mrender(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;)V

    .line 596
    return-void

    .line 592
    :cond_27
    :goto_27
    return-void
.end method

.method static synthetic lambda$new$4(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;)I
    .registers 1

    .line 637
    invoke-static {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$fgett(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;

    move-result-object p0

    iget p0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->muted:I

    return p0
.end method

.method static synthetic lambda$new$5(I)I
    .registers 1

    .line 642
    return p0
.end method

.method static synthetic lambda$new$6(I)I
    .registers 1

    .line 682
    return p0
.end method
