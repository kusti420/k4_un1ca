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

.field static final GAP:F = 8.0f

.field private static final GEOMETRY_ONLY:I = 0x20000d80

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

.field private static final SIDE_SLIDER_GAP:F = 8.0f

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

.field private final builtFor:Landroid/content/res/Configuration;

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

.field private final column:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;

.field private containerJob:Lkotlinx/coroutines/Job;

.field private final density:F

.field private detailJob:Lkotlinx/coroutines/Job;

.field private final dots:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;

.field private final editCell:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton;

.field private editFade:Landroid/animation/ValueAnimator;

.field private editFadingOut:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

.field private editInGrid:Z

.field private editT:F

.field editor:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

.field private editorAreaSet:Z

.field private editorAvailable:Z

.field private final editorRect:Landroid/graphics/Rect;

.field private expansionJob:Lkotlinx/coroutines/Job;

.field private final expansionSync:Ljava/lang/Runnable;

.field private fingerDown:Z

.field private fit:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;

.field private fitAnim:Landroid/animation/ValueAnimator;

.field private fitStep:I

.field private fitWaits:Z

.field private following:Z

.field private final footerActions:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;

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

.field private nameWaits:Z

.field night:Z

.field private final notesHost:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost;

.field private final notesIndicator:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost$Indicator;

.field private final notesPage:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;

.field private notesPref:Z

.field private notesPrefWatch:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalUser$Watch;

.field private final pager:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;

.field private pagerAreaCount:I

.field private final pagerRect:Landroid/graphics/Rect;

.field private pillFits:Z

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

.field private sliderAtBottom:Z

.field private sliderPlaceWatch:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalUser$Watch;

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
.method public static synthetic $r8$lambda$1Ae0HZ5kwbPTIeD21kbSenPSHpY(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V
    .registers 1

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->syncEditButton()V

    return-void
.end method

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

.method public static synthetic $r8$lambda$7Gp_zCpqKCIOSg6iQtrR-ZYS918(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V
    .registers 1

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->readNotesPref()V

    return-void
.end method

.method public static synthetic $r8$lambda$Agi4adVPWrQBHo3xpPXpu6kdcds(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V
    .registers 1

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->restyleStanding()V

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

.method public static synthetic $r8$lambda$PuB5uJJSQIckKItHHxsk9Rcs8d4(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V
    .registers 1

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->placeSlider()V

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

.method static bridge synthetic -$$Nest$mbindUser(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V
    .registers 1

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->bindUser()V

    return-void
.end method

.method static bridge synthetic -$$Nest$smguarded(Ljava/lang/Runnable;)V
    .registers 1

    invoke-static {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->guarded(Ljava/lang/Runnable;)V

    return-void
.end method

.method constructor <init>(Landroid/content/Context;Lcom/android/systemui/qs/QSHost;Lcom/android/systemui/samsung/quicksetting/SecQSPanelComposeAdapter;Lkotlinx/coroutines/CoroutineScope;)V
    .registers 24

    .line 221
    move-object/from16 v2, p0

    move-object/from16 v1, p1

    invoke-direct/range {p0 .. p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 135
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;

    invoke-direct {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;-><init>()V

    iput-object v0, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->theme:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;

    .line 177
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v3

    invoke-direct {v0, v3}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->main:Landroid/os/Handler;

    .line 180
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    iput-object v0, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->sheetGround:Landroid/graphics/drawable/GradientDrawable;

    .line 195
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->tiles:Ljava/util/ArrayList;

    .line 203
    const/4 v7, 0x2

    new-array v0, v7, [I

    iput-object v0, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->loc:[I

    .line 206
    const/4 v8, -0x1

    iput v8, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->tileUser:I

    .line 213
    new-array v0, v7, [I

    iput-object v0, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->tileLoc:[I

    .line 215
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->sliderRect:Landroid/graphics/Rect;

    .line 218
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->pagerRect:Landroid/graphics/Rect;

    .line 480
    new-instance v0, Landroid/content/res/Configuration;

    invoke-direct {v0}, Landroid/content/res/Configuration;-><init>()V

    iput-object v0, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->builtFor:Landroid/content/res/Configuration;

    .line 576
    const/high16 v0, -0x80000000

    iput v0, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->lastWindowTop:I

    iput v8, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->lastHeight:I

    .line 653
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSharedTiles;

    invoke-direct {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSharedTiles;-><init>()V

    iput-object v0, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->sharedTiles:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSharedTiles;

    .line 672
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda3;

    invoke-direct {v0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda3;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    iput-object v0, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->expansionSync:Ljava/lang/Runnable;

    .line 673
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda45;

    invoke-direct {v0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda45;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    iput-object v0, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->sharedTilesSync:Ljava/lang/Runnable;

    .line 674
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda46;

    invoke-direct {v0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda46;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    iput-object v0, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->preDraw:Landroid/view/ViewTreeObserver$OnPreDrawListener;

    .line 857
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$TileBoundary;

    const/4 v9, 0x0

    invoke-direct {v0, v2, v9}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$TileBoundary;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView-IA;)V

    iput-object v0, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->tileRetry:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$TileBoundary;

    .line 858
    const/16 v0, 0xfa

    iput v0, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->retryDelay:I

    .line 1063
    const/4 v10, 0x0

    iput v10, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->fitStep:I

    .line 1436
    const/high16 v0, -0x40800000    # -1.0f

    iput v0, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->appliedE:F

    iput v0, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->appliedS:F

    .line 1438
    iput v0, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->appliedShade:F

    .line 1737
    const/4 v11, 0x1

    iput-boolean v11, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->notesPref:Z

    .line 2075
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->editorRect:Landroid/graphics/Rect;

    .line 222
    iget-object v0, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->builtFor:Landroid/content/res/Configuration;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/content/res/Configuration;->updateFrom(Landroid/content/res/Configuration;)I

    .line 223
    move-object/from16 v0, p2

    iput-object v0, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->host:Lcom/android/systemui/qs/QSHost;

    .line 224
    move-object/from16 v0, p3

    iput-object v0, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->adapter:Lcom/android/systemui/samsung/quicksetting/SecQSPanelComposeAdapter;

    .line 225
    move-object/from16 v0, p4

    iput-object v0, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->scope:Lkotlinx/coroutines/CoroutineScope;

    .line 226
    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    iput v0, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->density:F

    .line 232
    const-string v0, "persist.sys.qs_panel_top"

    invoke-static {v0, v10}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v0

    const/16 v3, 0x190

    invoke-static {v0, v10, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->clamp(III)I

    move-result v0

    iput v0, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->topGap:I

    .line 242
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;

    invoke-direct {v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;-><init>(Landroid/content/Context;)V

    iput-object v0, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->column:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;

    .line 243
    iget-object v0, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->column:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;

    invoke-virtual {v0, v11}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->setOrientation(I)V

    .line 244
    iget-object v0, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->sheetGround:Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {v0, v10}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 245
    iget-object v0, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->sheetGround:Landroid/graphics/drawable/GradientDrawable;

    const/high16 v3, 0x41b00000    # 22.0f

    invoke-direct {v2, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->px(F)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v0, v3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 246
    iget-object v0, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->column:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;

    iget-object v3, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->sheetGround:Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {v0, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 247
    const/high16 v0, 0x41800000    # 16.0f

    invoke-direct {v2, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->px(F)I

    move-result v3

    .line 248
    invoke-static {v1, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->create(Landroid/content/Context;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;

    move-result-object v0

    iput-object v0, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->header:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;

    .line 249
    iget-object v0, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->header:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;

    const/4 v12, -0x2

    if-eqz v0, :cond_10e

    .line 250
    iget-object v0, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->header:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;

    const/high16 v4, 0x41a00000    # 20.0f

    invoke-direct {v2, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->px(F)I

    move-result v5

    invoke-direct {v2, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->px(F)I

    move-result v4

    invoke-virtual {v0, v5, v10, v4, v10}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->setPadding(IIII)V

    .line 251
    iget-object v0, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->column:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;

    iget-object v4, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->header:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v8, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v4, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 254
    :cond_10e
    new-instance v0, Landroid/widget/ScrollView;

    invoke-direct {v0, v1}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    iput-object v0, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->scroll:Landroid/widget/ScrollView;

    .line 255
    iget-object v0, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->scroll:Landroid/widget/ScrollView;

    invoke-virtual {v0, v10}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    .line 256
    iget-object v0, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->scroll:Landroid/widget/ScrollView;

    invoke-virtual {v0, v7}, Landroid/widget/ScrollView;->setOverScrollMode(I)V

    .line 257
    iget-object v0, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->scroll:Landroid/widget/ScrollView;

    invoke-virtual {v0, v11}, Landroid/widget/ScrollView;->setClipToPadding(Z)V

    .line 258
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->sheet:Landroid/widget/LinearLayout;

    .line 259
    iget-object v0, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->sheet:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v11}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 260
    iget-object v0, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->sheet:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v3, v10, v3, v10}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 261
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;

    invoke-direct {v0, v1, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;-><init>(Landroid/content/Context;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    iput-object v0, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->brightness:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;

    .line 262
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    .line 263
    const/high16 v4, 0x42bc0000    # 94.0f

    invoke-direct {v2, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->px(F)I

    move-result v4

    invoke-direct {v0, v8, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 264
    iput v11, v0, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    .line 265
    iget-object v4, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->header:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;

    const/high16 v5, 0x41400000    # 12.0f

    if-eqz v4, :cond_152

    const/high16 v4, 0x41200000    # 10.0f

    goto :goto_153

    :cond_152
    move v4, v5

    :goto_153
    invoke-direct {v2, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->px(F)I

    move-result v4

    iput v4, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 266
    invoke-direct {v2, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->px(F)I

    move-result v4

    iput v4, v0, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 267
    iget-object v4, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->sheet:Landroid/widget/LinearLayout;

    iget-object v5, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->brightness:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;

    invoke-virtual {v4, v5, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 268
    iget-object v0, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->brightness:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;

    new-instance v4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda47;

    invoke-direct {v4, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda47;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    invoke-virtual {v0, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    .line 270
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;

    invoke-direct {v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;-><init>(Landroid/content/Context;)V

    iput-object v0, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->pager:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;

    .line 271
    iget-object v0, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->sheet:Landroid/widget/LinearLayout;

    iget-object v4, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->pager:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v8, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 273
    iget-object v0, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->pager:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;

    new-instance v4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda48;

    invoke-direct {v4, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda48;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    invoke-virtual {v0, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    .line 274
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;

    invoke-direct {v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;-><init>(Landroid/content/Context;)V

    iput-object v0, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->dots:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;

    .line 275
    iget-object v0, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->dots:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;

    new-instance v4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda49;

    invoke-direct {v4, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda49;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    invoke-virtual {v0, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 276
    iget-object v0, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->dots:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;

    new-instance v4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda50;

    invoke-direct {v4, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda50;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    iput-object v4, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;->pageTo:Ljava/util/function/IntConsumer;

    .line 277
    invoke-static {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditor;->available(Landroid/content/Context;)Z

    move-result v0

    iput-boolean v0, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->editorAvailable:Z

    .line 278
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton;

    invoke-direct {v0, v1, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton;-><init>(Landroid/content/Context;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    iput-object v0, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->editCell:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton;

    .line 279
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton;

    invoke-direct {v0, v1, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton;-><init>(Landroid/content/Context;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    iput-object v0, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->footerEdit:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton;

    .line 281
    iget-object v0, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->footerEdit:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton;

    iput-boolean v11, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton;->compact:Z

    .line 282
    iget-object v0, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->footerEdit:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton;->restyle()V

    .line 284
    iget-object v0, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->footerEdit:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton;

    iget-boolean v4, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->editorAvailable:Z

    if-eqz v4, :cond_1cc

    move v4, v10

    goto :goto_1ce

    :cond_1cc
    const/16 v4, 0x8

    :goto_1ce
    invoke-virtual {v0, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton;->setVisibility(I)V

    .line 285
    iget-object v0, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->pager:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;

    new-instance v4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda51;

    invoke-direct {v4, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda51;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    invoke-virtual {v0, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->setListener(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager$Listener;)V

    .line 289
    iget-object v0, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->scroll:Landroid/widget/ScrollView;

    iget-object v4, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->sheet:Landroid/widget/LinearLayout;

    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v5, v8, v12}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v4, v5}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 291
    nop

    .line 292
    nop

    .line 293
    nop

    .line 295
    :try_start_1ea
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;

    invoke-direct {v0, v1, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;-><init>(Landroid/content/Context;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    .line 296
    invoke-virtual {v0, v3, v10, v3, v10}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->setPadding(IIII)V

    .line 297
    new-instance v4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost;

    iget-object v5, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->scroll:Landroid/widget/ScrollView;

    invoke-direct {v4, v1, v2, v0, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost;-><init>(Landroid/content/Context;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;Landroid/view/View;Landroid/view/View;)V

    .line 298
    new-instance v5, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost$Indicator;

    invoke-direct {v5, v1, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost$Indicator;-><init>(Landroid/content/Context;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    .line 299
    iput-object v4, v5, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost$Indicator;->host:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost;

    .line 300
    new-instance v6, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda52;

    invoke-direct {v6, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda52;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    iput-object v6, v4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost;->listener:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost$Listener;
    :try_end_207
    .catchall {:try_start_1ea .. :try_end_207} :catchall_208

    .line 306
    goto :goto_215

    .line 301
    :catchall_208
    move-exception v0

    .line 302
    const-string v4, "ShoalQs"

    const-string v5, "notes: page unavailable"

    invoke-static {v4, v5, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 303
    nop

    .line 304
    nop

    .line 305
    move-object v0, v9

    move-object v4, v0

    move-object v5, v4

    .line 307
    :goto_215
    iput-object v4, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->notesHost:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost;

    .line 308
    iput-object v0, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->notesPage:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;

    .line 309
    iput-object v5, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->notesIndicator:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost$Indicator;

    .line 310
    iget-object v0, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->notesHost:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost;

    const/high16 v4, 0x3f800000    # 1.0f

    if-eqz v0, :cond_238

    .line 311
    iget-object v0, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->column:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;

    iget-object v5, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->notesHost:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost;

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v6, v8, v10, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v5, v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 312
    iget-object v0, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->notesHost:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost;

    new-instance v4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda53;

    invoke-direct {v4, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda53;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    invoke-virtual {v0, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    goto :goto_244

    .line 314
    :cond_238
    iget-object v0, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->column:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;

    iget-object v5, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->scroll:Landroid/widget/ScrollView;

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v6, v8, v10, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v5, v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 317
    :goto_244
    iget-object v0, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->scroll:Landroid/widget/ScrollView;

    new-instance v4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda39;

    invoke-direct {v4, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda39;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    invoke-virtual {v0, v4}, Landroid/widget/ScrollView;->setOnScrollChangeListener(Landroid/view/View$OnScrollChangeListener;)V

    .line 320
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;

    invoke-direct {v0, v1, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;-><init>(Landroid/content/Context;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    iput-object v0, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->mediaDock:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;

    .line 321
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    .line 322
    const/high16 v4, 0x42700000    # 60.0f

    invoke-direct {v2, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->px(F)I

    move-result v4

    invoke-direct {v0, v8, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 323
    const/high16 v4, 0x41000000    # 8.0f

    invoke-direct {v2, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->px(F)I

    move-result v4

    iput v4, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 324
    iput v3, v0, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    iput v3, v0, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 325
    iget-object v4, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->column:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;

    iget-object v5, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->mediaDock:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;

    invoke-virtual {v4, v5, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 330
    iget-object v4, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->footerEdit:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton;

    iget-object v5, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->dots:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;

    iget-object v6, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->notesIndicator:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost$Indicator;

    invoke-static/range {v1 .. v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->createFooter(Landroid/content/Context;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;ILandroid/view/View;Landroid/view/View;Landroid/view/View;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;

    move-result-object v0

    iput-object v0, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->footerActions:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;

    .line 331
    iget-object v0, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->column:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;

    iget-object v1, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->footerActions:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v8, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 333
    iget-object v13, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->column:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;

    iget-object v14, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->header:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;

    iget-object v15, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->brightness:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;

    iget-object v0, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->notesHost:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost;

    if-eqz v0, :cond_298

    iget-object v0, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->notesHost:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost;

    goto :goto_29a

    :cond_298
    iget-object v0, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->scroll:Landroid/widget/ScrollView;

    :goto_29a
    move-object/from16 v16, v0

    iget-object v0, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->mediaDock:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;

    iget-object v1, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->footerActions:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;

    move-object/from16 v17, v0

    move-object/from16 v18, v1

    invoke-virtual/range {v13 .. v18}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->parts(Landroid/view/View;Landroid/view/View;Landroid/view/View;Landroid/view/View;Landroid/view/View;)V

    .line 335
    iget-object v0, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->column:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;

    new-instance v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda40;

    invoke-direct {v1, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda40;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    invoke-virtual {v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    .line 338
    new-array v0, v7, [Landroid/view/View;

    iget-object v1, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->header:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;

    aput-object v1, v0, v10

    iget-object v1, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->footerActions:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;

    aput-object v1, v0, v11

    move v1, v10

    :goto_2bc
    if-ge v1, v7, :cond_2cd

    aget-object v3, v0, v1

    .line 339
    if-eqz v3, :cond_2ca

    new-instance v4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda41;

    invoke-direct {v4, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda41;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    invoke-virtual {v3, v4}, Landroid/view/View;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    .line 338
    :cond_2ca
    add-int/lit8 v1, v1, 0x1

    goto :goto_2bc

    .line 345
    :cond_2cd
    iget-object v0, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->column:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;

    new-instance v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda42;

    invoke-direct {v1, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda42;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    invoke-virtual {v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    .line 346
    iget-object v0, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->sheet:Landroid/widget/LinearLayout;

    new-instance v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda43;

    invoke-direct {v1, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda43;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    .line 347
    iget-object v0, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->column:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;

    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v1, v8, v8}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 348
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda44;

    invoke-direct {v0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda44;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    invoke-virtual {v2, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    .line 350
    invoke-virtual {v2, v10}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->setFocusable(Z)V

    .line 351
    invoke-direct {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->loadColors()V

    .line 352
    invoke-direct {v2, v9}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->applyInsets(Landroid/view/WindowInsets;)V

    .line 353
    return-void
.end method

.method private applyEditFade()V
    .registers 5

    .line 2182
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->editT:F

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditMotion;->panelAlpha(F)F

    move-result v0

    iget v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->editT:F

    invoke-static {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditMotion;->editorAlpha(F)F

    move-result v1

    .line 2184
    iget v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->editT:F

    const/4 v3, 0x0

    cmpl-float v2, v2, v3

    if-gtz v2, :cond_17

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->editFade:Landroid/animation/ValueAnimator;

    if-eqz v2, :cond_1c

    :cond_17
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->column:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;

    invoke-virtual {v2, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->setAlpha(F)V

    .line 2185
    :cond_1c
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->editor:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    if-eqz v0, :cond_23

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->editor:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    goto :goto_25

    :cond_23
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->editFadingOut:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    .line 2186
    :goto_25
    if-eqz v0, :cond_2f

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->contentAlphaNow()F

    move-result v2

    mul-float/2addr v2, v1

    invoke-virtual {v0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->setAlpha(F)V

    .line 2187
    :cond_2f
    return-void
.end method

.method private applyExpansion(FF)V
    .registers 14

    .line 1542
    invoke-static {p1, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMotion;->contentAlpha(FF)F

    move-result v0

    .line 1543
    invoke-static {p1, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMotion;->headerAlpha(FF)F

    move-result v1

    .line 1544
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->gridTravel()F

    move-result v2

    .line 1545
    const/high16 v3, 0x42f00000    # 120.0f

    invoke-direct {p0, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->px(F)I

    move-result v3

    int-to-float v3, v3

    invoke-static {p1, p2, v2, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMotion;->contentY(FFFF)F

    move-result v3

    .line 1546
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->getAlpha()F

    move-result v4

    const/high16 v5, 0x3f800000    # 1.0f

    cmpl-float v4, v4, v5

    if-eqz v4, :cond_24

    invoke-virtual {p0, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->setAlpha(F)V

    .line 1547
    :cond_24
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->getTranslationY()F

    move-result v4

    const/4 v6, 0x0

    cmpl-float v4, v4, v6

    if-eqz v4, :cond_30

    invoke-virtual {p0, v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->setTranslationY(F)V

    .line 1549
    :cond_30
    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->sheetGround:Landroid/graphics/drawable/GradientDrawable;

    const/high16 v7, 0x437f0000    # 255.0f

    mul-float/2addr v7, v0

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v7

    invoke-virtual {v4, v7}, Landroid/graphics/drawable/GradientDrawable;->setAlpha(I)V

    .line 1550
    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->scroll:Landroid/widget/ScrollView;

    invoke-virtual {v4, v0}, Landroid/widget/ScrollView;->setAlpha(F)V

    .line 1551
    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->scroll:Landroid/widget/ScrollView;

    invoke-virtual {v4, v3}, Landroid/widget/ScrollView;->setTranslationY(F)V

    .line 1553
    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->brightness:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;

    invoke-virtual {v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->getParent()Landroid/view/ViewParent;

    move-result-object v4

    iget-object v7, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->column:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;

    const/4 v8, 0x1

    const/4 v9, 0x0

    if-ne v4, v7, :cond_54

    move v4, v8

    goto :goto_55

    :cond_54
    move v4, v9

    .line 1554
    :goto_55
    iget-object v7, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->brightness:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;

    if-eqz v4, :cond_5b

    move v10, v0

    goto :goto_5c

    :cond_5b
    move v10, v5

    :goto_5c
    invoke-virtual {v7, v10}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->setAlpha(F)V

    .line 1555
    iget-object v7, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->brightness:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;

    if-eqz v4, :cond_65

    move v4, v3

    goto :goto_66

    :cond_65
    move v4, v6

    :goto_66
    invoke-virtual {v7, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->setTranslationY(F)V

    .line 1556
    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->header:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;

    if-eqz v4, :cond_82

    .line 1557
    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->header:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;

    invoke-virtual {v4, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->setAlpha(F)V

    .line 1558
    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->header:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;

    const/high16 v7, 0x42480000    # 50.0f

    invoke-direct {p0, v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->px(F)I

    move-result v7

    int-to-float v7, v7

    invoke-static {p1, p2, v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMotion;->headerY(FFF)F

    move-result v7

    invoke-virtual {v4, v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->setTranslationY(F)V

    .line 1560
    :cond_82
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

    .line 1561
    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->mediaDock:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;

    invoke-virtual {v4, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->setAlpha(F)V

    .line 1562
    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->mediaDock:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;

    invoke-virtual {v4, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->setTranslationY(F)V

    .line 1563
    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->footerActions:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;

    invoke-virtual {v4, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->setAlpha(F)V

    .line 1564
    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->footerActions:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;

    invoke-virtual {v4, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->setTranslationY(F)V

    .line 1566
    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->editor:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    if-eqz v4, :cond_b4

    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->editor:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    invoke-virtual {v4, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->setAlpha(F)V

    .line 1568
    :cond_b4
    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->popup:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;

    if-eqz v4, :cond_bd

    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->popup:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;

    invoke-virtual {v4, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->setAlpha(F)V

    .line 1569
    :cond_bd
    invoke-static {p1, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMotion;->visible(FF)Z

    move-result v4

    .line 1570
    if-eqz v4, :cond_c5

    move v5, v9

    goto :goto_c6

    :cond_c5
    const/4 v5, 0x4

    .line 1571
    :goto_c6
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->getVisibility()I

    move-result v7

    if-eq v7, v5, :cond_cf

    invoke-virtual {p0, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->setVisibility(I)V

    .line 1572
    :cond_cf
    cmpl-float v5, p1, v6

    if-lez v5, :cond_d4

    goto :goto_d5

    :cond_d4
    move v8, v9

    .line 1573
    :goto_d5
    if-nez v8, :cond_e4

    iget-object v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->pager:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;

    invoke-virtual {v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->currentPage()I

    move-result v5

    if-eqz v5, :cond_e4

    iget-object v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->pager:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;

    invoke-virtual {v5, v9, v9}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->setPage(IZ)V

    .line 1576
    :cond_e4
    if-nez v8, :cond_e9

    invoke-static {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditor;->cancelUnlock(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    .line 1577
    :cond_e9
    if-nez v8, :cond_f9

    iget-object v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->editor:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    if-eqz v5, :cond_f9

    .line 1578
    iget-object v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->main:Landroid/os/Handler;

    new-instance v6, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda59;

    invoke-direct {v6, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda59;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    invoke-virtual {v5, v6}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1584
    :cond_f9
    if-nez v8, :cond_109

    iget-object v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->popup:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;

    if-eqz v5, :cond_109

    .line 1585
    iget-object v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->main:Landroid/os/Handler;

    new-instance v6, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda60;

    invoke-direct {v6, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda60;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    invoke-virtual {v5, v6}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1590
    :cond_109
    invoke-direct {p0, v8}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->setListening(Z)V

    .line 1591
    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsed;->setExpansion(F)V

    .line 1592
    iget-boolean v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->motionLog:Z

    if-eqz v5, :cond_167

    .line 1593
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

    .line 1596
    :cond_167
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->syncCollapsible()V

    .line 1597
    return-void
.end method

.method private applyFit(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;)V
    .registers 5

    .line 1143
    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->fit:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;

    .line 1144
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->brightness:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;

    iget v1, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;->labelGap:I

    iget v2, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;->slider:I

    invoke-virtual {v0, v1, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->setFit(II)V

    .line 1145
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->applySliderMargins()V

    .line 1146
    const/4 v0, 0x0

    :goto_f
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->pager:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;

    invoke-virtual {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_25

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->pager:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;

    invoke-virtual {v1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;

    invoke-virtual {v1, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->setFit(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_f

    .line 1147
    :cond_25
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->mediaDock:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;

    iget p1, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;->dock:I

    invoke-virtual {v0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->setFull(I)V

    .line 1148
    return-void
.end method

.method private applyInsets(Landroid/view/WindowInsets;)V
    .registers 9

    .line 507
    if-nez p1, :cond_6

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->getRootWindowInsets()Landroid/view/WindowInsets;

    move-result-object p1

    .line 508
    :cond_6
    nop

    .line 509
    const/4 v0, 0x0

    if-eqz p1, :cond_1c

    .line 510
    invoke-static {}, Landroid/view/WindowInsets$Type;->systemBars()I

    move-result v1

    invoke-static {}, Landroid/view/WindowInsets$Type;->displayCutout()I

    move-result v2

    or-int/2addr v1, v2

    invoke-virtual {p1, v1}, Landroid/view/WindowInsets;->getInsetsIgnoringVisibility(I)Landroid/graphics/Insets;

    move-result-object v1

    .line 511
    iget v2, v1, Landroid/graphics/Insets;->top:I

    .line 512
    iget v1, v1, Landroid/graphics/Insets;->bottom:I

    goto :goto_1e

    .line 509
    :cond_1c
    move v1, v0

    move v2, v1

    .line 514
    :goto_1e
    if-nez v2, :cond_38

    .line 515
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const-string v4, "dimen"

    const-string v5, "android"

    const-string v6, "status_bar_height"

    invoke-virtual {v3, v6, v4, v5}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v3

    .line 516
    if-eqz v3, :cond_38

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    .line 525
    :cond_38
    const/4 v3, 0x0

    invoke-direct {p0, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->px(F)I

    move-result v3

    .line 527
    nop

    .line 528
    if-eqz p1, :cond_56

    .line 530
    :try_start_40
    invoke-static {}, Landroid/view/WindowInsets$Type;->displayCutout()I

    move-result v4

    invoke-virtual {p1, v4}, Landroid/view/WindowInsets;->getInsetsIgnoringVisibility(I)Landroid/graphics/Insets;

    move-result-object p1

    .line 531
    iget v4, p1, Landroid/graphics/Insets;->left:I
    :try_end_4a
    .catchall {:try_start_40 .. :try_end_4a} :catchall_51

    .line 532
    :try_start_4a
    iget v0, p1, Landroid/graphics/Insets;->right:I
    :try_end_4c
    .catchall {:try_start_4a .. :try_end_4c} :catchall_4f

    .line 534
    move p1, v0

    move v0, v4

    goto :goto_57

    .line 533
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

    .line 528
    :cond_56
    move p1, v0

    .line 536
    :goto_57
    invoke-static {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->windowTop(Landroid/view/View;)I

    move-result v4

    .line 537
    invoke-static {v2, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalLayout;->insetOverlap(II)I

    move-result v2

    iget v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->topGap:I

    int-to-float v5, v5

    invoke-direct {p0, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->px(F)I

    move-result v5

    add-int/2addr v2, v5

    .line 538
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->getRootView()Landroid/view/View;

    move-result-object v5

    .line 539
    if-eqz v5, :cond_83

    if-eq v5, p0, :cond_83

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->getHeight()I

    move-result v6

    if-lez v6, :cond_83

    .line 540
    invoke-virtual {v5}, Landroid/view/View;->getHeight()I

    move-result v5

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->getHeight()I

    move-result v6

    add-int/2addr v4, v6

    sub-int/2addr v5, v4

    invoke-static {v1, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalLayout;->insetOverlap(II)I

    move-result v1

    .line 542
    :cond_83
    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->column:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;

    invoke-virtual {v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v4

    check-cast v4, Landroid/widget/FrameLayout$LayoutParams;

    .line 543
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

    .line 545
    :cond_a0
    add-int/2addr p1, v3

    invoke-virtual {v4, v0, v2, p1, v3}, Landroid/widget/FrameLayout$LayoutParams;->setMargins(IIII)V

    .line 546
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->column:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;

    invoke-virtual {p1, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 548
    :cond_a9
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->column:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;

    invoke-virtual {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->getPaddingBottom()I

    move-result p1

    if-eq p1, v1, :cond_c8

    .line 549
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->column:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->column:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->getPaddingLeft()I

    move-result v0

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->column:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;

    invoke-virtual {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->getPaddingTop()I

    move-result v2

    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->column:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;

    invoke-virtual {v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->getPaddingRight()I

    move-result v3

    invoke-virtual {p1, v0, v2, v3, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->setPadding(IIII)V

    .line 552
    :cond_c8
    return-void
.end method

.method private applyMirror()V
    .registers 5

    .line 1703
    const/high16 v0, 0x3f800000    # 1.0f

    iget v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->mirror:F

    sub-float/2addr v0, v1

    .line 1704
    const/4 v1, 0x0

    :goto_6
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->sheet:Landroid/widget/LinearLayout;

    invoke-virtual {v2}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v2

    if-ge v1, v2, :cond_1e

    .line 1705
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->sheet:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 1706
    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->brightness:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;

    if-eq v2, v3, :cond_1b

    invoke-virtual {v2, v0}, Landroid/view/View;->setAlpha(F)V

    .line 1704
    :cond_1b
    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    .line 1708
    :cond_1e
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->brightness:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;

    invoke-virtual {v1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->setRowAlpha(F)V

    .line 1709
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->contentAlphaNow()F

    move-result v1

    .line 1710
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->header:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;

    if-eqz v2, :cond_35

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->header:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->headerAlphaNow()F

    move-result v3

    mul-float/2addr v3, v0

    invoke-virtual {v2, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->setAlpha(F)V

    .line 1711
    :cond_35
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->mediaDock:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;

    mul-float/2addr v1, v0

    invoke-virtual {v2, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->setAlpha(F)V

    .line 1712
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->footerActions:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;

    invoke-virtual {v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->setAlpha(F)V

    .line 1713
    return-void
.end method

.method private applySideMargins()V
    .registers 6

    .line 1335
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->pager:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup$MarginLayoutParams;

    .line 1336
    iget v1, v0, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    const/4 v2, 0x0

    if-eqz v1, :cond_14

    .line 1337
    iput v2, v0, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    .line 1338
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->pager:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;

    invoke-virtual {v1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1340
    :cond_14
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->brightness:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout$LayoutParams;

    .line 1341
    const/high16 v1, 0x41000000    # 8.0f

    invoke-direct {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->px(F)I

    move-result v1

    iget-boolean v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->sliderAtBottom:Z

    if-eqz v3, :cond_28

    move v3, v2

    goto :goto_29

    :cond_28
    move v3, v1

    :goto_29
    iget-boolean v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->sliderAtBottom:Z

    if-eqz v4, :cond_2e

    move v2, v1

    .line 1342
    :cond_2e
    iget v1, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    if-ne v1, v3, :cond_37

    iget v1, v0, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    if-ne v1, v2, :cond_37

    return-void

    .line 1343
    :cond_37
    iput v3, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1344
    iput v2, v0, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 1345
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->brightness:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;

    invoke-virtual {v1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1346
    return-void
.end method

.method private applySliderMargins()V
    .registers 6

    .line 1168
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->column:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->side()I

    move-result v0

    if-lez v0, :cond_c

    .line 1169
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->applySideMargins()V

    .line 1170
    return-void

    .line 1172
    :cond_c
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->pager:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup$MarginLayoutParams;

    .line 1173
    iget v1, v0, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->tilesTop()I

    move-result v2

    if-eq v1, v2, :cond_27

    .line 1174
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->tilesTop()I

    move-result v1

    iput v1, v0, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    .line 1175
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->pager:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;

    invoke-virtual {v1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1177
    :cond_27
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->brightness:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    .line 1178
    instance-of v1, v0, Landroid/widget/LinearLayout$LayoutParams;

    if-nez v1, :cond_32

    return-void

    .line 1179
    :cond_32
    check-cast v0, Landroid/widget/LinearLayout$LayoutParams;

    .line 1180
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->fit:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;

    if-eqz v1, :cond_3d

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->fit:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;

    iget v1, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;->tilesGap:I

    goto :goto_43

    :cond_3d
    const/high16 v1, 0x41400000    # 12.0f

    invoke-direct {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->px(F)I

    move-result v1

    :goto_43
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->sliderEdge()I

    move-result v2

    .line 1181
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->sliderBelow()Z

    move-result v3

    if-eqz v3, :cond_4f

    move v3, v1

    goto :goto_50

    :cond_4f
    move v3, v2

    :goto_50
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->sliderBelow()Z

    move-result v4

    if-eqz v4, :cond_57

    move v1, v2

    .line 1182
    :cond_57
    iget v2, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    if-ne v2, v3, :cond_60

    iget v2, v0, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    if-ne v2, v1, :cond_60

    return-void

    .line 1183
    :cond_60
    iput v3, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1184
    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 1185
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->brightness:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;

    invoke-virtual {v1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1186
    return-void
.end method

.method private bindGrid(Landroid/content/ContentResolver;)V
    .registers 4

    .line 849
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->gridResolver:Landroid/content/ContentResolver;

    if-ne v0, p1, :cond_b

    if-eqz p1, :cond_a

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->gridKeysObserver:Landroid/database/ContentObserver;

    if-eqz v0, :cond_b

    :cond_a
    return-void

    .line 850
    :cond_b
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->gridResolver:Landroid/content/ContentResolver;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->gridKeysObserver:Landroid/database/ContentObserver;

    invoke-static {v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGridKeys;->unwatch(Landroid/content/ContentResolver;Landroid/database/ContentObserver;)V

    .line 851
    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->gridResolver:Landroid/content/ContentResolver;

    .line 852
    if-nez p1, :cond_18

    const/4 v0, 0x0

    goto :goto_21

    :cond_18
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda18;

    invoke-direct {v0, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda18;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    invoke-static {p1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGridKeys;->watch(Landroid/content/ContentResolver;Ljava/lang/Runnable;)Landroid/database/ContentObserver;

    move-result-object v0

    :goto_21
    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->gridKeysObserver:Landroid/database/ContentObserver;

    .line 853
    if-eqz p1, :cond_2c

    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->gridKeysObserver:Landroid/database/ContentObserver;

    if-nez p1, :cond_2c

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->retryTiles()V

    .line 854
    :cond_2c
    return-void
.end method

.method private bindUser()V
    .registers 2

    .line 1858
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->sliderPlaceWatch:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalUser$Watch;

    if-eqz v0, :cond_27

    .line 1859
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->sliderPlaceWatch:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalUser$Watch;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalUser$Watch;->bind()Z

    move-result v0

    if-eqz v0, :cond_1c

    .line 1860
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda11;

    invoke-direct {v0, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda11;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->guarded(Ljava/lang/Runnable;)V

    .line 1861
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda12;

    invoke-direct {v0, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda12;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->guarded(Ljava/lang/Runnable;)V

    .line 1863
    :cond_1c
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->sliderPlaceWatch:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalUser$Watch;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalUser$Watch;->bound()Z

    move-result v0

    if-nez v0, :cond_27

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->retryTiles()V

    .line 1865
    :cond_27
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->notesPrefWatch:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalUser$Watch;

    if-eqz v0, :cond_46

    .line 1866
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->notesPrefWatch:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalUser$Watch;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalUser$Watch;->bind()Z

    move-result v0

    if-eqz v0, :cond_3b

    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda13;

    invoke-direct {v0, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda13;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->guarded(Ljava/lang/Runnable;)V

    .line 1867
    :cond_3b
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->notesPrefWatch:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalUser$Watch;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalUser$Watch;->bound()Z

    move-result v0

    if-nez v0, :cond_46

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->retryTiles()V

    .line 1869
    :cond_46
    return-void
.end method

.method private static boolOf(Ljava/lang/Object;)Z
    .registers 2

    .line 820
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v0, p0}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method private static cancel(Lkotlinx/coroutines/Job;)V
    .registers 3

    .line 807
    if-nez p0, :cond_3

    return-void

    .line 809
    :cond_3
    const/4 v0, 0x0

    :try_start_4
    invoke-interface {p0, v0}, Lkotlinx/coroutines/Job;->cancel(Ljava/util/concurrent/CancellationException;)V
    :try_end_7
    .catchall {:try_start_4 .. :try_end_7} :catchall_8

    .line 812
    goto :goto_10

    .line 810
    :catchall_8
    move-exception p0

    .line 811
    const-string v0, "ShoalQs"

    const-string v1, "job cancel"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 813
    :goto_10
    return-void
.end method

.method private cancelFit()V
    .registers 3

    .line 1130
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->fitAnim:Landroid/animation/ValueAnimator;

    .line 1131
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->fitAnim:Landroid/animation/ValueAnimator;

    .line 1132
    if-eqz v0, :cond_a

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    .line 1133
    :cond_a
    return-void
.end method

.method private cancelTileRetry()V
    .registers 3

    .line 885
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->tileRetry:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$TileBoundary;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 886
    const/16 v0, 0xfa

    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->retryDelay:I

    .line 887
    return-void
.end method

.method private chooseBeside(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit$Room;I)[I
    .registers 19

    .line 1218
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget-object v2, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->column:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;

    invoke-virtual {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->getHeight()I

    move-result v2

    iget-object v3, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->column:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;

    invoke-virtual {v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->getPaddingTop()I

    move-result v3

    sub-int/2addr v2, v3

    iget-object v3, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->column:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;

    invoke-virtual {v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->getPaddingBottom()I

    move-result v3

    sub-int/2addr v2, v3

    .line 1219
    iget-object v3, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->column:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;

    invoke-virtual {v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->getWidth()I

    move-result v3

    iget-object v4, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->column:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;

    invoke-virtual {v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->getHeight()I

    move-result v4

    iget v5, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->density:F

    invoke-static {v3, v4, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;->wideEnough(IIF)Z

    move-result v3

    const/4 v4, 0x0

    if-nez v3, :cond_2e

    return-object v4

    .line 1220
    :cond_2e
    new-instance v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit$Room;

    invoke-direct {v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit$Room;-><init>()V

    .line 1221
    iput v2, v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit$Room;->height:I

    .line 1222
    iget-object v5, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->column:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;

    invoke-virtual {v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->inset()I

    move-result v5

    const/4 v6, 0x2

    mul-int/2addr v5, v6

    iput v5, v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit$Room;->tileInset:I

    .line 1223
    iget-boolean v5, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit$Room;->sliderShown:Z

    iput-boolean v5, v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit$Room;->sliderShown:Z

    .line 1224
    iget v5, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit$Room;->sliderLabel:I

    iput v5, v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit$Room;->sliderLabel:I

    .line 1225
    const/high16 v5, 0x41000000    # 8.0f

    invoke-direct {v0, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->px(F)I

    move-result v5

    iput v5, v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit$Room;->sliderEdge:I

    .line 1226
    iget-boolean v5, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit$Room;->dockShown:Z

    iput-boolean v5, v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit$Room;->dockShown:Z

    .line 1227
    iget v5, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit$Room;->dockGap:I

    iput v5, v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit$Room;->dockGap:I

    .line 1228
    iget-object v5, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->mediaDock:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;

    invoke-virtual {v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->besideHeight()I

    move-result v5

    iput v5, v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit$Room;->dockText:I

    .line 1229
    iget-boolean v1, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit$Room;->textFitsSmallTile:Z

    iput-boolean v1, v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit$Room;->textFitsSmallTile:Z

    .line 1230
    iget-object v1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->column:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;

    const/high16 v5, 0x43680000    # 232.0f

    invoke-direct {v0, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->px(F)I

    move-result v7

    invoke-virtual {v1, v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->sideFixed(I)I

    move-result v1

    iput v1, v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit$Room;->sideFixed:I

    .line 1231
    iget-object v1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->pager:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;

    invoke-virtual {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->getChildCount()I

    move-result v1

    new-array v1, v1, [[I

    iput-object v1, v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit$Room;->pages:[[I

    .line 1232
    nop

    .line 1233
    sget-object v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;->CIRCLES_BESIDE:[I

    array-length v7, v1

    const/4 v8, 0x0

    move-object v10, v4

    move v9, v8

    :goto_82
    if-ge v9, v7, :cond_eb

    aget v11, v1, v9

    .line 1234
    move v12, v8

    :goto_87
    iget-object v13, v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit$Room;->pages:[[I

    array-length v13, v13

    if-ge v12, v13, :cond_ac

    .line 1235
    iget-object v13, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->pager:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;

    invoke-virtual {v13, v12}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->getChildAt(I)Landroid/view/View;

    move-result-object v13

    check-cast v13, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;

    invoke-direct {v0, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->px(F)I

    move-result v14

    sub-int v14, p2, v14

    iget v15, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->density:F

    .line 1236
    invoke-static {v8, v15}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;->of(IF)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;

    move-result-object v15

    iget v15, v15, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;->sectionGap:I

    .line 1235
    invoke-virtual {v13, v14, v11, v15}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->namesFit(III)Z

    move-result v13

    if-nez v13, :cond_a9

    .line 1236
    return-object v10

    .line 1234
    :cond_a9
    add-int/lit8 v12, v12, 0x1

    goto :goto_87

    .line 1238
    :cond_ac
    move v10, v8

    :goto_ad
    iget-object v12, v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit$Room;->pages:[[I

    array-length v12, v12

    if-ge v10, v12, :cond_c5

    iget-object v12, v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit$Room;->pages:[[I

    iget-object v13, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->pager:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;

    invoke-virtual {v13, v10}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->getChildAt(I)Landroid/view/View;

    move-result-object v13

    check-cast v13, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;

    invoke-virtual {v13, v11}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->fitBeside(I)[I

    move-result-object v13

    aput-object v13, v12, v10

    add-int/lit8 v10, v10, 0x1

    goto :goto_ad

    .line 1239
    :cond_c5
    iget v10, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->density:F

    invoke-static {v3, v10}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;->chooseBeside(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit$Room;F)I

    move-result v10

    .line 1240
    if-gez v10, :cond_ce

    return-object v4

    .line 1241
    :cond_ce
    new-array v12, v6, [I

    aput v10, v12, v8

    const/4 v13, 0x1

    aput v11, v12, v13

    .line 1242
    iget v11, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->density:F

    invoke-static {v10, v11}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;->of(IF)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;

    move-result-object v10

    invoke-virtual {v10, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;->besideTiles(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit$Room;)I

    move-result v10

    iget v11, v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit$Room;->tileInset:I

    sub-int v11, v2, v11

    if-gt v10, v11, :cond_e7

    move-object v10, v12

    goto :goto_eb

    .line 1233
    :cond_e7
    add-int/lit8 v9, v9, 0x1

    move-object v10, v12

    goto :goto_82

    .line 1244
    :cond_eb
    :goto_eb
    return-object v10
.end method

.method private static clamp(III)I
    .registers 3

    .line 356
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

    .line 2213
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->editorAreaSet:Z

    if-nez v0, :cond_5

    return-void

    .line 2214
    :cond_5
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->adapter:Lcom/android/systemui/samsung/quicksetting/SecQSPanelComposeAdapter;

    iget-object v0, v0, Lcom/android/systemui/samsung/quicksetting/SecQSPanelComposeAdapter;->slidableAreas:Ljava/util/Map;

    const-string v1, "ShoalEditor"

    invoke-interface {v0, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2215
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->editorAreaSet:Z

    .line 2216
    return-void
.end method

.method private clearPagerAreas()V
    .registers 5

    .line 2033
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

    .line 2034
    :cond_14
    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->pagerAreaCount:I

    .line 2035
    return-void
.end method

.method private clearSliderArea()V
    .registers 3

    .line 2003
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->sliderAreaSet:Z

    if-nez v0, :cond_5

    return-void

    .line 2004
    :cond_5
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->adapter:Lcom/android/systemui/samsung/quicksetting/SecQSPanelComposeAdapter;

    iget-object v0, v0, Lcom/android/systemui/samsung/quicksetting/SecQSPanelComposeAdapter;->slidableAreas:Ljava/util/Map;

    const-string v1, "ShoalBrightness"

    invoke-interface {v0, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2005
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->sliderAreaSet:Z

    .line 2006
    return-void
.end method

.method private clearTileAreas()V
    .registers 6

    .line 2066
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

    .line 2067
    :cond_23
    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->tileAreaCount:I

    .line 2068
    return-void
.end method

.method static contentCapPx(Landroid/content/Context;)I
    .registers 3

    .line 88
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

    .line 89
    const p0, 0x7fffffff

    return p0

    .line 92
    :cond_11
    goto :goto_13

    .line 91
    :catchall_12
    move-exception v0

    .line 93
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

.method private dockInRow(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit$Room;)Z
    .registers 6

    .line 1252
    iget-boolean v0, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit$Room;->dockShown:Z

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-nez v0, :cond_18

    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->column:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;

    invoke-virtual {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->dockInRow()Z

    move-result p1

    if-eqz p1, :cond_17

    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->mediaDock:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;

    invoke-virtual {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->getVisibility()I

    move-result p1

    if-nez p1, :cond_17

    move v1, v2

    :cond_17
    return v1

    .line 1253
    :cond_18
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->density:F

    invoke-static {p1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;->firstRowStep(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit$Room;F)I

    move-result p1

    if-gez p1, :cond_46

    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->footerActions:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->column:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;

    .line 1254
    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->getWidth()I

    move-result v0

    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->column:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;

    invoke-virtual {v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->getPaddingLeft()I

    move-result v3

    sub-int/2addr v0, v3

    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->column:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;

    invoke-virtual {v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->getPaddingRight()I

    move-result v3

    sub-int/2addr v0, v3

    invoke-virtual {p1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->dockPlace(I)[I

    move-result-object p1

    aget p1, p1, v2

    .line 1255
    const/high16 v0, 0x43580000    # 216.0f

    invoke-direct {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->px(F)I

    move-result v0

    if-lt p1, v0, :cond_46

    move v1, v2

    goto :goto_47

    :cond_46
    nop

    .line 1253
    :goto_47
    return v1
.end method

.method private fadeEdit(FLjava/lang/Runnable;)V
    .registers 6

    .line 2124
    :try_start_0
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->editFade:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_9

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->editFade:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    .line 2125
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

    .line 2126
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

    .line 2127
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 2128
    new-instance v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda24;

    invoke-direct {v1, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda24;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 2132
    new-instance v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$1;

    invoke-direct {v1, p0, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$1;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;Ljava/lang/Runnable;)V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 2146
    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->editFade:Landroid/animation/ValueAnimator;

    .line 2147
    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V
    :try_end_44
    .catchall {:try_start_0 .. :try_end_44} :catchall_45

    .line 2153
    goto :goto_55

    .line 2148
    :catchall_45
    move-exception v0

    .line 2149
    const-string v1, "ShoalQs"

    const-string v2, "editor fade"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 2150
    iput p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->editT:F

    .line 2151
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->applyEditFade()V

    .line 2152
    invoke-static {p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->guarded(Ljava/lang/Runnable;)V

    .line 2154
    :goto_55
    return-void
.end method

.method private findShadeRepository()Lcom/android/systemui/shade/data/repository/ShadeRepositoryImpl;
    .registers 5

    .line 1493
    const-string v0, "ShoalQs"

    const/4 v1, 0x0

    :try_start_3
    sget-object v2, Lcom/android/systemui/Dependency;->sDependency:Lcom/android/systemui/Dependency;

    .line 1494
    if-eqz v2, :cond_e

    const-class v3, Lcom/android/systemui/shade/data/repository/ShadeRepository;

    invoke-virtual {v2, v3}, Lcom/android/systemui/Dependency;->getDependencyInner(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    goto :goto_f

    :cond_e
    move-object v2, v1

    .line 1495
    :goto_f
    instance-of v3, v2, Lcom/android/systemui/shade/data/repository/ShadeRepositoryImpl;

    if-eqz v3, :cond_16

    check-cast v2, Lcom/android/systemui/shade/data/repository/ShadeRepositoryImpl;

    return-object v2

    .line 1496
    :cond_16
    const-string v2, "motion: no ShadeRepositoryImpl, the panel follows the QS expansion only"

    invoke-static {v0, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1b
    .catchall {:try_start_3 .. :try_end_1b} :catchall_1c

    .line 1499
    goto :goto_22

    .line 1497
    :catchall_1c
    move-exception v2

    .line 1498
    const-string v3, "motion: ShadeRepository"

    invoke-static {v0, v3, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1500
    :goto_22
    return-object v1
.end method

.method private fingerUp()V
    .registers 3

    .line 1208
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->fingerDown:Z

    .line 1209
    iget-boolean v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->fitWaits:Z

    if-nez v1, :cond_8

    return-void

    .line 1210
    :cond_8
    iput-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->fitWaits:Z

    .line 1211
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda58;

    invoke-direct {v0, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda58;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    invoke-virtual {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->post(Ljava/lang/Runnable;)Z

    .line 1212
    return-void
.end method

.method private finishEditFade()V
    .registers 3

    .line 2165
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->editFade:Landroid/animation/ValueAnimator;

    const/4 v1, 0x0

    if-eqz v0, :cond_c

    .line 2166
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->editFade:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    .line 2167
    iput-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->editFade:Landroid/animation/ValueAnimator;

    .line 2169
    :cond_c
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->editFadingOut:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    if-eqz v0, :cond_17

    .line 2170
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->editFadingOut:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    invoke-virtual {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->removeView(Landroid/view/View;)V

    .line 2171
    iput-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->editFadingOut:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    .line 2173
    :cond_17
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->editor:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    if-eqz v0, :cond_1e

    const/high16 v0, 0x3f800000    # 1.0f

    goto :goto_1f

    :cond_1e
    const/4 v0, 0x0

    :goto_1f
    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->editT:F

    .line 2174
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->editor:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    if-nez v0, :cond_30

    .line 2175
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->scroll:Landroid/widget/ScrollView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->setVisibility(I)V

    .line 2176
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->column:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;

    invoke-virtual {v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->setVisibility(I)V

    .line 2178
    :cond_30
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->applyEditFade()V

    .line 2179
    return-void
.end method

.method private static floatOf(Ljava/lang/Object;)F
    .registers 2

    .line 816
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

    .line 1630
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->mirror:F

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-lez v0, :cond_a

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->applyMirror()V

    .line 1631
    :cond_a
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->contentAlphaNow()F

    move-result v0

    .line 1632
    iget v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->appliedE:F

    cmpl-float v2, v2, v1

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-lez v2, :cond_18

    move v2, v3

    goto :goto_19

    :cond_18
    move v2, v4

    .line 1635
    :goto_19
    iget-object v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->player:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;

    if-eqz v5, :cond_38

    .line 1636
    iget-object v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->player:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;

    invoke-virtual {v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->getAlpha()F

    move-result v5

    cmpl-float v5, v5, v0

    if-eqz v5, :cond_2c

    iget-object v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->player:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;

    invoke-virtual {v5, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->setAlpha(F)V

    .line 1637
    :cond_2c
    if-nez v2, :cond_38

    iget-object v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->main:Landroid/os/Handler;

    new-instance v6, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda4;

    invoke-direct {v6, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda4;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    invoke-virtual {v5, v6}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1644
    :cond_38
    iget-object v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->notesPage:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;

    if-eqz v5, :cond_60

    .line 1645
    iget-object v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->scroll:Landroid/widget/ScrollView;

    invoke-virtual {v5}, Landroid/widget/ScrollView;->getTranslationY()F

    move-result v5

    .line 1646
    iget-object v6, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->notesPage:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;

    invoke-virtual {v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->getAlpha()F

    move-result v6

    cmpl-float v6, v6, v0

    if-eqz v6, :cond_51

    iget-object v6, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->notesPage:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;

    invoke-virtual {v6, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->setAlpha(F)V

    .line 1647
    :cond_51
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->notesPage:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->getTranslationY()F

    move-result v0

    cmpl-float v0, v0, v5

    if-eqz v0, :cond_60

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->notesPage:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;

    invoke-virtual {v0, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->setTranslationY(F)V

    .line 1649
    :cond_60
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->notesHost:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost;

    if-eqz v0, :cond_91

    .line 1650
    if-nez v2, :cond_75

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->notesHost:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost;->fraction()F

    move-result v0

    cmpl-float v0, v0, v1

    if-lez v0, :cond_75

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->notesHost:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost;

    invoke-virtual {v0, v4, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost;->showNotes(ZZ)V

    .line 1651
    :cond_75
    if-eqz v2, :cond_8c

    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->appliedOpen:Z

    if-nez v0, :cond_8c

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->notesOn()Z

    move-result v0

    if-eqz v0, :cond_8c

    invoke-static {}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->consumeOpenNotes()Z

    move-result v0

    if-eqz v0, :cond_8c

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->notesHost:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost;

    invoke-virtual {v0, v3, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost;->showNotes(ZZ)V

    .line 1652
    :cond_8c
    iput-boolean v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->appliedOpen:Z

    .line 1653
    invoke-direct {p0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->notesShowing(Z)V

    .line 1659
    :cond_91
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->editor:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    if-nez v0, :cond_a3

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->editFadingOut:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    if-nez v0, :cond_a3

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->editFade:Landroid/animation/ValueAnimator;

    if-nez v0, :cond_a3

    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->editT:F

    cmpl-float v0, v0, v1

    if-lez v0, :cond_a6

    :cond_a3
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->applyEditFade()V

    .line 1660
    :cond_a6
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->editor:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    if-eqz v0, :cond_bc

    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->appliedE:F

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditor;->leavesEditing(F)Z

    move-result v0

    if-eqz v0, :cond_bc

    .line 1661
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->main:Landroid/os/Handler;

    new-instance v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda5;

    invoke-direct {v1, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda5;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1666
    :cond_bc
    return-void
.end method

.method private followExpansion()V
    .registers 3

    .line 1620
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->following:Z

    if-eqz v0, :cond_5

    return-void

    .line 1621
    :cond_5
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->following:Z

    .line 1623
    const/4 v0, 0x0

    :try_start_9
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->follow()V
    :try_end_c
    .catchall {:try_start_9 .. :try_end_c} :catchall_10

    .line 1625
    iput-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->following:Z

    .line 1626
    nop

    .line 1627
    return-void

    .line 1625
    :catchall_10
    move-exception v1

    iput-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->following:Z

    .line 1626
    throw v1
.end method

.method private static guarded(Ljava/lang/Runnable;)V
    .registers 3

    .line 377
    :try_start_0
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V
    :try_end_3
    .catchall {:try_start_0 .. :try_end_3} :catchall_4

    .line 380
    goto :goto_c

    .line 378
    :catchall_4
    move-exception p0

    .line 379
    const-string v0, "ShoalQs"

    const-string v1, "callback failed"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 381
    :goto_c
    return-void
.end method

.method private headerAlphaNow()F
    .registers 3

    .line 1722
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

    .line 878
    :try_start_0
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->host:Lcom/android/systemui/qs/QSHost;

    invoke-interface {v0}, Lcom/android/systemui/qs/QSHost;->getUserId()I

    move-result v0
    :try_end_6
    .catchall {:try_start_0 .. :try_end_6} :catchall_7

    return v0

    .line 879
    :catchall_7
    move-exception v0

    .line 880
    const/4 v0, -0x1

    return v0
.end method

.method private innerWidth()I
    .registers 3

    .line 1259
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->column:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->getWidth()I

    move-result v0

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->column:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;

    invoke-virtual {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->getPaddingLeft()I

    move-result v1

    sub-int/2addr v0, v1

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->column:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;

    invoke-virtual {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->getPaddingRight()I

    move-result v1

    sub-int/2addr v0, v1

    return v0
.end method

.method static synthetic lambda$onMain$0(Ljava/lang/Runnable;)V
    .registers 1

    .line 372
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

    .line 1356
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v0

    .line 1357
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

    .line 1358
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

    .line 1359
    :cond_32
    :goto_32
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->pager:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;

    invoke-virtual {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->getChildCount()I

    move-result v2

    if-ge v2, v0, :cond_59

    .line 1360
    new-instance v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-direct {v2, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;-><init>(Landroid/content/Context;)V

    .line 1361
    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->fit:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;

    if-eqz v4, :cond_4c

    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->fit:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;

    invoke-virtual {v2, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->setFit(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;)V

    .line 1362
    :cond_4c
    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->pager:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;

    new-instance v5, Landroid/view/ViewGroup$LayoutParams;

    const/4 v6, -0x1

    const/4 v7, -0x2

    invoke-direct {v5, v6, v7}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v2, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1364
    goto :goto_32

    .line 1365
    :cond_59
    move v2, v1

    :goto_5a
    if-ge v2, v0, :cond_b1

    .line 1366
    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->pager:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;

    invoke-virtual {v4, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;

    .line 1367
    invoke-interface {p2, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalJunctions$Page;

    .line 1368
    iget-object v6, v5, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalJunctions$Page;->wide:[I

    array-length v6, v6

    iget-object v7, v5, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalJunctions$Page;->junctionAt:[I

    invoke-virtual {v4, v6, v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->setStructure(I[I)V

    .line 1369
    iget-object v6, v5, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalJunctions$Page;->wide:[I

    array-length v7, v6

    move v8, v1

    :goto_76
    if-ge v8, v7, :cond_86

    aget v9, v6, v8

    invoke-virtual {p1, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Landroid/view/View;

    invoke-virtual {v4, v9}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->addView(Landroid/view/View;)V

    add-int/lit8 v8, v8, 0x1

    goto :goto_76

    .line 1370
    :cond_86
    iget-object v6, v5, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalJunctions$Page;->junctionTiles:[I

    array-length v7, v6

    move v8, v1

    :goto_8a
    if-ge v8, v7, :cond_9a

    aget v9, v6, v8

    invoke-virtual {p1, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Landroid/view/View;

    invoke-virtual {v4, v9}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->addView(Landroid/view/View;)V

    add-int/lit8 v8, v8, 0x1

    goto :goto_8a

    .line 1371
    :cond_9a
    iget-object v5, v5, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalJunctions$Page;->circles:[I

    array-length v6, v5

    move v7, v1

    :goto_9e
    if-ge v7, v6, :cond_ae

    aget v8, v5, v7

    invoke-virtual {p1, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroid/view/View;

    invoke-virtual {v4, v8}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->addView(Landroid/view/View;)V

    add-int/lit8 v7, v7, 0x1

    goto :goto_9e

    .line 1365
    :cond_ae
    add-int/lit8 v2, v2, 0x1

    goto :goto_5a

    .line 1374
    :cond_b1
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditor;->available(Landroid/content/Context;)Z

    move-result p1

    iput-boolean p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->editorAvailable:Z

    .line 1376
    iget-boolean p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->editorAvailable:Z

    if-eqz p1, :cond_d4

    if-ne v0, v3, :cond_cb

    invoke-interface {p2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalJunctions$Page;

    iget-object p1, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalJunctions$Page;->circles:[I

    array-length p1, p1

    goto :goto_cc

    :cond_cb
    move p1, v1

    :goto_cc
    invoke-static {v0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalLayout;->editInGrid(II)Z

    move-result p1

    if-eqz p1, :cond_d4

    move p1, v3

    goto :goto_d5

    :cond_d4
    move p1, v1

    :goto_d5
    iput-boolean p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->editInGrid:Z

    .line 1377
    iget-boolean p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->editInGrid:Z

    if-eqz p1, :cond_e8

    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->pager:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;

    invoke-virtual {p1, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;

    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->editCell:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton;

    invoke-virtual {p1, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->addView(Landroid/view/View;)V

    .line 1379
    :cond_e8
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->dots:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;

    invoke-virtual {p1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;->setCount(I)V

    .line 1380
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->syncPageControls()V

    .line 1382
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->syncNotesIndicator()V

    .line 1384
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->pager:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;

    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->pager:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;

    invoke-virtual {p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->currentPage()I

    move-result p2

    invoke-virtual {p1, p2, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->setPage(IZ)V

    .line 1385
    if-gt v0, v3, :cond_103

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->clearPagerAreas()V

    .line 1386
    :cond_103
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->syncFit()V

    .line 1387
    return v0
.end method

.method private loadColors()V
    .registers 4

    .line 391
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->theme:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->load(Landroid/content/Context;)V

    .line 392
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->theme:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;

    iget-boolean v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->night:Z

    iput-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->night:Z

    .line 393
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->theme:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;

    iget v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->tileActiveFill:I

    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->colorActive:I

    .line 394
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->theme:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;

    iget v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->tileActiveContent:I

    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->colorOnActive:I

    .line 395
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->theme:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;

    iget v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->tileInactiveFill:I

    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->colorOff:I

    .line 396
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->theme:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;

    iget v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->tileInactiveContent:I

    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->colorOnOff:I

    .line 397
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->theme:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;

    iget v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->ink:I

    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->colorInk:I

    .line 398
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->theme:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;

    iget v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->card:I

    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->colorCard:I

    .line 399
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->theme:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;

    iget v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->hairline:I

    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->colorHairline:I

    .line 400
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->theme:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;

    iget v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->outline:I

    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->colorOutline:I

    .line 401
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->theme:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;

    iget v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->muted:I

    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->colorMuted:I

    .line 402
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->theme:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;

    iget v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->accent:I

    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->colorAccent:I

    .line 403
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->theme:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;

    iget v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->accentFill:I

    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->colorAccentFill:I

    .line 404
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->theme:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;

    iget v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->accentDim:I

    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->colorAccentDim:I

    .line 405
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->theme:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;

    iget v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->brightnessAccentGraphic:I

    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->colorAccentGraphic:I

    .line 409
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->sheetGround:Landroid/graphics/drawable/GradientDrawable;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->theme:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;

    iget v1, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->ink:I

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 410
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->sheetGround:Landroid/graphics/drawable/GradientDrawable;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, v1}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 412
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->brightness:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->restyle()V

    .line 413
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->header:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;

    if-eqz v0, :cond_7a

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->header:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->restyle()V

    .line 414
    :cond_7a
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->footerActions:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->restyle()V

    .line 415
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->dots:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;

    if-eqz v0, :cond_9a

    .line 416
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->dots:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->theme:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;

    iget v1, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->dotActive:I

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->theme:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;

    iget v2, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->dotInactive:I

    invoke-virtual {v0, v1, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;->setColors(II)V

    .line 417
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->editCell:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton;->restyle()V

    .line 418
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->footerEdit:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton;->restyle()V

    .line 420
    :cond_9a
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->mediaDock:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->restyle()V

    .line 422
    invoke-static {}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsed;->restyle()V

    .line 424
    return-void
.end method

.method private notesShowing(Z)V
    .registers 3

    .line 1794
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

    .line 1795
    :cond_1c
    return-void
.end method

.method private onNotesFraction(F)V
    .registers 3

    .line 1784
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda55;

    invoke-direct {v0, p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda55;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;F)V

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->guarded(Ljava/lang/Runnable;)V

    .line 1791
    return-void
.end method

.method private static pagerAreaKey(I)Ljava/lang/String;
    .registers 3

    .line 1978
    packed-switch p0, :pswitch_data_24

    .line 1983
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

    .line 1982
    :pswitch_17
    const-string p0, "ShoalPager3"

    return-object p0

    .line 1981
    :pswitch_1a
    const-string p0, "ShoalPager2"

    return-object p0

    .line 1980
    :pswitch_1d
    const-string p0, "ShoalPager1"

    return-object p0

    .line 1979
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

.method private pillRow(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit$Room;)I
    .registers 6

    .line 1275
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->header:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return v1

    .line 1276
    :cond_6
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->innerWidth()I

    move-result v0

    .line 1277
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->header:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;

    invoke-virtual {v2, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->pillFits(I)Z

    move-result v2

    iput-boolean v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->pillFits:Z

    .line 1278
    iget-boolean v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->pillFits:Z

    if-eqz v2, :cond_3c

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->column:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;

    invoke-virtual {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->getWidth()I

    move-result v2

    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->column:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;

    invoke-virtual {v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->getHeight()I

    move-result v3

    if-le v2, v3, :cond_3c

    iget v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->density:F

    invoke-static {p1, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;->firstRowStep(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit$Room;F)I

    move-result p1

    if-ltz p1, :cond_2d

    goto :goto_3c

    .line 1279
    :cond_2d
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->header:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;

    invoke-virtual {p1, v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->heightWith(IZ)I

    move-result p1

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->header:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;

    const/4 v2, 0x1

    invoke-virtual {v1, v0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->heightWith(IZ)I

    move-result v0

    sub-int/2addr p1, v0

    return p1

    .line 1278
    :cond_3c
    :goto_3c
    return v1
.end method

.method private placeSlider()V
    .registers 7

    .line 1877
    nop

    .line 1879
    const/4 v0, 0x1

    const/4 v1, 0x0

    :try_start_3
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->getContext()Landroid/content/Context;

    move-result-object v2

    const-string v3, "qs_show_brightness_slider"

    invoke-static {v2, v3, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalUser;->secureInt(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v2
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_1a

    .line 1880
    :try_start_d
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->getContext()Landroid/content/Context;

    move-result-object v3

    const-string v4, "qs_brightness_slider_position"

    invoke-static {v3, v4, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalUser;->secureInt(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v3
    :try_end_17
    .catchall {:try_start_d .. :try_end_17} :catchall_18

    .line 1882
    goto :goto_1d

    .line 1881
    :catchall_18
    move-exception v3

    goto :goto_1c

    :catchall_1a
    move-exception v2

    move v2, v0

    :goto_1c
    move v3, v1

    .line 1883
    :goto_1d
    if-eqz v2, :cond_29

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->brightness:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;

    invoke-virtual {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->available()Z

    move-result v2

    if-eqz v2, :cond_29

    move v2, v0

    goto :goto_2a

    :cond_29
    move v2, v1

    .line 1884
    :goto_2a
    if-eqz v2, :cond_2e

    move v2, v1

    goto :goto_30

    :cond_2e
    const/16 v2, 0x8

    .line 1885
    :goto_30
    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->brightness:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;

    invoke-virtual {v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->getVisibility()I

    move-result v4

    if-eq v4, v2, :cond_3d

    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->brightness:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;

    invoke-virtual {v4, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->setVisibility(I)V

    .line 1886
    :cond_3d
    if-ne v3, v0, :cond_41

    move v2, v0

    goto :goto_42

    :cond_41
    move v2, v1

    :goto_42
    iput-boolean v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->sliderAtBottom:Z

    .line 1887
    if-ne v3, v0, :cond_4e

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->sheet:Landroid/widget/LinearLayout;

    invoke-virtual {v2}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v2

    sub-int/2addr v2, v0

    goto :goto_4f

    :cond_4e
    move v2, v1

    .line 1888
    :goto_4f
    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->sheet:Landroid/widget/LinearLayout;

    iget-object v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->brightness:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->indexOfChild(Landroid/view/View;)I

    move-result v4

    .line 1889
    if-ltz v4, :cond_77

    if-eq v4, v2, :cond_77

    .line 1890
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->brightness:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;

    invoke-virtual {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    .line 1891
    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->sheet:Landroid/widget/LinearLayout;

    iget-object v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->brightness:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->removeView(Landroid/view/View;)V

    .line 1892
    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->sheet:Landroid/widget/LinearLayout;

    iget-object v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->brightness:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;

    if-ne v3, v0, :cond_74

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->sheet:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v1

    :cond_74
    invoke-virtual {v4, v5, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 1894
    :cond_77
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->applySliderMargins()V

    .line 1895
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->syncFit()V

    .line 1896
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->syncCollapsible()V

    .line 1897
    return-void
.end method

.method private putSlidableArea(Ljava/lang/String;IIII)V
    .registers 9

    .line 1969
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->adapter:Lcom/android/systemui/samsung/quicksetting/SecQSPanelComposeAdapter;

    iget-object v0, v0, Lcom/android/systemui/samsung/quicksetting/SecQSPanelComposeAdapter;->slidableAreas:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 1970
    instance-of v1, v0, Landroidx/compose/ui/geometry/Rect;

    if-eqz v1, :cond_2b

    .line 1971
    check-cast v0, Landroidx/compose/ui/geometry/Rect;

    .line 1972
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

    .line 1974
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

    .line 1975
    return-void
.end method

.method private px(F)I
    .registers 3

    .line 364
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->density:F

    mul-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    return p1
.end method

.method private readExpansion()F
    .registers 4

    .line 1457
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->adapter:Lcom/android/systemui/samsung/quicksetting/SecQSPanelComposeAdapter;

    iget-object v0, v0, Lcom/android/systemui/samsung/quicksetting/SecQSPanelComposeAdapter;->expansionFraction:Lkotlinx/coroutines/flow/ReadonlyStateFlow;

    invoke-virtual {v0}, Lkotlinx/coroutines/flow/ReadonlyStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->floatOf(Ljava/lang/Object;)F

    move-result v0

    .line 1458
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->shadeRepo:Lcom/android/systemui/shade/data/repository/ShadeRepositoryImpl;

    .line 1459
    if-eqz v1, :cond_28

    sget-boolean v2, Lcom/android/systemui/qs/animator/QsAnimatorState;->expandedByNotiOverScroll:Z

    if-eqz v2, :cond_28

    sget-boolean v2, Lcom/android/systemui/shade/SecPanelSplitHelper;->isEnabled:Z

    if-nez v2, :cond_28

    .line 1460
    iget-object v1, v1, Lcom/android/systemui/shade/data/repository/ShadeRepositoryImpl;->qsExpansion:Lkotlinx/coroutines/flow/ReadonlyStateFlow;

    invoke-virtual {v1}, Lkotlinx/coroutines/flow/ReadonlyStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v1

    .line 1461
    instance-of v2, v1, Ljava/lang/Number;

    if-eqz v2, :cond_28

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->floatValue()F

    move-result v0

    .line 1463
    :cond_28
    return v0
.end method

.method private readNotesPref()V
    .registers 5

    .line 1746
    const/4 v0, 0x0

    const/4 v1, 0x1

    :try_start_2
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->getContext()Landroid/content/Context;

    move-result-object v2

    const-string v3, "qs_notes_page"

    invoke-static {v2, v3, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalUser;->systemInt(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v2

    if-eqz v2, :cond_10

    move v2, v1

    goto :goto_11

    :cond_10
    move v2, v0

    :goto_11
    iput-boolean v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->notesPref:Z
    :try_end_13
    .catchall {:try_start_2 .. :try_end_13} :catchall_14

    .line 1749
    goto :goto_17

    .line 1747
    :catchall_14
    move-exception v2

    .line 1748
    iput-boolean v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->notesPref:Z

    .line 1750
    :goto_17
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->notesHost:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost;

    if-nez v2, :cond_1c

    return-void

    .line 1751
    :cond_1c
    iget-boolean v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->notesPref:Z

    if-nez v2, :cond_30

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->notesHost:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost;

    invoke-virtual {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost;->fraction()F

    move-result v2

    const/4 v3, 0x0

    cmpl-float v2, v2, v3

    if-lez v2, :cond_30

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->notesHost:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost;

    invoke-virtual {v2, v0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost;->showNotes(ZZ)V

    .line 1752
    :cond_30
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->syncPageControls()V

    .line 1753
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->notesPage:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;

    if-eqz v2, :cond_45

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->notesPage:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;

    iget-boolean v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->listening:Z

    if-eqz v3, :cond_42

    iget-boolean v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->notesPref:Z

    if-eqz v3, :cond_42

    move v0, v1

    :cond_42
    invoke-virtual {v2, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->setListening(Z)V

    .line 1754
    :cond_45
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->syncNotesIndicator()V

    .line 1755
    return-void
.end method

.method private readShade(F)F
    .registers 8

    .line 1482
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->shadeRepo:Lcom/android/systemui/shade/data/repository/ShadeRepositoryImpl;

    .line 1483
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

    .line 1484
    :goto_17
    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->adapter:Lcom/android/systemui/samsung/quicksetting/SecQSPanelComposeAdapter;

    iget-object v3, v3, Lcom/android/systemui/samsung/quicksetting/SecQSPanelComposeAdapter;->qqsExpansionFraction:Lkotlinx/coroutines/flow/ReadonlyStateFlow;

    invoke-virtual {v3}, Lkotlinx/coroutines/flow/ReadonlyStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v3

    .line 1485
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

    .line 1486
    :goto_31
    if-eqz v0, :cond_3a

    cmpg-float v4, v3, v5

    if-gez v4, :cond_3a

    iput-boolean v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->shadeLatched:Z

    goto :goto_47

    .line 1487
    :cond_3a
    if-nez v0, :cond_47

    cmpl-float v1, v3, v5

    if-gez v1, :cond_45

    const/4 v1, 0x0

    cmpg-float p1, p1, v1

    if-gtz p1, :cond_47

    :cond_45
    iput-boolean v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->shadeLatched:Z

    .line 1488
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

    .line 926
    move-object/from16 v3, p0

    const-string v7, "ShoalQs"

    iget-boolean v0, v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->started:Z

    if-nez v0, :cond_9

    return-void

    .line 927
    :cond_9
    invoke-virtual {v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->tileContext()Landroid/content/Context;

    move-result-object v0

    .line 928
    if-nez v0, :cond_10

    return-void

    .line 929
    :cond_10
    invoke-static {v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->close(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    .line 930
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 932
    :try_start_18
    iget-object v2, v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->host:Lcom/android/systemui/qs/QSHost;

    invoke-interface {v2}, Lcom/android/systemui/qs/QSHost;->getTiles()Ljava/util/Collection;

    move-result-object v2

    .line 933
    if-eqz v2, :cond_38

    .line 934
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

    .line 940
    :cond_38
    nop

    .line 941
    new-instance v8, Ljava/util/IdentityHashMap;

    invoke-direct {v8}, Ljava/util/IdentityHashMap;-><init>()V

    .line 942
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

    .line 943
    :cond_5f
    new-instance v10, Ljava/util/IdentityHashMap;

    invoke-direct {v10}, Ljava/util/IdentityHashMap;-><init>()V

    .line 947
    new-instance v2, Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v4

    invoke-direct {v2, v4}, Ljava/util/ArrayList;-><init>(I)V

    .line 948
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

    .line 949
    :cond_8e
    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    invoke-direct {v3, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->bindGrid(Landroid/content/ContentResolver;)V

    .line 952
    :try_start_95
    invoke-static {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGridKeys;->specs(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    .line 953
    iget-object v1, v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->gridResolver:Landroid/content/ContentResolver;

    iget v4, v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->tileUser:I

    invoke-static {v1, v4, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileStore;->expandedSpecs(Landroid/content/ContentResolver;ILjava/util/List;)Ljava/util/List;

    move-result-object v1

    .line 954
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v4

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v5

    if-eq v4, v5, :cond_ef

    .line 955
    new-instance v4, Ljava/util/ArrayList;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v5

    invoke-direct {v4, v5}, Ljava/util/ArrayList;-><init>(I)V

    .line 956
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

    .line 957
    :cond_d1
    nop

    .line 958
    :try_start_d2
    invoke-virtual {v10}, Ljava/util/IdentityHashMap;->clear()V

    .line 959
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

    .line 961
    :catchall_ec
    move-exception v0

    move-object v2, v4

    goto :goto_f2

    .line 964
    :cond_ef
    :goto_ef
    move-object v11, v2

    goto :goto_fb

    .line 961
    :catchall_f1
    move-exception v0

    .line 962
    :goto_f2
    invoke-virtual {v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->retryTiles()V

    .line 963
    const-string v1, "collapsed-only tiles"

    invoke-static {v7, v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    move-object v11, v2

    .line 966
    :goto_fb
    invoke-static {v11}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGridKeys;->specs(Ljava/util/List;)Ljava/util/List;

    move-result-object v1

    .line 969
    const/4 v12, 0x0

    :try_start_100
    iget-object v0, v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->gridResolver:Landroid/content/ContentResolver;

    iget v2, v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->tileUser:I

    invoke-static {v0, v2, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGridKeys;->arrange(Landroid/content/ContentResolver;ILjava/util/List;)Ljava/util/List;

    move-result-object v0
    :try_end_108
    .catchall {:try_start_100 .. :try_end_108} :catchall_10a

    .line 974
    move-object v13, v0

    goto :goto_11a

    .line 970
    :catchall_10a
    move-exception v0

    .line 971
    invoke-virtual {v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->retryTiles()V

    .line 972
    const-string v2, "grid layout unavailable"

    invoke-static {v7, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 973
    iget v0, v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->tileUser:I

    invoke-static {v12, v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGridKeys;->arrange(Landroid/content/ContentResolver;ILjava/util/List;)Ljava/util/List;

    move-result-object v0

    move-object v13, v0

    .line 975
    :goto_11a
    invoke-virtual {v11}, Ljava/util/ArrayList;->size()I

    move-result v0

    new-array v14, v0, [Z

    .line 976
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

    .line 977
    :cond_13e
    new-instance v1, Ljava/util/ArrayList;

    invoke-virtual {v11}, Ljava/util/ArrayList;->size()I

    move-result v0

    invoke-direct {v1, v0}, Ljava/util/ArrayList;-><init>(I)V

    .line 978
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 979
    const/4 v4, 0x0

    :goto_14d
    invoke-virtual {v11}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge v4, v0, :cond_1fc

    .line 980
    invoke-virtual {v11, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v5, v0

    check-cast v5, Lcom/android/systemui/plugins/qs/QSTile;

    .line 981
    aget-boolean v0, v14, v4

    .line 983
    invoke-virtual {v8, v5}, Ljava/util/IdentityHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;

    .line 984
    if-eqz v6, :cond_16a

    iget-boolean v12, v6, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->released:Z

    if-eqz v12, :cond_16a

    move v12, v15

    goto :goto_16b

    :cond_16a
    const/4 v12, 0x0

    .line 985
    :goto_16b
    if-eqz v6, :cond_180

    iget-boolean v9, v6, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->released:Z

    if-eqz v9, :cond_180

    invoke-virtual {v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->canReplace()Z

    move-result v9

    if-nez v9, :cond_180

    .line 986
    invoke-virtual {v1, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 987
    move-object v9, v1

    move-object v12, v2

    move/from16 v16, v4

    goto/16 :goto_1f5

    .line 989
    :cond_180
    if-eqz v6, :cond_18e

    iget-boolean v9, v6, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->released:Z

    if-nez v9, :cond_18a

    iget-boolean v9, v6, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->wide:Z

    if-eq v9, v0, :cond_18e

    .line 990
    :cond_18a
    invoke-virtual {v2, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 991
    const/4 v6, 0x0

    .line 993
    :cond_18e
    if-nez v6, :cond_1ee

    .line 994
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

    .line 995
    invoke-virtual {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->canReplace()Z

    move-result v0

    if-nez v0, :cond_1b2

    .line 996
    invoke-virtual {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->retire()V

    .line 997
    invoke-virtual {v9, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 998
    goto :goto_1f5

    .line 1001
    :cond_1b2
    :try_start_1b2
    invoke-virtual {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->initialState()Lcom/android/systemui/plugins/qs/QSTile$State;

    move-result-object v0

    .line 1002
    if-eqz v0, :cond_1bf

    invoke-virtual {v0}, Lcom/android/systemui/plugins/qs/QSTile$State;->copy()Lcom/android/systemui/plugins/qs/QSTile$State;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->apply(Lcom/android/systemui/plugins/qs/QSTile$State;)V
    :try_end_1bf
    .catchall {:try_start_1b2 .. :try_end_1bf} :catchall_1c0

    .line 1006
    :cond_1bf
    goto :goto_1c6

    .line 1003
    :catchall_1c0
    move-exception v0

    .line 1005
    const-string v2, "initial tile state"

    invoke-static {v7, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1008
    :goto_1c6
    :try_start_1c6
    invoke-interface {v4, v1}, Lcom/android/systemui/plugins/qs/QSTile;->addCallback(Lcom/android/systemui/plugins/qs/QSTile$Callback;)V

    .line 1009
    iget-boolean v0, v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->listening:Z

    if-eqz v0, :cond_1d0

    invoke-interface {v4, v3, v15}, Lcom/android/systemui/plugins/qs/QSTile;->setListening(Ljava/lang/Object;Z)V
    :try_end_1d0
    .catchall {:try_start_1c6 .. :try_end_1d0} :catchall_1d1

    .line 1012
    :cond_1d0
    goto :goto_1ec

    .line 1010
    :catchall_1d1
    move-exception v0

    .line 1011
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

    .line 1014
    :goto_1ec
    move-object v6, v1

    goto :goto_1f2

    .line 993
    :cond_1ee
    move-object v9, v1

    move-object v12, v2

    move/from16 v16, v4

    .line 1014
    :goto_1f2
    invoke-virtual {v9, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 979
    :goto_1f5
    add-int/lit8 v4, v16, 0x1

    move-object v1, v9

    move-object v2, v12

    const/4 v12, 0x0

    goto/16 :goto_14d

    .line 1016
    :cond_1fc
    move-object v9, v1

    move-object v12, v2

    invoke-virtual {v8}, Ljava/util/IdentityHashMap;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-virtual {v12, v0}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 1017
    const/4 v1, 0x0

    :goto_206
    invoke-virtual {v12}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge v1, v0, :cond_23a

    .line 1018
    invoke-virtual {v12, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;

    .line 1019
    iput-boolean v15, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->released:Z

    .line 1021
    :try_start_214
    iget-object v2, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->tile:Lcom/android/systemui/plugins/qs/QSTile;

    invoke-interface {v2, v0}, Lcom/android/systemui/plugins/qs/QSTile;->removeCallback(Lcom/android/systemui/plugins/qs/QSTile$Callback;)V

    .line 1022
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

    .line 1023
    :catchall_22c
    move-exception v0

    goto :goto_232

    .line 1022
    :cond_22e
    const/4 v2, 0x0

    .line 1025
    :goto_22f
    goto :goto_237

    .line 1023
    :catchall_230
    move-exception v0

    const/4 v2, 0x0

    .line 1024
    :goto_232
    const-string v4, "tile drop"

    invoke-static {v7, v4, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1017
    :goto_237
    add-int/lit8 v1, v1, 0x1

    goto :goto_206

    .line 1027
    :cond_23a
    const/4 v2, 0x0

    iget-object v0, v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->tiles:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 1028
    iget-object v0, v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->tiles:Ljava/util/ArrayList;

    invoke-virtual {v0, v9}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 1030
    invoke-direct {v3, v9, v13}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->layoutPages(Ljava/util/ArrayList;Ljava/util/List;)I

    move-result v0

    .line 1031
    nop

    .line 1032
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

    .line 1033
    iget-object v6, v5, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalJunctions$Page;->wide:[I

    array-length v6, v6

    add-int/2addr v2, v6

    .line 1034
    iget-object v5, v5, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalJunctions$Page;->junctionTiles:[I

    array-length v5, v5

    add-int/2addr v4, v5

    .line 1035
    goto :goto_24f

    .line 1036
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

    .line 1039
    return-void

    .line 936
    :catchall_2a9
    move-exception v0

    .line 937
    invoke-virtual {v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->retryTiles()V

    .line 938
    const-string v1, "getTiles failed"

    invoke-static {v7, v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 939
    return-void
.end method

.method private refreshDensity()V
    .registers 2

    .line 621
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda65;

    invoke-direct {v0, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda65;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    invoke-virtual {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->onMain(Ljava/lang/Runnable;)V

    .line 651
    return-void
.end method

.method private restyleAll()V
    .registers 2

    .line 460
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->restyleStanding()V

    .line 461
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->player:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;

    if-eqz v0, :cond_a

    invoke-static {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->close(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    .line 462
    :cond_a
    return-void
.end method

.method private restyleStanding()V
    .registers 3

    .line 466
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->loadColors()V

    .line 468
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->notesPage:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;

    if-eqz v0, :cond_11

    .line 469
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->notesPage:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->restyle()V

    .line 470
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->notesIndicator:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost$Indicator;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost$Indicator;->invalidate()V

    .line 473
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

    .line 474
    :cond_28
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->editor:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    if-eqz v0, :cond_31

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->editor:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->restyle()V

    .line 475
    :cond_31
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->popup:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;

    if-eqz v0, :cond_3a

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->popup:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->restyle()V

    .line 476
    :cond_3a
    return-void
.end method

.method private retireTiles()V
    .registers 3

    .line 896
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

    .line 897
    :cond_17
    invoke-static {}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsed;->rowForMotion()Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;

    move-result-object v0

    .line 898
    if-eqz v0, :cond_24

    sget-object v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalQs;->livePanel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    if-ne v1, p0, :cond_24

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->retireTiles()V

    .line 899
    :cond_24
    return-void
.end method

.method private setListening(Z)V
    .registers 7

    .line 1391
    const-string v0, "ShoalQs"

    iget-boolean v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->listening:Z

    if-ne v1, p1, :cond_7

    return-void

    .line 1392
    :cond_7
    iput-boolean p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->listening:Z

    .line 1393
    if-nez p1, :cond_e

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->fingerUp()V

    .line 1396
    :cond_e
    const/4 v1, 0x1

    const/4 v2, 0x0

    :try_start_10
    iget-boolean v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->editorAvailable:Z

    if-eqz v3, :cond_25

    new-array v3, v1, [Landroid/view/View;

    iget-boolean v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->editInGrid:Z

    if-eqz v4, :cond_1d

    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->editCell:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton;

    goto :goto_1f

    :cond_1d
    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->footerEdit:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton;

    :goto_1f
    aput-object v4, v3, v2

    invoke-static {p0, p1, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTooltip;->panelListening(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;Z[Landroid/view/View;)V

    goto :goto_28

    .line 1397
    :cond_25
    invoke-static {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTooltip;->dismiss(Z)V
    :try_end_28
    .catchall {:try_start_10 .. :try_end_28} :catchall_29

    .line 1400
    :goto_28
    goto :goto_2f

    .line 1398
    :catchall_29
    move-exception v3

    .line 1399
    const-string v4, "edit tooltip"

    invoke-static {v0, v4, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1403
    :goto_2f
    :try_start_2f
    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->brightness:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;

    invoke-virtual {v3, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->setListening(Z)V
    :try_end_34
    .catchall {:try_start_2f .. :try_end_34} :catchall_35

    .line 1406
    goto :goto_3b

    .line 1404
    :catchall_35
    move-exception v3

    .line 1405
    const-string v4, "brightness setListening"

    invoke-static {v0, v4, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1408
    :goto_3b
    :try_start_3b
    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->mediaDock:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;

    invoke-virtual {v3, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->setListening(Z)V
    :try_end_40
    .catchall {:try_start_3b .. :try_end_40} :catchall_41

    .line 1411
    goto :goto_47

    .line 1409
    :catchall_41
    move-exception v3

    .line 1410
    const-string v4, "media dock setListening"

    invoke-static {v0, v4, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1414
    :goto_47
    :try_start_47
    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->notesPage:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;

    if-eqz v3, :cond_5f

    .line 1415
    if-eqz p1, :cond_50

    invoke-direct {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->watchNotesPref(Z)V

    .line 1416
    :cond_50
    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->notesPage:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;

    if-eqz p1, :cond_5b

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->notesOn()Z

    move-result v4

    if-eqz v4, :cond_5b

    goto :goto_5c

    :cond_5b
    move v1, v2

    :goto_5c
    invoke-virtual {v3, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->setListening(Z)V
    :try_end_5f
    .catchall {:try_start_47 .. :try_end_5f} :catchall_60

    .line 1420
    :cond_5f
    goto :goto_66

    .line 1418
    :catchall_60
    move-exception v1

    .line 1419
    const-string v3, "notes setListening"

    invoke-static {v0, v3, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1422
    :goto_66
    nop

    :goto_67
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->tiles:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v2, v1, :cond_94

    .line 1424
    if-eqz p1, :cond_7d

    :try_start_71
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->tiles:Ljava/util/ArrayList;

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;

    iget-boolean v1, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->released:Z

    if-nez v1, :cond_8a

    :cond_7d
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->tiles:Ljava/util/ArrayList;

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;

    iget-object v1, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->tile:Lcom/android/systemui/plugins/qs/QSTile;

    invoke-interface {v1, p0, p1}, Lcom/android/systemui/plugins/qs/QSTile;->setListening(Ljava/lang/Object;Z)V
    :try_end_8a
    .catchall {:try_start_71 .. :try_end_8a} :catchall_8b

    .line 1427
    :cond_8a
    goto :goto_91

    .line 1425
    :catchall_8b
    move-exception v1

    .line 1426
    const-string v3, "setListening"

    invoke-static {v0, v3, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1422
    :goto_91
    add-int/lit8 v2, v2, 0x1

    goto :goto_67

    .line 1429
    :cond_94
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

    .line 1430
    return-void
.end method

.method private settleFit()V
    .registers 3

    .line 1137
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->fitAnim:Landroid/animation/ValueAnimator;

    if-nez v0, :cond_5

    return-void

    .line 1138
    :cond_5
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->cancelFit()V

    .line 1139
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->fitStep:I

    iget v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->density:F

    invoke-static {v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;->of(IF)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;

    move-result-object v0

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->column:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;

    invoke-virtual {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->side()I

    move-result v1

    if-lez v1, :cond_21

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->fit:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;

    if-eqz v1, :cond_21

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->fit:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;

    iget v1, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;->perRow:I

    goto :goto_22

    :cond_21
    const/4 v1, 0x0

    :goto_22
    invoke-virtual {v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;->beside(I)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->applyFit(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;)V

    .line 1140
    return-void
.end method

.method private sliderBelow()Z
    .registers 4

    .line 1156
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->sheet:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->brightness:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->indexOfChild(Landroid/view/View;)I

    move-result v0

    .line 1157
    if-ltz v0, :cond_18

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->sheet:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->pager:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->indexOfChild(Landroid/view/View;)I

    move-result v1

    if-le v0, v1, :cond_16

    const/4 v0, 0x1

    goto :goto_1a

    :cond_16
    const/4 v0, 0x0

    goto :goto_1a

    :cond_18
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->sliderAtBottom:Z

    :goto_1a
    return v0
.end method

.method private sliderEdge()I
    .registers 2

    .line 1152
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->header:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;

    if-nez v0, :cond_e

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->sliderBelow()Z

    move-result v0

    if-eqz v0, :cond_b

    goto :goto_e

    :cond_b
    const/high16 v0, 0x41400000    # 12.0f

    goto :goto_10

    :cond_e
    :goto_e
    const/high16 v0, 0x41200000    # 10.0f

    :goto_10
    invoke-direct {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->px(F)I

    move-result v0

    return v0
.end method

.method private stackedHeader()I
    .registers 4

    .line 1264
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->header:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;

    const/4 v1, 0x0

    if-eqz v0, :cond_f

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->header:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->innerWidth()I

    move-result v2

    invoke-virtual {v0, v2, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->heightWith(IZ)I

    move-result v1

    :cond_f
    return v1
.end method

.method private standBeside(IZZ)V
    .registers 15

    .line 1301
    const/4 v0, 0x1

    const/4 v1, 0x0

    if-lez p1, :cond_6

    move p1, v0

    goto :goto_7

    :cond_6
    move p1, v1

    :goto_7
    iget-boolean v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->sliderAtBottom:Z

    .line 1302
    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->brightness:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;

    invoke-virtual {v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->getParent()Landroid/view/ViewParent;

    move-result-object v3

    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->column:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;

    if-ne v3, v4, :cond_15

    move v3, v0

    goto :goto_16

    :cond_15
    move v3, v1

    .line 1303
    :goto_16
    const/high16 v4, 0x41800000    # 16.0f

    if-eq p1, v3, :cond_60

    .line 1304
    iget-object v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->brightness:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;

    invoke-virtual {v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->getParent()Landroid/view/ViewParent;

    move-result-object v5

    check-cast v5, Landroid/view/ViewGroup;

    iget-object v6, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->brightness:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;

    invoke-virtual {v5, v6}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 1305
    if-eqz p1, :cond_48

    .line 1306
    iget-object v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->column:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;

    iget-object v6, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->brightness:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;

    iget-object v7, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->column:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;

    invoke-virtual {v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->sliderIndex()I

    move-result v7

    .line 1307
    invoke-direct {p0, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->px(F)I

    move-result v8

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->getLayoutDirection()I

    move-result v9

    if-ne v9, v0, :cond_3f

    move v9, v0

    goto :goto_40

    :cond_3f
    move v9, v1

    .line 1306
    :goto_40
    invoke-static {v8, v9}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->sliderParams(IZ)Landroid/view/ViewGroup$LayoutParams;

    move-result-object v8

    invoke-virtual {v5, v6, v7, v8}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    goto :goto_60

    .line 1309
    :cond_48
    iget-object v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->sheet:Landroid/widget/LinearLayout;

    iget-object v6, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->brightness:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;

    if-eqz v2, :cond_55

    iget-object v7, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->sheet:Landroid/widget/LinearLayout;

    invoke-virtual {v7}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v7

    goto :goto_56

    :cond_55
    move v7, v1

    :goto_56
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v9, -0x1

    const/4 v10, -0x2

    invoke-direct {v8, v9, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v6, v7, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 1313
    :cond_60
    :goto_60
    iget-object v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->mediaDock:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;

    invoke-virtual {v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v5

    check-cast v5, Landroid/widget/LinearLayout$LayoutParams;

    .line 1314
    invoke-direct {p0, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->px(F)I

    move-result v4

    .line 1315
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->getLayoutDirection()I

    move-result v6

    if-ne v6, v0, :cond_73

    goto :goto_74

    :cond_73
    move v0, v1

    .line 1316
    :goto_74
    if-eqz p1, :cond_7a

    if-eqz v0, :cond_7a

    move v6, v1

    goto :goto_7b

    :cond_7a
    move v6, v4

    :goto_7b
    if-eqz p1, :cond_80

    if-nez v0, :cond_80

    move v4, v1

    .line 1317
    :cond_80
    iget v0, v5, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    if-ne v0, v6, :cond_88

    iget v0, v5, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    if-eq v0, v4, :cond_91

    .line 1318
    :cond_88
    iput v6, v5, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 1319
    iput v4, v5, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 1320
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->mediaDock:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;

    invoke-virtual {v0, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1322
    :cond_91
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->header:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;

    if-eqz v0, :cond_9a

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->header:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;

    invoke-virtual {v0, p3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->setPillBeside(Z)V

    .line 1323
    :cond_9a
    iget-object p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->mediaDock:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;

    invoke-virtual {p3, p1, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->setForm(ZZ)V

    .line 1324
    iget-object p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->column:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;

    invoke-virtual {p3, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->setDockInRow(Z)V

    .line 1325
    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->column:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;

    if-eqz p1, :cond_ae

    const/high16 p3, 0x43680000    # 232.0f

    invoke-direct {p0, p3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->px(F)I

    move-result v1

    :cond_ae
    invoke-virtual {p2, v1, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->setSide(IZ)V

    .line 1326
    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->brightness:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;

    const/4 p3, 0x0

    invoke-virtual {p2, p3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->setTranslationY(F)V

    .line 1327
    if-eq p1, v3, :cond_bf

    .line 1328
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->applySliderMargins()V

    .line 1329
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->syncCollapsible()V

    .line 1331
    :cond_bf
    return-void
.end method

.method private startContainerColor()V
    .registers 5

    .line 438
    const-string v0, "ShoalQs"

    :try_start_2
    sget-object v1, Lcom/android/systemui/Dependency;->sDependency:Lcom/android/systemui/Dependency;

    .line 439
    const/4 v2, 0x0

    if-eqz v1, :cond_e

    const-class v3, Lcom/android/systemui/blur/ColoredBGHelper;

    invoke-virtual {v1, v3}, Lcom/android/systemui/Dependency;->getDependencyInner(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    goto :goto_f

    :cond_e
    move-object v1, v2

    .line 440
    :goto_f
    instance-of v3, v1, Lcom/android/systemui/blur/ColoredBGHelper;

    if-eqz v3, :cond_17

    .line 441
    check-cast v1, Lcom/android/systemui/blur/ColoredBGHelper;

    iget-object v2, v1, Lcom/android/systemui/blur/ColoredBGHelper;->coloredBackgroundInteractor:Lcom/android/systemui/blur/domain/interactor/ColoredBackgroundInteractor;

    :cond_17
    nop

    .line 442
    if-eqz v2, :cond_3f

    iget-object v1, v2, Lcom/android/systemui/blur/domain/interactor/ColoredBackgroundInteractor;->backgroundColor:Lkotlinx/coroutines/flow/ReadonlyStateFlow;

    if-nez v1, :cond_1f

    goto :goto_3f

    .line 446
    :cond_1f
    iget-object v1, v2, Lcom/android/systemui/blur/domain/interactor/ColoredBackgroundInteractor;->backgroundColor:Lkotlinx/coroutines/flow/ReadonlyStateFlow;

    invoke-virtual {v1}, Lkotlinx/coroutines/flow/ReadonlyStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v1

    .line 447
    instance-of v3, v1, Ljava/lang/Integer;

    if-eqz v3, :cond_2f

    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->theme:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;

    check-cast v1, Ljava/lang/Integer;

    iput-object v1, v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->liveContainer:Ljava/lang/Integer;

    .line 448
    :cond_2f
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->scope:Lkotlinx/coroutines/CoroutineScope;

    iget-object v2, v2, Lcom/android/systemui/blur/domain/interactor/ColoredBackgroundInteractor;->backgroundColor:Lkotlinx/coroutines/flow/ReadonlyStateFlow;

    new-instance v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda63;

    invoke-direct {v3, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda63;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    invoke-static {v1, v2, v3}, Lcom/android/systemui/util/kotlin/JavaAdapterKt;->collectFlow(Lkotlinx/coroutines/CoroutineScope;Lkotlinx/coroutines/flow/Flow;Ljava/util/function/Consumer;)Lkotlinx/coroutines/Job;

    move-result-object v1

    iput-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->containerJob:Lkotlinx/coroutines/Job;

    .line 455
    goto :goto_4b

    .line 443
    :cond_3f
    :goto_3f
    const-string v1, "colors: no ColoredBackgroundInteractor, container from the resource rule"

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_44
    .catchall {:try_start_2 .. :try_end_44} :catchall_45

    .line 444
    return-void

    .line 453
    :catchall_45
    move-exception v1

    .line 454
    const-string v2, "colors: container colour flow"

    invoke-static {v0, v2, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 456
    :goto_4b
    return-void
.end method

.method private syncCollapsible()V
    .registers 5

    .line 1910
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->started:Z

    if-nez v0, :cond_5

    return-void

    .line 1911
    :cond_5
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->followExpansion()V

    .line 1912
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->getVisibility()I

    move-result v0

    const-string v1, "ShoalPanel"

    const/4 v2, 0x0

    if-eqz v0, :cond_42

    .line 1914
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->areaSet:Z

    if-eqz v0, :cond_1e

    .line 1915
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->adapter:Lcom/android/systemui/samsung/quicksetting/SecQSPanelComposeAdapter;

    iget-object v0, v0, Lcom/android/systemui/samsung/quicksetting/SecQSPanelComposeAdapter;->collapsibleAreas:Ljava/util/Map;

    invoke-interface {v0, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1916
    iput-boolean v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->areaSet:Z

    .line 1918
    :cond_1e
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->clearTileAreas()V

    .line 1919
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->clearSliderArea()V

    .line 1920
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->clearPagerAreas()V

    .line 1922
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->clearEditorArea()V

    .line 1924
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

    .line 1925
    :cond_41
    return-void

    .line 1927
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

    .line 1928
    :goto_63
    if-eqz v0, :cond_7c

    .line 1930
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->areaSet:Z

    if-eqz v0, :cond_72

    .line 1931
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->adapter:Lcom/android/systemui/samsung/quicksetting/SecQSPanelComposeAdapter;

    iget-object v0, v0, Lcom/android/systemui/samsung/quicksetting/SecQSPanelComposeAdapter;->collapsibleAreas:Ljava/util/Map;

    invoke-interface {v0, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1932
    iput-boolean v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->areaSet:Z

    .line 1934
    :cond_72
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->clearTileAreas()V

    .line 1935
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->clearSliderArea()V

    .line 1936
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->clearPagerAreas()V

    .line 1937
    return-void

    .line 1941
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

    .line 1942
    :goto_8c
    if-eqz v0, :cond_92

    .line 1943
    invoke-direct {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->syncEditorAreas(Landroid/view/View;)V

    .line 1944
    return-void

    .line 1946
    :cond_92
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->clearEditorArea()V

    .line 1952
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->scroll:Landroid/widget/ScrollView;

    invoke-virtual {v0, v3}, Landroid/widget/ScrollView;->canScrollVertically(I)Z

    move-result v0

    .line 1953
    xor-int/2addr v0, v3

    iget-boolean v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->areaSet:Z

    if-eqz v3, :cond_a9

    .line 1954
    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->adapter:Lcom/android/systemui/samsung/quicksetting/SecQSPanelComposeAdapter;

    iget-object v3, v3, Lcom/android/systemui/samsung/quicksetting/SecQSPanelComposeAdapter;->collapsibleAreas:Ljava/util/Map;

    invoke-interface {v3, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1955
    iput-boolean v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->areaSet:Z

    .line 1957
    :cond_a9
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->adapter:Lcom/android/systemui/samsung/quicksetting/SecQSPanelComposeAdapter;

    iget-object v1, v1, Lcom/android/systemui/samsung/quicksetting/SecQSPanelComposeAdapter;->_isCollapsible:Lkotlinx/coroutines/flow/StateFlowImpl;

    invoke-virtual {v1}, Lkotlinx/coroutines/flow/StateFlowImpl;->getValue()Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->boolOf(Ljava/lang/Object;)Z

    move-result v1

    if-eq v1, v0, :cond_da

    .line 1958
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->adapter:Lcom/android/systemui/samsung/quicksetting/SecQSPanelComposeAdapter;

    iget-object v1, v1, Lcom/android/systemui/samsung/quicksetting/SecQSPanelComposeAdapter;->_isCollapsible:Lkotlinx/coroutines/flow/StateFlowImpl;

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-virtual {v1, v2}, Lkotlinx/coroutines/flow/StateFlowImpl;->setValue(Ljava/lang/Object;)V

    .line 1959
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

    .line 1961
    :cond_da
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->clearTileAreas()V

    .line 1962
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->syncSliderArea()V

    .line 1963
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->syncPagerAreas()V

    .line 1964
    return-void
.end method

.method private syncEditButton()V
    .registers 3

    .line 1853
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->editorAvailable:Z

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditor;->available(Landroid/content/Context;)Z

    move-result v1

    if-eq v0, v1, :cond_f

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->rebuildTiles()V

    .line 1854
    :cond_f
    return-void
.end method

.method private syncEditorAreas(Landroid/view/View;)V
    .registers 8

    .line 2196
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->areaSet:Z

    if-eqz v0, :cond_10

    .line 2197
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->adapter:Lcom/android/systemui/samsung/quicksetting/SecQSPanelComposeAdapter;

    iget-object v0, v0, Lcom/android/systemui/samsung/quicksetting/SecQSPanelComposeAdapter;->collapsibleAreas:Ljava/util/Map;

    const-string v1, "ShoalPanel"

    invoke-interface {v0, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2198
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->areaSet:Z

    .line 2200
    :cond_10
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->clearTileAreas()V

    .line 2201
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->clearSliderArea()V

    .line 2202
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->clearPagerAreas()V

    .line 2203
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

    .line 2204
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

    .line 2205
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

    .line 2206
    const/4 p1, 0x1

    iput-boolean p1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->editorAreaSet:Z

    goto :goto_6a

    .line 2204
    :cond_66
    move-object v0, p0

    .line 2208
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->clearEditorArea()V

    .line 2210
    :goto_6a
    return-void
.end method

.method private syncNotesIndicator()V
    .registers 5

    .line 1778
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->notesIndicator:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost$Indicator;

    if-nez v0, :cond_5

    return-void

    .line 1779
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

    .line 1780
    return-void
.end method

.method private syncPageControls()V
    .registers 8

    .line 1047
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->pager:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->getChildCount()I

    move-result v0

    .line 1048
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->notesOn()Z

    move-result v1

    .line 1049
    if-eqz v1, :cond_13

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->notesHost:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost;

    invoke-virtual {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost;->fraction()F

    move-result v2

    goto :goto_14

    :cond_13
    const/4 v2, 0x0

    .line 1050
    :goto_14
    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->dots:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;

    const/4 v4, 0x1

    const/4 v5, 0x0

    const/16 v6, 0x8

    if-le v0, v4, :cond_20

    if-nez v1, :cond_20

    move v0, v5

    goto :goto_21

    :cond_20
    move v0, v6

    :goto_21
    invoke-virtual {v3, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;->setVisibility(I)V

    .line 1051
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->notesIndicator:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost$Indicator;

    if-eqz v0, :cond_32

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->notesIndicator:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost$Indicator;

    if-eqz v1, :cond_2e

    move v1, v5

    goto :goto_2f

    :cond_2e
    move v1, v6

    :goto_2f
    invoke-virtual {v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost$Indicator;->setVisibility(I)V

    .line 1052
    :cond_32
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->footerEdit:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton;

    iget-boolean v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->editInGrid:Z

    const/high16 v3, 0x3f800000    # 1.0f

    if-nez v1, :cond_45

    iget-boolean v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->editorAvailable:Z

    if-nez v1, :cond_3f

    goto :goto_45

    :cond_3f
    cmpl-float v1, v2, v3

    if-ltz v1, :cond_46

    const/4 v5, 0x4

    goto :goto_46

    :cond_45
    :goto_45
    move v5, v6

    :cond_46
    :goto_46
    invoke-virtual {v0, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton;->setVisibility(I)V

    .line 1053
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->footerEdit:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton;

    sub-float/2addr v3, v2

    invoke-virtual {v0, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton;->setAlpha(F)V

    .line 1054
    return-void
.end method

.method private syncPagerAreas()V
    .registers 11

    .line 2015
    nop

    .line 2017
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->notesOn()Z

    move-result v0

    if-eqz v0, :cond_a

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->notesHost:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost;

    goto :goto_c

    :cond_a
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->pager:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;

    .line 2018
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

    .line 2019
    invoke-virtual {v0, v1}, Landroid/view/View;->getGlobalVisibleRect(Landroid/graphics/Rect;)Z

    move-result v0

    if-eqz v0, :cond_70

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->pagerRect:Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/graphics/Rect;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_70

    .line 2020
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->pagerRect:Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v0

    .line 2021
    sub-int/2addr v0, v2

    div-int/lit8 v0, v0, 0x2

    invoke-static {v2, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 2022
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->pagerRect:Landroid/graphics/Rect;

    iget v1, v1, Landroid/graphics/Rect;->top:I

    :goto_4a
    move v7, v1

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->pagerRect:Landroid/graphics/Rect;

    iget v1, v1, Landroid/graphics/Rect;->bottom:I

    if-ge v7, v1, :cond_6e

    .line 2023
    add-int v1, v7, v0

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->pagerRect:Landroid/graphics/Rect;

    iget v2, v2, Landroid/graphics/Rect;->bottom:I

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v9

    .line 2024
    invoke-static {v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->pagerAreaKey(I)Ljava/lang/String;

    move-result-object v5

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->pagerRect:Landroid/graphics/Rect;

    iget v6, v2, Landroid/graphics/Rect;->left:I

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->pagerRect:Landroid/graphics/Rect;

    iget v8, v2, Landroid/graphics/Rect;->right:I

    move-object v4, p0

    invoke-direct/range {v4 .. v9}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->putSlidableArea(Ljava/lang/String;IIII)V

    .line 2025
    add-int/lit8 v3, v3, 0x1

    .line 2022
    goto :goto_4a

    :cond_6e
    move-object v4, p0

    goto :goto_73

    .line 2019
    :cond_70
    move-object v4, p0

    goto :goto_73

    .line 2018
    :cond_72
    move-object v4, p0

    .line 2028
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

    .line 2029
    :cond_86
    iput v3, v4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->pagerAreaCount:I

    .line 2030
    return-void
.end method

.method private syncSharedTiles()V
    .registers 6

    .line 656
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

    .line 658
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

    .line 659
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

    .line 663
    :cond_6c
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->pager:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->pager:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;

    invoke-virtual {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->currentPage()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    .line 664
    instance-of v1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;

    if-eqz v1, :cond_94

    .line 665
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->sharedTiles:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSharedTiles;

    invoke-static {}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsed;->rowForMotion()Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;

    move-result-object v2

    check-cast v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;

    iget v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->appliedE:F

    invoke-static {v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMotion;->travel(F)F

    move-result v3

    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->scroll:Landroid/widget/ScrollView;

    .line 666
    invoke-virtual {v4}, Landroid/widget/ScrollView;->getTranslationY()F

    move-result v4

    .line 665
    invoke-virtual {v1, v2, v0, v3, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSharedTiles;->update(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;FF)V

    goto :goto_99

    .line 668
    :cond_94
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->sharedTiles:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSharedTiles;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSharedTiles;->clear()V

    .line 670
    :goto_99
    return-void

    .line 660
    :cond_9a
    :goto_9a
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->sharedTiles:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSharedTiles;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSharedTiles;->clear()V

    .line 661
    return-void
.end method

.method private syncSliderArea()V
    .registers 8

    .line 1993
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

    .line 1994
    invoke-virtual {v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->getGlobalVisibleRect(Landroid/graphics/Rect;)Z

    move-result v0

    if-eqz v0, :cond_44

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->sliderRect:Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/graphics/Rect;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_44

    .line 1995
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

    .line 1996
    const/4 v0, 0x1

    iput-boolean v0, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->sliderAreaSet:Z

    goto :goto_4a

    .line 1994
    :cond_44
    move-object v1, p0

    goto :goto_47

    .line 1993
    :cond_46
    move-object v1, p0

    .line 1998
    :goto_47
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->clearSliderArea()V

    .line 2000
    :goto_4a
    return-void
.end method

.method private syncTileAreas()V
    .registers 18

    .line 2044
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->pager:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;

    iget-object v2, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->pager:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;

    invoke-virtual {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->currentPage()I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;

    .line 2045
    const/4 v2, 0x0

    if-eqz v1, :cond_18

    invoke-virtual {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->getChildCount()I

    move-result v3

    goto :goto_19

    :cond_18
    move v3, v2

    .line 2046
    :goto_19
    iget-object v4, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->loc:[I

    invoke-virtual {v0, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->getLocationInWindow([I)V

    .line 2047
    iget-object v4, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->loc:[I

    const/4 v5, 0x1

    aget v4, v4, v5

    int-to-float v4, v4

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->getTranslationY()F

    move-result v6

    sub-float/2addr v4, v6

    .line 2048
    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->getHeight()I

    move-result v6

    int-to-float v6, v6

    add-float/2addr v6, v4

    .line 2049
    nop

    .line 2050
    move v7, v2

    move v8, v7

    :goto_32
    const-string v9, "ShoalTile"

    if-ge v7, v3, :cond_9c

    .line 2051
    invoke-virtual {v1, v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->getChildAt(I)Landroid/view/View;

    move-result-object v10

    .line 2052
    invoke-virtual {v10}, Landroid/view/View;->getWidth()I

    move-result v11

    invoke-virtual {v10}, Landroid/view/View;->getHeight()I

    move-result v12

    .line 2053
    if-lez v11, :cond_95

    if-gtz v12, :cond_49

    move/from16 v16, v2

    goto :goto_97

    .line 2054
    :cond_49
    iget-object v13, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->tileLoc:[I

    invoke-virtual {v10, v13}, Landroid/view/View;->getLocationInWindow([I)V

    .line 2055
    iget-object v10, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->tileLoc:[I

    aget v10, v10, v5

    int-to-float v10, v10

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->getTranslationY()F

    move-result v13

    sub-float/2addr v10, v13

    .line 2056
    int-to-float v12, v12

    add-float/2addr v12, v10

    .line 2057
    cmpg-float v13, v12, v4

    if-lez v13, :cond_92

    cmpl-float v13, v10, v6

    if-ltz v13, :cond_65

    move/from16 v16, v2

    goto :goto_97

    .line 2058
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

    .line 2059
    add-int/lit8 v8, v8, 0x1

    goto :goto_97

    .line 2057
    :cond_92
    move/from16 v16, v2

    goto :goto_97

    .line 2053
    :cond_95
    move/from16 v16, v2

    .line 2050
    :goto_97
    add-int/lit8 v7, v7, 0x1

    move/from16 v2, v16

    goto :goto_32

    .line 2061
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

    .line 2062
    :cond_bc
    iput v8, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->tileAreaCount:I

    .line 2063
    return-void
.end method

.method private tilesTop()I
    .registers 4

    .line 1162
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->brightness:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->getVisibility()I

    move-result v0

    const/16 v1, 0x8

    const/4 v2, 0x0

    if-eq v0, v1, :cond_13

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->sliderBelow()Z

    move-result v0

    if-nez v0, :cond_13

    const/4 v0, 0x1

    goto :goto_14

    :cond_13
    move v0, v2

    .line 1163
    :goto_14
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->header:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;

    if-eqz v1, :cond_20

    if-nez v0, :cond_20

    const/high16 v0, 0x41200000    # 10.0f

    invoke-direct {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->px(F)I

    move-result v2

    :cond_20
    return v2
.end method

.method private updateTileUser(I)V
    .registers 3

    .line 902
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->tileUser:I

    if-eq v0, p1, :cond_13

    .line 903
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->tileUser:I

    .line 904
    iput p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->tileUser:I

    .line 905
    if-ltz v0, :cond_13

    .line 906
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->cancelTileRetry()V

    .line 907
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->retryTiles()V

    .line 908
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->retireTiles()V

    .line 911
    :cond_13
    if-gez p1, :cond_18

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->retryTiles()V

    .line 912
    :cond_18
    return-void
.end method

.method private watchNotesPref(Z)V
    .registers 8

    .line 1759
    if-eqz p1, :cond_29

    .line 1760
    :try_start_2
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->notesPrefWatch:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalUser$Watch;

    if-nez p1, :cond_20

    .line 1762
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalUser$Watch;

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->getContext()Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->main:Landroid/os/Handler;

    new-instance v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda34;

    invoke-direct {v3, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda34;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    sget-object v4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalUser;->NONE:[Ljava/lang/String;

    const-string p1, "qs_notes_page"

    filled-new-array {p1}, [Ljava/lang/String;

    move-result-object v5

    invoke-direct/range {v0 .. v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalUser$Watch;-><init>(Landroid/content/Context;Landroid/os/Handler;Ljava/lang/Runnable;[Ljava/lang/String;[Ljava/lang/String;)V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->notesPrefWatch:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalUser$Watch;

    .line 1766
    :cond_20
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->notesPrefWatch:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalUser$Watch;

    invoke-virtual {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalUser$Watch;->bind()Z

    .line 1767
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->readNotesPref()V

    goto :goto_35

    .line 1768
    :cond_29
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->notesPrefWatch:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalUser$Watch;

    if-eqz p1, :cond_35

    .line 1769
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->notesPrefWatch:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalUser$Watch;

    invoke-virtual {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalUser$Watch;->close()V

    .line 1770
    const/4 p1, 0x0

    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->notesPrefWatch:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalUser$Watch;
    :try_end_35
    .catchall {:try_start_2 .. :try_end_35} :catchall_36

    .line 1774
    :cond_35
    :goto_35
    goto :goto_3f

    .line 1772
    :catchall_36
    move-exception v0

    move-object p1, v0

    .line 1773
    const-string v0, "ShoalQs"

    const-string v1, "notes: page switch"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1775
    :goto_3f
    return-void
.end method

.method private watchSliderPlace(Z)V
    .registers 9

    .line 1832
    if-eqz p1, :cond_31

    :try_start_2
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->sliderPlaceWatch:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalUser$Watch;

    if-nez v0, :cond_31

    .line 1834
    new-instance v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalUser$Watch;

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->getContext()Landroid/content/Context;

    move-result-object v2

    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->main:Landroid/os/Handler;

    new-instance v4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda32;

    invoke-direct {v4, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda32;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    const-string p1, "qs_show_brightness_slider"

    const-string v0, "qs_brightness_slider_position"

    const-string v5, "k4_shoal_accent"

    filled-new-array {p1, v0, v5}, [Ljava/lang/String;

    move-result-object v5

    const-string p1, "qs_footer_show_edit"

    filled-new-array {p1}, [Ljava/lang/String;

    move-result-object v6

    invoke-direct/range {v1 .. v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalUser$Watch;-><init>(Landroid/content/Context;Landroid/os/Handler;Ljava/lang/Runnable;[Ljava/lang/String;[Ljava/lang/String;)V

    iput-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->sliderPlaceWatch:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalUser$Watch;

    .line 1840
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->sliderPlaceWatch:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalUser$Watch;

    invoke-virtual {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalUser$Watch;->bind()Z

    .line 1841
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->placeSlider()V

    goto :goto_4a

    .line 1842
    :cond_31
    if-nez p1, :cond_4a

    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->sliderPlaceWatch:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalUser$Watch;

    if-eqz p1, :cond_4a

    .line 1843
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->sliderPlaceWatch:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalUser$Watch;

    invoke-virtual {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalUser$Watch;->close()V

    .line 1844
    const/4 p1, 0x0

    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->sliderPlaceWatch:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalUser$Watch;
    :try_end_3f
    .catchall {:try_start_2 .. :try_end_3f} :catchall_40

    goto :goto_4a

    .line 1846
    :catchall_40
    move-exception v0

    move-object p1, v0

    .line 1847
    const-string v0, "ShoalQs"

    const-string v1, "slider place observer"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_4b

    .line 1848
    :cond_4a
    :goto_4a
    nop

    .line 1849
    :goto_4b
    return-void
.end method

.method static windowTop(Landroid/view/View;)I
    .registers 3

    .line 560
    nop

    .line 561
    const/4 v0, 0x0

    .line 562
    :goto_2
    if-eqz p0, :cond_1a

    .line 563
    invoke-virtual {p0}, Landroid/view/View;->getTop()I

    move-result v1

    add-int/2addr v0, v1

    .line 564
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    .line 565
    instance-of v1, p0, Landroid/view/View;

    if-nez v1, :cond_12

    goto :goto_1a

    .line 566
    :cond_12
    check-cast p0, Landroid/view/View;

    .line 567
    invoke-virtual {p0}, Landroid/view/View;->getScrollY()I

    move-result v1

    sub-int/2addr v0, v1

    .line 568
    goto :goto_2

    .line 569
    :cond_1a
    :goto_1a
    return v0
.end method

.method static withAlpha(IF)I
    .registers 4

    .line 360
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
.method beside()Z
    .registers 2

    .line 1296
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->fit:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;

    if-eqz v0, :cond_c

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->fit:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;

    iget v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;->perRow:I

    if-lez v0, :cond_c

    const/4 v0, 0x1

    goto :goto_d

    :cond_c
    const/4 v0, 0x0

    :goto_d
    return v0
.end method

.method clearEditTransition()V
    .registers 3

    .line 2158
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->editFadingOut:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    if-nez v0, :cond_5

    return-void

    .line 2159
    :cond_5
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->finishEditFade()V

    .line 2160
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->column:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->setAlpha(F)V

    .line 2161
    return-void
.end method

.method contentAlphaNow()F
    .registers 2

    .line 1717
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->scroll:Landroid/widget/ScrollView;

    invoke-virtual {v0}, Landroid/widget/ScrollView;->getAlpha()F

    move-result v0

    return v0
.end method

.method contentWidthPx(I)I
    .registers 3

    .line 1727
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->contentCapPx(Landroid/content/Context;)I

    move-result v0

    invoke-static {p1, v0}, Ljava/lang/Math;->min(II)I

    move-result p1

    return p1
.end method

.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 5

    .line 1195
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    .line 1196
    const/4 v1, 0x1

    if-nez v0, :cond_9

    iput-boolean v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->fingerDown:Z

    .line 1197
    :cond_9
    nop

    .line 1199
    const/4 v2, 0x3

    :try_start_b
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1
    :try_end_f
    .catchall {:try_start_b .. :try_end_f} :catchall_1c

    .line 1200
    nop

    .line 1202
    if-eq v0, v1, :cond_18

    if-eq v0, v2, :cond_18

    if-nez v0, :cond_1b

    if-nez p1, :cond_1b

    .line 1203
    :cond_18
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->fingerUp()V

    .line 1200
    :cond_1b
    return p1

    .line 1202
    :catchall_1c
    move-exception p1

    if-eq v0, v1, :cond_23

    if-eq v0, v2, :cond_23

    if-nez v0, :cond_26

    .line 1203
    :cond_23
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->fingerUp()V

    .line 1204
    :cond_26
    throw p1
.end method

.method dockSidePx()I
    .registers 2

    .line 2244
    const/high16 v0, 0x41800000    # 16.0f

    invoke-direct {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->px(F)I

    move-result v0

    return v0
.end method

.method expansion()F
    .registers 3

    .line 1527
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

    .line 829
    :try_start_0
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->host:Lcom/android/systemui/qs/QSHost;

    invoke-interface {v0}, Lcom/android/systemui/qs/QSHost;->getTiles()Ljava/util/Collection;

    move-result-object v0

    .line 830
    if-eqz v0, :cond_2b

    .line 831
    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_c
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2b

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .line 832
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

    .line 833
    :cond_2a
    goto :goto_c

    .line 837
    :cond_2b
    goto :goto_45

    .line 835
    :catchall_2c
    move-exception v0

    .line 836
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

    .line 838
    :goto_45
    const/4 p1, 0x0

    return-object p1
.end method

.method gridTravel()F
    .registers 4

    .line 1606
    invoke-static {}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsed;->rowTop()F

    move-result v0

    .line 1607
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

    .line 1608
    :cond_1b
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->pager:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->loc:[I

    invoke-virtual {v1, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->getLocationOnScreen([I)V

    .line 1609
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

    .line 1610
    const/4 v2, 0x0

    sub-float/2addr v1, v0

    invoke-static {v2, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    return v0

    .line 1607
    :cond_3b
    :goto_3b
    const/high16 v0, 0x7fc00000    # Float.NaN

    return v0
.end method

.method public hasOverlappingRendering()Z
    .registers 2

    .line 596
    const/4 v0, 0x0

    return v0
.end method

.method hideEditor()V
    .registers 4

    .line 2100
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->editor:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    .line 2101
    if-nez v0, :cond_5

    return-void

    .line 2102
    :cond_5
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->editor:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    .line 2103
    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->editFadingOut:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    .line 2104
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->scroll:Landroid/widget/ScrollView;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/ScrollView;->setVisibility(I)V

    .line 2105
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->column:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;

    invoke-virtual {v1, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->setVisibility(I)V

    .line 2107
    new-instance v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda68;

    invoke-direct {v1, p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda68;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;)V

    const/4 v0, 0x0

    invoke-direct {p0, v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->fadeEdit(FLjava/lang/Runnable;)V

    .line 2112
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->clearEditorArea()V

    .line 2113
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->syncCollapsible()V

    .line 2114
    return-void
.end method

.method hidePlayer()V
    .registers 3

    .line 2234
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->player:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;

    .line 2235
    if-nez v0, :cond_5

    return-void

    .line 2236
    :cond_5
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->player:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;

    .line 2237
    invoke-virtual {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->removeView(Landroid/view/View;)V

    .line 2238
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->clearEditorArea()V

    .line 2239
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->syncCollapsible()V

    .line 2240
    return-void
.end method

.method hidePopup()V
    .registers 4

    .line 2291
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->popup:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;

    .line 2292
    if-nez v0, :cond_5

    return-void

    .line 2293
    :cond_5
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->popup:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;

    .line 2294
    invoke-virtual {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->removeView(Landroid/view/View;)V

    .line 2295
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->column:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 2296
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->column:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {v0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->setAlpha(F)V

    .line 2298
    :try_start_1b
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->column:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;

    invoke-virtual {v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->setRenderEffect(Landroid/graphics/RenderEffect;)V
    :try_end_20
    .catchall {:try_start_1b .. :try_end_20} :catchall_21

    .line 2301
    goto :goto_29

    .line 2299
    :catchall_21
    move-exception v0

    .line 2300
    const-string v1, "ShoalQs"

    const-string v2, "flashlight: blur removal"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 2302
    :goto_29
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->clearEditorArea()V

    .line 2303
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->syncCollapsible()V

    .line 2304
    return-void
.end method

.method keepsHorizontalDrags(Landroid/view/View;FF)Z
    .registers 8

    .line 1805
    const/4 v0, 0x0

    :try_start_1
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->brightness:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;

    invoke-virtual {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->getVisibility()I

    move-result v1

    if-eqz v1, :cond_a

    return v0

    .line 1806
    :cond_a
    const/4 v1, 0x2

    new-array v2, v1, [I

    new-array v1, v1, [I

    .line 1807
    invoke-virtual {p1, v2}, Landroid/view/View;->getLocationInWindow([I)V

    .line 1808
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->brightness:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;

    invoke-virtual {p1, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->getLocationInWindow([I)V

    .line 1809
    aget p1, v2, v0

    int-to-float p1, p1

    add-float/2addr p1, p2

    const/4 p2, 0x1

    aget v2, v2, p2

    int-to-float v2, v2

    add-float/2addr v2, p3

    .line 1810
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

    .line 1811
    :catchall_4c
    move-exception p1

    .line 1812
    return v0
.end method

.method synthetic lambda$applyExpansion$0$com-android-systemui-samsung-quicksetting-shoal-ShoalPanelView()V
    .registers 2

    .line 1578
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda64;

    invoke-direct {v0, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda64;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->guarded(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$applyExpansion$1$com-android-systemui-samsung-quicksetting-shoal-ShoalPanelView()V
    .registers 3

    .line 1579
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->started:Z

    if-eqz v0, :cond_12

    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->appliedE:F

    const/4 v1, 0x0

    cmpg-float v0, v0, v1

    if-gtz v0, :cond_12

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->editor:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    if-eqz v0, :cond_12

    invoke-static {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditor;->close(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    .line 1580
    :cond_12
    return-void
.end method

.method synthetic lambda$applyExpansion$2$com-android-systemui-samsung-quicksetting-shoal-ShoalPanelView()V
    .registers 2

    .line 1585
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda33;

    invoke-direct {v0, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda33;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->guarded(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$applyExpansion$3$com-android-systemui-samsung-quicksetting-shoal-ShoalPanelView()V
    .registers 3

    .line 1586
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->appliedE:F

    const/4 v1, 0x0

    cmpg-float v0, v0, v1

    if-gtz v0, :cond_a

    invoke-static {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->close(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    .line 1587
    :cond_a
    return-void
.end method

.method synthetic lambda$bindGrid$0$com-android-systemui-samsung-quicksetting-shoal-ShoalPanelView()V
    .registers 2

    .line 852
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda35;

    invoke-direct {v0, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda35;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    invoke-virtual {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->onMain(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$fadeEdit$0$com-android-systemui-samsung-quicksetting-shoal-ShoalPanelView(Landroid/animation/ValueAnimator;)V
    .registers 3

    .line 2128
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda7;

    invoke-direct {v0, p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda7;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;Landroid/animation/ValueAnimator;)V

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->guarded(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$fadeEdit$1$com-android-systemui-samsung-quicksetting-shoal-ShoalPanelView(Landroid/animation/ValueAnimator;)V
    .registers 2

    .line 2129
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    iput p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->editT:F

    .line 2130
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->applyEditFade()V

    .line 2131
    return-void
.end method

.method synthetic lambda$fingerUp$0$com-android-systemui-samsung-quicksetting-shoal-ShoalPanelView()V
    .registers 2

    .line 1211
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda0;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->guarded(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$follow$0$com-android-systemui-samsung-quicksetting-shoal-ShoalPanelView()V
    .registers 2

    .line 1637
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda26;

    invoke-direct {v0, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda26;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->guarded(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$follow$1$com-android-systemui-samsung-quicksetting-shoal-ShoalPanelView()V
    .registers 3

    .line 1638
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->appliedE:F

    const/4 v1, 0x0

    cmpg-float v0, v0, v1

    if-gtz v0, :cond_a

    invoke-static {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->close(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    .line 1639
    :cond_a
    return-void
.end method

.method synthetic lambda$follow$2$com-android-systemui-samsung-quicksetting-shoal-ShoalPanelView()V
    .registers 2

    .line 1661
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda15;

    invoke-direct {v0, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda15;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->guarded(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$follow$3$com-android-systemui-samsung-quicksetting-shoal-ShoalPanelView()V
    .registers 2

    .line 1662
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->started:Z

    if-eqz v0, :cond_13

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->editor:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    if-eqz v0, :cond_13

    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->appliedE:F

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditor;->leavesEditing(F)Z

    move-result v0

    if-eqz v0, :cond_13

    invoke-static {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditor;->close(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    .line 1663
    :cond_13
    return-void
.end method

.method synthetic lambda$hideEditor$0$com-android-systemui-samsung-quicksetting-shoal-ShoalPanelView(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;)V
    .registers 3

    .line 2108
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->editFadingOut:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    if-eq v0, p1, :cond_5

    return-void

    .line 2109
    :cond_5
    invoke-virtual {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->removeView(Landroid/view/View;)V

    .line 2110
    const/4 p1, 0x0

    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->editFadingOut:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    .line 2111
    return-void
.end method

.method synthetic lambda$nameChanged$0$com-android-systemui-samsung-quicksetting-shoal-ShoalPanelView()V
    .registers 2

    .line 1289
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->nameWaits:Z

    .line 1290
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda0;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->guarded(Ljava/lang/Runnable;)V

    .line 1291
    return-void
.end method

.method synthetic lambda$new$0$com-android-systemui-samsung-quicksetting-shoal-ShoalPanelView(Landroid/view/View;IIIIIIII)V
    .registers 10

    .line 268
    new-instance p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda6;

    invoke-direct {p1, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda6;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    invoke-virtual {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->onMain(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$new$1$com-android-systemui-samsung-quicksetting-shoal-ShoalPanelView(Landroid/view/View;IIIIIIII)V
    .registers 10

    .line 273
    new-instance p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda6;

    invoke-direct {p1, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda6;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    invoke-virtual {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->onMain(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$new$10$com-android-systemui-samsung-quicksetting-shoal-ShoalPanelView()V
    .registers 2

    .line 342
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda0;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->guarded(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$new$11$com-android-systemui-samsung-quicksetting-shoal-ShoalPanelView(Landroid/view/View;IIIIIIII)V
    .registers 10

    .line 345
    new-instance p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda6;

    invoke-direct {p1, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda6;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    invoke-virtual {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->onMain(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$new$12$com-android-systemui-samsung-quicksetting-shoal-ShoalPanelView(Landroid/view/View;IIIIIIII)V
    .registers 10

    .line 346
    new-instance p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda6;

    invoke-direct {p1, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda6;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    invoke-virtual {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->onMain(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$new$13$com-android-systemui-samsung-quicksetting-shoal-ShoalPanelView(Landroid/view/View;IIIIIIII)V
    .registers 10

    .line 348
    new-instance p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda6;

    invoke-direct {p1, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda6;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    invoke-virtual {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->onMain(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$new$14$com-android-systemui-samsung-quicksetting-shoal-ShoalPanelView()Z
    .registers 4

    .line 676
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->started:Z

    if-eqz v0, :cond_1d

    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->tileUser:I

    if-ltz v0, :cond_1d

    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->tileUser:I

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->hostUser()I

    move-result v1

    if-eq v0, v1, :cond_1d

    .line 678
    const/4 v0, -0x1

    :try_start_11
    invoke-direct {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->updateTileUser(I)V
    :try_end_14
    .catchall {:try_start_11 .. :try_end_14} :catchall_15

    .line 681
    goto :goto_1d

    .line 679
    :catchall_15
    move-exception v0

    .line 680
    const-string v1, "ShoalQs"

    const-string v2, "retire tiles"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 683
    :cond_1d
    :goto_1d
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->expansionSync:Ljava/lang/Runnable;

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->guarded(Ljava/lang/Runnable;)V

    .line 684
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->sharedTilesSync:Ljava/lang/Runnable;

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->guarded(Ljava/lang/Runnable;)V

    .line 685
    const/4 v0, 0x1

    return v0
.end method

.method synthetic lambda$new$2$com-android-systemui-samsung-quicksetting-shoal-ShoalPanelView(Landroid/view/View;)V
    .registers 5

    .line 275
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

    .line 276
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->pager:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;

    const/4 v1, 0x1

    invoke-virtual {v0, p1, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->setPage(IZ)V

    return-void
.end method

.method synthetic lambda$new$4$com-android-systemui-samsung-quicksetting-shoal-ShoalPanelView(FI)V
    .registers 3

    .line 286
    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->dots:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;

    invoke-virtual {p2, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPageDots;->setPosition(F)V

    .line 287
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->syncNotesIndicator()V

    .line 288
    return-void
.end method

.method synthetic lambda$new$5$com-android-systemui-samsung-quicksetting-shoal-ShoalPanelView(Landroid/view/View;IIIIIIII)V
    .registers 10

    .line 312
    new-instance p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda6;

    invoke-direct {p1, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda6;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    invoke-virtual {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->onMain(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$new$6$com-android-systemui-samsung-quicksetting-shoal-ShoalPanelView(Landroid/view/View;IIII)V
    .registers 6

    .line 317
    new-instance p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda6;

    invoke-direct {p1, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda6;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    invoke-virtual {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->onMain(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$new$7$com-android-systemui-samsung-quicksetting-shoal-ShoalPanelView(Landroid/view/View;IIIIIIII)V
    .registers 10

    .line 336
    sub-int/2addr p4, p2

    sub-int/2addr p8, p6

    if-ne p4, p8, :cond_8

    sub-int/2addr p5, p3

    sub-int/2addr p9, p7

    if-eq p5, p9, :cond_10

    :cond_8
    new-instance p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda56;

    invoke-direct {p1, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda56;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    invoke-virtual {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->post(Ljava/lang/Runnable;)Z

    .line 337
    :cond_10
    return-void
.end method

.method synthetic lambda$new$8$com-android-systemui-samsung-quicksetting-shoal-ShoalPanelView()V
    .registers 2

    .line 336
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda0;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->guarded(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$new$9$com-android-systemui-samsung-quicksetting-shoal-ShoalPanelView(Landroid/view/View;IIIIIIII)V
    .registers 10

    .line 341
    sub-int/2addr p5, p3

    sub-int/2addr p9, p7

    if-ne p5, p9, :cond_1e

    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->header:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;

    if-ne p1, p2, :cond_26

    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->column:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;

    invoke-virtual {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->side()I

    move-result p1

    if-gtz p1, :cond_26

    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->header:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->innerWidth()I

    move-result p2

    invoke-virtual {p1, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->pillFits(I)Z

    move-result p1

    iget-boolean p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->pillFits:Z

    if-eq p1, p2, :cond_26

    .line 342
    :cond_1e
    new-instance p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda23;

    invoke-direct {p1, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda23;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    invoke-virtual {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->post(Ljava/lang/Runnable;)Z

    .line 343
    :cond_26
    return-void
.end method

.method synthetic lambda$onApplyWindowInsets$0$com-android-systemui-samsung-quicksetting-shoal-ShoalPanelView(Landroid/view/WindowInsets;)V
    .registers 2

    .line 502
    invoke-direct {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->applyInsets(Landroid/view/WindowInsets;)V

    return-void
.end method

.method synthetic lambda$onAttachedToWindow$0$com-android-systemui-samsung-quicksetting-shoal-ShoalPanelView()V
    .registers 2

    .line 607
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->applyInsets(Landroid/view/WindowInsets;)V

    return-void
.end method

.method synthetic lambda$onConfigurationChanged$0$com-android-systemui-samsung-quicksetting-shoal-ShoalPanelView()V
    .registers 2

    .line 490
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$$ExternalSyntheticLambda0;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->guarded(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$onLayout$0$com-android-systemui-samsung-quicksetting-shoal-ShoalPanelView()V
    .registers 2

    .line 585
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda10;

    invoke-direct {v0, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda10;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->guarded(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$onLayout$1$com-android-systemui-samsung-quicksetting-shoal-ShoalPanelView()V
    .registers 2

    .line 585
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->applyInsets(Landroid/view/WindowInsets;)V

    return-void
.end method

.method synthetic lambda$onLayout$2$com-android-systemui-samsung-quicksetting-shoal-ShoalPanelView()V
    .registers 2

    .line 588
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda57;

    invoke-direct {v0, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda57;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->guarded(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$onLayout$3$com-android-systemui-samsung-quicksetting-shoal-ShoalPanelView()V
    .registers 2

    .line 589
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->player:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;

    if-eqz v0, :cond_9

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->player:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->standOnDock()V

    .line 590
    :cond_9
    return-void
.end method

.method synthetic lambda$onNotesFraction$0$com-android-systemui-samsung-quicksetting-shoal-ShoalPanelView(F)V
    .registers 3

    .line 1785
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->header:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;

    if-eqz v0, :cond_9

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->header:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;

    invoke-virtual {v0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->setNotesFraction(F)V

    .line 1786
    :cond_9
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->syncPageControls()V

    .line 1787
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->syncNotesIndicator()V

    .line 1788
    iget p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->appliedE:F

    const/4 v0, 0x0

    cmpl-float p1, p1, v0

    if-lez p1, :cond_18

    const/4 p1, 0x1

    goto :goto_19

    :cond_18
    const/4 p1, 0x0

    :goto_19
    invoke-direct {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->notesShowing(Z)V

    .line 1789
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->syncCollapsible()V

    .line 1790
    return-void
.end method

.method synthetic lambda$refreshDensity$0$com-android-systemui-samsung-quicksetting-shoal-ShoalPanelView()V
    .registers 7

    .line 622
    sget-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalQs;->livePanel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    if-ne v0, p0, :cond_8c

    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->started:Z

    if-eqz v0, :cond_8c

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_8c

    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->density:F

    .line 623
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    invoke-static {v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalLayout;->replaceTree(FF)Z

    move-result v0

    if-eqz v0, :cond_8c

    .line 624
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v0, v0, Landroid/widget/FrameLayout;

    if-nez v0, :cond_29

    goto :goto_8c

    .line 625
    :cond_29
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout;

    .line 626
    new-instance v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->getContext()Landroid/content/Context;

    move-result-object v2

    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->host:Lcom/android/systemui/qs/QSHost;

    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->adapter:Lcom/android/systemui/samsung/quicksetting/SecQSPanelComposeAdapter;

    iget-object v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->scope:Lkotlinx/coroutines/CoroutineScope;

    invoke-direct {v1, v2, v3, v4, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;-><init>(Landroid/content/Context;Lcom/android/systemui/qs/QSHost;Lcom/android/systemui/samsung/quicksetting/SecQSPanelComposeAdapter;Lkotlinx/coroutines/CoroutineScope;)V

    .line 627
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->pager:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;

    invoke-virtual {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->currentPage()I

    move-result v2

    .line 630
    :try_start_44
    invoke-virtual {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->start()V

    .line 631
    invoke-virtual {v0, p0}, Landroid/widget/FrameLayout;->indexOfChild(Landroid/view/View;)I

    move-result v3

    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v5, -0x1

    invoke-direct {v4, v5, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v3, v4}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 633
    iget-object v3, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->pager:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;

    const/4 v4, 0x0

    invoke-virtual {v3, v2, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->setPage(IZ)V
    :try_end_5a
    .catchall {:try_start_44 .. :try_end_5a} :catchall_6a

    .line 644
    nop

    .line 645
    sput-object v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalQs;->livePanel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    .line 646
    invoke-virtual {v0, p0}, Landroid/widget/FrameLayout;->removeView(Landroid/view/View;)V

    .line 647
    invoke-static {}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsed;->onPanelChanged()V

    .line 648
    invoke-direct {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->syncCollapsible()V

    .line 649
    invoke-virtual {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->requestApplyInsets()V

    .line 650
    return-void

    .line 634
    :catchall_6a
    move-exception v2

    .line 635
    const-string v3, "ShoalQs"

    const-string v4, "density change: keeping previous panel"

    invoke-static {v3, v4, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 637
    :try_start_72
    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->removeView(Landroid/view/View;)V

    .line 638
    invoke-virtual {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->release()V
    :try_end_78
    .catchall {:try_start_72 .. :try_end_78} :catchall_82

    .line 640
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->host:Lcom/android/systemui/qs/QSHost;

    invoke-static {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditor;->register(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;Lcom/android/systemui/qs/QSHost;)V

    .line 641
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->syncCollapsible()V

    .line 642
    nop

    .line 643
    return-void

    .line 640
    :catchall_82
    move-exception v0

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->host:Lcom/android/systemui/qs/QSHost;

    invoke-static {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditor;->register(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;Lcom/android/systemui/qs/QSHost;)V

    .line 641
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->syncCollapsible()V

    .line 642
    throw v0

    .line 624
    :cond_8c
    :goto_8c
    return-void
.end method

.method synthetic lambda$setBrightnessMirror$0$com-android-systemui-samsung-quicksetting-shoal-ShoalPanelView(Landroid/animation/ValueAnimator;)V
    .registers 3

    .line 1690
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda9;

    invoke-direct {v0, p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda9;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;Landroid/animation/ValueAnimator;)V

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->guarded(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$setBrightnessMirror$1$com-android-systemui-samsung-quicksetting-shoal-ShoalPanelView(Landroid/animation/ValueAnimator;)V
    .registers 2

    .line 1691
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    iput p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->mirror:F

    .line 1692
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->applyMirror()V

    .line 1693
    return-void
.end method

.method synthetic lambda$showEditor$0$com-android-systemui-samsung-quicksetting-shoal-ShoalPanelView(Landroid/view/View;IIIIIIII)V
    .registers 10

    .line 2088
    new-instance p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda6;

    invoke-direct {p1, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda6;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    invoke-virtual {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->onMain(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$showEditor$1$com-android-systemui-samsung-quicksetting-shoal-ShoalPanelView(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;)V
    .registers 3

    .line 2092
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->editor:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    if-eq v0, p1, :cond_5

    return-void

    .line 2093
    :cond_5
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->scroll:Landroid/widget/ScrollView;

    const/4 v0, 0x4

    invoke-virtual {p1, v0}, Landroid/widget/ScrollView;->setVisibility(I)V

    .line 2094
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->column:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;

    invoke-virtual {p1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->setVisibility(I)V

    .line 2095
    return-void
.end method

.method synthetic lambda$showPlayer$0$com-android-systemui-samsung-quicksetting-shoal-ShoalPanelView(Landroid/view/View;IIIIIIII)V
    .registers 10

    .line 2229
    new-instance p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda6;

    invoke-direct {p1, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda6;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    invoke-virtual {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->onMain(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$showPopup$0$com-android-systemui-samsung-quicksetting-shoal-ShoalPanelView(Landroid/view/View;IIIIIIII)V
    .registers 10

    .line 2286
    new-instance p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda6;

    invoke-direct {p1, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda6;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    invoke-virtual {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->onMain(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$start$0$com-android-systemui-samsung-quicksetting-shoal-ShoalPanelView(Ljava/lang/Object;)V
    .registers 2

    .line 715
    new-instance p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda3;

    invoke-direct {p1, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda3;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    invoke-virtual {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->onMain(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$start$1$com-android-systemui-samsung-quicksetting-shoal-ShoalPanelView(Ljava/lang/Object;)V
    .registers 2

    .line 716
    new-instance p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda3;

    invoke-direct {p1, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda3;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    invoke-virtual {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->onMain(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$start$2$com-android-systemui-samsung-quicksetting-shoal-ShoalPanelView(Ljava/lang/Object;)V
    .registers 2

    .line 718
    new-instance p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda6;

    invoke-direct {p1, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda6;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    invoke-virtual {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->onMain(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$start$3$com-android-systemui-samsung-quicksetting-shoal-ShoalPanelView(Ljava/lang/Object;)V
    .registers 2

    .line 720
    new-instance p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda6;

    invoke-direct {p1, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda6;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    invoke-virtual {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->onMain(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$startContainerColor$0$com-android-systemui-samsung-quicksetting-shoal-ShoalPanelView(Ljava/lang/Object;)V
    .registers 3

    .line 448
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda62;

    invoke-direct {v0, p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda62;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;Ljava/lang/Object;)V

    invoke-virtual {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->onMain(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$startContainerColor$1$com-android-systemui-samsung-quicksetting-shoal-ShoalPanelView(Ljava/lang/Object;)V
    .registers 3

    .line 449
    instance-of v0, p1, Ljava/lang/Integer;

    if-eqz v0, :cond_19

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->theme:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;

    iget-object v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->liveContainer:Ljava/lang/Integer;

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f

    goto :goto_19

    .line 450
    :cond_f
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->theme:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;

    check-cast p1, Ljava/lang/Integer;

    iput-object p1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->liveContainer:Ljava/lang/Integer;

    .line 451
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->restyleAll()V

    .line 452
    return-void

    .line 449
    :cond_19
    :goto_19
    return-void
.end method

.method synthetic lambda$syncFit$0$com-android-systemui-samsung-quicksetting-shoal-ShoalPanelView(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;Landroid/animation/ValueAnimator;)V
    .registers 5

    .line 1117
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, p3, p1, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda0;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;Landroid/animation/ValueAnimator;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;)V

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->guarded(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$syncFit$1$com-android-systemui-samsung-quicksetting-shoal-ShoalPanelView(Landroid/animation/ValueAnimator;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;)V
    .registers 5

    .line 1118
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->fitAnim:Landroid/animation/ValueAnimator;

    if-ne v0, p1, :cond_15

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    invoke-static {p2, p3, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;->between(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;F)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->applyFit(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;)V

    .line 1119
    :cond_15
    return-void
.end method

.method synthetic lambda$watchNotesPref$0$com-android-systemui-samsung-quicksetting-shoal-ShoalPanelView()V
    .registers 2

    .line 1762
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda25;

    invoke-direct {v0, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda25;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->guarded(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$watchNotesPref$1$com-android-systemui-samsung-quicksetting-shoal-ShoalPanelView()V
    .registers 2

    .line 1763
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->listening:Z

    if-eqz v0, :cond_7

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->readNotesPref()V

    .line 1764
    :cond_7
    return-void
.end method

.method synthetic lambda$watchSliderPlace$0$com-android-systemui-samsung-quicksetting-shoal-ShoalPanelView()V
    .registers 2

    .line 1835
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda11;

    invoke-direct {v0, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda11;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->guarded(Ljava/lang/Runnable;)V

    .line 1836
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda12;

    invoke-direct {v0, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda12;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->guarded(Ljava/lang/Runnable;)V

    .line 1837
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda54;

    invoke-direct {v0, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda54;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->guarded(Ljava/lang/Runnable;)V

    .line 1838
    return-void
.end method

.method nameChanged()V
    .registers 2

    .line 1286
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->nameWaits:Z

    if-eqz v0, :cond_5

    return-void

    .line 1287
    :cond_5
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->nameWaits:Z

    .line 1288
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda30;

    invoke-direct {v0, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda30;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    invoke-virtual {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->post(Ljava/lang/Runnable;)Z

    .line 1292
    return-void
.end method

.method notesOn()Z
    .registers 2

    .line 1741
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

    .line 502
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda31;

    invoke-direct {v0, p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda31;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;Landroid/view/WindowInsets;)V

    invoke-virtual {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->onMain(Ljava/lang/Runnable;)V

    .line 503
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->onApplyWindowInsets(Landroid/view/WindowInsets;)Landroid/view/WindowInsets;

    move-result-object p1

    return-object p1
.end method

.method protected onAttachedToWindow()V
    .registers 3

    .line 603
    invoke-super {p0}, Landroid/widget/FrameLayout;->onAttachedToWindow()V

    .line 604
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->density:F

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    invoke-static {v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalLayout;->replaceTree(FF)Z

    move-result v0

    if-eqz v0, :cond_1d

    .line 605
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda27;

    invoke-direct {v0, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda27;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    invoke-virtual {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->post(Ljava/lang/Runnable;)Z

    .line 606
    :cond_1d
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda28;

    invoke-direct {v0, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda28;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    invoke-virtual {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->onMain(Ljava/lang/Runnable;)V

    .line 607
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda29;

    invoke-direct {v0, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda29;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    invoke-virtual {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->onMain(Ljava/lang/Runnable;)V

    .line 608
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->preDraw:Landroid/view/ViewTreeObserver$OnPreDrawListener;

    invoke-virtual {v0, v1}, Landroid/view/ViewTreeObserver;->addOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V

    .line 609
    return-void
.end method

.method protected onConfigurationChanged(Landroid/content/res/Configuration;)V
    .registers 3

    .line 487
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 489
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda27;

    invoke-direct {v0, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda27;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    invoke-virtual {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->post(Ljava/lang/Runnable;)Z

    .line 490
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda36;

    invoke-direct {v0, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda36;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    invoke-virtual {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->post(Ljava/lang/Runnable;)Z

    .line 496
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->builtFor:Landroid/content/res/Configuration;

    invoke-virtual {v0, p1}, Landroid/content/res/Configuration;->updateFrom(Landroid/content/res/Configuration;)I

    move-result p1

    const v0, -0x20000d81

    and-int/2addr p1, v0

    if-eqz p1, :cond_25

    new-instance p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda12;

    invoke-direct {p1, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda12;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    goto :goto_2a

    :cond_25
    new-instance p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda37;

    invoke-direct {p1, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda37;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    :goto_2a
    invoke-virtual {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->onMain(Ljava/lang/Runnable;)V

    .line 498
    return-void
.end method

.method protected onDetachedFromWindow()V
    .registers 3

    .line 613
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->preDraw:Landroid/view/ViewTreeObserver$OnPreDrawListener;

    invoke-virtual {v0, v1}, Landroid/view/ViewTreeObserver;->removeOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V

    .line 614
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda16;

    invoke-direct {v0, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda16;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    invoke-virtual {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->onMain(Ljava/lang/Runnable;)V

    .line 615
    invoke-super {p0}, Landroid/widget/FrameLayout;->onDetachedFromWindow()V

    .line 616
    return-void
.end method

.method protected onLayout(ZIIII)V
    .registers 6

    .line 580
    invoke-super/range {p0 .. p5}, Landroid/widget/FrameLayout;->onLayout(ZIIII)V

    .line 581
    move-object p1, p0

    invoke-static {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->windowTop(Landroid/view/View;)I

    move-result p2

    sub-int/2addr p5, p3

    .line 582
    iget p3, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->lastWindowTop:I

    if-ne p2, p3, :cond_11

    iget p3, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->lastHeight:I

    if-eq p5, p3, :cond_1d

    .line 583
    :cond_11
    iput p2, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->lastWindowTop:I

    .line 584
    iput p5, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->lastHeight:I

    .line 585
    new-instance p2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda1;

    invoke-direct {p2, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda1;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    invoke-virtual {p0, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->post(Ljava/lang/Runnable;)Z

    .line 588
    :cond_1d
    iget-object p2, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->player:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;

    if-eqz p2, :cond_29

    new-instance p2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda2;

    invoke-direct {p2, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda2;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    invoke-virtual {p0, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->post(Ljava/lang/Runnable;)Z

    .line 591
    :cond_29
    return-void
.end method

.method onMain(Ljava/lang/Runnable;)V
    .registers 4

    .line 372
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    if-ne v0, v1, :cond_e

    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->guarded(Ljava/lang/Runnable;)V

    goto :goto_18

    :cond_e
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->main:Landroid/os/Handler;

    new-instance v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda61;

    invoke-direct {v1, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda61;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 373
    :goto_18
    return-void
.end method

.method onScreen()Z
    .registers 3

    .line 1126
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->listening:Z

    if-eqz v0, :cond_15

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->isShown()Z

    move-result v0

    if-eqz v0, :cond_15

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->contentAlphaNow()F

    move-result v0

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-lez v0, :cond_15

    const/4 v0, 0x1

    goto :goto_16

    :cond_15
    const/4 v0, 0x0

    :goto_16
    return v0
.end method

.method public onTilesChanged()V
    .registers 2

    .line 845
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda35;

    invoke-direct {v0, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda35;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    invoke-virtual {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->onMain(Ljava/lang/Runnable;)V

    .line 846
    return-void
.end method

.method overlayBottom()I
    .registers 3

    .line 2312
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->column:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->getBottom()I

    move-result v0

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->column:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;

    invoke-virtual {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->getPaddingBottom()I

    move-result v1

    sub-int/2addr v0, v1

    return v0
.end method

.method overlayTop()I
    .registers 2

    .line 2308
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->column:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->getTop()I

    move-result v0

    return v0
.end method

.method playerBottomPx()I
    .registers 5

    .line 2250
    :try_start_0
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->mediaDock:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->getVisibility()I

    move-result v0

    if-nez v0, :cond_35

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->mediaDock:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->getHeight()I

    move-result v0

    if-lez v0, :cond_35

    .line 2251
    const/4 v0, 0x2

    new-array v1, v0, [I

    new-array v0, v0, [I

    .line 2252
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->mediaDock:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;

    invoke-virtual {v2, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->getLocationInWindow([I)V

    .line 2253
    invoke-virtual {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->getLocationInWindow([I)V

    .line 2254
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

    .line 2257
    :cond_35
    goto :goto_37

    .line 2256
    :catchall_36
    move-exception v0

    .line 2258
    :goto_37
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->footerActions:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->getHeight()I

    move-result v0

    return v0
.end method

.method release()V
    .registers 6

    .line 725
    const-string v0, "ShoalQs"

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->sharedTiles:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSharedTiles;

    invoke-virtual {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSharedTiles;->clear()V

    .line 726
    iget-boolean v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->started:Z

    if-nez v1, :cond_c

    return-void

    .line 727
    :cond_c
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->started:Z

    .line 729
    :try_start_f
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->mediaDock:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;

    invoke-virtual {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->release()V
    :try_end_14
    .catchall {:try_start_f .. :try_end_14} :catchall_15

    .line 732
    goto :goto_1b

    .line 730
    :catchall_15
    move-exception v2

    .line 731
    const-string v3, "media dock release"

    invoke-static {v0, v3, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 733
    :goto_1b
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->cancelTileRetry()V

    .line 734
    iget-boolean v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->watchingTileUser:Z

    if-eqz v2, :cond_34

    .line 735
    iput-boolean v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->watchingTileUser:Z

    .line 737
    :try_start_24
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->getContext()Landroid/content/Context;

    move-result-object v2

    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->tileRetry:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$TileBoundary;

    invoke-virtual {v2, v3}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_end_2d
    .catchall {:try_start_24 .. :try_end_2d} :catchall_2e

    .line 740
    goto :goto_34

    .line 738
    :catchall_2e
    move-exception v2

    .line 739
    const-string v3, "tile user unregister"

    invoke-static {v0, v3, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 742
    :cond_34
    :goto_34
    invoke-static {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->close(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    .line 744
    invoke-static {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditor;->close(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    .line 745
    invoke-static {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditor;->unregister(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    .line 746
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->finishEditFade()V

    .line 748
    invoke-static {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->close(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    .line 750
    :try_start_43
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->host:Lcom/android/systemui/qs/QSHost;

    invoke-interface {v2, p0}, Lcom/android/systemui/qs/QSHost;->removeCallback(Lcom/android/systemui/qs/QSHost$Callback;)V
    :try_end_48
    .catchall {:try_start_43 .. :try_end_48} :catchall_49

    .line 753
    goto :goto_4f

    .line 751
    :catchall_49
    move-exception v2

    .line 752
    const-string v3, "removeCallback"

    invoke-static {v0, v3, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 755
    :goto_4f
    const/4 v2, 0x0

    invoke-direct {p0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->bindGrid(Landroid/content/ContentResolver;)V

    .line 757
    invoke-direct {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->watchSliderPlace(Z)V

    .line 758
    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->expansionJob:Lkotlinx/coroutines/Job;

    invoke-static {v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->cancel(Lkotlinx/coroutines/Job;)V

    .line 759
    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->shadeJob:Lkotlinx/coroutines/Job;

    invoke-static {v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->cancel(Lkotlinx/coroutines/Job;)V

    .line 760
    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->detailJob:Lkotlinx/coroutines/Job;

    invoke-static {v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->cancel(Lkotlinx/coroutines/Job;)V

    .line 761
    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->legacyDetailJob:Lkotlinx/coroutines/Job;

    invoke-static {v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->cancel(Lkotlinx/coroutines/Job;)V

    .line 762
    iput-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->legacyDetailJob:Lkotlinx/coroutines/Job;

    iput-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->detailJob:Lkotlinx/coroutines/Job;

    iput-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->shadeJob:Lkotlinx/coroutines/Job;

    iput-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->expansionJob:Lkotlinx/coroutines/Job;

    .line 763
    iput-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->shadeRepo:Lcom/android/systemui/shade/data/repository/ShadeRepositoryImpl;

    .line 765
    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->containerJob:Lkotlinx/coroutines/Job;

    invoke-static {v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->cancel(Lkotlinx/coroutines/Job;)V

    .line 766
    iput-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->containerJob:Lkotlinx/coroutines/Job;

    .line 768
    move v2, v1

    :goto_7c
    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->tiles:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v2, v3, :cond_a7

    .line 769
    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->tiles:Ljava/util/ArrayList;

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;

    .line 770
    const/4 v4, 0x1

    iput-boolean v4, v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->released:Z

    .line 772
    :try_start_8f
    iget-object v4, v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->tile:Lcom/android/systemui/plugins/qs/QSTile;

    invoke-interface {v4, v3}, Lcom/android/systemui/plugins/qs/QSTile;->removeCallback(Lcom/android/systemui/plugins/qs/QSTile$Callback;)V

    .line 773
    iget-boolean v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->listening:Z

    if-eqz v4, :cond_9d

    iget-object v3, v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->tile:Lcom/android/systemui/plugins/qs/QSTile;

    invoke-interface {v3, p0, v1}, Lcom/android/systemui/plugins/qs/QSTile;->setListening(Ljava/lang/Object;Z)V
    :try_end_9d
    .catchall {:try_start_8f .. :try_end_9d} :catchall_9e

    .line 776
    :cond_9d
    goto :goto_a4

    .line 774
    :catchall_9e
    move-exception v3

    .line 775
    const-string v4, "tile release"

    invoke-static {v0, v4, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 768
    :goto_a4
    add-int/lit8 v2, v2, 0x1

    goto :goto_7c

    .line 778
    :cond_a7
    iput-boolean v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->listening:Z

    .line 780
    :try_start_a9
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->brightness:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;

    invoke-virtual {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->release()V
    :try_end_ae
    .catchall {:try_start_a9 .. :try_end_ae} :catchall_af

    .line 783
    goto :goto_b5

    .line 781
    :catchall_af
    move-exception v2

    .line 782
    const-string v3, "brightness release"

    invoke-static {v0, v3, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 786
    :goto_b5
    :try_start_b5
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->notesPage:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;

    if-eqz v2, :cond_be

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->notesPage:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;

    invoke-virtual {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->release()V

    .line 787
    :cond_be
    invoke-direct {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->watchNotesPref(Z)V

    .line 788
    invoke-static {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesInput;->setActive(Z)V
    :try_end_c4
    .catchall {:try_start_b5 .. :try_end_c4} :catchall_c5

    .line 791
    goto :goto_cb

    .line 789
    :catchall_c5
    move-exception v2

    .line 790
    const-string v3, "notes release"

    invoke-static {v0, v3, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 793
    :goto_cb
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->clearSliderArea()V

    .line 794
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->clearPagerAreas()V

    .line 795
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->tiles:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->clear()V

    .line 796
    move v2, v1

    :goto_d7
    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->pager:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;

    invoke-virtual {v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->getChildCount()I

    move-result v3

    if-ge v2, v3, :cond_ed

    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->pager:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;

    invoke-virtual {v3, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/view/ViewGroup;

    invoke-virtual {v3}, Landroid/view/ViewGroup;->removeAllViews()V

    add-int/lit8 v2, v2, 0x1

    goto :goto_d7

    .line 797
    :cond_ed
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->pager:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;

    invoke-virtual {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->removeAllViews()V

    .line 798
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->settleFit()V

    .line 799
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->adapter:Lcom/android/systemui/samsung/quicksetting/SecQSPanelComposeAdapter;

    iget-object v2, v2, Lcom/android/systemui/samsung/quicksetting/SecQSPanelComposeAdapter;->collapsibleAreas:Ljava/util/Map;

    const-string v3, "ShoalPanel"

    invoke-interface {v2, v3}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 800
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->clearTileAreas()V

    .line 801
    iput-boolean v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->areaSet:Z

    .line 802
    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->adapter:Lcom/android/systemui/samsung/quicksetting/SecQSPanelComposeAdapter;

    iget-object v2, v2, Lcom/android/systemui/samsung/quicksetting/SecQSPanelComposeAdapter;->_isCollapsible:Lkotlinx/coroutines/flow/StateFlowImpl;

    invoke-virtual {v2}, Lkotlinx/coroutines/flow/StateFlowImpl;->getValue()Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_11c

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->adapter:Lcom/android/systemui/samsung/quicksetting/SecQSPanelComposeAdapter;

    iget-object v1, v1, Lcom/android/systemui/samsung/quicksetting/SecQSPanelComposeAdapter;->_isCollapsible:Lkotlinx/coroutines/flow/StateFlowImpl;

    sget-object v2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {v1, v2}, Lkotlinx/coroutines/flow/StateFlowImpl;->setValue(Ljava/lang/Object;)V

    .line 803
    :cond_11c
    const-string v1, "released"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 804
    return-void
.end method

.method retryTiles()V
    .registers 5

    .line 890
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->started:Z

    if-eqz v0, :cond_26

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->tileRetry:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$TileBoundary;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->hasCallbacks(Ljava/lang/Runnable;)Z

    move-result v0

    if-eqz v0, :cond_f

    goto :goto_26

    .line 891
    :cond_f
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->tileRetry:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$TileBoundary;

    iget v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->retryDelay:I

    int-to-long v2, v2

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 892
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->retryDelay:I

    mul-int/lit8 v0, v0, 0x2

    const/16 v1, 0x7530

    invoke-static {v1, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->retryDelay:I

    .line 893
    return-void

    .line 890
    :cond_26
    :goto_26
    return-void
.end method

.method setBrightnessMirror(Z)V
    .registers 8

    .line 1683
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->mirrorOn:Z

    if-ne p1, v0, :cond_5

    return-void

    .line 1684
    :cond_5
    iput-boolean p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->mirrorOn:Z

    .line 1686
    const/high16 v0, 0x3f800000    # 1.0f

    const/4 v1, 0x0

    :try_start_a
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->mirrorAnim:Landroid/animation/ValueAnimator;

    if-eqz v2, :cond_13

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->mirrorAnim:Landroid/animation/ValueAnimator;

    invoke-virtual {v2}, Landroid/animation/ValueAnimator;->cancel()V

    .line 1687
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

    .line 1688
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->mirrorAnim:Landroid/animation/ValueAnimator;

    const-wide/16 v3, 0xfa

    invoke-virtual {v2, v3, v4}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 1689
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->mirrorAnim:Landroid/animation/ValueAnimator;

    new-instance v3, Landroid/view/animation/DecelerateInterpolator;

    const/high16 v4, 0x3fc00000    # 1.5f

    invoke-direct {v3, v4}, Landroid/view/animation/DecelerateInterpolator;-><init>(F)V

    invoke-virtual {v2, v3}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 1690
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->mirrorAnim:Landroid/animation/ValueAnimator;

    new-instance v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda17;

    invoke-direct {v3, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda17;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    invoke-virtual {v2, v3}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 1694
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->mirrorAnim:Landroid/animation/ValueAnimator;

    invoke-virtual {v2}, Landroid/animation/ValueAnimator;->start()V
    :try_end_4b
    .catchall {:try_start_a .. :try_end_4b} :catchall_4c

    .line 1699
    goto :goto_5d

    .line 1695
    :catchall_4c
    move-exception v2

    .line 1696
    const-string v3, "ShoalQs"

    const-string v4, "brightness mirror"

    invoke-static {v3, v4, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1697
    if-eqz p1, :cond_57

    goto :goto_58

    :cond_57
    move v0, v1

    :goto_58
    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->mirror:F

    .line 1698
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->applyMirror()V

    .line 1700
    :goto_5d
    return-void
.end method

.method shadeFraction()F
    .registers 3

    .line 1532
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

    .line 2082
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->editor:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    if-eqz v0, :cond_5

    return-void

    .line 2083
    :cond_5
    invoke-static {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->close(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    .line 2084
    invoke-static {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->close(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    .line 2085
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->finishEditFade()V

    .line 2086
    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->editor:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    .line 2087
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v1, -0x1

    invoke-direct {v0, v1, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, p1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2088
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda66;

    invoke-direct {v0, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda66;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    invoke-virtual {p1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    .line 2091
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda67;

    invoke-direct {v0, p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda67;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;)V

    const/high16 p1, 0x3f800000    # 1.0f

    invoke-direct {p0, p1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->fadeEdit(FLjava/lang/Runnable;)V

    .line 2096
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->syncCollapsible()V

    .line 2097
    return-void
.end method

.method showNotesPage(Z)V
    .registers 4

    .line 1818
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->notesOn()Z

    move-result v0

    if-eqz v0, :cond_c

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->notesHost:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost;

    const/4 v1, 0x1

    invoke-virtual {v0, p1, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesHost;->showNotes(ZZ)V

    .line 1819
    :cond_c
    return-void
.end method

.method showPlayer(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;)V
    .registers 4

    .line 2224
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->player:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;

    if-eqz v0, :cond_5

    return-void

    .line 2225
    :cond_5
    invoke-static {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->close(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    .line 2226
    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->player:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;

    .line 2227
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->scroll:Landroid/widget/ScrollView;

    invoke-virtual {v0}, Landroid/widget/ScrollView;->getAlpha()F

    move-result v0

    invoke-virtual {p1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->setAlpha(F)V

    .line 2228
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v1, -0x1

    invoke-direct {v0, v1, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, p1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2229
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda14;

    invoke-direct {v0, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda14;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    invoke-virtual {p1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    .line 2230
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->syncCollapsible()V

    .line 2231
    return-void
.end method

.method showPopup(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;)V
    .registers 6

    .line 2274
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->popup:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;

    if-eqz v0, :cond_5

    return-void

    .line 2275
    :cond_5
    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->popup:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;

    .line 2276
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->scroll:Landroid/widget/ScrollView;

    invoke-virtual {v0}, Landroid/widget/ScrollView;->getAlpha()F

    move-result v0

    invoke-virtual {p1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->setAlpha(F)V

    .line 2277
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v1, -0x1

    invoke-direct {v0, v1, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, p1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2278
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->column:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 2279
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->column:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const v1, 0x3eb33333    # 0.35f

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v1, 0x96

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 2281
    :try_start_38
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->column:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;

    .line 2282
    const/high16 v1, 0x41600000    # 14.0f

    invoke-direct {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->px(F)I

    move-result v2

    int-to-float v2, v2

    invoke-direct {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->px(F)I

    move-result v1

    int-to-float v1, v1

    sget-object v3, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    .line 2281
    invoke-static {v2, v1, v3}, Landroid/graphics/RenderEffect;->createBlurEffect(FFLandroid/graphics/Shader$TileMode;)Landroid/graphics/RenderEffect;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->setRenderEffect(Landroid/graphics/RenderEffect;)V
    :try_end_4f
    .catchall {:try_start_38 .. :try_end_4f} :catchall_50

    .line 2285
    goto :goto_58

    .line 2283
    :catchall_50
    move-exception v0

    .line 2284
    const-string v1, "ShoalQs"

    const-string v2, "flashlight: no blur behind the popup"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 2286
    :goto_58
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda38;

    invoke-direct {v0, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda38;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    invoke-virtual {p1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    .line 2287
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->syncCollapsible()V

    .line 2288
    return-void
.end method

.method start()V
    .registers 7

    .line 689
    const-string v0, "ShoalQs"

    iget-boolean v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->started:Z

    if-eqz v1, :cond_7

    return-void

    .line 690
    :cond_7
    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->started:Z

    .line 691
    const/4 v2, 0x0

    invoke-direct {p0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->applyInsets(Landroid/view/WindowInsets;)V

    .line 693
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->host:Lcom/android/systemui/qs/QSHost;

    invoke-static {p0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditor;->register(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;Lcom/android/systemui/qs/QSHost;)V

    .line 696
    :try_start_13
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->getContext()Landroid/content/Context;

    move-result-object v2

    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->tileRetry:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$TileBoundary;

    new-instance v4, Landroid/content/IntentFilter;

    const-string v5, "android.intent.action.USER_SWITCHED"

    invoke-direct {v4, v5}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    const/4 v5, 0x4

    invoke-virtual {v2, v3, v4, v5}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;

    .line 698
    iput-boolean v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->watchingTileUser:Z
    :try_end_26
    .catchall {:try_start_13 .. :try_end_26} :catchall_27

    .line 701
    goto :goto_2d

    .line 699
    :catchall_27
    move-exception v2

    .line 700
    const-string v3, "tile user receiver"

    invoke-static {v0, v3, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 702
    :goto_2d
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->host:Lcom/android/systemui/qs/QSHost;

    invoke-interface {v2, p0}, Lcom/android/systemui/qs/QSHost;->addCallback(Lcom/android/systemui/qs/QSHost$Callback;)V

    .line 703
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->rebuildTiles()V

    .line 704
    invoke-direct {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->watchSliderPlace(Z)V

    .line 706
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->startContainerColor()V

    .line 707
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->restyleAll()V

    .line 710
    const/4 v1, 0x3

    invoke-static {v0, v1}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->motionLog:Z

    .line 711
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->findShadeRepository()Lcom/android/systemui/shade/data/repository/ShadeRepositoryImpl;

    move-result-object v0

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->shadeRepo:Lcom/android/systemui/shade/data/repository/ShadeRepositoryImpl;

    .line 712
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->shadeLatched:Z

    .line 713
    const/high16 v0, -0x40800000    # -1.0f

    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->appliedShade:F

    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->appliedS:F

    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->appliedE:F

    .line 714
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->syncExpansion()V

    .line 715
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->scope:Lkotlinx/coroutines/CoroutineScope;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->adapter:Lcom/android/systemui/samsung/quicksetting/SecQSPanelComposeAdapter;

    iget-object v1, v1, Lcom/android/systemui/samsung/quicksetting/SecQSPanelComposeAdapter;->expansionFraction:Lkotlinx/coroutines/flow/ReadonlyStateFlow;

    new-instance v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda19;

    invoke-direct {v2, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda19;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    invoke-static {v0, v1, v2}, Lcom/android/systemui/util/kotlin/JavaAdapterKt;->collectFlow(Lkotlinx/coroutines/CoroutineScope;Lkotlinx/coroutines/flow/Flow;Ljava/util/function/Consumer;)Lkotlinx/coroutines/Job;

    move-result-object v0

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->expansionJob:Lkotlinx/coroutines/Job;

    .line 716
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->scope:Lkotlinx/coroutines/CoroutineScope;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->adapter:Lcom/android/systemui/samsung/quicksetting/SecQSPanelComposeAdapter;

    iget-object v1, v1, Lcom/android/systemui/samsung/quicksetting/SecQSPanelComposeAdapter;->qqsExpansionFraction:Lkotlinx/coroutines/flow/ReadonlyStateFlow;

    new-instance v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda20;

    invoke-direct {v2, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda20;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    invoke-static {v0, v1, v2}, Lcom/android/systemui/util/kotlin/JavaAdapterKt;->collectFlow(Lkotlinx/coroutines/CoroutineScope;Lkotlinx/coroutines/flow/Flow;Ljava/util/function/Consumer;)Lkotlinx/coroutines/Job;

    move-result-object v0

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->shadeJob:Lkotlinx/coroutines/Job;

    .line 718
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->scope:Lkotlinx/coroutines/CoroutineScope;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->adapter:Lcom/android/systemui/samsung/quicksetting/SecQSPanelComposeAdapter;

    iget-object v1, v1, Lcom/android/systemui/samsung/quicksetting/SecQSPanelComposeAdapter;->detailVisible:Lkotlinx/coroutines/flow/ReadonlyStateFlow;

    new-instance v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda21;

    invoke-direct {v2, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda21;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    invoke-static {v0, v1, v2}, Lcom/android/systemui/util/kotlin/JavaAdapterKt;->collectFlow(Lkotlinx/coroutines/CoroutineScope;Lkotlinx/coroutines/flow/Flow;Ljava/util/function/Consumer;)Lkotlinx/coroutines/Job;

    move-result-object v0

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->detailJob:Lkotlinx/coroutines/Job;

    .line 719
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->scope:Lkotlinx/coroutines/CoroutineScope;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->adapter:Lcom/android/systemui/samsung/quicksetting/SecQSPanelComposeAdapter;

    iget-object v1, v1, Lcom/android/systemui/samsung/quicksetting/SecQSPanelComposeAdapter;->legacyDetailVisible:Lkotlinx/coroutines/flow/ReadonlyStateFlow;

    new-instance v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda22;

    invoke-direct {v2, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda22;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    invoke-static {v0, v1, v2}, Lcom/android/systemui/util/kotlin/JavaAdapterKt;->collectFlow(Lkotlinx/coroutines/CoroutineScope;Lkotlinx/coroutines/flow/Flow;Ljava/util/function/Consumer;)Lkotlinx/coroutines/Job;

    move-result-object v0

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->legacyDetailJob:Lkotlinx/coroutines/Job;

    .line 721
    return-void
.end method

.method syncExpansion()V
    .registers 10

    .line 1505
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->started:Z

    if-nez v0, :cond_5

    return-void

    .line 1506
    :cond_5
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->readExpansion()F

    move-result v0

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMotion;->clean(F)F

    move-result v0

    .line 1507
    invoke-direct {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->readShade(F)F

    move-result v1

    .line 1510
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->adapter:Lcom/android/systemui/samsung/quicksetting/SecQSPanelComposeAdapter;

    iget-object v2, v2, Lcom/android/systemui/samsung/quicksetting/SecQSPanelComposeAdapter;->qqsExpansionFraction:Lkotlinx/coroutines/flow/ReadonlyStateFlow;

    invoke-virtual {v2}, Lkotlinx/coroutines/flow/ReadonlyStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v2

    .line 1511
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

    .line 1512
    :goto_2a
    iget v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->appliedShade:F

    cmpl-float v3, v2, v3

    const/4 v4, 0x3

    const-string v5, "ShoalQs"

    const/4 v6, 0x0

    if-eqz v3, :cond_71

    .line 1513
    cmpl-float v3, v2, v6

    if-lez v3, :cond_44

    iget v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->appliedShade:F

    cmpl-float v3, v3, v6

    if-gtz v3, :cond_44

    invoke-static {v5, v4}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result v3

    iput-boolean v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->motionLog:Z

    .line 1514
    :cond_44
    iput v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->appliedShade:F

    .line 1515
    invoke-static {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsed;->setShade(F)V

    .line 1516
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

    .line 1518
    :cond_71
    iget v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->appliedE:F

    cmpl-float v2, v0, v2

    if-nez v2, :cond_7e

    iget v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->appliedS:F

    cmpl-float v2, v1, v2

    if-nez v2, :cond_7e

    return-void

    .line 1519
    :cond_7e
    cmpl-float v2, v0, v6

    if-lez v2, :cond_8e

    iget v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->appliedE:F

    cmpl-float v2, v2, v6

    if-gtz v2, :cond_8e

    invoke-static {v5, v4}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result v2

    iput-boolean v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->motionLog:Z

    .line 1520
    :cond_8e
    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->appliedE:F

    .line 1521
    iput v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->appliedS:F

    .line 1522
    invoke-direct {p0, v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->applyExpansion(FF)V

    .line 1523
    return-void
.end method

.method syncFit()V
    .registers 9

    .line 1073
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->started:Z

    if-nez v0, :cond_5

    return-void

    .line 1074
    :cond_5
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->column:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->getHeight()I

    move-result v0

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->column:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;

    invoke-virtual {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->getPaddingTop()I

    move-result v1

    sub-int/2addr v0, v1

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->column:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;

    invoke-virtual {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->getPaddingBottom()I

    move-result v1

    sub-int/2addr v0, v1

    .line 1075
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->stackedHeader()I

    move-result v1

    sub-int/2addr v0, v1

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->footerActions:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;

    invoke-virtual {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->getHeight()I

    move-result v1

    sub-int/2addr v0, v1

    .line 1076
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->scroll:Landroid/widget/ScrollView;

    invoke-virtual {v1}, Landroid/widget/ScrollView;->getWidth()I

    move-result v1

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->sheet:Landroid/widget/LinearLayout;

    invoke-virtual {v2}, Landroid/widget/LinearLayout;->getPaddingLeft()I

    move-result v2

    sub-int/2addr v1, v2

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->sheet:Landroid/widget/LinearLayout;

    invoke-virtual {v2}, Landroid/widget/LinearLayout;->getPaddingRight()I

    move-result v2

    sub-int/2addr v1, v2

    .line 1077
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->column:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;

    invoke-virtual {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->side()I

    move-result v2

    if-lez v2, :cond_48

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->column:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;

    invoke-virtual {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColumn;->side()I

    move-result v2

    add-int/2addr v1, v2

    .line 1078
    :cond_48
    if-lez v0, :cond_1b8

    if-lez v1, :cond_1b8

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->footerActions:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;

    invoke-virtual {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$Footer;->getHeight()I

    move-result v2

    if-gtz v2, :cond_56

    goto/16 :goto_1b8

    .line 1079
    :cond_56
    iget-boolean v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->fingerDown:Z

    const/4 v3, 0x1

    if-eqz v2, :cond_5e

    .line 1080
    iput-boolean v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->fitWaits:Z

    .line 1081
    return-void

    .line 1083
    :cond_5e
    new-instance v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit$Room;

    invoke-direct {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit$Room;-><init>()V

    .line 1084
    iput v0, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit$Room;->height:I

    .line 1085
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->brightness:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessSlider;->getVisibility()I

    move-result v0

    const/16 v4, 0x8

    const/4 v5, 0x0

    if-eq v0, v4, :cond_72

    move v0, v3

    goto :goto_73

    :cond_72
    move v0, v5

    :goto_73
    iput-boolean v0, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit$Room;->sliderShown:Z

    .line 1086
    const/high16 v0, 0x41e00000    # 28.0f

    invoke-direct {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->px(F)I

    move-result v0

    iput v0, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit$Room;->sliderLabel:I

    .line 1087
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->sliderEdge()I

    move-result v0

    iput v0, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit$Room;->sliderEdge:I

    .line 1088
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->sliderBelow()Z

    move-result v0

    iput-boolean v0, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit$Room;->sliderBelow:Z

    .line 1089
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->tilesTop()I

    move-result v0

    iput v0, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit$Room;->tilesTop:I

    .line 1090
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->mediaDock:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->takesRoom()Z

    move-result v0

    iput-boolean v0, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit$Room;->dockShown:Z

    .line 1091
    const/high16 v0, 0x41000000    # 8.0f

    invoke-direct {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->px(F)I

    move-result v0

    iput v0, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit$Room;->dockGap:I

    .line 1092
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->mediaDock:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->textHeight()I

    move-result v0

    iput v0, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit$Room;->dockText:I

    .line 1093
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->pager:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->getChildCount()I

    move-result v0

    new-array v0, v0, [[I

    iput-object v0, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit$Room;->pages:[[I

    .line 1094
    move v0, v5

    :goto_b2
    iget-object v4, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit$Room;->pages:[[I

    array-length v4, v4

    if-ge v0, v4, :cond_ca

    iget-object v4, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit$Room;->pages:[[I

    iget-object v6, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->pager:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;

    invoke-virtual {v6, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->getChildAt(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;

    invoke-virtual {v6, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->fitPage(I)[I

    move-result-object v6

    aput-object v6, v4, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_b2

    .line 1095
    :cond_ca
    const/high16 v0, 0x42400000    # 48.0f

    invoke-direct {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->px(F)I

    move-result v0

    iput v0, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit$Room;->circle:I

    .line 1096
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->getContext()Landroid/content/Context;

    move-result-object v0

    const/4 v4, 0x3

    iget v6, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->density:F

    invoke-static {v4, v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;->of(IF)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;

    move-result-object v4

    iget v4, v4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;->wide:I

    invoke-static {v0, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->textFits(Landroid/content/Context;I)Z

    move-result v0

    iput-boolean v0, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit$Room;->textFitsSmallTile:Z

    .line 1097
    invoke-direct {p0, v2, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->chooseBeside(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit$Room;I)[I

    move-result-object v0

    .line 1098
    if-nez v0, :cond_f3

    invoke-direct {p0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->dockInRow(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit$Room;)Z

    move-result v1

    if-eqz v1, :cond_f3

    move v1, v3

    goto :goto_f4

    :cond_f3
    move v1, v5

    .line 1099
    :goto_f4
    iget-boolean v4, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit$Room;->dockShown:Z

    xor-int/lit8 v6, v1, 0x1

    and-int/2addr v4, v6

    iput-boolean v4, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit$Room;->dockShown:Z

    .line 1100
    if-nez v0, :cond_102

    invoke-direct {p0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->pillRow(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit$Room;)I

    move-result v4

    goto :goto_103

    :cond_102
    move v4, v5

    .line 1101
    :goto_103
    iget v6, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit$Room;->height:I

    add-int/2addr v6, v4

    iput v6, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit$Room;->height:I

    .line 1102
    if-eqz v0, :cond_10d

    aget v6, v0, v5

    goto :goto_113

    :cond_10d
    iget v6, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->density:F

    invoke-static {v2, v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;->choose(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit$Room;F)I

    move-result v6

    :goto_113
    if-eqz v0, :cond_118

    aget v0, v0, v3

    goto :goto_119

    :cond_118
    move v0, v5

    .line 1103
    :goto_119
    if-lez v4, :cond_11c

    goto :goto_11d

    :cond_11c
    move v3, v5

    :goto_11d
    invoke-direct {p0, v0, v1, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->standBeside(IZZ)V

    .line 1104
    iget v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->fitStep:I

    if-ne v6, v3, :cond_12f

    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->fit:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;

    if-eqz v3, :cond_12f

    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->fit:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;

    iget v3, v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;->perRow:I

    if-ne v3, v0, :cond_12f

    return-void

    .line 1105
    :cond_12f
    iget v3, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit$Room;->height:I

    iget-boolean v2, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit$Room;->dockShown:Z

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "fit: step="

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v7, " room="

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, " dock="

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " inRow="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " pillRow="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "ShoalQs"

    invoke-static {v2, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1107
    iput v6, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->fitStep:I

    .line 1108
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->fit:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;

    iget v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->density:F

    invoke-static {v6, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;->of(IF)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;

    move-result-object v2

    invoke-virtual {v2, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;->beside(I)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;

    move-result-object v0

    .line 1109
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->cancelFit()V

    .line 1110
    if-eqz v1, :cond_1b4

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->onScreen()Z

    move-result v2

    if-nez v2, :cond_18d

    goto :goto_1b4

    .line 1114
    :cond_18d
    const/4 v2, 0x2

    new-array v2, v2, [F

    fill-array-data v2, :array_1ba

    invoke-static {v2}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v2

    .line 1115
    const-wide/16 v3, 0x12c

    invoke-virtual {v2, v3, v4}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 1116
    new-instance v3, Landroid/view/animation/DecelerateInterpolator;

    const/high16 v4, 0x3fc00000    # 1.5f

    invoke-direct {v3, v4}, Landroid/view/animation/DecelerateInterpolator;-><init>(F)V

    invoke-virtual {v2, v3}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 1117
    new-instance v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda8;

    invoke-direct {v3, p0, v1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda8;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;)V

    invoke-virtual {v2, v3}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 1120
    iput-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->fitAnim:Landroid/animation/ValueAnimator;

    .line 1121
    invoke-virtual {v2}, Landroid/animation/ValueAnimator;->start()V

    .line 1122
    return-void

    .line 1111
    :cond_1b4
    :goto_1b4
    invoke-direct {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->applyFit(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;)V

    .line 1112
    return-void

    .line 1078
    :cond_1b8
    :goto_1b8
    return-void

    nop

    :array_1ba
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method tileContext()Landroid/content/Context;
    .registers 3

    .line 915
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->host:Lcom/android/systemui/qs/QSHost;

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditor;->layoutContext(Lcom/android/systemui/qs/QSHost;)Landroid/content/Context;

    move-result-object v0

    .line 916
    nop

    .line 917
    if-eqz v0, :cond_f

    .line 918
    :try_start_9
    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditor;->userOf(Landroid/content/Context;)I

    move-result v1
    :try_end_d
    .catchall {:try_start_9 .. :try_end_d} :catchall_e

    .line 920
    goto :goto_10

    .line 919
    :catchall_e
    move-exception v1

    .line 921
    :cond_f
    const/4 v1, -0x1

    :goto_10
    invoke-direct {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->updateTileUser(I)V

    .line 922
    if-ltz v1, :cond_16

    goto :goto_17

    :cond_16
    const/4 v0, 0x0

    :goto_17
    return-object v0
.end method

.method tilePage()I
    .registers 2

    .line 1799
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->pager:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPager;->currentPage()I

    move-result v0

    return v0
.end method
