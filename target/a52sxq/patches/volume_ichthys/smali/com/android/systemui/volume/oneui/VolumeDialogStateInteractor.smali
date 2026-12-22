.class public final Lcom/android/systemui/volume/oneui/VolumeDialogStateInteractor;
.super Ljava/lang/Object;
.source "VolumeDialogStateInteractor.java"

# interfaces
.implements Lcom/android/systemui/volume/oneui/VolumeDialogCallbacksInteractor$Listener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/systemui/volume/oneui/VolumeDialogStateInteractor$Listener;
    }
.end annotation


# instance fields
.field private aodEnabled:Z

.field private final listeners:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/android/systemui/volume/oneui/VolumeDialogStateInteractor$Listener;",
            ">;"
        }
    .end annotation
.end field

.field private state:Lcom/android/systemui/volume/oneui/VolumeDialogStateModel;


# direct methods
.method constructor <init>(Lcom/android/systemui/volume/oneui/VolumeDialogCallbacksInteractor;Lcom/android/systemui/plugins/VolumeDialogController;)V
    .registers 4

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 25
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogStateInteractor;->listeners:Ljava/util/ArrayList;

    .line 26
    new-instance v0, Lcom/android/systemui/volume/oneui/VolumeDialogStateModel;

    invoke-direct {v0}, Lcom/android/systemui/volume/oneui/VolumeDialogStateModel;-><init>()V

    iput-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogStateInteractor;->state:Lcom/android/systemui/volume/oneui/VolumeDialogStateModel;

    .line 29
    invoke-virtual {p1, p0}, Lcom/android/systemui/volume/oneui/VolumeDialogCallbacksInteractor;->observe(Lcom/android/systemui/volume/oneui/VolumeDialogCallbacksInteractor$Listener;)Ljava/lang/Runnable;

    .line 31
    invoke-interface {p2}, Lcom/android/systemui/plugins/VolumeDialogController;->getState()V

    .line 32
    return-void
.end method

.method static copyIntoModel(Lcom/android/systemui/plugins/VolumeDialogController$State;Lcom/android/systemui/volume/oneui/VolumeDialogStateModel;)Lcom/android/systemui/volume/oneui/VolumeDialogStateModel;
    .registers 33

    .line 86
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    new-instance v3, Ljava/util/LinkedHashMap;

    invoke-direct {v3}, Ljava/util/LinkedHashMap;-><init>()V

    .line 87
    invoke-static {}, Lcom/android/systemui/volume/oneui/OneUiVolume;->oneUiStoreState()Lcom/samsung/systemui/splugins/volume/VolumePanelState;

    move-result-object v2

    .line 88
    const/4 v5, 0x1

    if-eqz v2, :cond_18

    invoke-virtual {v2}, Lcom/samsung/systemui/splugins/volume/VolumePanelState;->isAllSoundOff()Z

    move-result v6

    if-eqz v6, :cond_18

    move v6, v5

    goto :goto_19

    :cond_18
    const/4 v6, 0x0

    .line 89
    :goto_19
    iget v7, v0, Lcom/android/systemui/plugins/VolumeDialogController$State;->ringerModeInternal:I

    if-eq v7, v5, :cond_24

    iget v7, v0, Lcom/android/systemui/plugins/VolumeDialogController$State;->ringerModeInternal:I

    if-nez v7, :cond_22

    goto :goto_24

    :cond_22
    const/4 v7, 0x0

    goto :goto_25

    :cond_24
    :goto_24
    move v7, v5

    .line 91
    :goto_25
    if-eqz v2, :cond_2f

    invoke-virtual {v2}, Lcom/samsung/systemui/splugins/volume/VolumePanelState;->isMultiSoundBt()Z

    move-result v2

    if-eqz v2, :cond_2f

    move v2, v5

    goto :goto_30

    :cond_2f
    const/4 v2, 0x0

    .line 92
    :goto_30
    if-eqz v2, :cond_35

    const/16 v9, 0x15

    goto :goto_36

    :cond_35
    const/4 v9, 0x3

    .line 93
    :goto_36
    iget-object v10, v0, Lcom/android/systemui/plugins/VolumeDialogController$State;->states:Landroid/util/SparseArray;

    .line 94
    const/4 v11, 0x0

    :goto_39
    invoke-virtual {v10}, Landroid/util/SparseArray;->size()I

    move-result v12

    if-ge v11, v12, :cond_136

    .line 95
    invoke-virtual {v10, v11}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v14

    .line 96
    invoke-virtual {v10, v11}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lcom/android/systemui/plugins/VolumeDialogController$StreamState;

    .line 97
    if-nez v12, :cond_4f

    move/from16 v29, v2

    goto/16 :goto_12f

    .line 98
    :cond_4f
    const/16 v13, 0x16

    if-ne v14, v13, :cond_55

    move v13, v5

    goto :goto_56

    :cond_55
    const/4 v13, 0x0

    .line 99
    :goto_56
    iget-boolean v15, v0, Lcom/android/systemui/plugins/VolumeDialogController$State;->dualAudio:Z

    if-eqz v15, :cond_60

    if-eq v14, v9, :cond_5e

    if-eqz v13, :cond_60

    :cond_5e
    move v15, v5

    goto :goto_61

    :cond_60
    const/4 v15, 0x0

    .line 100
    :goto_61
    const/16 v16, 0x0

    if-eqz v15, :cond_68

    iget-object v4, v12, Lcom/android/systemui/plugins/VolumeDialogController$StreamState;->bluetoothDeviceAddress:Ljava/lang/String;

    goto :goto_6a

    :cond_68
    move-object/from16 v4, v16

    .line 101
    :goto_6a
    if-eqz v4, :cond_76

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v17

    if-eqz v17, :cond_73

    goto :goto_76

    :cond_73
    const/16 v17, 0x0

    goto :goto_78

    :cond_76
    :goto_76
    move/from16 v17, v5

    .line 102
    :goto_78
    if-nez v6, :cond_a6

    if-eqz v15, :cond_7e

    if-nez v17, :cond_a6

    :cond_7e
    if-eqz v13, :cond_82

    if-eqz v15, :cond_a6

    :cond_82
    const/16 v13, 0x14

    if-ne v14, v13, :cond_8c

    .line 103
    invoke-static {}, Lcom/android/systemui/volume/oneui/VolumeDialogStateInteractor;->tvVolumeSynced()Z

    move-result v13

    if-nez v13, :cond_a6

    :cond_8c
    iget-boolean v13, v0, Lcom/android/systemui/plugins/VolumeDialogController$State;->fixedSCOVolume:Z

    if-eqz v13, :cond_93

    const/4 v13, 0x6

    if-eq v14, v13, :cond_a6

    :cond_93
    iget-boolean v13, v12, Lcom/android/systemui/plugins/VolumeDialogController$StreamState;->remoteFixedVolume:Z

    if-eqz v13, :cond_9b

    const/16 v13, 0x64

    if-ge v14, v13, :cond_a6

    :cond_9b
    if-eqz v7, :cond_a3

    const/4 v13, 0x5

    if-eq v14, v13, :cond_a6

    if-ne v14, v5, :cond_a3

    goto :goto_a6

    :cond_a3
    const/16 v25, 0x0

    goto :goto_a8

    :cond_a6
    :goto_a6
    move/from16 v25, v5

    .line 108
    :goto_a8
    if-eqz v15, :cond_b9

    iget-object v13, v12, Lcom/android/systemui/plugins/VolumeDialogController$StreamState;->bluetoothDeviceName:Ljava/lang/String;

    if-eqz v13, :cond_b9

    iget-object v13, v12, Lcom/android/systemui/plugins/VolumeDialogController$StreamState;->bluetoothDeviceName:Ljava/lang/String;

    invoke-virtual {v13}, Ljava/lang/String;->isEmpty()Z

    move-result v13

    if-nez v13, :cond_b9

    .line 109
    iget-object v13, v12, Lcom/android/systemui/plugins/VolumeDialogController$StreamState;->bluetoothDeviceName:Ljava/lang/String;

    goto :goto_bb

    :cond_b9
    iget-object v13, v12, Lcom/android/systemui/plugins/VolumeDialogController$StreamState;->remoteLabel:Ljava/lang/String;

    :goto_bb
    move-object/from16 v23, v13

    .line 110
    invoke-static {v14}, Lcom/android/systemui/volume/oneui/SamsungStreams;->isFineMedia(I)Z

    move-result v13

    if-eqz v13, :cond_ca

    .line 111
    iget v13, v12, Lcom/android/systemui/plugins/VolumeDialogController$StreamState;->level:I

    int-to-float v13, v13

    const/high16 v15, 0x42c80000    # 100.0f

    div-float/2addr v13, v15

    goto :goto_cd

    :cond_ca
    iget v13, v12, Lcom/android/systemui/plugins/VolumeDialogController$StreamState;->level:I

    int-to-float v13, v13

    .line 112
    :goto_cd
    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    move/from16 v18, v17

    move/from16 v17, v13

    new-instance v13, Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;

    move-object/from16 v19, v15

    iget-boolean v15, v12, Lcom/android/systemui/plugins/VolumeDialogController$StreamState;->dynamic:Z

    iget v5, v0, Lcom/android/systemui/plugins/VolumeDialogController$State;->activeStream:I

    if-ne v14, v5, :cond_e4

    move-object/from16 v5, v16

    const/16 v16, 0x1

    goto :goto_e8

    :cond_e4
    move-object/from16 v5, v16

    const/16 v16, 0x0

    :goto_e8
    iget v5, v12, Lcom/android/systemui/plugins/VolumeDialogController$StreamState;->levelMin:I

    iget v8, v12, Lcom/android/systemui/plugins/VolumeDialogController$StreamState;->levelMax:I

    move/from16 v29, v2

    iget-boolean v2, v12, Lcom/android/systemui/plugins/VolumeDialogController$StreamState;->muted:Z

    move/from16 v21, v2

    iget-boolean v2, v12, Lcom/android/systemui/plugins/VolumeDialogController$StreamState;->muteSupported:Z

    move/from16 v22, v2

    iget v2, v12, Lcom/android/systemui/plugins/VolumeDialogController$StreamState;->name:I

    move/from16 v24, v2

    iget-boolean v2, v12, Lcom/android/systemui/plugins/VolumeDialogController$StreamState;->routedToBluetooth:Z

    .line 114
    if-eqz v18, :cond_101

    const/16 v26, 0x0

    goto :goto_103

    :cond_101
    move-object/from16 v26, v4

    :goto_103
    if-eqz v29, :cond_10c

    const/16 v4, 0x15

    if-ne v14, v4, :cond_10e

    const/16 v27, 0x1

    goto :goto_110

    :cond_10c
    const/16 v4, 0x15

    :cond_10e
    const/16 v27, 0x0

    .line 116
    :goto_110
    iget-boolean v4, v12, Lcom/android/systemui/plugins/VolumeDialogController$StreamState;->routedToBluetooth:Z

    if-eqz v4, :cond_119

    iget-object v4, v12, Lcom/android/systemui/plugins/VolumeDialogController$StreamState;->bluetoothDeviceAddress:Ljava/lang/String;

    move-object/from16 v28, v4

    goto :goto_11b

    :cond_119
    const/16 v28, 0x0

    :goto_11b
    move/from16 v18, v5

    move/from16 v20, v21

    move/from16 v21, v22

    move/from16 v22, v24

    move/from16 v24, v2

    move-object/from16 v2, v19

    move/from16 v19, v8

    invoke-direct/range {v13 .. v28}, Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;-><init>(IZZFIIZZILjava/lang/String;ZZLjava/lang/String;ZLjava/lang/String;)V

    .line 112
    invoke-virtual {v3, v2, v13}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 94
    :goto_12f
    add-int/lit8 v11, v11, 0x1

    move/from16 v2, v29

    const/4 v5, 0x1

    goto/16 :goto_39

    .line 118
    :cond_136
    new-instance v2, Lcom/android/systemui/volume/oneui/VolumeDialogStateModel;

    iget-boolean v4, v1, Lcom/android/systemui/volume/oneui/VolumeDialogStateModel;->shouldShowA11ySlider:Z

    iget-boolean v1, v1, Lcom/android/systemui/volume/oneui/VolumeDialogStateModel;->isHovering:Z

    move-object v5, v2

    move v2, v1

    move v1, v4

    iget v4, v0, Lcom/android/systemui/plugins/VolumeDialogController$State;->ringerModeInternal:I

    move-object v6, v5

    iget v5, v0, Lcom/android/systemui/plugins/VolumeDialogController$State;->ringerModeExternal:I

    move-object v7, v6

    iget v6, v0, Lcom/android/systemui/plugins/VolumeDialogController$State;->zenMode:I

    move-object v8, v7

    iget v7, v0, Lcom/android/systemui/plugins/VolumeDialogController$State;->activeStream:I

    move-object v9, v8

    iget-boolean v8, v0, Lcom/android/systemui/plugins/VolumeDialogController$State;->disallowAlarms:Z

    move-object v10, v9

    iget-boolean v9, v0, Lcom/android/systemui/plugins/VolumeDialogController$State;->disallowMedia:Z

    move-object v11, v10

    iget-boolean v10, v0, Lcom/android/systemui/plugins/VolumeDialogController$State;->disallowSystem:Z

    move-object v12, v11

    iget-boolean v11, v0, Lcom/android/systemui/plugins/VolumeDialogController$State;->disallowRinger:Z

    iget-boolean v0, v0, Lcom/android/systemui/plugins/VolumeDialogController$State;->remoteMic:Z

    move-object/from16 v30, v12

    move v12, v0

    move-object/from16 v0, v30

    invoke-direct/range {v0 .. v12}, Lcom/android/systemui/volume/oneui/VolumeDialogStateModel;-><init>(ZZLjava/util/Map;IIIIZZZZZ)V

    return-object v0
.end method

.method private static tvVolumeSynced()Z
    .registers 3

    .line 74
    invoke-static {}, Lcom/android/systemui/volume/oneui/OneUiVolume;->infraMediator()Lcom/samsung/systemui/splugins/volume/VolumeInfraMediator;

    move-result-object v0

    .line 76
    const/4 v1, 0x0

    if-eqz v0, :cond_1c

    :try_start_7
    invoke-interface {v0}, Lcom/samsung/systemui/splugins/volume/VolumeInfraMediator;->isSmartView()Z

    move-result v2

    if-eqz v2, :cond_1c

    invoke-interface {v0}, Lcom/samsung/systemui/splugins/volume/VolumeInfraMediator;->isSupportTvVolumeSync()Z

    move-result v0
    :try_end_11
    .catch Ljava/lang/RuntimeException; {:try_start_7 .. :try_end_11} :catch_15

    if-eqz v0, :cond_1c

    const/4 v1, 0x1

    goto :goto_1c

    .line 77
    :catch_15
    move-exception v0

    .line 79
    const-string v2, "Smart View volume sync"

    invoke-static {v2, v0}, Lcom/android/systemui/volume/oneui/OneUiVolume;->logError(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 80
    return v1

    .line 76
    :cond_1c
    :goto_1c
    return v1
.end method

.method private update(Lcom/android/systemui/volume/oneui/VolumeDialogStateModel;)V
    .registers 4

    .line 45
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogStateInteractor;->state:Lcom/android/systemui/volume/oneui/VolumeDialogStateModel;

    invoke-virtual {p1, v0}, Lcom/android/systemui/volume/oneui/VolumeDialogStateModel;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9

    return-void

    .line 46
    :cond_9
    iput-object p1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogStateInteractor;->state:Lcom/android/systemui/volume/oneui/VolumeDialogStateModel;

    .line 47
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogStateInteractor;->listeners:Ljava/util/ArrayList;

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_16
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_26

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/systemui/volume/oneui/VolumeDialogStateInteractor$Listener;

    invoke-interface {v1, p1}, Lcom/android/systemui/volume/oneui/VolumeDialogStateInteractor$Listener;->onState(Lcom/android/systemui/volume/oneui/VolumeDialogStateModel;)V

    goto :goto_16

    .line 48
    :cond_26
    return-void
.end method


# virtual methods
.method aodEnabled()Z
    .registers 2

    .line 58
    iget-boolean v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogStateInteractor;->aodEnabled:Z

    return v0
.end method

.method synthetic lambda$observe$0$com-android-systemui-volume-oneui-VolumeDialogStateInteractor(Lcom/android/systemui/volume/oneui/VolumeDialogStateInteractor$Listener;)V
    .registers 3

    .line 41
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogStateInteractor;->listeners:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method public observe(Lcom/android/systemui/volume/oneui/VolumeDialogStateInteractor$Listener;)Ljava/lang/Runnable;
    .registers 3

    .line 39
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogStateInteractor;->listeners:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 40
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogStateInteractor;->state:Lcom/android/systemui/volume/oneui/VolumeDialogStateModel;

    invoke-interface {p1, v0}, Lcom/android/systemui/volume/oneui/VolumeDialogStateInteractor$Listener;->onState(Lcom/android/systemui/volume/oneui/VolumeDialogStateModel;)V

    .line 41
    new-instance v0, Lcom/android/systemui/volume/oneui/VolumeDialogStateInteractor$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, p1}, Lcom/android/systemui/volume/oneui/VolumeDialogStateInteractor$$ExternalSyntheticLambda0;-><init>(Lcom/android/systemui/volume/oneui/VolumeDialogStateInteractor;Lcom/android/systemui/volume/oneui/VolumeDialogStateInteractor$Listener;)V

    return-object v0
.end method

.method public onAccessibilityModeChanged(Z)V
    .registers 3

    .line 69
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogStateInteractor;->state:Lcom/android/systemui/volume/oneui/VolumeDialogStateModel;

    invoke-virtual {v0, p1}, Lcom/android/systemui/volume/oneui/VolumeDialogStateModel;->withA11y(Z)Lcom/android/systemui/volume/oneui/VolumeDialogStateModel;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/systemui/volume/oneui/VolumeDialogStateInteractor;->update(Lcom/android/systemui/volume/oneui/VolumeDialogStateModel;)V

    .line 70
    return-void
.end method

.method public onStateChanged(Lcom/android/systemui/plugins/VolumeDialogController$State;)V
    .registers 3

    .line 63
    iget-boolean v0, p1, Lcom/android/systemui/plugins/VolumeDialogController$State;->aodEnabled:Z

    iput-boolean v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogStateInteractor;->aodEnabled:Z

    .line 64
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogStateInteractor;->state:Lcom/android/systemui/volume/oneui/VolumeDialogStateModel;

    invoke-static {p1, v0}, Lcom/android/systemui/volume/oneui/VolumeDialogStateInteractor;->copyIntoModel(Lcom/android/systemui/plugins/VolumeDialogController$State;Lcom/android/systemui/volume/oneui/VolumeDialogStateModel;)Lcom/android/systemui/volume/oneui/VolumeDialogStateModel;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/systemui/volume/oneui/VolumeDialogStateInteractor;->update(Lcom/android/systemui/volume/oneui/VolumeDialogStateModel;)V

    .line 65
    return-void
.end method

.method public setHovering(Z)V
    .registers 3

    .line 51
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogStateInteractor;->state:Lcom/android/systemui/volume/oneui/VolumeDialogStateModel;

    invoke-virtual {v0, p1}, Lcom/android/systemui/volume/oneui/VolumeDialogStateModel;->withHovering(Z)Lcom/android/systemui/volume/oneui/VolumeDialogStateModel;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/systemui/volume/oneui/VolumeDialogStateInteractor;->update(Lcom/android/systemui/volume/oneui/VolumeDialogStateModel;)V

    .line 52
    return-void
.end method

.method public value()Lcom/android/systemui/volume/oneui/VolumeDialogStateModel;
    .registers 2

    .line 35
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogStateInteractor;->state:Lcom/android/systemui/volume/oneui/VolumeDialogStateModel;

    return-object v0
.end method
