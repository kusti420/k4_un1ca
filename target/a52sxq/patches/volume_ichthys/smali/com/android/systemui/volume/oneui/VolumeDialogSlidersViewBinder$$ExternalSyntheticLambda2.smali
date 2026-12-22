.class public final synthetic Lcom/android/systemui/volume/oneui/VolumeDialogSlidersViewBinder$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/widget/FrameLayout;

.field public final synthetic f$1:Ljava/lang/Boolean;


# direct methods
.method public synthetic constructor <init>(Landroid/widget/FrameLayout;Ljava/lang/Boolean;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersViewBinder$$ExternalSyntheticLambda2;->f$0:Landroid/widget/FrameLayout;

    iput-object p2, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersViewBinder$$ExternalSyntheticLambda2;->f$1:Ljava/lang/Boolean;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersViewBinder$$ExternalSyntheticLambda2;->f$0:Landroid/widget/FrameLayout;

    iget-object v1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersViewBinder$$ExternalSyntheticLambda2;->f$1:Ljava/lang/Boolean;

    invoke-static {v0, v1}, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersViewBinder;->lambda$bind$1(Landroid/widget/FrameLayout;Ljava/lang/Boolean;)V

    return-void
.end method
