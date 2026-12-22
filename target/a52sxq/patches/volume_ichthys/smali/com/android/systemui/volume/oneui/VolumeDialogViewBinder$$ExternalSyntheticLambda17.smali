.class public final synthetic Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder$$ExternalSyntheticLambda17;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/view/WindowInsets;

.field public final synthetic f$1:Landroid/view/View;


# direct methods
.method public synthetic constructor <init>(Landroid/view/WindowInsets;Landroid/view/View;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder$$ExternalSyntheticLambda17;->f$0:Landroid/view/WindowInsets;

    iput-object p2, p0, Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder$$ExternalSyntheticLambda17;->f$1:Landroid/view/View;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder$$ExternalSyntheticLambda17;->f$0:Landroid/view/WindowInsets;

    iget-object v1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder$$ExternalSyntheticLambda17;->f$1:Landroid/view/View;

    invoke-static {v0, v1}, Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder;->lambda$bind$8(Landroid/view/WindowInsets;Landroid/view/View;)V

    return-void
.end method
