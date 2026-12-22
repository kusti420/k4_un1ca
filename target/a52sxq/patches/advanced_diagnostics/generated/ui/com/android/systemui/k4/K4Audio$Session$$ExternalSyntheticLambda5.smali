.class public final synthetic Lcom/android/systemui/k4/K4Audio$Session$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/media/AudioManager$OnCommunicationDeviceChangedListener;


# instance fields
.field public final synthetic f$0:Lcom/android/systemui/k4/K4Audio$Session;


# direct methods
.method public synthetic constructor <init>(Lcom/android/systemui/k4/K4Audio$Session;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/systemui/k4/K4Audio$Session$$ExternalSyntheticLambda5;->f$0:Lcom/android/systemui/k4/K4Audio$Session;

    return-void
.end method


# virtual methods
.method public final onCommunicationDeviceChanged(Landroid/media/AudioDeviceInfo;)V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/android/systemui/k4/K4Audio$Session$$ExternalSyntheticLambda5;->f$0:Lcom/android/systemui/k4/K4Audio$Session;

    invoke-virtual {v0, p1}, Lcom/android/systemui/k4/K4Audio$Session;->lambda$register$3$com-android-systemui-k4-K4Audio$Session(Landroid/media/AudioDeviceInfo;)V

    return-void
.end method
