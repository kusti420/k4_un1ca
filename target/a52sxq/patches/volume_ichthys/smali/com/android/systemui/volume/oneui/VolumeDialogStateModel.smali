.class public final Lcom/android/systemui/volume/oneui/VolumeDialogStateModel;
.super Ljava/lang/Object;
.source "VolumeDialogStateModel.java"


# static fields
.field public static final NO_ACTIVE_STREAM:I = -0x1


# instance fields
.field public final activeStream:I

.field public final disallowAlarms:Z

.field public final disallowMedia:Z

.field public final disallowRinger:Z

.field public final disallowSystem:Z

.field public final isHovering:Z

.field public final remoteMic:Z

.field public final ringerModeExternal:I

.field public final ringerModeInternal:I

.field public final shouldShowA11ySlider:Z

.field public final streamModels:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;",
            ">;"
        }
    .end annotation
.end field

.field public final zenMode:I


# direct methods
.method public constructor <init>()V
    .registers 14

    .line 32
    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object v3

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, -0x1

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    move-object v0, p0

    invoke-direct/range {v0 .. v12}, Lcom/android/systemui/volume/oneui/VolumeDialogStateModel;-><init>(ZZLjava/util/Map;IIIIZZZZZ)V

    .line 33
    return-void
.end method

.method public constructor <init>(ZZLjava/util/Map;IIIIZZZZZ)V
    .registers 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(ZZ",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;",
            ">;IIIIZZZZZ)V"
        }
    .end annotation

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 39
    iput-boolean p1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogStateModel;->shouldShowA11ySlider:Z

    .line 40
    iput-boolean p2, p0, Lcom/android/systemui/volume/oneui/VolumeDialogStateModel;->isHovering:Z

    .line 41
    new-instance p1, Ljava/util/LinkedHashMap;

    invoke-direct {p1, p3}, Ljava/util/LinkedHashMap;-><init>(Ljava/util/Map;)V

    invoke-static {p1}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object p1

    iput-object p1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogStateModel;->streamModels:Ljava/util/Map;

    .line 42
    iput p4, p0, Lcom/android/systemui/volume/oneui/VolumeDialogStateModel;->ringerModeInternal:I

    .line 43
    iput p5, p0, Lcom/android/systemui/volume/oneui/VolumeDialogStateModel;->ringerModeExternal:I

    .line 44
    iput p6, p0, Lcom/android/systemui/volume/oneui/VolumeDialogStateModel;->zenMode:I

    .line 45
    iput p7, p0, Lcom/android/systemui/volume/oneui/VolumeDialogStateModel;->activeStream:I

    .line 46
    iput-boolean p8, p0, Lcom/android/systemui/volume/oneui/VolumeDialogStateModel;->disallowAlarms:Z

    .line 47
    iput-boolean p9, p0, Lcom/android/systemui/volume/oneui/VolumeDialogStateModel;->disallowMedia:Z

    .line 48
    iput-boolean p10, p0, Lcom/android/systemui/volume/oneui/VolumeDialogStateModel;->disallowSystem:Z

    .line 49
    iput-boolean p11, p0, Lcom/android/systemui/volume/oneui/VolumeDialogStateModel;->disallowRinger:Z

    .line 50
    iput-boolean p12, p0, Lcom/android/systemui/volume/oneui/VolumeDialogStateModel;->remoteMic:Z

    .line 51
    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 6

    .line 66
    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 67
    :cond_4
    instance-of v1, p1, Lcom/android/systemui/volume/oneui/VolumeDialogStateModel;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    .line 68
    :cond_a
    check-cast p1, Lcom/android/systemui/volume/oneui/VolumeDialogStateModel;

    .line 69
    iget-boolean v1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogStateModel;->shouldShowA11ySlider:Z

    iget-boolean v3, p1, Lcom/android/systemui/volume/oneui/VolumeDialogStateModel;->shouldShowA11ySlider:Z

    if-ne v1, v3, :cond_59

    iget-boolean v1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogStateModel;->isHovering:Z

    iget-boolean v3, p1, Lcom/android/systemui/volume/oneui/VolumeDialogStateModel;->isHovering:Z

    if-ne v1, v3, :cond_59

    iget-object v1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogStateModel;->streamModels:Ljava/util/Map;

    iget-object v3, p1, Lcom/android/systemui/volume/oneui/VolumeDialogStateModel;->streamModels:Ljava/util/Map;

    .line 70
    invoke-interface {v1, v3}, Ljava/util/Map;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_59

    iget v1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogStateModel;->ringerModeInternal:I

    iget v3, p1, Lcom/android/systemui/volume/oneui/VolumeDialogStateModel;->ringerModeInternal:I

    if-ne v1, v3, :cond_59

    iget v1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogStateModel;->ringerModeExternal:I

    iget v3, p1, Lcom/android/systemui/volume/oneui/VolumeDialogStateModel;->ringerModeExternal:I

    if-ne v1, v3, :cond_59

    iget v1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogStateModel;->zenMode:I

    iget v3, p1, Lcom/android/systemui/volume/oneui/VolumeDialogStateModel;->zenMode:I

    if-ne v1, v3, :cond_59

    iget v1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogStateModel;->activeStream:I

    iget v3, p1, Lcom/android/systemui/volume/oneui/VolumeDialogStateModel;->activeStream:I

    if-ne v1, v3, :cond_59

    iget-boolean v1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogStateModel;->disallowAlarms:Z

    iget-boolean v3, p1, Lcom/android/systemui/volume/oneui/VolumeDialogStateModel;->disallowAlarms:Z

    if-ne v1, v3, :cond_59

    iget-boolean v1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogStateModel;->disallowMedia:Z

    iget-boolean v3, p1, Lcom/android/systemui/volume/oneui/VolumeDialogStateModel;->disallowMedia:Z

    if-ne v1, v3, :cond_59

    iget-boolean v1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogStateModel;->disallowSystem:Z

    iget-boolean v3, p1, Lcom/android/systemui/volume/oneui/VolumeDialogStateModel;->disallowSystem:Z

    if-ne v1, v3, :cond_59

    iget-boolean v1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogStateModel;->disallowRinger:Z

    iget-boolean v3, p1, Lcom/android/systemui/volume/oneui/VolumeDialogStateModel;->disallowRinger:Z

    if-ne v1, v3, :cond_59

    iget-boolean v1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogStateModel;->remoteMic:Z

    iget-boolean p1, p1, Lcom/android/systemui/volume/oneui/VolumeDialogStateModel;->remoteMic:Z

    if-ne v1, p1, :cond_59

    goto :goto_5a

    :cond_59
    move v0, v2

    .line 69
    :goto_5a
    return v0
.end method

.method public hashCode()I
    .registers 8

    .line 79
    iget-boolean v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogStateModel;->shouldShowA11ySlider:Z

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    iget-boolean v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogStateModel;->isHovering:Z

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    iget-object v3, p0, Lcom/android/systemui/volume/oneui/VolumeDialogStateModel;->streamModels:Ljava/util/Map;

    iget v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogStateModel;->ringerModeInternal:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    iget v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogStateModel;->zenMode:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    iget v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogStateModel;->activeStream:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    filled-new-array/range {v1 .. v6}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public withA11y(Z)Lcom/android/systemui/volume/oneui/VolumeDialogStateModel;
    .registers 15

    .line 54
    new-instance v0, Lcom/android/systemui/volume/oneui/VolumeDialogStateModel;

    iget-boolean v2, p0, Lcom/android/systemui/volume/oneui/VolumeDialogStateModel;->isHovering:Z

    iget-object v3, p0, Lcom/android/systemui/volume/oneui/VolumeDialogStateModel;->streamModels:Ljava/util/Map;

    iget v4, p0, Lcom/android/systemui/volume/oneui/VolumeDialogStateModel;->ringerModeInternal:I

    iget v5, p0, Lcom/android/systemui/volume/oneui/VolumeDialogStateModel;->ringerModeExternal:I

    iget v6, p0, Lcom/android/systemui/volume/oneui/VolumeDialogStateModel;->zenMode:I

    iget v7, p0, Lcom/android/systemui/volume/oneui/VolumeDialogStateModel;->activeStream:I

    iget-boolean v8, p0, Lcom/android/systemui/volume/oneui/VolumeDialogStateModel;->disallowAlarms:Z

    iget-boolean v9, p0, Lcom/android/systemui/volume/oneui/VolumeDialogStateModel;->disallowMedia:Z

    iget-boolean v10, p0, Lcom/android/systemui/volume/oneui/VolumeDialogStateModel;->disallowSystem:Z

    iget-boolean v11, p0, Lcom/android/systemui/volume/oneui/VolumeDialogStateModel;->disallowRinger:Z

    iget-boolean v12, p0, Lcom/android/systemui/volume/oneui/VolumeDialogStateModel;->remoteMic:Z

    move v1, p1

    invoke-direct/range {v0 .. v12}, Lcom/android/systemui/volume/oneui/VolumeDialogStateModel;-><init>(ZZLjava/util/Map;IIIIZZZZZ)V

    return-object v0
.end method

.method public withHovering(Z)Lcom/android/systemui/volume/oneui/VolumeDialogStateModel;
    .registers 15

    .line 59
    new-instance v0, Lcom/android/systemui/volume/oneui/VolumeDialogStateModel;

    iget-boolean v1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogStateModel;->shouldShowA11ySlider:Z

    iget-object v3, p0, Lcom/android/systemui/volume/oneui/VolumeDialogStateModel;->streamModels:Ljava/util/Map;

    iget v4, p0, Lcom/android/systemui/volume/oneui/VolumeDialogStateModel;->ringerModeInternal:I

    iget v5, p0, Lcom/android/systemui/volume/oneui/VolumeDialogStateModel;->ringerModeExternal:I

    iget v6, p0, Lcom/android/systemui/volume/oneui/VolumeDialogStateModel;->zenMode:I

    iget v7, p0, Lcom/android/systemui/volume/oneui/VolumeDialogStateModel;->activeStream:I

    iget-boolean v8, p0, Lcom/android/systemui/volume/oneui/VolumeDialogStateModel;->disallowAlarms:Z

    iget-boolean v9, p0, Lcom/android/systemui/volume/oneui/VolumeDialogStateModel;->disallowMedia:Z

    iget-boolean v10, p0, Lcom/android/systemui/volume/oneui/VolumeDialogStateModel;->disallowSystem:Z

    iget-boolean v11, p0, Lcom/android/systemui/volume/oneui/VolumeDialogStateModel;->disallowRinger:Z

    iget-boolean v12, p0, Lcom/android/systemui/volume/oneui/VolumeDialogStateModel;->remoteMic:Z

    move v2, p1

    invoke-direct/range {v0 .. v12}, Lcom/android/systemui/volume/oneui/VolumeDialogStateModel;-><init>(ZZLjava/util/Map;IIIIZZZZZ)V

    return-object v0
.end method
