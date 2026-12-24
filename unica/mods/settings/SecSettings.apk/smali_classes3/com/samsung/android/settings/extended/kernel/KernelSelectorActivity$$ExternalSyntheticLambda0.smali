.class public final synthetic Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;


# direct methods
.method public synthetic constructor <init>(Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;Ljava/lang/String;Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity$$ExternalSyntheticLambda0;->f$0:Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;

    iput-object p2, p0, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity$$ExternalSyntheticLambda0;->f$1:Ljava/lang/String;

    iput-object p3, p0, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity$$ExternalSyntheticLambda0;->f$2:Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .registers 5

    .line 0
    iget-object v0, p0, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity$$ExternalSyntheticLambda0;->f$0:Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;

    iget-object v1, p0, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity$$ExternalSyntheticLambda0;->f$1:Ljava/lang/String;

    iget-object p0, p0, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity$$ExternalSyntheticLambda0;->f$2:Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;

    invoke-virtual {v0, v1, p0, p1, p2}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->lambda$confirmChecked$0$com-samsung-android-settings-extended-kernel-KernelSelectorActivity(Ljava/lang/String;Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;Landroid/content/DialogInterface;I)V

    return-void
.end method
