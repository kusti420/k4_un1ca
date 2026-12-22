.class Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel$1;
.super Ljava/lang/Object;
.source "VolumeDialogSliderViewModel.java"

# interfaces
.implements Lcom/android/systemui/volume/oneui/VolumeDialogCallbacksInteractor$Listener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel;-><init>(Landroid/content/Context;Lcom/android/systemui/volume/oneui/DialogScope;Lcom/android/systemui/volume/oneui/VolumeDialogSliderType;Lcom/android/systemui/volume/oneui/VolumeDialogSliderInteractor;Lcom/android/systemui/volume/oneui/VolumeDialogStateInteractor;Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor;Lcom/android/systemui/volume/oneui/VolumeDialogCallbacksInteractor;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel;

.field final synthetic val$visibilityInteractor:Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor;


# direct methods
.method constructor <init>(Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel;Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 67
    iput-object p2, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel$1;->val$visibilityInteractor:Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor;

    iput-object p1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel$1;->this$0:Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onVolumeChangedFromKey()V
    .registers 2

    .line 70
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel$1;->val$visibilityInteractor:Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor;

    invoke-virtual {v0}, Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor;->resetDismissTimeout()V

    .line 71
    return-void
.end method
