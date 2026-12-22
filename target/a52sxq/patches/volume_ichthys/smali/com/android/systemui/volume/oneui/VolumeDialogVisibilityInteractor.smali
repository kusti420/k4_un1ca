.class public final Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor;
.super Ljava/lang/Object;
.source "VolumeDialogVisibilityInteractor.java"

# interfaces
.implements Lcom/android/systemui/volume/oneui/VolumeDialogCallbacksInteractor$Listener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor$Model;,
        Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor$Listener;,
        Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor$RecommendedTimeout;
    }
.end annotation


# static fields
.field static final DEFAULT_TIMEOUT_MS:I = 0xbb8

.field public static final DISMISS_REASON_TIMEOUT:I = 0x3

.field public static final DISMISS_REASON_TOUCH_OUTSIDE:I = 0x1

.field public static final DISMISS_REASON_UNKNOWN:I = 0x0

.field static final EXPANDED_TIMEOUT_MS:I = 0x1388

.field static final FLAG_CONTENT_CONTROLS:I = 0x4

.field static final FLAG_CONTENT_TEXT:I = 0x2

.field static final VOLUME_DIALOG_DISMISS_TIMEOUT:Ljava/lang/String; = "volume_dialog_dismiss_timeout"


# instance fields
.field private final accessibilityManager:Landroid/view/accessibility/AccessibilityManager;

.field private final controller:Lcom/android/systemui/plugins/VolumeDialogController;

.field private final handler:Landroid/os/Handler;

.field private final listeners:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor$Listener;",
            ">;"
        }
    .end annotation
.end field

.field private model:Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor$Model;

.field private final resolver:Landroid/content/ContentResolver;

.field private final safetyWarningShowing:Ljava/util/function/BooleanSupplier;

.field private final stateInteractor:Lcom/android/systemui/volume/oneui/VolumeDialogStateInteractor;

.field private final timeout:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Lcom/android/systemui/volume/oneui/VolumeDialogCallbacksInteractor;Lcom/android/systemui/plugins/VolumeDialogController;Lcom/android/systemui/volume/oneui/VolumeDialogStateInteractor;Landroid/content/ContentResolver;Landroid/view/accessibility/AccessibilityManager;Ljava/util/function/BooleanSupplier;)V
    .registers 9

    .line 70
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 64
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor;->listeners:Ljava/util/ArrayList;

    .line 65
    new-instance v0, Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor$Model;

    const/4 v1, 0x0

    invoke-direct {v0, v1, v1}, Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor$Model;-><init>(II)V

    iput-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor;->model:Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor$Model;

    .line 66
    new-instance v0, Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor$$ExternalSyntheticLambda0;-><init>(Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor;)V

    iput-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor;->timeout:Ljava/lang/Runnable;

    .line 71
    iput-object p2, p0, Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor;->controller:Lcom/android/systemui/plugins/VolumeDialogController;

    .line 72
    iput-object p3, p0, Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor;->stateInteractor:Lcom/android/systemui/volume/oneui/VolumeDialogStateInteractor;

    .line 73
    iput-object p4, p0, Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor;->resolver:Landroid/content/ContentResolver;

    .line 74
    iput-object p5, p0, Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor;->accessibilityManager:Landroid/view/accessibility/AccessibilityManager;

    .line 75
    iput-object p6, p0, Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor;->safetyWarningShowing:Ljava/util/function/BooleanSupplier;

    .line 76
    iget-object p2, p1, Lcom/android/systemui/volume/oneui/VolumeDialogCallbacksInteractor;->mainHandler:Landroid/os/Handler;

    iput-object p2, p0, Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor;->handler:Landroid/os/Handler;

    .line 77
    invoke-virtual {p1, p0}, Lcom/android/systemui/volume/oneui/VolumeDialogCallbacksInteractor;->observe(Lcom/android/systemui/volume/oneui/VolumeDialogCallbacksInteractor$Listener;)Ljava/lang/Runnable;

    .line 80
    new-instance p1, Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor$$ExternalSyntheticLambda1;

    invoke-direct {p1, p0}, Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor$$ExternalSyntheticLambda1;-><init>(Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor;)V

    invoke-static {p1}, Lcom/android/systemui/volume/oneui/OneUiExpandState;->observeChanges(Lcom/android/systemui/volume/oneui/OneUiExpandState$Listener;)Ljava/lang/Runnable;

    .line 81
    return-void
.end method

.method private computeTimeout()I
    .registers 7

    .line 140
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor;->resolver:Landroid/content/ContentResolver;

    const-string v1, "volume_dialog_dismiss_timeout"

    const/16 v2, 0xbb8

    invoke-static {v0, v1, v2}, Lcom/android/systemui/volume/oneui/VolumeUserSettings;->timeout(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    .line 141
    iget-object v1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor;->stateInteractor:Lcom/android/systemui/volume/oneui/VolumeDialogStateInteractor;

    invoke-virtual {v1}, Lcom/android/systemui/volume/oneui/VolumeDialogStateInteractor;->value()Lcom/android/systemui/volume/oneui/VolumeDialogStateModel;

    move-result-object v1

    .line 142
    nop

    .line 144
    :try_start_11
    iget-object v2, p0, Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor;->safetyWarningShowing:Ljava/util/function/BooleanSupplier;

    invoke-interface {v2}, Ljava/util/function/BooleanSupplier;->getAsBoolean()Z

    move-result v2
    :try_end_17
    .catch Ljava/lang/RuntimeException; {:try_start_11 .. :try_end_17} :catch_18

    .line 146
    goto :goto_1a

    .line 145
    :catch_18
    move-exception v2

    const/4 v2, 0x0

    .line 147
    :goto_1a
    invoke-static {}, Lcom/android/systemui/volume/oneui/OneUiExpandState;->expanded()Z

    move-result v3

    iget-boolean v1, v1, Lcom/android/systemui/volume/oneui/VolumeDialogStateModel;->isHovering:Z

    iget-object v4, p0, Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor;->accessibilityManager:Landroid/view/accessibility/AccessibilityManager;

    .line 148
    invoke-static {v4}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v5, Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor$$ExternalSyntheticLambda3;

    invoke-direct {v5, v4}, Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor$$ExternalSyntheticLambda3;-><init>(Landroid/view/accessibility/AccessibilityManager;)V

    .line 147
    invoke-static {v3, v0, v1, v2, v5}, Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor;->computeTimeout(ZIZZLcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor$RecommendedTimeout;)I

    move-result v0

    return v0
.end method

.method static computeTimeout(ZIZZLcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor$RecommendedTimeout;)I
    .registers 5

    .line 165
    if-eqz p0, :cond_8

    const/16 p0, 0x1388

    invoke-static {p0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 166
    :cond_8
    const/4 p0, 0x4

    if-eqz p2, :cond_10

    .line 167
    invoke-interface {p4, p1, p0}, Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor$RecommendedTimeout;->get(II)I

    move-result p0

    return p0

    .line 168
    :cond_10
    if-eqz p3, :cond_18

    .line 169
    const/4 p0, 0x6

    invoke-interface {p4, p1, p0}, Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor$RecommendedTimeout;->get(II)I

    move-result p0

    return p0

    .line 171
    :cond_18
    invoke-interface {p4, p1, p0}, Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor$RecommendedTimeout;->get(II)I

    move-result p0

    return p0
.end method

.method private updateVisibility(Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor$Model;)V
    .registers 5

    .line 132
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor;->model:Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor$Model;

    iget v0, v0, Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor$Model;->kind:I

    iget v1, p1, Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor$Model;->kind:I

    if-ne v0, v1, :cond_9

    return-void

    .line 133
    :cond_9
    iput-object p1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor;->model:Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor$Model;

    .line 134
    invoke-virtual {p0}, Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor;->isVisible()Z

    move-result v0

    if-nez v0, :cond_18

    iget-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor;->timeout:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 135
    :cond_18
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor;->controller:Lcom/android/systemui/plugins/VolumeDialogController;

    iget v1, p1, Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor$Model;->kind:I

    const/4 v2, 0x1

    if-ne v1, v2, :cond_20

    goto :goto_21

    :cond_20
    const/4 v2, 0x0

    :goto_21
    invoke-interface {v0, v2}, Lcom/android/systemui/plugins/VolumeDialogController;->notifyVisible(Z)V

    .line 136
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor;->listeners:Ljava/util/ArrayList;

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_2f
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3f

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor$Listener;

    invoke-interface {v1, p1}, Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor$Listener;->onVisibility(Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor$Model;)V

    goto :goto_2f

    .line 137
    :cond_3f
    return-void
.end method


# virtual methods
.method public dismissDialog(I)V
    .registers 4

    .line 119
    new-instance v0, Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor$Model;

    const/4 v1, 0x2

    invoke-direct {v0, v1, p1}, Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor$Model;-><init>(II)V

    invoke-direct {p0, v0}, Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor;->updateVisibility(Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor$Model;)V

    .line 120
    return-void
.end method

.method public isVisible()Z
    .registers 3

    .line 88
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor;->model:Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor$Model;

    iget v0, v0, Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor$Model;->kind:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_8

    goto :goto_9

    :cond_8
    const/4 v1, 0x0

    :goto_9
    return v1
.end method

.method synthetic lambda$new$0$com-android-systemui-volume-oneui-VolumeDialogVisibilityInteractor()V
    .registers 2

    .line 66
    new-instance v0, Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0}, Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor$$ExternalSyntheticLambda2;-><init>(Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor;)V

    invoke-static {v0}, Lcom/android/systemui/volume/oneui/OneUiVolume;->safe(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$new$1$com-android-systemui-volume-oneui-VolumeDialogVisibilityInteractor()V
    .registers 2

    .line 66
    const/4 v0, 0x3

    invoke-virtual {p0, v0}, Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor;->dismissDialog(I)V

    return-void
.end method

.method synthetic lambda$new$2$com-android-systemui-volume-oneui-VolumeDialogVisibilityInteractor(Z)V
    .registers 2

    .line 80
    new-instance p1, Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor$$ExternalSyntheticLambda4;

    invoke-direct {p1, p0}, Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor$$ExternalSyntheticLambda4;-><init>(Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor;)V

    invoke-static {p1}, Lcom/android/systemui/volume/oneui/OneUiVolume;->safe(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$observe$0$com-android-systemui-volume-oneui-VolumeDialogVisibilityInteractor(Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor$Listener;)V
    .registers 3

    .line 94
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor;->listeners:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method public observe(Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor$Listener;)Ljava/lang/Runnable;
    .registers 3

    .line 92
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor;->listeners:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 93
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor;->model:Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor$Model;

    invoke-interface {p1, v0}, Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor$Listener;->onVisibility(Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor$Model;)V

    .line 94
    new-instance v0, Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor$$ExternalSyntheticLambda5;

    invoke-direct {v0, p0, p1}, Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor$$ExternalSyntheticLambda5;-><init>(Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor;Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor$Listener;)V

    return-object v0
.end method

.method public onDismissRequested(I)V
    .registers 4

    .line 106
    new-instance v0, Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor$Model;

    const/4 v1, 0x2

    invoke-direct {v0, v1, p1}, Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor$Model;-><init>(II)V

    invoke-direct {p0, v0}, Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor;->updateVisibility(Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor$Model;)V

    .line 107
    return-void
.end method

.method public onScreenOff()V
    .registers 3

    .line 111
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor;->model:Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor$Model;

    iget v0, v0, Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor$Model;->kind:I

    if-nez v0, :cond_7

    return-void

    .line 112
    :cond_7
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor;->dismissDialog(I)V

    .line 114
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor;->listeners:Ljava/util/ArrayList;

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_16
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_26

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor$Listener;

    invoke-interface {v1}, Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor$Listener;->onScreenOff()V

    goto :goto_16

    .line 115
    :cond_26
    return-void
.end method

.method public onShowRequested(IZI)V
    .registers 4

    .line 99
    invoke-static {p2}, Lcom/android/systemui/volume/oneui/OneUiExpandState;->setKeyguardLocked(Z)V

    .line 100
    new-instance p2, Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor$Model;

    const/4 p3, 0x1

    invoke-direct {p2, p3, p1}, Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor$Model;-><init>(II)V

    invoke-direct {p0, p2}, Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor;->updateVisibility(Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor$Model;)V

    .line 101
    invoke-virtual {p0}, Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor;->resetDismissTimeout()V

    .line 102
    return-void
.end method

.method public resetDismissTimeout()V
    .registers 5

    .line 124
    invoke-virtual {p0}, Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor;->isVisible()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 125
    :cond_7
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor;->controller:Lcom/android/systemui/plugins/VolumeDialogController;

    invoke-interface {v0}, Lcom/android/systemui/plugins/VolumeDialogController;->userActivity()V

    .line 126
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor;->timeout:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 127
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor;->timeout:Ljava/lang/Runnable;

    invoke-direct {p0}, Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor;->computeTimeout()I

    move-result v2

    int-to-long v2, v2

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 128
    return-void
.end method

.method public value()Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor$Model;
    .registers 2

    .line 84
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor;->model:Lcom/android/systemui/volume/oneui/VolumeDialogVisibilityInteractor$Model;

    return-object v0
.end method
