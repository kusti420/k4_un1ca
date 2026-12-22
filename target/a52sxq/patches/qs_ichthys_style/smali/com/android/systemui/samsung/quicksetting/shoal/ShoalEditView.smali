.class final Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;
.super Landroid/widget/FrameLayout;
.source "ShoalEditView.java"

# interfaces
.implements Lcom/android/systemui/qs/QSHost$Callback;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;,
        Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs;,
        Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Pager;,
        Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;,
        Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;,
        Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;,
        Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Options;,
        Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Stepper;,
        Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tray;,
        Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Drag;,
        Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Page;,
        Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ControlPair;,
        Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$SectionLabel;,
        Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$GlyphView;,
        Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$IconRing;,
        Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CappedScroll;
    }
.end annotation


# static fields
.field static final ADD:I = 0x1

.field static final MOVE:I = 0x0

.field private static final S_COLLAPSED_COUNT:Ljava/lang/String; = "%1$d/%2$d"

.field private static final T_BIG:I = 0x0

.field private static final T_CIRCLE:I = 0x1

.field private static final T_JUNCTION:I = 0x3

.field private static final T_TRAY:I = 0x2


# instance fields
.field private awaitingOrder:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final back:Landroid/window/OnBackInvokedCallback;

.field private backDispatcher:Landroid/window/OnBackInvokedDispatcher;

.field private final bySpec:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$Tile;",
            ">;"
        }
    .end annotation
.end field

.field private childrenCancelled:Z

.field private final collapsed:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;

.field private final column:Landroid/widget/LinearLayout;

.field private columns:I

.field private final density:F

.field private final done:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pill;

.field private drag:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Drag;

.field private final expanded:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;

.field private expandedSpecs:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final history:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditHistory;

.field final host:Lcom/android/systemui/qs/QSHost;

.field private insetBottom:I

.field private insetTop:I

.field private lastHeight:I

.field private lastWindowTop:I

.field private lastX:F

.field private lastY:F

.field private layoutLoaded:Z

.field private final layoutUser:Landroid/content/Context;

.field private final main:Landroid/os/Handler;

.field private observer:Landroid/database/ContentObserver;

.field private final owner:I

.field private final pager:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Pager;

.field pal:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;

.field final panel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

.field private final pendingTimeout:Ljava/lang/Runnable;

.field private refreshPosted:Z

.field private released:Z

.field private final reset:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pill;

.field private resetDialog:Landroid/app/AlertDialog;

.field private rows:I

.field private final shadowPaint:Landroid/graphics/Paint;

.field private shownFontScale:F

.field private shownLocale:Ljava/util/Locale;

.field private final source:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles;

.field private strings:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;

.field private final tabs:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs;

.field private tiles:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$Tile;",
            ">;"
        }
    .end annotation
.end field

.field private final title:Landroid/widget/TextView;

.field private final topBar:Landroid/widget/LinearLayout;

.field private final undo:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$RoundButton;

.field private undoQueued:Z


# direct methods
.method public static synthetic $r8$lambda$BOZ8Ug0y8X_Xx2fz8owi6lrN4PU(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;)V
    .registers 1

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->onBack()V

    return-void
.end method

.method public static synthetic $r8$lambda$zzxM29ZkeoY5x06yjQ4jZtwwoe8(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;)V
    .registers 1

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->refreshSoon()V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetbySpec(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;)Ljava/util/HashMap;
    .registers 1

    iget-object p0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->bySpec:Ljava/util/HashMap;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetcolumns(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;)I
    .registers 1

    iget p0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->columns:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetdensity(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;)F
    .registers 1

    iget p0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->density:F

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetdrag(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Drag;
    .registers 1

    iget-object p0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->drag:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Drag;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetexpandedSpecs(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;)Ljava/util/List;
    .registers 1

    iget-object p0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->expandedSpecs:Ljava/util/List;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgethistory(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditHistory;
    .registers 1

    iget-object p0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->history:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditHistory;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetrows(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;)I
    .registers 1

    iget p0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->rows:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetstrings(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;
    .registers 1

    iget-object p0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->strings:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgettabs(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs;
    .registers 1

    iget-object p0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->tabs:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgettiles(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;)Ljava/util/List;
    .registers 1

    iget-object p0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->tiles:Ljava/util/List;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mhintText(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;Landroid/content/Context;)Landroid/widget/TextView;
    .registers 2

    invoke-direct {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->hintText(Landroid/content/Context;)Landroid/widget/TextView;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mpx(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;F)I
    .registers 2

    invoke-direct {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->px(F)I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mrefreshSoon(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;)V
    .registers 1

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->refreshSoon()V

    return-void
.end method

.method static bridge synthetic -$$Nest$msaveShape(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;ZI)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->saveShape(ZI)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smfmt(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    .registers 2

    invoke-static {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->fmt(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method constructor <init>(Landroid/content/Context;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;Lcom/android/systemui/qs/QSHost;I)V
    .registers 23

    .line 181
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move/from16 v4, p4

    invoke-virtual {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-direct {v0, v5}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 104
    new-instance v5, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;

    const/4 v6, 0x0

    invoke-direct {v5, v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView-IA;)V

    iput-object v5, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->strings:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;

    .line 113
    new-instance v5, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v7

    invoke-direct {v5, v7}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v5, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->main:Landroid/os/Handler;

    .line 117
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    iput-object v5, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->tiles:Ljava/util/List;

    .line 118
    new-instance v5, Ljava/util/HashMap;

    invoke-direct {v5}, Ljava/util/HashMap;-><init>()V

    iput-object v5, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->bySpec:Ljava/util/HashMap;

    .line 120
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    iput-object v5, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->expandedSpecs:Ljava/util/List;

    .line 125
    new-instance v5, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditHistory;

    invoke-direct {v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditHistory;-><init>()V

    iput-object v5, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->history:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditHistory;

    .line 130
    new-instance v5, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$$ExternalSyntheticLambda5;

    invoke-direct {v5, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$$ExternalSyntheticLambda5;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;)V

    iput-object v5, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->pendingTimeout:Ljava/lang/Runnable;

    .line 136
    const/4 v5, 0x7

    iput v5, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->columns:I

    const/4 v5, 0x1

    iput v5, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->rows:I

    .line 178
    new-instance v7, Landroid/graphics/Paint;

    const/4 v8, 0x2

    invoke-direct {v7, v8}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v7, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->shadowPaint:Landroid/graphics/Paint;

    .line 509
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v7

    iput-object v7, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->shownLocale:Ljava/util/Locale;

    .line 583
    new-instance v7, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$$ExternalSyntheticLambda6;

    invoke-direct {v7, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$$ExternalSyntheticLambda6;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;)V

    iput-object v7, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->back:Landroid/window/OnBackInvokedCallback;

    .line 622
    const/high16 v7, -0x80000000

    iput v7, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->lastWindowTop:I

    const/4 v7, -0x1

    iput v7, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->lastHeight:I

    .line 182
    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->getContext()Landroid/content/Context;

    move-result-object v9

    .line 183
    iput-object v1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->layoutUser:Landroid/content/Context;

    .line 184
    iput-object v2, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->panel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    .line 185
    iput-object v3, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->host:Lcom/android/systemui/qs/QSHost;

    .line 186
    iput v4, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->owner:I

    .line 187
    invoke-virtual {v9}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v8

    invoke-virtual {v8}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v8

    iget v8, v8, Landroid/util/DisplayMetrics;->density:F

    iput v8, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->density:F

    .line 188
    invoke-static {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;->of(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;

    move-result-object v8

    iput-object v8, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->pal:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;

    .line 189
    invoke-virtual {v9}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v8

    invoke-virtual {v8}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v8

    iget v8, v8, Landroid/content/res/Configuration;->fontScale:F

    iput v8, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->shownFontScale:F

    .line 190
    new-instance v8, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles;

    invoke-direct {v8, v1, v3, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles;-><init>(Landroid/content/Context;Lcom/android/systemui/qs/QSHost;I)V

    iput-object v8, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->source:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles;

    .line 191
    invoke-virtual {v0, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->setClickable(Z)V

    .line 192
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->setFocusable(Z)V

    .line 193
    invoke-virtual {v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->setWillNotDraw(Z)V

    .line 195
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v9}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v3, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->column:Landroid/widget/LinearLayout;

    .line 196
    iget-object v3, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->column:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 197
    iget-object v3, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->column:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->setClipChildren(Z)V

    .line 198
    const/high16 v3, 0x41800000    # 16.0f

    invoke-direct {v0, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->px(F)I

    move-result v4

    .line 199
    iget-object v8, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->column:Landroid/widget/LinearLayout;

    invoke-virtual {v8, v4, v1, v4, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 200
    iget-object v8, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->column:Landroid/widget/LinearLayout;

    new-instance v10, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v10, v7, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v8, v10}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 203
    new-instance v8, Landroid/widget/LinearLayout;

    invoke-direct {v8, v9}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v8, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->topBar:Landroid/widget/LinearLayout;

    .line 204
    iget-object v8, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->topBar:Landroid/widget/LinearLayout;

    invoke-virtual {v8, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 205
    iget-object v8, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->topBar:Landroid/widget/LinearLayout;

    const/16 v10, 0x10

    invoke-virtual {v8, v10}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 206
    new-instance v8, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pill;

    iget-object v10, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->strings:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;

    iget-object v10, v10, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;->done:Ljava/lang/String;

    iget-object v12, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->pal:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;

    const/high16 v13, 0x41800000    # 16.0f

    const/16 v14, 0x258

    const/4 v11, 0x0

    invoke-direct/range {v8 .. v14}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pill;-><init>(Landroid/content/Context;Ljava/lang/String;ILcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;FI)V

    iput-object v8, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->done:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pill;

    .line 207
    iget-object v8, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->done:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pill;

    new-instance v10, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$$ExternalSyntheticLambda7;

    invoke-direct {v10, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$$ExternalSyntheticLambda7;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    invoke-virtual {v8, v10}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pill;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 208
    iget-object v2, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->topBar:Landroid/widget/LinearLayout;

    iget-object v8, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->done:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pill;

    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    .line 209
    const/high16 v15, 0x42100000    # 36.0f

    invoke-direct {v0, v15}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->px(F)I

    move-result v11

    const/4 v12, -0x2

    invoke-direct {v10, v12, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 208
    invoke-virtual {v2, v8, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 210
    const/16 v2, 0x258

    invoke-static {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts;->display(I)Landroid/graphics/Typeface;

    move-result-object v2

    iget-object v8, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->pal:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;

    iget v8, v8, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;->onTileOff:I

    invoke-static {v9, v2, v3, v8, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts;->text(Landroid/content/Context;Landroid/graphics/Typeface;FII)Landroid/widget/TextView;

    move-result-object v2

    iput-object v2, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->title:Landroid/widget/TextView;

    .line 211
    iget-object v2, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->title:Landroid/widget/TextView;

    const-string v3, "Edit tiles"

    invoke-static {v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v8, "qs_edit_tiles"

    invoke-static {v9, v8, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts;->str(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 212
    iget-object v2, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->title:Landroid/widget/TextView;

    const/high16 v3, 0x40c00000    # 6.0f

    invoke-direct {v0, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->px(F)I

    move-result v8

    invoke-virtual {v2, v8, v1, v1, v1}, Landroid/widget/TextView;->setPaddingRelative(IIII)V

    .line 213
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-direct {v2, v1, v12, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 214
    const/high16 v10, 0x41000000    # 8.0f

    invoke-direct {v0, v10}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->px(F)I

    move-result v11

    invoke-virtual {v2, v11}, Landroid/widget/LinearLayout$LayoutParams;->setMarginStart(I)V

    .line 215
    iget-object v11, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->topBar:Landroid/widget/LinearLayout;

    iget-object v13, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->title:Landroid/widget/TextView;

    invoke-virtual {v11, v13, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 216
    new-instance v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$RoundButton;

    const-string v11, "Undo"

    invoke-static {v11}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    const-string v13, "undo"

    invoke-direct {v0, v13, v11}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->androidString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    iget-object v13, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->pal:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;

    const/4 v14, 0x4

    invoke-direct {v2, v9, v14, v11, v13}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$RoundButton;-><init>(Landroid/content/Context;ILjava/lang/String;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;)V

    iput-object v2, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->undo:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$RoundButton;

    .line 217
    iget-object v2, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->undo:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$RoundButton;

    new-instance v11, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$$ExternalSyntheticLambda8;

    invoke-direct {v11, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$$ExternalSyntheticLambda8;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;)V

    invoke-virtual {v2, v11}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$RoundButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 218
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v15}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->px(F)I

    move-result v11

    invoke-direct {v0, v15}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->px(F)I

    move-result v13

    invoke-direct {v2, v11, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 219
    invoke-direct {v0, v10}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->px(F)I

    move-result v11

    invoke-virtual {v2, v11}, Landroid/widget/LinearLayout$LayoutParams;->setMarginStart(I)V

    .line 220
    iget-object v11, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->topBar:Landroid/widget/LinearLayout;

    iget-object v13, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->undo:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$RoundButton;

    invoke-virtual {v11, v13, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 221
    move v2, v8

    new-instance v8, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pill;

    const-string v11, "Reset"

    invoke-static {v11}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    const-string v13, "reset"

    invoke-direct {v0, v13, v11}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->androidString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    move v13, v12

    iget-object v12, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->pal:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;

    move v14, v13

    const/high16 v13, 0x41600000    # 14.0f

    move/from16 v16, v14

    const/16 v14, 0x1f4

    move/from16 v17, v10

    move-object v10, v11

    const/4 v11, 0x2

    move v6, v2

    move/from16 v2, v16

    move/from16 v1, v17

    invoke-direct/range {v8 .. v14}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pill;-><init>(Landroid/content/Context;Ljava/lang/String;ILcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;FI)V

    iput-object v8, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->reset:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pill;

    .line 223
    iget-object v8, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->reset:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pill;

    new-instance v10, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$$ExternalSyntheticLambda9;

    invoke-direct {v10, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$$ExternalSyntheticLambda9;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;)V

    invoke-virtual {v8, v10}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pill;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 224
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    .line 225
    invoke-direct {v0, v15}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->px(F)I

    move-result v10

    invoke-direct {v8, v2, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 226
    invoke-direct {v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->px(F)I

    move-result v1

    invoke-virtual {v8, v1}, Landroid/widget/LinearLayout$LayoutParams;->setMarginStart(I)V

    .line 227
    iget-object v1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->topBar:Landroid/widget/LinearLayout;

    iget-object v2, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->reset:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pill;

    invoke-virtual {v1, v2, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 228
    iget-object v1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->column:Landroid/widget/LinearLayout;

    iget-object v2, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->topBar:Landroid/widget/LinearLayout;

    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    .line 229
    const/high16 v10, 0x42600000    # 56.0f

    invoke-direct {v0, v10}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->px(F)I

    move-result v10

    invoke-direct {v8, v7, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 228
    invoke-virtual {v1, v2, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 232
    new-instance v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs;

    invoke-direct {v1, v0, v9}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;Landroid/content/Context;)V

    iput-object v1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->tabs:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs;

    .line 233
    iget-object v1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->column:Landroid/widget/LinearLayout;

    iget-object v2, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->tabs:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs;

    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    .line 234
    const/high16 v10, 0x42080000    # 34.0f

    invoke-direct {v0, v10}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->px(F)I

    move-result v10

    invoke-direct {v8, v7, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 233
    invoke-virtual {v1, v2, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 235
    new-instance v1, Landroid/view/View;

    invoke-direct {v1, v9}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 236
    iget-object v2, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->column:Landroid/widget/LinearLayout;

    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->px(F)I

    move-result v3

    invoke-direct {v8, v5, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v1, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 239
    new-instance v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Pager;

    invoke-direct {v1, v0, v9}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Pager;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;Landroid/content/Context;)V

    iput-object v1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->pager:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Pager;

    .line 240
    new-instance v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;

    invoke-direct {v1, v0, v9}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;Landroid/content/Context;)V

    iput-object v1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->expanded:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;

    .line 241
    new-instance v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;

    invoke-direct {v1, v0, v9}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;Landroid/content/Context;)V

    iput-object v1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->collapsed:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;

    .line 242
    iget-object v1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->pager:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Pager;

    iget-object v2, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->expanded:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;

    invoke-virtual {v1, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Pager;->addView(Landroid/view/View;)V

    .line 243
    iget-object v1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->pager:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Pager;

    iget-object v2, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->collapsed:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;

    invoke-virtual {v1, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Pager;->addView(Landroid/view/View;)V

    .line 244
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, 0x0

    invoke-direct {v1, v7, v2, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 245
    neg-int v2, v4

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout$LayoutParams;->setMarginStart(I)V

    .line 246
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout$LayoutParams;->setMarginEnd(I)V

    .line 247
    iget-object v2, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->column:Landroid/widget/LinearLayout;

    iget-object v3, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->pager:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Pager;

    invoke-virtual {v2, v3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 248
    iget-object v1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->tabs:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs;

    new-instance v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$$ExternalSyntheticLambda10;

    invoke-direct {v2, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$$ExternalSyntheticLambda10;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;)V

    iput-object v2, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs;->onPage:Ljava/util/function/IntConsumer;

    .line 250
    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->restyle()V

    .line 251
    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->applyInsets(Landroid/view/WindowInsets;)V

    .line 252
    return-void
.end method

.method private androidString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 6

    .line 264
    :try_start_0
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "string"

    const-string v2, "android"

    invoke-virtual {v0, p1, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 265
    if-eqz p1, :cond_17

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1
    :try_end_16
    .catchall {:try_start_0 .. :try_end_16} :catchall_18

    return-object p1

    .line 267
    :cond_17
    goto :goto_19

    .line 266
    :catchall_18
    move-exception p1

    .line 268
    :goto_19
    return-object p2
.end method

.method private applyInsets(Landroid/view/WindowInsets;)V
    .registers 8

    .line 645
    if-nez p1, :cond_6

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->getRootWindowInsets()Landroid/view/WindowInsets;

    move-result-object p1

    .line 646
    :cond_6
    nop

    .line 647
    const/4 v0, 0x0

    if-eqz p1, :cond_1f

    .line 648
    invoke-static {}, Landroid/view/WindowInsets$Type;->statusBars()I

    move-result v1

    invoke-virtual {p1, v1}, Landroid/view/WindowInsets;->getInsetsIgnoringVisibility(I)Landroid/graphics/Insets;

    move-result-object v1

    .line 649
    invoke-static {}, Landroid/view/WindowInsets$Type;->navigationBars()I

    move-result v2

    invoke-virtual {p1, v2}, Landroid/view/WindowInsets;->getInsetsIgnoringVisibility(I)Landroid/graphics/Insets;

    move-result-object p1

    .line 650
    iget v1, v1, Landroid/graphics/Insets;->top:I

    .line 651
    iget p1, p1, Landroid/graphics/Insets;->bottom:I

    goto :goto_21

    .line 647
    :cond_1f
    move p1, v0

    move v1, p1

    .line 653
    :goto_21
    if-nez v1, :cond_3b

    .line 654
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const-string v3, "dimen"

    const-string v4, "android"

    const-string v5, "status_bar_height"

    invoke-virtual {v2, v5, v3, v4}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    .line 655
    if-eqz v2, :cond_3b

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    .line 659
    :cond_3b
    invoke-static {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->windowTop(Landroid/view/View;)I

    move-result v2

    invoke-static {v1, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalLayout;->insetOverlap(II)I

    move-result v1

    .line 660
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->getHeight()I

    move-result v2

    if-lez v2, :cond_6c

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->getRootView()Landroid/view/View;

    move-result-object v2

    if-eqz v2, :cond_6c

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->getRootView()Landroid/view/View;

    move-result-object v2

    if-eq v2, p0, :cond_6c

    .line 661
    nop

    .line 662
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->getRootView()Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/View;->getHeight()I

    move-result v2

    invoke-static {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->windowTop(Landroid/view/View;)I

    move-result v3

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->getHeight()I

    move-result v4

    add-int/2addr v3, v4

    sub-int/2addr v2, v3

    .line 661
    invoke-static {p1, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalLayout;->insetOverlap(II)I

    move-result p1

    .line 665
    :cond_6c
    iget v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->insetTop:I

    if-ne v1, v2, :cond_74

    iget v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->insetBottom:I

    if-eq p1, v2, :cond_97

    .line 666
    :cond_74
    iput v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->insetTop:I

    .line 667
    iput p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->insetBottom:I

    .line 668
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->column:Landroid/widget/LinearLayout;

    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->column:Landroid/widget/LinearLayout;

    invoke-virtual {v3}, Landroid/widget/LinearLayout;->getPaddingLeft()I

    move-result v3

    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->column:Landroid/widget/LinearLayout;

    invoke-virtual {v4}, Landroid/widget/LinearLayout;->getPaddingRight()I

    move-result v4

    invoke-virtual {v2, v3, v1, v4, v0}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 669
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->expanded:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;

    iget-object v1, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->tray:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tray;

    invoke-virtual {v1, v0, v0, v0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tray;->setPadding(IIII)V

    .line 670
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->collapsed:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;

    iget-object v1, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->tray:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tray;

    invoke-virtual {v1, v0, v0, v0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tray;->setPadding(IIII)V

    .line 672
    :cond_97
    return-void
.end method

.method private awaitStores(Z)V
    .registers 5

    .line 411
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->pendingTimeout:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 412
    if-eqz p1, :cond_12

    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->main:Landroid/os/Handler;

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->pendingTimeout:Ljava/lang/Runnable;

    const-wide/16 v1, 0x5dc

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 413
    :cond_12
    return-void
.end method

.method private beforeEdit()Ljava/util/List;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 390
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->released:Z

    const/4 v1, 0x0

    if-nez v0, :cond_2a

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->layoutUser:Landroid/content/Context;

    iget v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->owner:I

    invoke-static {v0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditor;->canEdit(Landroid/content/Context;I)Z

    move-result v0

    if-nez v0, :cond_10

    goto :goto_2a

    .line 391
    :cond_10
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->layoutLoaded:Z

    if-eqz v0, :cond_26

    .line 393
    :try_start_14
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->host:Lcom/android/systemui/qs/QSHost;

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileStore;->editorSpecs(Lcom/android/systemui/qs/QSHost;)Ljava/util/List;

    move-result-object v0
    :try_end_1a
    .catchall {:try_start_14 .. :try_end_1a} :catchall_1b

    return-object v0

    .line 394
    :catchall_1b
    move-exception v0

    .line 395
    const/4 v2, 0x0

    iput-boolean v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->layoutLoaded:Z

    .line 396
    const-string v2, "ShoalQs"

    const-string v3, "editor: tile list unavailable"

    invoke-static {v2, v3, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 399
    :cond_26
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->refreshSoon()V

    .line 400
    return-object v1

    .line 390
    :cond_2a
    :goto_2a
    return-object v1
.end method

.method private dropBack()V
    .registers 3

    .line 599
    :try_start_0
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->backDispatcher:Landroid/window/OnBackInvokedDispatcher;

    if-eqz v0, :cond_b

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->backDispatcher:Landroid/window/OnBackInvokedDispatcher;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->back:Landroid/window/OnBackInvokedCallback;

    invoke-interface {v0, v1}, Landroid/window/OnBackInvokedDispatcher;->unregisterOnBackInvokedCallback(Landroid/window/OnBackInvokedCallback;)V
    :try_end_b
    .catchall {:try_start_0 .. :try_end_b} :catchall_c

    .line 601
    :cond_b
    goto :goto_d

    .line 600
    :catchall_c
    move-exception v0

    .line 602
    :goto_d
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->backDispatcher:Landroid/window/OnBackInvokedDispatcher;

    .line 603
    return-void
.end method

.method private endDrag(Z)V
    .registers 3

    .line 750
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->drag:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Drag;

    .line 751
    if-nez v0, :cond_5

    return-void

    .line 752
    :cond_5
    if-eqz p1, :cond_c

    iget-object p1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Drag;->page:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Page;

    invoke-virtual {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Page;->drop()V

    .line 753
    :cond_c
    const/4 p1, 0x0

    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->drag:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Drag;

    .line 754
    iget-object p1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Drag;->page:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Page;

    invoke-virtual {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Page;->dragEnded()V

    .line 755
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->render()V

    .line 756
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->invalidate()V

    .line 757
    return-void
.end method

.method private static varargs fmt(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    .registers 3

    .line 259
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    invoke-static {v0, p0, p1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private hintText(Landroid/content/Context;)Landroid/widget/TextView;
    .registers 6

    .line 1754
    const/16 v0, 0x190

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts;->mono(I)Landroid/graphics/Typeface;

    move-result-object v0

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->pal:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;

    iget v1, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;->muted:I

    const/16 v2, 0x14

    const/high16 v3, 0x41380000    # 11.5f

    invoke-static {p1, v0, v3, v1, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts;->text(Landroid/content/Context;Landroid/graphics/Typeface;FII)Landroid/widget/TextView;

    move-result-object p1

    .line 1755
    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 1756
    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 1757
    const/high16 v0, 0x41880000    # 17.0f

    invoke-static {p1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts;->lineHeight(Landroid/widget/TextView;F)V

    .line 1758
    return-object p1
.end method

.method static synthetic lambda$new$1(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;Landroid/view/View;)V
    .registers 2

    .line 207
    invoke-static {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditor;->close(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    return-void
.end method

.method private moveDrag(FF)V
    .registers 4

    .line 742
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->drag:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Drag;

    if-nez v0, :cond_5

    return-void

    .line 743
    :cond_5
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->drag:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Drag;

    iput p1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Drag;->x:F

    .line 744
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->drag:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Drag;

    iput p2, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Drag;->y:F

    .line 745
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->drag:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Drag;

    iget-object v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Drag;->page:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Page;

    invoke-virtual {v0, p1, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Page;->hover(FF)V

    .line 746
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->invalidate()V

    .line 747
    return-void
.end method

.method private onBack()V
    .registers 4

    .line 587
    :try_start_0
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->resetDialog:Landroid/app/AlertDialog;

    if-eqz v0, :cond_a

    .line 588
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->resetDialog:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->dismiss()V

    .line 589
    return-void

    .line 591
    :cond_a
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->released:Z

    if-nez v0, :cond_13

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->panel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditor;->close(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V
    :try_end_13
    .catchall {:try_start_0 .. :try_end_13} :catchall_14

    .line 594
    :cond_13
    goto :goto_1c

    .line 592
    :catchall_14
    move-exception v0

    .line 593
    const-string v1, "ShoalQs"

    const-string v2, "editor: back"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 595
    :goto_1c
    return-void
.end method

.method private px(F)I
    .registers 3

    .line 255
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->density:F

    mul-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    return p1
.end method

.method private refresh()V
    .registers 10

    .line 350
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->released:Z

    if-eqz v0, :cond_5

    return-void

    .line 351
    :cond_5
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->layoutUser:Landroid/content/Context;

    iget v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->owner:I

    invoke-static {v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditor;->canEdit(Landroid/content/Context;I)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_13

    .line 352
    iput-boolean v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->undoQueued:Z

    .line 353
    return-void

    .line 355
    :cond_13
    iput-boolean v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->layoutLoaded:Z

    .line 360
    :try_start_15
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->host:Lcom/android/systemui/qs/QSHost;

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileStore;->editorSpecs(Lcom/android/systemui/qs/QSHost;)Ljava/util/List;

    move-result-object v0

    .line 361
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->layoutUser:Landroid/content/Context;

    .line 362
    invoke-virtual {v2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    .line 363
    iget v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->owner:I

    const-string v5, "k4_shoal_big_tiles"

    invoke-static {v3, v4, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileStore;->readChecked(Landroid/content/ContentResolver;ILjava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 364
    iget v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->owner:I

    const-string v6, "k4_shoal_junctions"

    invoke-static {v3, v5, v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileStore;->readChecked(Landroid/content/ContentResolver;ILjava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 365
    iget v6, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->owner:I

    const-string v7, "k4_shoal_quick_tiles"

    invoke-static {v3, v6, v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileStore;->readChecked(Landroid/content/ContentResolver;ILjava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 366
    iget v7, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->owner:I

    const-string v8, "k4_shoal_quick_only_tiles"

    invoke-static {v3, v7, v8}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileStore;->readChecked(Landroid/content/ContentResolver;ILjava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 367
    invoke-static {v0, v4, v5, v6, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->decode(Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;

    move-result-object v4

    .line 368
    invoke-static {v0, v3, v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileRules;->expandedSpecs(Ljava/util/List;Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;

    move-result-object v3

    iput-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->expandedSpecs:Ljava/util/List;

    .line 369
    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->source:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles;

    invoke-virtual {v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles;->all()Ljava/util/List;

    move-result-object v3

    iput-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->tiles:Ljava/util/List;

    .line 370
    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->bySpec:Ljava/util/HashMap;

    invoke-virtual {v3}, Ljava/util/HashMap;->clear()V

    .line 371
    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->tiles:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_5e
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_72

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$Tile;

    iget-object v6, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->bySpec:Ljava/util/HashMap;

    iget-object v7, v5, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$Tile;->spec:Ljava/lang/String;

    invoke-virtual {v6, v7, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_5e

    .line 372
    :cond_72
    invoke-static {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileStore;->quickColumns(Landroid/content/Context;)I

    move-result v3

    iput v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->columns:I

    .line 373
    invoke-static {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileStore;->quickRows(Landroid/content/Context;)I

    move-result v2

    iput v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->rows:I

    .line 374
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->awaitingOrder:Ljava/util/List;

    invoke-interface {v0, v2}, Ljava/util/List;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_89

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->awaitingOrder:Ljava/util/List;

    .line 375
    :cond_89
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->history:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditHistory;

    invoke-virtual {v0, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditHistory;->stored(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;)Z

    move-result v0

    const/4 v2, 0x1

    if-nez v0, :cond_99

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->awaitingOrder:Ljava/util/List;

    if-eqz v0, :cond_97

    goto :goto_99

    :cond_97
    move v0, v1

    goto :goto_9a

    :cond_99
    :goto_99
    move v0, v2

    :goto_9a
    invoke-direct {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->awaitStores(Z)V

    .line 376
    iput-boolean v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->layoutLoaded:Z
    :try_end_9f
    .catchall {:try_start_15 .. :try_end_9f} :catchall_a0

    .line 379
    goto :goto_a8

    .line 377
    :catchall_a0
    move-exception v0

    .line 378
    const-string v2, "ShoalQs"

    const-string v3, "editor: refresh"

    invoke-static {v2, v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 380
    :goto_a8
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->layoutLoaded:Z

    if-eqz v0, :cond_ba

    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->undoQueued:Z

    if-eqz v0, :cond_ba

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->awaitingOrder:Ljava/util/List;

    if-nez v0, :cond_ba

    .line 381
    iput-boolean v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->undoQueued:Z

    .line 382
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->undo()V

    .line 383
    return-void

    .line 385
    :cond_ba
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->render()V

    .line 386
    return-void
.end method

.method private refreshSoon()V
    .registers 3

    .line 336
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    if-eq v0, v1, :cond_15

    .line 337
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->main:Landroid/os/Handler;

    new-instance v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$$ExternalSyntheticLambda0;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 338
    return-void

    .line 340
    :cond_15
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->released:Z

    if-nez v0, :cond_2c

    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->refreshPosted:Z

    if-eqz v0, :cond_1e

    goto :goto_2c

    .line 341
    :cond_1e
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->refreshPosted:Z

    .line 342
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->main:Landroid/os/Handler;

    new-instance v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$$ExternalSyntheticLambda1;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 346
    return-void

    .line 340
    :cond_2c
    :goto_2c
    return-void
.end method

.method private render()V
    .registers 3

    .line 677
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->released:Z

    if-eqz v0, :cond_5

    return-void

    .line 678
    :cond_5
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->undo:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$RoundButton;

    iget-boolean v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->undoQueued:Z

    if-nez v1, :cond_15

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->history:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditHistory;

    invoke-virtual {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditHistory;->canUndo()Z

    move-result v1

    if-eqz v1, :cond_15

    const/4 v1, 0x1

    goto :goto_16

    :cond_15
    const/4 v1, 0x0

    :goto_16
    invoke-virtual {v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$RoundButton;->setEnabled(Z)V

    .line 679
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->expanded:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->render()V

    .line 680
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->collapsed:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->render()V

    .line 681
    return-void
.end method

.method private saveLayout(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;Ljava/util/List;)Z
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)Z"
        }
    .end annotation

    .line 438
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->layoutUser:Landroid/content/Context;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->host:Lcom/android/systemui/qs/QSHost;

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->source:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles;

    invoke-virtual {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles;->allowedSpecs()Ljava/util/ArrayList;

    move-result-object v2

    invoke-static {v0, v1, p1, v2, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileStore;->write(Landroid/content/Context;Lcom/android/systemui/qs/QSHost;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;Ljava/util/Collection;Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    .line 439
    const/4 v0, 0x0

    if-nez p1, :cond_15

    .line 440
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->refresh()V

    .line 441
    return v0

    .line 443
    :cond_15
    invoke-interface {p1, p2}, Ljava/util/List;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_1c

    const/4 p1, 0x0

    :cond_1c
    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->awaitingOrder:Ljava/util/List;

    .line 444
    iput-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->undoQueued:Z

    .line 445
    const/4 p1, 0x1

    return p1
.end method

.method private saveShape(ZI)V
    .registers 5

    .line 404
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->released:Z

    if-nez v0, :cond_1d

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->layoutUser:Landroid/content/Context;

    iget v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->owner:I

    invoke-static {v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditor;->canEdit(Landroid/content/Context;I)Z

    move-result v0

    if-nez v0, :cond_f

    goto :goto_1d

    .line 405
    :cond_f
    if-eqz p1, :cond_17

    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->layoutUser:Landroid/content/Context;

    invoke-static {p1, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileStore;->setQuickColumns(Landroid/content/Context;I)V

    goto :goto_1c

    .line 406
    :cond_17
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->layoutUser:Landroid/content/Context;

    invoke-static {p1, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileStore;->setQuickRows(Landroid/content/Context;I)V

    .line 407
    :goto_1c
    return-void

    .line 404
    :cond_1d
    :goto_1d
    return-void
.end method

.method private showResetDialog()V
    .registers 6

    .line 472
    :try_start_0
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->resetDialog:Landroid/app/AlertDialog;

    if-eqz v0, :cond_9

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->resetDialog:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->dismiss()V

    .line 473
    :cond_9
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 474
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v2, "Theme.SystemUI.Dialog"

    const-string v3, "style"

    const-string v4, "com.android.systemui"

    invoke-virtual {v1, v2, v3, v4}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    .line 475
    if-eqz v1, :cond_23

    new-instance v2, Landroid/view/ContextThemeWrapper;

    invoke-direct {v2, v0, v1}, Landroid/view/ContextThemeWrapper;-><init>(Landroid/content/Context;I)V

    goto :goto_24

    :cond_23
    move-object v2, v0

    .line 476
    :goto_24
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v2, "qs_edit_mode_reset_dialog_title"

    const-string v3, "Reset all tiles?"

    .line 477
    invoke-static {v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v2, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts;->str(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    const-string v2, "qs_edit_mode_reset_dialog_content"

    const-string v3, "All Quick Settings tiles will reset to the device\u2019s original settings"

    .line 479
    invoke-static {v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 478
    invoke-static {v0, v2, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts;->str(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$$ExternalSyntheticLambda3;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;)V

    .line 480
    const v2, 0x104000a

    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 494
    const/high16 v1, 0x1040000

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 495
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    .line 496
    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/android/systemui/statusbar/phone/SystemUIDialog;->applyFlags(Landroid/app/AlertDialog;Z)V

    .line 497
    new-instance v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$$ExternalSyntheticLambda4;

    invoke-direct {v1, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$$ExternalSyntheticLambda4;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;)V

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 500
    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->resetDialog:Landroid/app/AlertDialog;

    .line 501
    invoke-virtual {v0}, Landroid/app/AlertDialog;->show()V
    :try_end_71
    .catchall {:try_start_0 .. :try_end_71} :catchall_72

    .line 504
    goto :goto_7a

    .line 502
    :catchall_72
    move-exception v0

    .line 503
    const-string v1, "ShoalQs"

    const-string v2, "editor: reset dialog"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 505
    :goto_7a
    return-void
.end method

.method private undo()V
    .registers 5

    .line 450
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->beforeEdit()Ljava/util/List;

    move-result-object v0

    .line 451
    if-nez v0, :cond_7

    return-void

    .line 452
    :cond_7
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->history:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditHistory;

    invoke-virtual {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditHistory;->peekUndo()Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;

    move-result-object v1

    .line 453
    if-nez v1, :cond_10

    return-void

    .line 454
    :cond_10
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->awaitingOrder:Ljava/util/List;

    const/4 v3, 0x1

    if-eqz v2, :cond_23

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->awaitingOrder:Ljava/util/List;

    invoke-interface {v2, v0}, Ljava/util/List;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_23

    .line 455
    iput-boolean v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->undoQueued:Z

    .line 456
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->render()V

    .line 457
    return-void

    .line 459
    :cond_23
    invoke-direct {p0, v1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->saveLayout(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;Ljava/util/List;)Z

    move-result v0

    if-nez v0, :cond_2a

    return-void

    .line 460
    :cond_2a
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->history:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditHistory;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditHistory;->undo()Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;

    .line 461
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->history:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditHistory;

    iget-object v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditHistory;->pending:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;

    if-nez v0, :cond_3b

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->awaitingOrder:Ljava/util/List;

    if-eqz v0, :cond_3a

    goto :goto_3b

    :cond_3a
    const/4 v3, 0x0

    :cond_3b
    :goto_3b
    invoke-direct {p0, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->awaitStores(Z)V

    .line 462
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->render()V

    .line 463
    return-void
.end method


# virtual methods
.method beginDrag(Landroid/view/View;Ljava/lang/String;ILcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Page;)V
    .registers 18

    .line 718
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->drag:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Drag;

    if-nez v0, :cond_98

    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->released:Z

    if-eqz v0, :cond_a

    goto/16 :goto_98

    .line 719
    :cond_a
    instance-of v0, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;

    const/4 v2, 0x0

    if-eqz v0, :cond_15

    move-object v0, p1

    check-cast v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;

    invoke-virtual {v0, v2, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->setState(ZZ)V

    .line 720
    :cond_15
    instance-of v0, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditJunctionView;

    if-eqz v0, :cond_29

    move-object v0, p1

    check-cast v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditJunctionView;

    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->bySpec:Ljava/util/HashMap;

    move-object v5, p2

    invoke-virtual {v3, p2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$Tile;

    invoke-virtual {v0, v3, v2, v2, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditJunctionView;->bind(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$Tile;ZZZ)V

    goto :goto_2a

    :cond_29
    move-object v5, p2

    .line 721
    :goto_2a
    nop

    .line 723
    const/4 v3, 0x0

    :try_start_2c
    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v0

    if-lez v0, :cond_4e

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result v0

    if-lez v0, :cond_4e

    .line 724
    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v0

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result v4

    sget-object v6, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v0, v4, v6}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v3

    .line 725
    new-instance v0, Landroid/graphics/Canvas;

    invoke-direct {v0, v3}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->draw(Landroid/graphics/Canvas;)V
    :try_end_4e
    .catchall {:try_start_2c .. :try_end_4e} :catchall_50

    .line 729
    :cond_4e
    move-object v8, v3

    goto :goto_59

    .line 727
    :catchall_50
    move-exception v0

    .line 728
    const-string v4, "ShoalQs"

    const-string v6, "editor: drag shadow"

    invoke-static {v4, v6, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    move-object v8, v3

    .line 730
    :goto_59
    invoke-static {p1, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts;->boundsIn(Landroid/view/View;Landroid/view/View;)Landroid/graphics/RectF;

    move-result-object v0

    .line 731
    new-instance v4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Drag;

    iget v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->lastX:F

    iget v3, v0, Landroid/graphics/RectF;->left:F

    sub-float v9, v1, v3

    iget v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->lastY:F

    iget v0, v0, Landroid/graphics/RectF;->top:F

    sub-float v10, v1, v0

    iget v11, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->lastX:F

    iget v12, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->lastY:F

    move/from16 v6, p3

    move-object/from16 v7, p4

    invoke-direct/range {v4 .. v12}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Drag;-><init>(Ljava/lang/String;ILcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Page;Landroid/graphics/Bitmap;FFFF)V

    iput-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->drag:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Drag;

    .line 732
    iput-boolean v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->childrenCancelled:Z

    .line 733
    if-nez p3, :cond_80

    invoke-virtual/range {p4 .. p4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Page;->onDragStart()V

    goto :goto_83

    .line 734
    :cond_80
    invoke-virtual/range {p4 .. p4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Page;->onAddDragStart()V

    .line 735
    :goto_83
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->pager:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Pager;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Pager;->cancelSwipe()V

    .line 736
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->lastX:F

    iget v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->lastY:F

    move-object/from16 v7, p4

    invoke-virtual {v7, v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Page;->hover(FF)V

    .line 737
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->render()V

    .line 738
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->invalidate()V

    .line 739
    return-void

    .line 718
    :cond_98
    :goto_98
    return-void
.end method

.method canRemove()Z
    .registers 3

    .line 421
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->committed()Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->tileSpecs()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x6

    if-le v0, v1, :cond_11

    const/4 v0, 0x1

    goto :goto_12

    :cond_11
    const/4 v0, 0x0

    :goto_12
    return v0
.end method

.method commit(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;)V
    .registers 4

    .line 429
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->beforeEdit()Ljava/util/List;

    move-result-object v0

    .line 430
    if-eqz v0, :cond_29

    if-eqz p1, :cond_29

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->history:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditHistory;

    invoke-virtual {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditHistory;->committed()Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;

    move-result-object v1

    invoke-virtual {p1, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_15

    goto :goto_29

    .line 431
    :cond_15
    invoke-direct {p0, p1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->saveLayout(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;Ljava/util/List;)Z

    move-result v0

    if-nez v0, :cond_1c

    return-void

    .line 432
    :cond_1c
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->history:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditHistory;

    invoke-virtual {v0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditHistory;->commit(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;)Z

    .line 433
    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->awaitStores(Z)V

    .line 434
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->render()V

    .line 435
    return-void

    .line 430
    :cond_29
    :goto_29
    return-void
.end method

.method committed()Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;
    .registers 2

    .line 416
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->history:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditHistory;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditHistory;->committed()Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;

    move-result-object v0

    return-object v0
.end method

.method protected dispatchDraw(Landroid/graphics/Canvas;)V
    .registers 6

    .line 769
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->dispatchDraw(Landroid/graphics/Canvas;)V

    .line 770
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->drag:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Drag;

    .line 771
    if-eqz v0, :cond_1c

    iget-object v1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Drag;->shadow:Landroid/graphics/Bitmap;

    if-eqz v1, :cond_1c

    iget-object v1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Drag;->shadow:Landroid/graphics/Bitmap;

    iget v2, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Drag;->x:F

    iget v3, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Drag;->grabX:F

    sub-float/2addr v2, v3

    iget v3, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Drag;->y:F

    iget v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Drag;->grabY:F

    sub-float/2addr v3, v0

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->shadowPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v2, v3, v0}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 772
    :cond_1c
    return-void
.end method

.method public dispatchKeyEvent(Landroid/view/KeyEvent;)Z
    .registers 4

    .line 614
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v0

    const/4 v1, 0x4

    if-ne v0, v1, :cond_1c

    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->released:Z

    if-nez v0, :cond_1c

    .line 615
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1b

    invoke-virtual {p1}, Landroid/view/KeyEvent;->isCanceled()Z

    move-result p1

    if-nez p1, :cond_1b

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->onBack()V

    .line 616
    :cond_1b
    return v1

    .line 618
    :cond_1c
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method

.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 6

    .line 687
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->released:Z

    if-eqz v0, :cond_6

    const/4 p1, 0x0

    return p1

    .line 688
    :cond_6
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->lastX:F

    .line 689
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->lastY:F

    .line 690
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    .line 691
    if-nez v0, :cond_1f

    iget-boolean v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->layoutLoaded:Z

    if-nez v1, :cond_1f

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->refresh()V

    .line 693
    :cond_1f
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    const/4 v2, 0x1

    if-eqz v1, :cond_2d

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    invoke-interface {v1, v2}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    .line 694
    :cond_2d
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->drag:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Drag;

    if-nez v1, :cond_36

    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1

    .line 695
    :cond_36
    iget-boolean v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->childrenCancelled:Z

    const/4 v3, 0x3

    if-nez v1, :cond_4a

    .line 697
    iput-boolean v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->childrenCancelled:Z

    .line 698
    invoke-static {p1}, Landroid/view/MotionEvent;->obtain(Landroid/view/MotionEvent;)Landroid/view/MotionEvent;

    move-result-object v1

    .line 699
    invoke-virtual {v1, v3}, Landroid/view/MotionEvent;->setAction(I)V

    .line 700
    invoke-super {p0, v1}, Landroid/widget/FrameLayout;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    .line 701
    invoke-virtual {v1}, Landroid/view/MotionEvent;->recycle()V

    .line 703
    :cond_4a
    const/4 v1, 0x2

    if-ne v0, v1, :cond_59

    .line 704
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    invoke-direct {p0, v0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->moveDrag(FF)V

    goto :goto_6b

    .line 705
    :cond_59
    if-eq v0, v2, :cond_5d

    if-ne v0, v3, :cond_6b

    .line 707
    :cond_5d
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    invoke-direct {p0, v0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->moveDrag(FF)V

    .line 708
    invoke-direct {p0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->endDrag(Z)V

    .line 710
    :cond_6b
    :goto_6b
    return v2
.end method

.method dragOf(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Page;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Drag;
    .registers 3

    .line 764
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->drag:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Drag;

    if-eqz v0, :cond_d

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->drag:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Drag;

    iget-object v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Drag;->page:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Page;

    if-ne v0, p1, :cond_d

    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->drag:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Drag;

    goto :goto_e

    :cond_d
    const/4 p1, 0x0

    :goto_e
    return-object p1
.end method

.method isMoving(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Page;Ljava/lang/String;)Z
    .registers 4

    .line 760
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->drag:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Drag;

    if-eqz v0, :cond_16

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->drag:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Drag;

    iget-object v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Drag;->page:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Page;

    if-ne v0, p1, :cond_16

    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->drag:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Drag;

    iget-object p1, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Drag;->spec:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_16

    const/4 p1, 0x1

    goto :goto_17

    :cond_16
    const/4 p1, 0x0

    :goto_17
    return p1
.end method

.method synthetic lambda$new$0$com-android-systemui-samsung-quicksetting-shoal-ShoalEditView()V
    .registers 2

    .line 131
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->awaitingOrder:Ljava/util/List;

    .line 132
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->undoQueued:Z

    .line 133
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->history:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditHistory;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditHistory;->timedOut()V

    .line 134
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->render()V

    .line 135
    return-void
.end method

.method synthetic lambda$new$2$com-android-systemui-samsung-quicksetting-shoal-ShoalEditView(Landroid/view/View;)V
    .registers 2

    .line 217
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->undo()V

    return-void
.end method

.method synthetic lambda$new$3$com-android-systemui-samsung-quicksetting-shoal-ShoalEditView(Landroid/view/View;)V
    .registers 2

    .line 223
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->showResetDialog()V

    return-void
.end method

.method synthetic lambda$new$4$com-android-systemui-samsung-quicksetting-shoal-ShoalEditView(I)V
    .registers 3

    .line 248
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->pager:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Pager;

    invoke-virtual {v0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Pager;->animateTo(I)V

    return-void
.end method

.method synthetic lambda$onLayout$0$com-android-systemui-samsung-quicksetting-shoal-ShoalEditView()V
    .registers 4

    .line 634
    const/4 v0, 0x0

    :try_start_1
    invoke-direct {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->applyInsets(Landroid/view/WindowInsets;)V
    :try_end_4
    .catchall {:try_start_1 .. :try_end_4} :catchall_5

    .line 637
    goto :goto_d

    .line 635
    :catchall_5
    move-exception v0

    .line 636
    const-string v1, "ShoalQs"

    const-string v2, "editor insets"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 638
    :goto_d
    return-void
.end method

.method synthetic lambda$refreshSoon$0$com-android-systemui-samsung-quicksetting-shoal-ShoalEditView()V
    .registers 2

    .line 343
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->refreshPosted:Z

    .line 344
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->refresh()V

    .line 345
    return-void
.end method

.method synthetic lambda$showResetDialog$0$com-android-systemui-samsung-quicksetting-shoal-ShoalEditView(Landroid/content/DialogInterface;I)V
    .registers 4

    .line 481
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->beforeEdit()Ljava/util/List;

    move-result-object p1

    .line 482
    if-nez p1, :cond_7

    return-void

    .line 483
    :cond_7
    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->layoutUser:Landroid/content/Context;

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->host:Lcom/android/systemui/qs/QSHost;

    invoke-static {p2, v0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileStore;->reset(Landroid/content/Context;Lcom/android/systemui/qs/QSHost;Ljava/util/List;)Z

    move-result p1

    if-nez p1, :cond_15

    .line 484
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->refresh()V

    .line 485
    return-void

    .line 487
    :cond_15
    const/4 p1, 0x0

    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->awaitingOrder:Ljava/util/List;

    .line 488
    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->undoQueued:Z

    .line 489
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->history:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditHistory;

    invoke-virtual {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditHistory;->reset()V

    .line 490
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->main:Landroid/os/Handler;

    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->pendingTimeout:Ljava/lang/Runnable;

    invoke-virtual {p1, p2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 491
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->expanded:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;

    invoke-virtual {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->scrollToTop()V

    .line 492
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->render()V

    .line 493
    return-void
.end method

.method synthetic lambda$showResetDialog$1$com-android-systemui-samsung-quicksetting-shoal-ShoalEditView(Landroid/content/DialogInterface;)V
    .registers 3

    .line 498
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->resetDialog:Landroid/app/AlertDialog;

    if-ne v0, p1, :cond_7

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->resetDialog:Landroid/app/AlertDialog;

    .line 499
    :cond_7
    return-void
.end method

.method public onApplyWindowInsets(Landroid/view/WindowInsets;)Landroid/view/WindowInsets;
    .registers 2

    .line 562
    invoke-direct {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->applyInsets(Landroid/view/WindowInsets;)V

    .line 563
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->onApplyWindowInsets(Landroid/view/WindowInsets;)Landroid/view/WindowInsets;

    move-result-object p1

    return-object p1
.end method

.method protected onAttachedToWindow()V
    .registers 4

    .line 568
    invoke-super {p0}, Landroid/widget/FrameLayout;->onAttachedToWindow()V

    .line 569
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->applyInsets(Landroid/view/WindowInsets;)V

    .line 572
    :try_start_7
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->findOnBackInvokedDispatcher()Landroid/window/OnBackInvokedDispatcher;

    move-result-object v0

    .line 573
    if-eqz v0, :cond_17

    .line 574
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->back:Landroid/window/OnBackInvokedCallback;

    const v2, 0xf4240

    invoke-interface {v0, v2, v1}, Landroid/window/OnBackInvokedDispatcher;->registerOnBackInvokedCallback(ILandroid/window/OnBackInvokedCallback;)V

    .line 575
    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->backDispatcher:Landroid/window/OnBackInvokedDispatcher;
    :try_end_17
    .catchall {:try_start_7 .. :try_end_17} :catchall_18

    .line 579
    :cond_17
    goto :goto_20

    .line 577
    :catchall_18
    move-exception v0

    .line 578
    const-string v1, "ShoalQs"

    const-string v2, "editor: back callback"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 580
    :goto_20
    return-void
.end method

.method protected onConfigurationChanged(Landroid/content/res/Configuration;)V
    .registers 6

    .line 515
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 517
    :try_start_3
    invoke-virtual {p1}, Landroid/content/res/Configuration;->getLocales()Landroid/os/LocaleList;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/LocaleList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_12

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    goto :goto_1b

    :cond_12
    invoke-virtual {p1}, Landroid/content/res/Configuration;->getLocales()Landroid/os/LocaleList;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/LocaleList;->get(I)Ljava/util/Locale;

    move-result-object v0

    .line 518
    :goto_1b
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->shownLocale:Ljava/util/Locale;

    invoke-virtual {v0, v1}, Ljava/util/Locale;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2c

    iget v1, p1, Landroid/content/res/Configuration;->fontScale:F

    iget v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->shownFontScale:F

    cmpl-float v1, v1, v2

    if-nez v1, :cond_2c

    return-void

    .line 519
    :cond_2c
    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->shownLocale:Ljava/util/Locale;

    .line 520
    iget p1, p1, Landroid/content/res/Configuration;->fontScale:F

    iput p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->shownFontScale:F

    .line 521
    iget-boolean p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->released:Z

    if-eqz p1, :cond_37

    return-void

    .line 522
    :cond_37
    new-instance p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;

    const/4 v0, 0x0

    invoke-direct {p1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView-IA;)V

    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->strings:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;

    .line 523
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->done:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pill;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->strings:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;

    iget-object v1, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;->done:Ljava/lang/String;

    invoke-virtual {p1, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pill;->setText(Ljava/lang/CharSequence;)V

    .line 524
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->undo:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$RoundButton;

    const-string v1, "undo"

    const-string v2, "Undo"

    invoke-static {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v1, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->androidString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$RoundButton;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 525
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->reset:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pill;

    const-string v1, "reset"

    const-string v2, "Reset"

    invoke-static {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v1, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->androidString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pill;->setText(Ljava/lang/CharSequence;)V

    .line 526
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->tabs:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs;

    invoke-virtual {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs;->invalidate()V

    .line 527
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->expanded:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;

    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->-$$Nest$fgetavailable(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;

    move-result-object p1

    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;->-$$Nest$fgettitle(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;)Landroid/widget/TextView;

    move-result-object p1

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->strings:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;

    iget-object v1, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;->available:Ljava/lang/String;

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 528
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->collapsed:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;

    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->-$$Nest$fgetavailable(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;

    move-result-object p1

    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;->-$$Nest$fgettitle(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;)Landroid/widget/TextView;

    move-result-object p1

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->strings:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;

    iget-object v1, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;->available:Ljava/lang/String;

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 529
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->expanded:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;

    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->-$$Nest$fgetoptions(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Options;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Options;->relabel()V

    .line 530
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->collapsed:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;

    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->-$$Nest$fgetoptions(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Options;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Options;->relabel()V

    .line 531
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->collapsed:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;

    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->-$$Nest$fgetfollow(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Chip;

    move-result-object p1

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->strings:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;

    iget-object v1, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;->follow:Ljava/lang/String;

    invoke-virtual {p1, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Chip;->setText(Ljava/lang/CharSequence;)V

    .line 532
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->collapsed:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;

    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->-$$Nest$fgetperRow(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Stepper;

    move-result-object p1

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->strings:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;

    iget-object v1, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;->perRow:Ljava/lang/String;

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->strings:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;

    iget-object v2, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;->perRowFewer:Ljava/lang/String;

    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->strings:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;

    iget-object v3, v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;->perRowMore:Ljava/lang/String;

    invoke-virtual {p1, v1, v2, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Stepper;->relabel(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 533
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->collapsed:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;

    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->-$$Nest$fgetrowsStepper(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Stepper;

    move-result-object p1

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->strings:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;

    iget-object v1, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;->rows:Ljava/lang/String;

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->strings:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;

    iget-object v2, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;->rowsFewer:Ljava/lang/String;

    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->strings:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;

    iget-object v3, v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;->rowsMore:Ljava/lang/String;

    invoke-virtual {p1, v1, v2, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Stepper;->relabel(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 535
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->expanded:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->expanded:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;

    invoke-static {v1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->-$$Nest$fputnoCircles(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$Empty;)V

    invoke-static {p1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->-$$Nest$fputnoBig(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditBoxes$Empty;)V

    .line 536
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->collapsed:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;

    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->-$$Nest$fgetslots(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;)Ljava/util/ArrayList;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/ArrayList;->clear()V

    .line 537
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->title:Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "qs_edit_tiles"

    const-string v2, "Edit tiles"

    invoke-static {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts;->str(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 538
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->source:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles;

    invoke-virtual {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles;->relabel()V

    .line 539
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->refresh()V

    .line 540
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->source:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles;

    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$$ExternalSyntheticLambda0;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;)V

    invoke-virtual {p1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles;->load(Ljava/lang/Runnable;)V
    :try_end_114
    .catchall {:try_start_3 .. :try_end_114} :catchall_115

    .line 543
    goto :goto_11d

    .line 541
    :catchall_115
    move-exception p1

    .line 542
    const-string v0, "ShoalQs"

    const-string v1, "editor: configuration"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 544
    :goto_11d
    return-void
.end method

.method protected onDetachedFromWindow()V
    .registers 1

    .line 607
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->dropBack()V

    .line 608
    invoke-super {p0}, Landroid/widget/FrameLayout;->onDetachedFromWindow()V

    .line 609
    return-void
.end method

.method protected onLayout(ZIIII)V
    .registers 6

    .line 627
    invoke-super/range {p0 .. p5}, Landroid/widget/FrameLayout;->onLayout(ZIIII)V

    .line 628
    move-object p1, p0

    invoke-static {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->windowTop(Landroid/view/View;)I

    move-result p2

    sub-int/2addr p5, p3

    .line 629
    iget p3, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->lastWindowTop:I

    if-ne p2, p3, :cond_11

    iget p3, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->lastHeight:I

    if-eq p5, p3, :cond_1d

    .line 630
    :cond_11
    iput p2, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->lastWindowTop:I

    .line 631
    iput p5, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->lastHeight:I

    .line 632
    new-instance p2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$$ExternalSyntheticLambda2;

    invoke-direct {p2, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$$ExternalSyntheticLambda2;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;)V

    invoke-virtual {p0, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->post(Ljava/lang/Runnable;)Z

    .line 640
    :cond_1d
    return-void
.end method

.method public onTilesChanged()V
    .registers 1

    .line 332
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->refreshSoon()V

    .line 333
    return-void
.end method

.method release()V
    .registers 5

    .line 302
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->released:Z

    if-eqz v0, :cond_5

    return-void

    .line 303
    :cond_5
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->released:Z

    .line 304
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->dropBack()V

    .line 305
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->main:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 307
    :try_start_11
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->host:Lcom/android/systemui/qs/QSHost;

    invoke-interface {v0, p0}, Lcom/android/systemui/qs/QSHost;->removeCallback(Lcom/android/systemui/qs/QSHost$Callback;)V
    :try_end_16
    .catchall {:try_start_11 .. :try_end_16} :catchall_17

    .line 310
    goto :goto_1f

    .line 308
    :catchall_17
    move-exception v0

    .line 309
    const-string v2, "ShoalQs"

    const-string v3, "editor: removeCallback"

    invoke-static {v2, v3, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 311
    :goto_1f
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->observer:Landroid/database/ContentObserver;

    if-eqz v0, :cond_30

    .line 313
    :try_start_23
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->layoutUser:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->observer:Landroid/database/ContentObserver;

    invoke-virtual {v0, v2}, Landroid/content/ContentResolver;->unregisterContentObserver(Landroid/database/ContentObserver;)V
    :try_end_2e
    .catchall {:try_start_23 .. :try_end_2e} :catchall_2f

    .line 315
    goto :goto_30

    .line 314
    :catchall_2f
    move-exception v0

    .line 317
    :cond_30
    :goto_30
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->resetDialog:Landroid/app/AlertDialog;

    if-eqz v0, :cond_3d

    .line 319
    :try_start_34
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->resetDialog:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->dismiss()V
    :try_end_39
    .catchall {:try_start_34 .. :try_end_39} :catchall_3a

    .line 321
    goto :goto_3b

    .line 320
    :catchall_3a
    move-exception v0

    .line 322
    :goto_3b
    iput-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->resetDialog:Landroid/app/AlertDialog;

    .line 324
    :cond_3d
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->endDrag(Z)V

    .line 325
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->expanded:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->stopAutoScroll()V

    .line 326
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->source:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles;->release()V

    .line 327
    return-void
.end method

.method restyle()V
    .registers 3

    .line 548
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->panel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;->of(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;

    move-result-object v0

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->pal:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;

    .line 549
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->pal:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;

    iget v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;->ink:I

    invoke-virtual {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->setBackgroundColor(I)V

    .line 550
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->done:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pill;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->pal:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;

    invoke-virtual {v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pill;->restyle(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;)V

    .line 551
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->reset:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pill;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->pal:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;

    invoke-virtual {v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pill;->restyle(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;)V

    .line 552
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->undo:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$RoundButton;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->pal:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;

    invoke-virtual {v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$RoundButton;->restyle(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;)V

    .line 553
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->title:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->pal:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;

    iget v1, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;->onTileOff:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 554
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->tabs:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs;->invalidate()V

    .line 555
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->expanded:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->restyle()V

    .line 556
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->collapsed:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$CollapsedPage;->restyle()V

    .line 557
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->render()V

    .line 558
    return-void
.end method

.method start()V
    .registers 7

    .line 276
    const-string v0, "ShoalQs"

    :try_start_2
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->host:Lcom/android/systemui/qs/QSHost;

    invoke-interface {v1, p0}, Lcom/android/systemui/qs/QSHost;->addCallback(Lcom/android/systemui/qs/QSHost$Callback;)V
    :try_end_7
    .catchall {:try_start_2 .. :try_end_7} :catchall_8

    .line 279
    goto :goto_e

    .line 277
    :catchall_8
    move-exception v1

    .line 278
    const-string v2, "editor: addCallback"

    invoke-static {v0, v2, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 280
    :goto_e
    new-instance v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$1;

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->main:Landroid/os/Handler;

    invoke-direct {v1, p0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$1;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;Landroid/os/Handler;)V

    iput-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->observer:Landroid/database/ContentObserver;

    .line 287
    :try_start_17
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->layoutUser:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    .line 289
    sget-object v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileRules;->EDITOR_SECURE_KEYS:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_23
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const/4 v4, 0x0

    if-eqz v3, :cond_3a

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 290
    invoke-static {v3}, Landroid/provider/Settings$Secure;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v3

    iget-object v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->observer:Landroid/database/ContentObserver;

    invoke-virtual {v1, v3, v4, v5}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 291
    goto :goto_23

    .line 292
    :cond_3a
    const-string v2, "qqs_tiles_rows"

    invoke-static {v2}, Landroid/provider/Settings$System;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->observer:Landroid/database/ContentObserver;

    invoke-virtual {v1, v2, v4, v3}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V
    :try_end_45
    .catchall {:try_start_17 .. :try_end_45} :catchall_46

    .line 295
    goto :goto_4c

    .line 293
    :catchall_46
    move-exception v1

    .line 294
    const-string v2, "editor: observer"

    invoke-static {v0, v2, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 296
    :goto_4c
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->refresh()V

    .line 297
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->source:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles;

    new-instance v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$$ExternalSyntheticLambda0;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;)V

    invoke-virtual {v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles;->load(Ljava/lang/Runnable;)V

    .line 298
    return-void
.end method
