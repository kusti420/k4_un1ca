.class final Lcom/android/systemui/volume/oneui/VolumeDialogViewModel;
.super Ljava/lang/Object;
.source "VolumeDialogViewModel.java"


# instance fields
.field private final context:Landroid/content/Context;

.field private dialogTitle:Ljava/lang/String;

.field private final slidersInteractor:Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor;

.field private final stateInteractor:Lcom/android/systemui/volume/oneui/VolumeDialogStateInteractor;

.field private final touchableBoundsViews:Ljava/util/LinkedHashSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedHashSet<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field private final visibilityInteractor:Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor;


# direct methods
.method constructor <init>(Landroid/content/Context;Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor;Lcom/android/systemui/volume/oneui/VolumeDialogStateInteractor;Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor;)V
    .registers 6

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 21
    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    iput-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogViewModel;->touchableBoundsViews:Ljava/util/LinkedHashSet;

    .line 22
    const-string v0, ""

    iput-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogViewModel;->dialogTitle:Ljava/lang/String;

    .line 26
    iput-object p1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogViewModel;->context:Landroid/content/Context;

    .line 27
    iput-object p2, p0, Lcom/android/systemui/volume/oneui/VolumeDialogViewModel;->visibilityInteractor:Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor;

    .line 28
    iput-object p3, p0, Lcom/android/systemui/volume/oneui/VolumeDialogViewModel;->stateInteractor:Lcom/android/systemui/volume/oneui/VolumeDialogStateInteractor;

    .line 29
    iput-object p4, p0, Lcom/android/systemui/volume/oneui/VolumeDialogViewModel;->slidersInteractor:Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor;

    .line 30
    return-void
.end method

.method static synthetic lambda$observeTitle$1(Ljava/lang/Runnable;Lcom/android/systemui/volume/oneui/VolumeDialogStateModel;)V
    .registers 2

    .line 47
    invoke-static {p0}, Lcom/android/systemui/volume/oneui/OneUiVolume;->safe(Ljava/lang/Runnable;)V

    return-void
.end method

.method static synthetic lambda$observeTitle$2(Ljava/lang/Runnable;Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor$VolumeDialogSlidersModel;)V
    .registers 2

    .line 48
    invoke-static {p0}, Lcom/android/systemui/volume/oneui/OneUiVolume;->safe(Ljava/lang/Runnable;)V

    return-void
.end method

.method static streamLabel(Landroid/content/Context;Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;)Ljava/lang/String;
    .registers 4

    .line 59
    const-string v0, ""

    iget-object v1, p1, Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;->remoteLabel:Ljava/lang/String;

    if-eqz v1, :cond_9

    iget-object p0, p1, Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;->remoteLabel:Ljava/lang/String;

    return-object p0

    .line 61
    :cond_9
    :try_start_9
    iget v1, p1, Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;->name:I

    if-lez v1, :cond_17

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    iget p1, p1, Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;->name:I

    invoke-virtual {p0, p1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0
    :try_end_17
    .catch Ljava/lang/RuntimeException; {:try_start_9 .. :try_end_17} :catch_18

    :cond_17
    return-object v0

    .line 62
    :catch_18
    move-exception p0

    .line 63
    return-object v0
.end method

.method static titleFor(Landroid/content/Context;Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;)Ljava/lang/String;
    .registers 6

    .line 52
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "string"

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    const-string v3, "volume_dialog_title"

    invoke-virtual {v0, v3, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 53
    invoke-static {p0, p1}, Lcom/android/systemui/volume/oneui/VolumeDialogViewModel;->streamLabel(Landroid/content/Context;Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;)Ljava/lang/String;

    move-result-object p1

    .line 54
    if-eqz v0, :cond_1e

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    :cond_1e
    return-object p1
.end method


# virtual methods
.method varargs addTouchableBounds(Lcom/android/systemui/volume/oneui/DialogScope;[Landroid/view/View;)V
    .registers 7

    .line 79
    array-length v0, p2

    const/4 v1, 0x0

    :goto_2
    if-ge v1, v0, :cond_e

    aget-object v2, p2, v1

    iget-object v3, p0, Lcom/android/systemui/volume/oneui/VolumeDialogViewModel;->touchableBoundsViews:Ljava/util/LinkedHashSet;

    invoke-virtual {v3, v2}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 80
    :cond_e
    new-instance v0, Lcom/android/systemui/volume/oneui/VolumeDialogViewModel$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0, p2}, Lcom/android/systemui/volume/oneui/VolumeDialogViewModel$$ExternalSyntheticLambda3;-><init>(Lcom/android/systemui/volume/oneui/VolumeDialogViewModel;[Landroid/view/View;)V

    invoke-virtual {p1, v0}, Lcom/android/systemui/volume/oneui/DialogScope;->add(Ljava/lang/Runnable;)V

    .line 83
    return-void
.end method

.method dialogTitle()Ljava/lang/String;
    .registers 2

    .line 33
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogViewModel;->dialogTitle:Ljava/lang/String;

    return-object v0
.end method

.method fillTouchableBounds(Ljava/lang/Object;)V
    .registers 6

    .line 68
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogViewModel;->touchableBoundsViews:Ljava/util/LinkedHashSet;

    invoke-virtual {v0}, Ljava/util/LinkedHashSet;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_29

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    .line 69
    new-instance v2, Landroid/graphics/Rect;

    invoke-direct {v2}, Landroid/graphics/Rect;-><init>()V

    .line 70
    invoke-static {p1}, Lcom/android/systemui/volume/oneui/Hidden;->setTouchableInsetsRegion(Ljava/lang/Object;)V

    .line 71
    invoke-static {v1, v2}, Lcom/android/systemui/volume/oneui/Hidden;->getBoundsInWindow(Landroid/view/View;Landroid/graphics/Rect;)V

    .line 72
    invoke-static {p1}, Lcom/android/systemui/volume/oneui/Hidden;->touchableRegion(Ljava/lang/Object;)Landroid/graphics/Region;

    move-result-object v1

    .line 73
    if-eqz v1, :cond_28

    sget-object v3, Landroid/graphics/Region$Op;->UNION:Landroid/graphics/Region$Op;

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Region;->op(Landroid/graphics/Rect;Landroid/graphics/Region$Op;)Z

    .line 74
    :cond_28
    goto :goto_6

    .line 75
    :cond_29
    return-void
.end method

.method synthetic lambda$addTouchableBounds$0$com-android-systemui-volume-oneui-VolumeDialogViewModel([Landroid/view/View;)V
    .registers 6

    .line 81
    array-length v0, p1

    const/4 v1, 0x0

    :goto_2
    if-ge v1, v0, :cond_e

    aget-object v2, p1, v1

    iget-object v3, p0, Lcom/android/systemui/volume/oneui/VolumeDialogViewModel;->touchableBoundsViews:Ljava/util/LinkedHashSet;

    invoke-virtual {v3, v2}, Ljava/util/LinkedHashSet;->remove(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 82
    :cond_e
    return-void
.end method

.method synthetic lambda$observeTitle$0$com-android-systemui-volume-oneui-VolumeDialogViewModel(Ljava/util/function/Consumer;)V
    .registers 4

    .line 39
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogViewModel;->slidersInteractor:Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor;

    invoke-virtual {v0}, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor;->value()Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor$VolumeDialogSlidersModel;

    move-result-object v0

    .line 40
    if-nez v0, :cond_9

    return-void

    .line 41
    :cond_9
    iget-object v1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogViewModel;->stateInteractor:Lcom/android/systemui/volume/oneui/VolumeDialogStateInteractor;

    invoke-virtual {v1}, Lcom/android/systemui/volume/oneui/VolumeDialogStateInteractor;->value()Lcom/android/systemui/volume/oneui/VolumeDialogStateModel;

    move-result-object v1

    iget-object v1, v1, Lcom/android/systemui/volume/oneui/VolumeDialogStateModel;->streamModels:Ljava/util/Map;

    iget-object v0, v0, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor$VolumeDialogSlidersModel;->slider:Lcom/android/systemui/volume/oneui/VolumeDialogSliderType;

    iget v0, v0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderType;->audioStream:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;

    .line 42
    if-nez v0, :cond_24

    const-string v0, ""

    goto :goto_2a

    :cond_24
    iget-object v1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogViewModel;->context:Landroid/content/Context;

    invoke-static {v1, v0}, Lcom/android/systemui/volume/oneui/VolumeDialogViewModel;->titleFor(Landroid/content/Context;Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;)Ljava/lang/String;

    move-result-object v0

    .line 43
    :goto_2a
    iget-object v1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogViewModel;->dialogTitle:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_33

    return-void

    .line 44
    :cond_33
    iput-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogViewModel;->dialogTitle:Ljava/lang/String;

    .line 45
    invoke-interface {p1, v0}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    .line 46
    return-void
.end method

.method observeTitle(Lcom/android/systemui/volume/oneui/DialogScope;Ljava/util/function/Consumer;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/systemui/volume/oneui/DialogScope;",
            "Ljava/util/function/Consumer<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 38
    new-instance v0, Lcom/android/systemui/volume/oneui/VolumeDialogViewModel$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, p2}, Lcom/android/systemui/volume/oneui/VolumeDialogViewModel$$ExternalSyntheticLambda0;-><init>(Lcom/android/systemui/volume/oneui/VolumeDialogViewModel;Ljava/util/function/Consumer;)V

    .line 47
    iget-object p2, p0, Lcom/android/systemui/volume/oneui/VolumeDialogViewModel;->stateInteractor:Lcom/android/systemui/volume/oneui/VolumeDialogStateInteractor;

    new-instance v1, Lcom/android/systemui/volume/oneui/VolumeDialogViewModel$$ExternalSyntheticLambda1;

    invoke-direct {v1, v0}, Lcom/android/systemui/volume/oneui/VolumeDialogViewModel$$ExternalSyntheticLambda1;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {p2, v1}, Lcom/android/systemui/volume/oneui/VolumeDialogStateInteractor;->observe(Lcom/android/systemui/volume/oneui/VolumeDialogStateInteractor$Listener;)Ljava/lang/Runnable;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/android/systemui/volume/oneui/DialogScope;->add(Ljava/lang/Runnable;)V

    .line 48
    iget-object p2, p0, Lcom/android/systemui/volume/oneui/VolumeDialogViewModel;->slidersInteractor:Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor;

    new-instance v1, Lcom/android/systemui/volume/oneui/VolumeDialogViewModel$$ExternalSyntheticLambda2;

    invoke-direct {v1, v0}, Lcom/android/systemui/volume/oneui/VolumeDialogViewModel$$ExternalSyntheticLambda2;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {p2, v1}, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor;->observe(Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor$Listener;)Ljava/lang/Runnable;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/android/systemui/volume/oneui/DialogScope;->add(Ljava/lang/Runnable;)V

    .line 49
    return-void
.end method

.method onHover(Z)V
    .registers 3

    .line 86
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogViewModel;->stateInteractor:Lcom/android/systemui/volume/oneui/VolumeDialogStateInteractor;

    invoke-virtual {v0, p1}, Lcom/android/systemui/volume/oneui/VolumeDialogStateInteractor;->setHovering(Z)V

    .line 87
    invoke-virtual {p0}, Lcom/android/systemui/volume/oneui/VolumeDialogViewModel;->resetDialogTimeout()V

    .line 88
    return-void
.end method

.method resetDialogTimeout()V
    .registers 2

    .line 91
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogViewModel;->visibilityInteractor:Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor;

    invoke-virtual {v0}, Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor;->resetDismissTimeout()V

    .line 92
    return-void
.end method
