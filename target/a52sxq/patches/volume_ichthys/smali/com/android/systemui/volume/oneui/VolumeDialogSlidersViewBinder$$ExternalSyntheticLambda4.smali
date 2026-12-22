.class public final synthetic Lcom/android/systemui/volume/oneui/VolumeDialogSlidersViewBinder$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/android/systemui/volume/oneui/OneUiExpandState$Listener;


# instance fields
.field public final synthetic f$0:Lcom/android/systemui/volume/oneui/VolumeDialogSlidersViewBinder;

.field public final synthetic f$1:Landroid/view/ViewGroup;


# direct methods
.method public synthetic constructor <init>(Lcom/android/systemui/volume/oneui/VolumeDialogSlidersViewBinder;Landroid/view/ViewGroup;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersViewBinder$$ExternalSyntheticLambda4;->f$0:Lcom/android/systemui/volume/oneui/VolumeDialogSlidersViewBinder;

    iput-object p2, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersViewBinder$$ExternalSyntheticLambda4;->f$1:Landroid/view/ViewGroup;

    return-void
.end method


# virtual methods
.method public final onExpandedChanged(Z)V
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersViewBinder$$ExternalSyntheticLambda4;->f$0:Lcom/android/systemui/volume/oneui/VolumeDialogSlidersViewBinder;

    iget-object v1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersViewBinder$$ExternalSyntheticLambda4;->f$1:Landroid/view/ViewGroup;

    invoke-virtual {v0, v1, p1}, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersViewBinder;->lambda$bind$2$com-android-systemui-volume-oneui-VolumeDialogSlidersViewBinder(Landroid/view/ViewGroup;Z)V

    return-void
.end method
