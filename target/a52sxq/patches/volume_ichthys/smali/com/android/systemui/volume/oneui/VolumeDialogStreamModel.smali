.class public final Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;
.super Ljava/lang/Object;
.source "VolumeDialogStreamModel.java"


# instance fields
.field final blocked:Z

.field final displayLevel:F

.field final dualAddress:Ljava/lang/String;

.field public final isActive:Z

.field public final isDynamic:Z

.field public final level:I

.field public final levelMax:I

.field public final levelMin:I

.field public final muteSupported:Z

.field public final muted:Z

.field public final name:I

.field public final remoteLabel:Ljava/lang/String;

.field final routeAddress:Ljava/lang/String;

.field public final routedToBluetooth:Z

.field final separateApp:Z

.field public final stream:I


# direct methods
.method constructor <init>(IZZFIIZZILjava/lang/String;ZZLjava/lang/String;Z)V
    .registers 31

    .line 40
    move-object/from16 v15, p13

    move-object/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p2

    move/from16 v3, p3

    move/from16 v4, p4

    move/from16 v5, p5

    move/from16 v6, p6

    move/from16 v7, p7

    move/from16 v8, p8

    move/from16 v9, p9

    move-object/from16 v10, p10

    move/from16 v11, p11

    move/from16 v12, p12

    move-object/from16 v13, p13

    move/from16 v14, p14

    invoke-direct/range {v0 .. v15}, Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;-><init>(IZZFIIZZILjava/lang/String;ZZLjava/lang/String;ZLjava/lang/String;)V

    .line 42
    return-void
.end method

.method constructor <init>(IZZFIIZZILjava/lang/String;ZZLjava/lang/String;ZLjava/lang/String;)V
    .registers 17

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 47
    move-object/from16 v0, p15

    iput-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;->routeAddress:Ljava/lang/String;

    .line 48
    iput p1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;->stream:I

    .line 49
    iput-boolean p2, p0, Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;->isDynamic:Z

    .line 50
    iput-boolean p3, p0, Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;->isActive:Z

    .line 51
    iput p4, p0, Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;->displayLevel:F

    .line 52
    invoke-static {p4}, Ljava/lang/Math;->round(F)I

    move-result p1

    iput p1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;->level:I

    .line 53
    iput-boolean p12, p0, Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;->blocked:Z

    .line 54
    iput-object p13, p0, Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;->dualAddress:Ljava/lang/String;

    .line 55
    iput-boolean p14, p0, Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;->separateApp:Z

    .line 56
    iput p5, p0, Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;->levelMin:I

    .line 57
    iput p6, p0, Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;->levelMax:I

    .line 58
    iput-boolean p7, p0, Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;->muted:Z

    .line 59
    iput-boolean p8, p0, Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;->muteSupported:Z

    .line 60
    iput p9, p0, Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;->name:I

    .line 61
    iput-object p10, p0, Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;->remoteLabel:Ljava/lang/String;

    .line 62
    iput-boolean p11, p0, Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;->routedToBluetooth:Z

    .line 63
    return-void
.end method

.method public constructor <init>(IZZIIIZZILjava/lang/String;Z)V
    .registers 27

    .line 33
    move/from16 v0, p4

    int-to-float v4, v0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v12, 0x0

    move-object v0, p0

    move/from16 v1, p1

    move/from16 v2, p2

    move/from16 v3, p3

    move/from16 v5, p5

    move/from16 v6, p6

    move/from16 v7, p7

    move/from16 v8, p8

    move/from16 v9, p9

    move-object/from16 v10, p10

    move/from16 v11, p11

    invoke-direct/range {v0 .. v14}, Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;-><init>(IZZFIIZZILjava/lang/String;ZZLjava/lang/String;Z)V

    .line 35
    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 6

    .line 72
    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 73
    :cond_4
    instance-of v1, p1, Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    .line 74
    :cond_a
    check-cast p1, Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;

    .line 75
    iget v1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;->stream:I

    iget v3, p1, Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;->stream:I

    if-ne v1, v3, :cond_75

    iget-boolean v1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;->isDynamic:Z

    iget-boolean v3, p1, Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;->isDynamic:Z

    if-ne v1, v3, :cond_75

    iget-boolean v1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;->isActive:Z

    iget-boolean v3, p1, Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;->isActive:Z

    if-ne v1, v3, :cond_75

    iget v1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;->displayLevel:F

    iget v3, p1, Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;->displayLevel:F

    cmpl-float v1, v1, v3

    if-nez v1, :cond_75

    iget-boolean v1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;->blocked:Z

    iget-boolean v3, p1, Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;->blocked:Z

    if-ne v1, v3, :cond_75

    iget-object v1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;->dualAddress:Ljava/lang/String;

    iget-object v3, p1, Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;->dualAddress:Ljava/lang/String;

    .line 76
    invoke-static {v1, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_75

    iget-boolean v1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;->separateApp:Z

    iget-boolean v3, p1, Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;->separateApp:Z

    if-ne v1, v3, :cond_75

    iget-object v1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;->routeAddress:Ljava/lang/String;

    iget-object v3, p1, Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;->routeAddress:Ljava/lang/String;

    .line 77
    invoke-static {v1, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_75

    iget v1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;->levelMin:I

    iget v3, p1, Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;->levelMin:I

    if-ne v1, v3, :cond_75

    iget v1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;->levelMax:I

    iget v3, p1, Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;->levelMax:I

    if-ne v1, v3, :cond_75

    iget-boolean v1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;->muted:Z

    iget-boolean v3, p1, Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;->muted:Z

    if-ne v1, v3, :cond_75

    iget-boolean v1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;->muteSupported:Z

    iget-boolean v3, p1, Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;->muteSupported:Z

    if-ne v1, v3, :cond_75

    iget v1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;->name:I

    iget v3, p1, Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;->name:I

    if-ne v1, v3, :cond_75

    iget-object v1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;->remoteLabel:Ljava/lang/String;

    iget-object v3, p1, Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;->remoteLabel:Ljava/lang/String;

    .line 79
    invoke-static {v1, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_75

    iget-boolean v1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;->routedToBluetooth:Z

    iget-boolean p1, p1, Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;->routedToBluetooth:Z

    if-ne v1, p1, :cond_75

    goto :goto_76

    :cond_75
    move v0, v2

    .line 75
    :goto_76
    return v0
.end method

.method public hashCode()I
    .registers 18

    .line 85
    move-object/from16 v0, p0

    iget v1, v0, Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;->stream:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget-boolean v1, v0, Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;->isDynamic:Z

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    iget-boolean v1, v0, Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;->isActive:Z

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    iget v1, v0, Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;->displayLevel:F

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v5

    iget-boolean v1, v0, Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;->blocked:Z

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v6

    iget-object v7, v0, Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;->dualAddress:Ljava/lang/String;

    iget-boolean v1, v0, Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;->separateApp:Z

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v8

    iget-object v9, v0, Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;->routeAddress:Ljava/lang/String;

    iget v1, v0, Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;->levelMin:I

    .line 86
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    iget v1, v0, Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;->levelMax:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    iget-boolean v1, v0, Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;->muted:Z

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v12

    iget-boolean v1, v0, Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;->muteSupported:Z

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v13

    iget v1, v0, Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;->name:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    iget-object v15, v0, Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;->remoteLabel:Ljava/lang/String;

    iget-boolean v0, v0, Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;->routedToBluetooth:Z

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v16

    filled-new-array/range {v2 .. v16}, [Ljava/lang/Object;

    move-result-object v0

    .line 85
    invoke-static {v0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 11

    .line 91
    iget v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;->stream:I

    iget v1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;->level:I

    iget v2, p0, Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;->levelMin:I

    iget v3, p0, Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;->levelMax:I

    iget-boolean v4, p0, Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;->muted:Z

    const-string v5, ""

    if-eqz v4, :cond_11

    const-string v4, " muted"

    goto :goto_12

    :cond_11
    move-object v4, v5

    .line 92
    :goto_12
    iget-boolean v6, p0, Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;->isActive:Z

    if-eqz v6, :cond_19

    const-string v6, " active"

    goto :goto_1a

    :cond_19
    move-object v6, v5

    :goto_1a
    iget-boolean v7, p0, Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;->isDynamic:Z

    if-eqz v7, :cond_21

    const-string v7, " dynamic"

    goto :goto_22

    :cond_21
    move-object v7, v5

    :goto_22
    iget-boolean v8, p0, Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;->routedToBluetooth:Z

    if-eqz v8, :cond_28

    const-string v5, " bt"

    :cond_28
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Stream("

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v8, " "

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " ["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ".."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 91
    return-object v0
.end method

.method public withLevel(I)Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;
    .registers 19

    .line 66
    move-object/from16 v0, p0

    new-instance v1, Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;

    move-object v2, v1

    iget v1, v0, Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;->stream:I

    move-object v3, v2

    iget-boolean v2, v0, Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;->isDynamic:Z

    move-object v4, v3

    iget-boolean v3, v0, Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;->isActive:Z

    move/from16 v5, p1

    int-to-float v5, v5

    move-object v6, v4

    move v4, v5

    iget v5, v0, Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;->levelMin:I

    move-object v7, v6

    iget v6, v0, Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;->levelMax:I

    move-object v8, v7

    iget-boolean v7, v0, Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;->muted:Z

    move-object v9, v8

    iget-boolean v8, v0, Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;->muteSupported:Z

    move-object v10, v9

    iget v9, v0, Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;->name:I

    move-object v11, v10

    iget-object v10, v0, Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;->remoteLabel:Ljava/lang/String;

    move-object v12, v11

    iget-boolean v11, v0, Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;->routedToBluetooth:Z

    move-object v13, v12

    iget-boolean v12, v0, Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;->blocked:Z

    move-object v14, v13

    iget-object v13, v0, Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;->dualAddress:Ljava/lang/String;

    move-object v15, v14

    iget-boolean v14, v0, Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;->separateApp:Z

    iget-object v0, v0, Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;->routeAddress:Ljava/lang/String;

    move-object/from16 v16, v15

    move-object v15, v0

    move-object/from16 v0, v16

    invoke-direct/range {v0 .. v15}, Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;-><init>(IZZFIIZZILjava/lang/String;ZZLjava/lang/String;ZLjava/lang/String;)V

    return-object v0
.end method
