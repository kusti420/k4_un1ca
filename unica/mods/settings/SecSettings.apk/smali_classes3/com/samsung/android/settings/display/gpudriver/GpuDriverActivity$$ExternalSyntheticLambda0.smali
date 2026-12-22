.class public final synthetic Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity;

.field public final synthetic f$1:Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel$Entry;


# direct methods
.method public synthetic constructor <init>(Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity;Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel$Entry;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity$$ExternalSyntheticLambda0;->f$0:Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity;

    iput-object p2, p0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity$$ExternalSyntheticLambda0;->f$1:Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel$Entry;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity$$ExternalSyntheticLambda0;->f$0:Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity;

    iget-object p0, p0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity$$ExternalSyntheticLambda0;->f$1:Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel$Entry;

    invoke-virtual {v0, p0, p1, p2}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity;->lambda$confirmRemove$0$com-samsung-android-settings-display-gpudriver-GpuDriverActivity(Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel$Entry;Landroid/content/DialogInterface;I)V

    return-void
.end method
