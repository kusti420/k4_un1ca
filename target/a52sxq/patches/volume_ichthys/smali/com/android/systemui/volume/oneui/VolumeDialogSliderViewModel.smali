.class final Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel;
.super Ljava/lang/Object;
.source "VolumeDialogSliderViewModel.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel$Listener;
    }
.end annotation


# instance fields
.field private abandonedDrag:Z

.field private final context:Landroid/content/Context;

.field private dragging:Z

.field private final handler:Landroid/os/Handler;

.field private final interactor:Lcom/android/systemui/volume/oneui/VolumeDialogSliderInteractor;

.field private lastSentLevel:Ljava/lang/Float;

.field private lastStateModel:Lcom/android/systemui/volume/oneui/VolumeDialogStateModel;

.field private lastTouchType:I

.field private lastTouchX:F

.field private lastTouchY:F

.field private final listeners:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel$Listener;",
            ">;"
        }
    .end annotation
.end field

.field private model:Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;

.field overscroll:Lcom/android/systemui/volume/oneui/VolumeDialogOverscrollViewModel;

.field private final reconcile:Ljava/lang/Runnable;

.field private routeGeneration:I

.field private final sliderType:Lcom/android/systemui/volume/oneui/VolumeDialogSliderType;

.field private state:Lcom/android/systemui/volume/oneui/VolumeDialogSliderStateModel;

.field private streamMissing:Z

.field private userTimestamp:J

.field private userVolume:Ljava/lang/Float;

.field private final visibilityInteractor:Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor;


# direct methods
.method constructor <init>(Landroid/content/Context;Lcom/android/systemui/volume/oneui/DialogScope;Lcom/android/systemui/volume/oneui/VolumeDialogSliderType;Lcom/android/systemui/volume/oneui/VolumeDialogSliderInteractor;Lcom/android/systemui/volume/oneui/VolumeDialogStateInteractor;Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor;Lcom/android/systemui/volume/oneui/VolumeDialogCallbacksInteractor;)V
    .registers 9

    .line 58
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 27
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel;->listeners:Ljava/util/ArrayList;

    .line 45
    new-instance v0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel$$ExternalSyntheticLambda1;-><init>(Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel;)V

    iput-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel;->reconcile:Ljava/lang/Runnable;

    .line 52
    const/4 v0, -0x1

    iput v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel;->lastTouchType:I

    .line 59
    iput-object p1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel;->context:Landroid/content/Context;

    .line 60
    iget-object p1, p7, Lcom/android/systemui/volume/oneui/VolumeDialogCallbacksInteractor;->mainHandler:Landroid/os/Handler;

    iput-object p1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel;->handler:Landroid/os/Handler;

    .line 61
    new-instance p1, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel$$ExternalSyntheticLambda2;

    invoke-direct {p1, p0}, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel$$ExternalSyntheticLambda2;-><init>(Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel;)V

    invoke-virtual {p2, p1}, Lcom/android/systemui/volume/oneui/DialogScope;->add(Ljava/lang/Runnable;)V

    .line 62
    iput-object p3, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel;->sliderType:Lcom/android/systemui/volume/oneui/VolumeDialogSliderType;

    .line 63
    iput-object p4, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel;->interactor:Lcom/android/systemui/volume/oneui/VolumeDialogSliderInteractor;

    .line 64
    iput-object p6, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel;->visibilityInteractor:Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor;

    .line 65
    new-instance p1, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel$$ExternalSyntheticLambda3;

    invoke-direct {p1, p0}, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel$$ExternalSyntheticLambda3;-><init>(Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel;)V

    invoke-virtual {p5, p1}, Lcom/android/systemui/volume/oneui/VolumeDialogStateInteractor;->observe(Lcom/android/systemui/volume/oneui/VolumeDialogStateInteractor$Listener;)Ljava/lang/Runnable;

    move-result-object p1

    invoke-virtual {p2, p1}, Lcom/android/systemui/volume/oneui/DialogScope;->add(Ljava/lang/Runnable;)V

    .line 67
    new-instance p1, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel$1;

    invoke-direct {p1, p0, p6}, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel$1;-><init>(Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel;Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor;)V

    invoke-virtual {p7, p1}, Lcom/android/systemui/volume/oneui/VolumeDialogCallbacksInteractor;->observe(Lcom/android/systemui/volume/oneui/VolumeDialogCallbacksInteractor$Listener;)Ljava/lang/Runnable;

    move-result-object p1

    invoke-virtual {p2, p1}, Lcom/android/systemui/volume/oneui/DialogScope;->add(Ljava/lang/Runnable;)V

    .line 73
    return-void
.end method

.method private static effectiveLevel(Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;)F
    .registers 2

    .line 41
    iget-boolean v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;->muted:Z

    if-eqz v0, :cond_8

    iget p0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;->levelMin:I

    int-to-float p0, p0

    goto :goto_a

    :cond_8
    iget p0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;->displayLevel:F

    :goto_a
    return p0
.end method

.method private onStateModel(Lcom/android/systemui/volume/oneui/VolumeDialogStateModel;)V
    .registers 7

    .line 86
    iput-object p1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel;->lastStateModel:Lcom/android/systemui/volume/oneui/VolumeDialogStateModel;

    .line 87
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel;->interactor:Lcom/android/systemui/volume/oneui/VolumeDialogSliderInteractor;

    invoke-virtual {v0, p1}, Lcom/android/systemui/volume/oneui/VolumeDialogSliderInteractor;->slider(Lcom/android/systemui/volume/oneui/VolumeDialogStateModel;)Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;

    move-result-object v0

    .line 88
    const/4 v1, 0x1

    if-nez v0, :cond_d

    iput-boolean v1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel;->streamMissing:Z

    .line 89
    :cond_d
    if-eqz v0, :cond_96

    .line 90
    iget-object v2, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel;->model:Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;

    const/4 v3, 0x0

    if-eqz v2, :cond_42

    iget-boolean v2, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel;->streamMissing:Z

    if-nez v2, :cond_40

    iget-object v2, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel;->model:Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;

    iget-object v2, v2, Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;->routeAddress:Ljava/lang/String;

    iget-object v4, v0, Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;->routeAddress:Ljava/lang/String;

    .line 91
    invoke-static {v2, v4}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_40

    iget-object v2, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel;->model:Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;

    iget-object v2, v2, Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;->dualAddress:Ljava/lang/String;

    iget-object v4, v0, Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;->dualAddress:Ljava/lang/String;

    .line 92
    invoke-static {v2, v4}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_40

    iget-object v2, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel;->model:Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;

    iget-boolean v2, v2, Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;->routedToBluetooth:Z

    iget-boolean v4, v0, Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;->routedToBluetooth:Z

    if-ne v2, v4, :cond_40

    iget-object v2, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel;->model:Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;

    iget-boolean v2, v2, Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;->separateApp:Z

    iget-boolean v4, v0, Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;->separateApp:Z

    if-eq v2, v4, :cond_42

    :cond_40
    move v2, v1

    goto :goto_43

    :cond_42
    move v2, v3

    .line 95
    :goto_43
    if-eqz v2, :cond_4a

    iget v4, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel;->routeGeneration:I

    add-int/2addr v4, v1

    iput v4, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel;->routeGeneration:I

    .line 96
    :cond_4a
    iput-boolean v3, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel;->streamMissing:Z

    .line 97
    const/4 v3, 0x0

    if-nez v2, :cond_5b

    iget-boolean v2, v0, Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;->blocked:Z

    if-nez v2, :cond_5b

    iget-object v2, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel;->interactor:Lcom/android/systemui/volume/oneui/VolumeDialogSliderInteractor;

    invoke-virtual {v2, p1}, Lcom/android/systemui/volume/oneui/VolumeDialogSliderInteractor;->isDisabledByZenMode(Lcom/android/systemui/volume/oneui/VolumeDialogStateModel;)Z

    move-result p1

    if-eqz p1, :cond_6c

    .line 98
    :cond_5b
    iget-boolean p1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel;->dragging:Z

    if-eqz p1, :cond_61

    iput-boolean v1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel;->abandonedDrag:Z

    .line 99
    :cond_61
    iget-object p1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel;->reconcile:Ljava/lang/Runnable;

    invoke-virtual {p1, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 100
    iput-object v3, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel;->userVolume:Ljava/lang/Float;

    .line 101
    iput-object v3, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel;->lastSentLevel:Ljava/lang/Float;

    .line 105
    :cond_6c
    iget-object p1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel;->lastSentLevel:Ljava/lang/Float;

    if-eqz p1, :cond_94

    iget-object p1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel;->model:Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;

    if-eqz p1, :cond_94

    iget-object p1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel;->model:Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;

    invoke-static {p1}, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel;->effectiveLevel(Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;)F

    move-result p1

    iget-object v1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel;->lastSentLevel:Ljava/lang/Float;

    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v1

    cmpl-float p1, p1, v1

    if-nez p1, :cond_94

    .line 106
    invoke-static {v0}, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel;->effectiveLevel(Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;)F

    move-result p1

    iget-object v1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel;->lastSentLevel:Ljava/lang/Float;

    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v1

    cmpl-float p1, p1, v1

    if-eqz p1, :cond_94

    iput-object v3, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel;->lastSentLevel:Ljava/lang/Float;

    .line 107
    :cond_94
    iput-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel;->model:Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;

    .line 109
    :cond_96
    invoke-direct {p0}, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel;->recompute()V

    .line 110
    return-void
.end method

.method private recompute()V
    .registers 19

    .line 113
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel;->model:Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;

    if-eqz v1, :cond_f0

    iget-object v1, v0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel;->lastStateModel:Lcom/android/systemui/volume/oneui/VolumeDialogStateModel;

    if-nez v1, :cond_c

    goto/16 :goto_f0

    .line 114
    :cond_c
    iget-object v2, v0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel;->model:Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;

    .line 115
    iget-boolean v1, v2, Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;->muteSupported:Z

    const/4 v8, 0x0

    const/4 v9, 0x1

    if-eqz v1, :cond_1a

    iget-boolean v1, v2, Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;->muted:Z

    if-eqz v1, :cond_1a

    move v14, v9

    goto :goto_1b

    :cond_1a
    move v14, v8

    .line 117
    :goto_1b
    iget-object v1, v0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel;->sliderType:Lcom/android/systemui/volume/oneui/VolumeDialogSliderType;

    iget v1, v1, Lcom/android/systemui/volume/oneui/VolumeDialogSliderType;->kind:I

    if-eq v1, v9, :cond_8a

    iget-object v1, v0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel;->sliderType:Lcom/android/systemui/volume/oneui/VolumeDialogSliderType;

    iget v1, v1, Lcom/android/systemui/volume/oneui/VolumeDialogSliderType;->audioStream:I

    .line 118
    invoke-static {v1}, Lcom/android/systemui/volume/oneui/SamsungStreams;->looksRemote(I)Z

    move-result v1

    if-eqz v1, :cond_2c

    goto :goto_8a

    .line 120
    :cond_2c
    iget-object v1, v0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel;->sliderType:Lcom/android/systemui/volume/oneui/VolumeDialogSliderType;

    iget v1, v1, Lcom/android/systemui/volume/oneui/VolumeDialogSliderType;->kind:I

    const/4 v3, 0x2

    if-eq v1, v3, :cond_84

    iget-object v1, v0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel;->sliderType:Lcom/android/systemui/volume/oneui/VolumeDialogSliderType;

    iget v1, v1, Lcom/android/systemui/volume/oneui/VolumeDialogSliderType;->audioStream:I

    .line 121
    invoke-static {v1}, Lcom/android/systemui/volume/oneui/SamsungStreams;->looksAudioSharing(I)Z

    move-result v1

    if-eqz v1, :cond_3e

    goto :goto_84

    .line 124
    :cond_3e
    iget-object v1, v0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel;->sliderType:Lcom/android/systemui/volume/oneui/VolumeDialogSliderType;

    iget v1, v1, Lcom/android/systemui/volume/oneui/VolumeDialogSliderType;->kind:I

    if-nez v1, :cond_5b

    iget-object v1, v0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel;->sliderType:Lcom/android/systemui/volume/oneui/VolumeDialogSliderType;

    .line 125
    invoke-static {v1}, Lcom/android/systemui/volume/oneui/VolumeDialogSliderInteractor;->canBeBlockedByZenMode(Lcom/android/systemui/volume/oneui/VolumeDialogSliderType;)Z

    move-result v1

    if-eqz v1, :cond_5b

    iget-object v1, v0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel;->sliderType:Lcom/android/systemui/volume/oneui/VolumeDialogSliderType;

    iget v1, v1, Lcom/android/systemui/volume/oneui/VolumeDialogSliderType;->audioStream:I

    iget-object v3, v0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel;->lastStateModel:Lcom/android/systemui/volume/oneui/VolumeDialogStateModel;

    .line 126
    invoke-static {v1, v3}, Lcom/android/systemui/volume/oneui/VolumeDialogSliderIconProvider;->zenBlocksStream(ILcom/android/systemui/volume/oneui/VolumeDialogStateModel;)Z

    move-result v1

    if-eqz v1, :cond_5b

    move/from16 v17, v9

    goto :goto_5d

    :cond_5b
    move/from16 v17, v8

    .line 127
    :goto_5d
    iget v1, v2, Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;->displayLevel:F

    const/4 v3, 0x0

    cmpl-float v1, v1, v3

    if-lez v1, :cond_6b

    iget v1, v2, Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;->level:I

    invoke-static {v9, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    goto :goto_6d

    :cond_6b
    iget v1, v2, Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;->level:I

    :goto_6d
    move v11, v1

    .line 128
    iget-object v1, v0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel;->sliderType:Lcom/android/systemui/volume/oneui/VolumeDialogSliderType;

    iget v10, v1, Lcom/android/systemui/volume/oneui/VolumeDialogSliderType;->audioStream:I

    iget v12, v2, Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;->levelMin:I

    iget v13, v2, Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;->levelMax:I

    iget-boolean v15, v2, Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;->routedToBluetooth:Z

    iget-object v1, v0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel;->lastStateModel:Lcom/android/systemui/volume/oneui/VolumeDialogStateModel;

    iget v1, v1, Lcom/android/systemui/volume/oneui/VolumeDialogStateModel;->ringerModeInternal:I

    move/from16 v16, v1

    invoke-static/range {v10 .. v17}, Lcom/android/systemui/volume/oneui/VolumeDialogSliderIconProvider;->getStreamIcon(IIIIZZIZ)I

    move-result v1

    move v15, v1

    goto :goto_8f

    .line 122
    :cond_84
    :goto_84
    invoke-static {v14}, Lcom/android/systemui/volume/oneui/VolumeDialogSliderIconProvider;->getAudioSharingIcon(Z)I

    move-result v1

    move v15, v1

    goto :goto_8f

    .line 119
    :cond_8a
    :goto_8a
    invoke-static {v14}, Lcom/android/systemui/volume/oneui/VolumeDialogSliderIconProvider;->getCastIcon(Z)I

    move-result v1

    move v15, v1

    .line 131
    :goto_8f
    iget-object v3, v0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel;->userVolume:Ljava/lang/Float;

    iget-wide v4, v0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel;->userTimestamp:J

    .line 132
    iget-boolean v1, v0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel;->dragging:Z

    if-eqz v1, :cond_9a

    iget-wide v6, v0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel;->userTimestamp:J

    goto :goto_9e

    :cond_9a
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v6

    .line 131
    :goto_9e
    invoke-static/range {v2 .. v7}, Lcom/android/systemui/volume/oneui/OneUiSliderMath;->stateValue(Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;Ljava/lang/Float;JJ)F

    move-result v11

    .line 133
    new-instance v10, Lcom/android/systemui/volume/oneui/VolumeDialogSliderStateModel;

    iget-boolean v1, v2, Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;->blocked:Z

    if-nez v1, :cond_b5

    iget-object v1, v0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel;->interactor:Lcom/android/systemui/volume/oneui/VolumeDialogSliderInteractor;

    iget-object v3, v0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel;->lastStateModel:Lcom/android/systemui/volume/oneui/VolumeDialogStateModel;

    .line 134
    invoke-virtual {v1, v3}, Lcom/android/systemui/volume/oneui/VolumeDialogSliderInteractor;->isDisabledByZenMode(Lcom/android/systemui/volume/oneui/VolumeDialogStateModel;)Z

    move-result v1

    if-eqz v1, :cond_b3

    goto :goto_b5

    :cond_b3
    move v12, v8

    goto :goto_b6

    :cond_b5
    :goto_b5
    move v12, v9

    :goto_b6
    iget v1, v2, Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;->levelMin:I

    int-to-float v13, v1

    iget v1, v2, Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;->levelMax:I

    int-to-float v14, v1

    iget-object v1, v0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel;->context:Landroid/content/Context;

    .line 135
    invoke-static {v1, v2}, Lcom/android/systemui/volume/oneui/VolumeDialogViewModel;->streamLabel(Landroid/content/Context;Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;)Ljava/lang/String;

    move-result-object v16

    iget v1, v0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel;->routeGeneration:I

    move/from16 v17, v1

    invoke-direct/range {v10 .. v17}, Lcom/android/systemui/volume/oneui/VolumeDialogSliderStateModel;-><init>(FZFFILjava/lang/String;I)V

    .line 136
    iget-object v1, v0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel;->state:Lcom/android/systemui/volume/oneui/VolumeDialogSliderStateModel;

    invoke-virtual {v10, v1}, Lcom/android/systemui/volume/oneui/VolumeDialogSliderStateModel;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_d2

    return-void

    .line 137
    :cond_d2
    iput-object v10, v0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel;->state:Lcom/android/systemui/volume/oneui/VolumeDialogSliderStateModel;

    .line 138
    new-instance v1, Ljava/util/ArrayList;

    iget-object v0, v0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel;->listeners:Ljava/util/ArrayList;

    invoke-direct {v1, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_df
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_ef

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel$Listener;

    invoke-interface {v1, v10}, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel$Listener;->onState(Lcom/android/systemui/volume/oneui/VolumeDialogSliderStateModel;)V

    goto :goto_df

    .line 139
    :cond_ef
    return-void

    .line 113
    :cond_f0
    :goto_f0
    return-void
.end method

.method private scheduleRecheck()V
    .registers 5

    .line 160
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel;->reconcile:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 161
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel;->reconcile:Ljava/lang/Runnable;

    const-wide/16 v2, 0x3e8

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 162
    return-void
.end method


# virtual methods
.method synthetic lambda$new$0$com-android-systemui-volume-oneui-VolumeDialogSliderViewModel()V
    .registers 2

    .line 45
    new-instance v0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel$$ExternalSyntheticLambda5;

    invoke-direct {v0, p0}, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel$$ExternalSyntheticLambda5;-><init>(Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel;)V

    invoke-static {v0}, Lcom/android/systemui/volume/oneui/OneUiVolume;->safe(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$new$1$com-android-systemui-volume-oneui-VolumeDialogSliderViewModel()V
    .registers 4

    .line 46
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel;->userVolume:Ljava/lang/Float;

    .line 47
    iget-object v1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel;->model:Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;

    if-eqz v1, :cond_1d

    iget-object v1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel;->lastSentLevel:Ljava/lang/Float;

    if-eqz v1, :cond_1d

    iget-object v1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel;->model:Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;

    invoke-static {v1}, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel;->effectiveLevel(Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;)F

    move-result v1

    iget-object v2, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel;->lastSentLevel:Ljava/lang/Float;

    invoke-virtual {v2}, Ljava/lang/Float;->floatValue()F

    move-result v2

    cmpl-float v1, v1, v2

    if-eqz v1, :cond_1d

    iput-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel;->lastSentLevel:Ljava/lang/Float;

    .line 48
    :cond_1d
    invoke-direct {p0}, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel;->recompute()V

    .line 49
    return-void
.end method

.method synthetic lambda$new$2$com-android-systemui-volume-oneui-VolumeDialogSliderViewModel()V
    .registers 3

    .line 61
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel;->reconcile:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$new$3$com-android-systemui-volume-oneui-VolumeDialogSliderViewModel(Lcom/android/systemui/volume/oneui/VolumeDialogStateModel;)V
    .registers 3

    .line 65
    new-instance v0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel$$ExternalSyntheticLambda4;

    invoke-direct {v0, p0, p1}, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel$$ExternalSyntheticLambda4;-><init>(Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel;Lcom/android/systemui/volume/oneui/VolumeDialogStateModel;)V

    invoke-static {v0}, Lcom/android/systemui/volume/oneui/OneUiVolume;->safe(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$new$4$com-android-systemui-volume-oneui-VolumeDialogSliderViewModel(Lcom/android/systemui/volume/oneui/VolumeDialogStateModel;)V
    .registers 2

    .line 65
    invoke-direct {p0, p1}, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel;->onStateModel(Lcom/android/systemui/volume/oneui/VolumeDialogStateModel;)V

    return-void
.end method

.method synthetic lambda$observe$0$com-android-systemui-volume-oneui-VolumeDialogSliderViewModel(Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel$Listener;)V
    .registers 3

    .line 82
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel;->listeners:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method observe(Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel$Listener;)Ljava/lang/Runnable;
    .registers 3

    .line 80
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel;->listeners:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 81
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel;->state:Lcom/android/systemui/volume/oneui/VolumeDialogSliderStateModel;

    if-eqz v0, :cond_e

    iget-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel;->state:Lcom/android/systemui/volume/oneui/VolumeDialogSliderStateModel;

    invoke-interface {p1, v0}, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel$Listener;->onState(Lcom/android/systemui/volume/oneui/VolumeDialogSliderStateModel;)V

    .line 82
    :cond_e
    new-instance v0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, p1}, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel$$ExternalSyntheticLambda0;-><init>(Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel;Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel$Listener;)V

    return-object v0
.end method

.method onSliderChangeFinished(F)V
    .registers 2

    .line 175
    return-void
.end method

.method onSliderDragFinished()V
    .registers 2

    .line 170
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel;->dragging:Z

    .line 171
    iput-boolean v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel;->abandonedDrag:Z

    .line 172
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel;->userVolume:Ljava/lang/Float;

    if-eqz v0, :cond_c

    invoke-direct {p0}, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel;->scheduleRecheck()V

    .line 173
    :cond_c
    return-void
.end method

.method onSliderDragStarted()V
    .registers 3

    .line 165
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel;->dragging:Z

    .line 166
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel;->reconcile:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 167
    return-void
.end method

.method onTouchEvent(IFF)V
    .registers 5

    .line 180
    iget v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel;->lastTouchType:I

    if-ne p1, v0, :cond_11

    iget v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel;->lastTouchX:F

    cmpl-float v0, p2, v0

    if-nez v0, :cond_11

    iget v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel;->lastTouchY:F

    cmpl-float v0, p3, v0

    if-nez v0, :cond_11

    return-void

    .line 181
    :cond_11
    iput p1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel;->lastTouchType:I

    .line 182
    iput p2, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel;->lastTouchX:F

    .line 183
    iput p3, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel;->lastTouchY:F

    .line 184
    iget-object p2, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel;->visibilityInteractor:Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor;

    invoke-virtual {p2}, Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor;->resetDismissTimeout()V

    .line 185
    iget-object p2, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel;->overscroll:Lcom/android/systemui/volume/oneui/VolumeDialogOverscrollViewModel;

    if-eqz p2, :cond_25

    iget-object p2, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel;->overscroll:Lcom/android/systemui/volume/oneui/VolumeDialogOverscrollViewModel;

    invoke-virtual {p2, p1, p3}, Lcom/android/systemui/volume/oneui/VolumeDialogOverscrollViewModel;->onTouch(IF)V

    .line 186
    :cond_25
    return-void
.end method

.method setStreamVolume(FZ)V
    .registers 5

    .line 142
    if-eqz p2, :cond_6f

    iget-boolean p2, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel;->abandonedDrag:Z

    if-nez p2, :cond_6f

    iget-object p2, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel;->state:Lcom/android/systemui/volume/oneui/VolumeDialogSliderStateModel;

    if-eqz p2, :cond_6f

    iget-object p2, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel;->state:Lcom/android/systemui/volume/oneui/VolumeDialogSliderStateModel;

    iget-boolean p2, p2, Lcom/android/systemui/volume/oneui/VolumeDialogSliderStateModel;->isDisabled:Z

    if-nez p2, :cond_6f

    invoke-static {p1}, Ljava/lang/Float;->isFinite(F)Z

    move-result p2

    if-eqz p2, :cond_6f

    .line 143
    iget-object p2, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel;->sliderType:Lcom/android/systemui/volume/oneui/VolumeDialogSliderType;

    iget p2, p2, Lcom/android/systemui/volume/oneui/VolumeDialogSliderType;->audioStream:I

    invoke-static {p2}, Lcom/android/systemui/volume/oneui/SamsungStreams;->isFineMedia(I)Z

    move-result p2

    if-eqz p2, :cond_2a

    .line 144
    const/high16 p2, 0x41200000    # 10.0f

    mul-float/2addr p1, p2

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    int-to-float p1, p1

    div-float/2addr p1, p2

    goto :goto_2f

    :cond_2a
    invoke-static {p1}, Lcom/android/systemui/volume/oneui/OneUiSliderMath;->roundToInt(F)I

    move-result p1

    int-to-float p1, p1

    .line 145
    :goto_2f
    iget-object p2, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel;->state:Lcom/android/systemui/volume/oneui/VolumeDialogSliderStateModel;

    iget p2, p2, Lcom/android/systemui/volume/oneui/VolumeDialogSliderStateModel;->rangeStart:F

    iget-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel;->state:Lcom/android/systemui/volume/oneui/VolumeDialogSliderStateModel;

    iget v0, v0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderStateModel;->rangeEnd:F

    invoke-static {p1, p2, v0}, Lcom/android/systemui/volume/oneui/OneUiSliderMath;->coerceIn(FFF)F

    move-result p1

    .line 146
    iget-object p2, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel;->visibilityInteractor:Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor;

    invoke-virtual {p2}, Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor;->resetDismissTimeout()V

    .line 147
    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p2

    iput-object p2, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel;->userVolume:Ljava/lang/Float;

    .line 148
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel;->userTimestamp:J

    .line 149
    iget-boolean p2, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel;->dragging:Z

    if-nez p2, :cond_53

    invoke-direct {p0}, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel;->scheduleRecheck()V

    .line 150
    :cond_53
    invoke-direct {p0}, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel;->recompute()V

    .line 152
    iget-object p2, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel;->lastSentLevel:Ljava/lang/Float;

    if-eqz p2, :cond_64

    iget-object p2, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel;->lastSentLevel:Ljava/lang/Float;

    invoke-virtual {p2}, Ljava/lang/Float;->floatValue()F

    move-result p2

    cmpl-float p2, p2, p1

    if-eqz p2, :cond_6f

    .line 153
    :cond_64
    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p2

    iput-object p2, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel;->lastSentLevel:Ljava/lang/Float;

    .line 154
    iget-object p2, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel;->interactor:Lcom/android/systemui/volume/oneui/VolumeDialogSliderInteractor;

    invoke-virtual {p2, p1}, Lcom/android/systemui/volume/oneui/VolumeDialogSliderInteractor;->setStreamVolume(F)V

    .line 157
    :cond_6f
    return-void
.end method

.method value()Lcom/android/systemui/volume/oneui/VolumeDialogSliderStateModel;
    .registers 2

    .line 76
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel;->state:Lcom/android/systemui/volume/oneui/VolumeDialogSliderStateModel;

    return-object v0
.end method
