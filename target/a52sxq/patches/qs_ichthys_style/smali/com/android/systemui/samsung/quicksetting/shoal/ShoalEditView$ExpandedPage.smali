.class final Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;
.super Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Page;
.source "ShoalEditView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "ExpandedPage"
.end annotation


# instance fields
.field private autoScroll:Landroid/animation/ValueAnimator;

.field private autoScrollTarget:Ljava/lang/Integer;

.field private final available:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;

.field private final bigLabel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$SectionLabel;

.field private final circleLabel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$SectionLabel;

.field private final circleViews:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;",
            ">;"
        }
    .end annotation
.end field

.field private final hint:Landroid/widget/TextView;

.field private final honeyBox:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$HoneyBox;

.field private final junctionViews:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/Integer;",
            "Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditJunctionView;",
            ">;"
        }
    .end annotation
.end field

.field private noBig:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$Empty;

.field private noCircles:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$Empty;

.field private final options:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Options;

.field pickSlot:Ljava/lang/Integer;

.field preview:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;

.field private target:[I

.field final synthetic this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

.field private final wideBox:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$WideBox;

.field private final wideViews:Ljava/util/HashMap;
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
.method static bridge synthetic -$$Nest$fgetavailable(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;
    .registers 1

    iget-object p0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->available:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetoptions(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Options;
    .registers 1

    iget-object p0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->options:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Options;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputnoBig(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$Empty;)V
    .registers 2

    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->noBig:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$Empty;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputnoCircles(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$Empty;)V
    .registers 2

    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->noCircles:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$Empty;

    return-void
.end method

.method constructor <init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;Landroid/content/Context;)V
    .registers 8
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010,
            0x0
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 1786
    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    .line 1787
    invoke-direct {p0, p1, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Page;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;Landroid/content/Context;)V

    .line 1772
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->wideViews:Ljava/util/HashMap;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->circleViews:Ljava/util/HashMap;

    .line 1773
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->junctionViews:Ljava/util/HashMap;

    .line 1788
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$SectionLabel;

    invoke-direct {v0, p1, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$SectionLabel;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;Landroid/content/Context;)V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->bigLabel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$SectionLabel;

    .line 1789
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->bigLabel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$SectionLabel;

    const/high16 v1, 0x41d00000    # 26.0f

    invoke-static {p1, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$mpx(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;F)I

    move-result v2

    const/4 v3, 0x0

    invoke-virtual {p0, v0, v2, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->add(Landroid/view/View;II)V

    .line 1790
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$WideBox;

    invoke-direct {v0, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$WideBox;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->wideBox:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$WideBox;

    .line 1791
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->wideBox:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$WideBox;

    const/4 v2, -0x2

    const/4 v3, 0x4

    invoke-virtual {p0, v0, v2, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->add(Landroid/view/View;II)V

    .line 1792
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$SectionLabel;

    invoke-direct {v0, p1, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$SectionLabel;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;Landroid/content/Context;)V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->circleLabel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$SectionLabel;

    .line 1793
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->circleLabel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$SectionLabel;

    invoke-static {p1, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$mpx(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;F)I

    move-result v1

    const/16 v4, 0xe

    invoke-virtual {p0, v0, v1, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->add(Landroid/view/View;II)V

    .line 1794
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$HoneyBox;

    invoke-direct {v0, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$HoneyBox;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->honeyBox:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$HoneyBox;

    .line 1795
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->honeyBox:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$HoneyBox;

    invoke-virtual {p0, v0, v2, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->add(Landroid/view/View;II)V

    .line 1796
    invoke-static {p1, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$mhintText(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;Landroid/content/Context;)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->hint:Landroid/widget/TextView;

    .line 1797
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->hint:Landroid/widget/TextView;

    const/16 v1, 0x12

    invoke-virtual {p0, v0, v2, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->add(Landroid/view/View;II)V

    .line 1798
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;

    invoke-direct {v0, p1, p2, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;Landroid/content/Context;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Page;)V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->available:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;

    .line 1799
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Options;

    new-instance v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage$$ExternalSyntheticLambda1;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;)V

    invoke-direct {v0, p1, p2, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Options;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;Landroid/content/Context;Ljava/lang/Runnable;)V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->options:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Options;

    .line 1804
    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->scroll:Landroid/widget/ScrollView;

    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage$$ExternalSyntheticLambda2;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;)V

    invoke-virtual {p2, v0}, Landroid/widget/ScrollView;->setOnScrollChangeListener(Landroid/view/View$OnScrollChangeListener;)V

    .line 1808
    return-void
.end method

.method private bindOptions(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$Tile;I)V
    .registers 13

    .line 1976
    iget-object v0, p2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$Tile;->spec:Ljava/lang/String;

    .line 1977
    invoke-virtual {p1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->placeOf(Ljava/lang/String;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout$Place;

    move-result-object v1

    .line 1978
    nop

    .line 1979
    const/4 v2, 0x2

    const/4 v3, 0x1

    if-eqz v1, :cond_36

    iget v4, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout$Place;->kind:I

    if-nez v4, :cond_36

    .line 1980
    iget v4, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout$Place;->index:I

    rem-int/2addr v4, v2

    if-nez v4, :cond_1d

    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    invoke-static {v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$fgetstrings(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;

    move-result-object v4

    iget-object v4, v4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;->placeBigLeft:Ljava/lang/String;

    goto :goto_25

    :cond_1d
    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    invoke-static {v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$fgetstrings(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;

    move-result-object v4

    iget-object v4, v4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;->placeBigRight:Ljava/lang/String;

    :goto_25
    iget v5, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout$Place;->index:I

    div-int/2addr v5, v2

    add-int/2addr v5, v3

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    filled-new-array {v5}, [Ljava/lang/Object;

    move-result-object v5

    invoke-static {v4, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$smfmt(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    goto :goto_80

    .line 1981
    :cond_36
    if-eqz v1, :cond_54

    iget v4, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout$Place;->kind:I

    if-ne v4, v3, :cond_54

    .line 1982
    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    invoke-static {v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$fgetstrings(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;

    move-result-object v4

    iget-object v4, v4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;->placeJunction:Ljava/lang/String;

    iget v5, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout$Place;->index:I

    add-int/2addr v5, v3

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    filled-new-array {v5}, [Ljava/lang/Object;

    move-result-object v5

    invoke-static {v4, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$smfmt(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    goto :goto_80

    .line 1983
    :cond_54
    if-eqz v1, :cond_7e

    iget v4, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout$Place;->kind:I

    if-ne v4, v2, :cond_7e

    .line 1984
    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    invoke-static {v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$fgetstrings(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;

    move-result-object v4

    iget-object v4, v4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;->placeCircle:Ljava/lang/String;

    iget v5, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout$Place;->index:I

    .line 1985
    invoke-virtual {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->shownCircles()Ljava/util/List;

    move-result-object v6

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v6

    invoke-static {v5, v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->honeycombRowOf(II)I

    move-result v5

    add-int/2addr v5, v3

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    filled-new-array {v5}, [Ljava/lang/Object;

    move-result-object v5

    .line 1984
    invoke-static {v4, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$smfmt(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    goto :goto_80

    .line 1987
    :cond_7e
    const-string v4, ""

    :goto_80
    iget-object v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->options:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Options;

    invoke-virtual {v5, p2, v4, p3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Options;->bind(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$Tile;Ljava/lang/String;I)V

    .line 1988
    new-instance p3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pill;

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->getContext()Landroid/content/Context;

    move-result-object v4

    .line 1989
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->getContext()Landroid/content/Context;

    move-result-object v5

    const-string v6, "Remove"

    invoke-static {v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v7, "qs_customize_remove"

    invoke-static {v5, v7, v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts;->str(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    iget-object v6, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    iget-object v6, v6, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->pal:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;

    invoke-direct {p3, v4, v5, v2, v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pill;-><init>(Landroid/content/Context;Ljava/lang/String;ILcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;)V

    .line 1990
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    invoke-virtual {p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->canRemove()Z

    move-result p2

    invoke-virtual {p3, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pill;->setEnabled(Z)V

    .line 1991
    new-instance p2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage$$ExternalSyntheticLambda3;

    invoke-direct {p2, p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage$$ExternalSyntheticLambda3;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;Ljava/lang/String;)V

    invoke-virtual {p3, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pill;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1994
    const/4 p2, 0x3

    const/4 v4, 0x0

    if-eqz v1, :cond_106

    iget v5, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout$Place;->kind:I

    if-ne v5, v3, :cond_106

    .line 1996
    new-instance p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pill;

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->getContext()Landroid/content/Context;

    move-result-object v1

    iget-object v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    invoke-static {v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$fgetstrings(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;

    move-result-object v5

    iget-object v5, v5, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;->makeBig:Ljava/lang/String;

    iget-object v6, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    iget-object v6, v6, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->pal:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;

    invoke-direct {p1, v1, v5, v3, v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pill;-><init>(Landroid/content/Context;Ljava/lang/String;ILcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;)V

    .line 1997
    new-instance v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage$$ExternalSyntheticLambda4;

    invoke-direct {v1, p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage$$ExternalSyntheticLambda4;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;Ljava/lang/String;)V

    invoke-virtual {p1, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pill;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1998
    new-instance v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pill;

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->getContext()Landroid/content/Context;

    move-result-object v5

    iget-object v6, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    invoke-static {v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$fgetstrings(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;

    move-result-object v6

    iget-object v6, v6, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;->makeSmall:Ljava/lang/String;

    iget-object v7, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    iget-object v7, v7, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->pal:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;

    invoke-direct {v1, v5, v6, v3, v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pill;-><init>(Landroid/content/Context;Ljava/lang/String;ILcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;)V

    .line 1999
    new-instance v5, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage$$ExternalSyntheticLambda5;

    invoke-direct {v5, p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage$$ExternalSyntheticLambda5;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;Ljava/lang/String;)V

    invoke-virtual {v1, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pill;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2000
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->options:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Options;

    new-array p2, p2, [Landroid/view/View;

    aput-object p1, p2, v4

    aput-object v1, p2, v3

    aput-object p3, p2, v2

    invoke-virtual {v0, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Options;->setActions([Landroid/view/View;)V

    .line 2001
    return-void

    .line 2003
    :cond_106
    if-eqz v1, :cond_10e

    iget v1, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout$Place;->kind:I

    if-nez v1, :cond_10e

    move v1, v3

    goto :goto_10f

    :cond_10e
    move v1, v4

    .line 2005
    :goto_10f
    new-instance v5, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pill;

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->getContext()Landroid/content/Context;

    move-result-object v6

    iget-object v7, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    invoke-static {v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$fgetstrings(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;

    move-result-object v7

    if-eqz v1, :cond_120

    iget-object v7, v7, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;->makeSmall:Ljava/lang/String;

    goto :goto_122

    :cond_120
    iget-object v7, v7, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;->makeBig:Ljava/lang/String;

    :goto_122
    iget-object v8, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    iget-object v8, v8, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->pal:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;

    invoke-direct {v5, v6, v7, v3, v8}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pill;-><init>(Landroid/content/Context;Ljava/lang/String;ILcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;)V

    .line 2007
    new-instance v6, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage$$ExternalSyntheticLambda6;

    invoke-direct {v6, p0, v1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage$$ExternalSyntheticLambda6;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;ZLjava/lang/String;)V

    invoke-virtual {v5, v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pill;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2008
    invoke-virtual {p1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->freeJunctionFor(Ljava/lang/String;)I

    move-result p1

    .line 2009
    new-instance v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pill;

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->getContext()Landroid/content/Context;

    move-result-object v6

    iget-object v7, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    invoke-static {v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$fgetstrings(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;

    move-result-object v7

    iget-object v7, v7, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;->toJunction:Ljava/lang/String;

    iget-object v8, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    iget-object v8, v8, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->pal:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;

    invoke-direct {v1, v6, v7, v4, v8}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pill;-><init>(Landroid/content/Context;Ljava/lang/String;ILcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;)V

    .line 2011
    if-ltz p1, :cond_14e

    move p1, v3

    goto :goto_14f

    :cond_14e
    move p1, v4

    :goto_14f
    invoke-virtual {v1, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pill;->setEnabled(Z)V

    .line 2012
    new-instance p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage$$ExternalSyntheticLambda7;

    invoke-direct {p1, p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage$$ExternalSyntheticLambda7;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pill;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2016
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->options:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Options;

    new-array p2, p2, [Landroid/view/View;

    aput-object v5, p2, v4

    aput-object v1, p2, v3

    aput-object p3, p2, v2

    invoke-virtual {p1, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Options;->setActions([Landroid/view/View;)V

    .line 2017
    return-void
.end method

.method private junctionView(I)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditJunctionView;
    .registers 5

    .line 1917
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->junctionViews:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditJunctionView;

    .line 1918
    if-nez v0, :cond_35

    .line 1919
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditJunctionView;

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->getContext()Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    iget-object v2, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->pal:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;

    invoke-direct {v0, v1, p1, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditJunctionView;-><init>(Landroid/content/Context;ILcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;)V

    .line 1920
    nop

    .line 1921
    new-instance v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage$$ExternalSyntheticLambda8;

    invoke-direct {v1, p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage$$ExternalSyntheticLambda8;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;I)V

    invoke-virtual {v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditJunctionView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1922
    new-instance v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage$$ExternalSyntheticLambda9;

    invoke-direct {v1, p0, p1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage$$ExternalSyntheticLambda9;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;ILcom/android/systemui/samsung/quicksetting/shoal/ShoalEditJunctionView;)V

    invoke-virtual {v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditJunctionView;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 1928
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->junctionViews:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v1, p1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1930
    :cond_35
    return-object v0
.end method

.method static synthetic lambda$render$0(ILjava/lang/Integer;)Z
    .registers 2

    .line 1858
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    if-lt p1, p0, :cond_8

    const/4 p0, 0x1

    goto :goto_9

    :cond_8
    const/4 p0, 0x0

    :goto_9
    return p0
.end method

.method private onJunctionClick(I)V
    .registers 5

    .line 1941
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->committed()Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;

    move-result-object v0

    .line 1942
    invoke-virtual {v0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->junctionTile(I)Ljava/lang/String;

    move-result-object v1

    .line 1943
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->selected:Ljava/lang/String;

    if-eqz v2, :cond_2a

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->selected:Ljava/lang/String;

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2a

    .line 1945
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->selected:Ljava/lang/String;

    invoke-virtual {v0, v2, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->toJunction(Ljava/lang/String;I)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;

    move-result-object p1

    .line 1946
    if-eqz p1, :cond_24

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    invoke-virtual {v0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->commit(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;)V

    goto :goto_29

    .line 1947
    :cond_24
    if-eqz v1, :cond_29

    invoke-virtual {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->onTileClick(Ljava/lang/String;)V

    .line 1948
    :cond_29
    :goto_29
    goto :goto_47

    :cond_2a
    if-eqz v1, :cond_30

    .line 1949
    invoke-virtual {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->onTileClick(Ljava/lang/String;)V

    goto :goto_47

    .line 1951
    :cond_30
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->pickSlot:Ljava/lang/Integer;

    if-eqz v0, :cond_3e

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->pickSlot:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-ne v0, p1, :cond_3e

    const/4 p1, 0x0

    goto :goto_42

    :cond_3e
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    :goto_42
    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->pickSlot:Ljava/lang/Integer;

    .line 1952
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->render()V

    .line 1954
    :goto_47
    return-void
.end method

.method private removable(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Drag;)Z
    .registers 4

    .line 1970
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$fgetbySpec(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;)Ljava/util/HashMap;

    move-result-object v0

    iget-object v1, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Drag;->spec:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$Tile;

    .line 1971
    iget p1, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Drag;->type:I

    const/4 v1, 0x1

    if-eq p1, v1, :cond_22

    if-eqz v0, :cond_21

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    invoke-virtual {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->canRemove()Z

    move-result p1

    if-eqz p1, :cond_21

    goto :goto_22

    :cond_21
    const/4 v1, 0x0

    :cond_22
    :goto_22
    return v1
.end method

.method private targetAt(FFLjava/lang/String;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;)[I
    .registers 26

    .line 2050
    move-object/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p2

    move-object/from16 v3, p3

    move-object/from16 v4, p4

    iget-object v5, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->tray:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tray;

    invoke-virtual {v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tray;->isAttachedToWindow()Z

    move-result v5

    const/4 v6, 0x2

    const/4 v7, 0x0

    if-eqz v5, :cond_25

    iget-object v5, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->tray:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tray;

    invoke-virtual {v0, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->bounds(Landroid/view/View;)Landroid/graphics/RectF;

    move-result-object v5

    invoke-virtual {v5, v1, v2}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v5

    if-eqz v5, :cond_25

    filled-new-array {v6, v7}, [I

    move-result-object v0

    return-object v0

    .line 2051
    :cond_25
    iget-object v5, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->wideBox:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$WideBox;

    invoke-virtual {v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$WideBox;->isAttachedToWindow()Z

    move-result v5

    if-eqz v5, :cond_18e

    iget-object v5, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->honeyBox:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$HoneyBox;

    invoke-virtual {v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$HoneyBox;->isAttachedToWindow()Z

    move-result v5

    if-nez v5, :cond_37

    goto/16 :goto_18e

    .line 2052
    :cond_37
    iget-object v5, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->preview:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;

    if-eqz v5, :cond_3e

    iget-object v5, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->preview:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;

    goto :goto_3f

    :cond_3e
    move-object v5, v4

    .line 2053
    :goto_3f
    iget-object v8, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->wideBox:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$WideBox;

    invoke-virtual {v0, v8}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->bounds(Landroid/view/View;)Landroid/graphics/RectF;

    move-result-object v8

    iget-object v9, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->honeyBox:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$HoneyBox;

    invoke-virtual {v0, v9}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->bounds(Landroid/view/View;)Landroid/graphics/RectF;

    move-result-object v9

    .line 2054
    iget v10, v8, Landroid/graphics/RectF;->left:F

    sub-float v10, v1, v10

    iget v11, v8, Landroid/graphics/RectF;->top:F

    sub-float v11, v2, v11

    .line 2055
    iget-object v12, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->wideBox:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$WideBox;

    invoke-virtual {v12}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$WideBox;->gap()I

    move-result v12

    .line 2056
    iget-object v13, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->wideBox:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$WideBox;

    invoke-virtual {v13}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$WideBox;->rowHeight()I

    move-result v13

    add-int/2addr v13, v12

    .line 2057
    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->getLayoutDirection()I

    move-result v14

    const/4 v15, 0x1

    if-ne v14, v15, :cond_69

    move v14, v15

    goto :goto_6a

    :cond_69
    move v14, v7

    .line 2059
    :goto_6a
    move/from16 v16, v6

    iget-object v6, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    invoke-static {v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$fgetdensity(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;)F

    move-result v6

    const/high16 v17, 0x41d00000    # 26.0f

    mul-float v6, v6, v17

    .line 2060
    move/from16 v17, v7

    :goto_78
    move/from16 v18, v15

    invoke-virtual {v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->junctionCount()I

    move-result v15

    if-ge v7, v15, :cond_c8

    .line 2061
    iget-object v15, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->wideBox:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$WideBox;

    invoke-virtual {v15, v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$WideBox;->junctionCentre(I)[F

    move-result-object v15

    .line 2062
    aget v19, v15, v17

    sub-float v1, v10, v19

    float-to-double v1, v1

    aget v15, v15, v18

    sub-float v15, v11, v15

    move/from16 v19, v10

    move/from16 v20, v11

    float-to-double v10, v15

    invoke-static {v1, v2, v10, v11}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v1

    float-to-double v10, v6

    cmpl-double v1, v1, v10

    if-lez v1, :cond_9e

    goto :goto_b6

    .line 2063
    :cond_9e
    invoke-virtual {v4, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->placeOf(Ljava/lang/String;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout$Place;

    move-result-object v1

    .line 2064
    new-instance v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout$Place;

    move/from16 v10, v18

    invoke-direct {v2, v10, v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout$Place;-><init>(II)V

    invoke-virtual {v2, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout$Place;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_c2

    .line 2065
    invoke-virtual {v4, v3, v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->toJunction(Ljava/lang/String;I)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;

    move-result-object v1

    if-eqz v1, :cond_b6

    goto :goto_c2

    .line 2060
    :cond_b6
    :goto_b6
    add-int/lit8 v7, v7, 0x1

    move/from16 v1, p1

    move/from16 v2, p2

    move/from16 v10, v19

    move/from16 v11, v20

    const/4 v15, 0x1

    goto :goto_78

    .line 2066
    :cond_c2
    :goto_c2
    const/4 v0, 0x3

    filled-new-array {v0, v7}, [I

    move-result-object v0

    return-object v0

    .line 2070
    :cond_c8
    move/from16 v19, v10

    move/from16 v20, v11

    iget v1, v8, Landroid/graphics/RectF;->bottom:F

    iget v2, v9, Landroid/graphics/RectF;->top:F

    add-float/2addr v1, v2

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    .line 2071
    cmpg-float v1, p2, v1

    if-gez v1, :cond_108

    .line 2072
    int-to-float v0, v12

    div-float/2addr v0, v2

    add-float v11, v20, v0

    int-to-float v0, v13

    div-float/2addr v11, v0

    float-to-double v0, v11

    invoke-static {v0, v1}, Ljava/lang/Math;->floor(D)D

    move-result-wide v0

    double-to-int v0, v0

    move/from16 v1, v17

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 2073
    invoke-virtual {v8}, Landroid/graphics/RectF;->width()F

    move-result v1

    div-float/2addr v1, v2

    cmpg-float v1, v19, v1

    if-gez v1, :cond_f5

    const/4 v1, 0x1

    goto :goto_f6

    :cond_f5
    const/4 v1, 0x0

    :goto_f6
    if-eq v1, v14, :cond_fa

    const/4 v1, 0x1

    goto :goto_fb

    :cond_fa
    const/4 v1, 0x0

    .line 2074
    :goto_fb
    mul-int/lit8 v0, v0, 0x2

    const/16 v18, 0x1

    xor-int/lit8 v1, v1, 0x1

    add-int/2addr v0, v1

    const/4 v1, 0x0

    filled-new-array {v1, v0}, [I

    move-result-object v0

    return-object v0

    .line 2076
    :cond_108
    invoke-virtual {v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->shownCircles()Ljava/util/List;

    move-result-object v1

    .line 2077
    iget-object v4, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->honeyBox:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$HoneyBox;

    invoke-virtual {v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$HoneyBox;->positions()I

    move-result v4

    .line 2078
    iget-object v5, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->honeyBox:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$HoneyBox;

    iget-object v5, v5, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$HoneyBox;->geometry:[I

    if-eqz v5, :cond_187

    if-eqz v4, :cond_187

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_122

    const/4 v10, 0x1

    goto :goto_188

    .line 2079
    :cond_122
    iget v5, v9, Landroid/graphics/RectF;->left:F

    sub-float v5, p1, v5

    iget v6, v9, Landroid/graphics/RectF;->top:F

    sub-float v6, p2, v6

    .line 2080
    iget-object v7, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->honeyBox:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$HoneyBox;

    iget-object v7, v7, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$HoneyBox;->geometry:[I

    const/16 v17, 0x0

    aget v7, v7, v17

    int-to-float v7, v7

    div-float/2addr v7, v2

    .line 2081
    nop

    .line 2082
    nop

    .line 2083
    const v2, 0x7f7fffff    # Float.MAX_VALUE

    move v9, v2

    const/4 v2, 0x0

    const/4 v8, 0x0

    :goto_13c
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v10

    invoke-static {v10, v4}, Ljava/lang/Math;->min(II)I

    move-result v10

    if-ge v2, v10, :cond_169

    .line 2084
    iget-object v10, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->honeyBox:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$HoneyBox;

    invoke-virtual {v10, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$HoneyBox;->cellLeft(I)F

    move-result v10

    add-float/2addr v10, v7

    sub-float v10, v5, v10

    iget-object v11, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->honeyBox:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$HoneyBox;

    invoke-virtual {v11, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$HoneyBox;->cellTop(I)F

    move-result v11

    add-float/2addr v11, v7

    sub-float v11, v6, v11

    .line 2085
    float-to-double v12, v10

    float-to-double v10, v11

    invoke-static {v12, v13, v10, v11}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v10

    double-to-float v10, v10

    .line 2086
    cmpg-float v11, v10, v9

    if-gez v11, :cond_166

    .line 2087
    nop

    .line 2088
    move v8, v2

    move v9, v10

    .line 2083
    :cond_166
    add-int/lit8 v2, v2, 0x1

    goto :goto_13c

    .line 2092
    :cond_169
    invoke-interface {v1, v3}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_17c

    iget-object v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->honeyBox:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$HoneyBox;

    invoke-virtual {v0, v8}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$HoneyBox;->cellLeft(I)F

    move-result v0

    add-float/2addr v0, v7

    cmpl-float v0, v5, v0

    if-lez v0, :cond_17c

    const/4 v7, 0x1

    goto :goto_17d

    :cond_17c
    const/4 v7, 0x0

    .line 2093
    :goto_17d
    if-eqz v7, :cond_181

    add-int/lit8 v8, v8, 0x1

    :cond_181
    const/4 v10, 0x1

    filled-new-array {v10, v8}, [I

    move-result-object v0

    return-object v0

    .line 2078
    :cond_187
    const/4 v10, 0x1

    :goto_188
    const/4 v1, 0x0

    filled-new-array {v10, v1}, [I

    move-result-object v0

    return-object v0

    .line 2051
    :cond_18e
    :goto_18e
    const/4 v0, 0x0

    return-object v0
.end method

.method private updateAutoScroll(F)V
    .registers 8

    .line 2098
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->scroll:Landroid/widget/ScrollView;

    invoke-virtual {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->bounds(Landroid/view/View;)Landroid/graphics/RectF;

    move-result-object v0

    .line 2099
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    invoke-static {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$fgetdensity(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;)F

    move-result v1

    const/high16 v2, 0x42400000    # 48.0f

    mul-float/2addr v1, v2

    invoke-virtual {v0}, Landroid/graphics/RectF;->height()F

    move-result v2

    const/high16 v3, 0x40400000    # 3.0f

    div-float/2addr v2, v3

    invoke-static {v1, v2}, Ljava/lang/Math;->min(FF)F

    move-result v1

    .line 2100
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->content:Landroid/widget/LinearLayout;

    invoke-virtual {v2}, Landroid/widget/LinearLayout;->getHeight()I

    move-result v2

    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->scroll:Landroid/widget/ScrollView;

    invoke-virtual {v3}, Landroid/widget/ScrollView;->getHeight()I

    move-result v3

    sub-int/2addr v2, v3

    const/4 v3, 0x0

    invoke-static {v3, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    .line 2101
    nop

    .line 2102
    iget v4, v0, Landroid/graphics/RectF;->top:F

    add-float/2addr v4, v1

    cmpg-float v4, p1, v4

    const/4 v5, 0x0

    if-gez v4, :cond_3a

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    goto :goto_4d

    .line 2103
    :cond_3a
    iget v3, v0, Landroid/graphics/RectF;->bottom:F

    sub-float/2addr v3, v1

    cmpl-float v1, p1, v3

    if-lez v1, :cond_4c

    iget v0, v0, Landroid/graphics/RectF;->bottom:F

    cmpg-float p1, p1, v0

    if-gtz p1, :cond_4c

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    goto :goto_4d

    .line 2104
    :cond_4c
    move-object p1, v5

    :goto_4d
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->autoScrollTarget:Ljava/lang/Integer;

    invoke-static {p1, v0}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_56

    return-void

    .line 2105
    :cond_56
    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->autoScrollTarget:Ljava/lang/Integer;

    .line 2106
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->autoScroll:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_61

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->autoScroll:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    .line 2107
    :cond_61
    iput-object v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->autoScroll:Landroid/animation/ValueAnimator;

    .line 2108
    if-nez p1, :cond_66

    return-void

    .line 2109
    :cond_66
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->scroll:Landroid/widget/ScrollView;

    invoke-virtual {v0}, Landroid/widget/ScrollView;->getScrollY()I

    move-result v0

    .line 2110
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    sub-int/2addr v1, v0

    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v1

    .line 2111
    if-nez v1, :cond_78

    return-void

    .line 2112
    :cond_78
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    filled-new-array {v0, p1}, [I

    move-result-object p1

    invoke-static {p1}, Landroid/animation/ValueAnimator;->ofInt([I)Landroid/animation/ValueAnimator;

    move-result-object p1

    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->autoScroll:Landroid/animation/ValueAnimator;

    .line 2113
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->autoScroll:Landroid/animation/ValueAnimator;

    int-to-long v0, v1

    const-wide/16 v2, 0x2

    mul-long/2addr v0, v2

    invoke-virtual {p1, v0, v1}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 2114
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->autoScroll:Landroid/animation/ValueAnimator;

    new-instance v0, Landroid/view/animation/LinearInterpolator;

    invoke-direct {v0}, Landroid/view/animation/LinearInterpolator;-><init>()V

    invoke-virtual {p1, v0}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 2115
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->autoScroll:Landroid/animation/ValueAnimator;

    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage$$ExternalSyntheticLambda10;

    invoke-direct {v0, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage$$ExternalSyntheticLambda10;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;)V

    invoke-virtual {p1, v0}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 2116
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->autoScroll:Landroid/animation/ValueAnimator;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->start()V

    .line 2117
    return-void
.end method


# virtual methods
.method dragEnded()V
    .registers 2

    .line 2132
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->preview:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;

    .line 2133
    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->target:[I

    .line 2134
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->stopAutoScroll()V

    .line 2135
    return-void
.end method

.method drop()V
    .registers 3

    .line 2127
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->preview:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;

    invoke-virtual {v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->commit(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;)V

    .line 2128
    return-void
.end method

.method hover(FF)V
    .registers 9

    .line 2033
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    invoke-virtual {v0, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->dragOf(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Page;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Drag;

    move-result-object v0

    .line 2034
    if-nez v0, :cond_9

    return-void

    .line 2035
    :cond_9
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    invoke-virtual {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->committed()Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;

    move-result-object v1

    .line 2036
    iget-object v2, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Drag;->spec:Ljava/lang/String;

    invoke-direct {p0, p1, p2, v2, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->targetAt(FFLjava/lang/String;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;)[I

    move-result-object p1

    .line 2037
    invoke-direct {p0, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->updateAutoScroll(F)V

    .line 2038
    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->target:[I

    invoke-static {p1, p2}, Ljava/util/Arrays;->equals([I[I)Z

    move-result p2

    if-eqz p2, :cond_21

    return-void

    .line 2039
    :cond_21
    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->target:[I

    .line 2041
    if-nez p1, :cond_27

    const/4 p1, 0x0

    goto :goto_50

    :cond_27
    iget-object p2, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Drag;->spec:Ljava/lang/String;

    .line 2042
    const/4 v2, 0x0

    aget v3, p1, v2

    const/4 v4, 0x1

    if-nez v3, :cond_31

    move v5, v2

    goto :goto_3d

    :cond_31
    aget v3, p1, v2

    const/4 v5, 0x3

    if-ne v3, v5, :cond_38

    move v5, v4

    goto :goto_3d

    .line 2043
    :cond_38
    aget v3, p1, v2

    if-ne v3, v4, :cond_3d

    const/4 v5, 0x2

    :cond_3d
    :goto_3d
    aget p1, p1, v4

    iget v3, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Drag;->type:I

    if-nez v3, :cond_4b

    .line 2044
    invoke-direct {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->removable(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Drag;)Z

    move-result v0

    if-eqz v0, :cond_4b

    move v2, v4

    goto :goto_4c

    :cond_4b
    nop

    .line 2041
    :goto_4c
    invoke-virtual {v1, p2, v5, p1, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->dropOn(Ljava/lang/String;IIZ)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;

    move-result-object p1

    :goto_50
    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->preview:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;

    .line 2045
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->render()V

    .line 2046
    return-void
.end method

.method synthetic lambda$bindOptions$0$com-android-systemui-samsung-quicksetting-shoal-ShoalEditView$ExpandedPage(Ljava/lang/String;Landroid/view/View;)V
    .registers 4

    .line 1992
    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    invoke-virtual {p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->canRemove()Z

    move-result p2

    if-eqz p2, :cond_17

    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->committed()Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->remove(Ljava/lang/String;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;

    move-result-object p1

    invoke-virtual {p2, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->commit(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;)V

    .line 1993
    :cond_17
    return-void
.end method

.method synthetic lambda$bindOptions$1$com-android-systemui-samsung-quicksetting-shoal-ShoalEditView$ExpandedPage(Ljava/lang/String;Landroid/view/View;)V
    .registers 4

    .line 1997
    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->committed()Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->toBig(Ljava/lang/String;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;

    move-result-object p1

    invoke-virtual {p2, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->commit(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;)V

    return-void
.end method

.method synthetic lambda$bindOptions$2$com-android-systemui-samsung-quicksetting-shoal-ShoalEditView$ExpandedPage(Ljava/lang/String;Landroid/view/View;)V
    .registers 5

    .line 1999
    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->committed()Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->toCircle(Ljava/lang/String;I)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;

    move-result-object p1

    invoke-virtual {p2, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->commit(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;)V

    return-void
.end method

.method synthetic lambda$bindOptions$3$com-android-systemui-samsung-quicksetting-shoal-ShoalEditView$ExpandedPage(ZLjava/lang/String;Landroid/view/View;)V
    .registers 5

    .line 2007
    iget-object p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    if-eqz p1, :cond_10

    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    invoke-virtual {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->committed()Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->toCircle(Ljava/lang/String;I)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;

    move-result-object p1

    goto :goto_1a

    :cond_10
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    invoke-virtual {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->committed()Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;

    move-result-object p1

    invoke-virtual {p1, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->toBig(Ljava/lang/String;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;

    move-result-object p1

    :goto_1a
    invoke-virtual {p3, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->commit(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;)V

    return-void
.end method

.method synthetic lambda$bindOptions$4$com-android-systemui-samsung-quicksetting-shoal-ShoalEditView$ExpandedPage(Ljava/lang/String;Landroid/view/View;)V
    .registers 5

    .line 2013
    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    invoke-virtual {p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->committed()Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;

    move-result-object p2

    invoke-virtual {p2, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->freeJunctionFor(Ljava/lang/String;)I

    move-result p2

    .line 2014
    if-ltz p2, :cond_1b

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    invoke-virtual {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->committed()Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;

    move-result-object v1

    invoke-virtual {v1, p1, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->toJunction(Ljava/lang/String;I)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->commit(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;)V

    .line 2015
    :cond_1b
    return-void
.end method

.method synthetic lambda$junctionView$0$com-android-systemui-samsung-quicksetting-shoal-ShoalEditView$ExpandedPage(ILandroid/view/View;)V
    .registers 3

    .line 1921
    invoke-direct {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->onJunctionClick(I)V

    return-void
.end method

.method synthetic lambda$junctionView$1$com-android-systemui-samsung-quicksetting-shoal-ShoalEditView$ExpandedPage(ILcom/android/systemui/samsung/quicksetting/shoal/ShoalEditJunctionView;Landroid/view/View;)Z
    .registers 5

    .line 1923
    iget-object p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    invoke-virtual {p3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->committed()Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;

    move-result-object p3

    invoke-virtual {p3, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->junctionTile(I)Ljava/lang/String;

    move-result-object p1

    .line 1924
    const/4 p3, 0x0

    if-nez p1, :cond_e

    return p3

    .line 1925
    :cond_e
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    invoke-virtual {v0, p2, p1, p3, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->beginDrag(Landroid/view/View;Ljava/lang/String;ILcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Page;)V

    .line 1926
    const/4 p1, 0x1

    return p1
.end method

.method synthetic lambda$new$0$com-android-systemui-samsung-quicksetting-shoal-ShoalEditView$ExpandedPage()V
    .registers 2

    .line 1800
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->selected:Ljava/lang/String;

    .line 1801
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->render()V

    .line 1802
    return-void
.end method

.method synthetic lambda$new$1$com-android-systemui-samsung-quicksetting-shoal-ShoalEditView$ExpandedPage(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;Landroid/view/View;IIII)V
    .registers 7

    .line 1805
    invoke-virtual {p1, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->dragOf(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Page;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Drag;

    move-result-object p1

    .line 1806
    if-eqz p1, :cond_d

    iget p2, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Drag;->x:F

    iget p1, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Drag;->y:F

    invoke-virtual {p0, p2, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->hover(FF)V

    .line 1807
    :cond_d
    return-void
.end method

.method synthetic lambda$updateAutoScroll$0$com-android-systemui-samsung-quicksetting-shoal-ShoalEditView$ExpandedPage(Landroid/animation/ValueAnimator;)V
    .registers 4

    .line 2115
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->scroll:Landroid/widget/ScrollView;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p1}, Landroid/widget/ScrollView;->scrollTo(II)V

    return-void
.end method

.method onAddDragStart()V
    .registers 2

    .line 1964
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->pickSlot:Ljava/lang/Integer;

    .line 1965
    return-void
.end method

.method onDragStart()V
    .registers 2

    .line 1958
    invoke-super {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Page;->onDragStart()V

    .line 1959
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->pickSlot:Ljava/lang/Integer;

    .line 1960
    return-void
.end method

.method onTileClick(Ljava/lang/String;)V
    .registers 3

    .line 1935
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->pickSlot:Ljava/lang/Integer;

    .line 1936
    invoke-super {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Page;->onTileClick(Ljava/lang/String;)V

    .line 1937
    return-void
.end method

.method onTrayClick(Ljava/lang/String;)V
    .registers 4

    .line 2022
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->pickSlot:Ljava/lang/Integer;

    .line 2023
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->pickSlot:Ljava/lang/Integer;

    .line 2024
    if-eqz v0, :cond_15

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    invoke-virtual {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->committed()Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-virtual {v1, p1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->toJunction(Ljava/lang/String;I)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;

    move-result-object v1

    .line 2025
    :cond_15
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    if-eqz v1, :cond_1a

    goto :goto_24

    :cond_1a
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    invoke-virtual {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->committed()Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;

    move-result-object v1

    invoke-virtual {v1, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->toCircle(Ljava/lang/String;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;

    move-result-object v1

    :goto_24
    invoke-virtual {v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->commit(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;)V

    .line 2026
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->render()V

    .line 2027
    return-void
.end method

.method render()V
    .registers 17

    .line 1826
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    invoke-virtual {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->committed()Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;

    move-result-object v1

    .line 1829
    iget-object v2, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->selected:Ljava/lang/String;

    const/4 v3, 0x0

    if-eqz v2, :cond_17

    iget-object v2, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->selected:Ljava/lang/String;

    invoke-virtual {v1, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->contains(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_17

    iput-object v3, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->selected:Ljava/lang/String;

    .line 1830
    :cond_17
    iget-object v2, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->pickSlot:Ljava/lang/Integer;

    if-eqz v2, :cond_35

    iget-object v2, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->pickSlot:Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-virtual {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->junctionCount()I

    move-result v4

    if-ge v2, v4, :cond_33

    iget-object v2, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->pickSlot:Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->junctionTile(I)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_35

    .line 1831
    :cond_33
    iput-object v3, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->pickSlot:Ljava/lang/Integer;

    .line 1833
    :cond_35
    iget-object v2, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->preview:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;

    if-eqz v2, :cond_3c

    iget-object v2, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->preview:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;

    goto :goto_3d

    :cond_3c
    move-object v2, v1

    .line 1834
    :goto_3d
    iget-object v4, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    invoke-virtual {v4, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->dragOf(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Page;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Drag;

    move-result-object v4

    .line 1835
    iget-object v5, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->selected:Ljava/lang/String;

    if-nez v5, :cond_4d

    new-instance v5, Ljava/util/HashSet;

    invoke-direct {v5}, Ljava/util/HashSet;-><init>()V

    goto :goto_53

    .line 1836
    :cond_4d
    iget-object v5, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->selected:Ljava/lang/String;

    invoke-virtual {v1, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->junctionsFor(Ljava/lang/String;)Ljava/util/Set;

    move-result-object v5

    .line 1838
    :goto_53
    iget-object v6, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->bigLabel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$SectionLabel;

    iget-object v7, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    invoke-static {v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$fgetstrings(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;

    move-result-object v7

    iget-object v7, v7, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;->bigTiles:Ljava/lang/String;

    iget-object v8, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->big:Ljava/util/List;

    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v8

    invoke-static {v8}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v8

    iget-object v9, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    iget-object v9, v9, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->pal:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;

    iget v9, v9, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;->accentText:I

    iget-object v10, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    invoke-static {v10}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$fgetstrings(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;

    move-result-object v10

    iget-object v10, v10, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;->dragToReorder:Ljava/lang/String;

    invoke-virtual {v6, v7, v8, v9, v10}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$SectionLabel;->bind(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)V

    .line 1839
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 1840
    iget-object v7, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->big:Ljava/util/List;

    invoke-interface {v7}, Ljava/util/List;->isEmpty()Z

    move-result v7

    const/4 v8, 0x0

    const/4 v9, 0x1

    if-eqz v7, :cond_ae

    .line 1841
    iget-object v7, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->noBig:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$Empty;

    if-nez v7, :cond_a2

    new-instance v7, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$Empty;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->getContext()Landroid/content/Context;

    move-result-object v10

    iget-object v11, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    invoke-static {v11}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$fgetstrings(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;

    move-result-object v11

    iget-object v11, v11, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;->noBig:Ljava/lang/String;

    iget-object v12, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    iget-object v12, v12, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->pal:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;

    invoke-direct {v7, v10, v11, v12}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$Empty;-><init>(Landroid/content/Context;Ljava/lang/String;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;)V

    iput-object v7, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->noBig:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$Empty;

    .line 1842
    :cond_a2
    iget-object v7, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->noBig:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$Empty;

    invoke-virtual {v6, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1843
    iget-object v7, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->wideViews:Ljava/util/HashMap;

    invoke-virtual {v7}, Ljava/util/HashMap;->clear()V

    goto/16 :goto_179

    .line 1845
    :cond_ae
    new-instance v7, Ljava/util/HashSet;

    iget-object v10, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->big:Ljava/util/List;

    invoke-direct {v7, v10}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    .line 1846
    iget-object v10, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->wideViews:Ljava/util/HashMap;

    invoke-virtual {v10}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    move-result-object v10

    invoke-interface {v10, v7}, Ljava/util/Set;->retainAll(Ljava/util/Collection;)Z

    .line 1847
    invoke-virtual {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->junctionCount()I

    move-result v7

    .line 1848
    move v10, v8

    :goto_c3
    iget-object v11, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->big:Ljava/util/List;

    invoke-interface {v11}, Ljava/util/List;->size()I

    move-result v11

    if-ge v10, v11, :cond_112

    .line 1849
    iget-object v11, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->big:Ljava/util/List;

    invoke-interface {v11, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/String;

    .line 1850
    iget-object v12, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->wideViews:Ljava/util/HashMap;

    invoke-virtual {v0, v12, v11, v8}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->tileView(Ljava/util/HashMap;Ljava/lang/String;I)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;

    move-result-object v12

    .line 1851
    iget-object v13, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->selected:Ljava/lang/String;

    invoke-virtual {v11, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    iget-object v14, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    invoke-virtual {v14, v0, v11}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->isMoving(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Page;Ljava/lang/String;)Z

    move-result v11

    invoke-virtual {v12, v13, v11}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->setState(ZZ)V

    .line 1853
    div-int/lit8 v11, v10, 0x2

    .line 1854
    add-int/lit8 v13, v11, -0x1

    invoke-static {v13}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->below(I)I

    move-result v13

    invoke-static {v11}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->below(I)I

    move-result v11

    .line 1855
    if-ltz v13, :cond_fa

    if-ge v13, v7, :cond_fa

    move v13, v9

    goto :goto_fb

    :cond_fa
    move v13, v8

    :goto_fb
    if-ltz v11, :cond_101

    if-ge v11, v7, :cond_101

    move v11, v9

    goto :goto_102

    :cond_101
    move v11, v8

    :goto_102
    rem-int/lit8 v14, v10, 0x2

    if-nez v14, :cond_108

    move v14, v9

    goto :goto_109

    :cond_108
    move v14, v8

    :goto_109
    invoke-virtual {v12, v13, v11, v14}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->setScoops(ZZZ)V

    .line 1856
    invoke-virtual {v6, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1848
    add-int/lit8 v10, v10, 0x1

    goto :goto_c3

    .line 1858
    :cond_112
    iget-object v10, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->junctionViews:Ljava/util/HashMap;

    invoke-virtual {v10}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    move-result-object v10

    new-instance v11, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage$$ExternalSyntheticLambda0;

    invoke-direct {v11, v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage$$ExternalSyntheticLambda0;-><init>(I)V

    invoke-interface {v10, v11}, Ljava/util/Set;->removeIf(Ljava/util/function/Predicate;)Z

    .line 1859
    move v10, v8

    :goto_121
    if-ge v10, v7, :cond_179

    .line 1860
    invoke-direct {v0, v10}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->junctionView(I)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditJunctionView;

    move-result-object v11

    .line 1861
    invoke-virtual {v2, v10}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->junctionTile(I)Ljava/lang/String;

    move-result-object v12

    .line 1862
    if-eqz v12, :cond_13a

    iget-object v13, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    invoke-static {v13}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$fgetbySpec(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;)Ljava/util/HashMap;

    move-result-object v13

    invoke-virtual {v13, v12}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$Tile;

    goto :goto_13b

    :cond_13a
    move-object v13, v3

    .line 1863
    :goto_13b
    if-eqz v12, :cond_147

    iget-object v14, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->selected:Ljava/lang/String;

    invoke-virtual {v12, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_147

    move v14, v9

    goto :goto_148

    :cond_147
    move v14, v8

    :goto_148
    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    invoke-interface {v5, v15}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v15

    if-nez v15, :cond_161

    iget-object v15, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->pickSlot:Ljava/lang/Integer;

    if-eqz v15, :cond_15f

    iget-object v15, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->pickSlot:Ljava/lang/Integer;

    .line 1864
    invoke-virtual {v15}, Ljava/lang/Integer;->intValue()I

    move-result v15

    if-ne v15, v10, :cond_15f

    goto :goto_161

    :cond_15f
    move v15, v8

    goto :goto_162

    :cond_161
    :goto_161
    move v15, v9

    :goto_162
    if-eqz v12, :cond_16e

    iget-object v8, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    invoke-virtual {v8, v0, v12}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->isMoving(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Page;Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_16e

    move v8, v9

    goto :goto_16f

    :cond_16e
    const/4 v8, 0x0

    .line 1863
    :goto_16f
    invoke-virtual {v11, v13, v14, v15, v8}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditJunctionView;->bind(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$Tile;ZZZ)V

    .line 1865
    invoke-virtual {v6, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1859
    add-int/lit8 v10, v10, 0x1

    const/4 v8, 0x0

    goto :goto_121

    .line 1868
    :cond_179
    :goto_179
    iget-object v7, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->wideBox:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$WideBox;

    invoke-virtual {v7, v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$WideBox;->setChildren(Ljava/util/List;)V

    .line 1870
    invoke-virtual {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->shownCircles()Ljava/util/List;

    move-result-object v2

    .line 1871
    iget-object v6, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->circleLabel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$SectionLabel;

    iget-object v7, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    invoke-static {v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$fgetstrings(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;

    move-result-object v7

    iget-object v7, v7, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;->circles:Ljava/lang/String;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v8

    invoke-static {v8}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v8

    iget-object v10, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    iget-object v10, v10, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->pal:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;

    iget v10, v10, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;->accentText:I

    invoke-virtual {v6, v7, v8, v10, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$SectionLabel;->bind(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)V

    .line 1872
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 1873
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_1ce

    .line 1874
    iget-object v2, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->noCircles:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$Empty;

    if-nez v2, :cond_1c3

    new-instance v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$Empty;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->getContext()Landroid/content/Context;

    move-result-object v7

    iget-object v8, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    invoke-static {v8}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$fgetstrings(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;

    move-result-object v8

    iget-object v8, v8, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;->noCircles:Ljava/lang/String;

    iget-object v10, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    iget-object v10, v10, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->pal:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;

    invoke-direct {v2, v7, v8, v10}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$Empty;-><init>(Landroid/content/Context;Ljava/lang/String;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;)V

    iput-object v2, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->noCircles:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$Empty;

    .line 1875
    :cond_1c3
    iget-object v2, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->noCircles:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$Empty;

    invoke-virtual {v6, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1876
    iget-object v2, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->circleViews:Ljava/util/HashMap;

    invoke-virtual {v2}, Ljava/util/HashMap;->clear()V

    goto :goto_205

    .line 1878
    :cond_1ce
    new-instance v7, Ljava/util/HashSet;

    invoke-direct {v7, v2}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    .line 1879
    iget-object v8, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->circleViews:Ljava/util/HashMap;

    invoke-virtual {v8}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    move-result-object v8

    invoke-interface {v8, v7}, Ljava/util/Set;->retainAll(Ljava/util/Collection;)Z

    .line 1880
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1e0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_205

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    .line 1881
    iget-object v8, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->circleViews:Ljava/util/HashMap;

    invoke-virtual {v0, v8, v7, v9}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->tileView(Ljava/util/HashMap;Ljava/lang/String;I)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;

    move-result-object v8

    .line 1882
    iget-object v10, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->selected:Ljava/lang/String;

    invoke-virtual {v7, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    iget-object v11, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    invoke-virtual {v11, v0, v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->isMoving(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Page;Ljava/lang/String;)Z

    move-result v7

    invoke-virtual {v8, v10, v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->setState(ZZ)V

    .line 1883
    invoke-virtual {v6, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1884
    goto :goto_1e0

    .line 1886
    :cond_205
    :goto_205
    iget-object v2, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->honeyBox:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$HoneyBox;

    invoke-virtual {v2, v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$HoneyBox;->setChildren(Ljava/util/List;)V

    .line 1889
    iget-object v2, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->selected:Ljava/lang/String;

    if-eqz v2, :cond_21d

    iget-object v2, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    invoke-static {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$fgetbySpec(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;)Ljava/util/HashMap;

    move-result-object v2

    iget-object v3, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->selected:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    move-object v3, v2

    check-cast v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$Tile;

    .line 1890
    :cond_21d
    iget-object v2, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->hint:Landroid/widget/TextView;

    iget-object v6, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    iget-object v6, v6, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->pal:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;

    iget v6, v6, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;->muted:I

    invoke-virtual {v2, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1891
    iget-object v2, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->pickSlot:Ljava/lang/Integer;

    if-eqz v2, :cond_24d

    iget-object v2, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->hint:Landroid/widget/TextView;

    iget-object v5, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    invoke-static {v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$fgetstrings(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;

    move-result-object v5

    iget-object v5, v5, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;->hintPick:Ljava/lang/String;

    iget-object v6, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->pickSlot:Ljava/lang/Integer;

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    add-int/2addr v6, v9

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    filled-new-array {v6}, [Ljava/lang/Object;

    move-result-object v6

    invoke-static {v5, v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$smfmt(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_294

    .line 1892
    :cond_24d
    if-eqz v3, :cond_26d

    invoke-interface {v5}, Ljava/util/Set;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_26d

    iget-object v2, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->hint:Landroid/widget/TextView;

    iget-object v5, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    invoke-static {v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$fgetstrings(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;

    move-result-object v5

    iget-object v5, v5, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;->hintSelectedJunctions:Ljava/lang/String;

    iget-object v6, v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$Tile;->label:Ljava/lang/CharSequence;

    filled-new-array {v6}, [Ljava/lang/Object;

    move-result-object v6

    invoke-static {v5, v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$smfmt(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_294

    .line 1893
    :cond_26d
    if-eqz v3, :cond_287

    iget-object v2, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->hint:Landroid/widget/TextView;

    iget-object v5, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    invoke-static {v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$fgetstrings(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;

    move-result-object v5

    iget-object v5, v5, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;->hintSelected:Ljava/lang/String;

    iget-object v6, v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$Tile;->label:Ljava/lang/CharSequence;

    filled-new-array {v6}, [Ljava/lang/Object;

    move-result-object v6

    invoke-static {v5, v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$smfmt(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_294

    .line 1894
    :cond_287
    iget-object v2, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->hint:Landroid/widget/TextView;

    iget-object v5, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    invoke-static {v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$fgetstrings(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;

    move-result-object v5

    iget-object v5, v5, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;->hintIdle:Ljava/lang/String;

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1897
    :goto_294
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 1898
    iget-object v5, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    invoke-static {v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$fgettiles(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;)Ljava/util/List;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_2a3
    :goto_2a3
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_2bb

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$Tile;

    iget-object v7, v6, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$Tile;->spec:Ljava/lang/String;

    invoke-virtual {v1, v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->contains(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_2a3

    invoke-virtual {v2, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2a3

    .line 1899
    :cond_2bb
    if-eqz v4, :cond_2bf

    move v5, v9

    goto :goto_2c0

    :cond_2bf
    const/4 v5, 0x0

    .line 1900
    :goto_2c0
    if-eqz v3, :cond_2d4

    if-nez v5, :cond_2d4

    .line 1901
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    invoke-direct {v0, v1, v3, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->bindOptions(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$Tile;I)V

    .line 1902
    iget-object v1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->tray:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tray;

    iget-object v2, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->options:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Options;

    invoke-virtual {v1, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tray;->show(Landroid/view/View;)V

    goto/16 :goto_33d

    .line 1905
    :cond_2d4
    if-eqz v5, :cond_2e9

    iget v1, v4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Drag;->type:I

    if-nez v1, :cond_2e9

    invoke-direct {v0, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->removable(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Drag;)Z

    move-result v1

    if-eqz v1, :cond_2e9

    iget-object v1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    invoke-static {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$fgetstrings(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;

    move-result-object v1

    iget-object v1, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;->trayRemove:Ljava/lang/String;

    goto :goto_316

    .line 1906
    :cond_2e9
    if-eqz v5, :cond_2ee

    const-string v1, ""

    goto :goto_316

    .line 1907
    :cond_2ee
    iget-object v1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->pickSlot:Ljava/lang/Integer;

    if-eqz v1, :cond_30e

    iget-object v1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    invoke-static {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$fgetstrings(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;

    move-result-object v1

    iget-object v1, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;->trayHintPick:Ljava/lang/String;

    iget-object v3, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->pickSlot:Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    add-int/2addr v3, v9

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {v1, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$smfmt(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    goto :goto_316

    .line 1908
    :cond_30e
    iget-object v1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    invoke-static {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$fgetstrings(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;

    move-result-object v1

    iget-object v1, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;->trayHint:Ljava/lang/String;

    .line 1909
    :goto_316
    iget-object v3, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->tray:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tray;

    iget-object v3, v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tray;->body:Landroid/widget/ScrollView;

    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Landroid/widget/ScrollView;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    iget-object v6, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->available:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;

    if-eq v3, v6, :cond_328

    iget-object v3, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->available:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;

    const/4 v6, -0x1

    iput v6, v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;->category:I

    .line 1910
    :cond_328
    iget-object v3, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->available:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;

    iget-object v6, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->pickSlot:Ljava/lang/Integer;

    if-eqz v6, :cond_332

    if-nez v5, :cond_332

    move v8, v9

    goto :goto_333

    :cond_332
    move v8, v4

    :goto_333
    invoke-virtual {v3, v2, v5, v1, v8}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;->bind(Ljava/util/List;ZLjava/lang/String;Z)V

    .line 1911
    iget-object v1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->tray:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tray;

    iget-object v2, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->available:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;

    invoke-virtual {v1, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tray;->show(Landroid/view/View;)V

    .line 1913
    :goto_33d
    iget-object v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->tray:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tray;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tray;->invalidate()V

    .line 1914
    return-void
.end method

.method restyle()V
    .registers 4

    .line 1812
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->wideViews:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1e

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    iget-object v2, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->pal:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;

    invoke-virtual {v1, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->restyle(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;)V

    goto :goto_a

    .line 1813
    :cond_1e
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->circleViews:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_28
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3c

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    iget-object v2, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->pal:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;

    invoke-virtual {v1, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->restyle(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;)V

    goto :goto_28

    .line 1814
    :cond_3c
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->available:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;

    iget-object v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;->views:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_48
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_5c

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    iget-object v2, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->pal:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;

    invoke-virtual {v1, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->restyle(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;)V

    goto :goto_48

    .line 1815
    :cond_5c
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->junctionViews:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_66
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_7a

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditJunctionView;

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    iget-object v2, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->pal:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;

    invoke-virtual {v1, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditJunctionView;->restyle(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;)V

    goto :goto_66

    .line 1816
    :cond_7a
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->noBig:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$Empty;

    if-eqz v0, :cond_87

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->noBig:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$Empty;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    iget-object v1, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->pal:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;

    invoke-virtual {v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$Empty;->restyle(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;)V

    .line 1817
    :cond_87
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->noCircles:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$Empty;

    if-eqz v0, :cond_94

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->noCircles:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$Empty;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    iget-object v1, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->pal:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;

    invoke-virtual {v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$Empty;->restyle(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;)V

    .line 1818
    :cond_94
    return-void
.end method

.method scrollToTop()V
    .registers 3

    .line 1821
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->scroll:Landroid/widget/ScrollView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, v1}, Landroid/widget/ScrollView;->smoothScrollTo(II)V

    .line 1822
    return-void
.end method

.method stopAutoScroll()V
    .registers 2

    .line 2120
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->autoScroll:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_9

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->autoScroll:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    .line 2121
    :cond_9
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->autoScroll:Landroid/animation/ValueAnimator;

    .line 2122
    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->autoScrollTarget:Ljava/lang/Integer;

    .line 2123
    return-void
.end method
