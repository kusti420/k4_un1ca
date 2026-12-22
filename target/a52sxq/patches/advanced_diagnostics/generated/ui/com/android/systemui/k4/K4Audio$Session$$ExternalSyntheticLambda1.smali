.class public final synthetic Lcom/android/systemui/k4/K4Audio$Session$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/android/systemui/k4/K4Audio$Sample;


# instance fields
.field public final synthetic f$0:Landroid/media/AudioDeviceInfo;


# direct methods
.method public synthetic constructor <init>(Landroid/media/AudioDeviceInfo;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/systemui/k4/K4Audio$Session$$ExternalSyntheticLambda1;->f$0:Landroid/media/AudioDeviceInfo;

    return-void
.end method


# virtual methods
.method public final read()Ljava/lang/String;
    .registers 2

    .line 0
    iget-object v0, p0, Lcom/android/systemui/k4/K4Audio$Session$$ExternalSyntheticLambda1;->f$0:Landroid/media/AudioDeviceInfo;

    invoke-static {v0}, Lcom/android/systemui/k4/K4Audio$Session;->lambda$register$4(Landroid/media/AudioDeviceInfo;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
