.class final Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder;
.super Ljava/lang/Object;
.source "VolumeDialogViewBinder.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder$Accessibility;
    }
.end annotation


# static fields
.field private static final ANIMATION_MINIMUM_VISIBLE_CHANGE:F = 0.01f

.field private static final FRACTION_HIDE:F = 0.0f

.field private static final FRACTION_SHOW:F = 1.0f

.field private static final ONEUI_HIDE_DURATION_MS:J = 0x15eL

.field private static final ONEUI_SHOW_DAMPING_RATIO:F = 0.7f

.field private static final ONEUI_SHOW_STIFFNESS:F = 150.0f


# instance fields
.field private animating:Z

.field private animation:Lcom/android/systemui/volume/oneui/Springs$DynSpring;

.field private final dialog:Lcom/android/systemui/volume/oneui/VolumeDialog;

.field private lastModel:Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor$Model;

.field private final root:Lcom/android/systemui/volume/oneui/VolumeDialogLayout;

.field private final scope:Lcom/android/systemui/volume/oneui/DialogScope;

.field private final visibilityInteractor:Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor;


# direct methods
.method public static synthetic $r8$lambda$Obnqc2Oc3ehMHL-Kwvdbf_vjEbo(Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder;)V
    .registers 1

    invoke-direct {p0}, Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder;->collect()V

    return-void
.end method

.method public static synthetic $r8$lambda$mV8twYeNdGwiARJpQQDrfM4kuBQ(Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder;F)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder;->applyAnimationProgress(F)V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetdialog(Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder;)Lcom/android/systemui/volume/oneui/VolumeDialog;
    .registers 1

    iget-object p0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder;->dialog:Lcom/android/systemui/volume/oneui/VolumeDialog;

    return-object p0
.end method

.method constructor <init>(Lcom/android/systemui/volume/oneui/DialogScope;Lcom/android/systemui/volume/oneui/VolumeDialog;Lcom/android/systemui/volume/oneui/VolumeDialogLayout;Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor;)V
    .registers 5

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 43
    iput-object p1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder;->scope:Lcom/android/systemui/volume/oneui/DialogScope;

    .line 44
    iput-object p2, p0, Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder;->dialog:Lcom/android/systemui/volume/oneui/VolumeDialog;

    .line 45
    iput-object p3, p0, Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder;->root:Lcom/android/systemui/volume/oneui/VolumeDialogLayout;

    .line 46
    iput-object p4, p0, Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder;->visibilityInteractor:Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor;

    .line 47
    return-void
.end method

.method private animateVisibility()V
    .registers 6

    .line 93
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder;->applyAnimationProgress(F)V

    .line 95
    new-instance v1, Lcom/android/systemui/volume/oneui/Springs$DynSpring;

    new-instance v2, Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder$$ExternalSyntheticLambda14;

    invoke-direct {v2, p0}, Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder$$ExternalSyntheticLambda14;-><init>(Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder;)V

    const/high16 v3, 0x43160000    # 150.0f

    const v4, 0x3f333333    # 0.7f

    invoke-direct {v1, v0, v3, v4, v2}, Lcom/android/systemui/volume/oneui/Springs$DynSpring;-><init>(FFFLcom/android/systemui/volume/oneui/Springs$Setter;)V

    .line 96
    const v0, 0x3c23d70a    # 0.01f

    invoke-virtual {v1, v0}, Lcom/android/systemui/volume/oneui/Springs$DynSpring;->setMinimumVisibleChange(F)Lcom/android/systemui/volume/oneui/Springs$DynSpring;

    move-result-object v0

    iput-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder;->animation:Lcom/android/systemui/volume/oneui/Springs$DynSpring;

    .line 97
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder;->scope:Lcom/android/systemui/volume/oneui/DialogScope;

    new-instance v1, Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder$$ExternalSyntheticLambda15;

    invoke-direct {v1, p0}, Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder$$ExternalSyntheticLambda15;-><init>(Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder;)V

    invoke-virtual {v0, v1}, Lcom/android/systemui/volume/oneui/DialogScope;->add(Ljava/lang/Runnable;)V

    .line 98
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder;->scope:Lcom/android/systemui/volume/oneui/DialogScope;

    iget-object v1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder;->visibilityInteractor:Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor;

    new-instance v2, Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder$$ExternalSyntheticLambda16;

    invoke-direct {v2, p0}, Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder$$ExternalSyntheticLambda16;-><init>(Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder;)V

    invoke-virtual {v1, v2}, Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor;->observe(Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor$Listener;)Ljava/lang/Runnable;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/systemui/volume/oneui/DialogScope;->add(Ljava/lang/Runnable;)V

    .line 99
    return-void
.end method

.method private applyAnimationProgress(F)V
    .registers 4

    .line 162
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder;->root:Lcom/android/systemui/volume/oneui/VolumeDialogLayout;

    invoke-static {p1}, Lcom/android/systemui/volume/oneui/OneUiSliderMath;->slideAlpha(F)F

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/systemui/volume/oneui/VolumeDialogLayout;->setAlpha(F)V

    .line 163
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder;->root:Lcom/android/systemui/volume/oneui/VolumeDialogLayout;

    iget-object v1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder;->root:Lcom/android/systemui/volume/oneui/VolumeDialogLayout;

    invoke-virtual {v1}, Lcom/android/systemui/volume/oneui/VolumeDialogLayout;->getWidth()I

    move-result v1

    invoke-static {v1, p1}, Lcom/android/systemui/volume/oneui/OneUiSliderMath;->slideTranslation(IF)I

    move-result p1

    int-to-float p1, p1

    invoke-virtual {v0, p1}, Lcom/android/systemui/volume/oneui/VolumeDialogLayout;->setTranslationX(F)V

    .line 164
    return-void
.end method

.method private collect()V
    .registers 6

    .line 103
    iget-boolean v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder;->animating:Z

    if-nez v0, :cond_93

    iget-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder;->scope:Lcom/android/systemui/volume/oneui/DialogScope;

    invoke-virtual {v0}, Lcom/android/systemui/volume/oneui/DialogScope;->isActive()Z

    move-result v0

    if-nez v0, :cond_e

    goto/16 :goto_93

    .line 104
    :cond_e
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder;->visibilityInteractor:Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor;

    invoke-virtual {v0}, Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor;->value()Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor$Model;

    move-result-object v0

    .line 105
    iget-object v1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder;->lastModel:Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor$Model;

    if-ne v0, v1, :cond_19

    return-void

    .line 106
    :cond_19
    iput-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder;->lastModel:Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor$Model;

    .line 107
    iget v1, v0, Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor$Model;->kind:I

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-ne v1, v3, :cond_3f

    .line 108
    iput-boolean v3, p0, Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder;->animating:Z

    .line 109
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder;->animation:Lcom/android/systemui/volume/oneui/Springs$DynSpring;

    new-instance v1, Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder$$ExternalSyntheticLambda11;

    invoke-direct {v1, p0}, Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder$$ExternalSyntheticLambda11;-><init>(Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder;)V

    invoke-virtual {v0, v1}, Lcom/android/systemui/volume/oneui/Springs$DynSpring;->setEndListener(Lcom/android/systemui/volume/oneui/Springs$DynSpring$EndListener;)V

    .line 114
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder;->animation:Lcom/android/systemui/volume/oneui/Springs$DynSpring;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Lcom/android/systemui/volume/oneui/Springs$DynSpring;->animateToFinalPosition(F)V

    .line 115
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder;->animation:Lcom/android/systemui/volume/oneui/Springs$DynSpring;

    invoke-virtual {v0}, Lcom/android/systemui/volume/oneui/Springs$DynSpring;->isRunning()Z

    move-result v0

    if-nez v0, :cond_92

    .line 116
    iput-boolean v2, p0, Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder;->animating:Z

    goto :goto_92

    .line 118
    :cond_3f
    iget v0, v0, Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor$Model;->kind:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_92

    .line 119
    iput-boolean v3, p0, Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder;->animating:Z

    .line 121
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder;->animation:Lcom/android/systemui/volume/oneui/Springs$DynSpring;

    const/4 v4, 0x0

    invoke-virtual {v0, v4}, Lcom/android/systemui/volume/oneui/Springs$DynSpring;->setEndListener(Lcom/android/systemui/volume/oneui/Springs$DynSpring$EndListener;)V

    .line 122
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder;->animation:Lcom/android/systemui/volume/oneui/Springs$DynSpring;

    invoke-virtual {v0}, Lcom/android/systemui/volume/oneui/Springs$DynSpring;->cancel()V

    .line 123
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder;->animation:Lcom/android/systemui/volume/oneui/Springs$DynSpring;

    invoke-virtual {v0}, Lcom/android/systemui/volume/oneui/Springs$DynSpring;->value()F

    move-result v0

    new-array v1, v1, [F

    aput v0, v1, v2

    const/4 v0, 0x0

    aput v0, v1, v3

    invoke-static {v1}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v1

    .line 124
    const-wide/16 v2, 0x15e

    invoke-virtual {v1, v2, v3}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 125
    new-instance v2, Landroid/view/animation/PathInterpolator;

    const v3, 0x3f333333    # 0.7f

    const v4, 0x3f547ae1    # 0.83f

    invoke-direct {v2, v3, v0, v4, v4}, Landroid/view/animation/PathInterpolator;-><init>(FFFF)V

    invoke-virtual {v1, v2}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 126
    new-instance v0, Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder$$ExternalSyntheticLambda12;

    invoke-direct {v0, p0}, Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder$$ExternalSyntheticLambda12;-><init>(Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder;)V

    invoke-virtual {v1, v0}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 131
    new-instance v0, Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder$1;

    invoke-direct {v0, p0}, Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder$1;-><init>(Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder;)V

    invoke-virtual {v1, v0}, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 150
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder;->scope:Lcom/android/systemui/volume/oneui/DialogScope;

    new-instance v2, Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder$$ExternalSyntheticLambda13;

    invoke-direct {v2, v1}, Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder$$ExternalSyntheticLambda13;-><init>(Landroid/animation/ValueAnimator;)V

    invoke-virtual {v0, v2}, Lcom/android/systemui/volume/oneui/DialogScope;->add(Ljava/lang/Runnable;)V

    .line 155
    invoke-virtual {v1}, Landroid/animation/ValueAnimator;->start()V

    .line 158
    :cond_92
    :goto_92
    return-void

    .line 103
    :cond_93
    :goto_93
    return-void
.end method

.method static synthetic lambda$bind$0(Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor;Lcom/android/systemui/volume/oneui/VolumeDialogStateModel;)V
    .registers 3

    .line 53
    new-instance v0, Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, p1}, Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder$$ExternalSyntheticLambda0;-><init>(Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor;Lcom/android/systemui/volume/oneui/VolumeDialogStateModel;)V

    invoke-static {v0}, Lcom/android/systemui/volume/oneui/OneUiVolume;->safe(Ljava/lang/Runnable;)V

    return-void
.end method

.method static synthetic lambda$bind$1(Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor;Lcom/android/systemui/volume/oneui/VolumeDialogStateModel;)V
    .registers 2

    .line 53
    invoke-virtual {p0, p1}, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor;->onState(Lcom/android/systemui/volume/oneui/VolumeDialogStateModel;)V

    return-void
.end method

.method static synthetic lambda$bind$2(Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor;Z)V
    .registers 3

    .line 54
    new-instance v0, Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder$$ExternalSyntheticLambda10;

    invoke-direct {v0, p0, p1}, Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder$$ExternalSyntheticLambda10;-><init>(Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor;Z)V

    invoke-static {v0}, Lcom/android/systemui/volume/oneui/OneUiVolume;->safe(Ljava/lang/Runnable;)V

    return-void
.end method

.method static synthetic lambda$bind$3(Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor;Z)V
    .registers 2

    .line 54
    invoke-virtual {p0, p1}, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor;->onExpanded(Z)V

    return-void
.end method

.method static synthetic lambda$bind$4(Lcom/android/systemui/volume/oneui/VolumeDialogViewModel;Landroid/view/View;Landroid/view/MotionEvent;)Z
    .registers 3

    .line 60
    new-instance p1, Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder$$ExternalSyntheticLambda1;

    invoke-direct {p1, p0, p2}, Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder$$ExternalSyntheticLambda1;-><init>(Lcom/android/systemui/volume/oneui/VolumeDialogViewModel;Landroid/view/MotionEvent;)V

    invoke-static {p1}, Lcom/android/systemui/volume/oneui/OneUiVolume;->safe(Ljava/lang/Runnable;)V

    .line 62
    const/4 p0, 0x1

    return p0
.end method

.method static synthetic lambda$bind$5(Lcom/android/systemui/volume/oneui/VolumeDialogViewModel;Landroid/view/MotionEvent;)V
    .registers 4

    .line 60
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/16 v1, 0x9

    if-eq v0, v1, :cond_12

    .line 61
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    const/4 v0, 0x7

    if-ne p1, v0, :cond_10

    goto :goto_12

    :cond_10
    const/4 p1, 0x0

    goto :goto_13

    :cond_12
    :goto_12
    const/4 p1, 0x1

    .line 60
    :goto_13
    invoke-virtual {p0, p1}, Lcom/android/systemui/volume/oneui/VolumeDialogViewModel;->onHover(Z)V

    return-void
.end method

.method static synthetic lambda$bind$7(Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;
    .registers 3

    .line 73
    new-instance v0, Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder$$ExternalSyntheticLambda17;

    invoke-direct {v0, p1, p0}, Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder$$ExternalSyntheticLambda17;-><init>(Landroid/view/WindowInsets;Landroid/view/View;)V

    invoke-static {v0}, Lcom/android/systemui/volume/oneui/OneUiVolume;->safe(Ljava/lang/Runnable;)V

    .line 80
    sget-object p0, Landroid/view/WindowInsets;->CONSUMED:Landroid/view/WindowInsets;

    return-object p0
.end method

.method static synthetic lambda$bind$8(Landroid/view/WindowInsets;Landroid/view/View;)V
    .registers 5

    .line 74
    invoke-static {}, Landroid/view/WindowInsets$Type;->displayCutout()I

    move-result v0

    .line 75
    invoke-static {}, Landroid/view/WindowInsets$Type;->navigationBars()I

    move-result v1

    or-int/2addr v0, v1

    invoke-static {}, Landroid/view/WindowInsets$Type;->statusBars()I

    move-result v1

    or-int/2addr v0, v1

    .line 74
    invoke-virtual {p0, v0}, Landroid/view/WindowInsets;->getInsets(I)Landroid/graphics/Insets;

    move-result-object p0

    .line 76
    iget v0, p0, Landroid/graphics/Insets;->left:I

    iget v1, p0, Landroid/graphics/Insets;->top:I

    iget v2, p0, Landroid/graphics/Insets;->right:I

    iget p0, p0, Landroid/graphics/Insets;->bottom:I

    invoke-virtual {p1, v0, v1, v2, p0}, Landroid/view/View;->setPadding(IIII)V

    .line 79
    return-void
.end method

.method static synthetic lambda$collect$4(Landroid/animation/ValueAnimator;)V
    .registers 1

    .line 151
    invoke-virtual {p0}, Landroid/animation/ValueAnimator;->removeAllUpdateListeners()V

    .line 152
    invoke-virtual {p0}, Landroid/animation/ValueAnimator;->removeAllListeners()V

    .line 153
    invoke-virtual {p0}, Landroid/animation/ValueAnimator;->cancel()V

    .line 154
    return-void
.end method


# virtual methods
.method bind()V
    .registers 6

    .line 51
    invoke-static {}, Lcom/android/systemui/volume/oneui/OneUiVolume;->stateInteractor()Lcom/android/systemui/volume/oneui/VolumeDialogStateInteractor;

    move-result-object v0

    .line 52
    new-instance v1, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor;

    invoke-static {}, Lcom/android/systemui/volume/oneui/OneUiVolume;->isTv()Z

    move-result v2

    invoke-direct {v1, v2}, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor;-><init>(Z)V

    .line 53
    iget-object v2, p0, Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder;->scope:Lcom/android/systemui/volume/oneui/DialogScope;

    new-instance v3, Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder$$ExternalSyntheticLambda2;

    invoke-direct {v3, v1}, Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder$$ExternalSyntheticLambda2;-><init>(Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor;)V

    invoke-virtual {v0, v3}, Lcom/android/systemui/volume/oneui/VolumeDialogStateInteractor;->observe(Lcom/android/systemui/volume/oneui/VolumeDialogStateInteractor$Listener;)Ljava/lang/Runnable;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/android/systemui/volume/oneui/DialogScope;->add(Ljava/lang/Runnable;)V

    .line 54
    iget-object v2, p0, Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder;->scope:Lcom/android/systemui/volume/oneui/DialogScope;

    new-instance v3, Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder$$ExternalSyntheticLambda3;

    invoke-direct {v3, v1}, Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder$$ExternalSyntheticLambda3;-><init>(Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor;)V

    invoke-static {v3}, Lcom/android/systemui/volume/oneui/OneUiExpandState;->observe(Lcom/android/systemui/volume/oneui/OneUiExpandState$Listener;)Ljava/lang/Runnable;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/android/systemui/volume/oneui/DialogScope;->add(Ljava/lang/Runnable;)V

    .line 55
    new-instance v2, Lcom/android/systemui/volume/oneui/VolumeDialogViewModel;

    iget-object v3, p0, Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder;->root:Lcom/android/systemui/volume/oneui/VolumeDialogLayout;

    invoke-virtual {v3}, Lcom/android/systemui/volume/oneui/VolumeDialogLayout;->getContext()Landroid/content/Context;

    move-result-object v3

    iget-object v4, p0, Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder;->visibilityInteractor:Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor;

    invoke-direct {v2, v3, v4, v0, v1}, Lcom/android/systemui/volume/oneui/VolumeDialogViewModel;-><init>(Landroid/content/Context;Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor;Lcom/android/systemui/volume/oneui/VolumeDialogStateInteractor;Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor;)V

    .line 58
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder;->root:Lcom/android/systemui/volume/oneui/VolumeDialogLayout;

    new-instance v3, Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder$Accessibility;

    invoke-direct {v3, v2}, Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder$Accessibility;-><init>(Lcom/android/systemui/volume/oneui/VolumeDialogViewModel;)V

    invoke-virtual {v0, v3}, Lcom/android/systemui/volume/oneui/VolumeDialogLayout;->setAccessibilityDelegate(Landroid/view/View$AccessibilityDelegate;)V

    .line 59
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder;->root:Lcom/android/systemui/volume/oneui/VolumeDialogLayout;

    new-instance v3, Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder$$ExternalSyntheticLambda4;

    invoke-direct {v3, v2}, Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder$$ExternalSyntheticLambda4;-><init>(Lcom/android/systemui/volume/oneui/VolumeDialogViewModel;)V

    invoke-virtual {v0, v3}, Lcom/android/systemui/volume/oneui/VolumeDialogLayout;->setOnHoverListener(Landroid/view/View$OnHoverListener;)V

    .line 64
    invoke-direct {p0}, Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder;->animateVisibility()V

    .line 66
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder;->scope:Lcom/android/systemui/volume/oneui/DialogScope;

    new-instance v3, Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder$$ExternalSyntheticLambda5;

    invoke-direct {v3, p0}, Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder$$ExternalSyntheticLambda5;-><init>(Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder;)V

    invoke-virtual {v2, v0, v3}, Lcom/android/systemui/volume/oneui/VolumeDialogViewModel;->observeTitle(Lcom/android/systemui/volume/oneui/DialogScope;Ljava/util/function/Consumer;)V

    .line 70
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder;->scope:Lcom/android/systemui/volume/oneui/DialogScope;

    iget-object v3, p0, Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder;->root:Lcom/android/systemui/volume/oneui/VolumeDialogLayout;

    invoke-virtual {v3}, Lcom/android/systemui/volume/oneui/VolumeDialogLayout;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v3

    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v4, Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder$$ExternalSyntheticLambda6;

    invoke-direct {v4, v2}, Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder$$ExternalSyntheticLambda6;-><init>(Lcom/android/systemui/volume/oneui/VolumeDialogViewModel;)V

    invoke-static {v3, v4}, Lcom/android/systemui/volume/oneui/Hidden;->listenToComputeInternalInsets(Landroid/view/ViewTreeObserver;Ljava/util/function/Consumer;)Ljava/lang/Runnable;

    move-result-object v3

    invoke-virtual {v0, v3}, Lcom/android/systemui/volume/oneui/DialogScope;->add(Ljava/lang/Runnable;)V

    .line 72
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder;->root:Lcom/android/systemui/volume/oneui/VolumeDialogLayout;

    new-instance v3, Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder$$ExternalSyntheticLambda7;

    invoke-direct {v3}, Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder$$ExternalSyntheticLambda7;-><init>()V

    invoke-virtual {v0, v3}, Lcom/android/systemui/volume/oneui/VolumeDialogLayout;->setOnApplyWindowInsetsListener(Landroid/view/View$OnApplyWindowInsetsListener;)V

    .line 82
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder;->scope:Lcom/android/systemui/volume/oneui/DialogScope;

    new-instance v3, Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder$$ExternalSyntheticLambda8;

    invoke-direct {v3, p0}, Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder$$ExternalSyntheticLambda8;-><init>(Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder;)V

    invoke-virtual {v0, v3}, Lcom/android/systemui/volume/oneui/DialogScope;->add(Ljava/lang/Runnable;)V

    .line 83
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder;->root:Lcom/android/systemui/volume/oneui/VolumeDialogLayout;

    invoke-virtual {v0}, Lcom/android/systemui/volume/oneui/VolumeDialogLayout;->requestApplyInsets()V

    .line 85
    new-instance v0, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersViewBinder;

    iget-object v3, p0, Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder;->scope:Lcom/android/systemui/volume/oneui/DialogScope;

    iget-object v4, p0, Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder;->root:Lcom/android/systemui/volume/oneui/VolumeDialogLayout;

    invoke-direct {v0, v3, v4, v2, v1}, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersViewBinder;-><init>(Lcom/android/systemui/volume/oneui/DialogScope;Lcom/android/systemui/volume/oneui/VolumeDialogLayout;Lcom/android/systemui/volume/oneui/VolumeDialogViewModel;Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor;)V

    invoke-virtual {v0}, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersViewBinder;->bind()V

    .line 86
    return-void
.end method

.method synthetic lambda$animateVisibility$0$com-android-systemui-volume-oneui-VolumeDialogViewBinder()V
    .registers 2

    .line 97
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder;->animation:Lcom/android/systemui/volume/oneui/Springs$DynSpring;

    invoke-virtual {v0}, Lcom/android/systemui/volume/oneui/Springs$DynSpring;->cancel()V

    return-void
.end method

.method synthetic lambda$animateVisibility$1$com-android-systemui-volume-oneui-VolumeDialogViewBinder(Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor$Model;)V
    .registers 2

    .line 98
    new-instance p1, Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder$$ExternalSyntheticLambda19;

    invoke-direct {p1, p0}, Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder$$ExternalSyntheticLambda19;-><init>(Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder;)V

    invoke-static {p1}, Lcom/android/systemui/volume/oneui/OneUiVolume;->safe(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$bind$6$com-android-systemui-volume-oneui-VolumeDialogViewBinder(Ljava/lang/String;)V
    .registers 3

    .line 67
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_17

    iget-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder;->dialog:Lcom/android/systemui/volume/oneui/VolumeDialog;

    invoke-virtual {v0}, Lcom/android/systemui/volume/oneui/VolumeDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    if-eqz v0, :cond_17

    iget-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder;->dialog:Lcom/android/systemui/volume/oneui/VolumeDialog;

    invoke-virtual {v0}, Lcom/android/systemui/volume/oneui/VolumeDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/view/Window;->setTitle(Ljava/lang/CharSequence;)V

    .line 68
    :cond_17
    return-void
.end method

.method synthetic lambda$bind$9$com-android-systemui-volume-oneui-VolumeDialogViewBinder()V
    .registers 3

    .line 82
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder;->root:Lcom/android/systemui/volume/oneui/VolumeDialogLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/android/systemui/volume/oneui/VolumeDialogLayout;->setOnApplyWindowInsetsListener(Landroid/view/View$OnApplyWindowInsetsListener;)V

    return-void
.end method

.method synthetic lambda$collect$0$com-android-systemui-volume-oneui-VolumeDialogViewBinder(Z)V
    .registers 2

    .line 109
    new-instance p1, Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder$$ExternalSyntheticLambda18;

    invoke-direct {p1, p0}, Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder$$ExternalSyntheticLambda18;-><init>(Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder;)V

    invoke-static {p1}, Lcom/android/systemui/volume/oneui/OneUiVolume;->safe(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$collect$1$com-android-systemui-volume-oneui-VolumeDialogViewBinder()V
    .registers 3

    .line 110
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder;->animation:Lcom/android/systemui/volume/oneui/Springs$DynSpring;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/android/systemui/volume/oneui/Springs$DynSpring;->setEndListener(Lcom/android/systemui/volume/oneui/Springs$DynSpring$EndListener;)V

    .line 111
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder;->animating:Z

    .line 112
    invoke-direct {p0}, Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder;->collect()V

    .line 113
    return-void
.end method

.method synthetic lambda$collect$2$com-android-systemui-volume-oneui-VolumeDialogViewBinder(Landroid/animation/ValueAnimator;)V
    .registers 3

    .line 126
    new-instance v0, Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder$$ExternalSyntheticLambda9;

    invoke-direct {v0, p0, p1}, Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder$$ExternalSyntheticLambda9;-><init>(Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder;Landroid/animation/ValueAnimator;)V

    invoke-static {v0}, Lcom/android/systemui/volume/oneui/OneUiVolume;->safe(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$collect$3$com-android-systemui-volume-oneui-VolumeDialogViewBinder(Landroid/animation/ValueAnimator;)V
    .registers 3

    .line 127
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    .line 128
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder;->animation:Lcom/android/systemui/volume/oneui/Springs$DynSpring;

    invoke-virtual {v0, p1}, Lcom/android/systemui/volume/oneui/Springs$DynSpring;->setHolderValue(F)V

    .line 129
    invoke-direct {p0, p1}, Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder;->applyAnimationProgress(F)V

    .line 130
    return-void
.end method
