.class final Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;
.super Landroid/widget/LinearLayout;
.source "ShoalMediaPlayer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "Page"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page$Seek;
    }
.end annotation


# instance fields
.field private final app:Landroid/widget/TextView;

.field private final art:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$ArtView;

.field private final artist:Landroid/widget/TextView;

.field private final c0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

.field private final c1:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

.field private final cb:Landroid/media/session/MediaController$Callback;

.field private final controller:Landroid/media/session/MediaController;

.field private final elapsed:Landroid/widget/TextView;

.field private final next:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

.field private final output:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

.field private final play:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

.field private final prev:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

.field private released:Z

.field private final seek:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page$Seek;

.field final synthetic this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;

.field private final title:Landroid/widget/TextView;

.field private final total:Landroid/widget/TextView;


# direct methods
.method public static synthetic $r8$lambda$FxDiRilXUWrOlq-KW0AQO3ofItI(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;)V
    .registers 1

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;->openOutput()V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetcontroller(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;)Landroid/media/session/MediaController;
    .registers 1

    iget-object p0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;->controller:Landroid/media/session/MediaController;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetelapsed(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;)Landroid/widget/TextView;
    .registers 1

    iget-object p0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;->elapsed:Landroid/widget/TextView;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mowner(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;)Landroid/os/UserHandle;
    .registers 1

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;->owner()Landroid/os/UserHandle;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mstr(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;->str(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method constructor <init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;Landroid/content/Context;Landroid/media/session/MediaController;)V
    .registers 21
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

    .line 301
    move-object/from16 v0, p0

    move-object/from16 v6, p1

    move-object/from16 v1, p2

    iput-object v6, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;

    .line 302
    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 289
    new-instance v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page$1;

    invoke-direct {v2, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page$1;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;)V

    iput-object v2, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;->cb:Landroid/media/session/MediaController$Callback;

    .line 303
    move-object/from16 v2, p3

    iput-object v2, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;->controller:Landroid/media/session/MediaController;

    .line 304
    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;->setOrientation(I)V

    .line 305
    const/high16 v3, 0x41800000    # 16.0f

    invoke-static {v6, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->-$$Nest$mpx(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;F)I

    move-result v4

    .line 306
    const/4 v5, 0x0

    invoke-virtual {v0, v4, v5, v4, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;->setPadding(IIII)V

    .line 307
    invoke-static {v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->-$$Nest$fgetpanel(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    move-result-object v4

    iget-object v4, v4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->theme:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;

    .line 308
    new-instance v13, Landroid/widget/LinearLayout;

    invoke-direct {v13, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 309
    invoke-virtual {v13, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 310
    const/16 v7, 0x10

    invoke-virtual {v13, v7}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 311
    new-instance v7, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$ArtView;

    invoke-static {v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->-$$Nest$fgetpanel(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    move-result-object v8

    invoke-static {v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->-$$Nest$fgetdensity(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;)F

    move-result v9

    invoke-direct {v7, v1, v8, v9}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$ArtView;-><init>(Landroid/content/Context;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;F)V

    iput-object v7, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;->art:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$ArtView;

    .line 312
    iget-object v7, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;->art:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$ArtView;

    iput v3, v7, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$ArtView;->radiusDp:F

    .line 313
    iget-object v7, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;->art:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$ArtView;

    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v9, 0x42800000    # 64.0f

    invoke-static {v6, v9}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->-$$Nest$mpx(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;F)I

    move-result v10

    invoke-static {v6, v9}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->-$$Nest$mpx(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;F)I

    move-result v9

    invoke-direct {v8, v10, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v13, v7, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 314
    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 315
    invoke-virtual {v7, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 316
    const/16 v2, 0x258

    iget v8, v4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->dockText:I

    invoke-direct {v0, v1, v3, v2, v8}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;->text(Landroid/content/Context;FII)Landroid/widget/TextView;

    move-result-object v2

    iput-object v2, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;->title:Landroid/widget/TextView;

    .line 317
    iget v2, v4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->dockMuted:I

    const/high16 v3, 0x41500000    # 13.0f

    const/16 v14, 0x190

    invoke-direct {v0, v1, v3, v14, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;->text(Landroid/content/Context;FII)Landroid/widget/TextView;

    move-result-object v2

    iput-object v2, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;->artist:Landroid/widget/TextView;

    .line 318
    const/16 v2, 0x1f4

    iget v3, v4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->dockMuted:I

    const/high16 v8, 0x41300000    # 11.0f

    invoke-direct {v0, v1, v8, v2, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;->text(Landroid/content/Context;FII)Landroid/widget/TextView;

    move-result-object v2

    iput-object v2, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;->app:Landroid/widget/TextView;

    .line 319
    iget-object v2, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;->app:Landroid/widget/TextView;

    invoke-virtual {v7, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 320
    iget-object v2, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;->title:Landroid/widget/TextView;

    invoke-virtual {v7, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 321
    iget-object v2, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;->artist:Landroid/widget/TextView;

    invoke-virtual {v7, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 322
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v15, -0x2

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-direct {v2, v5, v15, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 323
    const/high16 v8, 0x41400000    # 12.0f

    invoke-static {v6, v8}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->-$$Nest$mpx(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;F)I

    move-result v9

    iput v9, v2, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    iput v9, v2, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 324
    invoke-virtual {v13, v7, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 325
    new-instance v7, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    invoke-static {v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->-$$Nest$fgetpanel(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    move-result-object v9

    invoke-static {v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->-$$Nest$fgetdensity(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;)F

    move-result v10

    const/4 v11, 0x5

    const/4 v12, 0x0

    move/from16 v16, v8

    move-object v8, v1

    move/from16 v1, v16

    invoke-direct/range {v7 .. v12}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;-><init>(Landroid/content/Context;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;FIZ)V

    iput-object v7, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;->output:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    .line 326
    iget-object v2, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;->output:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    const-string v7, "media_output_dialog_accessibility_title"

    const-string v9, "Output"

    invoke-direct {v0, v7, v9}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;->str(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v2, v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 327
    iget-object v2, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;->output:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    new-instance v7, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page$$ExternalSyntheticLambda0;

    invoke-direct {v7, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page$$ExternalSyntheticLambda0;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;)V

    invoke-virtual {v2, v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 328
    iget-object v2, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;->output:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v9, 0x42200000    # 40.0f

    invoke-static {v6, v9}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->-$$Nest$mpx(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;F)I

    move-result v10

    invoke-static {v6, v9}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->-$$Nest$mpx(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;F)I

    move-result v9

    invoke-direct {v7, v10, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v13, v2, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 329
    new-instance v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page$$ExternalSyntheticLambda1;

    invoke-direct {v2, v0, v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page$$ExternalSyntheticLambda1;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;)V

    invoke-virtual {v13, v2}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 335
    invoke-virtual {v0, v13}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;->addView(Landroid/view/View;)V

    .line 337
    new-instance v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page$Seek;

    invoke-direct {v2, v0, v8}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page$Seek;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;Landroid/content/Context;)V

    iput-object v2, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;->seek:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page$Seek;

    .line 338
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v7, 0x42000000    # 32.0f

    invoke-static {v6, v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->-$$Nest$mpx(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;F)I

    move-result v7

    const/4 v9, -0x1

    invoke-direct {v2, v9, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 339
    const/high16 v7, 0x41600000    # 14.0f

    invoke-static {v6, v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->-$$Nest$mpx(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;F)I

    move-result v7

    iput v7, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 340
    iget-object v7, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;->seek:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page$Seek;

    invoke-virtual {v0, v7, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 341
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v8}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 342
    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 343
    iget v7, v4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->dockMuted:I

    invoke-direct {v0, v8, v1, v14, v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;->text(Landroid/content/Context;FII)Landroid/widget/TextView;

    move-result-object v7

    iput-object v7, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;->elapsed:Landroid/widget/TextView;

    .line 344
    iget v4, v4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->dockMuted:I

    invoke-direct {v0, v8, v1, v14, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;->text(Landroid/content/Context;FII)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;->total:Landroid/widget/TextView;

    .line 345
    iget-object v1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;->elapsed:Landroid/widget/TextView;

    invoke-static {v14}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->mono(I)Landroid/graphics/Typeface;

    move-result-object v4

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 346
    iget-object v1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;->total:Landroid/widget/TextView;

    invoke-static {v14}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->mono(I)Landroid/graphics/Typeface;

    move-result-object v4

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 347
    iget-object v1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;->elapsed:Landroid/widget/TextView;

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v5, v15, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 348
    iget-object v1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;->total:Landroid/widget/TextView;

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 349
    invoke-virtual {v0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;->addView(Landroid/view/View;)V

    .line 351
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v8}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 352
    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 353
    const/16 v1, 0x11

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 354
    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->setLayoutDirection(I)V

    .line 355
    const/4 v4, 0x0

    const/high16 v5, 0x42300000    # 44.0f

    const/4 v3, 0x4

    move-object v1, v8

    invoke-direct/range {v0 .. v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;->button(Landroid/content/Context;Landroid/widget/LinearLayout;IZF)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    move-result-object v3

    iput-object v3, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;->c0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    .line 356
    const/4 v3, 0x0

    move-object/from16 v1, p2

    invoke-direct/range {v0 .. v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;->button(Landroid/content/Context;Landroid/widget/LinearLayout;IZF)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    move-result-object v3

    iput-object v3, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;->prev:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    .line 357
    const/4 v4, 0x1

    const/high16 v5, 0x42500000    # 52.0f

    const/4 v3, 0x2

    invoke-direct/range {v0 .. v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;->button(Landroid/content/Context;Landroid/widget/LinearLayout;IZF)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    move-result-object v3

    iput-object v3, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;->play:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    .line 358
    const/4 v4, 0x0

    const/high16 v5, 0x42300000    # 44.0f

    const/4 v3, 0x1

    invoke-direct/range {v0 .. v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;->button(Landroid/content/Context;Landroid/widget/LinearLayout;IZF)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    move-result-object v3

    iput-object v3, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;->next:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    .line 359
    const/4 v3, 0x4

    invoke-direct/range {v0 .. v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;->button(Landroid/content/Context;Landroid/widget/LinearLayout;IZF)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    move-result-object v1

    iput-object v1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;->c1:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    .line 360
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v9, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 361
    const/high16 v3, 0x41200000    # 10.0f

    invoke-static {v6, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->-$$Nest$mpx(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;F)I

    move-result v3

    iput v3, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 362
    invoke-virtual {v0, v2, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 363
    iget-object v1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;->play:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    new-instance v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page$$ExternalSyntheticLambda2;

    invoke-direct {v2, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page$$ExternalSyntheticLambda2;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;)V

    invoke-virtual {v1, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 370
    new-instance v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page$$ExternalSyntheticLambda3;

    invoke-direct {v1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page$$ExternalSyntheticLambda3;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;)V

    .line 378
    iget-object v2, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;->c0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    invoke-virtual {v2, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 379
    iget-object v2, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;->prev:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    invoke-virtual {v2, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 380
    iget-object v2, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;->next:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    invoke-virtual {v2, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 381
    iget-object v2, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;->c1:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    invoke-virtual {v2, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 383
    :try_start_1c6
    iget-object v1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;->controller:Landroid/media/session/MediaController;

    iget-object v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;->cb:Landroid/media/session/MediaController$Callback;

    invoke-static {v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->-$$Nest$fgetmain(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;)Landroid/os/Handler;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Landroid/media/session/MediaController;->registerCallback(Landroid/media/session/MediaController$Callback;Landroid/os/Handler;)V
    :try_end_1d1
    .catchall {:try_start_1c6 .. :try_end_1d1} :catchall_1d2

    .line 386
    goto :goto_1da

    .line 384
    :catchall_1d2
    move-exception v0

    .line 385
    const-string v1, "ShoalQs"

    const-string v2, "media player: callback"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 387
    :goto_1da
    return-void
.end method

.method private button(Landroid/content/Context;Landroid/widget/LinearLayout;IZF)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;
    .registers 12

    .line 390
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;

    invoke-static {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->-$$Nest$fgetpanel(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    move-result-object v2

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;

    invoke-static {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->-$$Nest$fgetdensity(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;)F

    move-result v3

    move-object v1, p1

    move v4, p3

    move v5, p4

    invoke-direct/range {v0 .. v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;-><init>(Landroid/content/Context;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;FIZ)V

    .line 391
    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->restyle()V

    .line 392
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    iget-object p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;

    invoke-static {p3, p5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->-$$Nest$mpx(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;F)I

    move-result p3

    iget-object p4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;

    invoke-static {p4, p5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->-$$Nest$mpx(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;F)I

    move-result p4

    invoke-direct {p1, p3, p4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 393
    iget-object p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;

    const/high16 p4, 0x40c00000    # 6.0f

    invoke-static {p3, p4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->-$$Nest$mpx(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;F)I

    move-result p3

    iput p3, p1, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    iput p3, p1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 394
    invoke-virtual {p2, v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 395
    return-object v0
.end method

.method private customSlot(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$Slots;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;I)V
    .registers 5

    .line 457
    iget-object v0, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$Slots;->customs:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge p3, v0, :cond_18

    .line 458
    iget-object v0, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$Slots;->customs:Ljava/util/List;

    invoke-interface {v0, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Landroid/media/session/PlaybackState$CustomAction;

    invoke-virtual {p1, p2, p3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$Slots;->applyCustom(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;Landroid/media/session/PlaybackState$CustomAction;)V

    .line 459
    const/4 p1, 0x0

    invoke-virtual {p2, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->setVisibility(I)V

    goto :goto_21

    .line 461
    :cond_18
    const/4 p1, 0x0

    iput-object p1, p2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->custom:Ljava/lang/String;

    .line 462
    iput-object p1, p2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->icon:Landroid/graphics/drawable/Drawable;

    .line 463
    const/4 p1, 0x4

    invoke-virtual {p2, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->setVisibility(I)V

    .line 465
    :goto_21
    return-void
.end method

.method private openOutput()V
    .registers 17

    .line 491
    move-object/from16 v1, p0

    const-string v2, "ShoalQs"

    invoke-direct {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;->owner()Landroid/os/UserHandle;

    move-result-object v0

    if-nez v0, :cond_b

    return-void

    .line 492
    :cond_b
    nop

    .line 494
    const/4 v3, 0x0

    const/4 v4, 0x0

    :try_start_e
    invoke-static {}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs;->component()Ljava/lang/Object;

    move-result-object v0

    .line 495
    if-eqz v0, :cond_29

    .line 496
    const-string v5, "com.android.systemui.dagger.DaggerReferenceGlobalRootComponent$ReferenceSysUIComponentImpl"

    invoke-static {v5}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v5

    const-string v6, "mediaOutputDialogManager"

    new-array v7, v4, [Ljava/lang/Class;

    .line 497
    invoke-virtual {v5, v6, v7}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v5

    new-array v6, v4, [Ljava/lang/Object;

    invoke-virtual {v5, v0, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_28
    .catchall {:try_start_e .. :try_end_28} :catchall_2c

    goto :goto_2a

    .line 495
    :cond_29
    move-object v0, v3

    .line 501
    :goto_2a
    move-object v6, v0

    goto :goto_33

    .line 499
    :catchall_2c
    move-exception v0

    .line 500
    const-string v5, "media output: manager"

    invoke-static {v2, v5, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    move-object v6, v3

    .line 502
    :goto_33
    if-nez v6, :cond_36

    return-void

    .line 504
    :cond_36
    :try_start_36
    const-string v0, "com.android.systemui.media.dialog.MediaOutputDialogManager"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v7

    .line 505
    const-string v0, "com.android.systemui.animation.DialogTransitionAnimator$Controller"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v10

    .line 506
    iget-object v0, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;->controller:Landroid/media/session/MediaController;

    invoke-virtual {v0}, Landroid/media/session/MediaController;->getSessionToken()Landroid/media/session/MediaSession$Token;

    move-result-object v0

    .line 507
    iget-object v5, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;->controller:Landroid/media/session/MediaController;

    invoke-virtual {v5}, Landroid/media/session/MediaController;->getPackageName()Ljava/lang/String;

    move-result-object v5

    .line 508
    invoke-direct {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;->owner()Landroid/os/UserHandle;

    move-result-object v1

    .line 509
    if-nez v1, :cond_55

    return-void

    .line 512
    :cond_55
    const-string v15, "createAndShowWithController$default"

    const-class v8, Ljava/lang/String;

    sget-object v9, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const-class v11, Landroid/os/UserHandle;

    const-class v12, Landroid/media/session/MediaSession$Token;

    sget-object v13, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    sget-object v14, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array/range {v7 .. v14}, [Ljava/lang/Class;

    move-result-object v8

    invoke-virtual {v7, v15, v8}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v14

    .line 514
    const/4 v7, 0x1

    invoke-static {v7}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v8

    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v12

    const/16 v4, 0x80

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    const/4 v9, 0x0

    move-object v11, v0

    move-object v10, v1

    move-object v7, v5

    filled-new-array/range {v6 .. v13}, [Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v14, v3, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 515
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "media output dialog "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_9b
    .catchall {:try_start_36 .. :try_end_9b} :catchall_9c

    .line 518
    goto :goto_a2

    .line 516
    :catchall_9c
    move-exception v0

    .line 517
    const-string v1, "media output dialog"

    invoke-static {v2, v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 519
    :goto_a2
    return-void
.end method

.method private owner()Landroid/os/UserHandle;
    .registers 3

    .line 281
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;->released:Z

    if-nez v0, :cond_26

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->-$$Nest$fgetclosing(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;)Z

    move-result v0

    if-nez v0, :cond_26

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->-$$Nest$fgetpanel(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    move-result-object v0

    iget-object v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->player:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;

    if-eq v0, v1, :cond_19

    goto :goto_26

    .line 282
    :cond_19
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->-$$Nest$fgetdock(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;

    move-result-object v0

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;->controller:Landroid/media/session/MediaController;

    invoke-virtual {v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->ownerFor(Landroid/media/session/MediaController;)Landroid/os/UserHandle;

    move-result-object v0

    return-object v0

    .line 281
    :cond_26
    :goto_26
    const/4 v0, 0x0

    return-object v0
.end method

.method private str(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 6

    .line 523
    :try_start_0
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "string"

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, p1, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 524
    if-eqz p1, :cond_1d

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1
    :try_end_1c
    .catchall {:try_start_0 .. :try_end_1c} :catchall_1e

    return-object p1

    .line 526
    :cond_1d
    goto :goto_1f

    .line 525
    :catchall_1e
    move-exception p1

    .line 527
    :goto_1f
    return-object p2
.end method

.method private text(Landroid/content/Context;FII)Landroid/widget/TextView;
    .registers 6

    .line 399
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 400
    const/4 p1, 0x1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 401
    sget-object p1, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 402
    const/4 p1, 0x2

    invoke-virtual {v0, p1, p2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 403
    invoke-static {p3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->text(I)Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 404
    invoke-virtual {v0, p4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 405
    const/4 p1, 0x5

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextDirection(I)V

    .line 406
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextAlignment(I)V

    .line 407
    return-object v0
.end method


# virtual methods
.method bind()V
    .registers 11

    .line 420
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;->owner()Landroid/os/UserHandle;

    move-result-object v0

    if-nez v0, :cond_7

    return-void

    .line 421
    :cond_7
    nop

    .line 422
    nop

    .line 424
    const/4 v0, 0x0

    :try_start_a
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;->controller:Landroid/media/session/MediaController;

    invoke-virtual {v1}, Landroid/media/session/MediaController;->getMetadata()Landroid/media/MediaMetadata;

    move-result-object v1
    :try_end_10
    .catchall {:try_start_a .. :try_end_10} :catchall_19

    .line 425
    :try_start_10
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;->controller:Landroid/media/session/MediaController;

    invoke-virtual {v2}, Landroid/media/session/MediaController;->getPlaybackState()Landroid/media/session/PlaybackState;

    move-result-object v0
    :try_end_16
    .catchall {:try_start_10 .. :try_end_16} :catchall_17

    .line 427
    goto :goto_1b

    .line 426
    :catchall_17
    move-exception v2

    goto :goto_1b

    :catchall_19
    move-exception v1

    move-object v1, v0

    .line 428
    :goto_1b
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;->controller:Landroid/media/session/MediaController;

    invoke-static {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->titleOf(Landroid/media/session/MediaController;)Ljava/lang/CharSequence;

    move-result-object v2

    .line 429
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;->getContext()Landroid/content/Context;

    move-result-object v3

    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;->controller:Landroid/media/session/MediaController;

    invoke-static {v3, v4, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->subtitleOf(Landroid/content/Context;Landroid/media/session/MediaController;Landroid/media/MediaMetadata;)Ljava/lang/CharSequence;

    move-result-object v3

    .line 430
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;->getContext()Landroid/content/Context;

    move-result-object v4

    iget-object v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;->controller:Landroid/media/session/MediaController;

    invoke-virtual {v5}, Landroid/media/session/MediaController;->getPackageName()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->appLabel(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object v4

    .line 431
    invoke-static {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->artOf(Landroid/media/MediaMetadata;)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 432
    iget-object v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;->controller:Landroid/media/session/MediaController;

    invoke-static {v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->stateOf(Landroid/media/session/MediaController;)I

    move-result v5

    .line 433
    invoke-static {v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->isPlaying(I)Z

    move-result v6

    .line 434
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;->getContext()Landroid/content/Context;

    move-result-object v7

    iget-object v8, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;->controller:Landroid/media/session/MediaController;

    const/4 v9, 0x0

    invoke-static {v7, v8, v0, v9}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$Slots;->of(Landroid/content/Context;Landroid/media/session/MediaController;Landroid/media/session/PlaybackState;Z)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$Slots;

    move-result-object v7

    .line 436
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;->owner()Landroid/os/UserHandle;

    move-result-object v8

    if-nez v8, :cond_59

    return-void

    .line 437
    :cond_59
    iget-object v8, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;->title:Landroid/widget/TextView;

    invoke-virtual {v8, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 438
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;->artist:Landroid/widget/TextView;

    if-eqz v3, :cond_63

    goto :goto_65

    :cond_63
    const-string v3, ""

    :goto_65
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 439
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;->app:Landroid/widget/TextView;

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 440
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;->art:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$ArtView;

    invoke-virtual {v2, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$ArtView;->setBitmap(Landroid/graphics/Bitmap;)V

    .line 441
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;->play:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    const/4 v2, 0x2

    if-eqz v6, :cond_79

    const/4 v3, 0x3

    goto :goto_7a

    :cond_79
    move v3, v2

    :goto_7a
    invoke-virtual {v1, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->setGlyph(I)V

    .line 442
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;->play:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    invoke-static {v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->isBuffering(I)Z

    move-result v3

    invoke-virtual {v1, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->setBuffering(Z)V

    .line 443
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;->play:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    if-eqz v6, :cond_93

    const-string v3, "controls_media_button_pause"

    const-string v4, "Pause"

    invoke-direct {p0, v3, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;->str(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    goto :goto_9b

    .line 444
    :cond_93
    const-string v3, "controls_media_button_play"

    const-string v4, "Play"

    invoke-direct {p0, v3, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;->str(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 443
    :goto_9b
    invoke-virtual {v1, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 445
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;->prev:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    const-string v3, "controls_media_button_prev"

    const-string v4, "Previous track"

    invoke-direct {p0, v3, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;->str(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v7, v1, v9, v9, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$Slots;->apply(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;IILjava/lang/String;)V

    .line 446
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;->next:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    const-string v3, "controls_media_button_next"

    const-string v4, "Next track"

    invoke-direct {p0, v3, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;->str(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x1

    invoke-virtual {v7, v1, v4, v4, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$Slots;->apply(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;IILjava/lang/String;)V

    .line 448
    iget-object v1, v7, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$Slots;->kinds:[I

    aget v1, v1, v9

    if-ne v1, v2, :cond_c1

    move v1, v4

    goto :goto_c2

    :cond_c1
    move v1, v9

    :goto_c2
    iget-object v3, v7, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$Slots;->kinds:[I

    aget v3, v3, v4

    if-ne v3, v2, :cond_ca

    move v2, v4

    goto :goto_cb

    :cond_ca
    move v2, v9

    :goto_cb
    add-int/2addr v1, v2

    .line 449
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;->c0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    invoke-direct {p0, v7, v2, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;->customSlot(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$Slots;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;I)V

    .line 450
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;->c1:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    add-int/2addr v1, v4

    invoke-direct {p0, v7, v2, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;->customSlot(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$Slots;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;I)V

    .line 451
    const-wide/16 v1, 0x0

    if-eqz v0, :cond_e0

    invoke-virtual {v0}, Landroid/media/session/PlaybackState;->getActions()J

    move-result-wide v5

    goto :goto_e1

    :cond_e0
    move-wide v5, v1

    .line 452
    :goto_e1
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;->seek:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page$Seek;

    const-wide/16 v7, 0x100

    and-long/2addr v5, v7

    cmp-long v1, v5, v1

    if-eqz v1, :cond_eb

    move v9, v4

    :cond_eb
    iput-boolean v9, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page$Seek;->seekable:Z

    .line 453
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;->tickProgress()V

    .line 454
    return-void
.end method

.method synthetic lambda$new$0$com-android-systemui-samsung-quicksetting-shoal-ShoalMediaPlayer$Page(Landroid/view/View;)V
    .registers 2

    .line 327
    new-instance p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page$$ExternalSyntheticLambda7;

    invoke-direct {p1, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page$$ExternalSyntheticLambda7;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;)V

    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->guarded(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$new$1$com-android-systemui-samsung-quicksetting-shoal-ShoalMediaPlayer$Page(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;Landroid/view/View;)V
    .registers 3

    .line 329
    new-instance p2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page$$ExternalSyntheticLambda5;

    invoke-direct {p2, p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page$$ExternalSyntheticLambda5;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;)V

    invoke-static {p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->guarded(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$new$2$com-android-systemui-samsung-quicksetting-shoal-ShoalMediaPlayer$Page(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;)V
    .registers 5

    .line 330
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;->owner()Landroid/os/UserHandle;

    move-result-object v0

    .line 331
    if-nez v0, :cond_7

    return-void

    .line 332
    :cond_7
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;->getContext()Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;->controller:Landroid/media/session/MediaController;

    invoke-static {v1, v2, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->openApp(Landroid/content/Context;Landroid/media/session/MediaController;Landroid/os/UserHandle;)V

    .line 333
    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->-$$Nest$mcloseCurrent(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;)V

    .line 334
    return-void
.end method

.method synthetic lambda$new$3$com-android-systemui-samsung-quicksetting-shoal-ShoalMediaPlayer$Page(Landroid/view/View;)V
    .registers 2

    .line 363
    new-instance p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page$$ExternalSyntheticLambda6;

    invoke-direct {p1, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page$$ExternalSyntheticLambda6;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;)V

    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->guarded(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$new$4$com-android-systemui-samsung-quicksetting-shoal-ShoalMediaPlayer$Page()V
    .registers 4

    .line 364
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;->owner()Landroid/os/UserHandle;

    move-result-object v0

    if-nez v0, :cond_7

    return-void

    .line 365
    :cond_7
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;->controller:Landroid/media/session/MediaController;

    invoke-virtual {v0}, Landroid/media/session/MediaController;->getTransportControls()Landroid/media/session/MediaController$TransportControls;

    move-result-object v0

    .line 366
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;->controller:Landroid/media/session/MediaController;

    invoke-static {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->stateOf(Landroid/media/session/MediaController;)I

    move-result v1

    invoke-static {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->isPlaying(I)Z

    move-result v1

    .line 367
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;->owner()Landroid/os/UserHandle;

    move-result-object v2

    if-nez v2, :cond_1e

    return-void

    .line 368
    :cond_1e
    if-eqz v1, :cond_24

    invoke-virtual {v0}, Landroid/media/session/MediaController$TransportControls;->pause()V

    goto :goto_27

    :cond_24
    invoke-virtual {v0}, Landroid/media/session/MediaController$TransportControls;->play()V

    .line 369
    :goto_27
    return-void
.end method

.method synthetic lambda$new$5$com-android-systemui-samsung-quicksetting-shoal-ShoalMediaPlayer$Page(Landroid/view/View;)V
    .registers 3

    .line 370
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page$$ExternalSyntheticLambda4;

    invoke-direct {v0, p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page$$ExternalSyntheticLambda4;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;Landroid/view/View;)V

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->guarded(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$new$6$com-android-systemui-samsung-quicksetting-shoal-ShoalMediaPlayer$Page(Landroid/view/View;)V
    .registers 4

    .line 371
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;->owner()Landroid/os/UserHandle;

    move-result-object v0

    if-nez v0, :cond_7

    return-void

    .line 372
    :cond_7
    check-cast p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    .line 373
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;->controller:Landroid/media/session/MediaController;

    invoke-virtual {v0}, Landroid/media/session/MediaController;->getTransportControls()Landroid/media/session/MediaController$TransportControls;

    move-result-object v0

    .line 374
    iget-object v1, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->custom:Ljava/lang/String;

    if-eqz v1, :cond_1a

    iget-object p1, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->custom:Ljava/lang/String;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Landroid/media/session/MediaController$TransportControls;->sendCustomAction(Ljava/lang/String;Landroid/os/Bundle;)V

    goto :goto_29

    .line 375
    :cond_1a
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;->prev:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    if-ne p1, v1, :cond_22

    invoke-virtual {v0}, Landroid/media/session/MediaController$TransportControls;->skipToPrevious()V

    goto :goto_29

    .line 376
    :cond_22
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;->next:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;

    if-ne p1, v1, :cond_29

    invoke-virtual {v0}, Landroid/media/session/MediaController$TransportControls;->skipToNext()V

    .line 377
    :cond_29
    :goto_29
    return-void
.end method

.method release()V
    .registers 3

    .line 411
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;->released:Z

    if-eqz v0, :cond_5

    return-void

    .line 412
    :cond_5
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;->released:Z

    .line 414
    :try_start_8
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;->controller:Landroid/media/session/MediaController;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;->cb:Landroid/media/session/MediaController$Callback;

    invoke-virtual {v0, v1}, Landroid/media/session/MediaController;->unregisterCallback(Landroid/media/session/MediaController$Callback;)V
    :try_end_f
    .catchall {:try_start_8 .. :try_end_f} :catchall_10

    .line 416
    goto :goto_11

    .line 415
    :catchall_10
    move-exception v0

    .line 417
    :goto_11
    return-void
.end method

.method tickProgress()V
    .registers 20

    .line 468
    move-object/from16 v1, p0

    iget-object v0, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;->seek:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page$Seek;

    iget-boolean v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page$Seek;->dragging:Z

    if-nez v0, :cond_9d

    invoke-direct {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;->owner()Landroid/os/UserHandle;

    move-result-object v0

    if-nez v0, :cond_10

    goto/16 :goto_9d

    .line 469
    :cond_10
    nop

    .line 471
    const/4 v2, 0x1

    const/4 v3, 0x0

    const-wide/16 v4, 0x0

    :try_start_15
    iget-object v0, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;->controller:Landroid/media/session/MediaController;

    invoke-virtual {v0}, Landroid/media/session/MediaController;->getMetadata()Landroid/media/MediaMetadata;

    move-result-object v0

    .line 472
    iget-object v6, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;->controller:Landroid/media/session/MediaController;

    invoke-virtual {v6}, Landroid/media/session/MediaController;->getPlaybackState()Landroid/media/session/PlaybackState;

    move-result-object v6

    .line 473
    if-eqz v0, :cond_2c

    const-string v7, "android.media.metadata.DURATION"

    invoke-virtual {v0, v7}, Landroid/media/MediaMetadata;->getLong(Ljava/lang/String;)J

    move-result-wide v7
    :try_end_29
    .catchall {:try_start_15 .. :try_end_29} :catchall_55

    move-wide/from16 v17, v7

    goto :goto_2e

    :cond_2c
    move-wide/from16 v17, v4

    .line 474
    :goto_2e
    if-eqz v6, :cond_51

    .line 475
    :try_start_30
    invoke-virtual {v6}, Landroid/media/session/PlaybackState;->getPosition()J

    move-result-wide v9

    invoke-virtual {v6}, Landroid/media/session/PlaybackState;->getLastPositionUpdateTime()J

    move-result-wide v11

    invoke-virtual {v6}, Landroid/media/session/PlaybackState;->getPlaybackSpeed()F

    move-result v13

    .line 476
    invoke-virtual {v6}, Landroid/media/session/PlaybackState;->getState()I

    move-result v0

    const/4 v6, 0x3

    if-ne v0, v6, :cond_45

    move v14, v2

    goto :goto_46

    :cond_45
    move v14, v3

    :goto_46
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v15

    .line 475
    invoke-static/range {v9 .. v18}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaMath;->position(JJFZJJ)J

    move-result-wide v6
    :try_end_4e
    .catchall {:try_start_30 .. :try_end_4e} :catchall_4f

    goto :goto_52

    .line 478
    :catchall_4f
    move-exception v0

    goto :goto_58

    .line 474
    :cond_51
    move-wide v6, v4

    .line 479
    :goto_52
    move-wide/from16 v8, v17

    goto :goto_5b

    .line 478
    :catchall_55
    move-exception v0

    move-wide/from16 v17, v4

    :goto_58
    move-wide v6, v4

    move-wide/from16 v8, v17

    .line 480
    :goto_5b
    invoke-direct {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;->owner()Landroid/os/UserHandle;

    move-result-object v0

    if-nez v0, :cond_62

    return-void

    .line 481
    :cond_62
    iget-object v0, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;->seek:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page$Seek;

    iput-wide v8, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page$Seek;->duration:J

    .line 482
    iget-object v0, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;->seek:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page$Seek;

    invoke-static {v6, v7, v8, v9}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaMath;->fraction(JJ)F

    move-result v10

    iput v10, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page$Seek;->fraction:F

    .line 483
    cmp-long v0, v8, v4

    if-lez v0, :cond_73

    goto :goto_74

    :cond_73
    move v2, v3

    .line 484
    :goto_74
    iget-object v0, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;->elapsed:Landroid/widget/TextView;

    const-string v4, ""

    if-eqz v2, :cond_7f

    invoke-static {v6, v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaMath;->clock(J)Ljava/lang/String;

    move-result-object v5

    goto :goto_80

    :cond_7f
    move-object v5, v4

    :goto_80
    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 485
    iget-object v0, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;->total:Landroid/widget/TextView;

    if-eqz v2, :cond_8b

    invoke-static {v8, v9}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaMath;->clock(J)Ljava/lang/String;

    move-result-object v4

    :cond_8b
    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 486
    iget-object v0, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;->seek:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page$Seek;

    if-eqz v2, :cond_93

    goto :goto_94

    :cond_93
    const/4 v3, 0x4

    :goto_94
    invoke-virtual {v0, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page$Seek;->setVisibility(I)V

    .line 487
    iget-object v0, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page;->seek:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page$Seek;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page$Seek;->invalidate()V

    .line 488
    return-void

    .line 468
    :cond_9d
    :goto_9d
    return-void
.end method
