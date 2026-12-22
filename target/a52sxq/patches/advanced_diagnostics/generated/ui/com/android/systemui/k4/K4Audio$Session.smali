.class final Lcom/android/systemui/k4/K4Audio$Session;
.super Ljava/lang/Object;
.source "K4Audio.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemui/k4/K4Audio;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "Session"
.end annotation


# instance fields
.field active:Ljava/lang/String;

.field audio:Landroid/media/AudioManager;

.field final cleanup:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/Runnable;",
            ">;"
        }
    .end annotation
.end field

.field incomplete:Z

.field final latest:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic this$0:Lcom/android/systemui/k4/K4Audio;


# direct methods
.method private constructor <init>(Lcom/android/systemui/k4/K4Audio;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            null
        }
    .end annotation

    .line 74
    iput-object p1, p0, Lcom/android/systemui/k4/K4Audio$Session;->this$0:Lcom/android/systemui/k4/K4Audio;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 75
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/android/systemui/k4/K4Audio$Session;->cleanup:Ljava/util/ArrayList;

    .line 76
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lcom/android/systemui/k4/K4Audio$Session;->latest:Ljava/util/HashMap;

    .line 74
    return-void
.end method

.method synthetic constructor <init>(Lcom/android/systemui/k4/K4Audio;Lcom/android/systemui/k4/K4Audio-IA;)V
    .registers 3

    invoke-direct {p0, p1}, Lcom/android/systemui/k4/K4Audio$Session;-><init>(Lcom/android/systemui/k4/K4Audio;)V

    return-void
.end method

.method static synthetic lambda$register$1(I)Ljava/lang/String;
    .registers 1

    .line 132
    invoke-static {p0}, Lcom/android/systemui/k4/K4Audio;->-$$Nest$smmode(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$register$4(Landroid/media/AudioDeviceInfo;)Ljava/lang/String;
    .registers 1

    .line 138
    invoke-static {p0}, Lcom/android/systemui/k4/K4Audio;->-$$Nest$smroute(Landroid/media/AudioDeviceInfo;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method emit(Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    .line 84
    invoke-virtual {p0}, Lcom/android/systemui/k4/K4Audio$Session;->live()Z

    move-result v0

    if-eqz v0, :cond_3e

    iget-object v0, p0, Lcom/android/systemui/k4/K4Audio$Session;->latest:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_13

    goto :goto_3e

    .line 86
    :cond_13
    :try_start_13
    iget-object v0, p0, Lcom/android/systemui/k4/K4Audio$Session;->this$0:Lcom/android/systemui/k4/K4Audio;

    invoke-static {v0}, Lcom/android/systemui/k4/K4Audio;->-$$Nest$fgetsink(Lcom/android/systemui/k4/K4Audio;)Lcom/android/systemui/k4/K4Network$Sink;

    move-result-object v0

    invoke-interface {v0, p1, p2}, Lcom/android/systemui/k4/K4Network$Sink;->event(Ljava/lang/String;Ljava/lang/String;)V

    .line 87
    iget-object v0, p0, Lcom/android/systemui/k4/K4Audio$Session;->latest:Ljava/util/HashMap;

    invoke-virtual {v0, p1, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_21
    .catch Ljava/lang/RuntimeException; {:try_start_13 .. :try_end_21} :catch_22
    .catch Ljava/lang/LinkageError; {:try_start_13 .. :try_end_21} :catch_22

    .line 92
    goto :goto_3d

    .line 88
    :catch_22
    move-exception p2

    .line 89
    iget-object p2, p0, Lcom/android/systemui/k4/K4Audio$Session;->latest:Ljava/util/HashMap;

    invoke-virtual {p2, p1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 90
    const-string p2, "audio_gap"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_36

    const-string p1, "dropped"

    invoke-virtual {p0, p2, p1}, Lcom/android/systemui/k4/K4Audio$Session;->emit(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_3d

    .line 91
    :cond_36
    const-string p1, "K4Audio"

    const-string p2, "Event delivery failed"

    invoke-static {p1, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 93
    :goto_3d
    return-void

    .line 84
    :cond_3e
    :goto_3e
    return-void
.end method

.method synthetic lambda$mute$0$com-android-systemui-k4-K4Audio$Session()Ljava/lang/String;
    .registers 2

    .line 105
    iget-object v0, p0, Lcom/android/systemui/k4/K4Audio$Session;->audio:Landroid/media/AudioManager;

    invoke-virtual {v0}, Landroid/media/AudioManager;->isMicrophoneMute()Z

    move-result v0

    if-eqz v0, :cond_b

    const-string v0, "on"

    goto :goto_d

    :cond_b
    const-string v0, "off"

    :goto_d
    return-object v0
.end method

.method synthetic lambda$phase$0$com-android-systemui-k4-K4Audio$Session()Ljava/lang/String;
    .registers 2

    .line 118
    iget-object v0, p0, Lcom/android/systemui/k4/K4Audio$Session;->audio:Landroid/media/AudioManager;

    invoke-virtual {v0}, Landroid/media/AudioManager;->getMode()I

    move-result v0

    invoke-static {v0}, Lcom/android/systemui/k4/K4Audio;->-$$Nest$smmode(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method synthetic lambda$phase$1$com-android-systemui-k4-K4Audio$Session()Ljava/lang/String;
    .registers 2

    .line 119
    iget-object v0, p0, Lcom/android/systemui/k4/K4Audio$Session;->audio:Landroid/media/AudioManager;

    invoke-virtual {v0}, Landroid/media/AudioManager;->getCommunicationDevice()Landroid/media/AudioDeviceInfo;

    move-result-object v0

    invoke-static {v0}, Lcom/android/systemui/k4/K4Audio;->-$$Nest$smroute(Landroid/media/AudioDeviceInfo;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method synthetic lambda$register$0$com-android-systemui-k4-K4Audio$Session(I)V
    .registers 3

    .line 132
    new-instance v0, Lcom/android/systemui/k4/K4Audio$Session$$ExternalSyntheticLambda0;

    invoke-direct {v0, p1}, Lcom/android/systemui/k4/K4Audio$Session$$ExternalSyntheticLambda0;-><init>(I)V

    const-string p1, "audio_mode"

    invoke-virtual {p0, p1, v0}, Lcom/android/systemui/k4/K4Audio$Session;->sample(Ljava/lang/String;Lcom/android/systemui/k4/K4Audio$Sample;)V

    return-void
.end method

.method synthetic lambda$register$2$com-android-systemui-k4-K4Audio$Session(Landroid/media/AudioManager$OnModeChangedListener;)V
    .registers 3

    .line 134
    iget-object v0, p0, Lcom/android/systemui/k4/K4Audio$Session;->audio:Landroid/media/AudioManager;

    invoke-virtual {v0, p1}, Landroid/media/AudioManager;->removeOnModeChangedListener(Landroid/media/AudioManager$OnModeChangedListener;)V

    return-void
.end method

.method synthetic lambda$register$3$com-android-systemui-k4-K4Audio$Session(Landroid/media/AudioDeviceInfo;)V
    .registers 3

    .line 138
    new-instance v0, Lcom/android/systemui/k4/K4Audio$Session$$ExternalSyntheticLambda1;

    invoke-direct {v0, p1}, Lcom/android/systemui/k4/K4Audio$Session$$ExternalSyntheticLambda1;-><init>(Landroid/media/AudioDeviceInfo;)V

    const-string p1, "comm_route"

    invoke-virtual {p0, p1, v0}, Lcom/android/systemui/k4/K4Audio$Session;->sample(Ljava/lang/String;Lcom/android/systemui/k4/K4Audio$Sample;)V

    return-void
.end method

.method synthetic lambda$register$5$com-android-systemui-k4-K4Audio$Session(Landroid/media/AudioManager$OnCommunicationDeviceChangedListener;)V
    .registers 3

    .line 140
    iget-object v0, p0, Lcom/android/systemui/k4/K4Audio$Session;->audio:Landroid/media/AudioManager;

    invoke-virtual {v0, p1}, Landroid/media/AudioManager;->removeOnCommunicationDeviceChangedListener(Landroid/media/AudioManager$OnCommunicationDeviceChangedListener;)V

    return-void
.end method

.method synthetic lambda$register$6$com-android-systemui-k4-K4Audio$Session(Landroid/content/BroadcastReceiver;)V
    .registers 3

    .line 152
    iget-object v0, p0, Lcom/android/systemui/k4/K4Audio$Session;->this$0:Lcom/android/systemui/k4/K4Audio;

    invoke-static {v0}, Lcom/android/systemui/k4/K4Audio;->-$$Nest$fgetcontext(Lcom/android/systemui/k4/K4Audio;)Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    return-void
.end method

.method live()Z
    .registers 2

    .line 81
    iget-object v0, p0, Lcom/android/systemui/k4/K4Audio$Session;->this$0:Lcom/android/systemui/k4/K4Audio;

    invoke-static {v0}, Lcom/android/systemui/k4/K4Audio;->-$$Nest$fgetcurrent(Lcom/android/systemui/k4/K4Audio;)Lcom/android/systemui/k4/K4Audio$Session;

    move-result-object v0

    if-ne v0, p0, :cond_e

    iget-object v0, p0, Lcom/android/systemui/k4/K4Audio$Session;->active:Ljava/lang/String;

    if-eqz v0, :cond_e

    const/4 v0, 0x1

    goto :goto_f

    :cond_e
    const/4 v0, 0x0

    :goto_f
    return v0
.end method

.method mute()V
    .registers 3

    .line 105
    new-instance v0, Lcom/android/systemui/k4/K4Audio$Session$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0}, Lcom/android/systemui/k4/K4Audio$Session$$ExternalSyntheticLambda2;-><init>(Lcom/android/systemui/k4/K4Audio$Session;)V

    const-string v1, "mic_mute"

    invoke-virtual {p0, v1, v0}, Lcom/android/systemui/k4/K4Audio$Session;->sample(Ljava/lang/String;Lcom/android/systemui/k4/K4Audio$Sample;)V

    .line 106
    return-void
.end method

.method phase(Ljava/lang/String;)V
    .registers 5

    .line 109
    const-string v0, "ringing"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v1, "unknown"

    const-string v2, "audio_gap"

    if-nez v0, :cond_28

    const-string v0, "offhook"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_28

    .line 110
    const-string v0, "idle"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1f

    invoke-virtual {p0, v2, v1}, Lcom/android/systemui/k4/K4Audio$Session;->emit(Ljava/lang/String;Ljava/lang/String;)V

    .line 111
    :cond_1f
    const/4 p1, 0x0

    iput-object p1, p0, Lcom/android/systemui/k4/K4Audio$Session;->active:Ljava/lang/String;

    .line 112
    iget-object p1, p0, Lcom/android/systemui/k4/K4Audio$Session;->latest:Ljava/util/HashMap;

    invoke-virtual {p1}, Ljava/util/HashMap;->clear()V

    .line 113
    return-void

    .line 115
    :cond_28
    iget-object v0, p0, Lcom/android/systemui/k4/K4Audio$Session;->active:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_31

    return-void

    .line 116
    :cond_31
    iput-object p1, p0, Lcom/android/systemui/k4/K4Audio$Session;->active:Ljava/lang/String;

    .line 117
    iget-boolean p1, p0, Lcom/android/systemui/k4/K4Audio$Session;->incomplete:Z

    if-eqz p1, :cond_3a

    invoke-virtual {p0, v2, v1}, Lcom/android/systemui/k4/K4Audio$Session;->emit(Ljava/lang/String;Ljava/lang/String;)V

    .line 118
    :cond_3a
    new-instance p1, Lcom/android/systemui/k4/K4Audio$Session$$ExternalSyntheticLambda8;

    invoke-direct {p1, p0}, Lcom/android/systemui/k4/K4Audio$Session$$ExternalSyntheticLambda8;-><init>(Lcom/android/systemui/k4/K4Audio$Session;)V

    const-string v0, "audio_mode"

    invoke-virtual {p0, v0, p1}, Lcom/android/systemui/k4/K4Audio$Session;->sample(Ljava/lang/String;Lcom/android/systemui/k4/K4Audio$Sample;)V

    .line 119
    new-instance p1, Lcom/android/systemui/k4/K4Audio$Session$$ExternalSyntheticLambda9;

    invoke-direct {p1, p0}, Lcom/android/systemui/k4/K4Audio$Session$$ExternalSyntheticLambda9;-><init>(Lcom/android/systemui/k4/K4Audio$Session;)V

    const-string v0, "comm_route"

    invoke-virtual {p0, v0, p1}, Lcom/android/systemui/k4/K4Audio$Session;->sample(Ljava/lang/String;Lcom/android/systemui/k4/K4Audio$Sample;)V

    .line 120
    invoke-virtual {p0}, Lcom/android/systemui/k4/K4Audio$Session;->mute()V

    .line 121
    return-void
.end method

.method register()V
    .registers 6

    .line 124
    const/4 v0, 0x1

    :try_start_1
    iget-object v1, p0, Lcom/android/systemui/k4/K4Audio$Session;->this$0:Lcom/android/systemui/k4/K4Audio;

    invoke-static {v1}, Lcom/android/systemui/k4/K4Audio;->-$$Nest$fgetcontext(Lcom/android/systemui/k4/K4Audio;)Landroid/content/Context;

    move-result-object v1

    const-class v2, Landroid/media/AudioManager;

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/media/AudioManager;

    iput-object v1, p0, Lcom/android/systemui/k4/K4Audio$Session;->audio:Landroid/media/AudioManager;
    :try_end_11
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_11} :catch_12
    .catch Ljava/lang/LinkageError; {:try_start_1 .. :try_end_11} :catch_12

    .line 125
    goto :goto_15

    :catch_12
    move-exception v1

    iput-boolean v0, p0, Lcom/android/systemui/k4/K4Audio$Session;->incomplete:Z

    .line 126
    :goto_15
    iget-object v1, p0, Lcom/android/systemui/k4/K4Audio$Session;->audio:Landroid/media/AudioManager;

    if-nez v1, :cond_1c

    .line 127
    iput-boolean v0, p0, Lcom/android/systemui/k4/K4Audio$Session;->incomplete:Z

    .line 128
    return-void

    .line 131
    :cond_1c
    :try_start_1c
    new-instance v1, Lcom/android/systemui/k4/K4Audio$Session$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0}, Lcom/android/systemui/k4/K4Audio$Session$$ExternalSyntheticLambda3;-><init>(Lcom/android/systemui/k4/K4Audio$Session;)V

    .line 133
    iget-object v2, p0, Lcom/android/systemui/k4/K4Audio$Session;->audio:Landroid/media/AudioManager;

    iget-object v3, p0, Lcom/android/systemui/k4/K4Audio$Session;->this$0:Lcom/android/systemui/k4/K4Audio;

    invoke-static {v3}, Lcom/android/systemui/k4/K4Audio;->-$$Nest$fgetcontext(Lcom/android/systemui/k4/K4Audio;)Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getMainExecutor()Ljava/util/concurrent/Executor;

    move-result-object v3

    invoke-virtual {v2, v3, v1}, Landroid/media/AudioManager;->addOnModeChangedListener(Ljava/util/concurrent/Executor;Landroid/media/AudioManager$OnModeChangedListener;)V

    .line 134
    iget-object v2, p0, Lcom/android/systemui/k4/K4Audio$Session;->cleanup:Ljava/util/ArrayList;

    new-instance v3, Lcom/android/systemui/k4/K4Audio$Session$$ExternalSyntheticLambda4;

    invoke-direct {v3, p0, v1}, Lcom/android/systemui/k4/K4Audio$Session$$ExternalSyntheticLambda4;-><init>(Lcom/android/systemui/k4/K4Audio$Session;Landroid/media/AudioManager$OnModeChangedListener;)V

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_3a
    .catch Ljava/lang/RuntimeException; {:try_start_1c .. :try_end_3a} :catch_3b
    .catch Ljava/lang/LinkageError; {:try_start_1c .. :try_end_3a} :catch_3b

    .line 135
    goto :goto_3e

    :catch_3b
    move-exception v1

    iput-boolean v0, p0, Lcom/android/systemui/k4/K4Audio$Session;->incomplete:Z

    .line 137
    :goto_3e
    :try_start_3e
    new-instance v1, Lcom/android/systemui/k4/K4Audio$Session$$ExternalSyntheticLambda5;

    invoke-direct {v1, p0}, Lcom/android/systemui/k4/K4Audio$Session$$ExternalSyntheticLambda5;-><init>(Lcom/android/systemui/k4/K4Audio$Session;)V

    .line 139
    iget-object v2, p0, Lcom/android/systemui/k4/K4Audio$Session;->audio:Landroid/media/AudioManager;

    iget-object v3, p0, Lcom/android/systemui/k4/K4Audio$Session;->this$0:Lcom/android/systemui/k4/K4Audio;

    invoke-static {v3}, Lcom/android/systemui/k4/K4Audio;->-$$Nest$fgetcontext(Lcom/android/systemui/k4/K4Audio;)Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getMainExecutor()Ljava/util/concurrent/Executor;

    move-result-object v3

    invoke-virtual {v2, v3, v1}, Landroid/media/AudioManager;->addOnCommunicationDeviceChangedListener(Ljava/util/concurrent/Executor;Landroid/media/AudioManager$OnCommunicationDeviceChangedListener;)V

    .line 140
    iget-object v2, p0, Lcom/android/systemui/k4/K4Audio$Session;->cleanup:Ljava/util/ArrayList;

    new-instance v3, Lcom/android/systemui/k4/K4Audio$Session$$ExternalSyntheticLambda6;

    invoke-direct {v3, p0, v1}, Lcom/android/systemui/k4/K4Audio$Session$$ExternalSyntheticLambda6;-><init>(Lcom/android/systemui/k4/K4Audio$Session;Landroid/media/AudioManager$OnCommunicationDeviceChangedListener;)V

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_5c
    .catch Ljava/lang/RuntimeException; {:try_start_3e .. :try_end_5c} :catch_5d
    .catch Ljava/lang/LinkageError; {:try_start_3e .. :try_end_5c} :catch_5d

    .line 141
    goto :goto_60

    :catch_5d
    move-exception v1

    iput-boolean v0, p0, Lcom/android/systemui/k4/K4Audio$Session;->incomplete:Z

    .line 143
    :goto_60
    :try_start_60
    new-instance v1, Lcom/android/systemui/k4/K4Audio$Session$1;

    invoke-direct {v1, p0}, Lcom/android/systemui/k4/K4Audio$Session$1;-><init>(Lcom/android/systemui/k4/K4Audio$Session;)V

    .line 149
    iget-object v2, p0, Lcom/android/systemui/k4/K4Audio$Session;->this$0:Lcom/android/systemui/k4/K4Audio;

    invoke-static {v2}, Lcom/android/systemui/k4/K4Audio;->-$$Nest$fgetcontext(Lcom/android/systemui/k4/K4Audio;)Landroid/content/Context;

    move-result-object v2

    new-instance v3, Landroid/content/IntentFilter;

    const-string v4, "android.media.action.MICROPHONE_MUTE_CHANGED"

    invoke-direct {v3, v4}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    const/4 v4, 0x4

    invoke-virtual {v2, v1, v3, v4}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;

    .line 152
    iget-object v2, p0, Lcom/android/systemui/k4/K4Audio$Session;->cleanup:Ljava/util/ArrayList;

    new-instance v3, Lcom/android/systemui/k4/K4Audio$Session$$ExternalSyntheticLambda7;

    invoke-direct {v3, p0, v1}, Lcom/android/systemui/k4/K4Audio$Session$$ExternalSyntheticLambda7;-><init>(Lcom/android/systemui/k4/K4Audio$Session;Landroid/content/BroadcastReceiver;)V

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_80
    .catch Ljava/lang/RuntimeException; {:try_start_60 .. :try_end_80} :catch_81
    .catch Ljava/lang/LinkageError; {:try_start_60 .. :try_end_80} :catch_81

    .line 153
    goto :goto_84

    :catch_81
    move-exception v1

    iput-boolean v0, p0, Lcom/android/systemui/k4/K4Audio$Session;->incomplete:Z

    .line 154
    :goto_84
    return-void
.end method

.method sample(Ljava/lang/String;Lcom/android/systemui/k4/K4Audio$Sample;)V
    .registers 5

    .line 96
    const-string v0, "unknown"

    invoke-virtual {p0}, Lcom/android/systemui/k4/K4Audio$Session;->live()Z

    move-result v1

    if-nez v1, :cond_9

    return-void

    .line 98
    :cond_9
    :try_start_9
    invoke-interface {p2}, Lcom/android/systemui/k4/K4Audio$Sample;->read()Ljava/lang/String;

    move-result-object p2
    :try_end_d
    .catch Ljava/lang/RuntimeException; {:try_start_9 .. :try_end_d} :catch_e
    .catch Ljava/lang/LinkageError; {:try_start_9 .. :try_end_d} :catch_e

    .line 99
    goto :goto_10

    :catch_e
    move-exception p2

    move-object p2, v0

    .line 100
    :goto_10
    invoke-virtual {p0, p1, p2}, Lcom/android/systemui/k4/K4Audio$Session;->emit(Ljava/lang/String;Ljava/lang/String;)V

    .line 101
    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1e

    const-string p1, "audio_gap"

    invoke-virtual {p0, p1, v0}, Lcom/android/systemui/k4/K4Audio$Session;->emit(Ljava/lang/String;Ljava/lang/String;)V

    .line 102
    :cond_1e
    return-void
.end method

.method unregister()V
    .registers 4

    .line 157
    iget-object v0, p0, Lcom/android/systemui/k4/K4Audio$Session;->cleanup:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1f

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Runnable;

    .line 158
    :try_start_12
    invoke-interface {v1}, Ljava/lang/Runnable;->run()V
    :try_end_15
    .catch Ljava/lang/RuntimeException; {:try_start_12 .. :try_end_15} :catch_16
    .catch Ljava/lang/LinkageError; {:try_start_12 .. :try_end_15} :catch_16

    .line 161
    goto :goto_1e

    .line 159
    :catch_16
    move-exception v1

    .line 160
    const-string v1, "K4Audio"

    const-string v2, "Listener cleanup failed"

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 162
    :goto_1e
    goto :goto_6

    .line 163
    :cond_1f
    iget-object v0, p0, Lcom/android/systemui/k4/K4Audio$Session;->cleanup:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 164
    iget-object v0, p0, Lcom/android/systemui/k4/K4Audio$Session;->latest:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V

    .line 165
    return-void
.end method
