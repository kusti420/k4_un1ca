.class final Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;
.super Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Page;
.source "ShoalEditView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "CollapsedPage"
.end annotation


# instance fields
.field private final available:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;

.field private final box:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$CollapsedBox;

.field private final count:Landroid/widget/TextView;

.field private current:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final follow:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Chip;

.field private final hint:Landroid/widget/TextView;

.field private final label:Landroid/widget/TextView;

.field private final options:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Options;

.field private final perRow:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Stepper;

.field preview:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final rowsStepper:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Stepper;

.field private final slots:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$Slot;",
            ">;"
        }
    .end annotation
.end field

.field private target:[I

.field final synthetic this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

.field private final views:Ljava/util/HashMap;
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
.method static bridge synthetic -$$Nest$fgetavailable(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;
    .registers 1

    iget-object p0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->available:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetfollow(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Chip;
    .registers 1

    iget-object p0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->follow:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Chip;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetoptions(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Options;
    .registers 1

    iget-object p0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->options:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Options;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetperRow(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Stepper;
    .registers 1

    iget-object p0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->perRow:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Stepper;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetrowsStepper(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Stepper;
    .registers 1

    iget-object p0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->rowsStepper:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Stepper;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetslots(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;)Ljava/util/ArrayList;
    .registers 1

    iget-object p0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->slots:Ljava/util/ArrayList;

    return-object p0
.end method

.method constructor <init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;Landroid/content/Context;)V
    .registers 14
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

    .line 2224
    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    .line 2225
    invoke-direct/range {p0 .. p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Page;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;Landroid/content/Context;)V

    .line 2215
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->views:Ljava/util/HashMap;

    .line 2216
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->slots:Ljava/util/ArrayList;

    .line 2222
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->current:Ljava/util/List;

    .line 2227
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 2228
    const/4 v6, 0x0

    invoke-virtual {v3, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 2229
    const/16 v0, 0x10

    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 2230
    const/16 v0, 0x190

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts;->mono(I)Landroid/graphics/Typeface;

    move-result-object v4

    iget-object v5, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->pal:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;

    iget v5, v5, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;->muted:I

    const/high16 v7, 0x41300000    # 11.0f

    const/4 v8, 0x1

    invoke-static {p2, v4, v7, v5, v8}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts;->text(Landroid/content/Context;Landroid/graphics/Typeface;FII)Landroid/widget/TextView;

    move-result-object v4

    iput-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->label:Landroid/widget/TextView;

    .line 2231
    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->label:Landroid/widget/TextView;

    const v5, 0x3da3d70a    # 0.08f

    invoke-static {v4, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts;->tracking(Landroid/widget/TextView;F)V

    .line 2232
    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->label:Landroid/widget/TextView;

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v9, 0x3f800000    # 1.0f

    const/4 v10, -0x2

    invoke-direct {v5, v10, v10, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2234
    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts;->mono(I)Landroid/graphics/Typeface;

    move-result-object v0

    iget-object v4, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->pal:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;

    iget v4, v4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;->accent:I

    invoke-static {p2, v0, v7, v4, v8}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts;->text(Landroid/content/Context;Landroid/graphics/Typeface;FII)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->count:Landroid/widget/TextView;

    .line 2235
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v10, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 2237
    const/high16 v4, 0x41000000    # 8.0f

    invoke-static {p1, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$mpx(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;F)I

    move-result v5

    invoke-virtual {v0, v5}, Landroid/widget/LinearLayout$LayoutParams;->setMarginStart(I)V

    .line 2238
    iget-object v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->count:Landroid/widget/TextView;

    invoke-virtual {v3, v5, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2239
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Chip;

    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$fgetstrings(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;

    move-result-object v5

    iget-object v5, v5, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;->follow:Ljava/lang/String;

    invoke-direct {v0, p2, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Chip;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->follow:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Chip;

    .line 2240
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->follow:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Chip;

    const/high16 v5, 0x41f00000    # 30.0f

    invoke-static {p1, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$mpx(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;F)I

    move-result v5

    invoke-virtual {v0, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Chip;->setMinimumHeight(I)V

    .line 2241
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->follow:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Chip;

    invoke-virtual {v0, v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Chip;->setSingleLine(Z)V

    .line 2242
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->follow:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Chip;

    const/4 v5, 0x2

    invoke-virtual {v0, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Chip;->setMaxLines(I)V

    .line 2243
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->follow:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Chip;

    sget-object v5, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v0, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Chip;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 2244
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->follow:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Chip;

    new-instance v5, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage$$ExternalSyntheticLambda0;

    invoke-direct {v5, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage$$ExternalSyntheticLambda0;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;)V

    invoke-virtual {v0, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Chip;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2245
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ControlPair;

    iget-object v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->follow:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Chip;

    invoke-static {p1, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$mpx(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;F)I

    move-result v4

    move-object v1, v5

    move v5, v4

    move-object v4, v1

    move-object v1, p1

    move-object v2, p2

    invoke-direct/range {v0 .. v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ControlPair;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;Landroid/content/Context;Landroid/view/View;Landroid/view/View;I)V

    invoke-virtual {p0, v0, v10, v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->add(Landroid/view/View;II)V

    .line 2247
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Stepper;

    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$fgetstrings(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;

    move-result-object v2

    iget-object v3, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;->perRow:Ljava/lang/String;

    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$fgetstrings(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;

    move-result-object v2

    iget-object v4, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;->perRowFewer:Ljava/lang/String;

    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$fgetstrings(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;

    move-result-object v2

    iget-object v5, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;->perRowMore:Ljava/lang/String;

    new-instance v6, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage$$ExternalSyntheticLambda1;

    invoke-direct {v6, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage$$ExternalSyntheticLambda1;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;)V

    move-object v2, p2

    invoke-direct/range {v0 .. v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Stepper;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/function/IntConsumer;)V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->perRow:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Stepper;

    .line 2249
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Stepper;

    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$fgetstrings(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;

    move-result-object v2

    iget-object v3, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;->rows:Ljava/lang/String;

    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$fgetstrings(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;

    move-result-object v2

    iget-object v4, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;->rowsFewer:Ljava/lang/String;

    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$fgetstrings(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;

    move-result-object v2

    iget-object v5, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;->rowsMore:Ljava/lang/String;

    new-instance v6, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage$$ExternalSyntheticLambda2;

    invoke-direct {v6, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage$$ExternalSyntheticLambda2;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;)V

    move-object v2, p2

    invoke-direct/range {v0 .. v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Stepper;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/function/IntConsumer;)V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->rowsStepper:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Stepper;

    .line 2251
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ControlPair;

    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->perRow:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Stepper;

    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->rowsStepper:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Stepper;

    const/4 v5, 0x0

    invoke-direct/range {v0 .. v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ControlPair;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;Landroid/content/Context;Landroid/view/View;Landroid/view/View;I)V

    const/16 v3, 0x8

    invoke-virtual {p0, v0, v10, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->add(Landroid/view/View;II)V

    .line 2252
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$CollapsedBox;

    invoke-direct {v0, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$CollapsedBox;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->box:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$CollapsedBox;

    .line 2253
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->box:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$CollapsedBox;

    const/16 v3, 0xe

    invoke-virtual {p0, v0, v10, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->add(Landroid/view/View;II)V

    .line 2254
    invoke-static/range {p1 .. p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$mhintText(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;Landroid/content/Context;)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->hint:Landroid/widget/TextView;

    .line 2255
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->hint:Landroid/widget/TextView;

    const/16 v3, 0x12

    invoke-virtual {p0, v0, v10, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->add(Landroid/view/View;II)V

    .line 2256
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;

    invoke-direct {v0, p1, p2, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;Landroid/content/Context;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Page;)V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->available:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;

    .line 2257
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Options;

    new-instance v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage$$ExternalSyntheticLambda3;

    invoke-direct {v3, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage$$ExternalSyntheticLambda3;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;)V

    invoke-direct {v0, p1, p2, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Options;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;Landroid/content/Context;Ljava/lang/Runnable;)V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->options:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Options;

    .line 2261
    return-void
.end method

.method private capacity()I
    .registers 3

    .line 2273
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$fgetcolumns(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;)I

    move-result v0

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    invoke-static {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$fgetrows(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;)I

    move-result v1

    mul-int/2addr v0, v1

    return v0
.end method

.method private collapsedTiles()Ljava/util/List;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 2278
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->committed()Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;

    move-result-object v0

    .line 2279
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    invoke-static {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$fgethistory(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditHistory;

    move-result-object v1

    iget-object v1, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditHistory;->stored:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;

    invoke-virtual {v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1b

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    invoke-static {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$fgetexpandedSpecs(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;)Ljava/util/List;

    move-result-object v1

    goto :goto_1f

    :cond_1b
    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->tileSpecs()Ljava/util/List;

    move-result-object v1

    .line 2280
    :goto_1f
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->capacity()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->collapsedOr(Ljava/util/List;I)Ljava/util/List;

    move-result-object v0

    .line 2281
    new-instance v1, Ljava/util/ArrayList;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->capacity()I

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    const/4 v3, 0x0

    invoke-interface {v0, v3, v2}, Ljava/util/List;->subList(II)Ljava/util/List;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    return-object v1
.end method

.method static synthetic lambda$new$1(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;I)V
    .registers 3

    .line 2248
    const/4 v0, 0x1

    invoke-static {p0, v0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$msaveShape(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;ZI)V

    return-void
.end method

.method static synthetic lambda$new$2(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;I)V
    .registers 3

    .line 2250
    const/4 v0, 0x0

    invoke-static {p0, v0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$msaveShape(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;ZI)V

    return-void
.end method

.method private onCollapsed(Ljava/util/List;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 2285
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    invoke-virtual {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->committed()Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;

    move-result-object v1

    invoke-virtual {v1, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->withCollapsed(Ljava/util/List;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->commit(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;)V

    .line 2286
    return-void
.end method

.method private onFollow(Z)V
    .registers 4

    .line 2290
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    invoke-virtual {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->committed()Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;

    move-result-object v1

    if-eqz p1, :cond_10

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    goto :goto_14

    :cond_10
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->collapsedTiles()Ljava/util/List;

    move-result-object p1

    :goto_14
    invoke-virtual {v1, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->withCollapsed(Ljava/util/List;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->commit(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;)V

    .line 2291
    return-void
.end method

.method private targetAt(FF)[I
    .registers 9

    .line 2400
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->tray:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tray;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tray;->isAttachedToWindow()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1b

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->tray:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tray;

    invoke-virtual {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->bounds(Landroid/view/View;)Landroid/graphics/RectF;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v0

    if-eqz v0, :cond_1b

    const/4 p1, 0x2

    filled-new-array {p1, v1}, [I

    move-result-object p1

    return-object p1

    .line 2402
    :cond_1b
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->scroll:Landroid/widget/ScrollView;

    invoke-virtual {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->bounds(Landroid/view/View;)Landroid/graphics/RectF;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v0

    const/4 v2, 0x0

    if-nez v0, :cond_29

    return-object v2

    .line 2403
    :cond_29
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->box:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$CollapsedBox;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$CollapsedBox;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_94

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->box:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$CollapsedBox;

    iget v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$CollapsedBox;->pitch:F

    const/4 v3, 0x0

    cmpg-float v0, v0, v3

    if-gtz v0, :cond_3b

    goto :goto_94

    .line 2404
    :cond_3b
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->box:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$CollapsedBox;

    invoke-virtual {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->bounds(Landroid/view/View;)Landroid/graphics/RectF;

    move-result-object v0

    .line 2405
    iget v2, v0, Landroid/graphics/RectF;->left:F

    sub-float/2addr p1, v2

    iget v0, v0, Landroid/graphics/RectF;->top:F

    sub-float/2addr p2, v0

    .line 2406
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->box:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$CollapsedBox;

    iget v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$CollapsedBox;->columns:I

    const/4 v2, 0x1

    invoke-static {v2, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 2407
    add-int/lit8 v3, v0, -0x1

    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->box:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$CollapsedBox;

    iget v4, v4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$CollapsedBox;->spacing:I

    int-to-float v4, v4

    const/high16 v5, 0x40000000    # 2.0f

    div-float/2addr v4, v5

    add-float/2addr p1, v4

    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->box:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$CollapsedBox;

    iget v4, v4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$CollapsedBox;->pitch:F

    div-float/2addr p1, v4

    float-to-double v4, p1

    invoke-static {v4, v5}, Ljava/lang/Math;->floor(D)D

    move-result-wide v4

    double-to-int p1, v4

    invoke-static {v3, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    invoke-static {v1, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 2408
    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->box:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$CollapsedBox;

    iget v4, v4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$CollapsedBox;->rowPitch:I

    invoke-static {v2, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    int-to-float v4, v4

    div-float/2addr p2, v4

    float-to-double v4, p2

    invoke-static {v4, v5}, Ljava/lang/Math;->floor(D)D

    move-result-wide v4

    double-to-int p2, v4

    invoke-static {v1, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    .line 2409
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->getLayoutDirection()I

    move-result v4

    if-ne v4, v2, :cond_89

    move v1, v2

    .line 2410
    :cond_89
    if-eqz v1, :cond_8d

    sub-int p1, v3, p1

    .line 2411
    :cond_8d
    mul-int/2addr p2, v0

    add-int/2addr p2, p1

    filled-new-array {v2, p2}, [I

    move-result-object p1

    return-object p1

    .line 2403
    :cond_94
    :goto_94
    return-object v2
.end method


# virtual methods
.method dragEnded()V
    .registers 2

    .line 2421
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->preview:Ljava/util/List;

    .line 2422
    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->target:[I

    .line 2423
    return-void
.end method

.method drop()V
    .registers 2

    .line 2416
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->preview:Ljava/util/List;

    if-eqz v0, :cond_9

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->preview:Ljava/util/List;

    invoke-direct {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->onCollapsed(Ljava/util/List;)V

    .line 2417
    :cond_9
    return-void
.end method

.method hover(FF)V
    .registers 7

    .line 2383
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    invoke-virtual {v0, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->dragOf(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Page;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Drag;

    move-result-object v0

    .line 2384
    if-nez v0, :cond_9

    return-void

    .line 2385
    :cond_9
    invoke-direct {p0, p1, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->targetAt(FF)[I

    move-result-object p1

    .line 2386
    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->target:[I

    invoke-static {p1, p2}, Ljava/util/Arrays;->equals([I[I)Z

    move-result p2

    if-eqz p2, :cond_16

    return-void

    .line 2387
    :cond_16
    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->target:[I

    .line 2388
    nop

    .line 2389
    const/4 p2, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz p1, :cond_31

    aget v3, p1, p2

    if-ne v3, v2, :cond_31

    .line 2390
    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->current:Ljava/util/List;

    iget-object v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Drag;->spec:Ljava/lang/String;

    aget p1, p1, v2

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->capacity()I

    move-result v2

    invoke-static {p2, v0, p1, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->collapsedPlace(Ljava/util/List;Ljava/lang/String;II)Ljava/util/List;

    move-result-object p1

    goto :goto_42

    .line 2391
    :cond_31
    if-eqz p1, :cond_41

    .line 2392
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->current:Ljava/util/List;

    iget-object v3, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Drag;->spec:Ljava/lang/String;

    iget v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Drag;->type:I

    if-nez v0, :cond_3c

    move p2, v2

    :cond_3c
    invoke-static {p1, v3, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->collapsedToTray(Ljava/util/List;Ljava/lang/String;Z)Ljava/util/List;

    move-result-object p1

    goto :goto_42

    .line 2391
    :cond_41
    move-object p1, v1

    .line 2394
    :goto_42
    if-eqz p1, :cond_4d

    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->current:Ljava/util/List;

    invoke-interface {p1, p2}, Ljava/util/List;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_4d

    move-object v1, p1

    :cond_4d
    iput-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->preview:Ljava/util/List;

    .line 2395
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->render()V

    .line 2396
    return-void
.end method

.method synthetic lambda$new$0$com-android-systemui-samsung-quicksetting-shoal-ShoalEditView$CollapsedPage(Landroid/view/View;)V
    .registers 2

    .line 2244
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->follow:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Chip;

    iget-boolean p1, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Chip;->chosen:Z

    xor-int/lit8 p1, p1, 0x1

    invoke-direct {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->onFollow(Z)V

    return-void
.end method

.method synthetic lambda$new$3$com-android-systemui-samsung-quicksetting-shoal-ShoalEditView$CollapsedPage()V
    .registers 2

    .line 2258
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->selected:Ljava/lang/String;

    .line 2259
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->render()V

    .line 2260
    return-void
.end method

.method synthetic lambda$render$0$com-android-systemui-samsung-quicksetting-shoal-ShoalEditView$CollapsedPage(Ljava/lang/String;Landroid/view/View;)V
    .registers 4

    .line 2350
    new-instance p2, Ljava/util/ArrayList;

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->current:Ljava/util/List;

    invoke-direct {p2, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 2351
    invoke-virtual {p2, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 2352
    invoke-direct {p0, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->onCollapsed(Ljava/util/List;)V

    .line 2353
    return-void
.end method

.method onTrayClick(Ljava/lang/String;)V
    .registers 5

    .line 2373
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->collapsedTiles()Ljava/util/List;

    move-result-object v0

    .line 2374
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->capacity()I

    move-result v2

    if-ge v1, v2, :cond_1f

    invoke-interface {v0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1f

    .line 2375
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 2376
    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 2377
    invoke-direct {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->onCollapsed(Ljava/util/List;)V

    .line 2379
    :cond_1f
    return-void
.end method

.method render()V
    .registers 14

    .line 2295
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->committed()Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;

    move-result-object v0

    .line 2296
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->collapsedTiles()Ljava/util/List;

    move-result-object v1

    iput-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->current:Ljava/util/List;

    .line 2297
    iget-object v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->collapsed:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    .line 2298
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->capacity()I

    move-result v1

    .line 2299
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->preview:Ljava/util/List;

    if-eqz v2, :cond_1d

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->preview:Ljava/util/List;

    goto :goto_1f

    :cond_1d
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->current:Ljava/util/List;

    .line 2300
    :goto_1f
    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->selected:Ljava/lang/String;

    const/4 v4, 0x0

    if-eqz v3, :cond_30

    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->current:Ljava/util/List;

    iget-object v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->selected:Ljava/lang/String;

    invoke-interface {v3, v5}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_30

    iput-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->selected:Ljava/lang/String;

    .line 2301
    :cond_30
    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    invoke-virtual {v3, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->dragOf(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Page;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Drag;

    move-result-object v3

    .line 2303
    iget-object v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->label:Landroid/widget/TextView;

    iget-object v6, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    invoke-static {v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$fgetstrings(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;

    move-result-object v6

    iget-object v6, v6, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;->collapsedTiles:Ljava/lang/String;

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2304
    iget-object v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->label:Landroid/widget/TextView;

    iget-object v6, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    iget-object v6, v6, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->pal:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;

    iget v6, v6, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;->muted:I

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2305
    iget-object v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->count:Landroid/widget/TextView;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    filled-new-array {v6, v7}, [Ljava/lang/Object;

    move-result-object v6

    const-string v7, "%1$d/%2$d"

    invoke-static {v7, v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$smfmt(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2306
    iget-object v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->count:Landroid/widget/TextView;

    iget-object v6, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    iget-object v6, v6, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->pal:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;

    iget v6, v6, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;->accent:I

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2307
    iget-object v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->follow:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Chip;

    iget-object v6, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    iget-object v6, v6, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->pal:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;

    invoke-virtual {v5, v0, v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Chip;->apply(ZLcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;)V

    .line 2308
    iget-object v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->perRow:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Stepper;

    iget-object v6, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    invoke-static {v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$fgetcolumns(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;)I

    move-result v6

    const/4 v7, 0x3

    const/16 v8, 0x8

    invoke-virtual {v5, v6, v7, v8}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Stepper;->bind(III)V

    .line 2309
    iget-object v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->rowsStepper:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Stepper;

    iget-object v6, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    invoke-static {v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$fgetrows(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;)I

    move-result v6

    const/4 v7, 0x5

    const/4 v8, 0x1

    invoke-virtual {v5, v6, v8, v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Stepper;->bind(III)V

    .line 2311
    iget-object v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->box:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$CollapsedBox;

    iget-object v6, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    invoke-static {v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$fgetcolumns(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;)I

    move-result v6

    iput v6, v5, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$CollapsedBox;->columns:I

    .line 2312
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 2313
    new-instance v6, Ljava/util/HashSet;

    invoke-direct {v6, v2}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    .line 2314
    iget-object v7, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->views:Ljava/util/HashMap;

    invoke-virtual {v7}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    move-result-object v7

    invoke-interface {v7, v6}, Ljava/util/Set;->retainAll(Ljava/util/Collection;)Z

    .line 2315
    const/4 v6, 0x0

    move v7, v6

    :goto_bf
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v9

    if-ge v7, v9, :cond_100

    .line 2316
    invoke-interface {v2, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    .line 2317
    iget-object v10, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->views:Ljava/util/HashMap;

    invoke-virtual {p0, v10, v9, v8}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->tileView(Ljava/util/HashMap;Ljava/lang/String;I)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;

    move-result-object v10

    .line 2318
    iget-object v11, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->selected:Ljava/lang/String;

    invoke-virtual {v9, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    iget-object v12, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    invoke-virtual {v12, p0, v9}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->isMoving(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Page;Ljava/lang/String;)Z

    move-result v9

    invoke-virtual {v10, v11, v9}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->setState(ZZ)V

    .line 2319
    iget-object v9, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    invoke-static {v9}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$fgetstrings(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;

    move-result-object v9

    iget-object v9, v9, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;->collapsedTile:Ljava/lang/String;

    iget-object v11, v10, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->tile:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$Tile;

    iget-object v11, v11, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$Tile;->label:Ljava/lang/CharSequence;

    add-int/lit8 v7, v7, 0x1

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    filled-new-array {v11, v12}, [Ljava/lang/Object;

    move-result-object v11

    invoke-static {v9, v11}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$smfmt(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v9

    iput-object v9, v10, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->description:Ljava/lang/String;

    .line 2320
    invoke-virtual {v5, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 2315
    goto :goto_bf

    .line 2322
    :cond_100
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    sub-int v2, v1, v2

    invoke-static {v6, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    .line 2323
    :goto_10a
    iget-object v7, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->slots:Ljava/util/ArrayList;

    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I

    move-result v7

    if-ge v7, v2, :cond_12d

    iget-object v7, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->slots:Ljava/util/ArrayList;

    new-instance v9, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$Slot;

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->getContext()Landroid/content/Context;

    move-result-object v10

    iget-object v11, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    iget-object v11, v11, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->pal:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;

    iget-object v12, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    invoke-static {v12}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$fgetstrings(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;

    move-result-object v12

    iget-object v12, v12, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;->collapsedSlot:Ljava/lang/String;

    invoke-direct {v9, v10, v11, v12}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$Slot;-><init>(Landroid/content/Context;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;Ljava/lang/String;)V

    invoke-virtual {v7, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_10a

    .line 2324
    :cond_12d
    move v7, v6

    :goto_12e
    if-ge v7, v2, :cond_13e

    iget-object v9, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->slots:Ljava/util/ArrayList;

    invoke-virtual {v9, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Landroid/view/View;

    invoke-virtual {v5, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v7, v7, 0x1

    goto :goto_12e

    .line 2325
    :cond_13e
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->box:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$CollapsedBox;

    invoke-virtual {v2, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$CollapsedBox;->setChildren(Ljava/util/List;)V

    .line 2327
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->selected:Ljava/lang/String;

    if-eqz v2, :cond_156

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    invoke-static {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$fgetbySpec(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;)Ljava/util/HashMap;

    move-result-object v2

    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->selected:Ljava/lang/String;

    invoke-virtual {v2, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    move-object v4, v2

    check-cast v4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$Tile;

    .line 2328
    :cond_156
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->hint:Landroid/widget/TextView;

    iget-object v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    iget-object v5, v5, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->pal:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;

    iget v5, v5, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;->muted:I

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2329
    if-eqz v4, :cond_17b

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->hint:Landroid/widget/TextView;

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    invoke-static {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$fgetstrings(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;

    move-result-object v2

    iget-object v2, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;->hintSelected:Ljava/lang/String;

    iget-object v5, v4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$Tile;->label:Ljava/lang/CharSequence;

    filled-new-array {v5}, [Ljava/lang/Object;

    move-result-object v5

    invoke-static {v2, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$smfmt(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_198

    .line 2330
    :cond_17b
    if-eqz v0, :cond_18b

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->hint:Landroid/widget/TextView;

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    invoke-static {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$fgetstrings(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;

    move-result-object v2

    iget-object v2, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;->hintFollowing:Ljava/lang/String;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_198

    .line 2331
    :cond_18b
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->hint:Landroid/widget/TextView;

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    invoke-static {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$fgetstrings(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;

    move-result-object v2

    iget-object v2, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;->hintIdle:Ljava/lang/String;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2335
    :goto_198
    new-instance v0, Ljava/util/HashSet;

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->current:Ljava/util/List;

    invoke-direct {v0, v2}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    .line 2336
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 2337
    iget-object v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    invoke-static {v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$fgettiles(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;)Ljava/util/List;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_1ae
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_1c6

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$Tile;

    .line 2338
    iget-object v9, v7, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$Tile;->spec:Ljava/lang/String;

    invoke-virtual {v0, v9}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_1c5

    invoke-virtual {v2, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 2339
    :cond_1c5
    goto :goto_1ae

    .line 2340
    :cond_1c6
    if-eqz v3, :cond_1ca

    move v0, v8

    goto :goto_1cb

    :cond_1ca
    move v0, v6

    .line 2341
    :goto_1cb
    iget-object v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->current:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    if-le v5, v8, :cond_1d5

    move v5, v8

    goto :goto_1d6

    :cond_1d5
    move v5, v6

    .line 2342
    :goto_1d6
    if-eqz v4, :cond_24b

    if-nez v0, :cond_24b

    .line 2343
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->current:Ljava/util/List;

    iget-object v1, v4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$Tile;->spec:Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v0

    invoke-static {v6, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 2344
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->options:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Options;

    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    invoke-static {v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$fgetstrings(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;

    move-result-object v3

    iget-object v3, v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;->placeCollapsed:Ljava/lang/String;

    iget-object v7, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    invoke-static {v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$fgetcolumns(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;)I

    move-result v7

    invoke-static {v8, v7}, Ljava/lang/Math;->max(II)I

    move-result v7

    div-int/2addr v0, v7

    add-int/2addr v0, v8

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v3, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$smfmt(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    invoke-virtual {v1, v4, v0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Options;->bind(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$Tile;Ljava/lang/String;I)V

    .line 2345
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pill;

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->getContext()Landroid/content/Context;

    move-result-object v1

    .line 2346
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->getContext()Landroid/content/Context;

    move-result-object v2

    const-string v3, "Remove"

    invoke-static {v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v7, "qs_customize_remove"

    invoke-static {v2, v7, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts;->str(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    iget-object v3, v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->pal:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;

    const/4 v7, 0x2

    invoke-direct {v0, v1, v2, v7, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pill;-><init>(Landroid/content/Context;Ljava/lang/String;ILcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;)V

    .line 2347
    invoke-virtual {v0, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pill;->setEnabled(Z)V

    .line 2348
    iget-object v1, v4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$Tile;->spec:Ljava/lang/String;

    .line 2349
    new-instance v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage$$ExternalSyntheticLambda4;

    invoke-direct {v2, p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage$$ExternalSyntheticLambda4;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pill;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2354
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->options:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Options;

    new-array v2, v8, [Landroid/view/View;

    aput-object v0, v2, v6

    invoke-virtual {v1, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Options;->setActions([Landroid/view/View;)V

    .line 2355
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->tray:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tray;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->options:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Options;

    invoke-virtual {v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tray;->show(Landroid/view/View;)V

    .line 2356
    goto :goto_2a2

    .line 2357
    :cond_24b
    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->current:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    if-lt v4, v1, :cond_255

    move v1, v8

    goto :goto_256

    :cond_255
    move v1, v6

    .line 2359
    :goto_256
    if-eqz v0, :cond_267

    iget v3, v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Drag;->type:I

    if-nez v3, :cond_267

    if-eqz v5, :cond_267

    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    invoke-static {v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$fgetstrings(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;

    move-result-object v3

    iget-object v3, v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;->trayRemove:Ljava/lang/String;

    goto :goto_27f

    .line 2360
    :cond_267
    if-eqz v0, :cond_26c

    const-string v3, ""

    goto :goto_27f

    .line 2361
    :cond_26c
    if-eqz v1, :cond_277

    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    invoke-static {v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$fgetstrings(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;

    move-result-object v3

    iget-object v3, v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;->collapsedFull:Ljava/lang/String;

    goto :goto_27f

    .line 2362
    :cond_277
    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    invoke-static {v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$fgetstrings(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;

    move-result-object v3

    iget-object v3, v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;->trayHint:Ljava/lang/String;

    .line 2363
    :goto_27f
    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->tray:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tray;

    iget-object v4, v4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tray;->body:Landroid/widget/ScrollView;

    invoke-virtual {v4, v6}, Landroid/widget/ScrollView;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    iget-object v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->available:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;

    if-eq v4, v5, :cond_290

    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->available:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;

    const/4 v5, -0x1

    iput v5, v4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;->category:I

    .line 2364
    :cond_290
    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->available:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;

    if-eqz v1, :cond_297

    if-nez v0, :cond_297

    goto :goto_298

    :cond_297
    move v8, v6

    :goto_298
    invoke-virtual {v4, v2, v0, v3, v8}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;->bind(Ljava/util/List;ZLjava/lang/String;Z)V

    .line 2365
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->tray:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tray;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->available:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;

    invoke-virtual {v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tray;->show(Landroid/view/View;)V

    .line 2367
    :goto_2a2
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->tray:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tray;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tray;->invalidate()V

    .line 2368
    return-void
.end method

.method restyle()V
    .registers 4

    .line 2265
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->views:Ljava/util/HashMap;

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

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    iget-object v2, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->pal:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;

    invoke-virtual {v1, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->restyle(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;)V

    goto :goto_a

    .line 2266
    :cond_1e
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->available:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;

    iget-object v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;->views:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_2a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3e

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    iget-object v2, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->pal:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;

    invoke-virtual {v1, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->restyle(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;)V

    goto :goto_2a

    .line 2267
    :cond_3e
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->slots:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_44
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_58

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$Slot;

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    iget-object v2, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->pal:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;

    invoke-virtual {v1, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$Slot;->restyle(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;)V

    goto :goto_44

    .line 2268
    :cond_58
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->perRow:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Stepper;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Stepper;->restyle()V

    .line 2269
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->rowsStepper:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Stepper;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Stepper;->restyle()V

    .line 2270
    return-void
.end method
