.class final Lcom/android/systemui/volume/oneui/VolumeDialogSliderInteractor;
.super Ljava/lang/Object;
.source "VolumeDialogSliderInteractor.java"


# instance fields
.field private final controller:Lcom/android/systemui/plugins/VolumeDialogController;

.field final sliderType:Lcom/android/systemui/volume/oneui/VolumeDialogSliderType;

.field private final stateInteractor:Lcom/android/systemui/volume/oneui/VolumeDialogStateInteractor;


# direct methods
.method constructor <init>(Lcom/android/systemui/volume/oneui/VolumeDialogSliderType;Lcom/android/systemui/plugins/VolumeDialogController;Lcom/android/systemui/volume/oneui/VolumeDialogStateInteractor;)V
    .registers 4

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 19
    iput-object p1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderInteractor;->sliderType:Lcom/android/systemui/volume/oneui/VolumeDialogSliderType;

    .line 20
    iput-object p2, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderInteractor;->controller:Lcom/android/systemui/plugins/VolumeDialogController;

    .line 21
    iput-object p3, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderInteractor;->stateInteractor:Lcom/android/systemui/volume/oneui/VolumeDialogStateInteractor;

    .line 22
    return-void
.end method

.method static canBeBlockedByZenMode(Lcom/android/systemui/volume/oneui/VolumeDialogSliderType;)Z
    .registers 4

    .line 25
    iget v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderType;->kind:I

    const/4 v1, 0x0

    if-eqz v0, :cond_6

    return v1

    .line 26
    :cond_6
    iget p0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderType;->audioStream:I

    .line 27
    invoke-static {p0}, Lcom/android/systemui/volume/oneui/SamsungStreams;->isFineMedia(I)Z

    move-result v0

    const/4 v2, 0x1

    if-nez v0, :cond_1b

    const/4 v0, 0x5

    if-eq p0, v0, :cond_1b

    const/4 v0, 0x4

    if-eq p0, v0, :cond_1b

    if-eq p0, v2, :cond_1b

    const/16 v0, 0xb

    if-ne p0, v0, :cond_1c

    :cond_1b
    move v1, v2

    :cond_1c
    return v1
.end method


# virtual methods
.method isDisabledByZenMode(Lcom/android/systemui/volume/oneui/VolumeDialogStateModel;)Z
    .registers 3

    .line 33
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderInteractor;->sliderType:Lcom/android/systemui/volume/oneui/VolumeDialogSliderType;

    invoke-static {v0}, Lcom/android/systemui/volume/oneui/VolumeDialogSliderInteractor;->canBeBlockedByZenMode(Lcom/android/systemui/volume/oneui/VolumeDialogSliderType;)Z

    move-result v0

    if-eqz v0, :cond_14

    iget-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderInteractor;->sliderType:Lcom/android/systemui/volume/oneui/VolumeDialogSliderType;

    iget v0, v0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderType;->audioStream:I

    .line 34
    invoke-static {v0, p1}, Lcom/android/systemui/volume/oneui/VolumeDialogSliderIconProvider;->zenBlocksStream(ILcom/android/systemui/volume/oneui/VolumeDialogStateModel;)Z

    move-result p1

    if-eqz p1, :cond_14

    const/4 p1, 0x1

    goto :goto_15

    :cond_14
    const/4 p1, 0x0

    .line 33
    :goto_15
    return p1
.end method

.method setStreamVolume(F)V
    .registers 6

    .line 44
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderInteractor;->sliderType:Lcom/android/systemui/volume/oneui/VolumeDialogSliderType;

    iget v0, v0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderType;->audioStream:I

    .line 45
    iget-object v1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderInteractor;->stateInteractor:Lcom/android/systemui/volume/oneui/VolumeDialogStateInteractor;

    invoke-virtual {v1}, Lcom/android/systemui/volume/oneui/VolumeDialogStateInteractor;->value()Lcom/android/systemui/volume/oneui/VolumeDialogStateModel;

    move-result-object v1

    .line 46
    iget-object v2, v1, Lcom/android/systemui/volume/oneui/VolumeDialogStateModel;->streamModels:Ljava/util/Map;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;

    .line 47
    if-eqz v2, :cond_55

    iget-boolean v3, v2, Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;->blocked:Z

    if-nez v3, :cond_55

    invoke-virtual {p0, v1}, Lcom/android/systemui/volume/oneui/VolumeDialogSliderInteractor;->isDisabledByZenMode(Lcom/android/systemui/volume/oneui/VolumeDialogStateModel;)Z

    move-result v3

    if-eqz v3, :cond_23

    goto :goto_55

    .line 48
    :cond_23
    invoke-static {v0}, Lcom/android/systemui/volume/oneui/SamsungStreams;->isFineMedia(I)Z

    move-result v3

    if-eqz v3, :cond_33

    const/high16 v1, 0x41200000    # 10.0f

    mul-float/2addr p1, v1

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    mul-int/lit8 p1, p1, 0xa

    goto :goto_3d

    .line 49
    :cond_33
    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    iget-boolean v1, v1, Lcom/android/systemui/volume/oneui/VolumeDialogStateModel;->remoteMic:Z

    invoke-static {v0, p1, v1}, Lcom/android/systemui/volume/oneui/SamsungStreams;->stepsToLevel(IIZ)I

    move-result p1

    .line 50
    :goto_3d
    iget-object v1, v2, Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;->dualAddress:Ljava/lang/String;

    const/4 v3, 0x1

    if-eqz v1, :cond_4a

    .line 51
    iget-object v1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderInteractor;->controller:Lcom/android/systemui/plugins/VolumeDialogController;

    iget-object v2, v2, Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;->dualAddress:Ljava/lang/String;

    invoke-interface {v1, v0, p1, v2}, Lcom/android/systemui/plugins/VolumeDialogController;->setStreamVolumeDualAudio(IILjava/lang/String;)V

    goto :goto_4f

    .line 53
    :cond_4a
    iget-object v1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderInteractor;->controller:Lcom/android/systemui/plugins/VolumeDialogController;

    invoke-interface {v1, v0, p1, v3}, Lcom/android/systemui/plugins/VolumeDialogController;->setStreamVolume(IIZ)V

    .line 55
    :goto_4f
    iget-object p1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderInteractor;->controller:Lcom/android/systemui/plugins/VolumeDialogController;

    invoke-interface {p1, v0, v3}, Lcom/android/systemui/plugins/VolumeDialogController;->setActiveStream(IZ)V

    .line 56
    return-void

    .line 47
    :cond_55
    :goto_55
    return-void
.end method

.method slider(Lcom/android/systemui/volume/oneui/VolumeDialogStateModel;)Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;
    .registers 3

    .line 39
    iget-object p1, p1, Lcom/android/systemui/volume/oneui/VolumeDialogStateModel;->streamModels:Ljava/util/Map;

    iget-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderInteractor;->sliderType:Lcom/android/systemui/volume/oneui/VolumeDialogSliderType;

    iget v0, v0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderType;->audioStream:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;

    .line 40
    if-nez p1, :cond_14

    const/4 p1, 0x0

    goto :goto_18

    :cond_14
    invoke-static {p1}, Lcom/android/systemui/volume/oneui/OneUiSliderMath;->coerceLevel(Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;)Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;

    move-result-object p1

    :goto_18
    return-object p1
.end method
