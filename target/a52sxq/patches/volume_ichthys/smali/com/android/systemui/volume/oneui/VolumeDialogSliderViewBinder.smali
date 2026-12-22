.class final Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewBinder;
.super Ljava/lang/Object;
.source "VolumeDialogSliderViewBinder.java"


# direct methods
.method static bridge synthetic -$$Nest$smsetTranslation([Landroid/view/View;F)V
    .registers 2

    invoke-static {p0, p1}, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewBinder;->setTranslation([Landroid/view/View;F)V

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static bindSlider(Lcom/android/systemui/volume/oneui/DialogScope;Lcom/android/systemui/volume/oneui/VolumeDialogSliderType;Landroid/view/View;Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;Landroid/view/View;[Landroid/view/View;)V
    .registers 14

    .line 26
    invoke-static {}, Lcom/android/systemui/volume/oneui/OneUiVolume;->stateInteractor()Lcom/android/systemui/volume/oneui/VolumeDialogStateInteractor;

    move-result-object v5

    .line 27
    invoke-static {}, Lcom/android/systemui/volume/oneui/OneUiVolume;->visibilityInteractor()Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor;

    move-result-object v6

    .line 28
    new-instance v4, Lcom/android/systemui/volume/oneui/VolumeDialogSliderInteractor;

    .line 29
    invoke-static {}, Lcom/android/systemui/volume/oneui/OneUiVolume;->controller()Lcom/android/systemui/plugins/VolumeDialogController;

    move-result-object p2

    invoke-direct {v4, p1, p2, v5}, Lcom/android/systemui/volume/oneui/VolumeDialogSliderInteractor;-><init>(Lcom/android/systemui/volume/oneui/VolumeDialogSliderType;Lcom/android/systemui/plugins/VolumeDialogController;Lcom/android/systemui/volume/oneui/VolumeDialogStateInteractor;)V

    .line 30
    new-instance v0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel;

    invoke-virtual {p3}, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->getContext()Landroid/content/Context;

    move-result-object v1

    .line 31
    invoke-static {}, Lcom/android/systemui/volume/oneui/OneUiVolume;->callbacksInteractor()Lcom/android/systemui/volume/oneui/VolumeDialogCallbacksInteractor;

    move-result-object v7

    move-object v2, p0

    move-object v3, p1

    invoke-direct/range {v0 .. v7}, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel;-><init>(Landroid/content/Context;Lcom/android/systemui/volume/oneui/DialogScope;Lcom/android/systemui/volume/oneui/VolumeDialogSliderType;Lcom/android/systemui/volume/oneui/VolumeDialogSliderInteractor;Lcom/android/systemui/volume/oneui/VolumeDialogStateInteractor;Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor;Lcom/android/systemui/volume/oneui/VolumeDialogCallbacksInteractor;)V

    .line 34
    new-instance p0, Lcom/android/systemui/volume/oneui/Springs$DynSpring;

    new-instance p1, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewBinder$$ExternalSyntheticLambda0;

    invoke-direct {p1, p5}, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewBinder$$ExternalSyntheticLambda0;-><init>([Landroid/view/View;)V

    const/4 p2, 0x0

    const/high16 v1, 0x44480000    # 800.0f

    const v3, 0x3f19999a    # 0.6f

    invoke-direct {p0, p2, v1, v3, p1}, Lcom/android/systemui/volume/oneui/Springs$DynSpring;-><init>(FFFLcom/android/systemui/volume/oneui/Springs$Setter;)V

    .line 36
    invoke-virtual {p3}, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->getContext()Landroid/content/Context;

    move-result-object p1

    const/high16 v1, 0x42600000    # 56.0f

    invoke-static {p1, v1}, Lcom/android/systemui/volume/oneui/VolumeDialogLayout;->dimen(Landroid/content/Context;F)I

    move-result p1

    int-to-float p1, p1

    .line 38
    new-instance v1, Landroid/view/animation/PathInterpolator;

    const v3, 0x3e4ccccd    # 0.2f

    const/high16 v4, 0x3f800000    # 1.0f

    const v5, 0x3e19999a    # 0.15f

    invoke-direct {v1, v5, p2, v3, v4}, Landroid/view/animation/PathInterpolator;-><init>(FFFF)V

    .line 39
    new-instance p2, Lcom/android/systemui/volume/oneui/VolumeDialogOverscrollViewModel;

    .line 40
    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v3, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewBinder$$ExternalSyntheticLambda1;

    invoke-direct {v3, v1}, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewBinder$$ExternalSyntheticLambda1;-><init>(Landroid/view/animation/PathInterpolator;)V

    new-instance v1, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewBinder$1;

    invoke-direct {v1, p0, p5}, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewBinder$1;-><init>(Lcom/android/systemui/volume/oneui/Springs$DynSpring;[Landroid/view/View;)V

    invoke-direct {p2, p1, v3, v1}, Lcom/android/systemui/volume/oneui/VolumeDialogOverscrollViewModel;-><init>(FLcom/android/systemui/volume/oneui/VolumeDialogOverscrollViewModel$Curve;Lcom/android/systemui/volume/oneui/VolumeDialogOverscrollViewModel$Sink;)V

    .line 53
    iput-object p2, v0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel;->overscroll:Lcom/android/systemui/volume/oneui/VolumeDialogOverscrollViewModel;

    .line 54
    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance p1, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewBinder$$ExternalSyntheticLambda2;

    invoke-direct {p1, p0}, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewBinder$$ExternalSyntheticLambda2;-><init>(Lcom/android/systemui/volume/oneui/Springs$DynSpring;)V

    invoke-virtual {v2, p1}, Lcom/android/systemui/volume/oneui/DialogScope;->add(Ljava/lang/Runnable;)V

    .line 57
    invoke-virtual {p3}, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->reset()V

    .line 58
    invoke-virtual {p3, p4}, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->setSquishHost(Landroid/view/View;)V

    .line 59
    const/4 p0, 0x0

    invoke-virtual {p3, p0}, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->setPanelOnLeft(Z)V

    .line 60
    new-instance p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewBinder$2;

    invoke-direct {p0, v0, p2, v6}, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewBinder$2;-><init>(Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel;Lcom/android/systemui/volume/oneui/VolumeDialogOverscrollViewModel;Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor;)V

    invoke-virtual {p3, p0}, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->setCallbacks(Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$Callbacks;)V

    .line 100
    new-instance p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewBinder$$ExternalSyntheticLambda3;

    invoke-direct {p0, p3}, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewBinder$$ExternalSyntheticLambda3;-><init>(Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;)V

    invoke-virtual {v2, p0}, Lcom/android/systemui/volume/oneui/DialogScope;->add(Ljava/lang/Runnable;)V

    .line 101
    new-instance p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewBinder$$ExternalSyntheticLambda4;

    invoke-direct {p0, p3}, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewBinder$$ExternalSyntheticLambda4;-><init>(Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;)V

    invoke-static {p0}, Lcom/android/systemui/volume/oneui/OneUiExpandState;->observe(Lcom/android/systemui/volume/oneui/OneUiExpandState$Listener;)Ljava/lang/Runnable;

    move-result-object p0

    invoke-virtual {v2, p0}, Lcom/android/systemui/volume/oneui/DialogScope;->add(Ljava/lang/Runnable;)V

    .line 102
    new-instance p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewBinder$$ExternalSyntheticLambda5;

    invoke-direct {p0, p3}, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewBinder$$ExternalSyntheticLambda5;-><init>(Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;)V

    invoke-virtual {v0, p0}, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel;->observe(Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel$Listener;)Ljava/lang/Runnable;

    move-result-object p0

    invoke-virtual {v2, p0}, Lcom/android/systemui/volume/oneui/DialogScope;->add(Ljava/lang/Runnable;)V

    .line 103
    return-void
.end method

.method static synthetic lambda$bindSlider$0([Landroid/view/View;F)V
    .registers 2

    .line 35
    invoke-static {p0, p1}, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewBinder;->setTranslation([Landroid/view/View;F)V

    return-void
.end method

.method static synthetic lambda$bindSlider$1(Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;)V
    .registers 2

    .line 100
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->setCallbacks(Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$Callbacks;)V

    return-void
.end method

.method static synthetic lambda$bindSlider$2(Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;Z)V
    .registers 3

    .line 101
    new-instance v0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewBinder$$ExternalSyntheticLambda7;

    invoke-direct {v0, p0, p1}, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewBinder$$ExternalSyntheticLambda7;-><init>(Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;Z)V

    invoke-static {v0}, Lcom/android/systemui/volume/oneui/OneUiVolume;->safe(Ljava/lang/Runnable;)V

    return-void
.end method

.method static synthetic lambda$bindSlider$3(Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;Z)V
    .registers 2

    .line 101
    invoke-virtual {p0, p1}, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->setExpanded(Z)V

    return-void
.end method

.method static synthetic lambda$bindSlider$4(Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;Lcom/android/systemui/volume/oneui/VolumeDialogSliderStateModel;)V
    .registers 3

    .line 102
    new-instance v0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewBinder$$ExternalSyntheticLambda6;

    invoke-direct {v0, p0, p1}, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewBinder$$ExternalSyntheticLambda6;-><init>(Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;Lcom/android/systemui/volume/oneui/VolumeDialogSliderStateModel;)V

    invoke-static {v0}, Lcom/android/systemui/volume/oneui/OneUiVolume;->safe(Ljava/lang/Runnable;)V

    return-void
.end method

.method static synthetic lambda$bindSlider$5(Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;Lcom/android/systemui/volume/oneui/VolumeDialogSliderStateModel;)V
    .registers 2

    .line 102
    invoke-virtual {p0, p1}, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;->setState(Lcom/android/systemui/volume/oneui/VolumeDialogSliderStateModel;)V

    return-void
.end method

.method private static setTranslation([Landroid/view/View;F)V
    .registers 5

    .line 106
    array-length v0, p0

    const/4 v1, 0x0

    :goto_2
    if-ge v1, v0, :cond_c

    aget-object v2, p0, v1

    invoke-virtual {v2, p1}, Landroid/view/View;->setTranslationY(F)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 107
    :cond_c
    return-void
.end method
