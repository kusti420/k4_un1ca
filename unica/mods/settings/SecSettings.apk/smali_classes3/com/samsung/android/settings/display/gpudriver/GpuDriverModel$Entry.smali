.class final Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel$Entry;
.super Ljava/lang/Object;
.source "GpuDriverModel.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Entry"
.end annotation


# instance fields
.field final external:Z

.field final id:Ljava/lang/String;

.field final kind:I

.field final label:Ljava/lang/String;

.field final module:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;ILjava/lang/String;ZLjava/lang/String;)V
    .registers 6

    .line 63
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 64
    iput-object p1, p0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel$Entry;->id:Ljava/lang/String;

    .line 65
    iput p2, p0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel$Entry;->kind:I

    .line 66
    iput-object p3, p0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel$Entry;->label:Ljava/lang/String;

    .line 67
    iput-boolean p4, p0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel$Entry;->external:Z

    if-nez p5, :cond_f

    .line 68
    const-string p5, ""

    :cond_f
    iput-object p5, p0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel$Entry;->module:Ljava/lang/String;

    return-void
.end method
