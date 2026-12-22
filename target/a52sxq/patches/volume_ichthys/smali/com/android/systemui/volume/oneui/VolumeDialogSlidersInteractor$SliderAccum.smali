.class final Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor$SliderAccum;
.super Ljava/lang/Object;
.source "VolumeDialogSlidersInteractor.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "SliderAccum"
.end annotation


# instance fields
.field final expanded:Z

.field final types:Ljava/util/LinkedHashSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedHashSet<",
            "Lcom/android/systemui/volume/oneui/VolumeDialogSliderType;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Ljava/util/LinkedHashSet;Z)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/LinkedHashSet<",
            "Lcom/android/systemui/volume/oneui/VolumeDialogSliderType;",
            ">;Z)V"
        }
    .end annotation

    .line 62
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 63
    iput-object p1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor$SliderAccum;->types:Ljava/util/LinkedHashSet;

    .line 64
    iput-boolean p2, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor$SliderAccum;->expanded:Z

    .line 65
    return-void
.end method
