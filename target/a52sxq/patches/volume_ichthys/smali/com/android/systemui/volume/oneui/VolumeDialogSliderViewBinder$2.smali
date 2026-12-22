.class Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewBinder$2;
.super Ljava/lang/Object;
.source "VolumeDialogSliderViewBinder.java"

# interfaces
.implements Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$Callbacks;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewBinder;->bindSlider(Lcom/android/systemui/volume/oneui/DialogScope;Lcom/android/systemui/volume/oneui/VolumeDialogSliderType;Landroid/view/View;Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;Landroid/view/View;[Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$overscroll:Lcom/android/systemui/volume/oneui/VolumeDialogOverscrollViewModel;

.field final synthetic val$viewModel:Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel;

.field final synthetic val$visibility:Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor;


# direct methods
.method constructor <init>(Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel;Lcom/android/systemui/volume/oneui/VolumeDialogOverscrollViewModel;Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 60
    iput-object p1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewBinder$2;->val$viewModel:Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel;

    iput-object p2, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewBinder$2;->val$overscroll:Lcom/android/systemui/volume/oneui/VolumeDialogOverscrollViewModel;

    iput-object p3, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewBinder$2;->val$visibility:Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDragFinished()V
    .registers 2

    .line 80
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewBinder$2;->val$viewModel:Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel;

    invoke-virtual {v0}, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel;->onSliderDragFinished()V

    .line 81
    return-void
.end method

.method public onDragStarted()V
    .registers 2

    .line 75
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewBinder$2;->val$viewModel:Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel;

    invoke-virtual {v0}, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel;->onSliderDragStarted()V

    .line 76
    return-void
.end method

.method public onExpandClicked()V
    .registers 1

    .line 87
    invoke-static {}, Lcom/android/systemui/volume/oneui/OneUiExpandState;->toggle()V

    .line 88
    return-void
.end method

.method public onSwipeDismiss()V
    .registers 3

    .line 92
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewBinder$2;->val$visibility:Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor;->dismissDialog(I)V

    .line 93
    return-void
.end method

.method public onTouch(IFF)V
    .registers 5

    .line 97
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewBinder$2;->val$viewModel:Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel;

    invoke-virtual {v0, p1, p2, p3}, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel;->onTouchEvent(IFF)V

    .line 98
    return-void
.end method

.method public onValueChangeFinished(F)V
    .registers 3

    .line 70
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewBinder$2;->val$viewModel:Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel;

    invoke-virtual {v0, p1}, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel;->onSliderChangeFinished(F)V

    .line 71
    return-void
.end method

.method public onValueChanged(F)V
    .registers 5

    .line 63
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewBinder$2;->val$viewModel:Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel;

    invoke-virtual {v0}, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel;->value()Lcom/android/systemui/volume/oneui/VolumeDialogSliderStateModel;

    move-result-object v0

    .line 64
    if-eqz v0, :cond_11

    iget-object v1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewBinder$2;->val$overscroll:Lcom/android/systemui/volume/oneui/VolumeDialogOverscrollViewModel;

    iget v2, v0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderStateModel;->rangeStart:F

    iget v0, v0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderStateModel;->rangeEnd:F

    invoke-virtual {v1, p1, v2, v0}, Lcom/android/systemui/volume/oneui/VolumeDialogOverscrollViewModel;->setSlider(FFF)V

    .line 65
    :cond_11
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewBinder$2;->val$viewModel:Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel;

    const/4 v1, 0x1

    invoke-virtual {v0, p1, v1}, Lcom/android/systemui/volume/oneui/VolumeDialogSliderViewModel;->setStreamVolume(FZ)V

    .line 66
    return-void
.end method
