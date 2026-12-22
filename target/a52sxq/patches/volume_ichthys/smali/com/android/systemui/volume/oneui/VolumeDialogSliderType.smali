.class public final Lcom/android/systemui/volume/oneui/VolumeDialogSliderType;
.super Ljava/lang/Object;
.source "VolumeDialogSliderType.java"


# static fields
.field public static final AUDIO_SHARING_STREAM:I = 0x2

.field public static final REMOTE_MEDIA_STREAM:I = 0x1

.field public static final STREAM:I


# instance fields
.field public final audioStream:I

.field public final kind:I


# direct methods
.method public constructor <init>(II)V
    .registers 3

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 16
    iput p1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderType;->kind:I

    .line 17
    iput p2, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderType;->audioStream:I

    .line 18
    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 5

    .line 22
    instance-of v0, p1, Lcom/android/systemui/volume/oneui/VolumeDialogSliderType;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return v1

    .line 23
    :cond_6
    check-cast p1, Lcom/android/systemui/volume/oneui/VolumeDialogSliderType;

    .line 24
    iget v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderType;->kind:I

    iget v2, p1, Lcom/android/systemui/volume/oneui/VolumeDialogSliderType;->kind:I

    if-ne v0, v2, :cond_15

    iget v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderType;->audioStream:I

    iget p1, p1, Lcom/android/systemui/volume/oneui/VolumeDialogSliderType;->audioStream:I

    if-ne v0, p1, :cond_15

    const/4 v1, 0x1

    :cond_15
    return v1
.end method

.method public hashCode()I
    .registers 3

    .line 29
    iget v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderType;->kind:I

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderType;->audioStream:I

    add-int/2addr v0, v1

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    .line 34
    iget v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderType;->kind:I

    if-nez v0, :cond_7

    const-string v0, "Stream("

    goto :goto_11

    :cond_7
    iget v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderType;->kind:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_f

    const-string v0, "Remote("

    goto :goto_11

    :cond_f
    const-string v0, "Sharing("

    :goto_11
    iget v1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderType;->audioStream:I

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
