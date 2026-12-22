.class public final Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor$VolumeDialogSlidersModel;
.super Ljava/lang/Object;
.source "VolumeDialogSlidersInteractor.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "VolumeDialogSlidersModel"
.end annotation


# instance fields
.field public final floatingSliders:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/android/systemui/volume/oneui/VolumeDialogSliderType;",
            ">;"
        }
    .end annotation
.end field

.field public final slider:Lcom/android/systemui/volume/oneui/VolumeDialogSliderType;


# direct methods
.method constructor <init>(Lcom/android/systemui/volume/oneui/VolumeDialogSliderType;Ljava/util/List;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/systemui/volume/oneui/VolumeDialogSliderType;",
            "Ljava/util/List<",
            "Lcom/android/systemui/volume/oneui/VolumeDialogSliderType;",
            ">;)V"
        }
    .end annotation

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 26
    iput-object p1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor$VolumeDialogSlidersModel;->slider:Lcom/android/systemui/volume/oneui/VolumeDialogSliderType;

    .line 27
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1, p2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-static {p1}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor$VolumeDialogSlidersModel;->floatingSliders:Ljava/util/List;

    .line 28
    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 5

    .line 32
    instance-of v0, p1, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor$VolumeDialogSlidersModel;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return v1

    .line 33
    :cond_6
    check-cast p1, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor$VolumeDialogSlidersModel;

    .line 34
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor$VolumeDialogSlidersModel;->slider:Lcom/android/systemui/volume/oneui/VolumeDialogSliderType;

    iget-object v2, p1, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor$VolumeDialogSlidersModel;->slider:Lcom/android/systemui/volume/oneui/VolumeDialogSliderType;

    invoke-virtual {v0, v2}, Lcom/android/systemui/volume/oneui/VolumeDialogSliderType;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1d

    iget-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor$VolumeDialogSlidersModel;->floatingSliders:Ljava/util/List;

    iget-object p1, p1, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor$VolumeDialogSlidersModel;->floatingSliders:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1d

    const/4 v1, 0x1

    :cond_1d
    return v1
.end method

.method public hashCode()I
    .registers 3

    .line 39
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor$VolumeDialogSlidersModel;->slider:Lcom/android/systemui/volume/oneui/VolumeDialogSliderType;

    iget-object v1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor$VolumeDialogSlidersModel;->floatingSliders:Ljava/util/List;

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    .line 44
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor$VolumeDialogSlidersModel;->slider:Lcom/android/systemui/volume/oneui/VolumeDialogSliderType;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor$VolumeDialogSlidersModel;->floatingSliders:Ljava/util/List;

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " + "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
