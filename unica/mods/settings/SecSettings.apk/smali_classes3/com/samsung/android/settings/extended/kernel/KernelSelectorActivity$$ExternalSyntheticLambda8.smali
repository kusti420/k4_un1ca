.class public final synthetic Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity$$ExternalSyntheticLambda8;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;

.field public final synthetic f$1:Landroid/os/Handler;

.field public final synthetic f$2:Ljava/lang/Runnable;

.field public final synthetic f$3:Landroid/app/ProgressDialog;

.field public final synthetic f$4:Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;

.field public final synthetic f$5:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;Landroid/os/Handler;Ljava/lang/Runnable;Landroid/app/ProgressDialog;Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;Ljava/lang/String;)V
    .registers 7

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity$$ExternalSyntheticLambda8;->f$0:Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;

    iput-object p2, p0, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity$$ExternalSyntheticLambda8;->f$1:Landroid/os/Handler;

    iput-object p3, p0, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity$$ExternalSyntheticLambda8;->f$2:Ljava/lang/Runnable;

    iput-object p4, p0, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity$$ExternalSyntheticLambda8;->f$3:Landroid/app/ProgressDialog;

    iput-object p5, p0, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity$$ExternalSyntheticLambda8;->f$4:Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;

    iput-object p6, p0, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity$$ExternalSyntheticLambda8;->f$5:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 7

    .line 0
    iget-object v0, p0, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity$$ExternalSyntheticLambda8;->f$0:Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;

    iget-object v1, p0, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity$$ExternalSyntheticLambda8;->f$1:Landroid/os/Handler;

    iget-object v2, p0, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity$$ExternalSyntheticLambda8;->f$2:Ljava/lang/Runnable;

    iget-object v3, p0, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity$$ExternalSyntheticLambda8;->f$3:Landroid/app/ProgressDialog;

    iget-object v4, p0, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity$$ExternalSyntheticLambda8;->f$4:Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;

    iget-object v5, p0, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity$$ExternalSyntheticLambda8;->f$5:Ljava/lang/String;

    invoke-virtual/range {v0 .. v5}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->lambda$confirm$3$com-samsung-android-settings-extended-kernel-KernelSelectorActivity(Landroid/os/Handler;Ljava/lang/Runnable;Landroid/app/ProgressDialog;Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;Ljava/lang/String;)V

    return-void
.end method
