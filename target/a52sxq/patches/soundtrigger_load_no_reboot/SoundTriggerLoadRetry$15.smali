.class Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry$15;
.super Landroid/media/AudioManager$AudioRecordingCallback;
.source "SoundTriggerLoadRetry.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->registerState()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 654
    invoke-direct {p0}, Landroid/media/AudioManager$AudioRecordingCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onRecordingConfigChanged(Ljava/util/List;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/media/AudioRecordingConfiguration;",
            ">;)V"
        }
    .end annotation

    .line 657
    invoke-static {p1}, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->-$$Nest$smonRecording(Ljava/util/List;)V

    .line 658
    return-void
.end method
