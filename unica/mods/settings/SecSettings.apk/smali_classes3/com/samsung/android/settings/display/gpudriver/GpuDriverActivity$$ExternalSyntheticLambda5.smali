.class public final synthetic Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity;

.field public final synthetic f$1:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity;Ljava/lang/String;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity$$ExternalSyntheticLambda5;->f$0:Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity;

    iput-object p2, p0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity$$ExternalSyntheticLambda5;->f$1:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity$$ExternalSyntheticLambda5;->f$0:Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity;

    iget-object p0, p0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity$$ExternalSyntheticLambda5;->f$1:Ljava/lang/String;

    invoke-virtual {v0, p0, p1, p2}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverActivity;->lambda$showResult$0$com-samsung-android-settings-display-gpudriver-GpuDriverActivity(Ljava/lang/String;Landroid/content/DialogInterface;I)V

    return-void
.end method
