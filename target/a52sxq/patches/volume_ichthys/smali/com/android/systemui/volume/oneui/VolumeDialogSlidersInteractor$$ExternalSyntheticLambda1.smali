.class public final synthetic Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/Comparator;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 3

    .line 0
    check-cast p1, Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;

    check-cast p2, Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;

    invoke-static {p1, p2}, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor;->lambda$static$0(Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;)I

    move-result p1

    return p1
.end method
