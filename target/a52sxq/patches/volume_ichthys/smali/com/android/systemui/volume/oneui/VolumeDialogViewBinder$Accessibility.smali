.class final Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder$Accessibility;
.super Landroid/view/View$AccessibilityDelegate;
.source "VolumeDialogViewBinder.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Accessibility"
.end annotation


# instance fields
.field private final viewModel:Lcom/android/systemui/volume/oneui/VolumeDialogViewModel;


# direct methods
.method constructor <init>(Lcom/android/systemui/volume/oneui/VolumeDialogViewModel;)V
    .registers 2

    .line 169
    invoke-direct {p0}, Landroid/view/View$AccessibilityDelegate;-><init>()V

    .line 170
    iput-object p1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder$Accessibility;->viewModel:Lcom/android/systemui/volume/oneui/VolumeDialogViewModel;

    .line 171
    return-void
.end method


# virtual methods
.method public dispatchPopulateAccessibilityEvent(Landroid/view/View;Landroid/view/accessibility/AccessibilityEvent;)Z
    .registers 4

    .line 176
    iget-object p1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder$Accessibility;->viewModel:Lcom/android/systemui/volume/oneui/VolumeDialogViewModel;

    invoke-virtual {p1}, Lcom/android/systemui/volume/oneui/VolumeDialogViewModel;->dialogTitle()Ljava/lang/String;

    move-result-object p1

    .line 177
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_13

    invoke-virtual {p2}, Landroid/view/accessibility/AccessibilityEvent;->getText()Ljava/util/List;

    move-result-object p2

    invoke-interface {p2, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 178
    :cond_13
    const/4 p1, 0x1

    return p1
.end method

.method public onRequestSendAccessibilityEvent(Landroid/view/ViewGroup;Landroid/view/View;Landroid/view/accessibility/AccessibilityEvent;)Z
    .registers 6

    .line 183
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder$Accessibility;->viewModel:Lcom/android/systemui/volume/oneui/VolumeDialogViewModel;

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder$Accessibility$$ExternalSyntheticLambda0;

    invoke-direct {v1, v0}, Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder$Accessibility$$ExternalSyntheticLambda0;-><init>(Lcom/android/systemui/volume/oneui/VolumeDialogViewModel;)V

    invoke-static {v1}, Lcom/android/systemui/volume/oneui/OneUiVolume;->safe(Ljava/lang/Runnable;)V

    .line 184
    invoke-super {p0, p1, p2, p3}, Landroid/view/View$AccessibilityDelegate;->onRequestSendAccessibilityEvent(Landroid/view/ViewGroup;Landroid/view/View;Landroid/view/accessibility/AccessibilityEvent;)Z

    move-result p1

    return p1
.end method
