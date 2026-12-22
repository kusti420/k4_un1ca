.class final Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;
.super Landroid/widget/FrameLayout;
.source "ShoalPanelView.java"

# interfaces
.implements Lcom/android/systemui/qs/QSHost$Callback;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$TileBoundary;
    }
.end annotation


# static fields
.field private static final AREA_KEY:Ljava/lang/String; = "ShoalPanel"

.field private static final BRIGHTNESS_TO_TILES:F = 12.0f

.field static final CELL:F = 48.0f

.field private static final CONTENT_SIDE:F = 16.0f

.field private static final DOCK_TOP_GAP:F = 8.0f

.field private static final EDITOR_AREA_KEY:Ljava/lang/String; = "ShoalEditor"

.field static final EDIT_FADE_MS:J = 0x1f4L

.field private static final FOOTER_EDIT:F = 32.0f

.field static final FOOTER_HEIGHT:F = 36.0f

.field static final GAP:F = 8.0f

.field static final HAIRLINE:F = 1.0f

.field private static final HEADER_SIDE:F = 20.0f

.field private static final HEADER_TO_BRIGHTNESS:F = 10.0f

.field static final ICON:F = 20.0f

.field static final JUNCTION:F = 40.0f

.field static final JUNCTION_ICON:F = 18.0f

.field static final JUNCTION_MOAT:F = 3.0f

.field static final JUNCTION_SCOOP:F = 46.0f

.field static final MAX_CONTENT_WIDTH:F = 384.0f

.field private static final MIRROR_MS:J = 0xfaL

.field static final OVERLAP:F = 6.5f

.field private static final PAGER_AREA_PREFIX:Ljava/lang/String; = "ShoalPager"

.field private static final POPUP_BLUR:F = 14.0f

.field private static final POPUP_DIM:F = 0.35f

.field private static final POPUP_FADE_MS:J = 0x96L

.field static final RIPPLE_ALPHA:F = 0.12f

.field static final SECTION_GAP:F = 12.0f

.field static final SHEET_PADDING:F = 14.0f

.field static final SHEET_RADIUS:F = 22.0f

.field private static final SIDE_MARGIN:F = 0.0f

.field private static final SLIDER_AREA_KEY:Ljava/lang/String; = "ShoalBrightness"

.field static final SLIDER_POSITION:Ljava/lang/String; = "qs_brightness_slider_position"

.field static final SLIDER_SHOW:Ljava/lang/String; = "qs_show_brightness_slider"

.field private static final TILE_AREA_PREFIX:Ljava/lang/String; = "ShoalTile"

.field static final WIDE_HEIGHT:F = 52.0f

.field static final WIDE_ICON_TARGET:F = 36.0f

.field static final WIDE_ICON_TEXT_GAP:F = 6.0f

.field static final WIDE_LABEL_LINE_HEIGHT:F = 17.0f

.field static final WIDE_LABEL_SIZE:F = 14.0f

.field static final WIDE_PADDING:F = 14.0f

.field static final WIDE_RADIUS:F = 22.0f

.field static final WIDE_SUBTITLE_LINE_HEIGHT:F = 14.0f

.field static final WIDE_SUBTITLE_SIZE:F = 12.0f


# instance fields
.field private final adapter:Lcom/android/systemui/samsung/quicksetting/SecQSPanelComposeAdapter;

.field private appliedE:F

.field private appliedOpen:Z

.field private appliedS:F

.field private appliedShade:F

.field private areaB:F

.field private areaL:F

.field private areaR:F

.field private areaSet:Z

.field private areaT:F

.field private final brightness:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;

.field colorAccent:I

.field colorAccentDim:I

.field colorAccentFill:I

.field colorAccentGraphic:I

.field colorActive:I

.field colorCard:I

.field colorHairline:I

.field colorInk:I

.field colorMuted:I

.field colorOff:I

.field colorOnActive:I

.field colorOnOff:I

.field colorOutline:I

.field private final column:Landroid/widget/LinearLayout;

.field private containerJob:Lkotlinx/coroutines/Job;

.field private final density:F

.field private detailJob:Lkotlinx/coroutines/Job;

.field private final dots:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;

.field private final editCell:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton;

.field private editFade:Landroid/animation/ValueAnimator;

.field private editFadingOut:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

.field private editT:F

.field editor:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

.field private editorAreaSet:Z

.field private editorAvailable:Z

.field private final editorRect:Landroid/graphics/Rect;

.field private expansionJob:Lkotlinx/coroutines/Job;

.field private final expansionSync:Ljava/lang/Runnable;

.field private following:Z

.field private final footer:Landroid/widget/FrameLayout;

.field private final footerActions:Landroid/view/View;

.field private final footerEdit:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton;

.field private gridKeysObserver:Landroid/database/ContentObserver;

.field private gridResolver:Landroid/content/ContentResolver;

.field private final header:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;

.field private final host:Lcom/android/systemui/qs/QSHost;

.field private lastHeight:I

.field private lastWindowTop:I

.field private legacyDetailJob:Lkotlinx/coroutines/Job;

.field private listening:Z

.field private final loc:[I

.field private final main:Landroid/os/Handler;

.field private final mediaDock:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;

.field private mirror:F

.field private mirrorAnim:Landroid/animation/ValueAnimator;

.field private mirrorOn:Z

.field private motionLog:Z

.field night:Z

.field private final notesHost:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost;

.field private final notesIndicator:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost$Indicator;

.field private final notesPage:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;

.field private notesPref:Z

.field private notesPrefObserver:Landroid/database/ContentObserver;

.field private final pager:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;

.field private pagerAreaCount:I

.field private final pagerRect:Landroid/graphics/Rect;

.field player:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;

.field popup:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;

.field private final preDraw:Landroid/view/ViewTreeObserver$OnPreDrawListener;

.field private retryDelay:I

.field private final scope:Lkotlinx/coroutines/CoroutineScope;

.field private final scroll:Landroid/widget/ScrollView;

.field private shadeJob:Lkotlinx/coroutines/Job;

.field private shadeLatched:Z

.field private shadeRepo:Lcom/android/systemui/shade/data/repository/ShadeRepositoryImpl;

.field private final sharedTiles:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSharedTiles;

.field private final sharedTilesSync:Ljava/lang/Runnable;

.field private final sheet:Landroid/widget/LinearLayout;

.field private final sheetGround:Landroid/graphics/drawable/GradientDrawable;

.field private sliderAreaSet:Z

.field private sliderPlaceObserver:Landroid/database/ContentObserver;

.field private final sliderRect:Landroid/graphics/Rect;

.field private started:Z

.field final theme:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;

.field private tileAreaCount:I

.field private final tileLoc:[I

.field private final tileRetry:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$TileBoundary;

.field tileUser:I

.field private final tiles:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;",
            ">;"
        }
    .end annotation
.end field

.field private final topGap:I

.field private watchingTileUser:Z


# direct methods
.method public static synthetic $r8$lambda$4bP3_hFyFVSpO_BWXhEupAvlXBs(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V
    .registers 1

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->restyleAll()V

    return-void
.end method

.method public static synthetic $r8$lambda$5jHRFn6MoOKk-BKO5ch9uAzKjt0(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V
    .registers 1

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->syncCollapsible()V

    return-void
.end method

.method public static synthetic $r8$lambda$G-eC9E4kE95l7siPMKAz5B03XSM(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V
    .registers 1

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->syncSharedTiles()V

    return-void
.end method

.method public static synthetic $r8$lambda$PsFNqqjFfoQAUew_0ZD8I1Ft3xM(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;F)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->onNotesFraction(F)V

    return-void
.end method

.method public static synthetic $r8$lambda$cbAQsMBTyXE7s4n5YVRNABxl5hI(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V
    .registers 1

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->refreshDensity()V

    return-void
.end method

.method public static synthetic $r8$lambda$eq09nKS6rv8Zax40DuzHZmtpAB4(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V
    .registers 1

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->rebuildTiles()V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgeteditFade(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)Landroid/animation/ValueAnimator;
    .registers 1

    iget-object p0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->editFade:Landroid/animation/ValueAnimator;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmain(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)Landroid/os/Handler;
    .registers 1

    iget-object p0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->main:Landroid/os/Handler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetstarted(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->started:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgettileRetry(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$TileBoundary;
    .registers 1

    iget-object p0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->tileRetry:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$TileBoundary;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetwatchingTileUser(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->watchingTileUser:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fputeditFade(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;Landroid/animation/ValueAnimator;)V
    .registers 2

    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->editFade:Landroid/animation/ValueAnimator;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputretryDelay(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;I)V
    .registers 2

    iput p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->retryDelay:I

    return-void
.end method

.method static bridge synthetic -$$Nest$mplaceSlider(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V
    .registers 1

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->placeSlider()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mreadNotesPref(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V
    .registers 1

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->readNotesPref()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mrestyleAll(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V
    .registers 1

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->restyleAll()V

    return-void
.end method

.method static bridge synthetic -$$Nest$smguarded(Ljava/lang/Runnable;)V
    .registers 1

    invoke-static {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->guarded(Ljava/lang/Runnable;)V

    return-void
.end method

.method constructor <init>(Landroid/content/Context;Lcom/android/systemui/qs/QSHost;Lcom/android/systemui/samsung/quicksetting/SecQSPanelComposeAdapter;Lkotlinx/coroutines/CoroutineScope;)V
    .registers 13

    .line 223
    invoke-direct {p0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 138
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;

    invoke-direct {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;-><init>()V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->theme:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;

    .line 180
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->main:Landroid/os/Handler;

    .line 183
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->sheetGround:Landroid/graphics/drawable/GradientDrawable;

    .line 197
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->tiles:Ljava/util/ArrayList;

    .line 205
    const/4 v0, 0x2

    new-array v1, v0, [I

    iput-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->loc:[I

    .line 208
    const/4 v1, -0x1

    iput v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->tileUser:I

    .line 215
    new-array v2, v0, [I

    iput-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->tileLoc:[I

    .line 217
    new-instance v2, Landroid/graphics/Rect;

    invoke-direct {v2}, Landroid/graphics/Rect;-><init>()V

    iput-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->sliderRect:Landroid/graphics/Rect;

    .line 220
    new-instance v2, Landroid/graphics/Rect;

    invoke-direct {v2}, Landroid/graphics/Rect;-><init>()V

    iput-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->pagerRect:Landroid/graphics/Rect;

    .line 561
    const/high16 v2, -0x80000000

    iput v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->lastWindowTop:I

    iput v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->lastHeight:I

    .line 634
    new-instance v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSharedTiles;

    invoke-direct {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSharedTiles;-><init>()V

    iput-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->sharedTiles:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSharedTiles;

    .line 653
    new-instance v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda2;

    invoke-direct {v2, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda2;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    iput-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->expansionSync:Ljava/lang/Runnable;

    .line 654
    new-instance v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda31;

    invoke-direct {v2, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda31;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    iput-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->sharedTilesSync:Ljava/lang/Runnable;

    .line 655
    new-instance v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda32;

    invoke-direct {v2, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda32;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    iput-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->preDraw:Landroid/view/ViewTreeObserver$OnPreDrawListener;

    .line 838
    new-instance v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$TileBoundary;

    const/4 v3, 0x0

    invoke-direct {v2, p0, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$TileBoundary;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView-IA;)V

    iput-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->tileRetry:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$TileBoundary;

    .line 839
    const/16 v2, 0xfa

    iput v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->retryDelay:I

    .line 1107
    const/high16 v2, -0x40800000    # -1.0f

    iput v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->appliedE:F

    iput v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->appliedS:F

    .line 1109
    iput v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->appliedShade:F

    .line 1408
    const/4 v2, 0x1

    iput-boolean v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->notesPref:Z

    .line 1739
    new-instance v4, Landroid/graphics/Rect;

    invoke-direct {v4}, Landroid/graphics/Rect;-><init>()V

    iput-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->editorRect:Landroid/graphics/Rect;

    .line 224
    iput-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->host:Lcom/android/systemui/qs/QSHost;

    .line 225
    iput-object p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->adapter:Lcom/android/systemui/samsung/quicksetting/SecQSPanelComposeAdapter;

    .line 226
    iput-object p4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->scope:Lkotlinx/coroutines/CoroutineScope;

    .line 227
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p2

    iget p2, p2, Landroid/util/DisplayMetrics;->density:F

    iput p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->density:F

    .line 233
    const-string p2, "persist.sys.qs_panel_top"

    const/4 p3, 0x0

    invoke-static {p2, p3}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result p2

    const/16 p4, 0x190

    invoke-static {p2, p3, p4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->clamp(III)I

    move-result p2

    iput p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->topGap:I

    .line 243
    new-instance p2, Landroid/widget/LinearLayout;

    invoke-direct {p2, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->column:Landroid/widget/LinearLayout;

    .line 244
    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->column:Landroid/widget/LinearLayout;

    invoke-virtual {p2, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 245
    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->sheetGround:Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {p2, p3}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 246
    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->sheetGround:Landroid/graphics/drawable/GradientDrawable;

    const/high16 p4, 0x41b00000    # 22.0f

    invoke-direct {p0, p4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->px(F)I

    move-result p4

    int-to-float p4, p4

    invoke-virtual {p2, p4}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 247
    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->column:Landroid/widget/LinearLayout;

    iget-object p4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->sheetGround:Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {p2, p4}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 248
    const/high16 p2, 0x41800000    # 16.0f

    invoke-direct {p0, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->px(F)I

    move-result p2

    .line 249
    invoke-static {p1, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->create(Landroid/content/Context;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;

    move-result-object p4

    iput-object p4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->header:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;

    .line 250
    iget-object p4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->header:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;

    const/4 v4, -0x2

    if-eqz p4, :cond_ee

    .line 251
    iget-object p4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->header:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;

    const/high16 v5, 0x41a00000    # 20.0f

    invoke-direct {p0, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->px(F)I

    move-result v6

    invoke-direct {p0, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->px(F)I

    move-result v5

    invoke-virtual {p4, v6, p3, v5, p3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->setPadding(IIII)V

    .line 252
    iget-object p4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->column:Landroid/widget/LinearLayout;

    iget-object v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->header:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v6, v1, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p4, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 255
    :cond_ee
    new-instance p4, Landroid/widget/ScrollView;

    invoke-direct {p4, p1}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    iput-object p4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->scroll:Landroid/widget/ScrollView;

    .line 256
    iget-object p4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->scroll:Landroid/widget/ScrollView;

    invoke-virtual {p4, p3}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    .line 257
    iget-object p4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->scroll:Landroid/widget/ScrollView;

    invoke-virtual {p4, v0}, Landroid/widget/ScrollView;->setOverScrollMode(I)V

    .line 258
    iget-object p4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->scroll:Landroid/widget/ScrollView;

    invoke-virtual {p4, v2}, Landroid/widget/ScrollView;->setClipToPadding(Z)V

    .line 259
    new-instance p4, Landroid/widget/LinearLayout;

    invoke-direct {p4, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object p4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->sheet:Landroid/widget/LinearLayout;

    .line 260
    iget-object p4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->sheet:Landroid/widget/LinearLayout;

    invoke-virtual {p4, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 261
    iget-object p4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->sheet:Landroid/widget/LinearLayout;

    invoke-virtual {p4, p2, p3, p2, p3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 262
    new-instance p4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;

    invoke-direct {p4, p1, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;-><init>(Landroid/content/Context;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    iput-object p4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->brightness:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;

    .line 263
    new-instance p4, Landroid/widget/LinearLayout$LayoutParams;

    .line 264
    const/high16 v0, 0x42bc0000    # 94.0f

    invoke-direct {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->px(F)I

    move-result v0

    invoke-direct {p4, v1, v0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 265
    iput v2, p4, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    .line 266
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->header:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;

    const/high16 v5, 0x41400000    # 12.0f

    if-eqz v0, :cond_132

    const/high16 v0, 0x41200000    # 10.0f

    goto :goto_133

    :cond_132
    move v0, v5

    :goto_133
    invoke-direct {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->px(F)I

    move-result v0

    iput v0, p4, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 267
    invoke-direct {p0, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->px(F)I

    move-result v0

    iput v0, p4, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 268
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->sheet:Landroid/widget/LinearLayout;

    iget-object v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->brightness:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;

    invoke-virtual {v0, v5, p4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 269
    iget-object p4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->brightness:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;

    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda33;

    invoke-direct {v0, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda33;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    invoke-virtual {p4, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    .line 271
    new-instance p4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;

    invoke-direct {p4, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;-><init>(Landroid/content/Context;)V

    iput-object p4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->pager:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;

    .line 272
    iget-object p4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->sheet:Landroid/widget/LinearLayout;

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->pager:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v1, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p4, v0, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 274
    iget-object p4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->pager:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;

    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda34;

    invoke-direct {v0, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda34;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    invoke-virtual {p4, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    .line 275
    new-instance p4, Landroid/widget/FrameLayout;

    invoke-direct {p4, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object p4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->footer:Landroid/widget/FrameLayout;

    .line 276
    new-instance p4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;

    invoke-direct {p4, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;-><init>(Landroid/content/Context;)V

    iput-object p4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->dots:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;

    .line 277
    iget-object p4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->dots:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;

    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda35;

    invoke-direct {v0, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda35;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    invoke-virtual {p4, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 278
    iget-object p4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->dots:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;

    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda36;

    invoke-direct {v0, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda36;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    iput-object v0, p4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;->pageTo:Ljava/util/function/IntConsumer;

    .line 279
    iget-object p4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->footer:Landroid/widget/FrameLayout;

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->dots:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;

    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v6, 0x11

    invoke-direct {v5, v4, v1, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {p4, v0, v5}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 281
    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditor;->available(Landroid/content/Context;)Z

    move-result p4

    iput-boolean p4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->editorAvailable:Z

    .line 282
    new-instance p4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton;

    invoke-direct {p4, p1, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton;-><init>(Landroid/content/Context;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    iput-object p4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->editCell:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton;

    .line 283
    new-instance p4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton;

    invoke-direct {p4, p1, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton;-><init>(Landroid/content/Context;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    iput-object p4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->footerEdit:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton;

    .line 285
    iget-object p4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->footerEdit:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton;

    iput-boolean v2, p4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton;->compact:Z

    .line 286
    iget-object p4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->footerEdit:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton;

    invoke-virtual {p4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton;->restyle()V

    .line 288
    iget-object p4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->footer:Landroid/widget/FrameLayout;

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->footerEdit:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton;

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v5, 0x42000000    # 32.0f

    invoke-direct {p0, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->px(F)I

    move-result v6

    invoke-direct {p0, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->px(F)I

    move-result v5

    const v7, 0x800015

    invoke-direct {v2, v6, v5, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {p4, v0, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 290
    iget-object p4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->footerEdit:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton;

    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->editorAvailable:Z

    const/16 v2, 0x8

    if-eqz v0, :cond_1dc

    move v0, p3

    goto :goto_1dd

    :cond_1dc
    move v0, v2

    :goto_1dd
    invoke-virtual {p4, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton;->setVisibility(I)V

    .line 292
    iget-object p4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->sheet:Landroid/widget/LinearLayout;

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->footer:Landroid/widget/FrameLayout;

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x42100000    # 36.0f

    invoke-direct {p0, v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->px(F)I

    move-result v6

    invoke-direct {v5, v1, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p4, v0, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 293
    iget-object p4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->footer:Landroid/widget/FrameLayout;

    invoke-virtual {p4, v2}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 294
    iget-object p4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->pager:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;

    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda37;

    invoke-direct {v0, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda37;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    invoke-virtual {p4, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->setListener(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager$Listener;)V

    .line 298
    iget-object p4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->scroll:Landroid/widget/ScrollView;

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->sheet:Landroid/widget/LinearLayout;

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v2, v1, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p4, v0, v2}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 300
    nop

    .line 301
    nop

    .line 302
    nop

    .line 304
    :try_start_210
    new-instance p4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;

    invoke-direct {p4, p1, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;-><init>(Landroid/content/Context;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    .line 305
    invoke-virtual {p4, p2, p3, p2, p3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->setPadding(IIII)V

    .line 306
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost;

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->scroll:Landroid/widget/ScrollView;

    invoke-direct {v0, p1, p0, p4, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost;-><init>(Landroid/content/Context;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;Landroid/view/View;Landroid/view/View;)V

    .line 307
    new-instance v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost$Indicator;

    invoke-direct {v2, p1, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost$Indicator;-><init>(Landroid/content/Context;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    .line 308
    iput-object v0, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost$Indicator;->host:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost;

    .line 309
    new-instance v5, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda38;

    invoke-direct {v5, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda38;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    iput-object v5, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost;->listener:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost$Listener;
    :try_end_22d
    .catchall {:try_start_210 .. :try_end_22d} :catchall_22e

    .line 315
    goto :goto_23b

    .line 310
    :catchall_22e
    move-exception p4

    .line 311
    const-string v0, "ShoalQs"

    const-string v2, "notes: page unavailable"

    invoke-static {v0, v2, p4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 312
    nop

    .line 313
    nop

    .line 314
    move-object p4, v3

    move-object v0, p4

    move-object v2, v0

    .line 316
    :goto_23b
    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->notesHost:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost;

    .line 317
    iput-object p4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->notesPage:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;

    .line 318
    iput-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->notesIndicator:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost$Indicator;

    .line 319
    iget-object p4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->notesHost:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost;

    const/high16 v0, 0x3f800000    # 1.0f

    if-eqz p4, :cond_270

    .line 320
    iget-object p4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->column:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->notesHost:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost;

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v1, p3, v0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {p4, v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 321
    iget-object p4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->column:Landroid/widget/LinearLayout;

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->notesIndicator:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost$Indicator;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    iget v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->density:F

    .line 322
    invoke-static {v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost$Indicator;->heightPx(F)I

    move-result v5

    invoke-direct {v2, v1, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 321
    invoke-virtual {p4, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 323
    iget-object p4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->notesHost:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost;

    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda39;

    invoke-direct {v0, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda39;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    invoke-virtual {p4, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    goto :goto_27c

    .line 325
    :cond_270
    iget-object p4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->column:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->scroll:Landroid/widget/ScrollView;

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v1, p3, v0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {p4, v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 328
    :goto_27c
    iget-object p4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->scroll:Landroid/widget/ScrollView;

    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda27;

    invoke-direct {v0, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda27;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    invoke-virtual {p4, v0}, Landroid/widget/ScrollView;->setOnScrollChangeListener(Landroid/view/View$OnScrollChangeListener;)V

    .line 331
    new-instance p4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;

    invoke-direct {p4, p1, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;-><init>(Landroid/content/Context;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    iput-object p4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->mediaDock:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;

    .line 332
    new-instance p4, Landroid/widget/LinearLayout$LayoutParams;

    .line 333
    const/high16 v0, 0x42700000    # 60.0f

    invoke-direct {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->px(F)I

    move-result v0

    invoke-direct {p4, v1, v0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 334
    const/high16 v0, 0x41000000    # 8.0f

    invoke-direct {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->px(F)I

    move-result v0

    iput v0, p4, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 335
    iput p2, p4, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    iput p2, p4, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 336
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->column:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->mediaDock:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;

    invoke-virtual {v0, v2, p4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 339
    invoke-static {p1, p0, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->createFooter(Landroid/content/Context;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->footerActions:Landroid/view/View;

    .line 340
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->footerActions:Landroid/view/View;

    if-eqz p1, :cond_2c1

    .line 341
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->column:Landroid/widget/LinearLayout;

    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->footerActions:Landroid/view/View;

    new-instance p4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p4, v1, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, p2, p4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 344
    :cond_2c1
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->column:Landroid/widget/LinearLayout;

    new-instance p2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda28;

    invoke-direct {p2, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda28;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    .line 345
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->sheet:Landroid/widget/LinearLayout;

    new-instance p2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda29;

    invoke-direct {p2, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda29;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    .line 346
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->column:Landroid/widget/LinearLayout;

    new-instance p2, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {p2, v1, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, p1, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 347
    new-instance p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda30;

    invoke-direct {p1, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda30;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    invoke-virtual {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    .line 349
    invoke-virtual {p0, p3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->setFocusable(Z)V

    .line 350
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->loadColors()V

    .line 351
    invoke-direct {p0, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->applyInsets(Landroid/view/WindowInsets;)V

    .line 352
    return-void
.end method

.method private applyEditFade()V
    .registers 5

    .line 1846
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->editT:F

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditMotion;->panelAlpha(F)F

    move-result v0

    iget v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->editT:F

    invoke-static {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditMotion;->editorAlpha(F)F

    move-result v1

    .line 1848
    iget v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->editT:F

    const/4 v3, 0x0

    cmpl-float v2, v2, v3

    if-gtz v2, :cond_17

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->editFade:Landroid/animation/ValueAnimator;

    if-eqz v2, :cond_1c

    :cond_17
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->column:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->setAlpha(F)V

    .line 1849
    :cond_1c
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->editor:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    if-eqz v0, :cond_23

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->editor:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    goto :goto_25

    :cond_23
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->editFadingOut:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    .line 1850
    :goto_25
    if-eqz v0, :cond_2f

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->contentAlphaNow()F

    move-result v2

    mul-float/2addr v2, v1

    invoke-virtual {v0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->setAlpha(F)V

    .line 1851
    :cond_2f
    return-void
.end method

.method private applyExpansion(FF)V
    .registers 12

    .line 1213
    invoke-static {p1, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMotion;->contentAlpha(FF)F

    move-result v0

    .line 1214
    invoke-static {p1, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMotion;->headerAlpha(FF)F

    move-result v1

    .line 1215
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->gridTravel()F

    move-result v2

    .line 1216
    const/high16 v3, 0x42f00000    # 120.0f

    invoke-direct {p0, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->px(F)I

    move-result v3

    int-to-float v3, v3

    invoke-static {p1, p2, v2, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMotion;->contentY(FFFF)F

    move-result v3

    .line 1217
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->getAlpha()F

    move-result v4

    const/high16 v5, 0x3f800000    # 1.0f

    cmpl-float v4, v4, v5

    if-eqz v4, :cond_24

    invoke-virtual {p0, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->setAlpha(F)V

    .line 1218
    :cond_24
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->getTranslationY()F

    move-result v4

    const/4 v6, 0x0

    cmpl-float v4, v4, v6

    if-eqz v4, :cond_30

    invoke-virtual {p0, v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->setTranslationY(F)V

    .line 1220
    :cond_30
    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->sheetGround:Landroid/graphics/drawable/GradientDrawable;

    const/high16 v7, 0x437f0000    # 255.0f

    mul-float/2addr v7, v0

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v7

    invoke-virtual {v4, v7}, Landroid/graphics/drawable/GradientDrawable;->setAlpha(I)V

    .line 1221
    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->scroll:Landroid/widget/ScrollView;

    invoke-virtual {v4, v0}, Landroid/widget/ScrollView;->setAlpha(F)V

    .line 1222
    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->scroll:Landroid/widget/ScrollView;

    invoke-virtual {v4, v3}, Landroid/widget/ScrollView;->setTranslationY(F)V

    .line 1223
    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->header:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;

    if-eqz v4, :cond_5f

    .line 1224
    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->header:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;

    invoke-virtual {v4, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->setAlpha(F)V

    .line 1225
    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->header:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;

    const/high16 v7, 0x42480000    # 50.0f

    invoke-direct {p0, v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->px(F)I

    move-result v7

    int-to-float v7, v7

    invoke-static {p1, p2, v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMotion;->headerY(FFF)F

    move-result v7

    invoke-virtual {v4, v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->setTranslationY(F)V

    .line 1227
    :cond_5f
    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMotion;->travel(F)F

    move-result v4

    invoke-static {p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMotion;->travel(F)F

    move-result v7

    invoke-static {v4, v7}, Ljava/lang/Math;->min(FF)F

    move-result v4

    sub-float/2addr v5, v4

    const/high16 v4, 0x41900000    # 18.0f

    invoke-direct {p0, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->px(F)I

    move-result v4

    int-to-float v4, v4

    mul-float/2addr v5, v4

    .line 1228
    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->mediaDock:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;

    invoke-virtual {v4, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->setAlpha(F)V

    .line 1229
    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->mediaDock:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;

    invoke-virtual {v4, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->setTranslationY(F)V

    .line 1230
    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->footerActions:Landroid/view/View;

    if-eqz v4, :cond_8c

    .line 1231
    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->footerActions:Landroid/view/View;

    invoke-virtual {v4, v0}, Landroid/view/View;->setAlpha(F)V

    .line 1232
    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->footerActions:Landroid/view/View;

    invoke-virtual {v4, v5}, Landroid/view/View;->setTranslationY(F)V

    .line 1235
    :cond_8c
    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->editor:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    if-eqz v4, :cond_95

    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->editor:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    invoke-virtual {v4, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->setAlpha(F)V

    .line 1237
    :cond_95
    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->popup:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;

    if-eqz v4, :cond_9e

    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->popup:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;

    invoke-virtual {v4, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->setAlpha(F)V

    .line 1238
    :cond_9e
    invoke-static {p1, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMotion;->visible(FF)Z

    move-result v4

    .line 1239
    const/4 v5, 0x0

    if-eqz v4, :cond_a7

    move v7, v5

    goto :goto_a8

    :cond_a7
    const/4 v7, 0x4

    .line 1240
    :goto_a8
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->getVisibility()I

    move-result v8

    if-eq v8, v7, :cond_b1

    invoke-virtual {p0, v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->setVisibility(I)V

    .line 1241
    :cond_b1
    cmpl-float v6, p1, v6

    if-lez v6, :cond_b7

    const/4 v6, 0x1

    goto :goto_b8

    :cond_b7
    move v6, v5

    .line 1242
    :goto_b8
    if-nez v6, :cond_c7

    iget-object v7, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->pager:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;

    invoke-virtual {v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->currentPage()I

    move-result v7

    if-eqz v7, :cond_c7

    iget-object v7, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->pager:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;

    invoke-virtual {v7, v5, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->setPage(IZ)V

    .line 1245
    :cond_c7
    if-nez v6, :cond_cc

    invoke-static {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditor;->cancelUnlock(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    .line 1246
    :cond_cc
    if-nez v6, :cond_dc

    iget-object v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->editor:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    if-eqz v5, :cond_dc

    .line 1247
    iget-object v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->main:Landroid/os/Handler;

    new-instance v7, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda41;

    invoke-direct {v7, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda41;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    invoke-virtual {v5, v7}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1253
    :cond_dc
    if-nez v6, :cond_ec

    iget-object v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->popup:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;

    if-eqz v5, :cond_ec

    .line 1254
    iget-object v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->main:Landroid/os/Handler;

    new-instance v7, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda42;

    invoke-direct {v7, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda42;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    invoke-virtual {v5, v7}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1259
    :cond_ec
    invoke-direct {p0, v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->setListening(Z)V

    .line 1260
    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsed;->setExpansion(F)V

    .line 1261
    iget-boolean v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->motionLog:Z

    if-eqz v5, :cond_14a

    .line 1262
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "motion e="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v5, " s="

    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " content="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " header="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " contentY="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " travel="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " visible="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "ShoalQs"

    invoke-static {p2, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1265
    :cond_14a
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->syncCollapsible()V

    .line 1266
    return-void
.end method

.method private applyInsets(Landroid/view/WindowInsets;)V
    .registers 9

    .line 492
    if-nez p1, :cond_6

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->getRootWindowInsets()Landroid/view/WindowInsets;

    move-result-object p1

    .line 493
    :cond_6
    nop

    .line 494
    const/4 v0, 0x0

    if-eqz p1, :cond_1c

    .line 495
    invoke-static {}, Landroid/view/WindowInsets$Type;->systemBars()I

    move-result v1

    invoke-static {}, Landroid/view/WindowInsets$Type;->displayCutout()I

    move-result v2

    or-int/2addr v1, v2

    invoke-virtual {p1, v1}, Landroid/view/WindowInsets;->getInsetsIgnoringVisibility(I)Landroid/graphics/Insets;

    move-result-object v1

    .line 496
    iget v2, v1, Landroid/graphics/Insets;->top:I

    .line 497
    iget v1, v1, Landroid/graphics/Insets;->bottom:I

    goto :goto_1e

    .line 494
    :cond_1c
    move v1, v0

    move v2, v1

    .line 499
    :goto_1e
    if-nez v2, :cond_38

    .line 500
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const-string v4, "dimen"

    const-string v5, "android"

    const-string v6, "status_bar_height"

    invoke-virtual {v3, v6, v4, v5}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v3

    .line 501
    if-eqz v3, :cond_38

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    .line 510
    :cond_38
    const/4 v3, 0x0

    invoke-direct {p0, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->px(F)I

    move-result v3

    .line 512
    nop

    .line 513
    if-eqz p1, :cond_56

    .line 515
    :try_start_40
    invoke-static {}, Landroid/view/WindowInsets$Type;->displayCutout()I

    move-result v4

    invoke-virtual {p1, v4}, Landroid/view/WindowInsets;->getInsetsIgnoringVisibility(I)Landroid/graphics/Insets;

    move-result-object p1

    .line 516
    iget v4, p1, Landroid/graphics/Insets;->left:I
    :try_end_4a
    .catchall {:try_start_40 .. :try_end_4a} :catchall_51

    .line 517
    :try_start_4a
    iget v0, p1, Landroid/graphics/Insets;->right:I
    :try_end_4c
    .catchall {:try_start_4a .. :try_end_4c} :catchall_4f

    .line 519
    move p1, v0

    move v0, v4

    goto :goto_57

    .line 518
    :catchall_4f
    move-exception p1

    goto :goto_53

    :catchall_51
    move-exception p1

    move v4, v0

    :goto_53
    move p1, v0

    move v0, v4

    goto :goto_57

    .line 513
    :cond_56
    move p1, v0

    .line 521
    :goto_57
    invoke-static {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->windowTop(Landroid/view/View;)I

    move-result v4

    .line 522
    invoke-static {v2, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalLayout;->insetOverlap(II)I

    move-result v2

    iget v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->topGap:I

    int-to-float v5, v5

    invoke-direct {p0, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->px(F)I

    move-result v5

    add-int/2addr v2, v5

    .line 523
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->getRootView()Landroid/view/View;

    move-result-object v5

    .line 524
    if-eqz v5, :cond_83

    if-eq v5, p0, :cond_83

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->getHeight()I

    move-result v6

    if-lez v6, :cond_83

    .line 525
    invoke-virtual {v5}, Landroid/view/View;->getHeight()I

    move-result v5

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->getHeight()I

    move-result v6

    add-int/2addr v4, v6

    sub-int/2addr v5, v4

    invoke-static {v1, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalLayout;->insetOverlap(II)I

    move-result v1

    .line 527
    :cond_83
    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->column:Landroid/widget/LinearLayout;

    invoke-virtual {v4}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v4

    check-cast v4, Landroid/widget/FrameLayout$LayoutParams;

    .line 528
    if-eqz v4, :cond_a9

    iget v5, v4, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    add-int/2addr v0, v3

    if-ne v5, v0, :cond_a0

    iget v5, v4, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    if-ne v5, v2, :cond_a0

    iget v5, v4, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    add-int v6, v3, p1

    if-ne v5, v6, :cond_a0

    iget v5, v4, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    if-eq v5, v3, :cond_a9

    .line 530
    :cond_a0
    add-int/2addr p1, v3

    invoke-virtual {v4, v0, v2, p1, v3}, Landroid/widget/FrameLayout$LayoutParams;->setMargins(IIII)V

    .line 531
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->column:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v4}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 533
    :cond_a9
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->column:Landroid/widget/LinearLayout;

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getPaddingBottom()I

    move-result p1

    if-eq p1, v1, :cond_c8

    .line 534
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->column:Landroid/widget/LinearLayout;

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->column:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getPaddingLeft()I

    move-result v0

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->column:Landroid/widget/LinearLayout;

    invoke-virtual {v2}, Landroid/widget/LinearLayout;->getPaddingTop()I

    move-result v2

    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->column:Landroid/widget/LinearLayout;

    invoke-virtual {v3}, Landroid/widget/LinearLayout;->getPaddingRight()I

    move-result v3

    invoke-virtual {p1, v0, v2, v3, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 537
    :cond_c8
    return-void
.end method

.method private applyMirror()V
    .registers 5

    .line 1374
    const/high16 v0, 0x3f800000    # 1.0f

    iget v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->mirror:F

    sub-float/2addr v0, v1

    .line 1375
    const/4 v1, 0x0

    :goto_6
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->sheet:Landroid/widget/LinearLayout;

    invoke-virtual {v2}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v2

    if-ge v1, v2, :cond_1e

    .line 1376
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->sheet:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 1377
    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->brightness:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;

    if-eq v2, v3, :cond_1b

    invoke-virtual {v2, v0}, Landroid/view/View;->setAlpha(F)V

    .line 1375
    :cond_1b
    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    .line 1379
    :cond_1e
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->brightness:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;

    invoke-virtual {v1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->setRowAlpha(F)V

    .line 1380
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->contentAlphaNow()F

    move-result v1

    .line 1381
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->header:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;

    if-eqz v2, :cond_35

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->header:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->headerAlphaNow()F

    move-result v3

    mul-float/2addr v3, v0

    invoke-virtual {v2, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->setAlpha(F)V

    .line 1382
    :cond_35
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->mediaDock:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;

    mul-float/2addr v1, v0

    invoke-virtual {v2, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->setAlpha(F)V

    .line 1383
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->footerActions:Landroid/view/View;

    if-eqz v0, :cond_44

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->footerActions:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setAlpha(F)V

    .line 1384
    :cond_44
    return-void
.end method

.method private bindGrid(Landroid/content/ContentResolver;)V
    .registers 4

    .line 830
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->gridResolver:Landroid/content/ContentResolver;

    if-ne v0, p1, :cond_b

    if-eqz p1, :cond_a

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->gridKeysObserver:Landroid/database/ContentObserver;

    if-eqz v0, :cond_b

    :cond_a
    return-void

    .line 831
    :cond_b
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->gridResolver:Landroid/content/ContentResolver;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->gridKeysObserver:Landroid/database/ContentObserver;

    invoke-static {v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGridKeys;->unwatch(Landroid/content/ContentResolver;Landroid/database/ContentObserver;)V

    .line 832
    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->gridResolver:Landroid/content/ContentResolver;

    .line 833
    if-nez p1, :cond_18

    const/4 v0, 0x0

    goto :goto_21

    :cond_18
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda12;

    invoke-direct {v0, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda12;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    invoke-static {p1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGridKeys;->watch(Landroid/content/ContentResolver;Ljava/lang/Runnable;)Landroid/database/ContentObserver;

    move-result-object v0

    :goto_21
    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->gridKeysObserver:Landroid/database/ContentObserver;

    .line 834
    if-eqz p1, :cond_2c

    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->gridKeysObserver:Landroid/database/ContentObserver;

    if-nez p1, :cond_2c

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->retryTiles()V

    .line 835
    :cond_2c
    return-void
.end method

.method private static boolOf(Ljava/lang/Object;)Z
    .registers 2

    .line 801
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v0, p0}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method private static cancel(Lkotlinx/coroutines/Job;)V
    .registers 3

    .line 788
    if-nez p0, :cond_3

    return-void

    .line 790
    :cond_3
    const/4 v0, 0x0

    :try_start_4
    invoke-interface {p0, v0}, Lkotlinx/coroutines/Job;->cancel(Ljava/util/concurrent/CancellationException;)V
    :try_end_7
    .catchall {:try_start_4 .. :try_end_7} :catchall_8

    .line 793
    goto :goto_10

    .line 791
    :catchall_8
    move-exception p0

    .line 792
    const-string v0, "ShoalQs"

    const-string v1, "job cancel"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 794
    :goto_10
    return-void
.end method

.method private cancelTileRetry()V
    .registers 3

    .line 865
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->tileRetry:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$TileBoundary;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 866
    const/16 v0, 0xfa

    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->retryDelay:I

    .line 867
    return-void
.end method

.method private static clamp(III)I
    .registers 3

    .line 355
    if-ge p0, p1, :cond_3

    goto :goto_7

    :cond_3
    invoke-static {p0, p2}, Ljava/lang/Math;->min(II)I

    move-result p1

    :goto_7
    return p1
.end method

.method private clearEditorArea()V
    .registers 3

    .line 1877
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->editorAreaSet:Z

    if-nez v0, :cond_5

    return-void

    .line 1878
    :cond_5
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->adapter:Lcom/android/systemui/samsung/quicksetting/SecQSPanelComposeAdapter;

    iget-object v0, v0, Lcom/android/systemui/samsung/quicksetting/SecQSPanelComposeAdapter;->slidableAreas:Ljava/util/Map;

    const-string v1, "ShoalEditor"

    invoke-interface {v0, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1879
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->editorAreaSet:Z

    .line 1880
    return-void
.end method

.method private clearPagerAreas()V
    .registers 5

    .line 1697
    const/4 v0, 0x0

    move v1, v0

    :goto_2
    iget v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->pagerAreaCount:I

    if-ge v1, v2, :cond_14

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->adapter:Lcom/android/systemui/samsung/quicksetting/SecQSPanelComposeAdapter;

    iget-object v2, v2, Lcom/android/systemui/samsung/quicksetting/SecQSPanelComposeAdapter;->slidableAreas:Ljava/util/Map;

    invoke-static {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->pagerAreaKey(I)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 1698
    :cond_14
    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->pagerAreaCount:I

    .line 1699
    return-void
.end method

.method private clearSliderArea()V
    .registers 3

    .line 1667
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->sliderAreaSet:Z

    if-nez v0, :cond_5

    return-void

    .line 1668
    :cond_5
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->adapter:Lcom/android/systemui/samsung/quicksetting/SecQSPanelComposeAdapter;

    iget-object v0, v0, Lcom/android/systemui/samsung/quicksetting/SecQSPanelComposeAdapter;->slidableAreas:Ljava/util/Map;

    const-string v1, "ShoalBrightness"

    invoke-interface {v0, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1669
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->sliderAreaSet:Z

    .line 1670
    return-void
.end method

.method private clearTileAreas()V
    .registers 6

    .line 1730
    const/4 v0, 0x0

    move v1, v0

    :goto_2
    iget v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->tileAreaCount:I

    if-ge v1, v2, :cond_23

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->adapter:Lcom/android/systemui/samsung/quicksetting/SecQSPanelComposeAdapter;

    iget-object v2, v2, Lcom/android/systemui/samsung/quicksetting/SecQSPanelComposeAdapter;->nonCollapsibleAreas:Ljava/util/Map;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "ShoalTile"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 1731
    :cond_23
    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->tileAreaCount:I

    .line 1732
    return-void
.end method

.method static contentCapPx(Landroid/content/Context;)I
    .registers 3

    .line 87
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget v0, v0, Landroid/content/res/Configuration;->orientation:I
    :try_end_a
    .catchall {:try_start_0 .. :try_end_a} :catchall_12

    const/4 v1, 0x2

    if-ne v0, v1, :cond_11

    .line 88
    const p0, 0x7fffffff

    return p0

    .line 91
    :cond_11
    goto :goto_13

    .line 90
    :catchall_12
    move-exception v0

    .line 92
    :goto_13
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    const/high16 v0, 0x43c00000    # 384.0f

    mul-float/2addr p0, v0

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0
.end method

.method private fadeEdit(FLjava/lang/Runnable;)V
    .registers 6

    .line 1788
    :try_start_0
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->editFade:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_9

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->editFade:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    .line 1789
    :cond_9
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->editT:F

    const/4 v1, 0x2

    new-array v1, v1, [F

    const/4 v2, 0x0

    aput v0, v1, v2

    const/4 v0, 0x1

    aput p1, v1, v0

    invoke-static {v1}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v0

    .line 1790
    iget v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->editT:F

    sub-float v1, p1, v1

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    const/high16 v2, 0x43fa0000    # 500.0f

    mul-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    int-to-long v1, v1

    invoke-virtual {v0, v1, v2}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 1791
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 1792
    new-instance v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda17;

    invoke-direct {v1, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda17;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 1796
    new-instance v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$3;

    invoke-direct {v1, p0, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$3;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;Ljava/lang/Runnable;)V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 1810
    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->editFade:Landroid/animation/ValueAnimator;

    .line 1811
    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V
    :try_end_44
    .catchall {:try_start_0 .. :try_end_44} :catchall_45

    .line 1817
    goto :goto_55

    .line 1812
    :catchall_45
    move-exception v0

    .line 1813
    const-string v1, "ShoalQs"

    const-string v2, "editor fade"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1814
    iput p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->editT:F

    .line 1815
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->applyEditFade()V

    .line 1816
    invoke-static {p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->guarded(Ljava/lang/Runnable;)V

    .line 1818
    :goto_55
    return-void
.end method

.method private findShadeRepository()Lcom/android/systemui/shade/data/repository/ShadeRepositoryImpl;
    .registers 5

    .line 1164
    const-string v0, "ShoalQs"

    const/4 v1, 0x0

    :try_start_3
    sget-object v2, Lcom/android/systemui/Dependency;->sDependency:Lcom/android/systemui/Dependency;

    .line 1165
    if-eqz v2, :cond_e

    const-class v3, Lcom/android/systemui/shade/data/repository/ShadeRepository;

    invoke-virtual {v2, v3}, Lcom/android/systemui/Dependency;->getDependencyInner(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    goto :goto_f

    :cond_e
    move-object v2, v1

    .line 1166
    :goto_f
    instance-of v3, v2, Lcom/android/systemui/shade/data/repository/ShadeRepositoryImpl;

    if-eqz v3, :cond_16

    check-cast v2, Lcom/android/systemui/shade/data/repository/ShadeRepositoryImpl;

    return-object v2

    .line 1167
    :cond_16
    const-string v2, "motion: no ShadeRepositoryImpl, the panel follows the QS expansion only"

    invoke-static {v0, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1b
    .catchall {:try_start_3 .. :try_end_1b} :catchall_1c

    .line 1170
    goto :goto_22

    .line 1168
    :catchall_1c
    move-exception v2

    .line 1169
    const-string v3, "motion: ShadeRepository"

    invoke-static {v0, v3, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1171
    :goto_22
    return-object v1
.end method

.method private finishEditFade()V
    .registers 3

    .line 1829
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->editFade:Landroid/animation/ValueAnimator;

    const/4 v1, 0x0

    if-eqz v0, :cond_c

    .line 1830
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->editFade:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    .line 1831
    iput-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->editFade:Landroid/animation/ValueAnimator;

    .line 1833
    :cond_c
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->editFadingOut:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    if-eqz v0, :cond_17

    .line 1834
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->editFadingOut:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    invoke-virtual {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->removeView(Landroid/view/View;)V

    .line 1835
    iput-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->editFadingOut:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    .line 1837
    :cond_17
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->editor:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    if-eqz v0, :cond_1e

    const/high16 v0, 0x3f800000    # 1.0f

    goto :goto_1f

    :cond_1e
    const/4 v0, 0x0

    :goto_1f
    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->editT:F

    .line 1838
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->editor:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    if-nez v0, :cond_30

    .line 1839
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->scroll:Landroid/widget/ScrollView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->setVisibility(I)V

    .line 1840
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->column:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 1842
    :cond_30
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->applyEditFade()V

    .line 1843
    return-void
.end method

.method private static floatOf(Ljava/lang/Object;)F
    .registers 2

    .line 797
    instance-of v0, p0, Ljava/lang/Number;

    if-eqz v0, :cond_b

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->floatValue()F

    move-result p0

    goto :goto_c

    :cond_b
    const/4 p0, 0x0

    :goto_c
    return p0
.end method

.method private follow()V
    .registers 8

    .line 1299
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->mirror:F

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-lez v0, :cond_a

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->applyMirror()V

    .line 1300
    :cond_a
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->contentAlphaNow()F

    move-result v0

    .line 1301
    iget v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->appliedE:F

    cmpl-float v2, v2, v1

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-lez v2, :cond_18

    move v2, v3

    goto :goto_19

    :cond_18
    move v2, v4

    .line 1304
    :goto_19
    iget-object v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->player:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;

    if-eqz v5, :cond_38

    .line 1305
    iget-object v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->player:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;

    invoke-virtual {v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->getAlpha()F

    move-result v5

    cmpl-float v5, v5, v0

    if-eqz v5, :cond_2c

    iget-object v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->player:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;

    invoke-virtual {v5, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->setAlpha(F)V

    .line 1306
    :cond_2c
    if-nez v2, :cond_38

    iget-object v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->main:Landroid/os/Handler;

    new-instance v6, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda3;

    invoke-direct {v6, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda3;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    invoke-virtual {v5, v6}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1313
    :cond_38
    iget-object v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->notesPage:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;

    if-eqz v5, :cond_7e

    .line 1314
    iget-object v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->scroll:Landroid/widget/ScrollView;

    invoke-virtual {v5}, Landroid/widget/ScrollView;->getTranslationY()F

    move-result v5

    .line 1315
    iget-object v6, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->notesPage:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;

    invoke-virtual {v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->getAlpha()F

    move-result v6

    cmpl-float v6, v6, v0

    if-eqz v6, :cond_51

    iget-object v6, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->notesPage:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;

    invoke-virtual {v6, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->setAlpha(F)V

    .line 1316
    :cond_51
    iget-object v6, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->notesPage:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;

    invoke-virtual {v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->getTranslationY()F

    move-result v6

    cmpl-float v6, v6, v5

    if-eqz v6, :cond_60

    iget-object v6, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->notesPage:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;

    invoke-virtual {v6, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->setTranslationY(F)V

    .line 1317
    :cond_60
    iget-object v6, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->notesIndicator:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost$Indicator;

    invoke-virtual {v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost$Indicator;->getAlpha()F

    move-result v6

    cmpl-float v6, v6, v0

    if-eqz v6, :cond_6f

    iget-object v6, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->notesIndicator:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost$Indicator;

    invoke-virtual {v6, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost$Indicator;->setAlpha(F)V

    .line 1318
    :cond_6f
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->notesIndicator:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost$Indicator;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost$Indicator;->getTranslationY()F

    move-result v0

    cmpl-float v0, v0, v5

    if-eqz v0, :cond_7e

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->notesIndicator:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost$Indicator;

    invoke-virtual {v0, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost$Indicator;->setTranslationY(F)V

    .line 1320
    :cond_7e
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->notesHost:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost;

    if-eqz v0, :cond_af

    .line 1321
    if-nez v2, :cond_93

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->notesHost:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost;->fraction()F

    move-result v0

    cmpl-float v0, v0, v1

    if-lez v0, :cond_93

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->notesHost:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost;

    invoke-virtual {v0, v4, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost;->showNotes(ZZ)V

    .line 1322
    :cond_93
    if-eqz v2, :cond_aa

    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->appliedOpen:Z

    if-nez v0, :cond_aa

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->notesOn()Z

    move-result v0

    if-eqz v0, :cond_aa

    invoke-static {}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->consumeOpenNotes()Z

    move-result v0

    if-eqz v0, :cond_aa

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->notesHost:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost;

    invoke-virtual {v0, v3, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost;->showNotes(ZZ)V

    .line 1323
    :cond_aa
    iput-boolean v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->appliedOpen:Z

    .line 1324
    invoke-direct {p0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->notesShowing(Z)V

    .line 1330
    :cond_af
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->editor:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    if-nez v0, :cond_c1

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->editFadingOut:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    if-nez v0, :cond_c1

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->editFade:Landroid/animation/ValueAnimator;

    if-nez v0, :cond_c1

    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->editT:F

    cmpl-float v0, v0, v1

    if-lez v0, :cond_c4

    :cond_c1
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->applyEditFade()V

    .line 1331
    :cond_c4
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->editor:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    if-eqz v0, :cond_da

    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->appliedE:F

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditor;->leavesEditing(F)Z

    move-result v0

    if-eqz v0, :cond_da

    .line 1332
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->main:Landroid/os/Handler;

    new-instance v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda4;

    invoke-direct {v1, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda4;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1337
    :cond_da
    return-void
.end method

.method private followExpansion()V
    .registers 3

    .line 1289
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->following:Z

    if-eqz v0, :cond_5

    return-void

    .line 1290
    :cond_5
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->following:Z

    .line 1292
    const/4 v0, 0x0

    :try_start_9
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->follow()V
    :try_end_c
    .catchall {:try_start_9 .. :try_end_c} :catchall_10

    .line 1294
    iput-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->following:Z

    .line 1295
    nop

    .line 1296
    return-void

    .line 1294
    :catchall_10
    move-exception v1

    iput-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->following:Z

    .line 1295
    throw v1
.end method

.method private static guarded(Ljava/lang/Runnable;)V
    .registers 3

    .line 376
    :try_start_0
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V
    :try_end_3
    .catchall {:try_start_0 .. :try_end_3} :catchall_4

    .line 379
    goto :goto_c

    .line 377
    :catchall_4
    move-exception p0

    .line 378
    const-string v0, "ShoalQs"

    const-string v1, "callback failed"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 380
    :goto_c
    return-void
.end method

.method private headerAlphaNow()F
    .registers 3

    .line 1393
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->appliedE:F

    const/4 v1, 0x0

    cmpg-float v0, v0, v1

    if-gez v0, :cond_a

    const/high16 v0, 0x3f800000    # 1.0f

    goto :goto_12

    :cond_a
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->appliedE:F

    iget v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->appliedS:F

    invoke-static {v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMotion;->headerAlpha(FF)F

    move-result v0

    :goto_12
    return v0
.end method

.method private hostUser()I
    .registers 2

    .line 858
    :try_start_0
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->host:Lcom/android/systemui/qs/QSHost;

    invoke-interface {v0}, Lcom/android/systemui/qs/QSHost;->getUserId()I

    move-result v0
    :try_end_6
    .catchall {:try_start_0 .. :try_end_6} :catchall_7

    return v0

    .line 859
    :catchall_7
    move-exception v0

    .line 860
    const/4 v0, -0x1

    return v0
.end method

.method static synthetic lambda$onMain$0(Ljava/lang/Runnable;)V
    .registers 1

    .line 371
    invoke-static {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->guarded(Ljava/lang/Runnable;)V

    return-void
.end method

.method private layoutPages(Ljava/util/ArrayList;Ljava/util/List;)I
    .registers 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;",
            ">;",
            "Ljava/util/List<",
            "Lcom/android/systemui/samsung/quicksetting/shoal/ShoalJunctions$Page;",
            ">;)I"
        }
    .end annotation

    .line 1029
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v0

    .line 1030
    const/4 v1, 0x0

    move v2, v1

    :goto_6
    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->pager:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;

    invoke-virtual {v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->getChildCount()I

    move-result v3

    if-ge v2, v3, :cond_1c

    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->pager:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;

    invoke-virtual {v3, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/view/ViewGroup;

    invoke-virtual {v3}, Landroid/view/ViewGroup;->removeAllViews()V

    add-int/lit8 v2, v2, 0x1

    goto :goto_6

    .line 1031
    :cond_1c
    :goto_1c
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->pager:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;

    invoke-virtual {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->getChildCount()I

    move-result v2

    const/4 v3, 0x1

    if-le v2, v0, :cond_32

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->pager:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;

    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->pager:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;

    invoke-virtual {v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->getChildCount()I

    move-result v4

    sub-int/2addr v4, v3

    invoke-virtual {v2, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->removeViewAt(I)V

    goto :goto_1c

    .line 1032
    :cond_32
    :goto_32
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->pager:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;

    invoke-virtual {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->getChildCount()I

    move-result v2

    if-ge v2, v0, :cond_50

    .line 1033
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->pager:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;

    new-instance v4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-direct {v4, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;-><init>(Landroid/content/Context;)V

    new-instance v5, Landroid/view/ViewGroup$LayoutParams;

    const/4 v6, -0x1

    const/4 v7, -0x2

    invoke-direct {v5, v6, v7}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v4, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_32

    .line 1036
    :cond_50
    move v2, v1

    :goto_51
    if-ge v2, v0, :cond_a8

    .line 1037
    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->pager:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;

    invoke-virtual {v4, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;

    .line 1038
    invoke-interface {p2, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalJunctions$Page;

    .line 1039
    iget-object v6, v5, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalJunctions$Page;->wide:[I

    array-length v6, v6

    iget-object v7, v5, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalJunctions$Page;->junctionAt:[I

    invoke-virtual {v4, v6, v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->setStructure(I[I)V

    .line 1040
    iget-object v6, v5, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalJunctions$Page;->wide:[I

    array-length v7, v6

    move v8, v1

    :goto_6d
    if-ge v8, v7, :cond_7d

    aget v9, v6, v8

    invoke-virtual {p1, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Landroid/view/View;

    invoke-virtual {v4, v9}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->addView(Landroid/view/View;)V

    add-int/lit8 v8, v8, 0x1

    goto :goto_6d

    .line 1041
    :cond_7d
    iget-object v6, v5, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalJunctions$Page;->junctionTiles:[I

    array-length v7, v6

    move v8, v1

    :goto_81
    if-ge v8, v7, :cond_91

    aget v9, v6, v8

    invoke-virtual {p1, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Landroid/view/View;

    invoke-virtual {v4, v9}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->addView(Landroid/view/View;)V

    add-int/lit8 v8, v8, 0x1

    goto :goto_81

    .line 1042
    :cond_91
    iget-object v5, v5, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalJunctions$Page;->circles:[I

    array-length v6, v5

    move v7, v1

    :goto_95
    if-ge v7, v6, :cond_a5

    aget v8, v5, v7

    invoke-virtual {p1, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroid/view/View;

    invoke-virtual {v4, v8}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->addView(Landroid/view/View;)V

    add-int/lit8 v7, v7, 0x1

    goto :goto_95

    .line 1036
    :cond_a5
    add-int/lit8 v2, v2, 0x1

    goto :goto_51

    .line 1045
    :cond_a8
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditor;->available(Landroid/content/Context;)Z

    move-result p1

    iput-boolean p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->editorAvailable:Z

    .line 1046
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->footerEdit:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton;

    iget-boolean p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->editorAvailable:Z

    const/16 v2, 0x8

    if-eqz p2, :cond_bc

    move p2, v1

    goto :goto_bd

    :cond_bc
    move p2, v2

    :goto_bd
    invoke-virtual {p1, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton;->setVisibility(I)V

    .line 1048
    if-ne v0, v3, :cond_d3

    iget-boolean p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->editorAvailable:Z

    if-eqz p1, :cond_d3

    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->pager:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;

    invoke-virtual {p1, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;

    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->editCell:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton;

    invoke-virtual {p1, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->addView(Landroid/view/View;)V

    .line 1050
    :cond_d3
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->dots:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;

    invoke-virtual {p1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;->setCount(I)V

    .line 1051
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->footer:Landroid/widget/FrameLayout;

    if-le v0, v3, :cond_de

    move p2, v1

    goto :goto_df

    :cond_de
    move p2, v2

    :goto_df
    invoke-virtual {p1, p2}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 1053
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->dots:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->notesOn()Z

    move-result p2

    if-eqz p2, :cond_eb

    goto :goto_ec

    :cond_eb
    move v2, v1

    :goto_ec
    invoke-virtual {p1, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;->setVisibility(I)V

    .line 1054
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->syncNotesIndicator()V

    .line 1056
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->pager:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;

    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->pager:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;

    invoke-virtual {p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->currentPage()I

    move-result p2

    invoke-virtual {p1, p2, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->setPage(IZ)V

    .line 1057
    if-gt v0, v3, :cond_102

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->clearPagerAreas()V

    .line 1058
    :cond_102
    return v0
.end method

.method private loadColors()V
    .registers 4

    .line 390
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->theme:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->load(Landroid/content/Context;)V

    .line 391
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->theme:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;

    iget-boolean v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->night:Z

    iput-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->night:Z

    .line 392
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->theme:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;

    iget v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->tileActiveFill:I

    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->colorActive:I

    .line 393
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->theme:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;

    iget v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->tileActiveContent:I

    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->colorOnActive:I

    .line 394
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->theme:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;

    iget v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->tileInactiveFill:I

    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->colorOff:I

    .line 395
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->theme:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;

    iget v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->tileInactiveContent:I

    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->colorOnOff:I

    .line 396
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->theme:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;

    iget v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->ink:I

    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->colorInk:I

    .line 397
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->theme:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;

    iget v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->card:I

    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->colorCard:I

    .line 398
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->theme:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;

    iget v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->hairline:I

    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->colorHairline:I

    .line 399
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->theme:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;

    iget v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->outline:I

    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->colorOutline:I

    .line 400
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->theme:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;

    iget v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->muted:I

    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->colorMuted:I

    .line 401
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->theme:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;

    iget v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->accent:I

    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->colorAccent:I

    .line 402
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->theme:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;

    iget v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->accentFill:I

    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->colorAccentFill:I

    .line 403
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->theme:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;

    iget v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->accentDim:I

    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->colorAccentDim:I

    .line 404
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->theme:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;

    iget v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->brightnessAccentGraphic:I

    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->colorAccentGraphic:I

    .line 408
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->sheetGround:Landroid/graphics/drawable/GradientDrawable;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->theme:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;

    iget v1, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->ink:I

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 409
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->sheetGround:Landroid/graphics/drawable/GradientDrawable;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, v1}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 411
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->brightness:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->restyle()V

    .line 412
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->header:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;

    if-eqz v0, :cond_7a

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->header:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->restyle()V

    .line 413
    :cond_7a
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->footerActions:Landroid/view/View;

    instance-of v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;

    if-eqz v0, :cond_87

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->footerActions:Landroid/view/View;

    check-cast v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->restyle()V

    .line 414
    :cond_87
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->dots:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;

    if-eqz v0, :cond_a2

    .line 415
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->dots:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->theme:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;

    iget v1, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->dotActive:I

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->theme:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;

    iget v2, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->dotInactive:I

    invoke-virtual {v0, v1, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;->setColors(II)V

    .line 416
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->editCell:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton;->restyle()V

    .line 417
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->footerEdit:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton;->restyle()V

    .line 419
    :cond_a2
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->mediaDock:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->restyle()V

    .line 421
    invoke-static {}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsed;->restyle()V

    .line 423
    return-void
.end method

.method private notesShowing(Z)V
    .registers 3

    .line 1467
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->notesPage:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;

    if-eqz v0, :cond_1c

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->notesPage:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;

    if-eqz p1, :cond_18

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->notesOn()Z

    move-result p1

    if-eqz p1, :cond_18

    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->notesHost:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost;

    invoke-virtual {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost;->onNotes()Z

    move-result p1

    if-eqz p1, :cond_18

    const/4 p1, 0x1

    goto :goto_19

    :cond_18
    const/4 p1, 0x0

    :goto_19
    invoke-virtual {v0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->setShowing(Z)V

    .line 1468
    :cond_1c
    return-void
.end method

.method private onNotesFraction(F)V
    .registers 3

    .line 1458
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda40;

    invoke-direct {v0, p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda40;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;F)V

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->guarded(Ljava/lang/Runnable;)V

    .line 1464
    return-void
.end method

.method private static pagerAreaKey(I)Ljava/lang/String;
    .registers 3

    .line 1642
    packed-switch p0, :pswitch_data_24

    .line 1647
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ShoalPager"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 1646
    :pswitch_17
    const-string p0, "ShoalPager3"

    return-object p0

    .line 1645
    :pswitch_1a
    const-string p0, "ShoalPager2"

    return-object p0

    .line 1644
    :pswitch_1d
    const-string p0, "ShoalPager1"

    return-object p0

    .line 1643
    :pswitch_20
    const-string p0, "ShoalPager0"

    return-object p0

    nop

    :pswitch_data_24
    .packed-switch 0x0
        :pswitch_20
        :pswitch_1d
        :pswitch_1a
        :pswitch_17
    .end packed-switch
.end method

.method private placeSlider()V
    .registers 9

    .line 1537
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 1538
    nop

    .line 1540
    const/4 v1, 0x1

    const/4 v2, 0x0

    :try_start_b
    const-string v3, "qs_show_brightness_slider"

    invoke-static {v0, v3, v1}, Landroid/provider/Settings$Secure;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v3
    :try_end_11
    .catchall {:try_start_b .. :try_end_11} :catchall_1a

    .line 1541
    :try_start_11
    const-string v4, "qs_brightness_slider_position"

    invoke-static {v0, v4, v2}, Landroid/provider/Settings$Secure;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0
    :try_end_17
    .catchall {:try_start_11 .. :try_end_17} :catchall_18

    .line 1543
    goto :goto_1d

    .line 1542
    :catchall_18
    move-exception v0

    goto :goto_1c

    :catchall_1a
    move-exception v0

    move v3, v1

    :goto_1c
    move v0, v2

    .line 1544
    :goto_1d
    if-eqz v3, :cond_29

    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->brightness:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;

    invoke-virtual {v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->available()Z

    move-result v3

    if-eqz v3, :cond_29

    move v3, v1

    goto :goto_2a

    :cond_29
    move v3, v2

    .line 1545
    :goto_2a
    if-eqz v3, :cond_2e

    move v3, v2

    goto :goto_30

    :cond_2e
    const/16 v3, 0x8

    .line 1546
    :goto_30
    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->brightness:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;

    invoke-virtual {v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->getVisibility()I

    move-result v4

    if-eq v4, v3, :cond_3d

    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->brightness:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;

    invoke-virtual {v4, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->setVisibility(I)V

    .line 1547
    :cond_3d
    if-ne v0, v1, :cond_47

    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->sheet:Landroid/widget/LinearLayout;

    invoke-virtual {v3}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v3

    sub-int/2addr v3, v1

    goto :goto_48

    :cond_47
    move v3, v2

    .line 1548
    :goto_48
    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->sheet:Landroid/widget/LinearLayout;

    iget-object v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->brightness:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->indexOfChild(Landroid/view/View;)I

    move-result v4

    .line 1549
    if-ltz v4, :cond_94

    if-eq v4, v3, :cond_94

    .line 1550
    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->brightness:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;

    invoke-virtual {v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    .line 1551
    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->sheet:Landroid/widget/LinearLayout;

    iget-object v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->brightness:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->removeView(Landroid/view/View;)V

    .line 1552
    instance-of v4, v3, Landroid/widget/LinearLayout$LayoutParams;

    if-eqz v4, :cond_85

    .line 1553
    move-object v4, v3

    check-cast v4, Landroid/widget/LinearLayout$LayoutParams;

    .line 1555
    const/high16 v5, 0x41200000    # 10.0f

    const/high16 v6, 0x41400000    # 12.0f

    if-ne v0, v1, :cond_70

    :cond_6e
    move v7, v6

    goto :goto_75

    :cond_70
    iget-object v7, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->header:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;

    if-eqz v7, :cond_6e

    move v7, v5

    :goto_75
    invoke-direct {p0, v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->px(F)I

    move-result v7

    iput v7, v4, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1556
    if-ne v0, v1, :cond_7e

    goto :goto_7f

    :cond_7e
    move v5, v6

    :goto_7f
    invoke-direct {p0, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->px(F)I

    move-result v5

    iput v5, v4, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 1558
    :cond_85
    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->sheet:Landroid/widget/LinearLayout;

    iget-object v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->brightness:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;

    if-ne v0, v1, :cond_91

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->sheet:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v2

    :cond_91
    invoke-virtual {v4, v5, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 1560
    :cond_94
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->syncCollapsible()V

    .line 1561
    return-void
.end method

.method private putSlidableArea(Ljava/lang/String;IIII)V
    .registers 9

    .line 1633
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->adapter:Lcom/android/systemui/samsung/quicksetting/SecQSPanelComposeAdapter;

    iget-object v0, v0, Lcom/android/systemui/samsung/quicksetting/SecQSPanelComposeAdapter;->slidableAreas:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 1634
    instance-of v1, v0, Landroidx/compose/ui/geometry/Rect;

    if-eqz v1, :cond_2b

    .line 1635
    check-cast v0, Landroidx/compose/ui/geometry/Rect;

    .line 1636
    iget v1, v0, Landroidx/compose/ui/geometry/Rect;->left:F

    int-to-float v2, p2

    cmpl-float v1, v1, v2

    if-nez v1, :cond_2b

    iget v1, v0, Landroidx/compose/ui/geometry/Rect;->top:F

    int-to-float v2, p3

    cmpl-float v1, v1, v2

    if-nez v1, :cond_2b

    iget v1, v0, Landroidx/compose/ui/geometry/Rect;->right:F

    int-to-float v2, p4

    cmpl-float v1, v1, v2

    if-nez v1, :cond_2b

    iget v0, v0, Landroidx/compose/ui/geometry/Rect;->bottom:F

    int-to-float v1, p5

    cmpl-float v0, v0, v1

    if-nez v0, :cond_2b

    return-void

    .line 1638
    :cond_2b
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->adapter:Lcom/android/systemui/samsung/quicksetting/SecQSPanelComposeAdapter;

    iget-object v0, v0, Lcom/android/systemui/samsung/quicksetting/SecQSPanelComposeAdapter;->slidableAreas:Ljava/util/Map;

    new-instance v1, Landroidx/compose/ui/geometry/Rect;

    int-to-float p2, p2

    int-to-float p3, p3

    int-to-float p4, p4

    int-to-float p5, p5

    invoke-direct {v1, p2, p3, p4, p5}, Landroidx/compose/ui/geometry/Rect;-><init>(FFFF)V

    invoke-interface {v0, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1639
    return-void
.end method

.method private px(F)I
    .registers 3

    .line 363
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->density:F

    mul-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    return p1
.end method

.method private readExpansion()F
    .registers 4

    .line 1128
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->adapter:Lcom/android/systemui/samsung/quicksetting/SecQSPanelComposeAdapter;

    iget-object v0, v0, Lcom/android/systemui/samsung/quicksetting/SecQSPanelComposeAdapter;->expansionFraction:Lkotlinx/coroutines/flow/ReadonlyStateFlow;

    invoke-virtual {v0}, Lkotlinx/coroutines/flow/ReadonlyStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->floatOf(Ljava/lang/Object;)F

    move-result v0

    .line 1129
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->shadeRepo:Lcom/android/systemui/shade/data/repository/ShadeRepositoryImpl;

    .line 1130
    if-eqz v1, :cond_28

    sget-boolean v2, Lcom/android/systemui/qs/animator/QsAnimatorState;->expandedByNotiOverScroll:Z

    if-eqz v2, :cond_28

    sget-boolean v2, Lcom/android/systemui/shade/SecPanelSplitHelper;->isEnabled:Z

    if-nez v2, :cond_28

    .line 1131
    iget-object v1, v1, Lcom/android/systemui/shade/data/repository/ShadeRepositoryImpl;->qsExpansion:Lkotlinx/coroutines/flow/ReadonlyStateFlow;

    invoke-virtual {v1}, Lkotlinx/coroutines/flow/ReadonlyStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v1

    .line 1132
    instance-of v2, v1, Ljava/lang/Number;

    if-eqz v2, :cond_28

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->floatValue()F

    move-result v0

    .line 1134
    :cond_28
    return v0
.end method

.method private readNotesPref()V
    .registers 6

    .line 1417
    const/4 v0, 0x1

    const/4 v1, 0x0

    :try_start_2
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    const-string v3, "qs_notes_page"

    invoke-static {v2, v3, v0}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v2

    if-eqz v2, :cond_14

    move v2, v0

    goto :goto_15

    :cond_14
    move v2, v1

    :goto_15
    iput-boolean v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->notesPref:Z
    :try_end_17
    .catchall {:try_start_2 .. :try_end_17} :catchall_18

    .line 1421
    goto :goto_1b

    .line 1419
    :catchall_18
    move-exception v2

    .line 1420
    iput-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->notesPref:Z

    .line 1422
    :goto_1b
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->notesHost:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost;

    if-nez v2, :cond_20

    return-void

    .line 1423
    :cond_20
    iget-boolean v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->notesPref:Z

    if-nez v2, :cond_34

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->notesHost:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost;

    invoke-virtual {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost;->fraction()F

    move-result v2

    const/4 v3, 0x0

    cmpl-float v2, v2, v3

    if-lez v2, :cond_34

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->notesHost:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost;

    invoke-virtual {v2, v1, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost;->showNotes(ZZ)V

    .line 1424
    :cond_34
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->notesIndicator:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost$Indicator;

    iget-boolean v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->notesPref:Z

    const/16 v4, 0x8

    if-eqz v3, :cond_3e

    move v3, v1

    goto :goto_3f

    :cond_3e
    move v3, v4

    :goto_3f
    invoke-virtual {v2, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost$Indicator;->setVisibility(I)V

    .line 1425
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->dots:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;

    iget-boolean v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->notesPref:Z

    if-eqz v3, :cond_49

    goto :goto_4a

    :cond_49
    move v4, v1

    :goto_4a
    invoke-virtual {v2, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;->setVisibility(I)V

    .line 1426
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->notesPage:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;

    if-eqz v2, :cond_60

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->notesPage:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;

    iget-boolean v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->listening:Z

    if-eqz v3, :cond_5c

    iget-boolean v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->notesPref:Z

    if-eqz v3, :cond_5c

    goto :goto_5d

    :cond_5c
    move v0, v1

    :goto_5d
    invoke-virtual {v2, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->setListening(Z)V

    .line 1427
    :cond_60
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->syncNotesIndicator()V

    .line 1428
    return-void
.end method

.method private readShade(F)F
    .registers 8

    .line 1153
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->shadeRepo:Lcom/android/systemui/shade/data/repository/ShadeRepositoryImpl;

    .line 1154
    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_16

    sget-object v3, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    iget-object v0, v0, Lcom/android/systemui/shade/data/repository/ShadeRepositoryImpl;->legacyExpandImmediate:Lkotlinx/coroutines/flow/ReadonlyStateFlow;

    invoke-virtual {v0}, Lkotlinx/coroutines/flow/ReadonlyStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_16

    move v0, v1

    goto :goto_17

    :cond_16
    move v0, v2

    .line 1155
    :goto_17
    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->adapter:Lcom/android/systemui/samsung/quicksetting/SecQSPanelComposeAdapter;

    iget-object v3, v3, Lcom/android/systemui/samsung/quicksetting/SecQSPanelComposeAdapter;->qqsExpansionFraction:Lkotlinx/coroutines/flow/ReadonlyStateFlow;

    invoke-virtual {v3}, Lkotlinx/coroutines/flow/ReadonlyStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v3

    .line 1156
    instance-of v4, v3, Ljava/lang/Number;

    const/high16 v5, 0x3f800000    # 1.0f

    if-eqz v4, :cond_30

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->floatValue()F

    move-result v3

    invoke-static {v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMotion;->clean(F)F

    move-result v3

    goto :goto_31

    :cond_30
    move v3, v5

    .line 1157
    :goto_31
    if-eqz v0, :cond_3a

    cmpg-float v4, v3, v5

    if-gez v4, :cond_3a

    iput-boolean v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->shadeLatched:Z

    goto :goto_47

    .line 1158
    :cond_3a
    if-nez v0, :cond_47

    cmpl-float v1, v3, v5

    if-gez v1, :cond_45

    const/4 v1, 0x0

    cmpg-float p1, p1, v1

    if-gtz p1, :cond_47

    :cond_45
    iput-boolean v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->shadeLatched:Z

    .line 1159
    :cond_47
    :goto_47
    if-nez v0, :cond_4d

    iget-boolean p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->shadeLatched:Z

    if-eqz p1, :cond_4e

    :cond_4d
    move v5, v3

    :cond_4e
    return v5
.end method

.method private rebuildTiles()V
    .registers 18

    .line 906
    move-object/from16 v3, p0

    const-string v7, "ShoalQs"

    iget-boolean v0, v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->started:Z

    if-nez v0, :cond_9

    return-void

    .line 907
    :cond_9
    invoke-virtual {v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->tileContext()Landroid/content/Context;

    move-result-object v0

    .line 908
    if-nez v0, :cond_10

    return-void

    .line 909
    :cond_10
    invoke-static {v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->close(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    .line 910
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 912
    :try_start_18
    iget-object v2, v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->host:Lcom/android/systemui/qs/QSHost;

    invoke-interface {v2}, Lcom/android/systemui/qs/QSHost;->getTiles()Ljava/util/Collection;

    move-result-object v2

    .line 913
    if-eqz v2, :cond_38

    .line 914
    invoke-interface {v2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_24
    :goto_24
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_38

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    instance-of v5, v4, Lcom/android/systemui/plugins/qs/QSTile;

    if-eqz v5, :cond_24

    check-cast v4, Lcom/android/systemui/plugins/qs/QSTile;

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_37
    .catchall {:try_start_18 .. :try_end_37} :catchall_2a9

    goto :goto_24

    .line 920
    :cond_38
    nop

    .line 921
    new-instance v8, Ljava/util/IdentityHashMap;

    invoke-direct {v8}, Ljava/util/IdentityHashMap;-><init>()V

    .line 922
    const/4 v2, 0x0

    :goto_3f
    iget-object v4, v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->tiles:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-ge v2, v4, :cond_5f

    iget-object v4, v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->tiles:Ljava/util/ArrayList;

    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;

    iget-object v4, v4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->tile:Lcom/android/systemui/plugins/qs/QSTile;

    iget-object v5, v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->tiles:Ljava/util/ArrayList;

    invoke-virtual {v5, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;

    invoke-virtual {v8, v4, v5}, Ljava/util/IdentityHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v2, v2, 0x1

    goto :goto_3f

    .line 923
    :cond_5f
    new-instance v10, Ljava/util/IdentityHashMap;

    invoke-direct {v10}, Ljava/util/IdentityHashMap;-><init>()V

    .line 927
    new-instance v2, Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v4

    invoke-direct {v2, v4}, Ljava/util/ArrayList;-><init>(I)V

    .line 928
    const/4 v4, 0x0

    :goto_6e
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v5

    if-ge v4, v5, :cond_8e

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/systemui/plugins/qs/QSTile;

    sget-object v6, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v10, v5, v6}, Ljava/util/IdentityHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    if-nez v5, :cond_8b

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/systemui/plugins/qs/QSTile;

    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_8b
    add-int/lit8 v4, v4, 0x1

    goto :goto_6e

    .line 929
    :cond_8e
    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    invoke-direct {v3, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->bindGrid(Landroid/content/ContentResolver;)V

    .line 932
    :try_start_95
    invoke-static {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGridKeys;->specs(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    .line 933
    iget-object v1, v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->gridResolver:Landroid/content/ContentResolver;

    iget v4, v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->tileUser:I

    invoke-static {v1, v4, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileStore;->expandedSpecs(Landroid/content/ContentResolver;ILjava/util/List;)Ljava/util/List;

    move-result-object v1

    .line 934
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v4

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v5

    if-eq v4, v5, :cond_ef

    .line 935
    new-instance v4, Ljava/util/ArrayList;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v5

    invoke-direct {v4, v5}, Ljava/util/ArrayList;-><init>(I)V

    .line 936
    const/4 v5, 0x0

    :goto_b5
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v6

    if-ge v5, v6, :cond_d1

    invoke-interface {v0, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    invoke-interface {v1, v6}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_ce

    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/android/systemui/plugins/qs/QSTile;

    invoke-virtual {v4, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_ce
    .catchall {:try_start_95 .. :try_end_ce} :catchall_f1

    :cond_ce
    add-int/lit8 v5, v5, 0x1

    goto :goto_b5

    .line 937
    :cond_d1
    nop

    .line 938
    :try_start_d2
    invoke-virtual {v10}, Ljava/util/IdentityHashMap;->clear()V

    .line 939
    const/4 v0, 0x0

    :goto_d6
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_ea

    invoke-virtual {v4, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/systemui/plugins/qs/QSTile;

    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v10, v1, v2}, Ljava/util/IdentityHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_e7
    .catchall {:try_start_d2 .. :try_end_e7} :catchall_ec

    add-int/lit8 v0, v0, 0x1

    goto :goto_d6

    :cond_ea
    move-object v2, v4

    goto :goto_ef

    .line 941
    :catchall_ec
    move-exception v0

    move-object v2, v4

    goto :goto_f2

    .line 944
    :cond_ef
    :goto_ef
    move-object v11, v2

    goto :goto_fb

    .line 941
    :catchall_f1
    move-exception v0

    .line 942
    :goto_f2
    invoke-virtual {v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->retryTiles()V

    .line 943
    const-string v1, "collapsed-only tiles"

    invoke-static {v7, v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    move-object v11, v2

    .line 946
    :goto_fb
    invoke-static {v11}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGridKeys;->specs(Ljava/util/List;)Ljava/util/List;

    move-result-object v1

    .line 949
    const/4 v12, 0x0

    :try_start_100
    iget-object v0, v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->gridResolver:Landroid/content/ContentResolver;

    iget v2, v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->tileUser:I

    invoke-static {v0, v2, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGridKeys;->arrange(Landroid/content/ContentResolver;ILjava/util/List;)Ljava/util/List;

    move-result-object v0
    :try_end_108
    .catchall {:try_start_100 .. :try_end_108} :catchall_10a

    .line 954
    move-object v13, v0

    goto :goto_11a

    .line 950
    :catchall_10a
    move-exception v0

    .line 951
    invoke-virtual {v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->retryTiles()V

    .line 952
    const-string v2, "grid layout unavailable"

    invoke-static {v7, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 953
    iget v0, v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->tileUser:I

    invoke-static {v12, v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGridKeys;->arrange(Landroid/content/ContentResolver;ILjava/util/List;)Ljava/util/List;

    move-result-object v0

    move-object v13, v0

    .line 955
    :goto_11a
    invoke-virtual {v11}, Ljava/util/ArrayList;->size()I

    move-result v0

    new-array v14, v0, [Z

    .line 956
    invoke-interface {v13}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_124
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v15, 0x1

    if-eqz v1, :cond_13e

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalJunctions$Page;

    iget-object v1, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalJunctions$Page;->wide:[I

    array-length v2, v1

    const/4 v4, 0x0

    :goto_135
    if-ge v4, v2, :cond_124

    aget v5, v1, v4

    aput-boolean v15, v14, v5

    add-int/lit8 v4, v4, 0x1

    goto :goto_135

    .line 957
    :cond_13e
    new-instance v1, Ljava/util/ArrayList;

    invoke-virtual {v11}, Ljava/util/ArrayList;->size()I

    move-result v0

    invoke-direct {v1, v0}, Ljava/util/ArrayList;-><init>(I)V

    .line 958
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 959
    const/4 v4, 0x0

    :goto_14d
    invoke-virtual {v11}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge v4, v0, :cond_1fc

    .line 960
    invoke-virtual {v11, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v5, v0

    check-cast v5, Lcom/android/systemui/plugins/qs/QSTile;

    .line 961
    aget-boolean v0, v14, v4

    .line 963
    invoke-virtual {v8, v5}, Ljava/util/IdentityHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;

    .line 964
    if-eqz v6, :cond_16a

    iget-boolean v12, v6, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->released:Z

    if-eqz v12, :cond_16a

    move v12, v15

    goto :goto_16b

    :cond_16a
    const/4 v12, 0x0

    .line 965
    :goto_16b
    if-eqz v6, :cond_180

    iget-boolean v9, v6, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->released:Z

    if-eqz v9, :cond_180

    invoke-virtual {v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->canReplace()Z

    move-result v9

    if-nez v9, :cond_180

    .line 966
    invoke-virtual {v1, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 967
    move-object v9, v1

    move-object v12, v2

    move/from16 v16, v4

    goto/16 :goto_1f5

    .line 969
    :cond_180
    if-eqz v6, :cond_18e

    iget-boolean v9, v6, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->released:Z

    if-nez v9, :cond_18a

    iget-boolean v9, v6, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->wide:Z

    if-eq v9, v0, :cond_18e

    .line 970
    :cond_18a
    invoke-virtual {v2, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 971
    const/4 v6, 0x0

    .line 973
    :cond_18e
    if-nez v6, :cond_1ee

    .line 974
    move-object v6, v1

    new-instance v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;

    move-object v9, v2

    invoke-virtual {v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->getContext()Landroid/content/Context;

    move-result-object v2

    move-object/from16 v16, v9

    move-object v9, v6

    move v6, v12

    move-object/from16 v12, v16

    move/from16 v16, v4

    move-object v4, v5

    move v5, v0

    invoke-direct/range {v1 .. v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;-><init>(Landroid/content/Context;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;Lcom/android/systemui/plugins/qs/QSTile;ZZ)V

    .line 975
    invoke-virtual {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->canReplace()Z

    move-result v0

    if-nez v0, :cond_1b2

    .line 976
    invoke-virtual {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->retire()V

    .line 977
    invoke-virtual {v9, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 978
    goto :goto_1f5

    .line 981
    :cond_1b2
    :try_start_1b2
    invoke-virtual {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->initialState()Lcom/android/systemui/plugins/qs/QSTile$State;

    move-result-object v0

    .line 982
    if-eqz v0, :cond_1bf

    invoke-virtual {v0}, Lcom/android/systemui/plugins/qs/QSTile$State;->copy()Lcom/android/systemui/plugins/qs/QSTile$State;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->apply(Lcom/android/systemui/plugins/qs/QSTile$State;)V
    :try_end_1bf
    .catchall {:try_start_1b2 .. :try_end_1bf} :catchall_1c0

    .line 986
    :cond_1bf
    goto :goto_1c6

    .line 983
    :catchall_1c0
    move-exception v0

    .line 985
    const-string v2, "initial tile state"

    invoke-static {v7, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 988
    :goto_1c6
    :try_start_1c6
    invoke-interface {v4, v1}, Lcom/android/systemui/plugins/qs/QSTile;->addCallback(Lcom/android/systemui/plugins/qs/QSTile$Callback;)V

    .line 989
    iget-boolean v0, v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->listening:Z

    if-eqz v0, :cond_1d0

    invoke-interface {v4, v3, v15}, Lcom/android/systemui/plugins/qs/QSTile;->setListening(Ljava/lang/Object;Z)V
    :try_end_1d0
    .catchall {:try_start_1c6 .. :try_end_1d0} :catchall_1d1

    .line 992
    :cond_1d0
    goto :goto_1ec

    .line 990
    :catchall_1d1
    move-exception v0

    .line 991
    invoke-interface {v4}, Lcom/android/systemui/plugins/qs/QSTile;->getTileSpec()Ljava/lang/String;

    move-result-object v2

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "tile setup: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v7, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 994
    :goto_1ec
    move-object v6, v1

    goto :goto_1f2

    .line 973
    :cond_1ee
    move-object v9, v1

    move-object v12, v2

    move/from16 v16, v4

    .line 994
    :goto_1f2
    invoke-virtual {v9, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 959
    :goto_1f5
    add-int/lit8 v4, v16, 0x1

    move-object v1, v9

    move-object v2, v12

    const/4 v12, 0x0

    goto/16 :goto_14d

    .line 996
    :cond_1fc
    move-object v9, v1

    move-object v12, v2

    invoke-virtual {v8}, Ljava/util/IdentityHashMap;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-virtual {v12, v0}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 997
    const/4 v1, 0x0

    :goto_206
    invoke-virtual {v12}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge v1, v0, :cond_23a

    .line 998
    invoke-virtual {v12, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;

    .line 999
    iput-boolean v15, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->released:Z

    .line 1001
    :try_start_214
    iget-object v2, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->tile:Lcom/android/systemui/plugins/qs/QSTile;

    invoke-interface {v2, v0}, Lcom/android/systemui/plugins/qs/QSTile;->removeCallback(Lcom/android/systemui/plugins/qs/QSTile$Callback;)V

    .line 1002
    iget-boolean v2, v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->listening:Z

    if-eqz v2, :cond_22e

    iget-object v2, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->tile:Lcom/android/systemui/plugins/qs/QSTile;

    invoke-virtual {v10, v2}, Ljava/util/IdentityHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_22e

    iget-object v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->tile:Lcom/android/systemui/plugins/qs/QSTile;
    :try_end_227
    .catchall {:try_start_214 .. :try_end_227} :catchall_230

    const/4 v2, 0x0

    :try_start_228
    invoke-interface {v0, v3, v2}, Lcom/android/systemui/plugins/qs/QSTile;->setListening(Ljava/lang/Object;Z)V
    :try_end_22b
    .catchall {:try_start_228 .. :try_end_22b} :catchall_22c

    goto :goto_22f

    .line 1003
    :catchall_22c
    move-exception v0

    goto :goto_232

    .line 1002
    :cond_22e
    const/4 v2, 0x0

    .line 1005
    :goto_22f
    goto :goto_237

    .line 1003
    :catchall_230
    move-exception v0

    const/4 v2, 0x0

    .line 1004
    :goto_232
    const-string v4, "tile drop"

    invoke-static {v7, v4, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 997
    :goto_237
    add-int/lit8 v1, v1, 0x1

    goto :goto_206

    .line 1007
    :cond_23a
    const/4 v2, 0x0

    iget-object v0, v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->tiles:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 1008
    iget-object v0, v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->tiles:Ljava/util/ArrayList;

    invoke-virtual {v0, v9}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 1010
    invoke-direct {v3, v9, v13}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->layoutPages(Ljava/util/ArrayList;Ljava/util/List;)I

    move-result v0

    .line 1011
    nop

    .line 1012
    invoke-interface {v13}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    move v4, v2

    :goto_24f
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_264

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalJunctions$Page;

    .line 1013
    iget-object v6, v5, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalJunctions$Page;->wide:[I

    array-length v6, v6

    add-int/2addr v2, v6

    .line 1014
    iget-object v5, v5, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalJunctions$Page;->junctionTiles:[I

    array-length v5, v5

    add-int/2addr v4, v5

    .line 1015
    goto :goto_24f

    .line 1016
    :cond_264
    invoke-virtual {v9}, Ljava/util/ArrayList;->size()I

    move-result v1

    iget-boolean v3, v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->listening:Z

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "tiles="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v5, " wide="

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " junctions="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " pages="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " listening="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v7, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1019
    return-void

    .line 916
    :catchall_2a9
    move-exception v0

    .line 917
    invoke-virtual {v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->retryTiles()V

    .line 918
    const-string v1, "getTiles failed"

    invoke-static {v7, v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 919
    return-void
.end method

.method private refreshDensity()V
    .registers 2

    .line 602
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda47;

    invoke-direct {v0, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda47;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    invoke-virtual {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->onMain(Ljava/lang/Runnable;)V

    .line 632
    return-void
.end method

.method private restyleAll()V
    .registers 3

    .line 459
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->loadColors()V

    .line 461
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->notesPage:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;

    if-eqz v0, :cond_11

    .line 462
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->notesPage:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->restyle()V

    .line 463
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->notesIndicator:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost$Indicator;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost$Indicator;->invalidate()V

    .line 466
    :cond_11
    const/4 v0, 0x0

    :goto_12
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->tiles:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_28

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->tiles:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;

    invoke-virtual {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->restyle()V

    add-int/lit8 v0, v0, 0x1

    goto :goto_12

    .line 467
    :cond_28
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->editor:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    if-eqz v0, :cond_31

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->editor:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->restyle()V

    .line 468
    :cond_31
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->popup:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;

    if-eqz v0, :cond_3a

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->popup:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->restyle()V

    .line 469
    :cond_3a
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->player:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;

    if-eqz v0, :cond_41

    invoke-static {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->close(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    .line 470
    :cond_41
    return-void
.end method

.method private retireTiles()V
    .registers 3

    .line 876
    const/4 v0, 0x0

    :goto_1
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->tiles:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_17

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->tiles:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;

    invoke-virtual {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->retire()V

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 877
    :cond_17
    invoke-static {}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsed;->rowForMotion()Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;

    move-result-object v0

    .line 878
    if-eqz v0, :cond_24

    sget-object v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalQs;->livePanel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    if-ne v1, p0, :cond_24

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->retireTiles()V

    .line 879
    :cond_24
    return-void
.end method

.method private setListening(Z)V
    .registers 7

    .line 1062
    const-string v0, "ShoalQs"

    iget-boolean v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->listening:Z

    if-ne v1, p1, :cond_7

    return-void

    .line 1063
    :cond_7
    iput-boolean p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->listening:Z

    .line 1066
    const/4 v1, 0x1

    const/4 v2, 0x0

    :try_start_b
    iget-boolean v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->editorAvailable:Z

    if-eqz v3, :cond_1e

    const/4 v3, 0x2

    new-array v3, v3, [Landroid/view/View;

    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->editCell:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton;

    aput-object v4, v3, v2

    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->footerEdit:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton;

    aput-object v4, v3, v1

    invoke-static {p0, p1, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTooltip;->panelListening(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;Z[Landroid/view/View;)V

    goto :goto_21

    .line 1067
    :cond_1e
    invoke-static {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTooltip;->dismiss(Z)V
    :try_end_21
    .catchall {:try_start_b .. :try_end_21} :catchall_22

    .line 1070
    :goto_21
    goto :goto_28

    .line 1068
    :catchall_22
    move-exception v3

    .line 1069
    const-string v4, "edit tooltip"

    invoke-static {v0, v4, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1073
    :goto_28
    :try_start_28
    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->brightness:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;

    invoke-virtual {v3, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->setListening(Z)V
    :try_end_2d
    .catchall {:try_start_28 .. :try_end_2d} :catchall_2e

    .line 1076
    goto :goto_34

    .line 1074
    :catchall_2e
    move-exception v3

    .line 1075
    const-string v4, "brightness setListening"

    invoke-static {v0, v4, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1078
    :goto_34
    :try_start_34
    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->mediaDock:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;

    invoke-virtual {v3, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->setListening(Z)V
    :try_end_39
    .catchall {:try_start_34 .. :try_end_39} :catchall_3a

    .line 1081
    goto :goto_40

    .line 1079
    :catchall_3a
    move-exception v3

    .line 1080
    const-string v4, "media dock setListening"

    invoke-static {v0, v4, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1084
    :goto_40
    :try_start_40
    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->notesPage:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;

    if-eqz v3, :cond_5d

    .line 1085
    if-eqz p1, :cond_49

    invoke-direct {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->watchNotesPref(Z)V

    .line 1086
    :cond_49
    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->notesPage:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;

    if-eqz p1, :cond_54

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->notesOn()Z

    move-result v4

    if-eqz v4, :cond_54

    goto :goto_55

    :cond_54
    move v1, v2

    :goto_55
    invoke-virtual {v3, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->setListening(Z)V

    .line 1087
    if-nez p1, :cond_5d

    invoke-direct {p0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->watchNotesPref(Z)V
    :try_end_5d
    .catchall {:try_start_40 .. :try_end_5d} :catchall_5e

    .line 1091
    :cond_5d
    goto :goto_64

    .line 1089
    :catchall_5e
    move-exception v1

    .line 1090
    const-string v3, "notes setListening"

    invoke-static {v0, v3, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1093
    :goto_64
    nop

    :goto_65
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->tiles:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v2, v1, :cond_92

    .line 1095
    if-eqz p1, :cond_7b

    :try_start_6f
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->tiles:Ljava/util/ArrayList;

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;

    iget-boolean v1, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->released:Z

    if-nez v1, :cond_88

    :cond_7b
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->tiles:Ljava/util/ArrayList;

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;

    iget-object v1, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->tile:Lcom/android/systemui/plugins/qs/QSTile;

    invoke-interface {v1, p0, p1}, Lcom/android/systemui/plugins/qs/QSTile;->setListening(Ljava/lang/Object;Z)V
    :try_end_88
    .catchall {:try_start_6f .. :try_end_88} :catchall_89

    .line 1098
    :cond_88
    goto :goto_8f

    .line 1096
    :catchall_89
    move-exception v1

    .line 1097
    const-string v3, "setListening"

    invoke-static {v0, v3, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1093
    :goto_8f
    add-int/lit8 v2, v2, 0x1

    goto :goto_65

    .line 1100
    :cond_92
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "listening="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1101
    return-void
.end method

.method private startContainerColor()V
    .registers 5

    .line 437
    const-string v0, "ShoalQs"

    :try_start_2
    sget-object v1, Lcom/android/systemui/Dependency;->sDependency:Lcom/android/systemui/Dependency;

    .line 438
    const/4 v2, 0x0

    if-eqz v1, :cond_e

    const-class v3, Lcom/android/systemui/blur/ColoredBGHelper;

    invoke-virtual {v1, v3}, Lcom/android/systemui/Dependency;->getDependencyInner(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    goto :goto_f

    :cond_e
    move-object v1, v2

    .line 439
    :goto_f
    instance-of v3, v1, Lcom/android/systemui/blur/ColoredBGHelper;

    if-eqz v3, :cond_17

    .line 440
    check-cast v1, Lcom/android/systemui/blur/ColoredBGHelper;

    iget-object v2, v1, Lcom/android/systemui/blur/ColoredBGHelper;->coloredBackgroundInteractor:Lcom/android/systemui/blur/domain/interactor/ColoredBackgroundInteractor;

    :cond_17
    nop

    .line 441
    if-eqz v2, :cond_3f

    iget-object v1, v2, Lcom/android/systemui/blur/domain/interactor/ColoredBackgroundInteractor;->backgroundColor:Lkotlinx/coroutines/flow/ReadonlyStateFlow;

    if-nez v1, :cond_1f

    goto :goto_3f

    .line 445
    :cond_1f
    iget-object v1, v2, Lcom/android/systemui/blur/domain/interactor/ColoredBackgroundInteractor;->backgroundColor:Lkotlinx/coroutines/flow/ReadonlyStateFlow;

    invoke-virtual {v1}, Lkotlinx/coroutines/flow/ReadonlyStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v1

    .line 446
    instance-of v3, v1, Ljava/lang/Integer;

    if-eqz v3, :cond_2f

    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->theme:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;

    check-cast v1, Ljava/lang/Integer;

    iput-object v1, v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->liveContainer:Ljava/lang/Integer;

    .line 447
    :cond_2f
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->scope:Lkotlinx/coroutines/CoroutineScope;

    iget-object v2, v2, Lcom/android/systemui/blur/domain/interactor/ColoredBackgroundInteractor;->backgroundColor:Lkotlinx/coroutines/flow/ReadonlyStateFlow;

    new-instance v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda45;

    invoke-direct {v3, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda45;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    invoke-static {v1, v2, v3}, Lcom/android/systemui/util/kotlin/JavaAdapterKt;->collectFlow(Lkotlinx/coroutines/CoroutineScope;Lkotlinx/coroutines/flow/Flow;Ljava/util/function/Consumer;)Lkotlinx/coroutines/Job;

    move-result-object v1

    iput-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->containerJob:Lkotlinx/coroutines/Job;

    .line 454
    goto :goto_4b

    .line 442
    :cond_3f
    :goto_3f
    const-string v1, "colors: no ColoredBackgroundInteractor, container from the resource rule"

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_44
    .catchall {:try_start_2 .. :try_end_44} :catchall_45

    .line 443
    return-void

    .line 452
    :catchall_45
    move-exception v1

    .line 453
    const-string v2, "colors: container colour flow"

    invoke-static {v0, v2, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 455
    :goto_4b
    return-void
.end method

.method private syncCollapsible()V
    .registers 5

    .line 1574
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->started:Z

    if-nez v0, :cond_5

    return-void

    .line 1575
    :cond_5
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->followExpansion()V

    .line 1576
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->getVisibility()I

    move-result v0

    const-string v1, "ShoalPanel"

    const/4 v2, 0x0

    if-eqz v0, :cond_42

    .line 1578
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->areaSet:Z

    if-eqz v0, :cond_1e

    .line 1579
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->adapter:Lcom/android/systemui/samsung/quicksetting/SecQSPanelComposeAdapter;

    iget-object v0, v0, Lcom/android/systemui/samsung/quicksetting/SecQSPanelComposeAdapter;->collapsibleAreas:Ljava/util/Map;

    invoke-interface {v0, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1580
    iput-boolean v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->areaSet:Z

    .line 1582
    :cond_1e
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->clearTileAreas()V

    .line 1583
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->clearSliderArea()V

    .line 1584
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->clearPagerAreas()V

    .line 1586
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->clearEditorArea()V

    .line 1588
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->adapter:Lcom/android/systemui/samsung/quicksetting/SecQSPanelComposeAdapter;

    iget-object v0, v0, Lcom/android/systemui/samsung/quicksetting/SecQSPanelComposeAdapter;->_isCollapsible:Lkotlinx/coroutines/flow/StateFlowImpl;

    invoke-virtual {v0}, Lkotlinx/coroutines/flow/StateFlowImpl;->getValue()Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->boolOf(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_41

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->adapter:Lcom/android/systemui/samsung/quicksetting/SecQSPanelComposeAdapter;

    iget-object v0, v0, Lcom/android/systemui/samsung/quicksetting/SecQSPanelComposeAdapter;->_isCollapsible:Lkotlinx/coroutines/flow/StateFlowImpl;

    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {v0, v1}, Lkotlinx/coroutines/flow/StateFlowImpl;->setValue(Ljava/lang/Object;)V

    .line 1589
    :cond_41
    return-void

    .line 1591
    :cond_42
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->adapter:Lcom/android/systemui/samsung/quicksetting/SecQSPanelComposeAdapter;

    iget-object v0, v0, Lcom/android/systemui/samsung/quicksetting/SecQSPanelComposeAdapter;->detailVisible:Lkotlinx/coroutines/flow/ReadonlyStateFlow;

    invoke-virtual {v0}, Lkotlinx/coroutines/flow/ReadonlyStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->boolOf(Ljava/lang/Object;)Z

    move-result v0

    const/4 v3, 0x1

    if-nez v0, :cond_62

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->adapter:Lcom/android/systemui/samsung/quicksetting/SecQSPanelComposeAdapter;

    iget-object v0, v0, Lcom/android/systemui/samsung/quicksetting/SecQSPanelComposeAdapter;->legacyDetailVisible:Lkotlinx/coroutines/flow/ReadonlyStateFlow;

    invoke-virtual {v0}, Lkotlinx/coroutines/flow/ReadonlyStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->boolOf(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_60

    goto :goto_62

    :cond_60
    move v0, v2

    goto :goto_63

    :cond_62
    :goto_62
    move v0, v3

    .line 1592
    :goto_63
    if-eqz v0, :cond_7c

    .line 1594
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->areaSet:Z

    if-eqz v0, :cond_72

    .line 1595
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->adapter:Lcom/android/systemui/samsung/quicksetting/SecQSPanelComposeAdapter;

    iget-object v0, v0, Lcom/android/systemui/samsung/quicksetting/SecQSPanelComposeAdapter;->collapsibleAreas:Ljava/util/Map;

    invoke-interface {v0, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1596
    iput-boolean v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->areaSet:Z

    .line 1598
    :cond_72
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->clearTileAreas()V

    .line 1599
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->clearSliderArea()V

    .line 1600
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->clearPagerAreas()V

    .line 1601
    return-void

    .line 1605
    :cond_7c
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->editor:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    if-eqz v0, :cond_83

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->editor:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    goto :goto_8c

    :cond_83
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->popup:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;

    if-eqz v0, :cond_8a

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->popup:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;

    goto :goto_8c

    :cond_8a
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->player:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;

    .line 1606
    :goto_8c
    if-eqz v0, :cond_92

    .line 1607
    invoke-direct {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->syncEditorAreas(Landroid/view/View;)V

    .line 1608
    return-void

    .line 1610
    :cond_92
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->clearEditorArea()V

    .line 1616
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->scroll:Landroid/widget/ScrollView;

    invoke-virtual {v0, v3}, Landroid/widget/ScrollView;->canScrollVertically(I)Z

    move-result v0

    .line 1617
    xor-int/2addr v0, v3

    iget-boolean v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->areaSet:Z

    if-eqz v3, :cond_a9

    .line 1618
    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->adapter:Lcom/android/systemui/samsung/quicksetting/SecQSPanelComposeAdapter;

    iget-object v3, v3, Lcom/android/systemui/samsung/quicksetting/SecQSPanelComposeAdapter;->collapsibleAreas:Ljava/util/Map;

    invoke-interface {v3, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1619
    iput-boolean v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->areaSet:Z

    .line 1621
    :cond_a9
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->adapter:Lcom/android/systemui/samsung/quicksetting/SecQSPanelComposeAdapter;

    iget-object v1, v1, Lcom/android/systemui/samsung/quicksetting/SecQSPanelComposeAdapter;->_isCollapsible:Lkotlinx/coroutines/flow/StateFlowImpl;

    invoke-virtual {v1}, Lkotlinx/coroutines/flow/StateFlowImpl;->getValue()Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->boolOf(Ljava/lang/Object;)Z

    move-result v1

    if-eq v1, v0, :cond_da

    .line 1622
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->adapter:Lcom/android/systemui/samsung/quicksetting/SecQSPanelComposeAdapter;

    iget-object v1, v1, Lcom/android/systemui/samsung/quicksetting/SecQSPanelComposeAdapter;->_isCollapsible:Lkotlinx/coroutines/flow/StateFlowImpl;

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-virtual {v1, v2}, Lkotlinx/coroutines/flow/StateFlowImpl;->setValue(Ljava/lang/Object;)V

    .line 1623
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "collapsible="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ShoalQs"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1625
    :cond_da
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->clearTileAreas()V

    .line 1626
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->syncSliderArea()V

    .line 1627
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->syncPagerAreas()V

    .line 1628
    return-void
.end method

.method private syncEditorAreas(Landroid/view/View;)V
    .registers 8

    .line 1860
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->areaSet:Z

    if-eqz v0, :cond_10

    .line 1861
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->adapter:Lcom/android/systemui/samsung/quicksetting/SecQSPanelComposeAdapter;

    iget-object v0, v0, Lcom/android/systemui/samsung/quicksetting/SecQSPanelComposeAdapter;->collapsibleAreas:Ljava/util/Map;

    const-string v1, "ShoalPanel"

    invoke-interface {v0, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1862
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->areaSet:Z

    .line 1864
    :cond_10
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->clearTileAreas()V

    .line 1865
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->clearSliderArea()V

    .line 1866
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->clearPagerAreas()V

    .line 1867
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->adapter:Lcom/android/systemui/samsung/quicksetting/SecQSPanelComposeAdapter;

    iget-object v0, v0, Lcom/android/systemui/samsung/quicksetting/SecQSPanelComposeAdapter;->_isCollapsible:Lkotlinx/coroutines/flow/StateFlowImpl;

    invoke-virtual {v0}, Lkotlinx/coroutines/flow/StateFlowImpl;->getValue()Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->boolOf(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_30

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->adapter:Lcom/android/systemui/samsung/quicksetting/SecQSPanelComposeAdapter;

    iget-object v0, v0, Lcom/android/systemui/samsung/quicksetting/SecQSPanelComposeAdapter;->_isCollapsible:Lkotlinx/coroutines/flow/StateFlowImpl;

    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {v0, v1}, Lkotlinx/coroutines/flow/StateFlowImpl;->setValue(Ljava/lang/Object;)V

    .line 1868
    :cond_30
    invoke-virtual {p1}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_66

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v0

    if-lez v0, :cond_66

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->editorRect:Landroid/graphics/Rect;

    invoke-virtual {p1, v0}, Landroid/view/View;->getGlobalVisibleRect(Landroid/graphics/Rect;)Z

    move-result p1

    if-eqz p1, :cond_66

    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->editorRect:Landroid/graphics/Rect;

    invoke-virtual {p1}, Landroid/graphics/Rect;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_66

    .line 1869
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->editorRect:Landroid/graphics/Rect;

    iget v2, p1, Landroid/graphics/Rect;->left:I

    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->editorRect:Landroid/graphics/Rect;

    iget v3, p1, Landroid/graphics/Rect;->top:I

    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->editorRect:Landroid/graphics/Rect;

    iget v4, p1, Landroid/graphics/Rect;->right:I

    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->editorRect:Landroid/graphics/Rect;

    iget v5, p1, Landroid/graphics/Rect;->bottom:I

    const-string v1, "ShoalEditor"

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->putSlidableArea(Ljava/lang/String;IIII)V

    .line 1870
    const/4 p1, 0x1

    iput-boolean p1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->editorAreaSet:Z

    goto :goto_6a

    .line 1868
    :cond_66
    move-object v0, p0

    .line 1872
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->clearEditorArea()V

    .line 1874
    :goto_6a
    return-void
.end method

.method private syncNotesIndicator()V
    .registers 5

    .line 1452
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->notesIndicator:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost$Indicator;

    if-nez v0, :cond_5

    return-void

    .line 1453
    :cond_5
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->notesIndicator:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost$Indicator;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->pager:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;

    invoke-virtual {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->pageCount()I

    move-result v1

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->pager:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;

    invoke-virtual {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->currentPage()I

    move-result v2

    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->notesHost:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost;

    invoke-virtual {v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost;->onNotes()Z

    move-result v3

    invoke-virtual {v0, v1, v2, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost$Indicator;->set(IIZ)V

    .line 1454
    return-void
.end method

.method private syncPagerAreas()V
    .registers 11

    .line 1679
    nop

    .line 1681
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->notesOn()Z

    move-result v0

    if-eqz v0, :cond_a

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->notesHost:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost;

    goto :goto_c

    :cond_a
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->pager:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;

    .line 1682
    :goto_c
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->pager:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;

    invoke-virtual {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->pageCount()I

    move-result v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-gt v1, v2, :cond_1d

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->pager:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;

    if-eq v0, v1, :cond_1b

    goto :goto_1d

    :cond_1b
    move-object v4, p0

    goto :goto_73

    :cond_1d
    :goto_1d
    invoke-virtual {v0}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v1

    if-eqz v1, :cond_72

    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v1

    if-lez v1, :cond_72

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->pagerRect:Landroid/graphics/Rect;

    .line 1683
    invoke-virtual {v0, v1}, Landroid/view/View;->getGlobalVisibleRect(Landroid/graphics/Rect;)Z

    move-result v0

    if-eqz v0, :cond_70

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->pagerRect:Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/graphics/Rect;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_70

    .line 1684
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->pagerRect:Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v0

    .line 1685
    sub-int/2addr v0, v2

    div-int/lit8 v0, v0, 0x2

    invoke-static {v2, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 1686
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->pagerRect:Landroid/graphics/Rect;

    iget v1, v1, Landroid/graphics/Rect;->top:I

    :goto_4a
    move v7, v1

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->pagerRect:Landroid/graphics/Rect;

    iget v1, v1, Landroid/graphics/Rect;->bottom:I

    if-ge v7, v1, :cond_6e

    .line 1687
    add-int v1, v7, v0

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->pagerRect:Landroid/graphics/Rect;

    iget v2, v2, Landroid/graphics/Rect;->bottom:I

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v9

    .line 1688
    invoke-static {v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->pagerAreaKey(I)Ljava/lang/String;

    move-result-object v5

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->pagerRect:Landroid/graphics/Rect;

    iget v6, v2, Landroid/graphics/Rect;->left:I

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->pagerRect:Landroid/graphics/Rect;

    iget v8, v2, Landroid/graphics/Rect;->right:I

    move-object v4, p0

    invoke-direct/range {v4 .. v9}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->putSlidableArea(Ljava/lang/String;IIII)V

    .line 1689
    add-int/lit8 v3, v3, 0x1

    .line 1686
    goto :goto_4a

    :cond_6e
    move-object v4, p0

    goto :goto_73

    .line 1683
    :cond_70
    move-object v4, p0

    goto :goto_73

    .line 1682
    :cond_72
    move-object v4, p0

    .line 1692
    :goto_73
    move v0, v3

    :goto_74
    iget v1, v4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->pagerAreaCount:I

    if-ge v0, v1, :cond_86

    iget-object v1, v4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->adapter:Lcom/android/systemui/samsung/quicksetting/SecQSPanelComposeAdapter;

    iget-object v1, v1, Lcom/android/systemui/samsung/quicksetting/SecQSPanelComposeAdapter;->slidableAreas:Ljava/util/Map;

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->pagerAreaKey(I)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v0, v0, 0x1

    goto :goto_74

    .line 1693
    :cond_86
    iput v3, v4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->pagerAreaCount:I

    .line 1694
    return-void
.end method

.method private syncSharedTiles()V
    .registers 6

    .line 637
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->started:Z

    if-eqz v0, :cond_9a

    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->appliedE:F

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-lez v0, :cond_9a

    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->appliedE:F

    const/high16 v2, 0x3f800000    # 1.0f

    cmpg-float v0, v0, v2

    if-gez v0, :cond_9a

    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->appliedS:F

    cmpg-float v0, v0, v2

    if-ltz v0, :cond_9a

    sget-boolean v0, Lcom/android/systemui/shade/SecPanelSplitHelper;->isEnabled:Z

    if-nez v0, :cond_9a

    sget v0, Lcom/android/systemui/qs/animator/QsAnimatorState;->state:I

    if-nez v0, :cond_9a

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->editor:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    if-nez v0, :cond_9a

    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->editT:F

    cmpl-float v0, v0, v1

    if-gtz v0, :cond_9a

    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->mirror:F

    cmpl-float v0, v0, v1

    if-gtz v0, :cond_9a

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->player:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;

    if-nez v0, :cond_9a

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->popup:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;

    if-nez v0, :cond_9a

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->adapter:Lcom/android/systemui/samsung/quicksetting/SecQSPanelComposeAdapter;

    iget-object v0, v0, Lcom/android/systemui/samsung/quicksetting/SecQSPanelComposeAdapter;->detailVisible:Lkotlinx/coroutines/flow/ReadonlyStateFlow;

    .line 639
    invoke-virtual {v0}, Lkotlinx/coroutines/flow/ReadonlyStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->boolOf(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_9a

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->adapter:Lcom/android/systemui/samsung/quicksetting/SecQSPanelComposeAdapter;

    iget-object v0, v0, Lcom/android/systemui/samsung/quicksetting/SecQSPanelComposeAdapter;->legacyDetailVisible:Lkotlinx/coroutines/flow/ReadonlyStateFlow;

    invoke-virtual {v0}, Lkotlinx/coroutines/flow/ReadonlyStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->boolOf(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_9a

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->scroll:Landroid/widget/ScrollView;

    .line 640
    invoke-virtual {v0}, Landroid/widget/ScrollView;->getScrollY()I

    move-result v0

    if-nez v0, :cond_9a

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->notesHost:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost;

    if-eqz v0, :cond_6c

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->notesHost:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost;->fraction()F

    move-result v0

    cmpl-float v0, v0, v1

    if-lez v0, :cond_6c

    goto :goto_9a

    .line 644
    :cond_6c
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->pager:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->pager:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;

    invoke-virtual {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->currentPage()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    .line 645
    instance-of v1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;

    if-eqz v1, :cond_94

    .line 646
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->sharedTiles:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSharedTiles;

    invoke-static {}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsed;->rowForMotion()Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;

    move-result-object v2

    check-cast v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;

    iget v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->appliedE:F

    invoke-static {v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMotion;->travel(F)F

    move-result v3

    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->scroll:Landroid/widget/ScrollView;

    .line 647
    invoke-virtual {v4}, Landroid/widget/ScrollView;->getTranslationY()F

    move-result v4

    .line 646
    invoke-virtual {v1, v2, v0, v3, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSharedTiles;->update(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;FF)V

    goto :goto_99

    .line 649
    :cond_94
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->sharedTiles:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSharedTiles;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSharedTiles;->clear()V

    .line 651
    :goto_99
    return-void

    .line 641
    :cond_9a
    :goto_9a
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->sharedTiles:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSharedTiles;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSharedTiles;->clear()V

    .line 642
    return-void
.end method

.method private syncSliderArea()V
    .registers 8

    .line 1657
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->brightness:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->getVisibility()I

    move-result v0

    if-nez v0, :cond_46

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->brightness:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_46

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->brightness:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->getWidth()I

    move-result v0

    if-lez v0, :cond_46

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->brightness:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->sliderRect:Landroid/graphics/Rect;

    .line 1658
    invoke-virtual {v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->getGlobalVisibleRect(Landroid/graphics/Rect;)Z

    move-result v0

    if-eqz v0, :cond_44

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->sliderRect:Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/graphics/Rect;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_44

    .line 1659
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->sliderRect:Landroid/graphics/Rect;

    iget v3, v0, Landroid/graphics/Rect;->left:I

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->sliderRect:Landroid/graphics/Rect;

    iget v4, v0, Landroid/graphics/Rect;->top:I

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->sliderRect:Landroid/graphics/Rect;

    iget v5, v0, Landroid/graphics/Rect;->right:I

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->sliderRect:Landroid/graphics/Rect;

    iget v6, v0, Landroid/graphics/Rect;->bottom:I

    const-string v2, "ShoalBrightness"

    move-object v1, p0

    invoke-direct/range {v1 .. v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->putSlidableArea(Ljava/lang/String;IIII)V

    .line 1660
    const/4 v0, 0x1

    iput-boolean v0, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->sliderAreaSet:Z

    goto :goto_4a

    .line 1658
    :cond_44
    move-object v1, p0

    goto :goto_47

    .line 1657
    :cond_46
    move-object v1, p0

    .line 1662
    :goto_47
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->clearSliderArea()V

    .line 1664
    :goto_4a
    return-void
.end method

.method private syncTileAreas()V
    .registers 18

    .line 1708
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->pager:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;

    iget-object v2, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->pager:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;

    invoke-virtual {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->currentPage()I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;

    .line 1709
    const/4 v2, 0x0

    if-eqz v1, :cond_18

    invoke-virtual {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->getChildCount()I

    move-result v3

    goto :goto_19

    :cond_18
    move v3, v2

    .line 1710
    :goto_19
    iget-object v4, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->loc:[I

    invoke-virtual {v0, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->getLocationInWindow([I)V

    .line 1711
    iget-object v4, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->loc:[I

    const/4 v5, 0x1

    aget v4, v4, v5

    int-to-float v4, v4

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->getTranslationY()F

    move-result v6

    sub-float/2addr v4, v6

    .line 1712
    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->getHeight()I

    move-result v6

    int-to-float v6, v6

    add-float/2addr v6, v4

    .line 1713
    nop

    .line 1714
    move v7, v2

    move v8, v7

    :goto_32
    const-string v9, "ShoalTile"

    if-ge v7, v3, :cond_9c

    .line 1715
    invoke-virtual {v1, v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->getChildAt(I)Landroid/view/View;

    move-result-object v10

    .line 1716
    invoke-virtual {v10}, Landroid/view/View;->getWidth()I

    move-result v11

    invoke-virtual {v10}, Landroid/view/View;->getHeight()I

    move-result v12

    .line 1717
    if-lez v11, :cond_95

    if-gtz v12, :cond_49

    move/from16 v16, v2

    goto :goto_97

    .line 1718
    :cond_49
    iget-object v13, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->tileLoc:[I

    invoke-virtual {v10, v13}, Landroid/view/View;->getLocationInWindow([I)V

    .line 1719
    iget-object v10, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->tileLoc:[I

    aget v10, v10, v5

    int-to-float v10, v10

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->getTranslationY()F

    move-result v13

    sub-float/2addr v10, v13

    .line 1720
    int-to-float v12, v12

    add-float/2addr v12, v10

    .line 1721
    cmpg-float v13, v12, v4

    if-lez v13, :cond_92

    cmpl-float v13, v10, v6

    if-ltz v13, :cond_65

    move/from16 v16, v2

    goto :goto_97

    .line 1722
    :cond_65
    iget-object v13, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->adapter:Lcom/android/systemui/samsung/quicksetting/SecQSPanelComposeAdapter;

    iget-object v13, v13, Lcom/android/systemui/samsung/quicksetting/SecQSPanelComposeAdapter;->nonCollapsibleAreas:Ljava/util/Map;

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v14, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    new-instance v14, Landroidx/compose/ui/geometry/Rect;

    iget-object v15, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->tileLoc:[I

    aget v15, v15, v2

    int-to-float v15, v15

    move/from16 v16, v2

    iget-object v2, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->tileLoc:[I

    aget v2, v2, v16

    add-int/2addr v2, v11

    int-to-float v2, v2

    invoke-direct {v14, v15, v10, v2, v12}, Landroidx/compose/ui/geometry/Rect;-><init>(FFFF)V

    invoke-interface {v13, v9, v14}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1723
    add-int/lit8 v8, v8, 0x1

    goto :goto_97

    .line 1721
    :cond_92
    move/from16 v16, v2

    goto :goto_97

    .line 1717
    :cond_95
    move/from16 v16, v2

    .line 1714
    :goto_97
    add-int/lit8 v7, v7, 0x1

    move/from16 v2, v16

    goto :goto_32

    .line 1725
    :cond_9c
    move v1, v8

    :goto_9d
    iget v2, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->tileAreaCount:I

    if-ge v1, v2, :cond_bc

    iget-object v2, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->adapter:Lcom/android/systemui/samsung/quicksetting/SecQSPanelComposeAdapter;

    iget-object v2, v2, Lcom/android/systemui/samsung/quicksetting/SecQSPanelComposeAdapter;->nonCollapsibleAreas:Ljava/util/Map;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v1, v1, 0x1

    goto :goto_9d

    .line 1726
    :cond_bc
    iput v8, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->tileAreaCount:I

    .line 1727
    return-void
.end method

.method private updateTileUser(I)V
    .registers 3

    .line 882
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->tileUser:I

    if-eq v0, p1, :cond_13

    .line 883
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->tileUser:I

    .line 884
    iput p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->tileUser:I

    .line 885
    if-ltz v0, :cond_13

    .line 886
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->cancelTileRetry()V

    .line 887
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->retryTiles()V

    .line 888
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->retireTiles()V

    .line 891
    :cond_13
    if-gez p1, :cond_18

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->retryTiles()V

    .line 892
    :cond_18
    return-void
.end method

.method private watchNotesPref(Z)V
    .registers 5

    .line 1432
    if-eqz p1, :cond_27

    :try_start_2
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->notesPrefObserver:Landroid/database/ContentObserver;

    if-nez v0, :cond_27

    .line 1433
    new-instance p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$1;

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->main:Landroid/os/Handler;

    invoke-direct {p1, p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$1;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;Landroid/os/Handler;)V

    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->notesPrefObserver:Landroid/database/ContentObserver;

    .line 1439
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    const-string v0, "qs_notes_page"

    .line 1440
    invoke-static {v0}, Landroid/provider/Settings$System;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->notesPrefObserver:Landroid/database/ContentObserver;

    .line 1439
    const/4 v2, 0x0

    invoke-virtual {p1, v0, v2, v1}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 1441
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->readNotesPref()V

    goto :goto_47

    .line 1442
    :cond_27
    if-nez p1, :cond_47

    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->notesPrefObserver:Landroid/database/ContentObserver;

    if-eqz p1, :cond_47

    .line 1443
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->notesPrefObserver:Landroid/database/ContentObserver;

    invoke-virtual {p1, v0}, Landroid/content/ContentResolver;->unregisterContentObserver(Landroid/database/ContentObserver;)V

    .line 1444
    const/4 p1, 0x0

    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->notesPrefObserver:Landroid/database/ContentObserver;
    :try_end_3d
    .catchall {:try_start_2 .. :try_end_3d} :catchall_3e

    goto :goto_47

    .line 1446
    :catchall_3e
    move-exception p1

    .line 1447
    const-string v0, "ShoalQs"

    const-string v1, "notes: page switch"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_48

    .line 1448
    :cond_47
    :goto_47
    nop

    .line 1449
    :goto_48
    return-void
.end method

.method private watchSliderPlace(Z)V
    .registers 5

    .line 1504
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 1506
    if-eqz p1, :cond_3d

    :try_start_a
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->sliderPlaceObserver:Landroid/database/ContentObserver;

    if-nez v1, :cond_3d

    .line 1507
    new-instance p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$2;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->main:Landroid/os/Handler;

    invoke-direct {p1, p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$2;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;Landroid/os/Handler;)V

    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->sliderPlaceObserver:Landroid/database/ContentObserver;

    .line 1514
    const-string p1, "qs_show_brightness_slider"

    invoke-static {p1}, Landroid/provider/Settings$Secure;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->sliderPlaceObserver:Landroid/database/ContentObserver;

    const/4 v2, 0x0

    invoke-virtual {v0, p1, v2, v1}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 1516
    const-string p1, "qs_brightness_slider_position"

    invoke-static {p1}, Landroid/provider/Settings$Secure;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->sliderPlaceObserver:Landroid/database/ContentObserver;

    invoke-virtual {v0, p1, v2, v1}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 1519
    const-string p1, "k4_shoal_accent"

    invoke-static {p1}, Landroid/provider/Settings$Secure;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->sliderPlaceObserver:Landroid/database/ContentObserver;

    invoke-virtual {v0, p1, v2, v1}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 1521
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->placeSlider()V

    goto :goto_55

    .line 1522
    :cond_3d
    if-nez p1, :cond_55

    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->sliderPlaceObserver:Landroid/database/ContentObserver;

    if-eqz p1, :cond_55

    .line 1523
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->sliderPlaceObserver:Landroid/database/ContentObserver;

    invoke-virtual {v0, p1}, Landroid/content/ContentResolver;->unregisterContentObserver(Landroid/database/ContentObserver;)V

    .line 1524
    const/4 p1, 0x0

    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->sliderPlaceObserver:Landroid/database/ContentObserver;
    :try_end_4b
    .catchall {:try_start_a .. :try_end_4b} :catchall_4c

    goto :goto_55

    .line 1526
    :catchall_4c
    move-exception p1

    .line 1527
    const-string v0, "ShoalQs"

    const-string v1, "slider place observer"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_56

    .line 1528
    :cond_55
    :goto_55
    nop

    .line 1529
    :goto_56
    return-void
.end method

.method static windowTop(Landroid/view/View;)I
    .registers 3

    .line 545
    nop

    .line 546
    const/4 v0, 0x0

    .line 547
    :goto_2
    if-eqz p0, :cond_1a

    .line 548
    invoke-virtual {p0}, Landroid/view/View;->getTop()I

    move-result v1

    add-int/2addr v0, v1

    .line 549
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    .line 550
    instance-of v1, p0, Landroid/view/View;

    if-nez v1, :cond_12

    goto :goto_1a

    .line 551
    :cond_12
    check-cast p0, Landroid/view/View;

    .line 552
    invoke-virtual {p0}, Landroid/view/View;->getScrollY()I

    move-result v1

    sub-int/2addr v0, v1

    .line 553
    goto :goto_2

    .line 554
    :cond_1a
    :goto_1a
    return v0
.end method

.method static withAlpha(IF)I
    .registers 4

    .line 359
    invoke-static {p0}, Landroid/graphics/Color;->alpha(I)I

    move-result v0

    int-to-float v0, v0

    mul-float/2addr v0, p1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result p1

    invoke-static {p0}, Landroid/graphics/Color;->red(I)I

    move-result v0

    invoke-static {p0}, Landroid/graphics/Color;->green(I)I

    move-result v1

    invoke-static {p0}, Landroid/graphics/Color;->blue(I)I

    move-result p0

    invoke-static {p1, v0, v1, p0}, Landroid/graphics/Color;->argb(IIII)I

    move-result p0

    return p0
.end method


# virtual methods
.method clearEditTransition()V
    .registers 3

    .line 1822
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->editFadingOut:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    if-nez v0, :cond_5

    return-void

    .line 1823
    :cond_5
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->finishEditFade()V

    .line 1824
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->column:Landroid/widget/LinearLayout;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setAlpha(F)V

    .line 1825
    return-void
.end method

.method contentAlphaNow()F
    .registers 2

    .line 1388
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->scroll:Landroid/widget/ScrollView;

    invoke-virtual {v0}, Landroid/widget/ScrollView;->getAlpha()F

    move-result v0

    return v0
.end method

.method contentWidthPx(I)I
    .registers 3

    .line 1398
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->contentCapPx(Landroid/content/Context;)I

    move-result v0

    invoke-static {p1, v0}, Ljava/lang/Math;->min(II)I

    move-result p1

    return p1
.end method

.method dockSidePx()I
    .registers 2

    .line 1908
    const/high16 v0, 0x41800000    # 16.0f

    invoke-direct {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->px(F)I

    move-result v0

    return v0
.end method

.method expansion()F
    .registers 3

    .line 1198
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->appliedE:F

    const/4 v1, 0x0

    cmpg-float v0, v0, v1

    if-gez v0, :cond_8

    goto :goto_a

    :cond_8
    iget v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->appliedE:F

    :goto_a
    return v1
.end method

.method findTile(Ljava/lang/String;)Lcom/android/systemui/plugins/qs/QSTile;
    .registers 5

    .line 810
    :try_start_0
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->host:Lcom/android/systemui/qs/QSHost;

    invoke-interface {v0}, Lcom/android/systemui/qs/QSHost;->getTiles()Ljava/util/Collection;

    move-result-object v0

    .line 811
    if-eqz v0, :cond_2b

    .line 812
    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_c
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2b

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .line 813
    instance-of v2, v1, Lcom/android/systemui/plugins/qs/QSTile;

    if-eqz v2, :cond_2a

    move-object v2, v1

    check-cast v2, Lcom/android/systemui/plugins/qs/QSTile;

    invoke-interface {v2}, Lcom/android/systemui/plugins/qs/QSTile;->getTileSpec()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2a

    check-cast v1, Lcom/android/systemui/plugins/qs/QSTile;
    :try_end_29
    .catchall {:try_start_0 .. :try_end_29} :catchall_2c

    return-object v1

    .line 814
    :cond_2a
    goto :goto_c

    .line 818
    :cond_2b
    goto :goto_45

    .line 816
    :catchall_2c
    move-exception v0

    .line 817
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "findTile "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v1, "ShoalQs"

    invoke-static {v1, p1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 819
    :goto_45
    const/4 p1, 0x0

    return-object p1
.end method

.method gridTravel()F
    .registers 4

    .line 1275
    invoke-static {}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsed;->rowTop()F

    move-result v0

    .line 1276
    invoke-static {v0}, Ljava/lang/Float;->isNaN(F)Z

    move-result v1

    if-nez v1, :cond_3b

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->pager:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;

    invoke-virtual {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->getHeight()I

    move-result v1

    if-eqz v1, :cond_3b

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->pager:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;

    invoke-virtual {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->isAttachedToWindow()Z

    move-result v1

    if-nez v1, :cond_1b

    goto :goto_3b

    .line 1277
    :cond_1b
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->pager:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->loc:[I

    invoke-virtual {v1, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->getLocationOnScreen([I)V

    .line 1278
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->loc:[I

    const/4 v2, 0x1

    aget v1, v1, v2

    int-to-float v1, v1

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->scroll:Landroid/widget/ScrollView;

    invoke-virtual {v2}, Landroid/widget/ScrollView;->getTranslationY()F

    move-result v2

    sub-float/2addr v1, v2

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->getTranslationY()F

    move-result v2

    sub-float/2addr v1, v2

    .line 1279
    const/4 v2, 0x0

    sub-float/2addr v1, v0

    invoke-static {v2, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    return v0

    .line 1276
    :cond_3b
    :goto_3b
    const/high16 v0, 0x7fc00000    # Float.NaN

    return v0
.end method

.method public hasOverlappingRendering()Z
    .registers 2

    .line 577
    const/4 v0, 0x0

    return v0
.end method

.method hideEditor()V
    .registers 4

    .line 1764
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->editor:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    .line 1765
    if-nez v0, :cond_5

    return-void

    .line 1766
    :cond_5
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->editor:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    .line 1767
    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->editFadingOut:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    .line 1768
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->scroll:Landroid/widget/ScrollView;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/ScrollView;->setVisibility(I)V

    .line 1769
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->column:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 1771
    new-instance v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda50;

    invoke-direct {v1, p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda50;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;)V

    const/4 v0, 0x0

    invoke-direct {p0, v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->fadeEdit(FLjava/lang/Runnable;)V

    .line 1776
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->clearEditorArea()V

    .line 1777
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->syncCollapsible()V

    .line 1778
    return-void
.end method

.method hidePlayer()V
    .registers 3

    .line 1898
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->player:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;

    .line 1899
    if-nez v0, :cond_5

    return-void

    .line 1900
    :cond_5
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->player:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;

    .line 1901
    invoke-virtual {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->removeView(Landroid/view/View;)V

    .line 1902
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->clearEditorArea()V

    .line 1903
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->syncCollapsible()V

    .line 1904
    return-void
.end method

.method hidePopup()V
    .registers 4

    .line 1955
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->popup:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;

    .line 1956
    if-nez v0, :cond_5

    return-void

    .line 1957
    :cond_5
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->popup:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;

    .line 1958
    invoke-virtual {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->removeView(Landroid/view/View;)V

    .line 1959
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->column:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 1960
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->column:Landroid/widget/LinearLayout;

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setAlpha(F)V

    .line 1962
    :try_start_1b
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->column:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setRenderEffect(Landroid/graphics/RenderEffect;)V
    :try_end_20
    .catchall {:try_start_1b .. :try_end_20} :catchall_21

    .line 1965
    goto :goto_29

    .line 1963
    :catchall_21
    move-exception v0

    .line 1964
    const-string v1, "ShoalQs"

    const-string v2, "flashlight: blur removal"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1966
    :goto_29
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->clearEditorArea()V

    .line 1967
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->syncCollapsible()V

    .line 1968
    return-void
.end method

.method keepsHorizontalDrags(Landroid/view/View;FF)Z
    .registers 8

    .line 1478
    const/4 v0, 0x0

    :try_start_1
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->brightness:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;

    invoke-virtual {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->getVisibility()I

    move-result v1

    if-eqz v1, :cond_a

    return v0

    .line 1479
    :cond_a
    const/4 v1, 0x2

    new-array v2, v1, [I

    new-array v1, v1, [I

    .line 1480
    invoke-virtual {p1, v2}, Landroid/view/View;->getLocationInWindow([I)V

    .line 1481
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->brightness:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;

    invoke-virtual {p1, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->getLocationInWindow([I)V

    .line 1482
    aget p1, v2, v0

    int-to-float p1, p1

    add-float/2addr p1, p2

    const/4 p2, 0x1

    aget v2, v2, p2

    int-to-float v2, v2

    add-float/2addr v2, p3

    .line 1483
    aget p3, v1, v0

    int-to-float p3, p3

    cmpl-float p3, p1, p3

    if-ltz p3, :cond_4b

    aget p3, v1, v0

    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->brightness:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;

    invoke-virtual {v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->getWidth()I

    move-result v3

    add-int/2addr p3, v3

    int-to-float p3, p3

    cmpg-float p1, p1, p3

    if-gez p1, :cond_4b

    aget p1, v1, p2

    int-to-float p1, p1

    cmpl-float p1, v2, p1

    if-ltz p1, :cond_4b

    aget p1, v1, p2

    iget-object p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->brightness:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;

    invoke-virtual {p3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->getHeight()I

    move-result p3
    :try_end_44
    .catchall {:try_start_1 .. :try_end_44} :catchall_4c

    add-int/2addr p1, p3

    int-to-float p1, p1

    cmpg-float p1, v2, p1

    if-gez p1, :cond_4b

    move v0, p2

    :cond_4b
    return v0

    .line 1484
    :catchall_4c
    move-exception p1

    .line 1485
    return v0
.end method

.method synthetic lambda$applyExpansion$0$com-android-systemui-samsung-quicksetting-shoal-ShoalPanelView()V
    .registers 2

    .line 1247
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda46;

    invoke-direct {v0, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda46;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->guarded(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$applyExpansion$1$com-android-systemui-samsung-quicksetting-shoal-ShoalPanelView()V
    .registers 3

    .line 1248
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->started:Z

    if-eqz v0, :cond_12

    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->appliedE:F

    const/4 v1, 0x0

    cmpg-float v0, v0, v1

    if-gtz v0, :cond_12

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->editor:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    if-eqz v0, :cond_12

    invoke-static {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditor;->close(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    .line 1249
    :cond_12
    return-void
.end method

.method synthetic lambda$applyExpansion$2$com-android-systemui-samsung-quicksetting-shoal-ShoalPanelView()V
    .registers 2

    .line 1254
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda23;

    invoke-direct {v0, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda23;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->guarded(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$applyExpansion$3$com-android-systemui-samsung-quicksetting-shoal-ShoalPanelView()V
    .registers 3

    .line 1255
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->appliedE:F

    const/4 v1, 0x0

    cmpg-float v0, v0, v1

    if-gtz v0, :cond_a

    invoke-static {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->close(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    .line 1256
    :cond_a
    return-void
.end method

.method synthetic lambda$bindGrid$0$com-android-systemui-samsung-quicksetting-shoal-ShoalPanelView()V
    .registers 2

    .line 833
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda24;

    invoke-direct {v0, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda24;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    invoke-virtual {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->onMain(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$fadeEdit$0$com-android-systemui-samsung-quicksetting-shoal-ShoalPanelView(Landroid/animation/ValueAnimator;)V
    .registers 3

    .line 1792
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda5;

    invoke-direct {v0, p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda5;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;Landroid/animation/ValueAnimator;)V

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->guarded(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$fadeEdit$1$com-android-systemui-samsung-quicksetting-shoal-ShoalPanelView(Landroid/animation/ValueAnimator;)V
    .registers 2

    .line 1793
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    iput p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->editT:F

    .line 1794
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->applyEditFade()V

    .line 1795
    return-void
.end method

.method synthetic lambda$follow$0$com-android-systemui-samsung-quicksetting-shoal-ShoalPanelView()V
    .registers 2

    .line 1306
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda18;

    invoke-direct {v0, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda18;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->guarded(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$follow$1$com-android-systemui-samsung-quicksetting-shoal-ShoalPanelView()V
    .registers 3

    .line 1307
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->appliedE:F

    const/4 v1, 0x0

    cmpg-float v0, v0, v1

    if-gtz v0, :cond_a

    invoke-static {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->close(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    .line 1308
    :cond_a
    return-void
.end method

.method synthetic lambda$follow$2$com-android-systemui-samsung-quicksetting-shoal-ShoalPanelView()V
    .registers 2

    .line 1332
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda9;

    invoke-direct {v0, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda9;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->guarded(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$follow$3$com-android-systemui-samsung-quicksetting-shoal-ShoalPanelView()V
    .registers 2

    .line 1333
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->started:Z

    if-eqz v0, :cond_13

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->editor:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    if-eqz v0, :cond_13

    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->appliedE:F

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditor;->leavesEditing(F)Z

    move-result v0

    if-eqz v0, :cond_13

    invoke-static {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditor;->close(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    .line 1334
    :cond_13
    return-void
.end method

.method synthetic lambda$hideEditor$0$com-android-systemui-samsung-quicksetting-shoal-ShoalPanelView(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;)V
    .registers 3

    .line 1772
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->editFadingOut:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    if-eq v0, p1, :cond_5

    return-void

    .line 1773
    :cond_5
    invoke-virtual {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->removeView(Landroid/view/View;)V

    .line 1774
    const/4 p1, 0x0

    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->editFadingOut:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    .line 1775
    return-void
.end method

.method synthetic lambda$new$0$com-android-systemui-samsung-quicksetting-shoal-ShoalPanelView(Landroid/view/View;IIIIIIII)V
    .registers 10

    .line 269
    new-instance p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda1;

    invoke-direct {p1, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda1;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    invoke-virtual {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->onMain(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$new$1$com-android-systemui-samsung-quicksetting-shoal-ShoalPanelView(Landroid/view/View;IIIIIIII)V
    .registers 10

    .line 274
    new-instance p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda1;

    invoke-direct {p1, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda1;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    invoke-virtual {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->onMain(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$new$10$com-android-systemui-samsung-quicksetting-shoal-ShoalPanelView()Z
    .registers 4

    .line 657
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->started:Z

    if-eqz v0, :cond_1d

    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->tileUser:I

    if-ltz v0, :cond_1d

    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->tileUser:I

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->hostUser()I

    move-result v1

    if-eq v0, v1, :cond_1d

    .line 659
    const/4 v0, -0x1

    :try_start_11
    invoke-direct {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->updateTileUser(I)V
    :try_end_14
    .catchall {:try_start_11 .. :try_end_14} :catchall_15

    .line 662
    goto :goto_1d

    .line 660
    :catchall_15
    move-exception v0

    .line 661
    const-string v1, "ShoalQs"

    const-string v2, "retire tiles"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 664
    :cond_1d
    :goto_1d
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->expansionSync:Ljava/lang/Runnable;

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->guarded(Ljava/lang/Runnable;)V

    .line 665
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->sharedTilesSync:Ljava/lang/Runnable;

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->guarded(Ljava/lang/Runnable;)V

    .line 666
    const/4 v0, 0x1

    return v0
.end method

.method synthetic lambda$new$2$com-android-systemui-samsung-quicksetting-shoal-ShoalPanelView(Landroid/view/View;)V
    .registers 5

    .line 277
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->pager:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->pager:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->currentPage()I

    move-result v0

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->pager:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;

    invoke-virtual {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->pageCount()I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    rem-int/2addr v0, v2

    invoke-virtual {p1, v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->setPage(IZ)V

    return-void
.end method

.method synthetic lambda$new$3$com-android-systemui-samsung-quicksetting-shoal-ShoalPanelView(I)V
    .registers 4

    .line 278
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->pager:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;

    const/4 v1, 0x1

    invoke-virtual {v0, p1, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->setPage(IZ)V

    return-void
.end method

.method synthetic lambda$new$4$com-android-systemui-samsung-quicksetting-shoal-ShoalPanelView(FI)V
    .registers 3

    .line 295
    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->dots:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;

    invoke-virtual {p2, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;->setPosition(F)V

    .line 296
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->syncNotesIndicator()V

    .line 297
    return-void
.end method

.method synthetic lambda$new$5$com-android-systemui-samsung-quicksetting-shoal-ShoalPanelView(Landroid/view/View;IIIIIIII)V
    .registers 10

    .line 323
    new-instance p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda1;

    invoke-direct {p1, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda1;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    invoke-virtual {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->onMain(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$new$6$com-android-systemui-samsung-quicksetting-shoal-ShoalPanelView(Landroid/view/View;IIII)V
    .registers 6

    .line 328
    new-instance p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda1;

    invoke-direct {p1, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda1;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    invoke-virtual {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->onMain(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$new$7$com-android-systemui-samsung-quicksetting-shoal-ShoalPanelView(Landroid/view/View;IIIIIIII)V
    .registers 10

    .line 344
    new-instance p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda1;

    invoke-direct {p1, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda1;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    invoke-virtual {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->onMain(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$new$8$com-android-systemui-samsung-quicksetting-shoal-ShoalPanelView(Landroid/view/View;IIIIIIII)V
    .registers 10

    .line 345
    new-instance p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda1;

    invoke-direct {p1, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda1;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    invoke-virtual {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->onMain(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$new$9$com-android-systemui-samsung-quicksetting-shoal-ShoalPanelView(Landroid/view/View;IIIIIIII)V
    .registers 10

    .line 347
    new-instance p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda1;

    invoke-direct {p1, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda1;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    invoke-virtual {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->onMain(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$onApplyWindowInsets$0$com-android-systemui-samsung-quicksetting-shoal-ShoalPanelView(Landroid/view/WindowInsets;)V
    .registers 2

    .line 487
    invoke-direct {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->applyInsets(Landroid/view/WindowInsets;)V

    return-void
.end method

.method synthetic lambda$onAttachedToWindow$0$com-android-systemui-samsung-quicksetting-shoal-ShoalPanelView()V
    .registers 2

    .line 588
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->applyInsets(Landroid/view/WindowInsets;)V

    return-void
.end method

.method synthetic lambda$onLayout$0$com-android-systemui-samsung-quicksetting-shoal-ShoalPanelView()V
    .registers 2

    .line 570
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda7;

    invoke-direct {v0, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda7;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->guarded(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$onLayout$1$com-android-systemui-samsung-quicksetting-shoal-ShoalPanelView()V
    .registers 2

    .line 570
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->applyInsets(Landroid/view/WindowInsets;)V

    return-void
.end method

.method synthetic lambda$onNotesFraction$0$com-android-systemui-samsung-quicksetting-shoal-ShoalPanelView(F)V
    .registers 3

    .line 1459
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->header:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;

    if-eqz v0, :cond_9

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->header:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;

    invoke-virtual {v0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->setNotesFraction(F)V

    .line 1460
    :cond_9
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->syncNotesIndicator()V

    .line 1461
    iget p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->appliedE:F

    const/4 v0, 0x0

    cmpl-float p1, p1, v0

    if-lez p1, :cond_15

    const/4 p1, 0x1

    goto :goto_16

    :cond_15
    const/4 p1, 0x0

    :goto_16
    invoke-direct {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->notesShowing(Z)V

    .line 1462
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->syncCollapsible()V

    .line 1463
    return-void
.end method

.method synthetic lambda$refreshDensity$0$com-android-systemui-samsung-quicksetting-shoal-ShoalPanelView()V
    .registers 7

    .line 603
    sget-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalQs;->livePanel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    if-ne v0, p0, :cond_8c

    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->started:Z

    if-eqz v0, :cond_8c

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_8c

    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->density:F

    .line 604
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    invoke-static {v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalLayout;->replaceTree(FF)Z

    move-result v0

    if-eqz v0, :cond_8c

    .line 605
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v0, v0, Landroid/widget/FrameLayout;

    if-nez v0, :cond_29

    goto :goto_8c

    .line 606
    :cond_29
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout;

    .line 607
    new-instance v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->getContext()Landroid/content/Context;

    move-result-object v2

    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->host:Lcom/android/systemui/qs/QSHost;

    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->adapter:Lcom/android/systemui/samsung/quicksetting/SecQSPanelComposeAdapter;

    iget-object v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->scope:Lkotlinx/coroutines/CoroutineScope;

    invoke-direct {v1, v2, v3, v4, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;-><init>(Landroid/content/Context;Lcom/android/systemui/qs/QSHost;Lcom/android/systemui/samsung/quicksetting/SecQSPanelComposeAdapter;Lkotlinx/coroutines/CoroutineScope;)V

    .line 608
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->pager:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;

    invoke-virtual {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->currentPage()I

    move-result v2

    .line 611
    :try_start_44
    invoke-virtual {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->start()V

    .line 612
    invoke-virtual {v0, p0}, Landroid/widget/FrameLayout;->indexOfChild(Landroid/view/View;)I

    move-result v3

    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v5, -0x1

    invoke-direct {v4, v5, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v3, v4}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 614
    iget-object v3, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->pager:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;

    const/4 v4, 0x0

    invoke-virtual {v3, v2, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->setPage(IZ)V
    :try_end_5a
    .catchall {:try_start_44 .. :try_end_5a} :catchall_6a

    .line 625
    nop

    .line 626
    sput-object v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalQs;->livePanel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    .line 627
    invoke-virtual {v0, p0}, Landroid/widget/FrameLayout;->removeView(Landroid/view/View;)V

    .line 628
    invoke-static {}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsed;->onPanelChanged()V

    .line 629
    invoke-direct {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->syncCollapsible()V

    .line 630
    invoke-virtual {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->requestApplyInsets()V

    .line 631
    return-void

    .line 615
    :catchall_6a
    move-exception v2

    .line 616
    const-string v3, "ShoalQs"

    const-string v4, "density change: keeping previous panel"

    invoke-static {v3, v4, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 618
    :try_start_72
    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->removeView(Landroid/view/View;)V

    .line 619
    invoke-virtual {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->release()V
    :try_end_78
    .catchall {:try_start_72 .. :try_end_78} :catchall_82

    .line 621
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->host:Lcom/android/systemui/qs/QSHost;

    invoke-static {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditor;->register(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;Lcom/android/systemui/qs/QSHost;)V

    .line 622
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->syncCollapsible()V

    .line 623
    nop

    .line 624
    return-void

    .line 621
    :catchall_82
    move-exception v0

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->host:Lcom/android/systemui/qs/QSHost;

    invoke-static {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditor;->register(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;Lcom/android/systemui/qs/QSHost;)V

    .line 622
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->syncCollapsible()V

    .line 623
    throw v0

    .line 605
    :cond_8c
    :goto_8c
    return-void
.end method

.method synthetic lambda$setBrightnessMirror$0$com-android-systemui-samsung-quicksetting-shoal-ShoalPanelView(Landroid/animation/ValueAnimator;)V
    .registers 3

    .line 1361
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda6;

    invoke-direct {v0, p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda6;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;Landroid/animation/ValueAnimator;)V

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->guarded(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$setBrightnessMirror$1$com-android-systemui-samsung-quicksetting-shoal-ShoalPanelView(Landroid/animation/ValueAnimator;)V
    .registers 2

    .line 1362
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    iput p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->mirror:F

    .line 1363
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->applyMirror()V

    .line 1364
    return-void
.end method

.method synthetic lambda$showEditor$0$com-android-systemui-samsung-quicksetting-shoal-ShoalPanelView(Landroid/view/View;IIIIIIII)V
    .registers 10

    .line 1752
    new-instance p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda1;

    invoke-direct {p1, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda1;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    invoke-virtual {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->onMain(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$showEditor$1$com-android-systemui-samsung-quicksetting-shoal-ShoalPanelView(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;)V
    .registers 3

    .line 1756
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->editor:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    if-eq v0, p1, :cond_5

    return-void

    .line 1757
    :cond_5
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->scroll:Landroid/widget/ScrollView;

    const/4 v0, 0x4

    invoke-virtual {p1, v0}, Landroid/widget/ScrollView;->setVisibility(I)V

    .line 1758
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->column:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 1759
    return-void
.end method

.method synthetic lambda$showPlayer$0$com-android-systemui-samsung-quicksetting-shoal-ShoalPanelView(Landroid/view/View;IIIIIIII)V
    .registers 10

    .line 1893
    new-instance p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda1;

    invoke-direct {p1, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda1;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    invoke-virtual {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->onMain(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$showPopup$0$com-android-systemui-samsung-quicksetting-shoal-ShoalPanelView(Landroid/view/View;IIIIIIII)V
    .registers 10

    .line 1950
    new-instance p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda1;

    invoke-direct {p1, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda1;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    invoke-virtual {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->onMain(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$start$0$com-android-systemui-samsung-quicksetting-shoal-ShoalPanelView(Ljava/lang/Object;)V
    .registers 2

    .line 696
    new-instance p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda2;

    invoke-direct {p1, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda2;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    invoke-virtual {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->onMain(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$start$1$com-android-systemui-samsung-quicksetting-shoal-ShoalPanelView(Ljava/lang/Object;)V
    .registers 2

    .line 697
    new-instance p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda2;

    invoke-direct {p1, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda2;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    invoke-virtual {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->onMain(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$start$2$com-android-systemui-samsung-quicksetting-shoal-ShoalPanelView(Ljava/lang/Object;)V
    .registers 2

    .line 699
    new-instance p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda1;

    invoke-direct {p1, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda1;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    invoke-virtual {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->onMain(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$start$3$com-android-systemui-samsung-quicksetting-shoal-ShoalPanelView(Ljava/lang/Object;)V
    .registers 2

    .line 701
    new-instance p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda1;

    invoke-direct {p1, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda1;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    invoke-virtual {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->onMain(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$startContainerColor$0$com-android-systemui-samsung-quicksetting-shoal-ShoalPanelView(Ljava/lang/Object;)V
    .registers 3

    .line 447
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda44;

    invoke-direct {v0, p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda44;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;Ljava/lang/Object;)V

    invoke-virtual {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->onMain(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$startContainerColor$1$com-android-systemui-samsung-quicksetting-shoal-ShoalPanelView(Ljava/lang/Object;)V
    .registers 3

    .line 448
    instance-of v0, p1, Ljava/lang/Integer;

    if-eqz v0, :cond_19

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->theme:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;

    iget-object v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->liveContainer:Ljava/lang/Integer;

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f

    goto :goto_19

    .line 449
    :cond_f
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->theme:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;

    check-cast p1, Ljava/lang/Integer;

    iput-object p1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->liveContainer:Ljava/lang/Integer;

    .line 450
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->restyleAll()V

    .line 451
    return-void

    .line 448
    :cond_19
    :goto_19
    return-void
.end method

.method notesOn()Z
    .registers 2

    .line 1412
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->notesHost:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost;

    if-eqz v0, :cond_a

    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->notesPref:Z

    if-eqz v0, :cond_a

    const/4 v0, 0x1

    goto :goto_b

    :cond_a
    const/4 v0, 0x0

    :goto_b
    return v0
.end method

.method public onApplyWindowInsets(Landroid/view/WindowInsets;)Landroid/view/WindowInsets;
    .registers 3

    .line 487
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda22;

    invoke-direct {v0, p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda22;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;Landroid/view/WindowInsets;)V

    invoke-virtual {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->onMain(Ljava/lang/Runnable;)V

    .line 488
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->onApplyWindowInsets(Landroid/view/WindowInsets;)Landroid/view/WindowInsets;

    move-result-object p1

    return-object p1
.end method

.method protected onAttachedToWindow()V
    .registers 3

    .line 584
    invoke-super {p0}, Landroid/widget/FrameLayout;->onAttachedToWindow()V

    .line 585
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->density:F

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    invoke-static {v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalLayout;->replaceTree(FF)Z

    move-result v0

    if-eqz v0, :cond_1d

    .line 586
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda19;

    invoke-direct {v0, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda19;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    invoke-virtual {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->post(Ljava/lang/Runnable;)Z

    .line 587
    :cond_1d
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda20;

    invoke-direct {v0, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda20;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    invoke-virtual {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->onMain(Ljava/lang/Runnable;)V

    .line 588
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda21;

    invoke-direct {v0, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda21;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    invoke-virtual {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->onMain(Ljava/lang/Runnable;)V

    .line 589
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->preDraw:Landroid/view/ViewTreeObserver$OnPreDrawListener;

    invoke-virtual {v0, v1}, Landroid/view/ViewTreeObserver;->addOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V

    .line 590
    return-void
.end method

.method protected onConfigurationChanged(Landroid/content/res/Configuration;)V
    .registers 2

    .line 475
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 477
    new-instance p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda19;

    invoke-direct {p1, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda19;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    invoke-virtual {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->post(Ljava/lang/Runnable;)Z

    .line 481
    new-instance p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda25;

    invoke-direct {p1, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda25;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    invoke-virtual {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->onMain(Ljava/lang/Runnable;)V

    .line 483
    return-void
.end method

.method protected onDetachedFromWindow()V
    .registers 3

    .line 594
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->preDraw:Landroid/view/ViewTreeObserver$OnPreDrawListener;

    invoke-virtual {v0, v1}, Landroid/view/ViewTreeObserver;->removeOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V

    .line 595
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda10;

    invoke-direct {v0, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda10;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    invoke-virtual {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->onMain(Ljava/lang/Runnable;)V

    .line 596
    invoke-super {p0}, Landroid/widget/FrameLayout;->onDetachedFromWindow()V

    .line 597
    return-void
.end method

.method protected onLayout(ZIIII)V
    .registers 6

    .line 565
    invoke-super/range {p0 .. p5}, Landroid/widget/FrameLayout;->onLayout(ZIIII)V

    .line 566
    move-object p1, p0

    invoke-static {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->windowTop(Landroid/view/View;)I

    move-result p2

    sub-int/2addr p5, p3

    .line 567
    iget p3, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->lastWindowTop:I

    if-ne p2, p3, :cond_11

    iget p3, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->lastHeight:I

    if-eq p5, p3, :cond_1d

    .line 568
    :cond_11
    iput p2, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->lastWindowTop:I

    .line 569
    iput p5, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->lastHeight:I

    .line 570
    new-instance p2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda0;

    invoke-direct {p2, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda0;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    invoke-virtual {p0, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->post(Ljava/lang/Runnable;)Z

    .line 572
    :cond_1d
    return-void
.end method

.method onMain(Ljava/lang/Runnable;)V
    .registers 4

    .line 371
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    if-ne v0, v1, :cond_e

    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->guarded(Ljava/lang/Runnable;)V

    goto :goto_18

    :cond_e
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->main:Landroid/os/Handler;

    new-instance v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda43;

    invoke-direct {v1, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda43;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 372
    :goto_18
    return-void
.end method

.method public onTilesChanged()V
    .registers 2

    .line 826
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda24;

    invoke-direct {v0, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda24;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    invoke-virtual {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->onMain(Ljava/lang/Runnable;)V

    .line 827
    return-void
.end method

.method overlayBottom()I
    .registers 3

    .line 1976
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->column:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getBottom()I

    move-result v0

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->column:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getPaddingBottom()I

    move-result v1

    sub-int/2addr v0, v1

    return v0
.end method

.method overlayTop()I
    .registers 2

    .line 1972
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->column:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getTop()I

    move-result v0

    return v0
.end method

.method playerBottomPx()I
    .registers 5

    .line 1914
    :try_start_0
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->mediaDock:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->getVisibility()I

    move-result v0

    if-nez v0, :cond_35

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->mediaDock:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->getHeight()I

    move-result v0

    if-lez v0, :cond_35

    .line 1915
    const/4 v0, 0x2

    new-array v1, v0, [I

    new-array v0, v0, [I

    .line 1916
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->mediaDock:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;

    invoke-virtual {v2, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->getLocationInWindow([I)V

    .line 1917
    invoke-virtual {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->getLocationInWindow([I)V

    .line 1918
    const/4 v2, 0x1

    aget v0, v0, v2

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->getHeight()I

    move-result v3

    add-int/2addr v0, v3

    aget v1, v1, v2

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->mediaDock:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;

    invoke-virtual {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->getHeight()I

    move-result v2

    add-int/2addr v1, v2

    sub-int/2addr v0, v1

    const/4 v1, 0x0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0
    :try_end_34
    .catchall {:try_start_0 .. :try_end_34} :catchall_36

    return v0

    .line 1921
    :cond_35
    goto :goto_37

    .line 1920
    :catchall_36
    move-exception v0

    .line 1922
    :goto_37
    const/high16 v0, 0x42100000    # 36.0f

    invoke-direct {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->px(F)I

    move-result v0

    return v0
.end method

.method release()V
    .registers 6

    .line 706
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->sharedTiles:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSharedTiles;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSharedTiles;->clear()V

    .line 707
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->started:Z

    if-nez v0, :cond_a

    return-void

    .line 708
    :cond_a
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->started:Z

    .line 709
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->cancelTileRetry()V

    .line 710
    iget-boolean v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->watchingTileUser:Z

    const-string v2, "ShoalQs"

    if-eqz v1, :cond_28

    .line 711
    iput-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->watchingTileUser:Z

    .line 713
    :try_start_18
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->getContext()Landroid/content/Context;

    move-result-object v1

    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->tileRetry:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$TileBoundary;

    invoke-virtual {v1, v3}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_end_21
    .catchall {:try_start_18 .. :try_end_21} :catchall_22

    .line 716
    goto :goto_28

    .line 714
    :catchall_22
    move-exception v1

    .line 715
    const-string v3, "tile user unregister"

    invoke-static {v2, v3, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 718
    :cond_28
    :goto_28
    invoke-static {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->close(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    .line 720
    invoke-static {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditor;->close(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    .line 721
    invoke-static {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditor;->unregister(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    .line 722
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->finishEditFade()V

    .line 724
    invoke-static {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->close(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    .line 726
    :try_start_37
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->host:Lcom/android/systemui/qs/QSHost;

    invoke-interface {v1, p0}, Lcom/android/systemui/qs/QSHost;->removeCallback(Lcom/android/systemui/qs/QSHost$Callback;)V
    :try_end_3c
    .catchall {:try_start_37 .. :try_end_3c} :catchall_3d

    .line 729
    goto :goto_43

    .line 727
    :catchall_3d
    move-exception v1

    .line 728
    const-string v3, "removeCallback"

    invoke-static {v2, v3, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 731
    :goto_43
    const/4 v1, 0x0

    invoke-direct {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->bindGrid(Landroid/content/ContentResolver;)V

    .line 733
    invoke-direct {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->watchSliderPlace(Z)V

    .line 734
    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->expansionJob:Lkotlinx/coroutines/Job;

    invoke-static {v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->cancel(Lkotlinx/coroutines/Job;)V

    .line 735
    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->shadeJob:Lkotlinx/coroutines/Job;

    invoke-static {v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->cancel(Lkotlinx/coroutines/Job;)V

    .line 736
    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->detailJob:Lkotlinx/coroutines/Job;

    invoke-static {v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->cancel(Lkotlinx/coroutines/Job;)V

    .line 737
    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->legacyDetailJob:Lkotlinx/coroutines/Job;

    invoke-static {v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->cancel(Lkotlinx/coroutines/Job;)V

    .line 738
    iput-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->legacyDetailJob:Lkotlinx/coroutines/Job;

    iput-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->detailJob:Lkotlinx/coroutines/Job;

    iput-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->shadeJob:Lkotlinx/coroutines/Job;

    iput-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->expansionJob:Lkotlinx/coroutines/Job;

    .line 739
    iput-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->shadeRepo:Lcom/android/systemui/shade/data/repository/ShadeRepositoryImpl;

    .line 741
    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->containerJob:Lkotlinx/coroutines/Job;

    invoke-static {v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->cancel(Lkotlinx/coroutines/Job;)V

    .line 742
    iput-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->containerJob:Lkotlinx/coroutines/Job;

    .line 744
    move v1, v0

    :goto_70
    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->tiles:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v1, v3, :cond_9b

    .line 745
    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->tiles:Ljava/util/ArrayList;

    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;

    .line 746
    const/4 v4, 0x1

    iput-boolean v4, v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->released:Z

    .line 748
    :try_start_83
    iget-object v4, v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->tile:Lcom/android/systemui/plugins/qs/QSTile;

    invoke-interface {v4, v3}, Lcom/android/systemui/plugins/qs/QSTile;->removeCallback(Lcom/android/systemui/plugins/qs/QSTile$Callback;)V

    .line 749
    iget-boolean v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->listening:Z

    if-eqz v4, :cond_91

    iget-object v3, v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->tile:Lcom/android/systemui/plugins/qs/QSTile;

    invoke-interface {v3, p0, v0}, Lcom/android/systemui/plugins/qs/QSTile;->setListening(Ljava/lang/Object;Z)V
    :try_end_91
    .catchall {:try_start_83 .. :try_end_91} :catchall_92

    .line 752
    :cond_91
    goto :goto_98

    .line 750
    :catchall_92
    move-exception v3

    .line 751
    const-string v4, "tile release"

    invoke-static {v2, v4, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 744
    :goto_98
    add-int/lit8 v1, v1, 0x1

    goto :goto_70

    .line 754
    :cond_9b
    iput-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->listening:Z

    .line 756
    :try_start_9d
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->brightness:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;

    invoke-virtual {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->release()V
    :try_end_a2
    .catchall {:try_start_9d .. :try_end_a2} :catchall_a3

    .line 759
    goto :goto_a9

    .line 757
    :catchall_a3
    move-exception v1

    .line 758
    const-string v3, "brightness release"

    invoke-static {v2, v3, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 761
    :goto_a9
    :try_start_a9
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->mediaDock:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;

    invoke-virtual {v1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->setListening(Z)V
    :try_end_ae
    .catchall {:try_start_a9 .. :try_end_ae} :catchall_af

    .line 764
    goto :goto_b5

    .line 762
    :catchall_af
    move-exception v1

    .line 763
    const-string v3, "media dock release"

    invoke-static {v2, v3, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 767
    :goto_b5
    :try_start_b5
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->notesPage:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;

    if-eqz v1, :cond_be

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->notesPage:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;

    invoke-virtual {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->release()V

    .line 768
    :cond_be
    invoke-direct {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->watchNotesPref(Z)V

    .line 769
    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesInput;->setActive(Z)V
    :try_end_c4
    .catchall {:try_start_b5 .. :try_end_c4} :catchall_c5

    .line 772
    goto :goto_cb

    .line 770
    :catchall_c5
    move-exception v1

    .line 771
    const-string v3, "notes release"

    invoke-static {v2, v3, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 774
    :goto_cb
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->clearSliderArea()V

    .line 775
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->clearPagerAreas()V

    .line 776
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->tiles:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    .line 777
    move v1, v0

    :goto_d7
    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->pager:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;

    invoke-virtual {v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->getChildCount()I

    move-result v3

    if-ge v1, v3, :cond_ed

    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->pager:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;

    invoke-virtual {v3, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/view/ViewGroup;

    invoke-virtual {v3}, Landroid/view/ViewGroup;->removeAllViews()V

    add-int/lit8 v1, v1, 0x1

    goto :goto_d7

    .line 778
    :cond_ed
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->pager:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;

    invoke-virtual {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->removeAllViews()V

    .line 779
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->footer:Landroid/widget/FrameLayout;

    const/16 v3, 0x8

    invoke-virtual {v1, v3}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 780
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->adapter:Lcom/android/systemui/samsung/quicksetting/SecQSPanelComposeAdapter;

    iget-object v1, v1, Lcom/android/systemui/samsung/quicksetting/SecQSPanelComposeAdapter;->collapsibleAreas:Ljava/util/Map;

    const-string v3, "ShoalPanel"

    invoke-interface {v1, v3}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 781
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->clearTileAreas()V

    .line 782
    iput-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->areaSet:Z

    .line 783
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->adapter:Lcom/android/systemui/samsung/quicksetting/SecQSPanelComposeAdapter;

    iget-object v1, v1, Lcom/android/systemui/samsung/quicksetting/SecQSPanelComposeAdapter;->_isCollapsible:Lkotlinx/coroutines/flow/StateFlowImpl;

    invoke-virtual {v1}, Lkotlinx/coroutines/flow/StateFlowImpl;->getValue()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_120

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->adapter:Lcom/android/systemui/samsung/quicksetting/SecQSPanelComposeAdapter;

    iget-object v0, v0, Lcom/android/systemui/samsung/quicksetting/SecQSPanelComposeAdapter;->_isCollapsible:Lkotlinx/coroutines/flow/StateFlowImpl;

    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {v0, v1}, Lkotlinx/coroutines/flow/StateFlowImpl;->setValue(Ljava/lang/Object;)V

    .line 784
    :cond_120
    const-string v0, "released"

    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 785
    return-void
.end method

.method retryTiles()V
    .registers 5

    .line 870
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->started:Z

    if-eqz v0, :cond_26

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->tileRetry:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$TileBoundary;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->hasCallbacks(Ljava/lang/Runnable;)Z

    move-result v0

    if-eqz v0, :cond_f

    goto :goto_26

    .line 871
    :cond_f
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->tileRetry:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$TileBoundary;

    iget v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->retryDelay:I

    int-to-long v2, v2

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 872
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->retryDelay:I

    mul-int/lit8 v0, v0, 0x2

    const/16 v1, 0x7530

    invoke-static {v1, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->retryDelay:I

    .line 873
    return-void

    .line 870
    :cond_26
    :goto_26
    return-void
.end method

.method setBrightnessMirror(Z)V
    .registers 8

    .line 1354
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->mirrorOn:Z

    if-ne p1, v0, :cond_5

    return-void

    .line 1355
    :cond_5
    iput-boolean p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->mirrorOn:Z

    .line 1357
    const/high16 v0, 0x3f800000    # 1.0f

    const/4 v1, 0x0

    :try_start_a
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->mirrorAnim:Landroid/animation/ValueAnimator;

    if-eqz v2, :cond_13

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->mirrorAnim:Landroid/animation/ValueAnimator;

    invoke-virtual {v2}, Landroid/animation/ValueAnimator;->cancel()V

    .line 1358
    :cond_13
    iget v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->mirror:F

    if-eqz p1, :cond_19

    move v3, v0

    goto :goto_1a

    :cond_19
    move v3, v1

    :goto_1a
    const/4 v4, 0x2

    new-array v4, v4, [F

    const/4 v5, 0x0

    aput v2, v4, v5

    const/4 v2, 0x1

    aput v3, v4, v2

    invoke-static {v4}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v2

    iput-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->mirrorAnim:Landroid/animation/ValueAnimator;

    .line 1359
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->mirrorAnim:Landroid/animation/ValueAnimator;

    const-wide/16 v3, 0xfa

    invoke-virtual {v2, v3, v4}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 1360
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->mirrorAnim:Landroid/animation/ValueAnimator;

    new-instance v3, Landroid/view/animation/DecelerateInterpolator;

    const/high16 v4, 0x3fc00000    # 1.5f

    invoke-direct {v3, v4}, Landroid/view/animation/DecelerateInterpolator;-><init>(F)V

    invoke-virtual {v2, v3}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 1361
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->mirrorAnim:Landroid/animation/ValueAnimator;

    new-instance v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda11;

    invoke-direct {v3, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda11;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    invoke-virtual {v2, v3}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 1365
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->mirrorAnim:Landroid/animation/ValueAnimator;

    invoke-virtual {v2}, Landroid/animation/ValueAnimator;->start()V
    :try_end_4b
    .catchall {:try_start_a .. :try_end_4b} :catchall_4c

    .line 1370
    goto :goto_5d

    .line 1366
    :catchall_4c
    move-exception v2

    .line 1367
    const-string v3, "ShoalQs"

    const-string v4, "brightness mirror"

    invoke-static {v3, v4, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1368
    if-eqz p1, :cond_57

    goto :goto_58

    :cond_57
    move v0, v1

    :goto_58
    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->mirror:F

    .line 1369
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->applyMirror()V

    .line 1371
    :goto_5d
    return-void
.end method

.method shadeFraction()F
    .registers 3

    .line 1203
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->appliedShade:F

    const/4 v1, 0x0

    cmpg-float v0, v0, v1

    if-gez v0, :cond_a

    const/high16 v0, 0x3f800000    # 1.0f

    goto :goto_c

    :cond_a
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->appliedShade:F

    :goto_c
    return v0
.end method

.method showEditor(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;)V
    .registers 4

    .line 1746
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->editor:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    if-eqz v0, :cond_5

    return-void

    .line 1747
    :cond_5
    invoke-static {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->close(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    .line 1748
    invoke-static {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->close(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    .line 1749
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->finishEditFade()V

    .line 1750
    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->editor:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    .line 1751
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v1, -0x1

    invoke-direct {v0, v1, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, p1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1752
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda48;

    invoke-direct {v0, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda48;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    invoke-virtual {p1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    .line 1755
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda49;

    invoke-direct {v0, p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda49;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;)V

    const/high16 p1, 0x3f800000    # 1.0f

    invoke-direct {p0, p1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->fadeEdit(FLjava/lang/Runnable;)V

    .line 1760
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->syncCollapsible()V

    .line 1761
    return-void
.end method

.method showNotesPage(Z)V
    .registers 4

    .line 1491
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->notesOn()Z

    move-result v0

    if-eqz v0, :cond_c

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->notesHost:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost;

    const/4 v1, 0x1

    invoke-virtual {v0, p1, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost;->showNotes(ZZ)V

    .line 1492
    :cond_c
    return-void
.end method

.method showPlayer(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;)V
    .registers 4

    .line 1888
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->player:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;

    if-eqz v0, :cond_5

    return-void

    .line 1889
    :cond_5
    invoke-static {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->close(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    .line 1890
    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->player:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;

    .line 1891
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->scroll:Landroid/widget/ScrollView;

    invoke-virtual {v0}, Landroid/widget/ScrollView;->getAlpha()F

    move-result v0

    invoke-virtual {p1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->setAlpha(F)V

    .line 1892
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v1, -0x1

    invoke-direct {v0, v1, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, p1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1893
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda8;

    invoke-direct {v0, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda8;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    invoke-virtual {p1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    .line 1894
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->syncCollapsible()V

    .line 1895
    return-void
.end method

.method showPopup(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;)V
    .registers 6

    .line 1938
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->popup:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;

    if-eqz v0, :cond_5

    return-void

    .line 1939
    :cond_5
    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->popup:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;

    .line 1940
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->scroll:Landroid/widget/ScrollView;

    invoke-virtual {v0}, Landroid/widget/ScrollView;->getAlpha()F

    move-result v0

    invoke-virtual {p1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->setAlpha(F)V

    .line 1941
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v1, -0x1

    invoke-direct {v0, v1, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, p1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1942
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->column:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 1943
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->column:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const v1, 0x3eb33333    # 0.35f

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v1, 0x96

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 1945
    :try_start_38
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->column:Landroid/widget/LinearLayout;

    .line 1946
    const/high16 v1, 0x41600000    # 14.0f

    invoke-direct {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->px(F)I

    move-result v2

    int-to-float v2, v2

    invoke-direct {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->px(F)I

    move-result v1

    int-to-float v1, v1

    sget-object v3, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    .line 1945
    invoke-static {v2, v1, v3}, Landroid/graphics/RenderEffect;->createBlurEffect(FFLandroid/graphics/Shader$TileMode;)Landroid/graphics/RenderEffect;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setRenderEffect(Landroid/graphics/RenderEffect;)V
    :try_end_4f
    .catchall {:try_start_38 .. :try_end_4f} :catchall_50

    .line 1949
    goto :goto_58

    .line 1947
    :catchall_50
    move-exception v0

    .line 1948
    const-string v1, "ShoalQs"

    const-string v2, "flashlight: no blur behind the popup"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1950
    :goto_58
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda26;

    invoke-direct {v0, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda26;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    invoke-virtual {p1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    .line 1951
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->syncCollapsible()V

    .line 1952
    return-void
.end method

.method start()V
    .registers 7

    .line 670
    const-string v0, "ShoalQs"

    iget-boolean v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->started:Z

    if-eqz v1, :cond_7

    return-void

    .line 671
    :cond_7
    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->started:Z

    .line 672
    const/4 v2, 0x0

    invoke-direct {p0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->applyInsets(Landroid/view/WindowInsets;)V

    .line 674
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->host:Lcom/android/systemui/qs/QSHost;

    invoke-static {p0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditor;->register(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;Lcom/android/systemui/qs/QSHost;)V

    .line 677
    :try_start_13
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->getContext()Landroid/content/Context;

    move-result-object v2

    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->tileRetry:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$TileBoundary;

    new-instance v4, Landroid/content/IntentFilter;

    const-string v5, "android.intent.action.USER_SWITCHED"

    invoke-direct {v4, v5}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    const/4 v5, 0x4

    invoke-virtual {v2, v3, v4, v5}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;

    .line 679
    iput-boolean v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->watchingTileUser:Z
    :try_end_26
    .catchall {:try_start_13 .. :try_end_26} :catchall_27

    .line 682
    goto :goto_2d

    .line 680
    :catchall_27
    move-exception v2

    .line 681
    const-string v3, "tile user receiver"

    invoke-static {v0, v3, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 683
    :goto_2d
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->host:Lcom/android/systemui/qs/QSHost;

    invoke-interface {v2, p0}, Lcom/android/systemui/qs/QSHost;->addCallback(Lcom/android/systemui/qs/QSHost$Callback;)V

    .line 684
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->rebuildTiles()V

    .line 685
    invoke-direct {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->watchSliderPlace(Z)V

    .line 687
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->startContainerColor()V

    .line 688
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->restyleAll()V

    .line 691
    const/4 v1, 0x3

    invoke-static {v0, v1}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->motionLog:Z

    .line 692
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->findShadeRepository()Lcom/android/systemui/shade/data/repository/ShadeRepositoryImpl;

    move-result-object v0

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->shadeRepo:Lcom/android/systemui/shade/data/repository/ShadeRepositoryImpl;

    .line 693
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->shadeLatched:Z

    .line 694
    const/high16 v0, -0x40800000    # -1.0f

    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->appliedShade:F

    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->appliedS:F

    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->appliedE:F

    .line 695
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->syncExpansion()V

    .line 696
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->scope:Lkotlinx/coroutines/CoroutineScope;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->adapter:Lcom/android/systemui/samsung/quicksetting/SecQSPanelComposeAdapter;

    iget-object v1, v1, Lcom/android/systemui/samsung/quicksetting/SecQSPanelComposeAdapter;->expansionFraction:Lkotlinx/coroutines/flow/ReadonlyStateFlow;

    new-instance v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda13;

    invoke-direct {v2, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda13;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    invoke-static {v0, v1, v2}, Lcom/android/systemui/util/kotlin/JavaAdapterKt;->collectFlow(Lkotlinx/coroutines/CoroutineScope;Lkotlinx/coroutines/flow/Flow;Ljava/util/function/Consumer;)Lkotlinx/coroutines/Job;

    move-result-object v0

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->expansionJob:Lkotlinx/coroutines/Job;

    .line 697
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->scope:Lkotlinx/coroutines/CoroutineScope;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->adapter:Lcom/android/systemui/samsung/quicksetting/SecQSPanelComposeAdapter;

    iget-object v1, v1, Lcom/android/systemui/samsung/quicksetting/SecQSPanelComposeAdapter;->qqsExpansionFraction:Lkotlinx/coroutines/flow/ReadonlyStateFlow;

    new-instance v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda14;

    invoke-direct {v2, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda14;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    invoke-static {v0, v1, v2}, Lcom/android/systemui/util/kotlin/JavaAdapterKt;->collectFlow(Lkotlinx/coroutines/CoroutineScope;Lkotlinx/coroutines/flow/Flow;Ljava/util/function/Consumer;)Lkotlinx/coroutines/Job;

    move-result-object v0

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->shadeJob:Lkotlinx/coroutines/Job;

    .line 699
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->scope:Lkotlinx/coroutines/CoroutineScope;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->adapter:Lcom/android/systemui/samsung/quicksetting/SecQSPanelComposeAdapter;

    iget-object v1, v1, Lcom/android/systemui/samsung/quicksetting/SecQSPanelComposeAdapter;->detailVisible:Lkotlinx/coroutines/flow/ReadonlyStateFlow;

    new-instance v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda15;

    invoke-direct {v2, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda15;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    invoke-static {v0, v1, v2}, Lcom/android/systemui/util/kotlin/JavaAdapterKt;->collectFlow(Lkotlinx/coroutines/CoroutineScope;Lkotlinx/coroutines/flow/Flow;Ljava/util/function/Consumer;)Lkotlinx/coroutines/Job;

    move-result-object v0

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->detailJob:Lkotlinx/coroutines/Job;

    .line 700
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->scope:Lkotlinx/coroutines/CoroutineScope;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->adapter:Lcom/android/systemui/samsung/quicksetting/SecQSPanelComposeAdapter;

    iget-object v1, v1, Lcom/android/systemui/samsung/quicksetting/SecQSPanelComposeAdapter;->legacyDetailVisible:Lkotlinx/coroutines/flow/ReadonlyStateFlow;

    new-instance v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda16;

    invoke-direct {v2, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda16;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    invoke-static {v0, v1, v2}, Lcom/android/systemui/util/kotlin/JavaAdapterKt;->collectFlow(Lkotlinx/coroutines/CoroutineScope;Lkotlinx/coroutines/flow/Flow;Ljava/util/function/Consumer;)Lkotlinx/coroutines/Job;

    move-result-object v0

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->legacyDetailJob:Lkotlinx/coroutines/Job;

    .line 702
    return-void
.end method

.method syncExpansion()V
    .registers 10

    .line 1176
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->started:Z

    if-nez v0, :cond_5

    return-void

    .line 1177
    :cond_5
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->readExpansion()F

    move-result v0

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMotion;->clean(F)F

    move-result v0

    .line 1178
    invoke-direct {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->readShade(F)F

    move-result v1

    .line 1181
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->adapter:Lcom/android/systemui/samsung/quicksetting/SecQSPanelComposeAdapter;

    iget-object v2, v2, Lcom/android/systemui/samsung/quicksetting/SecQSPanelComposeAdapter;->qqsExpansionFraction:Lkotlinx/coroutines/flow/ReadonlyStateFlow;

    invoke-virtual {v2}, Lkotlinx/coroutines/flow/ReadonlyStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v2

    .line 1182
    instance-of v3, v2, Ljava/lang/Number;

    if-eqz v3, :cond_28

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->floatValue()F

    move-result v2

    invoke-static {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMotion;->clean(F)F

    move-result v2

    goto :goto_2a

    :cond_28
    const/high16 v2, 0x3f800000    # 1.0f

    .line 1183
    :goto_2a
    iget v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->appliedShade:F

    cmpl-float v3, v2, v3

    const/4 v4, 0x3

    const-string v5, "ShoalQs"

    const/4 v6, 0x0

    if-eqz v3, :cond_71

    .line 1184
    cmpl-float v3, v2, v6

    if-lez v3, :cond_44

    iget v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->appliedShade:F

    cmpl-float v3, v3, v6

    if-gtz v3, :cond_44

    invoke-static {v5, v4}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result v3

    iput-boolean v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->motionLog:Z

    .line 1185
    :cond_44
    iput v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->appliedShade:F

    .line 1186
    invoke-static {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsed;->setShade(F)V

    .line 1187
    iget-boolean v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->motionLog:Z

    if-eqz v3, :cond_71

    invoke-static {}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsed;->rowState()Ljava/lang/String;

    move-result-object v3

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "motion shade="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v7, " row="

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v5, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1189
    :cond_71
    iget v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->appliedE:F

    cmpl-float v2, v0, v2

    if-nez v2, :cond_7e

    iget v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->appliedS:F

    cmpl-float v2, v1, v2

    if-nez v2, :cond_7e

    return-void

    .line 1190
    :cond_7e
    cmpl-float v2, v0, v6

    if-lez v2, :cond_8e

    iget v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->appliedE:F

    cmpl-float v2, v2, v6

    if-gtz v2, :cond_8e

    invoke-static {v5, v4}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result v2

    iput-boolean v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->motionLog:Z

    .line 1191
    :cond_8e
    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->appliedE:F

    .line 1192
    iput v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->appliedS:F

    .line 1193
    invoke-direct {p0, v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->applyExpansion(FF)V

    .line 1194
    return-void
.end method

.method tileContext()Landroid/content/Context;
    .registers 3

    .line 895
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->host:Lcom/android/systemui/qs/QSHost;

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditor;->layoutContext(Lcom/android/systemui/qs/QSHost;)Landroid/content/Context;

    move-result-object v0

    .line 896
    nop

    .line 897
    if-eqz v0, :cond_f

    .line 898
    :try_start_9
    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditor;->userOf(Landroid/content/Context;)I

    move-result v1
    :try_end_d
    .catchall {:try_start_9 .. :try_end_d} :catchall_e

    .line 900
    goto :goto_10

    .line 899
    :catchall_e
    move-exception v1

    .line 901
    :cond_f
    const/4 v1, -0x1

    :goto_10
    invoke-direct {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->updateTileUser(I)V

    .line 902
    if-ltz v1, :cond_16

    goto :goto_17

    :cond_16
    const/4 v0, 0x0

    :goto_17
    return-object v0
.end method

.method tilePage()I
    .registers 2

    .line 1472
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->pager:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->currentPage()I

    move-result v0

    return v0
.end method
