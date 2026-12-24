.class public final synthetic Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;

.field public final synthetic f$1:Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;

.field public final synthetic f$2:Landroid/os/Handler;

.field public final synthetic f$3:Ljava/lang/Runnable;

.field public final synthetic f$4:Landroid/app/ProgressDialog;


# direct methods
.method public synthetic constructor <init>(Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;Landroid/os/Handler;Ljava/lang/Runnable;Landroid/app/ProgressDialog;)V
    .registers 6

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity$$ExternalSyntheticLambda4;->f$0:Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;

    iput-object p2, p0, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity$$ExternalSyntheticLambda4;->f$1:Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;

    iput-object p3, p0, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity$$ExternalSyntheticLambda4;->f$2:Landroid/os/Handler;

    iput-object p4, p0, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity$$ExternalSyntheticLambda4;->f$3:Ljava/lang/Runnable;

    iput-object p5, p0, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity$$ExternalSyntheticLambda4;->f$4:Landroid/app/ProgressDialog;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 5

    .line 0
    iget-object v0, p0, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity$$ExternalSyntheticLambda4;->f$0:Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;

    iget-object v1, p0, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity$$ExternalSyntheticLambda4;->f$1:Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;

    iget-object v2, p0, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity$$ExternalSyntheticLambda4;->f$2:Landroid/os/Handler;

    iget-object v3, p0, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity$$ExternalSyntheticLambda4;->f$3:Ljava/lang/Runnable;

    iget-object p0, p0, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity$$ExternalSyntheticLambda4;->f$4:Landroid/app/ProgressDialog;

    invoke-virtual {v0, v1, v2, v3, p0}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->lambda$confirm$2$com-samsung-android-settings-extended-kernel-KernelSelectorActivity(Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;Landroid/os/Handler;Ljava/lang/Runnable;Landroid/app/ProgressDialog;)V

    return-void
.end method
