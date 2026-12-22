.class final Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;
.super Landroid/view/ViewGroup;
.source "ShoalCollapsedRow.java"

# interfaces
.implements Lcom/android/systemui/qs/QSHost$Callback;


# static fields
.field static final BOTTOM_PADDING:F = 16.0f

.field static final CELL_HEIGHT:F = 44.0f

.field static final CIRCLE:F = 40.0f

.field static final SIDE_MARGIN:F = 16.0f

.field static final SPACING:F = 4.0f


# instance fields
.field private aggregatedVisible:Z

.field private columns:I

.field private final density:F

.field private expansion:F

.field private final host:Lcom/android/systemui/qs/QSHost;

.field private lastPicks:Ljava/lang/String;

.field layoutGeneration:I

.field private layoutResolver:Landroid/content/ContentResolver;

.field private layoutUserId:I

.field private listening:Z

.field private final loc:[I

.field private final main:Landroid/os/Handler;

.field private npvc:Lcom/android/systemui/shade/NotificationPanelViewController;

.field private npvcLooked:Z

.field private final observer:Landroid/database/ContentObserver;

.field private open:F

.field private final panel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

.field private revealPanelHeight:F

.field private revealRowHeight:I

.field private revealTop:F

.field private rows:I

.field private shade:F

.field private shown:Z

.field private started:Z

.field private final tiles:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;",
            ">;"
        }
    .end annotation
.end field

.field private yDiff:F


# direct methods
.method public static synthetic $r8$lambda$ENtmw3-enW54TEOWOjJri0G_Jh0(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;)V
    .registers 1

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->rebuild()V

    return-void
.end method

.method public static synthetic $r8$lambda$cXQTSBy3nQ89Y1gSnppRsCcaIZA(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;)V
    .registers 1

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->apply()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mrebuild(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;)V
    .registers 1

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->rebuild()V

    return-void
.end method

.method constructor <init>(Landroid/content/Context;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;Lcom/android/systemui/qs/QSHost;)V
    .registers 6

    .line 66
    invoke-direct {p0, p1}, Landroid/view/ViewGroup;-><init>(Landroid/content/Context;)V

    .line 46
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->main:Landroid/os/Handler;

    .line 47
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->tiles:Ljava/util/ArrayList;

    .line 53
    const/4 v0, -0x1

    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->layoutUserId:I

    .line 59
    const/4 v0, 0x7

    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->columns:I

    .line 60
    const/4 v0, 0x1

    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->rows:I

    .line 63
    const/4 v0, 0x2

    new-array v0, v0, [I

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->loc:[I

    .line 302
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->shade:F

    .line 304
    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->open:F

    .line 305
    const/high16 v0, -0x40800000    # -1.0f

    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->yDiff:F

    .line 67
    iput-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->panel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    .line 68
    iput-object p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->host:Lcom/android/systemui/qs/QSHost;

    .line 69
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->density:F

    iput p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->density:F

    .line 70
    new-instance p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow$1;

    iget-object p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->main:Landroid/os/Handler;

    invoke-direct {p1, p0, p3, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow$1;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;Landroid/os/Handler;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->observer:Landroid/database/ContentObserver;

    .line 76
    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->setClipChildren(Z)V

    .line 77
    invoke-virtual {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->setClipToPadding(Z)V

    .line 78
    invoke-virtual {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->setFocusable(Z)V

    .line 79
    return-void
.end method

.method private apply()V
    .registers 8

    .line 380
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->started:Z

    if-nez v0, :cond_5

    return-void

    .line 381
    :cond_5
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->expansion:F

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedTiles;->alphaFor(F)F

    move-result v0

    .line 383
    const/high16 v1, 0x3f800000    # 1.0f

    :try_start_d
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->openProgress()F

    move-result v2

    iput v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->open:F
    :try_end_13
    .catchall {:try_start_d .. :try_end_13} :catchall_14

    .line 386
    goto :goto_17

    .line 384
    :catchall_14
    move-exception v2

    .line 385
    iput v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->open:F

    .line 387
    :goto_17
    iget v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->open:F

    mul-float/2addr v2, v0

    .line 388
    invoke-virtual {p0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->setAlpha(F)V

    .line 389
    iget v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->expansion:F

    const/4 v4, 0x0

    cmpl-float v3, v3, v4

    if-lez v3, :cond_30

    iget v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->expansion:F

    invoke-static {v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMotion;->travel(F)F

    move-result v3

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->gridTravel()F

    move-result v5

    mul-float/2addr v3, v5

    goto :goto_31

    :cond_30
    move v3, v4

    .line 390
    :goto_31
    iget v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->yDiff:F

    cmpl-float v5, v5, v4

    if-lez v5, :cond_3a

    iget v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->yDiff:F

    goto :goto_3b

    :cond_3a
    move v5, v4

    :goto_3b
    iget v6, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->open:F

    sub-float/2addr v1, v6

    mul-float/2addr v5, v1

    sub-float/2addr v3, v5

    invoke-virtual {p0, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->setTranslationY(F)V

    .line 391
    cmpl-float v1, v2, v4

    const/4 v2, 0x0

    if-lez v1, :cond_4a

    move v1, v2

    goto :goto_4b

    :cond_4a
    const/4 v1, 0x4

    .line 392
    :goto_4b
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->getVisibility()I

    move-result v3

    if-eq v3, v1, :cond_54

    invoke-virtual {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->setVisibility(I)V

    .line 393
    :cond_54
    iget-boolean v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->shown:Z

    if-eqz v1, :cond_61

    cmpl-float v0, v0, v4

    if-lez v0, :cond_61

    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->aggregatedVisible:Z

    if-eqz v0, :cond_61

    const/4 v2, 0x1

    :cond_61
    invoke-direct {p0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->setListening(Z)V

    .line 394
    return-void
.end method

.method private bindLayout(Landroid/content/ContentResolver;)V
    .registers 6

    .line 138
    const-string v0, "ShoalQs"

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->layoutResolver:Landroid/content/ContentResolver;

    if-ne v1, p1, :cond_7

    return-void

    .line 140
    :cond_7
    :try_start_7
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->layoutResolver:Landroid/content/ContentResolver;

    if-eqz v1, :cond_12

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->layoutResolver:Landroid/content/ContentResolver;

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->observer:Landroid/database/ContentObserver;

    invoke-virtual {v1, v2}, Landroid/content/ContentResolver;->unregisterContentObserver(Landroid/database/ContentObserver;)V
    :try_end_12
    .catchall {:try_start_7 .. :try_end_12} :catchall_13

    .line 143
    :cond_12
    goto :goto_19

    .line 141
    :catchall_13
    move-exception v1

    .line 142
    const-string v2, "collapsed: unregister observer"

    invoke-static {v0, v2, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 144
    :goto_19
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->layoutResolver:Landroid/content/ContentResolver;

    .line 145
    if-nez p1, :cond_1f

    return-void

    .line 147
    :cond_1f
    :try_start_1f
    const-string v1, "k4_shoal_quick_tiles"

    invoke-static {v1}, Landroid/provider/Settings$Secure;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->observer:Landroid/database/ContentObserver;

    const/4 v3, 0x0

    invoke-virtual {p1, v1, v3, v2}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 148
    const-string v1, "k4_shoal_quick_columns"

    invoke-static {v1}, Landroid/provider/Settings$Secure;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->observer:Landroid/database/ContentObserver;

    invoke-virtual {p1, v1, v3, v2}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 149
    const-string v1, "qqs_tiles_rows"

    invoke-static {v1}, Landroid/provider/Settings$System;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->observer:Landroid/database/ContentObserver;

    invoke-virtual {p1, v1, v3, v2}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 150
    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->layoutResolver:Landroid/content/ContentResolver;
    :try_end_43
    .catchall {:try_start_1f .. :try_end_43} :catchall_44

    .line 156
    goto :goto_54

    .line 151
    :catchall_44
    move-exception v1

    .line 153
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->observer:Landroid/database/ContentObserver;

    invoke-static {p1, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGridKeys;->unwatch(Landroid/content/ContentResolver;Landroid/database/ContentObserver;)V

    .line 154
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->panel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    invoke-virtual {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->retryTiles()V

    .line 155
    const-string p1, "collapsed: settings observer"

    invoke-static {v0, p1, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 157
    :goto_54
    return-void
.end method

.method private static dimension(Ljava/lang/String;)I
    .registers 1

    .line 167
    if-eqz p0, :cond_8

    .line 168
    :try_start_2
    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0
    :try_end_6
    .catch Ljava/lang/NumberFormatException; {:try_start_2 .. :try_end_6} :catch_7

    return p0

    .line 169
    :catch_7
    move-exception p0

    .line 172
    :cond_8
    const/4 p0, -0x1

    return p0
.end method

.method private drop(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;Z)V
    .registers 4

    .line 121
    const/4 v0, 0x1

    iput-boolean v0, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->released:Z

    .line 123
    :try_start_3
    iget-object v0, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->tile:Lcom/android/systemui/plugins/qs/QSTile;

    invoke-interface {v0, p1}, Lcom/android/systemui/plugins/qs/QSTile;->removeCallback(Lcom/android/systemui/plugins/qs/QSTile$Callback;)V

    .line 124
    if-eqz p2, :cond_14

    iget-boolean p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->listening:Z

    if-eqz p2, :cond_14

    iget-object p1, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->tile:Lcom/android/systemui/plugins/qs/QSTile;

    const/4 p2, 0x0

    invoke-interface {p1, p0, p2}, Lcom/android/systemui/plugins/qs/QSTile;->setListening(Ljava/lang/Object;Z)V
    :try_end_14
    .catchall {:try_start_3 .. :try_end_14} :catchall_15

    .line 127
    :cond_14
    goto :goto_1d

    .line 125
    :catchall_15
    move-exception p1

    .line 126
    const-string p2, "ShoalQs"

    const-string v0, "collapsed: tile drop"

    invoke-static {p2, v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 128
    :goto_1d
    return-void
.end method

.method private forgetLayout()V
    .registers 2

    .line 160
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->lastPicks:Ljava/lang/String;

    .line 161
    const/4 v0, -0x1

    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->layoutUserId:I

    .line 162
    const/4 v0, 0x7

    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->columns:I

    .line 163
    const/4 v0, 0x1

    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->rows:I

    .line 164
    return-void
.end method

.method private gridTravel()F
    .registers 4

    .line 405
    const/4 v0, 0x0

    :try_start_1
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->panel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    invoke-virtual {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->gridTravel()F

    move-result v1

    .line 406
    invoke-static {v1}, Ljava/lang/Float;->isNaN(F)Z

    move-result v2
    :try_end_b
    .catchall {:try_start_1 .. :try_end_b} :catchall_10

    if-eqz v2, :cond_e

    goto :goto_f

    :cond_e
    move v0, v1

    :goto_f
    return v0

    .line 407
    :catchall_10
    move-exception v1

    .line 408
    return v0
.end method

.method private npvc()Lcom/android/systemui/shade/NotificationPanelViewController;
    .registers 5

    .line 352
    const-string v0, "ShoalQs"

    iget-boolean v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->npvcLooked:Z

    if-eqz v1, :cond_9

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->npvc:Lcom/android/systemui/shade/NotificationPanelViewController;

    return-object v0

    .line 353
    :cond_9
    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->npvcLooked:Z

    .line 355
    :try_start_c
    sget-object v1, Lcom/android/systemui/Dependency;->sDependency:Lcom/android/systemui/Dependency;

    .line 356
    const/4 v2, 0x0

    if-eqz v1, :cond_18

    const-class v3, Lcom/android/systemui/shade/SecPanelSplitHelper;

    invoke-virtual {v1, v3}, Lcom/android/systemui/Dependency;->getDependencyInner(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    goto :goto_19

    :cond_18
    move-object v1, v2

    .line 357
    :goto_19
    instance-of v3, v1, Lcom/android/systemui/shade/SecPanelSplitHelper;

    if-eqz v3, :cond_35

    .line 358
    check-cast v1, Lcom/android/systemui/shade/SecPanelSplitHelper;

    iget-object v1, v1, Lcom/android/systemui/shade/SecPanelSplitHelper;->quickSettingsControllerImpl:Lcom/android/systemui/shade/QuickSettingsControllerImpl;

    .line 360
    if-eqz v1, :cond_2d

    iget-object v3, v1, Lcom/android/systemui/shade/QuickSettingsControllerImpl;->mPanelViewControllerLazy:Ldagger/Lazy;

    if-eqz v3, :cond_2d

    iget-object v1, v1, Lcom/android/systemui/shade/QuickSettingsControllerImpl;->mPanelViewControllerLazy:Ldagger/Lazy;

    invoke-interface {v1}, Ldagger/Lazy;->get()Ljava/lang/Object;

    move-result-object v2

    .line 361
    :cond_2d
    instance-of v1, v2, Lcom/android/systemui/shade/NotificationPanelViewController;

    if-eqz v1, :cond_35

    .line 362
    check-cast v2, Lcom/android/systemui/shade/NotificationPanelViewController;

    iput-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->npvc:Lcom/android/systemui/shade/NotificationPanelViewController;
    :try_end_35
    .catchall {:try_start_c .. :try_end_35} :catchall_36

    .line 367
    :cond_35
    goto :goto_3c

    .line 365
    :catchall_36
    move-exception v1

    .line 366
    const-string v2, "collapsed: NotificationPanelViewController"

    invoke-static {v0, v2, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 368
    :goto_3c
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->npvc:Lcom/android/systemui/shade/NotificationPanelViewController;

    if-nez v1, :cond_45

    const-string v1, "collapsed: no NotificationPanelViewController, the row ignores the shade"

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 369
    :cond_45
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->npvc:Lcom/android/systemui/shade/NotificationPanelViewController;

    return-object v0
.end method

.method private openProgress()F
    .registers 6

    .line 320
    sget v0, Lcom/android/systemui/qs/animator/QsAnimatorState;->state:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_8

    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->open:F

    return v0

    .line 321
    :cond_8
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->shade:F

    const/4 v1, 0x0

    cmpg-float v0, v0, v1

    if-lez v0, :cond_a0

    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->shade:F

    const/high16 v2, 0x3f800000    # 1.0f

    cmpl-float v0, v0, v2

    if-ltz v0, :cond_19

    goto/16 :goto_a0

    .line 325
    :cond_19
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->revealPanelHeight:F

    cmpl-float v0, v0, v1

    if-lez v0, :cond_27

    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->revealRowHeight:I

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->getHeight()I

    move-result v2

    if-eq v0, v2, :cond_89

    .line 326
    :cond_27
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->getHeight()I

    move-result v0

    if-eqz v0, :cond_99

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->isAttachedToWindow()Z

    move-result v0

    if-nez v0, :cond_34

    goto :goto_99

    .line 327
    :cond_34
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    const-string v3, "qs_open_anim_y_diff"

    const-string v4, "dimen"

    invoke-virtual {v0, v3, v4, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 328
    if-eqz v0, :cond_53

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    goto :goto_59

    :cond_53
    const/high16 v0, 0x41400000    # 12.0f

    invoke-direct {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->px(F)I

    move-result v0

    :goto_59
    int-to-float v0, v0

    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->yDiff:F

    .line 329
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->npvc()Lcom/android/systemui/shade/NotificationPanelViewController;

    move-result-object v0

    .line 330
    if-nez v0, :cond_64

    move v0, v1

    goto :goto_69

    :cond_64
    invoke-virtual {v0}, Lcom/android/systemui/shade/NotificationPanelViewController;->getMaxPanelHeight()I

    move-result v0

    int-to-float v0, v0

    :goto_69
    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->revealPanelHeight:F

    .line 331
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->revealPanelHeight:F

    cmpl-float v0, v0, v1

    if-gtz v0, :cond_7c

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->getRootView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v0

    int-to-float v0, v0

    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->revealPanelHeight:F

    .line 332
    :cond_7c
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->getHeight()I

    move-result v0

    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->revealRowHeight:I

    .line 333
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->relativeTop()I

    move-result v0

    int-to-float v0, v0

    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->revealTop:F

    .line 335
    :cond_89
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->shade:F

    iget v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->revealTop:F

    iget v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->revealRowHeight:I

    int-to-float v2, v2

    iget v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->yDiff:F

    iget v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->revealPanelHeight:F

    invoke-static {v0, v1, v2, v3, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMotion;->rowReveal(FFFFF)F

    move-result v0

    return v0

    .line 326
    :cond_99
    :goto_99
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->shade:F

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMotion;->travel(F)F

    move-result v0

    return v0

    .line 322
    :cond_a0
    :goto_a0
    iput v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->revealPanelHeight:F

    .line 323
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->shade:F

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMotion;->clean(F)F

    move-result v0

    return v0
.end method

.method private px(F)I
    .registers 3

    .line 82
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->density:F

    mul-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    return p1
.end method

.method private readLayout(Landroid/content/ContentResolver;)V
    .registers 10

    .line 176
    const-string v0, "value"

    const-string v1, "qqs_tiles_rows"

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->panel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    iget v2, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->tileUser:I

    .line 177
    iget v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->layoutUserId:I

    if-eq v3, v2, :cond_f

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->forgetLayout()V

    .line 179
    :cond_f
    :try_start_f
    const-string v3, "k4_shoal_quick_tiles"

    invoke-static {p1, v2, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileStore;->readChecked(Landroid/content/ContentResolver;ILjava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 180
    const-string v4, "k4_shoal_quick_columns"

    invoke-static {p1, v2, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileStore;->readChecked(Landroid/content/ContentResolver;ILjava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->dimension(Ljava/lang/String;)I

    move-result v4

    .line 182
    invoke-static {p1, v1}, Landroid/provider/Settings$System;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 183
    if-nez v5, :cond_4f

    .line 184
    new-instance v5, Landroid/os/Bundle;

    invoke-direct {v5}, Landroid/os/Bundle;-><init>()V

    .line 185
    const-string v6, "_user"

    invoke-virtual {v5, v6, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 186
    sget-object v6, Landroid/provider/Settings$System;->CONTENT_URI:Landroid/net/Uri;

    const-string v7, "GET_system"

    invoke-virtual {p1, v6, v7, v1, v5}, Landroid/content/ContentResolver;->call(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;

    move-result-object p1

    .line 187
    if-eqz p1, :cond_47

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_47

    .line 188
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    move-object v5, p1

    check-cast v5, Ljava/lang/String;

    goto :goto_4f

    .line 187
    :cond_47
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Rows unavailable"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 190
    :cond_4f
    :goto_4f
    iput-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->lastPicks:Ljava/lang/String;

    .line 191
    invoke-static {v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedTiles;->columns(I)I

    move-result p1

    iput p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->columns:I

    .line 192
    invoke-static {v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->dimension(Ljava/lang/String;)I

    move-result p1

    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedTiles;->rows(I)I

    move-result p1

    iput p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->rows:I

    .line 193
    iput v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->layoutUserId:I
    :try_end_63
    .catchall {:try_start_f .. :try_end_63} :catchall_64

    .line 198
    goto :goto_71

    .line 194
    :catchall_64
    move-exception p1

    .line 196
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->panel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->retryTiles()V

    .line 197
    const-string v0, "ShoalQs"

    const-string v1, "collapsed: settings read"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 199
    :goto_71
    return-void
.end method

.method private rebuild()V
    .registers 18

    .line 207
    move-object/from16 v1, p0

    const-string v2, "ShoalQs"

    iget-boolean v0, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->started:Z

    if-nez v0, :cond_9

    return-void

    .line 208
    :cond_9
    iget-object v0, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->panel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->tileContext()Landroid/content/Context;

    move-result-object v0

    .line 209
    if-nez v0, :cond_12

    return-void

    .line 210
    :cond_12
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 211
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 213
    :try_start_1c
    iget-object v5, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->host:Lcom/android/systemui/qs/QSHost;

    invoke-interface {v5}, Lcom/android/systemui/qs/QSHost;->getTiles()Ljava/util/Collection;

    move-result-object v5

    .line 214
    if-eqz v5, :cond_4d

    .line 215
    invoke-interface {v5}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_28
    :goto_28
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_4d

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    .line 216
    instance-of v7, v6, Lcom/android/systemui/plugins/qs/QSTile;

    if-nez v7, :cond_37

    goto :goto_28

    .line 217
    :cond_37
    check-cast v6, Lcom/android/systemui/plugins/qs/QSTile;

    .line 218
    invoke-interface {v6}, Lcom/android/systemui/plugins/qs/QSTile;->getTileSpec()Ljava/lang/String;

    move-result-object v7

    .line 219
    if-eqz v7, :cond_28

    invoke-virtual {v4, v7}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_46

    goto :goto_28

    .line 220
    :cond_46
    invoke-virtual {v3, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 221
    invoke-virtual {v4, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_4c
    .catchall {:try_start_1c .. :try_end_4c} :catchall_1bd

    .line 222
    goto :goto_28

    .line 228
    :cond_4d
    nop

    .line 229
    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 230
    invoke-direct {v1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->bindLayout(Landroid/content/ContentResolver;)V

    .line 231
    invoke-direct {v1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->readLayout(Landroid/content/ContentResolver;)V

    .line 232
    iget-object v0, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->lastPicks:Ljava/lang/String;

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedTiles;->decode(Ljava/lang/String;)Ljava/util/List;

    move-result-object v5

    .line 233
    iget v0, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->columns:I

    iget v6, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->rows:I

    invoke-static {v5, v4, v0, v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedTiles;->select(Ljava/util/List;Ljava/util/List;II)[I

    move-result-object v4

    .line 235
    new-instance v6, Ljava/util/IdentityHashMap;

    invoke-direct {v6}, Ljava/util/IdentityHashMap;-><init>()V

    .line 236
    const/4 v7, 0x0

    move v0, v7

    :goto_6d
    iget-object v8, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->tiles:Ljava/util/ArrayList;

    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    move-result v8

    if-ge v0, v8, :cond_8d

    iget-object v8, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->tiles:Ljava/util/ArrayList;

    invoke-virtual {v8, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;

    iget-object v8, v8, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->tile:Lcom/android/systemui/plugins/qs/QSTile;

    iget-object v9, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->tiles:Ljava/util/ArrayList;

    invoke-virtual {v9, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;

    invoke-virtual {v6, v8, v9}, Ljava/util/IdentityHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v0, v0, 0x1

    goto :goto_6d

    .line 237
    :cond_8d
    new-instance v8, Ljava/util/ArrayList;

    array-length v0, v4

    invoke-direct {v8, v0}, Ljava/util/ArrayList;-><init>(I)V

    .line 238
    move v9, v7

    :goto_94
    array-length v0, v4

    const/4 v10, 0x1

    if-ge v9, v0, :cond_125

    .line 239
    aget v0, v4, v9

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v14, v0

    check-cast v14, Lcom/android/systemui/plugins/qs/QSTile;

    .line 240
    invoke-virtual {v6, v14}, Ljava/util/IdentityHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;

    .line 241
    if-eqz v0, :cond_b0

    iget-boolean v11, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->released:Z

    if-eqz v11, :cond_b0

    move/from16 v16, v10

    goto :goto_b2

    :cond_b0
    move/from16 v16, v7

    .line 242
    :goto_b2
    if-eqz v0, :cond_c6

    iget-boolean v11, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->released:Z

    if-eqz v11, :cond_c6

    .line 243
    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->canReplace()Z

    move-result v11

    if-nez v11, :cond_c2

    .line 244
    invoke-virtual {v8, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 245
    goto :goto_121

    .line 247
    :cond_c2
    invoke-direct {v1, v0, v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->drop(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;Z)V

    .line 248
    const/4 v0, 0x0

    .line 250
    :cond_c6
    if-nez v0, :cond_11e

    .line 251
    new-instance v11, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;

    invoke-virtual {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->getContext()Landroid/content/Context;

    move-result-object v12

    iget-object v13, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->panel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    const/4 v15, 0x0

    invoke-direct/range {v11 .. v16}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;-><init>(Landroid/content/Context;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;Lcom/android/systemui/plugins/qs/QSTile;ZZ)V

    .line 252
    iput-boolean v10, v11, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->onShade:Z

    .line 253
    invoke-virtual {v11}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->canReplace()Z

    move-result v0

    if-nez v0, :cond_e3

    .line 254
    invoke-virtual {v11}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->retire()V

    .line 255
    invoke-virtual {v8, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 256
    goto :goto_121

    .line 259
    :cond_e3
    :try_start_e3
    invoke-virtual {v11}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->initialState()Lcom/android/systemui/plugins/qs/QSTile$State;

    move-result-object v0

    .line 260
    if-eqz v0, :cond_f0

    invoke-virtual {v0}, Lcom/android/systemui/plugins/qs/QSTile$State;->copy()Lcom/android/systemui/plugins/qs/QSTile$State;

    move-result-object v0

    invoke-virtual {v11, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->apply(Lcom/android/systemui/plugins/qs/QSTile$State;)V
    :try_end_f0
    .catchall {:try_start_e3 .. :try_end_f0} :catchall_f1

    .line 264
    :cond_f0
    goto :goto_f7

    .line 261
    :catchall_f1
    move-exception v0

    .line 263
    const-string v12, "collapsed: initial tile state"

    invoke-static {v2, v12, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 266
    :goto_f7
    :try_start_f7
    invoke-interface {v14, v11}, Lcom/android/systemui/plugins/qs/QSTile;->addCallback(Lcom/android/systemui/plugins/qs/QSTile$Callback;)V

    .line 267
    iget-boolean v0, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->listening:Z

    if-eqz v0, :cond_101

    invoke-interface {v14, v1, v10}, Lcom/android/systemui/plugins/qs/QSTile;->setListening(Ljava/lang/Object;Z)V
    :try_end_101
    .catchall {:try_start_f7 .. :try_end_101} :catchall_102

    .line 270
    :cond_101
    goto :goto_11d

    .line 268
    :catchall_102
    move-exception v0

    .line 269
    invoke-interface {v14}, Lcom/android/systemui/plugins/qs/QSTile;->getTileSpec()Ljava/lang/String;

    move-result-object v10

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "collapsed: tile setup "

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v2, v10, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 272
    :goto_11d
    move-object v0, v11

    :cond_11e
    invoke-virtual {v8, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 238
    :goto_121
    add-int/lit8 v9, v9, 0x1

    goto/16 :goto_94

    .line 274
    :cond_125
    invoke-virtual {v6}, Ljava/util/IdentityHashMap;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_12d
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_13d

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;

    invoke-direct {v1, v3, v10}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->drop(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;Z)V

    goto :goto_12d

    .line 275
    :cond_13d
    iget-object v0, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->tiles:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 276
    iget-object v0, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->tiles:Ljava/util/ArrayList;

    invoke-virtual {v0, v8}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 277
    invoke-virtual {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->removeAllViews()V

    .line 278
    nop

    :goto_14b
    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge v7, v0, :cond_15d

    invoke-virtual {v8, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    invoke-virtual {v1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->addView(Landroid/view/View;)V

    add-int/lit8 v7, v7, 0x1

    goto :goto_14b

    .line 279
    :cond_15d
    invoke-virtual {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->requestLayout()V

    .line 280
    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    move-result v0

    iget v3, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->columns:I

    iget v1, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->rows:I

    .line 281
    invoke-interface {v5}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_171

    const-string v4, " (automatic)"

    goto :goto_18e

    :cond_171
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, " (picked "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ")"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    :goto_18e
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "collapsed: tiles="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, " columns="

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " rows="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 280
    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 282
    return-void

    .line 224
    :catchall_1bd
    move-exception v0

    .line 225
    iget-object v1, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->panel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    invoke-virtual {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->retryTiles()V

    .line 226
    const-string v1, "collapsed: getTiles failed"

    invoke-static {v2, v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 227
    return-void
.end method

.method private relativeTop()I
    .registers 5

    .line 340
    nop

    .line 341
    const/4 v0, 0x0

    move v1, v0

    move-object v0, p0

    .line 342
    :goto_4
    if-eqz v0, :cond_28

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    const-string v3, "com.android.systemui.shade.NotificationsQuickSettingsContainer"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_28

    .line 343
    invoke-virtual {v0}, Landroid/view/View;->getTop()I

    move-result v2

    add-int/2addr v1, v2

    .line 344
    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    .line 345
    instance-of v2, v0, Landroid/view/View;

    if-eqz v2, :cond_26

    check-cast v0, Landroid/view/View;

    goto :goto_27

    :cond_26
    const/4 v0, 0x0

    .line 346
    :goto_27
    goto :goto_4

    .line 347
    :cond_28
    return v1
.end method

.method private setListening(Z)V
    .registers 6

    .line 432
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->listening:Z

    if-ne v0, p1, :cond_5

    return-void

    .line 433
    :cond_5
    iput-boolean p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->listening:Z

    .line 434
    const/4 v0, 0x0

    :goto_8
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->tiles:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_37

    .line 436
    if-eqz p1, :cond_1e

    :try_start_12
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->tiles:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;

    iget-boolean v1, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->released:Z

    if-nez v1, :cond_2b

    :cond_1e
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->tiles:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;

    iget-object v1, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->tile:Lcom/android/systemui/plugins/qs/QSTile;

    invoke-interface {v1, p0, p1}, Lcom/android/systemui/plugins/qs/QSTile;->setListening(Ljava/lang/Object;Z)V
    :try_end_2b
    .catchall {:try_start_12 .. :try_end_2b} :catchall_2c

    .line 439
    :cond_2b
    goto :goto_34

    .line 437
    :catchall_2c
    move-exception v1

    .line 438
    const-string v2, "ShoalQs"

    const-string v3, "collapsed: setListening"

    invoke-static {v2, v3, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 434
    :goto_34
    add-int/lit8 v0, v0, 0x1

    goto :goto_8

    .line 441
    :cond_37
    return-void
.end method

.method private usedRows()I
    .registers 3

    .line 457
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->getChildCount()I

    move-result v0

    .line 458
    if-nez v0, :cond_8

    const/4 v0, 0x0

    goto :goto_10

    :cond_8
    iget v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->columns:I

    add-int/2addr v0, v1

    add-int/lit8 v0, v0, -0x1

    iget v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->columns:I

    div-int/2addr v0, v1

    :goto_10
    return v0
.end method


# virtual methods
.method contentHeight()I
    .registers 4

    .line 463
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->usedRows()I

    move-result v0

    .line 464
    if-nez v0, :cond_8

    const/4 v0, 0x0

    goto :goto_20

    :cond_8
    const/high16 v1, 0x42300000    # 44.0f

    invoke-direct {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->px(F)I

    move-result v1

    mul-int/2addr v1, v0

    add-int/lit8 v0, v0, -0x1

    const/high16 v2, 0x40800000    # 4.0f

    invoke-direct {p0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->px(F)I

    move-result v2

    mul-int/2addr v0, v2

    add-int/2addr v1, v0

    const/high16 v0, 0x41800000    # 16.0f

    invoke-direct {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->px(F)I

    move-result v0

    add-int/2addr v0, v1

    :goto_20
    return v0
.end method

.method public hasOverlappingRendering()Z
    .registers 2

    .line 504
    const/4 v0, 0x0

    return v0
.end method

.method synthetic lambda$onConfigurationChanged$0$com-android-systemui-samsung-quicksetting-shoal-ShoalCollapsedRow()V
    .registers 3

    .line 447
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->panel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    new-instance v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow$$ExternalSyntheticLambda0;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;)V

    invoke-virtual {v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->onMain(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$onConfigurationChanged$1$com-android-systemui-samsung-quicksetting-shoal-ShoalCollapsedRow()V
    .registers 3

    .line 448
    const/4 v0, 0x0

    :goto_1
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->tiles:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_17

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->tiles:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;

    invoke-virtual {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->restyle()V

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 449
    :cond_17
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->rebuild()V

    .line 450
    return-void
.end method

.method protected onConfigurationChanged(Landroid/content/res/Configuration;)V
    .registers 3

    .line 445
    invoke-super {p0, p1}, Landroid/view/ViewGroup;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 447
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->main:Landroid/os/Handler;

    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow$$ExternalSyntheticLambda1;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 451
    return-void
.end method

.method protected onLayout(ZIIII)V
    .registers 14

    .line 485
    iget p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->layoutGeneration:I

    const/4 p3, 0x1

    add-int/2addr p1, p3

    iput p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->layoutGeneration:I

    .line 486
    const/high16 p1, 0x41800000    # 16.0f

    invoke-direct {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->px(F)I

    move-result p1

    .line 487
    sub-int/2addr p4, p2

    mul-int/lit8 p2, p1, 0x2

    sub-int/2addr p4, p2

    const/4 p2, 0x0

    invoke-static {p2, p4}, Ljava/lang/Math;->max(II)I

    move-result p4

    .line 488
    iget p5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->columns:I

    const/high16 v0, 0x40800000    # 4.0f

    invoke-direct {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->px(F)I

    move-result v1

    invoke-static {p4, p5, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedTiles;->cells(III)[I

    move-result-object p4

    .line 489
    iget p5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->columns:I

    aget p5, p4, p5

    .line 490
    const/high16 v1, 0x42300000    # 44.0f

    invoke-direct {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->px(F)I

    move-result v1

    invoke-direct {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->px(F)I

    move-result v0

    .line 491
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->getLayoutDirection()I

    move-result v2

    if-ne v2, p3, :cond_37

    move v2, p3

    goto :goto_38

    :cond_37
    move v2, p2

    .line 492
    :goto_38
    nop

    :goto_39
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->getChildCount()I

    move-result v3

    if-ge p2, v3, :cond_7a

    .line 493
    invoke-virtual {p0, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    .line 494
    iget v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->columns:I

    rem-int v4, p2, v4

    iget v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->columns:I

    div-int v5, p2, v5

    .line 495
    if-eqz v2, :cond_52

    iget v6, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->columns:I

    sub-int/2addr v6, p3

    sub-int v4, v6, v4

    :cond_52
    aget v4, p4, v4

    add-int/2addr v4, p1

    .line 496
    invoke-virtual {v3}, Landroid/view/View;->getMeasuredWidth()I

    move-result v6

    sub-int v6, p5, v6

    div-int/lit8 v6, v6, 0x2

    add-int/2addr v4, v6

    .line 497
    add-int v6, v1, v0

    mul-int/2addr v5, v6

    invoke-virtual {v3}, Landroid/view/View;->getMeasuredHeight()I

    move-result v6

    sub-int v6, v1, v6

    div-int/lit8 v6, v6, 0x2

    add-int/2addr v5, v6

    .line 498
    invoke-virtual {v3}, Landroid/view/View;->getMeasuredWidth()I

    move-result v6

    add-int/2addr v6, v4

    invoke-virtual {v3}, Landroid/view/View;->getMeasuredHeight()I

    move-result v7

    add-int/2addr v7, v5

    invoke-virtual {v3, v4, v5, v6, v7}, Landroid/view/View;->layout(IIII)V

    .line 492
    add-int/lit8 p2, p2, 0x1

    goto :goto_39

    .line 500
    :cond_7a
    return-void
.end method

.method protected onMeasure(II)V
    .registers 13

    .line 469
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p1

    .line 470
    const/high16 v0, 0x42200000    # 40.0f

    invoke-direct {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->px(F)I

    move-result v0

    const/high16 v1, 0x40000000    # 2.0f

    invoke-static {v0, v1}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v0

    .line 471
    const/4 v1, 0x0

    :goto_11
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->getChildCount()I

    move-result v2

    if-ge v1, v2, :cond_32

    .line 472
    invoke-virtual {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 473
    invoke-virtual {v2, v0, v0}, Landroid/view/View;->measure(II)V

    .line 474
    instance-of v3, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;

    if-eqz v3, :cond_2f

    .line 475
    move-object v4, v2

    check-cast v4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v5, 0x1

    const/high16 v6, 0x7fc00000    # Float.NaN

    const/high16 v7, 0x7fc00000    # Float.NaN

    invoke-virtual/range {v4 .. v9}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->setShape(IFFFF)V

    .line 471
    :cond_2f
    add-int/lit8 v1, v1, 0x1

    goto :goto_11

    .line 478
    :cond_32
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->contentHeight()I

    move-result v0

    invoke-static {v0, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->resolveSize(II)I

    move-result p2

    invoke-virtual {p0, p1, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->setMeasuredDimension(II)V

    .line 479
    return-void
.end method

.method public onTilesChanged()V
    .registers 3

    .line 134
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->panel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    new-instance v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow$$ExternalSyntheticLambda3;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;)V

    invoke-virtual {v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->onMain(Ljava/lang/Runnable;)V

    .line 135
    return-void
.end method

.method public onVisibilityAggregated(Z)V
    .registers 3

    .line 425
    invoke-super {p0, p1}, Landroid/view/ViewGroup;->onVisibilityAggregated(Z)V

    .line 426
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->aggregatedVisible:Z

    if-ne v0, p1, :cond_8

    return-void

    .line 427
    :cond_8
    iput-boolean p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->aggregatedVisible:Z

    .line 428
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->panel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow$$ExternalSyntheticLambda2;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;)V

    invoke-virtual {p1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->onMain(Ljava/lang/Runnable;)V

    .line 429
    return-void
.end method

.method release()V
    .registers 6

    .line 104
    const-string v0, "ShoalQs"

    iget-boolean v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->started:Z

    if-nez v1, :cond_7

    return-void

    .line 105
    :cond_7
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->started:Z

    .line 107
    :try_start_a
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->host:Lcom/android/systemui/qs/QSHost;

    invoke-interface {v2, p0}, Lcom/android/systemui/qs/QSHost;->removeCallback(Lcom/android/systemui/qs/QSHost$Callback;)V
    :try_end_f
    .catchall {:try_start_a .. :try_end_f} :catchall_10

    .line 110
    goto :goto_16

    .line 108
    :catchall_10
    move-exception v2

    .line 109
    const-string v3, "collapsed: removeCallback"

    invoke-static {v0, v3, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 111
    :goto_16
    const/4 v2, 0x0

    invoke-direct {p0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->bindLayout(Landroid/content/ContentResolver;)V

    .line 112
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->forgetLayout()V

    .line 113
    move v2, v1

    :goto_1e
    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->tiles:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v2, v3, :cond_35

    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->tiles:Ljava/util/ArrayList;

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;

    const/4 v4, 0x1

    invoke-direct {p0, v3, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->drop(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;Z)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_1e

    .line 114
    :cond_35
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->tiles:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->clear()V

    .line 115
    iput-boolean v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->listening:Z

    .line 116
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->removeAllViews()V

    .line 117
    const-string v1, "collapsed: released"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 118
    return-void
.end method

.method restyle()V
    .registers 3

    .line 98
    const/4 v0, 0x0

    :goto_1
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->tiles:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_17

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->tiles:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;

    invoke-virtual {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->restyle()V

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 99
    :cond_17
    return-void
.end method

.method retireTiles()V
    .registers 3

    .line 202
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->forgetLayout()V

    .line 203
    const/4 v0, 0x0

    :goto_4
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->tiles:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_1a

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->tiles:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;

    invoke-virtual {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->retire()V

    add-int/lit8 v0, v0, 0x1

    goto :goto_4

    .line 204
    :cond_1a
    return-void
.end method

.method setExpansion(F)V
    .registers 3

    .line 288
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->expansion:F

    cmpl-float v0, p1, v0

    if-nez v0, :cond_7

    return-void

    .line 289
    :cond_7
    iput p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->expansion:F

    .line 290
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->apply()V

    .line 291
    return-void
.end method

.method setShade(F)V
    .registers 3

    .line 313
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->shade:F

    cmpl-float v0, p1, v0

    if-nez v0, :cond_7

    return-void

    .line 314
    :cond_7
    iput p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->shade:F

    .line 315
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->apply()V

    .line 316
    return-void
.end method

.method setShown(Z)V
    .registers 3

    .line 295
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->shown:Z

    if-ne p1, v0, :cond_5

    return-void

    .line 296
    :cond_5
    iput-boolean p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->shown:Z

    .line 297
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->apply()V

    .line 298
    return-void
.end method

.method start()V
    .registers 2

    .line 88
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->started:Z

    if-eqz v0, :cond_5

    return-void

    .line 89
    :cond_5
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->started:Z

    .line 90
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->host:Lcom/android/systemui/qs/QSHost;

    invoke-interface {v0, p0}, Lcom/android/systemui/qs/QSHost;->addCallback(Lcom/android/systemui/qs/QSHost$Callback;)V

    .line 91
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->rebuild()V

    .line 92
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->apply()V

    .line 93
    return-void
.end method

.method untranslatedTop()F
    .registers 3

    .line 414
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->getHeight()I

    move-result v0

    if-eqz v0, :cond_1e

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->isAttachedToWindow()Z

    move-result v0

    if-nez v0, :cond_d

    goto :goto_1e

    .line 415
    :cond_d
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->loc:[I

    invoke-virtual {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->getLocationOnScreen([I)V

    .line 416
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->loc:[I

    const/4 v1, 0x1

    aget v0, v0, v1

    int-to-float v0, v0

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->getTranslationY()F

    move-result v1

    sub-float/2addr v0, v1

    return v0

    .line 414
    :cond_1e
    :goto_1e
    const/high16 v0, 0x7fc00000    # Float.NaN

    return v0
.end method
