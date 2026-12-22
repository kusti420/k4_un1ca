.class public final Lcom/android/systemui/volume/oneui/VolumeDialogSliderStateModel;
.super Ljava/lang/Object;
.source "VolumeDialogSliderStateModel.java"


# instance fields
.field public final icon:I

.field public final isDisabled:Z

.field public final label:Ljava/lang/String;

.field public final rangeEnd:F

.field public final rangeStart:F

.field final routeGeneration:I

.field public final value:F


# direct methods
.method public constructor <init>(FZFFILjava/lang/String;)V
    .registers 15

    .line 20
    const/4 v7, 0x0

    move-object v0, p0

    move v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move v5, p5

    move-object v6, p6

    invoke-direct/range {v0 .. v7}, Lcom/android/systemui/volume/oneui/VolumeDialogSliderStateModel;-><init>(FZFFILjava/lang/String;I)V

    .line 21
    return-void
.end method

.method constructor <init>(FZFFILjava/lang/String;I)V
    .registers 8

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 25
    iput p7, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderStateModel;->routeGeneration:I

    .line 26
    iput p1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderStateModel;->value:F

    .line 27
    iput-boolean p2, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderStateModel;->isDisabled:Z

    .line 28
    iput p3, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderStateModel;->rangeStart:F

    .line 29
    iput p4, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderStateModel;->rangeEnd:F

    .line 30
    iput p5, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderStateModel;->icon:I

    .line 31
    iput-object p6, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderStateModel;->label:Ljava/lang/String;

    .line 32
    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 5

    .line 36
    instance-of v0, p1, Lcom/android/systemui/volume/oneui/VolumeDialogSliderStateModel;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return v1

    .line 37
    :cond_6
    check-cast p1, Lcom/android/systemui/volume/oneui/VolumeDialogSliderStateModel;

    .line 38
    iget v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderStateModel;->value:F

    iget v2, p1, Lcom/android/systemui/volume/oneui/VolumeDialogSliderStateModel;->value:F

    invoke-static {v0, v2}, Ljava/lang/Float;->compare(FF)I

    move-result v0

    if-nez v0, :cond_44

    iget-boolean v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderStateModel;->isDisabled:Z

    iget-boolean v2, p1, Lcom/android/systemui/volume/oneui/VolumeDialogSliderStateModel;->isDisabled:Z

    if-ne v0, v2, :cond_44

    iget v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderStateModel;->rangeStart:F

    iget v2, p1, Lcom/android/systemui/volume/oneui/VolumeDialogSliderStateModel;->rangeStart:F

    .line 39
    invoke-static {v0, v2}, Ljava/lang/Float;->compare(FF)I

    move-result v0

    if-nez v0, :cond_44

    iget v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderStateModel;->rangeEnd:F

    iget v2, p1, Lcom/android/systemui/volume/oneui/VolumeDialogSliderStateModel;->rangeEnd:F

    invoke-static {v0, v2}, Ljava/lang/Float;->compare(FF)I

    move-result v0

    if-nez v0, :cond_44

    iget v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderStateModel;->routeGeneration:I

    iget v2, p1, Lcom/android/systemui/volume/oneui/VolumeDialogSliderStateModel;->routeGeneration:I

    if-ne v0, v2, :cond_44

    iget v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderStateModel;->icon:I

    iget v2, p1, Lcom/android/systemui/volume/oneui/VolumeDialogSliderStateModel;->icon:I

    if-ne v0, v2, :cond_44

    iget-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderStateModel;->label:Ljava/lang/String;

    iget-object p1, p1, Lcom/android/systemui/volume/oneui/VolumeDialogSliderStateModel;->label:Ljava/lang/String;

    .line 40
    invoke-static {v0, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_44

    const/4 v1, 0x1

    goto :goto_45

    :cond_44
    nop

    .line 38
    :goto_45
    return v1
.end method

.method public hashCode()I
    .registers 9

    .line 45
    iget v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderStateModel;->value:F

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    iget-boolean v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderStateModel;->isDisabled:Z

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    iget v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderStateModel;->rangeStart:F

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    iget v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderStateModel;->rangeEnd:F

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v4

    iget v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderStateModel;->icon:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    iget-object v6, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderStateModel;->label:Ljava/lang/String;

    iget v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderStateModel;->routeGeneration:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    filled-new-array/range {v1 .. v7}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 9

    .line 50
    iget v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderStateModel;->value:F

    iget v1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderStateModel;->rangeStart:F

    iget v2, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderStateModel;->rangeEnd:F

    iget-boolean v3, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderStateModel;->isDisabled:Z

    if-eqz v3, :cond_d

    const-string v3, " disabled"

    goto :goto_f

    :cond_d
    const-string v3, ""

    :goto_f
    iget v4, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderStateModel;->icon:I

    iget-object v5, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderStateModel;->label:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "SliderState("

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v6, " ["

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ".."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " icon="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
