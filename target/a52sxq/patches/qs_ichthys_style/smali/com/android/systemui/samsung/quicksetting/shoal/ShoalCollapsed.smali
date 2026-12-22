.class public final Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsed;
.super Ljava/lang/Object;
.source "ShoalCollapsed.java"


# static fields
.field private static final TILE_CONTAINER_TAG:Ljava/lang/String; = "qqs_expand_anim"

.field private static sController:Lcom/android/systemui/qs/SecQuickQSPanelController;

.field private static sExpansionJob:Lkotlinx/coroutines/Job;

.field private static final sHidden:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field private static final sHiddenWas:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private static sListening:Z

.field private static sPanel:Lcom/android/systemui/qs/SecQuickQSPanel;

.field private static sRow:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;

.field private static sSavedSupplier:Lcom/android/systemui/qs/SecQuickQSPanelController$$ExternalSyntheticLambda0;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 48
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsed;->sHidden:Ljava/util/ArrayList;

    .line 49
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsed;->sHiddenWas:Ljava/util/ArrayList;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 52
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static attach(Lcom/android/systemui/qs/SecQuickQSPanelController;)V
    .registers 3

    .line 57
    :try_start_0
    sput-object p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsed;->sController:Lcom/android/systemui/qs/SecQuickQSPanelController;

    .line 58
    invoke-static {}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsed;->sync()V
    :try_end_5
    .catchall {:try_start_0 .. :try_end_5} :catchall_6

    .line 62
    goto :goto_11

    .line 59
    :catchall_6
    move-exception p0

    .line 60
    const-string v0, "ShoalQs"

    const-string v1, "collapsed attach failed, Samsung row stays"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 61
    invoke-static {}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsed;->uninstallQuietly()V

    .line 63
    :goto_11
    return-void
.end method

.method public static detach(Lcom/android/systemui/qs/SecQuickQSPanelController;)V
    .registers 3

    .line 68
    :try_start_0
    sget-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsed;->sController:Lcom/android/systemui/qs/SecQuickQSPanelController;

    if-eq p0, v0, :cond_5

    return-void

    .line 69
    :cond_5
    invoke-static {}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsed;->uninstall()V

    .line 70
    const/4 p0, 0x0

    sput-object p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsed;->sController:Lcom/android/systemui/qs/SecQuickQSPanelController;
    :try_end_b
    .catchall {:try_start_0 .. :try_end_b} :catchall_c

    .line 73
    goto :goto_14

    .line 71
    :catchall_c
    move-exception p0

    .line 72
    const-string v0, "ShoalQs"

    const-string v1, "collapsed detach failed"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 74
    :goto_14
    return-void
.end method

.method private static hideSamsungTiles(Landroid/view/ViewGroup;)I
    .registers 7

    .line 207
    nop

    .line 208
    const/4 v0, -0x1

    const/4 v1, 0x0

    move v2, v1

    :goto_4
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v3

    if-ge v2, v3, :cond_4a

    .line 209
    invoke-virtual {p0, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    .line 210
    sget-object v4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsed;->sRow:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;

    if-ne v3, v4, :cond_13

    goto :goto_47

    .line 211
    :cond_13
    if-gez v0, :cond_22

    const-string v4, "qqs_expand_anim"

    invoke-virtual {v3}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_22

    move v0, v2

    .line 212
    :cond_22
    sget-object v4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsed;->sHidden:Ljava/util/ArrayList;

    invoke-virtual {v4, v3}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_3c

    .line 213
    sget-object v4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsed;->sHidden:Ljava/util/ArrayList;

    invoke-virtual {v4, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 214
    sget-object v4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsed;->sHiddenWas:Ljava/util/ArrayList;

    invoke-virtual {v3}, Landroid/view/View;->getVisibility()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 216
    :cond_3c
    invoke-virtual {v3}, Landroid/view/View;->getVisibility()I

    move-result v4

    const/16 v5, 0x8

    if-eq v4, v5, :cond_47

    invoke-virtual {v3, v5}, Landroid/view/View;->setVisibility(I)V

    .line 208
    :cond_47
    :goto_47
    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    .line 218
    :cond_4a
    if-gez v0, :cond_4d

    goto :goto_4e

    :cond_4d
    move v1, v0

    :goto_4e
    return v1
.end method

.method private static install(Lcom/android/systemui/qs/SecQuickQSPanel;)V
    .registers 7

    .line 172
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;

    invoke-virtual {p0}, Lcom/android/systemui/qs/SecQuickQSPanel;->getContext()Landroid/content/Context;

    move-result-object v1

    sget-object v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalQs;->livePanel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    sget-object v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalQs;->liveHost:Lcom/android/systemui/qs/QSHost;

    invoke-direct {v0, v1, v2, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;-><init>(Landroid/content/Context;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;Lcom/android/systemui/qs/QSHost;)V

    .line 173
    sput-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsed;->sRow:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;

    .line 174
    sput-object p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsed;->sPanel:Lcom/android/systemui/qs/SecQuickQSPanel;

    .line 175
    invoke-static {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsed;->hideSamsungTiles(Landroid/view/ViewGroup;)I

    move-result v1

    .line 176
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    const/4 v4, -0x2

    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v0, v1, v2}, Lcom/android/systemui/qs/SecQuickQSPanel;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 178
    iget-object v2, p0, Lcom/android/systemui/qs/SecQuickQSPanel;->mMeasuredHeightSupplier:Lcom/android/systemui/qs/SecQuickQSPanelController$$ExternalSyntheticLambda0;

    sput-object v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsed;->sSavedSupplier:Lcom/android/systemui/qs/SecQuickQSPanelController$$ExternalSyntheticLambda0;

    .line 179
    const/4 v2, 0x0

    iput-object v2, p0, Lcom/android/systemui/qs/SecQuickQSPanel;->mMeasuredHeightSupplier:Lcom/android/systemui/qs/SecQuickQSPanelController$$ExternalSyntheticLambda0;

    .line 180
    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->start()V

    .line 181
    sget-boolean v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsed;->sListening:Z

    invoke-virtual {v0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->setShown(Z)V

    .line 182
    sget-object v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalQs;->livePanel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    .line 183
    invoke-virtual {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->shadeFraction()F

    move-result v3

    invoke-virtual {v0, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->setShade(F)V

    .line 184
    invoke-virtual {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->expansion()F

    move-result v3

    invoke-virtual {v0, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->setExpansion(F)V

    .line 189
    sget-object v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalQs;->liveScope:Lkotlinx/coroutines/CoroutineScope;

    sget-object v4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalQs;->liveAdapter:Lcom/android/systemui/samsung/quicksetting/SecQSPanelComposeAdapter;

    iget-object v4, v4, Lcom/android/systemui/samsung/quicksetting/SecQSPanelComposeAdapter;->expansionFraction:Lkotlinx/coroutines/flow/ReadonlyStateFlow;

    new-instance v5, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsed$$ExternalSyntheticLambda1;

    invoke-direct {v5, v2, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsed$$ExternalSyntheticLambda1;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;)V

    invoke-static {v3, v4, v5}, Lcom/android/systemui/util/kotlin/JavaAdapterKt;->collectFlow(Lkotlinx/coroutines/CoroutineScope;Lkotlinx/coroutines/flow/Flow;Ljava/util/function/Consumer;)Lkotlinx/coroutines/Job;

    move-result-object v0

    sput-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsed;->sExpansionJob:Lkotlinx/coroutines/Job;

    .line 196
    invoke-static {p0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedClock;->install(Lcom/android/systemui/qs/SecQuickQSPanel;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    .line 197
    invoke-virtual {p0}, Lcom/android/systemui/qs/SecQuickQSPanel;->requestLayout()V

    .line 198
    sget-object p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsed;->sHidden:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "collapsed: Shoal row in quick_qs_panel at "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", Samsung containers hidden="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "ShoalQs"

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 199
    return-void
.end method

.method static synthetic lambda$install$0(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;Ljava/lang/Object;)V
    .registers 4

    .line 190
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsed$$ExternalSyntheticLambda0;

    invoke-direct {v0, p1, p0, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsed$$ExternalSyntheticLambda0;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;Ljava/lang/Object;)V

    invoke-virtual {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->onMain(Ljava/lang/Runnable;)V

    return-void
.end method

.method static synthetic lambda$install$1(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;Ljava/lang/Object;)V
    .registers 4

    .line 191
    sget-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsed;->sRow:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;

    if-eq v0, p0, :cond_5

    return-void

    .line 192
    :cond_5
    invoke-virtual {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->syncExpansion()V

    .line 193
    sget-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalQs;->livePanel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    if-eq v0, p1, :cond_1b

    instance-of p1, p2, Ljava/lang/Number;

    if-eqz p1, :cond_17

    check-cast p2, Ljava/lang/Number;

    invoke-virtual {p2}, Ljava/lang/Number;->floatValue()F

    move-result p1

    goto :goto_18

    :cond_17
    const/4 p1, 0x0

    :goto_18
    invoke-virtual {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->setExpansion(F)V

    .line 194
    :cond_1b
    return-void
.end method

.method static onPanelChanged()V
    .registers 3

    .line 95
    :try_start_0
    invoke-static {}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsed;->uninstall()V

    .line 96
    invoke-static {}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsed;->sync()V
    :try_end_6
    .catchall {:try_start_0 .. :try_end_6} :catchall_7

    .line 100
    goto :goto_12

    .line 97
    :catchall_7
    move-exception v0

    .line 98
    const-string v1, "ShoalQs"

    const-string v2, "collapsed sync failed, Samsung row stays"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 99
    invoke-static {}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsed;->uninstallQuietly()V

    .line 101
    :goto_12
    return-void
.end method

.method private static panelOf(Lcom/android/systemui/qs/SecQuickQSPanelController;)Lcom/android/systemui/qs/SecQuickQSPanel;
    .registers 2

    .line 167
    invoke-virtual {p0}, Lcom/android/systemui/qs/SecQuickQSPanelController;->getView()Lcom/android/systemui/qs/SecQSPanel;

    move-result-object p0

    .line 168
    instance-of v0, p0, Lcom/android/systemui/qs/SecQuickQSPanel;

    if-eqz v0, :cond_b

    check-cast p0, Lcom/android/systemui/qs/SecQuickQSPanel;

    goto :goto_c

    :cond_b
    const/4 p0, 0x0

    :goto_c
    return-object p0
.end method

.method static restyle()V
    .registers 3

    .line 141
    :try_start_0
    sget-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsed;->sRow:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;

    if-eqz v0, :cond_9

    sget-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsed;->sRow:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->restyle()V

    .line 142
    :cond_9
    invoke-static {}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedClock;->restyle()V
    :try_end_c
    .catchall {:try_start_0 .. :try_end_c} :catchall_d

    .line 145
    goto :goto_15

    .line 143
    :catchall_d
    move-exception v0

    .line 144
    const-string v1, "ShoalQs"

    const-string v2, "collapsed restyle"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 146
    :goto_15
    return-void
.end method

.method static rowForMotion()Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;
    .registers 1

    .line 129
    sget-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsed;->sRow:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;

    return-object v0
.end method

.method static rowState()Ljava/lang/String;
    .registers 3

    .line 115
    sget-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsed;->sRow:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;

    .line 116
    if-nez v0, :cond_7

    const-string v0, "none"

    goto :goto_26

    :cond_7
    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->getAlpha()F

    move-result v1

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->getTranslationY()F

    move-result v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_26
    return-object v0
.end method

.method static rowTop()F
    .registers 1

    .line 132
    sget-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsed;->sRow:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;

    .line 133
    if-eqz v0, :cond_9

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->untranslatedTop()F

    move-result v0

    goto :goto_b

    :cond_9
    const/high16 v0, 0x7fc00000    # Float.NaN

    :goto_b
    return v0
.end method

.method static setExpansion(F)V
    .registers 3

    .line 107
    :try_start_0
    sget-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsed;->sRow:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;

    if-eqz v0, :cond_9

    sget-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsed;->sRow:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;

    invoke-virtual {v0, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->setExpansion(F)V
    :try_end_9
    .catchall {:try_start_0 .. :try_end_9} :catchall_a

    .line 110
    :cond_9
    goto :goto_12

    .line 108
    :catchall_a
    move-exception p0

    .line 109
    const-string v0, "ShoalQs"

    const-string v1, "collapsed setExpansion"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 111
    :goto_12
    return-void
.end method

.method public static setListening(Lcom/android/systemui/qs/SecQuickQSPanelController;Z)V
    .registers 3

    .line 79
    :try_start_0
    sget-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsed;->sController:Lcom/android/systemui/qs/SecQuickQSPanelController;

    if-eq p0, v0, :cond_5

    return-void

    .line 80
    :cond_5
    sput-boolean p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsed;->sListening:Z

    .line 81
    sget-object p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsed;->sRow:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;

    if-eqz p0, :cond_10

    sget-object p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsed;->sRow:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;

    invoke-virtual {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->setShown(Z)V

    .line 84
    :cond_10
    if-eqz p1, :cond_29

    sget-object p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsed;->sRow:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;

    if-eqz p0, :cond_29

    sget-object p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsed;->sPanel:Lcom/android/systemui/qs/SecQuickQSPanel;

    if-eqz p0, :cond_29

    sget-object p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsed;->sRow:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    sget-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsed;->sPanel:Lcom/android/systemui/qs/SecQuickQSPanel;

    if-ne p0, v0, :cond_29

    sget-object p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsed;->sPanel:Lcom/android/systemui/qs/SecQuickQSPanel;

    invoke-static {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsed;->hideSamsungTiles(Landroid/view/ViewGroup;)I

    .line 85
    :cond_29
    if-eqz p1, :cond_2e

    invoke-static {}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedClock;->rehide()V
    :try_end_2e
    .catchall {:try_start_0 .. :try_end_2e} :catchall_2f

    .line 88
    :cond_2e
    goto :goto_37

    .line 86
    :catchall_2f
    move-exception p0

    .line 87
    const-string p1, "ShoalQs"

    const-string v0, "collapsed setListening failed"

    invoke-static {p1, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 89
    :goto_37
    return-void
.end method

.method static setShade(F)V
    .registers 3

    .line 122
    :try_start_0
    sget-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsed;->sRow:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;

    if-eqz v0, :cond_9

    sget-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsed;->sRow:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;

    invoke-virtual {v0, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->setShade(F)V
    :try_end_9
    .catchall {:try_start_0 .. :try_end_9} :catchall_a

    .line 125
    :cond_9
    goto :goto_12

    .line 123
    :catchall_a
    move-exception p0

    .line 124
    const-string v0, "ShoalQs"

    const-string v1, "collapsed setShade"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 126
    :goto_12
    return-void
.end method

.method private static sync()V
    .registers 2

    .line 151
    sget-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsed;->sController:Lcom/android/systemui/qs/SecQuickQSPanelController;

    if-eqz v0, :cond_16

    sget-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalQs;->livePanel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    if-eqz v0, :cond_16

    sget-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalQs;->liveHost:Lcom/android/systemui/qs/QSHost;

    if-eqz v0, :cond_16

    sget-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalQs;->liveAdapter:Lcom/android/systemui/samsung/quicksetting/SecQSPanelComposeAdapter;

    if-eqz v0, :cond_16

    sget-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalQs;->liveScope:Lkotlinx/coroutines/CoroutineScope;

    if-eqz v0, :cond_16

    const/4 v0, 0x1

    goto :goto_17

    :cond_16
    const/4 v0, 0x0

    .line 153
    :goto_17
    if-eqz v0, :cond_20

    sget-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsed;->sController:Lcom/android/systemui/qs/SecQuickQSPanelController;

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsed;->panelOf(Lcom/android/systemui/qs/SecQuickQSPanelController;)Lcom/android/systemui/qs/SecQuickQSPanel;

    move-result-object v0

    goto :goto_21

    :cond_20
    const/4 v0, 0x0

    .line 154
    :goto_21
    if-nez v0, :cond_27

    .line 155
    invoke-static {}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsed;->uninstall()V

    .line 156
    return-void

    .line 158
    :cond_27
    sget-object v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsed;->sRow:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;

    if-eqz v1, :cond_3b

    sget-object v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsed;->sPanel:Lcom/android/systemui/qs/SecQuickQSPanel;

    if-ne v1, v0, :cond_3b

    sget-object v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsed;->sRow:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;

    invoke-virtual {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    if-ne v1, v0, :cond_3b

    .line 159
    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsed;->hideSamsungTiles(Landroid/view/ViewGroup;)I

    .line 160
    return-void

    .line 162
    :cond_3b
    invoke-static {}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsed;->uninstall()V

    .line 163
    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsed;->install(Lcom/android/systemui/qs/SecQuickQSPanel;)V

    .line 164
    return-void
.end method

.method private static uninstall()V
    .registers 7

    .line 222
    sget-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsed;->sRow:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;

    if-nez v0, :cond_14

    sget-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsed;->sHidden:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_14

    sget-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsed;->sPanel:Lcom/android/systemui/qs/SecQuickQSPanel;

    if-nez v0, :cond_14

    .line 223
    invoke-static {}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedClock;->uninstall()V

    .line 224
    return-void

    .line 226
    :cond_14
    sget-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsed;->sExpansionJob:Lkotlinx/coroutines/Job;

    .line 227
    const/4 v1, 0x0

    sput-object v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsed;->sExpansionJob:Lkotlinx/coroutines/Job;

    .line 228
    const-string v2, "ShoalQs"

    if-eqz v0, :cond_27

    .line 230
    :try_start_1d
    invoke-interface {v0, v1}, Lkotlinx/coroutines/Job;->cancel(Ljava/util/concurrent/CancellationException;)V
    :try_end_20
    .catchall {:try_start_1d .. :try_end_20} :catchall_21

    .line 233
    goto :goto_27

    .line 231
    :catchall_21
    move-exception v0

    .line 232
    const-string v3, "collapsed: job cancel"

    invoke-static {v2, v3, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 235
    :cond_27
    :goto_27
    invoke-static {}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedClock;->uninstall()V

    .line 236
    sget-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsed;->sRow:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;

    .line 237
    sget-object v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsed;->sPanel:Lcom/android/systemui/qs/SecQuickQSPanel;

    .line 238
    sput-object v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsed;->sRow:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;

    .line 239
    sput-object v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsed;->sPanel:Lcom/android/systemui/qs/SecQuickQSPanel;

    .line 240
    if-eqz v0, :cond_42

    .line 241
    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->release()V

    .line 242
    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->getParent()Landroid/view/ViewParent;

    move-result-object v4

    check-cast v4, Landroid/view/ViewGroup;

    .line 243
    if-eqz v4, :cond_42

    invoke-virtual {v4, v0}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 245
    :cond_42
    const/4 v0, 0x0

    :goto_43
    sget-object v4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsed;->sHidden:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-ge v0, v4, :cond_6d

    .line 246
    sget-object v4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsed;->sHidden:Ljava/util/ArrayList;

    invoke-virtual {v4, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/view/View;

    .line 247
    invoke-virtual {v4}, Landroid/view/View;->getVisibility()I

    move-result v5

    const/16 v6, 0x8

    if-ne v5, v6, :cond_6a

    sget-object v5, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsed;->sHiddenWas:Ljava/util/ArrayList;

    invoke-virtual {v5, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/view/View;->setVisibility(I)V

    .line 245
    :cond_6a
    add-int/lit8 v0, v0, 0x1

    goto :goto_43

    .line 249
    :cond_6d
    sget-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsed;->sHidden:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 250
    sget-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsed;->sHiddenWas:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 251
    if-eqz v3, :cond_84

    .line 252
    iget-object v0, v3, Lcom/android/systemui/qs/SecQuickQSPanel;->mMeasuredHeightSupplier:Lcom/android/systemui/qs/SecQuickQSPanelController$$ExternalSyntheticLambda0;

    if-nez v0, :cond_81

    sget-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsed;->sSavedSupplier:Lcom/android/systemui/qs/SecQuickQSPanelController$$ExternalSyntheticLambda0;

    iput-object v0, v3, Lcom/android/systemui/qs/SecQuickQSPanel;->mMeasuredHeightSupplier:Lcom/android/systemui/qs/SecQuickQSPanelController$$ExternalSyntheticLambda0;

    .line 253
    :cond_81
    invoke-virtual {v3}, Lcom/android/systemui/qs/SecQuickQSPanel;->requestLayout()V

    .line 255
    :cond_84
    sput-object v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsed;->sSavedSupplier:Lcom/android/systemui/qs/SecQuickQSPanelController$$ExternalSyntheticLambda0;

    .line 256
    const-string v0, "collapsed: Samsung row restored"

    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 257
    return-void
.end method

.method private static uninstallQuietly()V
    .registers 1

    .line 261
    :try_start_0
    invoke-static {}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsed;->uninstall()V
    :try_end_3
    .catchall {:try_start_0 .. :try_end_3} :catchall_4

    .line 263
    goto :goto_5

    .line 262
    :catchall_4
    move-exception v0

    .line 264
    :goto_5
    return-void
.end method
