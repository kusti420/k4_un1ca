.class final Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;
.super Landroid/widget/LinearLayout;
.source "ShoalNotesPage.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "Composer"
.end annotation


# instance fields
.field private final actionsRow:Landroid/widget/LinearLayout;

.field private atLimit:Z

.field private final bar:Landroid/view/View;

.field private final cancel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$GlyphButton;

.field private final counter:Landroid/widget/TextView;

.field private final done:Landroid/widget/TextView;

.field expanded:Z

.field private final field:Landroid/widget/EditText;

.field private focused:Z

.field private final ground:Landroid/graphics/drawable/GradientDrawable;

.field private final idleList:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$GlyphButton;

.field private final listButton:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$GlyphButton;

.field private final overflow:Landroid/widget/TextView;

.field private final pinButton:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$GlyphButton;

.field private saveFailed:Z

.field private syncing:Z

.field final synthetic this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;

.field private final tintButton:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$GlyphButton;

.field private tintOpen:Z

.field private final tintRow:Landroid/widget/LinearLayout;


# direct methods
.method public static synthetic $r8$lambda$unTltwMLLG46XfIvMBE8GX7Ty58(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;)V
    .registers 1

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->toggleItem()V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetsyncing(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->syncing:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fputsaveFailed(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->saveFailed:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$mglyphs(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;Landroid/text/Editable;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->glyphs(Landroid/text/Editable;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetField(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;Ljava/lang/String;I)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->setField(Ljava/lang/String;I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msync(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;)V
    .registers 1

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->sync()V

    return-void
.end method

.method constructor <init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;Landroid/content/Context;)V
    .registers 23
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

    .line 1323
    move-object/from16 v0, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    iput-object v2, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;

    .line 1324
    invoke-direct {v0, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1321
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    iput-object v1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->ground:Landroid/graphics/drawable/GradientDrawable;

    .line 1325
    const/4 v7, 0x1

    invoke-virtual {v0, v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->setOrientation(I)V

    .line 1326
    iget-object v1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->ground:Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1327
    new-instance v8, Landroid/widget/LinearLayout;

    invoke-direct {v8, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1328
    const/16 v9, 0x10

    invoke-virtual {v8, v9}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1329
    new-instance v1, Landroid/view/View;

    invoke-direct {v1, v3}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    iput-object v1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->bar:Landroid/view/View;

    .line 1330
    iget-object v1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->bar:Landroid/view/View;

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x40000000    # 2.0f

    invoke-static {v2, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$mpx(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;F)I

    move-result v5

    const/high16 v6, 0x41900000    # 18.0f

    invoke-static {v2, v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$mpx(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;F)I

    move-result v6

    invoke-direct {v4, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v8, v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1331
    new-instance v1, Landroid/widget/EditText;

    invoke-direct {v1, v3}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    iput-object v1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->field:Landroid/widget/EditText;

    .line 1332
    iget-object v1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->field:Landroid/widget/EditText;

    const/4 v4, 0x0

    invoke-virtual {v1, v4}, Landroid/widget/EditText;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1333
    iget-object v1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->field:Landroid/widget/EditText;

    const/high16 v10, 0x41000000    # 8.0f

    invoke-static {v2, v10}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$mpx(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;F)I

    move-result v4

    invoke-static {v2, v10}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$mpx(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;F)I

    move-result v5

    const/4 v11, 0x0

    invoke-virtual {v1, v11, v4, v11, v5}, Landroid/widget/EditText;->setPadding(IIII)V

    .line 1334
    iget-object v1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->field:Landroid/widget/EditText;

    const/high16 v4, 0x41700000    # 15.0f

    const/4 v12, 0x2

    invoke-virtual {v1, v12, v4}, Landroid/widget/EditText;->setTextSize(IF)V

    .line 1335
    iget-object v1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->field:Landroid/widget/EditText;

    const/16 v13, 0x190

    invoke-static {v13}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->text(I)Landroid/graphics/Typeface;

    move-result-object v4

    invoke-virtual {v1, v4}, Landroid/widget/EditText;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1336
    iget-object v1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->field:Landroid/widget/EditText;

    const-string v4, "Pin something\u2026"

    invoke-static {v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 1337
    iget-object v1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->field:Landroid/widget/EditText;

    const/16 v4, 0x8

    invoke-virtual {v1, v4}, Landroid/widget/EditText;->setMaxLines(I)V

    .line 1338
    iget-object v1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->field:Landroid/widget/EditText;

    const v4, 0x24001

    invoke-virtual {v1, v4}, Landroid/widget/EditText;->setInputType(I)V

    .line 1340
    iget-object v1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->field:Landroid/widget/EditText;

    const/high16 v4, 0x10000000

    invoke-virtual {v1, v4}, Landroid/widget/EditText;->setImeOptions(I)V

    .line 1341
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v14, -0x2

    const/high16 v15, 0x3f800000    # 1.0f

    invoke-direct {v1, v11, v14, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 1342
    const/high16 v4, 0x41200000    # 10.0f

    invoke-static {v2, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$mpx(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;F)I

    move-result v4

    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout$LayoutParams;->setMarginStart(I)V

    .line 1343
    iget-object v4, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->field:Landroid/widget/EditText;

    invoke-virtual {v8, v4, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1344
    new-instance v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$GlyphButton;

    const-string v16, "Checklist item"

    invoke-static/range {v16 .. v16}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x0

    const/4 v4, 0x6

    invoke-direct/range {v1 .. v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$GlyphButton;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;Landroid/content/Context;ILjava/lang/String;Z)V

    iput-object v1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->idleList:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$GlyphButton;

    .line 1345
    iget-object v1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->idleList:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$GlyphButton;

    new-instance v4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer$$ExternalSyntheticLambda4;

    invoke-direct {v4, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer$$ExternalSyntheticLambda4;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;)V

    invoke-virtual {v1, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$GlyphButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1349
    iget-object v1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->idleList:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$GlyphButton;

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x42180000    # 38.0f

    invoke-static {v2, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$mpx(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;F)I

    move-result v6

    move/from16 v17, v12

    invoke-static {v2, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$mpx(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;F)I

    move-result v12

    invoke-direct {v4, v6, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v8, v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1350
    invoke-virtual {v0, v8}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->addView(Landroid/view/View;)V

    .line 1353
    const-string v8, ""

    const/high16 v12, 0x41300000    # 11.0f

    invoke-static {v2, v3, v8, v12, v13}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$mtext(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;Landroid/content/Context;Ljava/lang/CharSequence;FI)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->overflow:Landroid/widget/TextView;

    .line 1354
    iget-object v1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->overflow:Landroid/widget/TextView;

    invoke-virtual {v1, v7}, Landroid/widget/TextView;->setAccessibilityLiveRegion(I)V

    .line 1355
    iget-object v1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->overflow:Landroid/widget/TextView;

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x1

    invoke-direct {v4, v6, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1357
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->actionsRow:Landroid/widget/LinearLayout;

    .line 1358
    iget-object v1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->actionsRow:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v9}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1359
    new-instance v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$GlyphButton;

    const-string v4, "Stop editing"

    invoke-static {v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    move/from16 v18, v6

    const/4 v6, 0x1

    move/from16 v19, v5

    move-object v5, v4

    const/16 v4, 0xa

    move/from16 v9, v19

    invoke-direct/range {v1 .. v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$GlyphButton;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;Landroid/content/Context;ILjava/lang/String;Z)V

    iput-object v1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->cancel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$GlyphButton;

    .line 1360
    iget-object v1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->cancel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$GlyphButton;

    new-instance v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer$$ExternalSyntheticLambda5;

    invoke-direct {v3, v0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer$$ExternalSyntheticLambda5;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;)V

    invoke-virtual {v1, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$GlyphButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1366
    new-instance v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$GlyphButton;

    invoke-static/range {v16 .. v16}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const/4 v4, 0x6

    move-object/from16 v3, p2

    invoke-direct/range {v1 .. v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$GlyphButton;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;Landroid/content/Context;ILjava/lang/String;Z)V

    iput-object v1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->listButton:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$GlyphButton;

    .line 1367
    iget-object v1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->listButton:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$GlyphButton;

    new-instance v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer$$ExternalSyntheticLambda6;

    invoke-direct {v2, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer$$ExternalSyntheticLambda6;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;)V

    invoke-virtual {v1, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$GlyphButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1368
    new-instance v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$GlyphButton;

    const-string v16, "Colour"

    invoke-static/range {v16 .. v16}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const/4 v4, 0x7

    move-object/from16 v2, p1

    invoke-direct/range {v1 .. v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$GlyphButton;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;Landroid/content/Context;ILjava/lang/String;Z)V

    iput-object v1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->tintButton:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$GlyphButton;

    .line 1369
    iget-object v1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->tintButton:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$GlyphButton;

    new-instance v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer$$ExternalSyntheticLambda7;

    invoke-direct {v2, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer$$ExternalSyntheticLambda7;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;)V

    invoke-virtual {v1, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$GlyphButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1373
    new-instance v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$GlyphButton;

    const-string v2, "Keep at the top"

    invoke-static {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const/4 v4, 0x0

    move-object/from16 v2, p1

    invoke-direct/range {v1 .. v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$GlyphButton;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;Landroid/content/Context;ILjava/lang/String;Z)V

    iput-object v1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->pinButton:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$GlyphButton;

    .line 1374
    iget-object v1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->pinButton:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$GlyphButton;

    new-instance v4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer$$ExternalSyntheticLambda8;

    invoke-direct {v4, v0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer$$ExternalSyntheticLambda8;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;)V

    invoke-virtual {v1, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$GlyphButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1379
    const/4 v1, 0x4

    new-array v4, v1, [Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$GlyphButton;

    iget-object v5, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->cancel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$GlyphButton;

    aput-object v5, v4, v11

    iget-object v5, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->listButton:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$GlyphButton;

    aput-object v5, v4, v7

    iget-object v5, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->tintButton:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$GlyphButton;

    aput-object v5, v4, v17

    const/4 v5, 0x3

    iget-object v6, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->pinButton:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$GlyphButton;

    aput-object v6, v4, v5

    move v5, v11

    :goto_183
    if-ge v5, v1, :cond_1a9

    aget-object v6, v4, v5

    .line 1380
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-static {v2, v9}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$mpx(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;F)I

    move-result v10

    invoke-static {v2, v9}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$mpx(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;F)I

    move-result v14

    invoke-direct {v1, v10, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1381
    const/high16 v10, 0x40c00000    # 6.0f

    invoke-static {v2, v10}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$mpx(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;F)I

    move-result v10

    invoke-virtual {v1, v10}, Landroid/widget/LinearLayout$LayoutParams;->setMarginEnd(I)V

    .line 1382
    iget-object v10, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->actionsRow:Landroid/widget/LinearLayout;

    invoke-virtual {v10, v6, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1379
    add-int/lit8 v5, v5, 0x1

    const/4 v1, 0x4

    const/high16 v10, 0x41000000    # 8.0f

    const/4 v14, -0x2

    goto :goto_183

    .line 1384
    :cond_1a9
    iget-object v1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->actionsRow:Landroid/widget/LinearLayout;

    new-instance v4, Landroid/view/View;

    invoke-direct {v4, v3}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v11, v7, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1385
    invoke-static {v2, v3, v8, v12, v13}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$mtext(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;Landroid/content/Context;Ljava/lang/CharSequence;FI)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->counter:Landroid/widget/TextView;

    .line 1386
    iget-object v1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->counter:Landroid/widget/TextView;

    invoke-static {v13}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->mono(I)Landroid/graphics/Typeface;

    move-result-object v4

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1387
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x2

    invoke-direct {v1, v4, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1388
    const/high16 v4, 0x41000000    # 8.0f

    invoke-static {v2, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$mpx(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;F)I

    move-result v5

    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout$LayoutParams;->setMarginEnd(I)V

    .line 1389
    iget-object v4, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->actionsRow:Landroid/widget/LinearLayout;

    iget-object v5, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->counter:Landroid/widget/TextView;

    invoke-virtual {v4, v5, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1390
    const-string v1, "\u2713  Done"

    invoke-static {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/high16 v4, 0x41600000    # 14.0f

    const/16 v5, 0x258

    invoke-static {v2, v3, v1, v4, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$mtext(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;Landroid/content/Context;Ljava/lang/CharSequence;FI)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->done:Landroid/widget/TextView;

    .line 1391
    iget-object v1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->done:Landroid/widget/TextView;

    const/16 v4, 0x11

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setGravity(I)V

    .line 1392
    iget-object v1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->done:Landroid/widget/TextView;

    const/high16 v4, 0x41400000    # 12.0f

    invoke-static {v2, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$mpx(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;F)I

    move-result v4

    const/high16 v5, 0x41800000    # 16.0f

    invoke-static {v2, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$mpx(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;F)I

    move-result v5

    invoke-virtual {v1, v4, v11, v5, v11}, Landroid/widget/TextView;->setPaddingRelative(IIII)V

    .line 1393
    iget-object v1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->done:Landroid/widget/TextView;

    new-instance v4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer$$ExternalSyntheticLambda9;

    invoke-direct {v4, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer$$ExternalSyntheticLambda9;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;)V

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1394
    iget-object v1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->actionsRow:Landroid/widget/LinearLayout;

    iget-object v4, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->done:Landroid/widget/TextView;

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-static {v2, v9}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$mpx(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;F)I

    move-result v6

    const/4 v7, -0x2

    invoke-direct {v5, v7, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1395
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x1

    invoke-direct {v1, v4, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1396
    const/high16 v5, 0x41000000    # 8.0f

    invoke-static {v2, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$mpx(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;F)I

    move-result v5

    iput v5, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1397
    iget-object v5, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->actionsRow:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v5, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1399
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->tintRow:Landroid/widget/LinearLayout;

    .line 1400
    iget-object v1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->tintRow:Landroid/widget/LinearLayout;

    const/16 v3, 0x10

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1401
    iget-object v1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->tintRow:Landroid/widget/LinearLayout;

    invoke-static/range {v16 .. v16}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 1402
    iget-object v1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->tintRow:Landroid/widget/LinearLayout;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-static {v2, v9}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$mpx(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;F)I

    move-result v2

    invoke-direct {v3, v4, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1404
    iget-object v1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->field:Landroid/widget/EditText;

    new-instance v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer$$ExternalSyntheticLambda10;

    invoke-direct {v2, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer$$ExternalSyntheticLambda10;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;)V

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    .line 1410
    iget-object v1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->field:Landroid/widget/EditText;

    new-instance v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer$1;

    invoke-direct {v2, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer$1;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;)V

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 1442
    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->load()V

    .line 1443
    return-void
.end method

.method private buildTints()V
    .registers 8

    .line 1625
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->tintRow:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 1626
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 1627
    const/4 v1, 0x0

    :goto_a
    const/4 v2, 0x5

    if-gt v1, v2, :cond_5b

    .line 1628
    nop

    .line 1629
    new-instance v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer$2;

    invoke-direct {v2, p0, v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer$2;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;Landroid/content/Context;I)V

    .line 1651
    if-nez v1, :cond_1c

    const-string v3, "No colour"

    invoke-static {v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    goto :goto_2a

    :cond_1c
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    const-string v4, "Colour %1$s"

    invoke-static {v4, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    :goto_2a
    invoke-virtual {v2, v3}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 1652
    new-instance v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer$$ExternalSyntheticLambda14;

    invoke-direct {v3, p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer$$ExternalSyntheticLambda14;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;I)V

    invoke-virtual {v2, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1657
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;

    const/high16 v5, 0x41c00000    # 24.0f

    invoke-static {v4, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$mpx(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;F)I

    move-result v4

    iget-object v6, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;

    invoke-static {v6, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$mpx(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;F)I

    move-result v5

    invoke-direct {v3, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1658
    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;

    const/high16 v5, 0x41400000    # 12.0f

    invoke-static {v4, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$mpx(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;F)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout$LayoutParams;->setMarginEnd(I)V

    .line 1659
    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->tintRow:Landroid/widget/LinearLayout;

    invoke-virtual {v4, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1627
    add-int/lit8 v1, v1, 0x1

    goto :goto_a

    .line 1661
    :cond_5b
    return-void
.end method

.method private commit(Landroid/view/View;)V
    .registers 20

    .line 1498
    move-object/from16 v1, p0

    iget-object v0, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$fgetdrafts(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;

    move-result-object v0

    iget-object v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;->active:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;

    iget-object v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;->text:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v2, 0xfa0

    if-le v0, v2, :cond_15

    return-void

    .line 1499
    :cond_15
    invoke-virtual {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->dropFocus()V

    .line 1500
    iget-object v0, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$fgetdrafts(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;

    move-result-object v0

    iget-object v2, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;->active:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;

    .line 1501
    iget-object v0, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;->text:Ljava/lang/String;

    .line 1502
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    .line 1504
    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    const-wide/16 v14, 0x0

    if-eqz v3, :cond_35

    iget-wide v3, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;->editingId:J

    cmp-long v3, v3, v14

    if-gez v3, :cond_35

    return-void

    .line 1505
    :cond_35
    iget-object v3, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;

    invoke-static {v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$fgetdrafts(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;

    move-result-object v16

    .line 1506
    iget-object v3, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;->submitting:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;

    if-eqz v3, :cond_5a

    iget-object v3, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;->submitting:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;

    iget-object v3, v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->text:Ljava/lang/String;

    invoke-virtual {v6, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_5a

    iget-boolean v3, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;->pinned:Z

    iget-object v4, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;->submitting:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;

    iget-boolean v4, v4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->pinned:Z

    if-ne v3, v4, :cond_5a

    iget v3, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;->tint:I

    iget-object v4, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;->submitting:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;

    iget v4, v4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->tint:I

    if-ne v3, v4, :cond_5a

    .line 1507
    return-void

    .line 1508
    :cond_5a
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v12

    .line 1509
    new-instance v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;

    iget-wide v4, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;->editingId:J

    cmp-long v4, v4, v14

    if-ltz v4, :cond_69

    iget-wide v4, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;->editingId:J

    goto :goto_6a

    :cond_69
    move-wide v4, v12

    :goto_6a
    iget-boolean v7, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;->pinned:Z

    iget v8, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;->tint:I

    iget-boolean v9, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;->editingOnLock:Z

    .line 1510
    iget-wide v10, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;->editingId:J

    cmp-long v10, v10, v14

    if-ltz v10, :cond_79

    iget-wide v10, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;->editingCreatedAt:J

    goto :goto_7a

    :cond_79
    move-wide v10, v12

    :goto_7a
    invoke-direct/range {v3 .. v13}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;-><init>(JLjava/lang/String;ZIZJJ)V

    .line 1511
    iget-wide v4, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;->editingId:J

    cmp-long v4, v4, v14

    const/4 v5, 0x1

    const/4 v6, 0x0

    if-gez v4, :cond_87

    move v4, v5

    goto :goto_88

    :cond_87
    move v4, v6

    .line 1512
    :goto_88
    move v7, v6

    iget-object v6, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;->original:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;

    .line 1513
    iput-object v3, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;->submitting:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;

    .line 1514
    iget-object v8, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;

    invoke-static {v8}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$fgetlocked(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;)Z

    move-result v8

    .line 1517
    new-array v5, v5, [Z

    aput-boolean v7, v5, v7

    .line 1518
    iget-object v7, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;

    invoke-static {v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$fgetstore(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore;

    move-result-object v9

    iget-object v7, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;

    invoke-static {v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$fgetowner(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;

    move-result-object v10

    move-object v7, v5

    move-object v5, v2

    new-instance v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer$$ExternalSyntheticLambda19;

    move/from16 v17, v4

    move-object v4, v3

    move/from16 v3, v17

    invoke-direct/range {v2 .. v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer$$ExternalSyntheticLambda19;-><init>(ZLcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;[Z)V

    move-object v12, v2

    move v11, v3

    move-object v3, v4

    move-object v4, v0

    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer$$ExternalSyntheticLambda20;

    move v2, v8

    move-object v8, v7

    move v7, v2

    move-object/from16 v6, p1

    move-object v2, v5

    move-object/from16 v5, v16

    invoke-direct/range {v0 .. v8}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer$$ExternalSyntheticLambda20;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;Ljava/lang/String;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;Landroid/view/View;Z[Z)V

    move-object v5, v2

    new-instance v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer$$ExternalSyntheticLambda21;

    invoke-direct {v1, v11, v5, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer$$ExternalSyntheticLambda21;-><init>(ZLcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;)V

    invoke-virtual {v9, v10, v12, v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore;->submit(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Transform;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Done;Ljava/lang/Runnable;)V

    .line 1557
    return-void
.end method

.method private glyphs(Landroid/text/Editable;)V
    .registers 12

    .line 1561
    invoke-interface {p1}, Landroid/text/Editable;->length()I

    move-result v0

    const-class v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$BoxSpan;

    const/4 v2, 0x0

    invoke-interface {p1, v2, v0, v1}, Landroid/text/Editable;->getSpans(IILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$BoxSpan;

    array-length v1, v0

    move v3, v2

    :goto_f
    if-ge v3, v1, :cond_19

    aget-object v4, v0, v3

    invoke-interface {p1, v4}, Landroid/text/Editable;->removeSpan(Ljava/lang/Object;)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_f

    .line 1562
    :cond_19
    invoke-interface {p1}, Landroid/text/Editable;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1563
    move v1, v2

    .line 1564
    :goto_1e
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v3

    if-gt v1, v3, :cond_67

    .line 1565
    const/16 v3, 0xa

    invoke-virtual {v0, v3, v1}, Ljava/lang/String;->indexOf(II)I

    move-result v3

    .line 1566
    if-gez v3, :cond_30

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v3

    .line 1567
    :cond_30
    invoke-virtual {v0, v1, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    .line 1568
    const/4 v8, 0x0

    const/4 v9, 0x4

    const/4 v5, 0x1

    const/4 v6, 0x0

    const-string v7, "[x] "

    invoke-virtual/range {v4 .. v9}, Ljava/lang/String;->regionMatches(ZILjava/lang/String;II)Z

    move-result v5

    const/16 v6, 0x21

    if-eqz v5, :cond_50

    .line 1569
    new-instance v4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$BoxSpan;

    iget-object v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;

    const/4 v7, 0x1

    invoke-direct {v4, v5, v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$BoxSpan;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;Z)V

    add-int/lit8 v5, v1, 0x4

    invoke-interface {p1, v4, v1, v5, v6}, Landroid/text/Editable;->setSpan(Ljava/lang/Object;III)V

    goto :goto_64

    .line 1570
    :cond_50
    const-string v5, "[ ] "

    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_64

    .line 1571
    new-instance v4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$BoxSpan;

    iget-object v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;

    invoke-direct {v4, v5, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$BoxSpan;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;Z)V

    add-int/lit8 v5, v1, 0x4

    invoke-interface {p1, v4, v1, v5, v6}, Landroid/text/Editable;->setSpan(Ljava/lang/Object;III)V

    .line 1573
    :cond_64
    :goto_64
    add-int/lit8 v1, v3, 0x1

    .line 1574
    goto :goto_1e

    .line 1575
    :cond_67
    return-void
.end method

.method static synthetic lambda$commit$0(ZLcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;[ZLjava/util/List;)Ljava/util/List;
    .registers 7

    .line 1519
    if-eqz p0, :cond_7

    invoke-static {p5, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes;->insert(Ljava/util/List;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;)Ljava/util/List;

    move-result-object p1

    goto :goto_12

    .line 1520
    :cond_7
    iget-object v0, p2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;->lastSaved:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;

    if-nez v0, :cond_c

    goto :goto_e

    :cond_c
    iget-object p3, p2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;->lastSaved:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;

    :goto_e
    invoke-static {p5, p3, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes;->saveEdit(Ljava/util/List;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;)Ljava/util/List;

    move-result-object p1

    .line 1521
    :goto_12
    const/4 p2, 0x0

    if-eqz p0, :cond_19

    if-nez p1, :cond_19

    const/4 p0, 0x1

    goto :goto_1a

    :cond_19
    move p0, p2

    :goto_1a
    aput-boolean p0, p4, p2

    .line 1522
    return-object p1
.end method

.method static synthetic lambda$commit$4(ZLcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;)V
    .registers 3

    .line 1556
    if-nez p0, :cond_4

    iput-object p2, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;->lastSaved:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;

    :cond_4
    return-void
.end method

.method private setField(Ljava/lang/String;I)V
    .registers 5

    .line 1455
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->syncing:Z

    .line 1456
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->field:Landroid/widget/EditText;

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 1457
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->field:Landroid/widget/EditText;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    invoke-static {p2, v1}, Ljava/lang/Math;->min(II)I

    move-result p2

    const/4 v1, 0x0

    invoke-static {v1, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    invoke-virtual {v0, p2}, Landroid/widget/EditText;->setSelection(I)V

    .line 1458
    iput-boolean v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->syncing:Z

    .line 1459
    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;

    invoke-static {p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$fgetdrafts(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;

    move-result-object p2

    iget-object p2, p2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;->active:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;

    iput-object p1, p2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;->text:Ljava/lang/String;

    .line 1460
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->field:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->glyphs(Landroid/text/Editable;)V

    .line 1461
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->sync()V

    .line 1462
    return-void
.end method

.method private sync()V
    .registers 14

    .line 1578
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->focused:Z

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->field:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->length()I

    move-result v1

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;

    invoke-static {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$fgetdrafts(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;

    move-result-object v2

    iget-object v2, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;->active:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;

    iget-wide v2, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;->editingId:J

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    const/4 v3, 0x1

    const/4 v6, 0x0

    if-ltz v2, :cond_1c

    move v2, v3

    goto :goto_1d

    :cond_1c
    move v2, v6

    :goto_1d
    invoke-static {v0, v1, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes;->composerExpanded(ZIZ)Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->expanded:Z

    .line 1579
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->ground:Landroid/graphics/drawable/GradientDrawable;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;

    iget-boolean v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->expanded:Z

    if-eqz v2, :cond_2e

    const/high16 v2, 0x41a00000    # 20.0f

    goto :goto_30

    :cond_2e
    const/high16 v2, 0x41b80000    # 23.0f

    :goto_30
    invoke-static {v1, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$mpx(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 1581
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->ground:Landroid/graphics/drawable/GradientDrawable;

    iget-boolean v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->expanded:Z

    if-eqz v1, :cond_47

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;

    invoke-static {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$fgett(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;

    move-result-object v1

    iget v1, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->notesCard:I

    goto :goto_48

    :cond_47
    move v1, v6

    :goto_48
    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 1582
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->ground:Landroid/graphics/drawable/GradientDrawable;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-static {v1, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$mpx(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;F)I

    move-result v1

    invoke-static {v3, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    iget-boolean v7, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->focused:Z

    if-eqz v7, :cond_66

    iget-object v7, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;

    invoke-static {v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$fgett(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;

    move-result-object v7

    iget v7, v7, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->shoalAccentGraphic:I

    goto :goto_6c

    :cond_66
    iget-object v7, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;

    invoke-static {v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$mcLine(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;)I

    move-result v7

    :goto_6c
    invoke-virtual {v0, v1, v7}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 1583
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->field:Landroid/widget/EditText;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;

    invoke-static {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$mcText(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setTextColor(I)V

    .line 1584
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->field:Landroid/widget/EditText;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;

    invoke-static {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$mcMuted(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setHintTextColor(I)V

    .line 1585
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;

    iget-boolean v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->expanded:Z

    if-eqz v1, :cond_8e

    const/high16 v1, 0x41800000    # 16.0f

    goto :goto_90

    :cond_8e
    const/high16 v1, 0x41900000    # 18.0f

    :goto_90
    invoke-static {v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$mpx(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;F)I

    move-result v0

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;

    iget-boolean v7, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->expanded:Z

    const/high16 v8, 0x41400000    # 12.0f

    const/4 v9, 0x0

    if-eqz v7, :cond_9f

    move v7, v8

    goto :goto_a0

    :cond_9f
    move v7, v9

    :goto_a0
    invoke-static {v1, v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$mpx(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;F)I

    move-result v1

    iget-object v7, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;

    iget-boolean v10, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->expanded:Z

    if-eqz v10, :cond_ab

    goto :goto_ad

    :cond_ab
    const/high16 v8, 0x40c00000    # 6.0f

    :goto_ad
    invoke-static {v7, v8}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$mpx(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;F)I

    move-result v7

    iget-object v8, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;

    iget-boolean v10, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->expanded:Z

    if-eqz v10, :cond_b9

    const/high16 v9, 0x41200000    # 10.0f

    :cond_b9
    invoke-static {v8, v9}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$mpx(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;F)I

    move-result v8

    invoke-virtual {p0, v0, v1, v7, v8}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->setPadding(IIII)V

    .line 1586
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->expanded:Z

    if-eqz v0, :cond_c6

    move v0, v6

    goto :goto_ce

    :cond_c6
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;

    const/high16 v1, 0x42380000    # 46.0f

    invoke-static {v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$mpx(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;F)I

    move-result v0

    :goto_ce
    invoke-virtual {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->setMinimumHeight(I)V

    .line 1587
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->bar:Landroid/view/View;

    iget-boolean v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->expanded:Z

    const/16 v7, 0x8

    if-eqz v1, :cond_db

    move v1, v7

    goto :goto_dc

    :cond_db
    move v1, v6

    :goto_dc
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 1588
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->idleList:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$GlyphButton;

    iget-boolean v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->expanded:Z

    if-eqz v1, :cond_e7

    move v1, v7

    goto :goto_e8

    :cond_e7
    move v1, v6

    :goto_e8
    invoke-virtual {v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$GlyphButton;->setVisibility(I)V

    .line 1589
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->tintOpen:Z

    if-eqz v0, :cond_f9

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$fgetcolours(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;)Z

    move-result v0

    if-eqz v0, :cond_f9

    move v0, v3

    goto :goto_fa

    :cond_f9
    move v0, v6

    .line 1590
    :goto_fa
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->actionsRow:Landroid/widget/LinearLayout;

    iget-boolean v8, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->expanded:Z

    if-eqz v8, :cond_104

    if-nez v0, :cond_104

    move v8, v6

    goto :goto_105

    :cond_104
    move v8, v7

    :goto_105
    invoke-virtual {v1, v8}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 1591
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->tintRow:Landroid/widget/LinearLayout;

    iget-boolean v8, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->expanded:Z

    if-eqz v8, :cond_112

    if-eqz v0, :cond_112

    move v8, v6

    goto :goto_113

    :cond_112
    move v8, v7

    :goto_113
    invoke-virtual {v1, v8}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 1592
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->cancel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$GlyphButton;

    iget-object v8, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;

    invoke-static {v8}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$fgetdrafts(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;

    move-result-object v8

    iget-object v8, v8, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;->active:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;

    iget-wide v8, v8, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;->editingId:J

    cmp-long v8, v8, v4

    if-ltz v8, :cond_128

    move v8, v6

    goto :goto_129

    :cond_128
    move v8, v7

    :goto_129
    invoke-virtual {v1, v8}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$GlyphButton;->setVisibility(I)V

    .line 1593
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->tintButton:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$GlyphButton;

    iget-object v8, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;

    invoke-static {v8}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$fgetcolours(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;)Z

    move-result v8

    if-eqz v8, :cond_138

    move v8, v6

    goto :goto_139

    :cond_138
    move v8, v7

    :goto_139
    invoke-virtual {v1, v8}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$GlyphButton;->setVisibility(I)V

    .line 1594
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->tintButton:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$GlyphButton;

    iget-object v8, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;

    invoke-static {v8}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$fgetdrafts(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;

    move-result-object v8

    iget-object v8, v8, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;->active:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;

    iget v8, v8, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;->tint:I

    if-lez v8, :cond_15b

    iget-object v8, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;

    iget-object v9, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;

    invoke-static {v9}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$fgetdrafts(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;

    move-result-object v9

    iget-object v9, v9, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;->active:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;

    iget v9, v9, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;->tint:I

    invoke-static {v8, v9}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$mmark(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;I)I

    move-result v8

    goto :goto_15c

    :cond_15b
    move v8, v6

    :goto_15c
    iput v8, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$GlyphButton;->tint:I

    .line 1595
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->pinButton:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$GlyphButton;

    iget-object v8, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;

    invoke-static {v8}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$fgetdrafts(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;

    move-result-object v8

    iget-object v8, v8, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;->active:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;

    iget-boolean v8, v8, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;->pinned:Z

    iput-boolean v8, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$GlyphButton;->filled:Z

    .line 1596
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->field:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->length()I

    move-result v1

    .line 1597
    const/16 v8, 0xfa0

    if-le v1, v8, :cond_178

    move v8, v3

    goto :goto_179

    :cond_178
    move v8, v6

    .line 1599
    :goto_179
    iget-boolean v9, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->saveFailed:Z

    if-eqz v9, :cond_185

    iget-boolean v9, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->expanded:Z

    if-eqz v9, :cond_185

    if-nez v0, :cond_185

    move v9, v3

    goto :goto_186

    :cond_185
    move v9, v6

    .line 1600
    :goto_186
    iget-object v10, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->overflow:Landroid/widget/TextView;

    if-nez v8, :cond_18f

    if-eqz v9, :cond_18d

    goto :goto_18f

    :cond_18d
    move v11, v7

    goto :goto_190

    :cond_18f
    :goto_18f
    move v11, v6

    :goto_190
    invoke-virtual {v10, v11}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1601
    if-eqz v8, :cond_1b9

    .line 1602
    iget-object v10, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->overflow:Landroid/widget/TextView;

    iget-object v11, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;

    invoke-static {v11}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$mcText(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;)I

    move-result v11

    invoke-virtual {v10, v11}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1603
    iget-object v10, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->overflow:Landroid/widget/TextView;

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v12, " / 4000"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_1e8

    .line 1604
    :cond_1b9
    if-eqz v9, :cond_1e8

    .line 1605
    iget-object v10, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->overflow:Landroid/widget/TextView;

    iget-object v11, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;

    invoke-static {v11}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$fgett(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;

    move-result-object v11

    iget v11, v11, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->shoalAccentGraphic:I

    invoke-virtual {v10, v11}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1606
    iget-object v10, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->overflow:Landroid/widget/TextView;

    iget-boolean v11, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->atLimit:Z

    if-eqz v11, :cond_1df

    .line 1607
    const/16 v11, 0xc8

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    filled-new-array {v11}, [Ljava/lang/Object;

    move-result-object v11

    const-string v12, "Limit of %1$s notes reached."

    invoke-static {v12, v11}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v11

    goto :goto_1e5

    .line 1608
    :cond_1df
    const-string v11, "Could not save. Try again."

    invoke-static {v11}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    .line 1606
    :goto_1e5
    invoke-virtual {v10, v11}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1610
    :cond_1e8
    :goto_1e8
    iget-object v10, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->counter:Landroid/widget/TextView;

    if-nez v8, :cond_1f0

    if-eqz v9, :cond_1ef

    goto :goto_1f0

    :cond_1ef
    move v7, v6

    :cond_1f0
    :goto_1f0
    invoke-virtual {v10, v7}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1611
    iget-object v7, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->counter:Landroid/widget/TextView;

    if-lez v1, :cond_1fc

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v9

    goto :goto_1fe

    :cond_1fc
    const-string v9, ""

    :goto_1fe
    invoke-virtual {v7, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1612
    iget-object v7, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->counter:Landroid/widget/TextView;

    const/16 v9, 0xe10

    if-lt v1, v9, :cond_210

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;

    invoke-static {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$fgett(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;

    move-result-object v1

    iget v1, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->shoalAccentGraphic:I

    goto :goto_216

    :cond_210
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;

    invoke-static {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$mcMuted(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;)I

    move-result v1

    :goto_216
    invoke-virtual {v7, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1613
    if-nez v8, :cond_23f

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->field:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-interface {v1}, Landroid/text/Editable;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-gtz v1, :cond_23d

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;

    invoke-static {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$fgetdrafts(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;

    move-result-object v1

    iget-object v1, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;->active:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;

    iget-wide v7, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;->editingId:J

    cmp-long v1, v7, v4

    if-ltz v1, :cond_23f

    :cond_23d
    move v1, v3

    goto :goto_240

    :cond_23f
    move v1, v6

    .line 1614
    :goto_240
    new-instance v4, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v4}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 1615
    iget-object v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;

    const/high16 v7, 0x41980000    # 19.0f

    invoke-static {v5, v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$mpx(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;F)I

    move-result v5

    int-to-float v5, v5

    invoke-virtual {v4, v5}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 1616
    iget-object v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;

    invoke-static {v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$fgett(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;

    move-result-object v5

    iget v5, v5, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->accent:I

    const v7, 0x3ec28f5c    # 0.38f

    if-eqz v1, :cond_260

    move v8, v2

    goto :goto_261

    :cond_260
    move v8, v7

    :goto_261
    invoke-static {v5, v8}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColor;->withAlpha(IF)I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 1617
    iget-object v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->done:Landroid/widget/TextView;

    invoke-virtual {v5, v4}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1618
    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->done:Landroid/widget/TextView;

    iget-object v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;

    invoke-static {v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$fgett(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;

    move-result-object v5

    iget v5, v5, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->onAccentToken:I

    if-eqz v1, :cond_27a

    goto :goto_27b

    :cond_27a
    move v2, v7

    :goto_27b
    invoke-static {v5, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColor;->withAlpha(IF)I

    move-result v2

    invoke-virtual {v4, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1619
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->done:Landroid/widget/TextView;

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 1620
    if-eqz v0, :cond_28c

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->buildTints()V

    .line 1621
    :cond_28c
    const/4 v0, 0x5

    new-array v1, v0, [Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$GlyphButton;

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->cancel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$GlyphButton;

    aput-object v2, v1, v6

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->listButton:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$GlyphButton;

    aput-object v2, v1, v3

    const/4 v2, 0x2

    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->tintButton:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$GlyphButton;

    aput-object v3, v1, v2

    const/4 v2, 0x3

    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->pinButton:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$GlyphButton;

    aput-object v3, v1, v2

    const/4 v2, 0x4

    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->idleList:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$GlyphButton;

    aput-object v3, v1, v2

    :goto_2a6
    if-ge v6, v0, :cond_2b0

    aget-object v2, v1, v6

    invoke-virtual {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$GlyphButton;->invalidate()V

    add-int/lit8 v6, v6, 0x1

    goto :goto_2a6

    .line 1622
    :cond_2b0
    return-void
.end method

.method private toggleItem()V
    .registers 3

    .line 1493
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->field:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-interface {v0}, Landroid/text/Editable;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->field:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getSelectionStart()I

    move-result v1

    invoke-static {v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes;->toggleItem(Ljava/lang/String;I)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Edit;

    move-result-object v0

    .line 1494
    iget-object v1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Edit;->text:Ljava/lang/String;

    iget v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Edit;->cursor:I

    invoke-direct {p0, v1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->setField(Ljava/lang/String;I)V

    .line 1495
    return-void
.end method


# virtual methods
.method dropFocus()V
    .registers 4

    .line 1484
    const/4 v0, 0x0

    :try_start_1
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->getContext()Landroid/content/Context;

    move-result-object v1

    const-class v2, Landroid/view/inputmethod/InputMethodManager;

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/inputmethod/InputMethodManager;

    .line 1485
    if-eqz v1, :cond_18

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->field:Landroid/widget/EditText;

    invoke-virtual {v2}, Landroid/widget/EditText;->getWindowToken()Landroid/os/IBinder;

    move-result-object v2

    invoke-virtual {v1, v2, v0}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z
    :try_end_18
    .catchall {:try_start_1 .. :try_end_18} :catchall_19

    .line 1487
    :cond_18
    goto :goto_1a

    .line 1486
    :catchall_19
    move-exception v1

    .line 1488
    :goto_1a
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->field:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->clearFocus()V

    .line 1489
    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesInput;->setActive(Z)V

    .line 1490
    return-void
.end method

.method focus()V
    .registers 6

    .line 1472
    const/4 v0, 0x1

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesInput;->setActive(Z)V

    .line 1473
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->field:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->requestFocus()Z

    .line 1474
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$fgetowner(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;

    move-result-object v0

    .line 1475
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;

    invoke-static {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$fgetmain(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;)Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer$$ExternalSyntheticLambda15;

    invoke-direct {v2, p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer$$ExternalSyntheticLambda15;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;)V

    const-wide/16 v3, 0x78

    invoke-virtual {v1, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1480
    return-void
.end method

.method synthetic lambda$buildTints$0$com-android-systemui-samsung-quicksetting-shoal-ShoalNotesPage$Composer(ILandroid/view/View;)V
    .registers 3

    .line 1652
    new-instance p2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer$$ExternalSyntheticLambda13;

    invoke-direct {p2, p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer$$ExternalSyntheticLambda13;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;I)V

    invoke-static {p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->guarded(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$buildTints$1$com-android-systemui-samsung-quicksetting-shoal-ShoalNotesPage$Composer(I)V
    .registers 3

    .line 1653
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$fgetdrafts(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;

    move-result-object v0

    iget-object v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;->active:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;

    iput p1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;->tint:I

    .line 1654
    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->tintOpen:Z

    .line 1655
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->sync()V

    .line 1656
    return-void
.end method

.method synthetic lambda$commit$1$com-android-systemui-samsung-quicksetting-shoal-ShoalNotesPage$Composer(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;Ljava/lang/String;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;Landroid/view/View;Z[ZZ)V
    .registers 11

    .line 1524
    iget-object v0, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;->submitting:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;

    if-eq v0, p2, :cond_5

    return-void

    .line 1525
    :cond_5
    const/4 v0, 0x0

    iput-object v0, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;->submitting:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;

    .line 1526
    iget-object v1, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;->text:Ljava/lang/String;

    invoke-virtual {p3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_a3

    iget-boolean p3, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;->pinned:Z

    iget-boolean v1, p2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->pinned:Z

    if-ne p3, v1, :cond_a3

    iget p3, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;->tint:I

    iget p2, p2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->tint:I

    if-eq p3, p2, :cond_1e

    goto/16 :goto_a3

    .line 1527
    :cond_1e
    iget-object p2, p4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;->active:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;

    if-eq p2, p1, :cond_2a

    .line 1528
    if-eqz p8, :cond_29

    iget-object p2, p4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;->stashed:Ljava/util/ArrayDeque;

    invoke-virtual {p2, p1}, Ljava/util/ArrayDeque;->remove(Ljava/lang/Object;)Z

    .line 1529
    :cond_29
    return-void

    .line 1531
    :cond_2a
    if-eqz p8, :cond_42

    .line 1532
    new-instance p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;

    invoke-direct {p1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage-IA;)V

    iput-object p1, p4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;->active:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;

    .line 1533
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;

    invoke-virtual {p4, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;->replacement(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;

    move-result-object p1

    .line 1534
    if-eqz p1, :cond_42

    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$fgetcomposer(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->load()V

    .line 1536
    :cond_42
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;

    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$fgetreleased(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;)Z

    move-result p1

    if-nez p1, :cond_a2

    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;

    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$fgetdrafts(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;

    move-result-object p1

    if-ne p1, p4, :cond_a2

    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;

    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$fgetowner(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;

    move-result-object p1

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore;->currentUser(Landroid/content/Context;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_67

    goto :goto_a2

    .line 1537
    :cond_67
    const/4 p1, 0x1

    const/4 p2, 0x0

    if-eqz p8, :cond_93

    .line 1538
    const/16 p3, 0x10

    invoke-virtual {p5, p3}, Landroid/view/View;->performHapticFeedback(I)Z

    .line 1539
    iput-boolean p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->tintOpen:Z

    .line 1540
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->load()V

    .line 1541
    if-eqz p6, :cond_9c

    .line 1542
    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;

    invoke-static {p2, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$fputlockedSaved(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;Z)V

    .line 1543
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;

    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$fgetowner(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;

    move-result-object p1

    .line 1544
    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;

    invoke-static {p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$fgetmain(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;)Landroid/os/Handler;

    move-result-object p2

    new-instance p3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer$$ExternalSyntheticLambda17;

    invoke-direct {p3, p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer$$ExternalSyntheticLambda17;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;)V

    const-wide/16 p4, 0xbb8

    invoke-virtual {p2, p3, p4, p5}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1549
    goto :goto_9c

    .line 1551
    :cond_93
    aget-boolean p2, p7, p2

    iput-boolean p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->atLimit:Z

    .line 1552
    iput-boolean p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->saveFailed:Z

    .line 1553
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->sync()V

    .line 1555
    :cond_9c
    :goto_9c
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;

    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$mrender(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;)V

    .line 1556
    return-void

    .line 1536
    :cond_a2
    :goto_a2
    return-void

    .line 1526
    :cond_a3
    :goto_a3
    return-void
.end method

.method synthetic lambda$commit$2$com-android-systemui-samsung-quicksetting-shoal-ShoalNotesPage$Composer(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;)V
    .registers 3

    .line 1544
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer$$ExternalSyntheticLambda3;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;)V

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->guarded(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$commit$3$com-android-systemui-samsung-quicksetting-shoal-ShoalNotesPage$Composer(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;)V
    .registers 3

    .line 1545
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$fgetowner(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_d

    return-void

    .line 1546
    :cond_d
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$fputlockedSaved(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;Z)V

    .line 1547
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;

    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$mrender(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;)V

    .line 1548
    return-void
.end method

.method synthetic lambda$focus$0$com-android-systemui-samsung-quicksetting-shoal-ShoalNotesPage$Composer(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;)V
    .registers 3

    .line 1475
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer$$ExternalSyntheticLambda11;

    invoke-direct {v0, p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer$$ExternalSyntheticLambda11;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;)V

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->guarded(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$focus$1$com-android-systemui-samsung-quicksetting-shoal-ShoalNotesPage$Composer(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;)V
    .registers 4

    .line 1476
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->field:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->hasFocus()Z

    move-result v0

    if-eqz v0, :cond_30

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$fgetowner(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_30

    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore;->isCurrent(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;)Z

    move-result p1

    if-nez p1, :cond_1b

    goto :goto_30

    .line 1477
    :cond_1b
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->getContext()Landroid/content/Context;

    move-result-object p1

    const-class v0, Landroid/view/inputmethod/InputMethodManager;

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/inputmethod/InputMethodManager;

    .line 1478
    if-eqz p1, :cond_2f

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->field:Landroid/widget/EditText;

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/view/inputmethod/InputMethodManager;->showSoftInput(Landroid/view/View;I)Z

    .line 1479
    :cond_2f
    return-void

    .line 1476
    :cond_30
    :goto_30
    return-void
.end method

.method synthetic lambda$new$0$com-android-systemui-samsung-quicksetting-shoal-ShoalNotesPage$Composer(Landroid/view/View;)V
    .registers 2

    .line 1345
    new-instance p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer$$ExternalSyntheticLambda2;

    invoke-direct {p1, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer$$ExternalSyntheticLambda2;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;)V

    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->guarded(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$new$1$com-android-systemui-samsung-quicksetting-shoal-ShoalNotesPage$Composer()V
    .registers 1

    .line 1346
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->toggleItem()V

    .line 1347
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->focus()V

    .line 1348
    return-void
.end method

.method synthetic lambda$new$10$com-android-systemui-samsung-quicksetting-shoal-ShoalNotesPage$Composer(Landroid/view/View;)V
    .registers 2

    .line 1393
    invoke-direct {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->commit(Landroid/view/View;)V

    return-void
.end method

.method synthetic lambda$new$11$com-android-systemui-samsung-quicksetting-shoal-ShoalNotesPage$Composer(Landroid/view/View;Z)V
    .registers 3

    .line 1404
    new-instance p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer$$ExternalSyntheticLambda22;

    invoke-direct {p1, p0, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer$$ExternalSyntheticLambda22;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;Z)V

    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->guarded(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$new$12$com-android-systemui-samsung-quicksetting-shoal-ShoalNotesPage$Composer(Z)V
    .registers 2

    .line 1405
    iput-boolean p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->focused:Z

    .line 1406
    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesInput;->setActive(Z)V

    .line 1407
    if-nez p1, :cond_a

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->tintOpen:Z

    .line 1408
    :cond_a
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->sync()V

    .line 1409
    return-void
.end method

.method synthetic lambda$new$2$com-android-systemui-samsung-quicksetting-shoal-ShoalNotesPage$Composer(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;Landroid/view/View;)V
    .registers 3

    .line 1360
    new-instance p2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer$$ExternalSyntheticLambda12;

    invoke-direct {p2, p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer$$ExternalSyntheticLambda12;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;)V

    invoke-static {p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->guarded(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$new$3$com-android-systemui-samsung-quicksetting-shoal-ShoalNotesPage$Composer(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;)V
    .registers 5

    .line 1361
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->dropFocus()V

    .line 1362
    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$fgetdrafts(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;

    move-result-object v0

    new-instance v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage-IA;)V

    iput-object v1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;->active:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;

    .line 1363
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->load()V

    .line 1364
    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$mrender(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;)V

    .line 1365
    return-void
.end method

.method synthetic lambda$new$4$com-android-systemui-samsung-quicksetting-shoal-ShoalNotesPage$Composer(Landroid/view/View;)V
    .registers 2

    .line 1367
    new-instance p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer$$ExternalSyntheticLambda0;

    invoke-direct {p1, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer$$ExternalSyntheticLambda0;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;)V

    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->guarded(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$new$5$com-android-systemui-samsung-quicksetting-shoal-ShoalNotesPage$Composer(Landroid/view/View;)V
    .registers 2

    .line 1369
    new-instance p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer$$ExternalSyntheticLambda1;

    invoke-direct {p1, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer$$ExternalSyntheticLambda1;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;)V

    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->guarded(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$new$6$com-android-systemui-samsung-quicksetting-shoal-ShoalNotesPage$Composer()V
    .registers 2

    .line 1370
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->tintOpen:Z

    .line 1371
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->sync()V

    .line 1372
    return-void
.end method

.method synthetic lambda$new$7$com-android-systemui-samsung-quicksetting-shoal-ShoalNotesPage$Composer(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;Landroid/view/View;)V
    .registers 4

    .line 1374
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer$$ExternalSyntheticLambda16;

    invoke-direct {v0, p0, p2, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer$$ExternalSyntheticLambda16;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;Landroid/view/View;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;)V

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->guarded(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$new$8$com-android-systemui-samsung-quicksetting-shoal-ShoalNotesPage$Composer(Landroid/view/View;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;)V
    .registers 4

    .line 1375
    invoke-static {p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$fgetdrafts(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;

    move-result-object v0

    iget-object v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;->active:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;

    iget-boolean v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;->pinned:Z

    if-eqz v0, :cond_d

    const/16 v0, 0x16

    goto :goto_f

    :cond_d
    const/16 v0, 0x15

    :goto_f
    invoke-virtual {p1, v0}, Landroid/view/View;->performHapticFeedback(I)Z

    .line 1376
    invoke-static {p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$fgetdrafts(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;

    move-result-object p1

    iget-object p1, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;->active:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;

    invoke-static {p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$fgetdrafts(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;

    move-result-object p2

    iget-object p2, p2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;->active:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;

    iget-boolean p2, p2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;->pinned:Z

    xor-int/lit8 p2, p2, 0x1

    iput-boolean p2, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;->pinned:Z

    .line 1377
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->sync()V

    .line 1378
    return-void
.end method

.method synthetic lambda$new$9$com-android-systemui-samsung-quicksetting-shoal-ShoalNotesPage$Composer(Landroid/view/View;)V
    .registers 3

    .line 1393
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer$$ExternalSyntheticLambda18;

    invoke-direct {v0, p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer$$ExternalSyntheticLambda18;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;Landroid/view/View;)V

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->guarded(Ljava/lang/Runnable;)V

    return-void
.end method

.method load()V
    .registers 3

    .line 1466
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->saveFailed:Z

    .line 1467
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->field:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-interface {v0}, Landroid/text/Editable;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;

    invoke-static {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$fgetdrafts(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;

    move-result-object v1

    iget-object v1, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;->active:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;

    iget-object v1, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;->text:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_38

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$fgetdrafts(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;

    move-result-object v0

    iget-object v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;->active:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;

    iget-object v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;->text:Ljava/lang/String;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;

    invoke-static {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$fgetdrafts(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;

    move-result-object v1

    iget-object v1, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;->active:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;

    iget-object v1, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Draft;->text:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    invoke-direct {p0, v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->setField(Ljava/lang/String;I)V

    .line 1468
    :cond_38
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->sync()V

    .line 1469
    return-void
.end method

.method restyle()V
    .registers 3

    .line 1447
    :try_start_0
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->field:Landroid/widget/EditText;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setTextCursorDrawable(Landroid/graphics/drawable/Drawable;)V
    :try_end_6
    .catchall {:try_start_0 .. :try_end_6} :catchall_7

    .line 1449
    goto :goto_8

    .line 1448
    :catchall_7
    move-exception v0

    .line 1450
    :goto_8
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->bar:Landroid/view/View;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;

    invoke-static {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$fgett(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;

    move-result-object v1

    iget v1, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->shoalAccentGraphic:I

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundColor(I)V

    .line 1451
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Composer;->sync()V

    .line 1452
    return-void
.end method
