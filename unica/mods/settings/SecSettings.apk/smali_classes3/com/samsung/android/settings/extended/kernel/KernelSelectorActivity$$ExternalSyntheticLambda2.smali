.class public final synthetic Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;

.field public final synthetic f$1:Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;

.field public final synthetic f$2:Z


# direct methods
.method public synthetic constructor <init>(Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;Z)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity$$ExternalSyntheticLambda2;->f$0:Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;

    iput-object p2, p0, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity$$ExternalSyntheticLambda2;->f$1:Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;

    iput-boolean p3, p0, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity$$ExternalSyntheticLambda2;->f$2:Z

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity$$ExternalSyntheticLambda2;->f$0:Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;

    iget-object v1, p0, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity$$ExternalSyntheticLambda2;->f$1:Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;

    iget-boolean p0, p0, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity$$ExternalSyntheticLambda2;->f$2:Z

    invoke-virtual {v0, v1, p0}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->lambda$run$0$com-samsung-android-settings-extended-kernel-KernelSelectorActivity(Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;Z)V

    return-void
.end method
