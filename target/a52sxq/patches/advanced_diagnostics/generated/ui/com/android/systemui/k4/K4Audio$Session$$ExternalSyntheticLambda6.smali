.class public final synthetic Lcom/android/systemui/k4/K4Audio$Session$$ExternalSyntheticLambda6;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/systemui/k4/K4Audio$Session;

.field public final synthetic f$1:Landroid/media/AudioManager$OnCommunicationDeviceChangedListener;


# direct methods
.method public synthetic constructor <init>(Lcom/android/systemui/k4/K4Audio$Session;Landroid/media/AudioManager$OnCommunicationDeviceChangedListener;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/systemui/k4/K4Audio$Session$$ExternalSyntheticLambda6;->f$0:Lcom/android/systemui/k4/K4Audio$Session;

    iput-object p2, p0, Lcom/android/systemui/k4/K4Audio$Session$$ExternalSyntheticLambda6;->f$1:Landroid/media/AudioManager$OnCommunicationDeviceChangedListener;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/android/systemui/k4/K4Audio$Session$$ExternalSyntheticLambda6;->f$0:Lcom/android/systemui/k4/K4Audio$Session;

    iget-object v1, p0, Lcom/android/systemui/k4/K4Audio$Session$$ExternalSyntheticLambda6;->f$1:Landroid/media/AudioManager$OnCommunicationDeviceChangedListener;

    invoke-virtual {v0, v1}, Lcom/android/systemui/k4/K4Audio$Session;->lambda$register$5$com-android-systemui-k4-K4Audio$Session(Landroid/media/AudioManager$OnCommunicationDeviceChangedListener;)V

    return-void
.end method
