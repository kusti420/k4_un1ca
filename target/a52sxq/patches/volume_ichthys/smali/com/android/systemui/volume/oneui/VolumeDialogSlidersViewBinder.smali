.class final Lcom/android/systemui/volume/oneui/VolumeDialogSlidersViewBinder;
.super Ljava/lang/Object;
.source "VolumeDialogSlidersViewBinder.java"


# static fields
.field static final ONEUI_BLUR_FOREGROUND:I = -0x45000000

.field static final ONEUI_BLUR_FOREGROUND_LIGHT:I = -0x44404041

.field private static final ONEUI_BLUR_RADIUS_DP:F = 36.0f

.field private static final ONEUI_EDGE_MARGIN_DP:F = 18.0f

.field static final ONEUI_EXPANDED_ROW_GAP_DP:F = 26.0f

.field private static final ONEUI_TRACK_NO_BLUR_DARK:I = -0x33c2c2c3

.field private static final ONEUI_TRACK_NO_BLUR_LIGHT:I = -0x33404041

.field private static final ONEUI_VERTICAL_BIAS:F = 0.34f

.field private static final SAMSUNG_REALTIME_BLUR_RADIUS:I = 0x100


# instance fields
.field private final dialogViewModel:Lcom/android/systemui/volume/oneui/VolumeDialogViewModel;

.field private expandAnimator:Landroid/animation/Animator;

.field private final scope:Lcom/android/systemui/volume/oneui/DialogScope;

.field private final slidersInteractor:Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor;

.field private slidersScope:Lcom/android/systemui/volume/oneui/DialogScope;

.field private final view:Lcom/android/systemui/volume/oneui/VolumeDialogLayout;


# direct methods
.method constructor <init>(Lcom/android/systemui/volume/oneui/DialogScope;Lcom/android/systemui/volume/oneui/VolumeDialogLayout;Lcom/android/systemui/volume/oneui/VolumeDialogViewModel;Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor;)V
    .registers 5

    .line 61
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 62
    iput-object p1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersViewBinder;->scope:Lcom/android/systemui/volume/oneui/DialogScope;

    .line 63
    iput-object p2, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersViewBinder;->view:Lcom/android/systemui/volume/oneui/VolumeDialogLayout;

    .line 64
    iput-object p3, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersViewBinder;->dialogViewModel:Lcom/android/systemui/volume/oneui/VolumeDialogViewModel;

    .line 65
    iput-object p4, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersViewBinder;->slidersInteractor:Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor;

    .line 66
    return-void
.end method

.method private animateOneUiExpand(Landroid/view/View;)V
    .registers 9

    .line 187
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersViewBinder;->expandAnimator:Landroid/animation/Animator;

    if-eqz v0, :cond_9

    iget-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersViewBinder;->expandAnimator:Landroid/animation/Animator;

    invoke-virtual {v0}, Landroid/animation/Animator;->cancel()V

    .line 188
    :cond_9
    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/View;->setAlpha(F)V

    .line 189
    const v1, 0x3f733333    # 0.95f

    invoke-virtual {p1, v1}, Landroid/view/View;->setScaleX(F)V

    .line 190
    invoke-virtual {p1, v1}, Landroid/view/View;->setScaleY(F)V

    .line 191
    sget-object v1, Landroid/view/View;->ALPHA:Landroid/util/Property;

    const/4 v2, 0x2

    new-array v3, v2, [F

    fill-array-data v3, :array_7c

    invoke-static {p1, v1, v3}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Landroid/util/Property;[F)Landroid/animation/ObjectAnimator;

    move-result-object v1

    .line 192
    const-wide/16 v3, 0xc8

    invoke-virtual {v1, v3, v4}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 193
    new-instance v3, Landroid/view/animation/LinearInterpolator;

    invoke-direct {v3}, Landroid/view/animation/LinearInterpolator;-><init>()V

    invoke-virtual {v1, v3}, Landroid/animation/ObjectAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 194
    sget-object v3, Landroid/view/View;->SCALE_X:Landroid/util/Property;

    new-array v4, v2, [F

    fill-array-data v4, :array_84

    .line 195
    invoke-static {v3, v4}, Landroid/animation/PropertyValuesHolder;->ofFloat(Landroid/util/Property;[F)Landroid/animation/PropertyValuesHolder;

    move-result-object v3

    sget-object v4, Landroid/view/View;->SCALE_Y:Landroid/util/Property;

    new-array v5, v2, [F

    fill-array-data v5, :array_8c

    .line 196
    invoke-static {v4, v5}, Landroid/animation/PropertyValuesHolder;->ofFloat(Landroid/util/Property;[F)Landroid/animation/PropertyValuesHolder;

    move-result-object v4

    filled-new-array {v3, v4}, [Landroid/animation/PropertyValuesHolder;

    move-result-object v3

    .line 194
    invoke-static {p1, v3}, Landroid/animation/ObjectAnimator;->ofPropertyValuesHolder(Ljava/lang/Object;[Landroid/animation/PropertyValuesHolder;)Landroid/animation/ObjectAnimator;

    move-result-object p1

    .line 197
    const-wide/16 v3, 0x190

    invoke-virtual {p1, v3, v4}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 198
    new-instance v3, Landroid/view/animation/PathInterpolator;

    const v4, 0x3e6147ae    # 0.22f

    const/high16 v5, 0x3e800000    # 0.25f

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-direct {v3, v4, v5, v0, v6}, Landroid/view/animation/PathInterpolator;-><init>(FFFF)V

    invoke-virtual {p1, v3}, Landroid/animation/ObjectAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 199
    new-instance v0, Landroid/animation/AnimatorSet;

    invoke-direct {v0}, Landroid/animation/AnimatorSet;-><init>()V

    .line 200
    const-wide/16 v3, 0xfa

    invoke-virtual {v0, v3, v4}, Landroid/animation/AnimatorSet;->setStartDelay(J)V

    .line 201
    new-array v2, v2, [Landroid/animation/Animator;

    const/4 v3, 0x0

    aput-object v1, v2, v3

    const/4 v1, 0x1

    aput-object p1, v2, v1

    invoke-virtual {v0, v2}, Landroid/animation/AnimatorSet;->playTogether([Landroid/animation/Animator;)V

    .line 202
    iput-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersViewBinder;->expandAnimator:Landroid/animation/Animator;

    .line 203
    invoke-virtual {v0}, Landroid/animation/AnimatorSet;->start()V

    .line 204
    return-void

    :array_7c
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data

    :array_84
    .array-data 4
        0x3f733333    # 0.95f
        0x3f800000    # 1.0f
    .end array-data

    :array_8c
    .array-data 4
        0x3f733333    # 0.95f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private static applyOneUiPill(Landroid/view/View;Z)V
    .registers 11

    .line 159
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    .line 160
    const/high16 v1, 0x42100000    # 36.0f

    mul-float/2addr v1, v0

    const/high16 v2, 0x40000000    # 2.0f

    div-float v2, v1, v2

    .line 161
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v3

    iget v3, v3, Landroid/content/res/Configuration;->uiMode:I

    and-int/lit8 v3, v3, 0x30

    const/16 v4, 0x20

    const/4 v5, 0x1

    const/4 v6, 0x0

    if-ne v3, v4, :cond_25

    move v3, v5

    goto :goto_26

    :cond_25
    move v3, v6

    .line 163
    :goto_26
    if-nez p1, :cond_30

    invoke-static {}, Lcom/android/systemui/volume/oneui/Hidden;->samsungRealtimeBlurAvailable()Z

    move-result v4

    if-eqz v4, :cond_30

    move v4, v5

    goto :goto_31

    :cond_30
    move v4, v6

    .line 164
    :goto_31
    if-nez p1, :cond_38

    if-eqz v4, :cond_36

    goto :goto_38

    :cond_36
    move v7, v6

    goto :goto_39

    :cond_38
    :goto_38
    move v7, v5

    .line 165
    :goto_39
    new-instance v8, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v8}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 166
    invoke-virtual {v8, v2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 167
    if-eqz v7, :cond_4c

    if-eqz v3, :cond_48

    const/high16 v3, -0x45000000    # -0.001953125f

    goto :goto_55

    :cond_48
    const v3, -0x44404041

    goto :goto_55

    :cond_4c
    if-eqz v3, :cond_52

    const v3, -0x33c2c2c3    # -4.9607924E7f

    goto :goto_55

    :cond_52
    const v3, -0x33404041

    :goto_55
    invoke-virtual {v8, v3}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 168
    nop

    .line 169
    if-eqz p1, :cond_5d

    float-to-int p1, v1

    goto :goto_5e

    :cond_5d
    move p1, v6

    .line 168
    :goto_5e
    invoke-static {p0, v2, p1}, Lcom/android/systemui/volume/oneui/Hidden;->createBackgroundBlurDrawable(Landroid/view/View;FI)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    .line 170
    if-eqz p1, :cond_71

    new-instance v1, Landroid/graphics/drawable/LayerDrawable;

    const/4 v3, 0x2

    new-array v3, v3, [Landroid/graphics/drawable/Drawable;

    aput-object p1, v3, v6

    aput-object v8, v3, v5

    invoke-direct {v1, v3}, Landroid/graphics/drawable/LayerDrawable;-><init>([Landroid/graphics/drawable/Drawable;)V

    move-object v8, v1

    :cond_71
    invoke-virtual {p0, v8}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 171
    const/16 p1, 0x100

    invoke-static {p0, v4, p1, v2}, Lcom/android/systemui/volume/oneui/Hidden;->setSamsungRealtimeBlur(Landroid/view/View;ZIF)V

    .line 172
    const/high16 p1, 0x41400000    # 12.0f

    mul-float/2addr v0, p1

    invoke-virtual {p0, v0}, Landroid/view/View;->setElevation(F)V

    .line 173
    new-instance p1, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersViewBinder$1;

    invoke-direct {p1, v2}, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersViewBinder$1;-><init>(F)V

    invoke-virtual {p0, p1}, Landroid/view/View;->setOutlineProvider(Landroid/view/ViewOutlineProvider;)V

    .line 179
    invoke-virtual {p0, v5}, Landroid/view/View;->setClipToOutline(Z)V

    .line 180
    return-void
.end method

.method private static ensureChildCount(Landroid/view/ViewGroup;I)V
    .registers 6

    .line 142
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    sub-int/2addr v0, p1

    .line 143
    const/4 p1, 0x0

    if-lez v0, :cond_c

    .line 144
    invoke-virtual {p0, p1, v0}, Landroid/view/ViewGroup;->removeViews(II)V

    goto :goto_26

    .line 145
    :cond_c
    if-gez v0, :cond_26

    .line 146
    nop

    :goto_f
    neg-int v1, v0

    if-ge p1, v1, :cond_26

    .line 147
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/android/systemui/volume/oneui/VolumeDialogLayout;->inflateFloatingRow(Landroid/content/Context;)Landroid/widget/FrameLayout;

    move-result-object v1

    new-instance v2, Landroid/view/ViewGroup$LayoutParams;

    const/4 v3, -0x2

    invoke-direct {v2, v3, v3}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 146
    add-int/lit8 p1, p1, 0x1

    goto :goto_f

    .line 152
    :cond_26
    :goto_26
    return-void
.end method

.method static synthetic lambda$bind$0(Landroid/widget/FrameLayout;Ljava/lang/Boolean;)V
    .registers 3

    .line 95
    new-instance v0, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersViewBinder$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0, p1}, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersViewBinder$$ExternalSyntheticLambda2;-><init>(Landroid/widget/FrameLayout;Ljava/lang/Boolean;)V

    invoke-static {v0}, Lcom/android/systemui/volume/oneui/OneUiVolume;->safe(Ljava/lang/Runnable;)V

    return-void
.end method

.method static synthetic lambda$bind$1(Landroid/widget/FrameLayout;Ljava/lang/Boolean;)V
    .registers 2

    .line 95
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-static {p0, p1}, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersViewBinder;->applyOneUiPill(Landroid/view/View;Z)V

    return-void
.end method

.method private onSliders(Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor$VolumeDialogSlidersModel;)V
    .registers 13

    .line 113
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersViewBinder;->slidersScope:Lcom/android/systemui/volume/oneui/DialogScope;

    if-eqz v0, :cond_9

    iget-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersViewBinder;->slidersScope:Lcom/android/systemui/volume/oneui/DialogScope;

    invoke-virtual {v0}, Lcom/android/systemui/volume/oneui/DialogScope;->dispose()V

    .line 114
    :cond_9
    new-instance v1, Lcom/android/systemui/volume/oneui/DialogScope;

    invoke-direct {v1}, Lcom/android/systemui/volume/oneui/DialogScope;-><init>()V

    .line 115
    iput-object v1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersViewBinder;->slidersScope:Lcom/android/systemui/volume/oneui/DialogScope;

    .line 116
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersViewBinder;->view:Lcom/android/systemui/volume/oneui/VolumeDialogLayout;

    iget-object v3, v0, Lcom/android/systemui/volume/oneui/VolumeDialogLayout;->mainSliderContainer:Landroid/widget/FrameLayout;

    .line 117
    iget-object v2, p1, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor$VolumeDialogSlidersModel;->slider:Lcom/android/systemui/volume/oneui/VolumeDialogSliderType;

    iget-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersViewBinder;->view:Lcom/android/systemui/volume/oneui/VolumeDialogLayout;

    iget-object v4, v0, Lcom/android/systemui/volume/oneui/VolumeDialogLayout;->mainSlider:Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;

    const/4 v0, 0x2

    new-array v6, v0, [Landroid/view/View;

    const/4 v0, 0x0

    aput-object v3, v6, v0

    iget-object v5, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersViewBinder;->view:Lcom/android/systemui/volume/oneui/VolumeDialogLayout;

    iget-object v5, v5, Lcom/android/systemui/volume/oneui/VolumeDialogLayout;->background:Landroid/view/View;

    const/4 v7, 0x1

    aput-object v5, v6, v7

    move-object v5, v3

    invoke-static/range {v1 .. v6}, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewBinder;->bindSlider(Lcom/android/systemui/volume/oneui/DialogScope;Lcom/android/systemui/volume/oneui/VolumeDialogSliderType;Landroid/view/View;Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;Landroid/view/View;[Landroid/view/View;)V

    .line 120
    iget-object p1, p1, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor$VolumeDialogSlidersModel;->floatingSliders:Ljava/util/List;

    .line 121
    iget-object v2, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersViewBinder;->view:Lcom/android/systemui/volume/oneui/VolumeDialogLayout;

    iget-object v8, v2, Lcom/android/systemui/volume/oneui/VolumeDialogLayout;->floatingSlidersContainer:Landroid/widget/LinearLayout;

    .line 122
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    invoke-static {v8, v2}, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersViewBinder;->ensureChildCount(Landroid/view/ViewGroup;I)V

    .line 123
    iget-object v2, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersViewBinder;->view:Lcom/android/systemui/volume/oneui/VolumeDialogLayout;

    invoke-virtual {v2}, Lcom/android/systemui/volume/oneui/VolumeDialogLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v9, v2, Landroid/util/DisplayMetrics;->density:F

    .line 124
    move v10, v0

    :goto_45
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    if-ge v10, v2, :cond_80

    .line 125
    invoke-virtual {v8, v10}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    move-object v3, v2

    check-cast v3, Landroid/view/ViewGroup;

    .line 128
    invoke-virtual {v3, v0}, Landroid/view/ViewGroup;->setBackgroundColor(I)V

    .line 129
    invoke-virtual {v3, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/view/ViewGroup;

    .line 130
    invoke-virtual {v2}, Landroid/view/ViewGroup;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v4

    .line 131
    const/high16 v5, 0x42100000    # 36.0f

    mul-float/2addr v5, v9

    float-to-int v5, v5

    iput v5, v4, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 132
    invoke-virtual {v2, v4}, Landroid/view/ViewGroup;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 133
    invoke-virtual {v2, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    move-object v4, v2

    check-cast v4, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;

    .line 135
    invoke-interface {p1, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/systemui/volume/oneui/VolumeDialogSliderType;

    new-array v6, v7, [Landroid/view/View;

    aput-object v3, v6, v0

    move-object v5, v4

    invoke-static/range {v1 .. v6}, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewBinder;->bindSlider(Lcom/android/systemui/volume/oneui/DialogScope;Lcom/android/systemui/volume/oneui/VolumeDialogSliderType;Landroid/view/View;Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;Landroid/view/View;[Landroid/view/View;)V

    .line 124
    add-int/lit8 v10, v10, 0x1

    goto :goto_45

    .line 138
    :cond_80
    return-void
.end method

.method static resize(Lcom/android/systemui/volume/oneui/VolumeDialogLayout;)V
    .registers 4

    .line 69
    invoke-virtual {p0}, Lcom/android/systemui/volume/oneui/VolumeDialogLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    .line 71
    const/high16 v1, 0x43520000    # 210.0f

    mul-float/2addr v1, v0

    float-to-int v1, v1

    iput v1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogLayout;->mainMatchConstraintMaxHeight:I

    .line 72
    iget-object v1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogLayout;->mainSliderContainer:Landroid/widget/FrameLayout;

    invoke-virtual {v1}, Landroid/widget/FrameLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    const/high16 v2, 0x42100000    # 36.0f

    mul-float/2addr v2, v0

    float-to-int v2, v2

    iput v2, v1, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 73
    const v1, 0x3eae147b    # 0.34f

    iput v1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogLayout;->mainVerticalBias:F

    .line 75
    const/high16 v1, 0x41900000    # 18.0f

    mul-float/2addr v0, v1

    float-to-int v0, v0

    .line 76
    iput v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogLayout;->mainMarginEnd:I

    .line 77
    const/4 v0, 0x0

    iput v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogLayout;->mainMarginStart:I

    .line 78
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogLayout;->mainSliderContainer:Landroid/widget/FrameLayout;

    invoke-virtual {p0}, Lcom/android/systemui/volume/oneui/VolumeDialogLayout;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Lcom/android/systemui/volume/oneui/Hidden;->isBlurCurrentlySupported(Landroid/content/Context;)Z

    move-result p0

    invoke-static {v0, p0}, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersViewBinder;->applyOneUiPill(Landroid/view/View;Z)V

    .line 79
    return-void
.end method


# virtual methods
.method bind()V
    .registers 7

    .line 82
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersViewBinder;->view:Lcom/android/systemui/volume/oneui/VolumeDialogLayout;

    iget-object v0, v0, Lcom/android/systemui/volume/oneui/VolumeDialogLayout;->floatingSlidersContainer:Landroid/widget/LinearLayout;

    .line 83
    iget-object v1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersViewBinder;->view:Lcom/android/systemui/volume/oneui/VolumeDialogLayout;

    iget-object v1, v1, Lcom/android/systemui/volume/oneui/VolumeDialogLayout;->mainSliderContainer:Landroid/widget/FrameLayout;

    .line 84
    iget-object v2, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersViewBinder;->view:Lcom/android/systemui/volume/oneui/VolumeDialogLayout;

    iget-object v2, v2, Lcom/android/systemui/volume/oneui/VolumeDialogLayout;->background:Landroid/view/View;

    .line 87
    invoke-static {}, Lcom/android/systemui/volume/oneui/OneUiExpandState;->collapse()V

    .line 91
    const/4 v3, 0x4

    invoke-virtual {v2, v3}, Landroid/view/View;->setVisibility(I)V

    .line 92
    iget-object v2, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersViewBinder;->view:Lcom/android/systemui/volume/oneui/VolumeDialogLayout;

    invoke-static {v2}, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersViewBinder;->resize(Lcom/android/systemui/volume/oneui/VolumeDialogLayout;)V

    .line 93
    iget-object v2, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersViewBinder;->view:Lcom/android/systemui/volume/oneui/VolumeDialogLayout;

    invoke-virtual {v2}, Lcom/android/systemui/volume/oneui/VolumeDialogLayout;->requestLayout()V

    .line 94
    iget-object v2, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersViewBinder;->scope:Lcom/android/systemui/volume/oneui/DialogScope;

    iget-object v3, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersViewBinder;->view:Lcom/android/systemui/volume/oneui/VolumeDialogLayout;

    invoke-virtual {v3}, Lcom/android/systemui/volume/oneui/VolumeDialogLayout;->getContext()Landroid/content/Context;

    move-result-object v3

    new-instance v4, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersViewBinder$$ExternalSyntheticLambda3;

    invoke-direct {v4, v1}, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersViewBinder$$ExternalSyntheticLambda3;-><init>(Landroid/widget/FrameLayout;)V

    invoke-static {v3, v4}, Lcom/android/systemui/volume/oneui/Hidden;->observeBlurSupported(Landroid/content/Context;Ljava/util/function/Consumer;)Ljava/lang/Runnable;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/android/systemui/volume/oneui/DialogScope;->add(Ljava/lang/Runnable;)V

    .line 96
    iget-object v2, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersViewBinder;->scope:Lcom/android/systemui/volume/oneui/DialogScope;

    new-instance v3, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersViewBinder$$ExternalSyntheticLambda4;

    invoke-direct {v3, p0, v0}, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersViewBinder$$ExternalSyntheticLambda4;-><init>(Lcom/android/systemui/volume/oneui/VolumeDialogSlidersViewBinder;Landroid/view/ViewGroup;)V

    invoke-static {v3}, Lcom/android/systemui/volume/oneui/OneUiExpandState;->observe(Lcom/android/systemui/volume/oneui/OneUiExpandState$Listener;)Ljava/lang/Runnable;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/android/systemui/volume/oneui/DialogScope;->add(Ljava/lang/Runnable;)V

    .line 99
    iget-object v2, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersViewBinder;->scope:Lcom/android/systemui/volume/oneui/DialogScope;

    new-instance v3, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersViewBinder$$ExternalSyntheticLambda5;

    invoke-direct {v3, p0}, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersViewBinder$$ExternalSyntheticLambda5;-><init>(Lcom/android/systemui/volume/oneui/VolumeDialogSlidersViewBinder;)V

    invoke-virtual {v2, v3}, Lcom/android/systemui/volume/oneui/DialogScope;->add(Ljava/lang/Runnable;)V

    .line 103
    iget-object v2, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersViewBinder;->dialogViewModel:Lcom/android/systemui/volume/oneui/VolumeDialogViewModel;

    iget-object v3, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersViewBinder;->scope:Lcom/android/systemui/volume/oneui/DialogScope;

    const/4 v4, 0x2

    new-array v4, v4, [Landroid/view/View;

    const/4 v5, 0x0

    aput-object v1, v4, v5

    const/4 v1, 0x1

    aput-object v0, v4, v1

    invoke-virtual {v2, v3, v4}, Lcom/android/systemui/volume/oneui/VolumeDialogViewModel;->addTouchableBounds(Lcom/android/systemui/volume/oneui/DialogScope;[Landroid/view/View;)V

    .line 105
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersViewBinder;->scope:Lcom/android/systemui/volume/oneui/DialogScope;

    iget-object v1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersViewBinder;->slidersInteractor:Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor;

    new-instance v2, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersViewBinder$$ExternalSyntheticLambda6;

    invoke-direct {v2, p0}, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersViewBinder$$ExternalSyntheticLambda6;-><init>(Lcom/android/systemui/volume/oneui/VolumeDialogSlidersViewBinder;)V

    invoke-virtual {v1, v2}, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor;->observe(Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor$Listener;)Ljava/lang/Runnable;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/systemui/volume/oneui/DialogScope;->add(Ljava/lang/Runnable;)V

    .line 106
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersViewBinder;->scope:Lcom/android/systemui/volume/oneui/DialogScope;

    new-instance v1, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersViewBinder$$ExternalSyntheticLambda7;

    invoke-direct {v1, p0}, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersViewBinder$$ExternalSyntheticLambda7;-><init>(Lcom/android/systemui/volume/oneui/VolumeDialogSlidersViewBinder;)V

    invoke-virtual {v0, v1}, Lcom/android/systemui/volume/oneui/DialogScope;->add(Ljava/lang/Runnable;)V

    .line 109
    return-void
.end method

.method synthetic lambda$bind$2$com-android-systemui-volume-oneui-VolumeDialogSlidersViewBinder(Landroid/view/ViewGroup;Z)V
    .registers 4

    .line 96
    new-instance v0, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersViewBinder$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0, p2, p1}, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersViewBinder$$ExternalSyntheticLambda1;-><init>(Lcom/android/systemui/volume/oneui/VolumeDialogSlidersViewBinder;ZLandroid/view/ViewGroup;)V

    invoke-static {v0}, Lcom/android/systemui/volume/oneui/OneUiVolume;->safe(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$bind$3$com-android-systemui-volume-oneui-VolumeDialogSlidersViewBinder(ZLandroid/view/ViewGroup;)V
    .registers 3

    .line 97
    if-eqz p1, :cond_5

    invoke-direct {p0, p2}, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersViewBinder;->animateOneUiExpand(Landroid/view/View;)V

    .line 98
    :cond_5
    return-void
.end method

.method synthetic lambda$bind$4$com-android-systemui-volume-oneui-VolumeDialogSlidersViewBinder()V
    .registers 2

    .line 100
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersViewBinder;->expandAnimator:Landroid/animation/Animator;

    if-eqz v0, :cond_9

    iget-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersViewBinder;->expandAnimator:Landroid/animation/Animator;

    invoke-virtual {v0}, Landroid/animation/Animator;->cancel()V

    .line 101
    :cond_9
    return-void
.end method

.method synthetic lambda$bind$5$com-android-systemui-volume-oneui-VolumeDialogSlidersViewBinder(Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor$VolumeDialogSlidersModel;)V
    .registers 3

    .line 105
    new-instance v0, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersViewBinder$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, p1}, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersViewBinder$$ExternalSyntheticLambda0;-><init>(Lcom/android/systemui/volume/oneui/VolumeDialogSlidersViewBinder;Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor$VolumeDialogSlidersModel;)V

    invoke-static {v0}, Lcom/android/systemui/volume/oneui/OneUiVolume;->safe(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$bind$6$com-android-systemui-volume-oneui-VolumeDialogSlidersViewBinder(Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor$VolumeDialogSlidersModel;)V
    .registers 2

    .line 105
    invoke-direct {p0, p1}, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersViewBinder;->onSliders(Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor$VolumeDialogSlidersModel;)V

    return-void
.end method

.method synthetic lambda$bind$7$com-android-systemui-volume-oneui-VolumeDialogSlidersViewBinder()V
    .registers 2

    .line 107
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersViewBinder;->slidersScope:Lcom/android/systemui/volume/oneui/DialogScope;

    if-eqz v0, :cond_9

    iget-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersViewBinder;->slidersScope:Lcom/android/systemui/volume/oneui/DialogScope;

    invoke-virtual {v0}, Lcom/android/systemui/volume/oneui/DialogScope;->dispose()V

    .line 108
    :cond_9
    return-void
.end method
