.class public final synthetic Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity$$ExternalSyntheticLambda9;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;

.field public final synthetic f$1:Ljava/util/List;


# direct methods
.method public synthetic constructor <init>(Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;Ljava/util/List;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity$$ExternalSyntheticLambda9;->f$0:Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;

    iput-object p2, p0, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity$$ExternalSyntheticLambda9;->f$1:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity$$ExternalSyntheticLambda9;->f$0:Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;

    iget-object p0, p0, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity$$ExternalSyntheticLambda9;->f$1:Ljava/util/List;

    invoke-virtual {v0, p0, p1, p2}, Lcom/samsung/android/settings/extended/kernel/KernelSelectorActivity;->lambda$showList$0$com-samsung-android-settings-extended-kernel-KernelSelectorActivity(Ljava/util/List;Landroid/content/DialogInterface;I)V

    return-void
.end method
