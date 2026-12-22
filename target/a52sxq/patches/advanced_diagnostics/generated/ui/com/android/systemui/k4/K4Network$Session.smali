.class final Lcom/android/systemui/k4/K4Network$Session;
.super Ljava/lang/Object;
.source "K4Network.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemui/k4/K4Network;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "Session"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/systemui/k4/K4Network$Session$Transport;,
        Lcom/android/systemui/k4/K4Network$Session$Calls;
    }
.end annotation


# instance fields
.field airplaneChanged:Z

.field final audio:Lcom/android/systemui/k4/K4Audio;

.field callGap:Z

.field final cleanup:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/Runnable;",
            ">;"
        }
    .end annotation
.end field

.field final counts:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field darkWifi:Ljava/lang/String;

.field dataMasked:Z

.field dataPending:Z

.field dataPolicy:I

.field interactive:Z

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

.field observing:Z

.field phase:Ljava/lang/String;

.field policy:Lcom/android/systemui/k4/K4Network$DataPolicy;

.field policyCleanupFailed:Z

.field policySub:I

.field final receiver:Landroid/content/BroadcastReceiver;

.field screenKnown:Z

.field simDirty:Z

.field singleSub:I

.field final synthetic this$0:Lcom/android/systemui/k4/K4Network;

.field wifiPending:Z

.field wifiStopping:Z


# direct methods
.method private constructor <init>(Lcom/android/systemui/k4/K4Network;)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            null
        }
    .end annotation

    .line 103
    iput-object p1, p0, Lcom/android/systemui/k4/K4Network$Session;->this$0:Lcom/android/systemui/k4/K4Network;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 104
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/android/systemui/k4/K4Network$Session;->cleanup:Ljava/util/ArrayList;

    .line 105
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lcom/android/systemui/k4/K4Network$Session;->latest:Ljava/util/HashMap;

    .line 106
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lcom/android/systemui/k4/K4Network$Session;->counts:Ljava/util/HashMap;

    .line 118
    const/4 p1, -0x1

    iput p1, p0, Lcom/android/systemui/k4/K4Network$Session;->policySub:I

    iput p1, p0, Lcom/android/systemui/k4/K4Network$Session;->singleSub:I

    .line 247
    new-instance p1, Lcom/android/systemui/k4/K4Network$Session$1;

    invoke-direct {p1, p0}, Lcom/android/systemui/k4/K4Network$Session$1;-><init>(Lcom/android/systemui/k4/K4Network$Session;)V

    iput-object p1, p0, Lcom/android/systemui/k4/K4Network$Session;->receiver:Landroid/content/BroadcastReceiver;

    .line 469
    new-instance p1, Lcom/android/systemui/k4/K4Audio;

    iget-object v0, p0, Lcom/android/systemui/k4/K4Network$Session;->this$0:Lcom/android/systemui/k4/K4Network;

    invoke-static {v0}, Lcom/android/systemui/k4/K4Network;->-$$Nest$fgetcontext(Lcom/android/systemui/k4/K4Network;)Landroid/content/Context;

    move-result-object v0

    new-instance v1, Lcom/android/systemui/k4/K4Network$Session$$ExternalSyntheticLambda7;

    invoke-direct {v1, p0}, Lcom/android/systemui/k4/K4Network$Session$$ExternalSyntheticLambda7;-><init>(Lcom/android/systemui/k4/K4Network$Session;)V

    invoke-direct {p1, v0, v1}, Lcom/android/systemui/k4/K4Audio;-><init>(Landroid/content/Context;Lcom/android/systemui/k4/K4Network$Sink;)V

    iput-object p1, p0, Lcom/android/systemui/k4/K4Network$Session;->audio:Lcom/android/systemui/k4/K4Audio;

    .line 103
    return-void
.end method

.method synthetic constructor <init>(Lcom/android/systemui/k4/K4Network;Lcom/android/systemui/k4/K4Network-IA;)V
    .registers 3

    invoke-direct {p0, p1}, Lcom/android/systemui/k4/K4Network$Session;-><init>(Lcom/android/systemui/k4/K4Network;)V

    return-void
.end method

.method static synthetic lambda$observe$0(Landroid/telephony/SubscriptionManager;Landroid/telephony/SubscriptionManager$OnSubscriptionsChangedListener;)V
    .registers 2

    .line 528
    invoke-virtual {p0, p1}, Landroid/telephony/SubscriptionManager;->removeOnSubscriptionsChangedListener(Landroid/telephony/SubscriptionManager$OnSubscriptionsChangedListener;)V

    return-void
.end method

.method static synthetic lambda$observe$1(Landroid/telephony/TelephonyManager;Lcom/android/systemui/k4/K4Network$Session$Calls;)V
    .registers 2

    .line 538
    invoke-virtual {p0, p1}, Landroid/telephony/TelephonyManager;->unregisterTelephonyCallback(Landroid/telephony/TelephonyCallback;)V

    return-void
.end method

.method static synthetic lambda$observe$3(Landroid/os/PowerManager;Landroid/os/PowerManager$OnThermalStatusChangedListener;)V
    .registers 2

    .line 545
    invoke-virtual {p0, p1}, Landroid/os/PowerManager;->removeThermalStatusListener(Landroid/os/PowerManager$OnThermalStatusChangedListener;)V

    return-void
.end method

.method static synthetic lambda$watch$0(Landroid/net/ConnectivityManager;Lcom/android/systemui/k4/K4Network$Session$Transport;)V
    .registers 2

    .line 305
    invoke-virtual {p0, p1}, Landroid/net/ConnectivityManager;->unregisterNetworkCallback(Landroid/net/ConnectivityManager$NetworkCallback;)V

    return-void
.end method


# virtual methods
.method bindPolicy(Landroid/telephony/TelephonyManager;I)V
    .registers 4

    .line 443
    if-ltz p2, :cond_46

    const v0, 0x7fffffff

    if-eq p2, v0, :cond_46

    iget-boolean v0, p0, Lcom/android/systemui/k4/K4Network$Session;->policyCleanupFailed:Z

    if-nez v0, :cond_46

    iget-object v0, p0, Lcom/android/systemui/k4/K4Network$Session;->policy:Lcom/android/systemui/k4/K4Network$DataPolicy;

    if-eqz v0, :cond_16

    iget-object v0, p0, Lcom/android/systemui/k4/K4Network$Session;->policy:Lcom/android/systemui/k4/K4Network$DataPolicy;

    iget v0, v0, Lcom/android/systemui/k4/K4Network$DataPolicy;->sub:I

    if-ne v0, p2, :cond_16

    goto :goto_46

    .line 445
    :cond_16
    invoke-virtual {p0}, Lcom/android/systemui/k4/K4Network$Session;->retirePolicy()V

    .line 446
    iget-boolean v0, p0, Lcom/android/systemui/k4/K4Network$Session;->policyCleanupFailed:Z

    if-eqz v0, :cond_1e

    return-void

    .line 448
    :cond_1e
    :try_start_1e
    invoke-virtual {p1, p2}, Landroid/telephony/TelephonyManager;->createForSubscriptionId(I)Landroid/telephony/TelephonyManager;

    move-result-object p1

    .line 449
    if-nez p1, :cond_25

    return-void

    .line 450
    :cond_25
    new-instance v0, Lcom/android/systemui/k4/K4Network$DataPolicy;

    invoke-direct {v0, p1, p2, p0}, Lcom/android/systemui/k4/K4Network$DataPolicy;-><init>(Landroid/telephony/TelephonyManager;ILcom/android/systemui/k4/K4Network$Session;)V

    .line 451
    iput-object v0, p0, Lcom/android/systemui/k4/K4Network$Session;->policy:Lcom/android/systemui/k4/K4Network$DataPolicy;

    .line 452
    iget-object p2, p0, Lcom/android/systemui/k4/K4Network$Session;->this$0:Lcom/android/systemui/k4/K4Network;

    invoke-static {p2}, Lcom/android/systemui/k4/K4Network;->-$$Nest$fgetcontext(Lcom/android/systemui/k4/K4Network;)Landroid/content/Context;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/Context;->getMainExecutor()Ljava/util/concurrent/Executor;

    move-result-object p2

    invoke-virtual {p1, p2, v0}, Landroid/telephony/TelephonyManager;->registerTelephonyCallback(Ljava/util/concurrent/Executor;Landroid/telephony/TelephonyCallback;)V
    :try_end_39
    .catch Ljava/lang/RuntimeException; {:try_start_1e .. :try_end_39} :catch_3a

    .line 456
    goto :goto_45

    .line 453
    :catch_3a
    move-exception p1

    .line 454
    invoke-virtual {p0}, Lcom/android/systemui/k4/K4Network$Session;->retirePolicy()V

    .line 455
    const-string p1, "K4Network"

    const-string p2, "Data policy unavailable"

    invoke-static {p1, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 457
    :goto_45
    return-void

    .line 444
    :cond_46
    :goto_46
    return-void
.end method

.method change(Ljava/lang/String;Ljava/lang/String;)V
    .registers 9

    .line 157
    invoke-virtual {p0}, Lcom/android/systemui/k4/K4Network$Session;->live()Z

    move-result v0

    if-eqz v0, :cond_80

    iget-object v0, p0, Lcom/android/systemui/k4/K4Network$Session;->latest:Ljava/util/HashMap;

    invoke-virtual {v0, p1, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_13

    goto :goto_80

    .line 158
    :cond_13
    iget-boolean v0, p0, Lcom/android/systemui/k4/K4Network$Session;->interactive:Z

    if-eqz v0, :cond_1b

    .line 159
    invoke-virtual {p0, p1, p2}, Lcom/android/systemui/k4/K4Network$Session;->send(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_7f

    .line 162
    :cond_1b
    const-string v0, "airplane"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_2b

    .line 163
    iput-boolean v2, p0, Lcom/android/systemui/k4/K4Network$Session;->airplaneChanged:Z

    .line 164
    iput-boolean v1, p0, Lcom/android/systemui/k4/K4Network$Session;->dataPending:Z

    iput-boolean v1, p0, Lcom/android/systemui/k4/K4Network$Session;->wifiPending:Z

    .line 166
    :cond_2b
    const-string v0, "call"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    const-string v4, "wifi"

    if-eqz v3, :cond_5e

    .line 167
    const-string v3, "active"

    invoke-virtual {v3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    const-string v5, "unknown"

    if-eqz v3, :cond_56

    .line 168
    iput-boolean v1, p0, Lcom/android/systemui/k4/K4Network$Session;->dataPending:Z

    .line 169
    iget-object p2, p0, Lcom/android/systemui/k4/K4Network$Session;->counts:Ljava/util/HashMap;

    invoke-virtual {p2, v0}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_4b

    iput-boolean v2, p0, Lcom/android/systemui/k4/K4Network$Session;->callGap:Z

    .line 170
    :cond_4b
    iget-object p2, p0, Lcom/android/systemui/k4/K4Network$Session;->latest:Ljava/util/HashMap;

    invoke-virtual {p2, v4, v5}, Ljava/util/HashMap;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    iput-object p2, p0, Lcom/android/systemui/k4/K4Network$Session;->darkWifi:Ljava/lang/String;

    goto :goto_5e

    .line 171
    :cond_56
    invoke-virtual {v5, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_5e

    iput-boolean v2, p0, Lcom/android/systemui/k4/K4Network$Session;->callGap:Z

    .line 174
    :cond_5e
    :goto_5e
    invoke-virtual {v4, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_7c

    iget-object p2, p0, Lcom/android/systemui/k4/K4Network$Session;->counts:Ljava/util/HashMap;

    invoke-virtual {p2, v0}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_7c

    iget-object p2, p0, Lcom/android/systemui/k4/K4Network$Session;->latest:Ljava/util/HashMap;

    .line 175
    invoke-virtual {p2, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    const-string v0, "idle"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_7c

    iput-boolean v2, p0, Lcom/android/systemui/k4/K4Network$Session;->callGap:Z

    .line 176
    :cond_7c
    invoke-virtual {p0, p1}, Lcom/android/systemui/k4/K4Network$Session;->count(Ljava/lang/String;)V

    .line 178
    :goto_7f
    return-void

    .line 157
    :cond_80
    :goto_80
    return-void
.end method

.method close()V
    .registers 4

    .line 550
    invoke-virtual {p0}, Lcom/android/systemui/k4/K4Network$Session;->retirePolicy()V

    .line 551
    iget-object v0, p0, Lcom/android/systemui/k4/K4Network$Session;->cleanup:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_9
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_22

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Runnable;

    .line 552
    :try_start_15
    invoke-interface {v1}, Ljava/lang/Runnable;->run()V
    :try_end_18
    .catch Ljava/lang/RuntimeException; {:try_start_15 .. :try_end_18} :catch_19
    .catch Ljava/lang/LinkageError; {:try_start_15 .. :try_end_18} :catch_19

    .line 555
    goto :goto_21

    .line 553
    :catch_19
    move-exception v1

    .line 554
    const-string v1, "K4Network"

    const-string v2, "Listener cleanup failed"

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 556
    :goto_21
    goto :goto_9

    .line 557
    :cond_22
    iget-object v0, p0, Lcom/android/systemui/k4/K4Network$Session;->cleanup:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 558
    iget-object v0, p0, Lcom/android/systemui/k4/K4Network$Session;->latest:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V

    .line 559
    iget-object v0, p0, Lcom/android/systemui/k4/K4Network$Session;->counts:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V

    .line 560
    return-void
.end method

.method count(Ljava/lang/String;)V
    .registers 4

    .line 181
    iget-object v0, p0, Lcom/android/systemui/k4/K4Network$Session;->counts:Ljava/util/HashMap;

    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Ljava/util/HashMap;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 182
    const v1, 0x7fffffff

    if-ge v0, v1, :cond_21

    iget-object v1, p0, Lcom/android/systemui/k4/K4Network$Session;->counts:Ljava/util/HashMap;

    add-int/lit8 v0, v0, 0x1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v1, p1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 183
    :cond_21
    return-void
.end method

.method defaultData()I
    .registers 2

    .line 423
    :try_start_0
    invoke-static {}, Landroid/telephony/SubscriptionManager;->getDefaultDataSubscriptionId()I

    move-result v0
    :try_end_4
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_4} :catch_5

    return v0

    .line 424
    :catch_5
    move-exception v0

    const/4 v0, -0x1

    return v0
.end method

.method finishLoss(Z)V
    .registers 3

    .line 124
    const/4 v0, 0x0

    if-eqz p1, :cond_f

    .line 125
    iget-boolean p1, p0, Lcom/android/systemui/k4/K4Network$Session;->wifiPending:Z

    if-eqz p1, :cond_c

    const-string p1, "wifi_loss"

    invoke-virtual {p0, p1}, Lcom/android/systemui/k4/K4Network$Session;->count(Ljava/lang/String;)V

    .line 126
    :cond_c
    iput-boolean v0, p0, Lcom/android/systemui/k4/K4Network$Session;->wifiPending:Z

    goto :goto_1a

    .line 128
    :cond_f
    iget-boolean p1, p0, Lcom/android/systemui/k4/K4Network$Session;->dataPending:Z

    if-eqz p1, :cond_18

    const-string p1, "data_loss"

    invoke-virtual {p0, p1}, Lcom/android/systemui/k4/K4Network$Session;->count(Ljava/lang/String;)V

    .line 129
    :cond_18
    iput-boolean v0, p0, Lcom/android/systemui/k4/K4Network$Session;->dataPending:Z

    .line 131
    :goto_1a
    return-void
.end method

.method firmware()V
    .registers 3

    .line 233
    :try_start_0
    const-string v0, "sys.wifi_fw_recovery"

    invoke-static {v0}, Landroid/os/SemSystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_6
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_6} :catch_7
    .catch Ljava/lang/LinkageError; {:try_start_0 .. :try_end_6} :catch_7

    .line 234
    goto :goto_9

    :catch_7
    move-exception v0

    const/4 v0, 0x0

    .line 235
    :goto_9
    const-string v1, "wifi_fw"

    invoke-static {v0}, Lcom/android/systemui/k4/K4Network;->fwState(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v1, v0}, Lcom/android/systemui/k4/K4Network$Session;->change(Ljava/lang/String;Ljava/lang/String;)V

    .line 236
    return-void
.end method

.method synthetic lambda$new$0$com-android-systemui-k4-K4Network$Session(Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    .line 470
    invoke-virtual {p0}, Lcom/android/systemui/k4/K4Network$Session;->live()Z

    move-result v0

    if-eqz v0, :cond_f

    iget-object v0, p0, Lcom/android/systemui/k4/K4Network$Session;->this$0:Lcom/android/systemui/k4/K4Network;

    invoke-static {v0}, Lcom/android/systemui/k4/K4Network;->-$$Nest$fgetsink(Lcom/android/systemui/k4/K4Network;)Lcom/android/systemui/k4/K4Network$Sink;

    move-result-object v0

    invoke-interface {v0, p1, p2}, Lcom/android/systemui/k4/K4Network$Sink;->event(Ljava/lang/String;Ljava/lang/String;)V

    .line 471
    :cond_f
    return-void
.end method

.method synthetic lambda$observe$2$com-android-systemui-k4-K4Network$Session(I)V
    .registers 3

    .line 543
    if-ltz p1, :cond_a

    const/4 v0, 0x6

    if-gt p1, v0, :cond_a

    invoke-static {p1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_c

    :cond_a
    const-string p1, "unknown"

    :goto_c
    const-string v0, "thermal"

    invoke-virtual {p0, v0, p1}, Lcom/android/systemui/k4/K4Network$Session;->change(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$open$0$com-android-systemui-k4-K4Network$Session()V
    .registers 3

    .line 500
    iget-object v0, p0, Lcom/android/systemui/k4/K4Network$Session;->this$0:Lcom/android/systemui/k4/K4Network;

    invoke-static {v0}, Lcom/android/systemui/k4/K4Network;->-$$Nest$fgetcontext(Lcom/android/systemui/k4/K4Network;)Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/android/systemui/k4/K4Network$Session;->receiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    return-void
.end method

.method live()Z
    .registers 2

    .line 133
    iget-object v0, p0, Lcom/android/systemui/k4/K4Network$Session;->this$0:Lcom/android/systemui/k4/K4Network;

    invoke-static {v0}, Lcom/android/systemui/k4/K4Network;->-$$Nest$fgetcurrent(Lcom/android/systemui/k4/K4Network;)Lcom/android/systemui/k4/K4Network$Session;

    move-result-object v0

    if-ne v0, p0, :cond_a

    const/4 v0, 0x1

    goto :goto_b

    :cond_a
    const/4 v0, 0x0

    :goto_b
    return v0
.end method

.method missingSim()V
    .registers 4

    .line 414
    iget v0, p0, Lcom/android/systemui/k4/K4Network$Session;->singleSub:I

    const-string v1, "unknown"

    if-ltz v0, :cond_b

    const-string v0, "subscriptions"

    invoke-virtual {p0, v0, v1}, Lcom/android/systemui/k4/K4Network$Session;->send(Ljava/lang/String;Ljava/lang/String;)V

    .line 415
    :cond_b
    const/4 v0, -0x1

    iput v0, p0, Lcom/android/systemui/k4/K4Network$Session;->singleSub:I

    .line 416
    const-string v0, "data"

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v2}, Lcom/android/systemui/k4/K4Network$Session;->send(Ljava/lang/String;Ljava/lang/String;)V

    .line 417
    const-string v0, "sim0"

    invoke-virtual {p0, v0, v1}, Lcom/android/systemui/k4/K4Network$Session;->change(Ljava/lang/String;Ljava/lang/String;)V

    .line 418
    const-string v0, "sim1"

    invoke-virtual {p0, v0, v1}, Lcom/android/systemui/k4/K4Network$Session;->change(Ljava/lang/String;Ljava/lang/String;)V

    .line 419
    const-string v0, "sim"

    invoke-virtual {p0, v0, v1}, Lcom/android/systemui/k4/K4Network$Session;->change(Ljava/lang/String;Ljava/lang/String;)V

    .line 420
    return-void
.end method

.method networks()V
    .registers 11

    .line 311
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 312
    const-string v1, "wifi_network"

    const/4 v2, 0x1

    invoke-virtual {p0, v0, v1, v2}, Lcom/android/systemui/k4/K4Network$Session;->watch(Ljava/util/ArrayList;Ljava/lang/String;I)V

    .line 313
    const-string v1, "data"

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2}, Lcom/android/systemui/k4/K4Network$Session;->watch(Ljava/util/ArrayList;Ljava/lang/String;I)V

    .line 314
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_18

    return-void

    .line 318
    :cond_18
    :try_start_18
    iget-object v1, p0, Lcom/android/systemui/k4/K4Network$Session;->this$0:Lcom/android/systemui/k4/K4Network;

    invoke-static {v1}, Lcom/android/systemui/k4/K4Network;->-$$Nest$fgetcontext(Lcom/android/systemui/k4/K4Network;)Landroid/content/Context;

    move-result-object v1

    const-class v3, Landroid/net/ConnectivityManager;

    invoke-virtual {v1, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/ConnectivityManager;

    .line 319
    invoke-virtual {v1}, Landroid/net/ConnectivityManager;->getAllNetworks()[Landroid/net/Network;

    move-result-object v3

    array-length v4, v3

    :goto_2b
    if-ge v2, v4, :cond_76

    aget-object v5, v3, v2

    .line 320
    invoke-virtual {v1, v5}, Landroid/net/ConnectivityManager;->getNetworkCapabilities(Landroid/net/Network;)Landroid/net/NetworkCapabilities;

    move-result-object v6

    .line 321
    if-eqz v6, :cond_73

    const/16 v7, 0xc

    invoke-virtual {v6, v7}, Landroid/net/NetworkCapabilities;->hasCapability(I)Z

    move-result v7

    if-eqz v7, :cond_73

    .line 322
    const/16 v7, 0xf

    invoke-virtual {v6, v7}, Landroid/net/NetworkCapabilities;->hasCapability(I)Z

    move-result v7

    if-eqz v7, :cond_73

    .line 323
    const/16 v7, 0xd

    invoke-virtual {v6, v7}, Landroid/net/NetworkCapabilities;->hasCapability(I)Z

    move-result v7

    if-eqz v7, :cond_73

    .line 324
    const/16 v7, 0xe

    invoke-virtual {v6, v7}, Landroid/net/NetworkCapabilities;->hasCapability(I)Z

    move-result v7

    if-eqz v7, :cond_73

    .line 325
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :cond_59
    :goto_59
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_73

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/android/systemui/k4/K4Network$Session$Transport;

    iget v9, v8, Lcom/android/systemui/k4/K4Network$Session$Transport;->type:I

    invoke-virtual {v6, v9}, Landroid/net/NetworkCapabilities;->hasTransport(I)Z

    move-result v9

    if-eqz v9, :cond_59

    iget-object v8, v8, Lcom/android/systemui/k4/K4Network$Session$Transport;->seen:Ljava/util/HashSet;

    invoke-virtual {v8, v5}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    goto :goto_59

    .line 319
    :cond_73
    add-int/lit8 v2, v2, 0x1

    goto :goto_2b

    .line 328
    :cond_76
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_7a
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_99

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/systemui/k4/K4Network$Session$Transport;

    .line 329
    iget-object v3, v2, Lcom/android/systemui/k4/K4Network$Session$Transport;->key:Ljava/lang/String;

    iget-object v2, v2, Lcom/android/systemui/k4/K4Network$Session$Transport;->seen:Ljava/util/HashSet;

    invoke-virtual {v2}, Ljava/util/HashSet;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_93

    const-string v2, "disconnected"

    goto :goto_95

    :cond_93
    const-string v2, "connected"

    :goto_95
    invoke-virtual {p0, v3, v2}, Lcom/android/systemui/k4/K4Network$Session;->change(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_98
    .catch Ljava/lang/RuntimeException; {:try_start_18 .. :try_end_98} :catch_9a

    goto :goto_7a

    .line 335
    :cond_99
    goto :goto_b8

    .line 330
    :catch_9a
    move-exception v1

    .line 331
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_9f
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_b8

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/systemui/k4/K4Network$Session$Transport;

    .line 332
    iget-object v2, v1, Lcom/android/systemui/k4/K4Network$Session$Transport;->seen:Ljava/util/HashSet;

    invoke-virtual {v2}, Ljava/util/HashSet;->clear()V

    .line 333
    iget-object v1, v1, Lcom/android/systemui/k4/K4Network$Session$Transport;->key:Ljava/lang/String;

    const-string v2, "unknown"

    invoke-virtual {p0, v1, v2}, Lcom/android/systemui/k4/K4Network$Session;->change(Ljava/lang/String;Ljava/lang/String;)V

    .line 334
    goto :goto_9f

    .line 336
    :cond_b8
    :goto_b8
    return-void
.end method

.method observe()V
    .registers 7

    .line 509
    const-string v0, "airplane"

    const-string v1, "unknown"

    invoke-static {}, Lcom/android/systemui/k4/K4Network;->-$$Nest$sfgetpendingRemoval()Lcom/android/systemui/k4/K4Network$DataPolicy;

    move-result-object v2

    const/4 v3, 0x1

    if-eqz v2, :cond_1c

    .line 510
    invoke-static {}, Lcom/android/systemui/k4/K4Network;->-$$Nest$sfgetpendingRemoval()Lcom/android/systemui/k4/K4Network$DataPolicy;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/systemui/k4/K4Network$DataPolicy;->remove()Z

    move-result v2

    if-eqz v2, :cond_1a

    const/4 v2, 0x0

    invoke-static {v2}, Lcom/android/systemui/k4/K4Network;->-$$Nest$sfputpendingRemoval(Lcom/android/systemui/k4/K4Network$DataPolicy;)V

    goto :goto_1c

    .line 511
    :cond_1a
    iput-boolean v3, p0, Lcom/android/systemui/k4/K4Network$Session;->policyCleanupFailed:Z

    .line 514
    :cond_1c
    :goto_1c
    :try_start_1c
    iget-object v2, p0, Lcom/android/systemui/k4/K4Network$Session;->this$0:Lcom/android/systemui/k4/K4Network;

    invoke-static {v2}, Lcom/android/systemui/k4/K4Network;->-$$Nest$fgetcontext(Lcom/android/systemui/k4/K4Network;)Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    const-string v4, "airplane_mode_on"

    const/4 v5, -0x1

    invoke-static {v2, v4, v5}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v2

    .line 515
    if-ne v2, v3, :cond_32

    const-string v2, "on"

    goto :goto_38

    :cond_32
    if-nez v2, :cond_37

    const-string v2, "off"

    goto :goto_38

    :cond_37
    move-object v2, v1

    :goto_38
    invoke-virtual {p0, v0, v2}, Lcom/android/systemui/k4/K4Network$Session;->change(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_3b
    .catch Ljava/lang/RuntimeException; {:try_start_1c .. :try_end_3b} :catch_3c

    .line 516
    goto :goto_40

    :catch_3c
    move-exception v2

    invoke-virtual {p0, v0, v1}, Lcom/android/systemui/k4/K4Network$Session;->change(Ljava/lang/String;Ljava/lang/String;)V

    .line 518
    :goto_40
    :try_start_40
    iget-object v0, p0, Lcom/android/systemui/k4/K4Network$Session;->this$0:Lcom/android/systemui/k4/K4Network;

    invoke-static {v0}, Lcom/android/systemui/k4/K4Network;->-$$Nest$fgetcontext(Lcom/android/systemui/k4/K4Network;)Landroid/content/Context;

    move-result-object v0

    const-class v2, Landroid/net/wifi/WifiManager;

    invoke-virtual {v0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/wifi/WifiManager;

    invoke-virtual {v0}, Landroid/net/wifi/WifiManager;->getWifiState()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/android/systemui/k4/K4Network$Session;->wifi(I)V
    :try_end_55
    .catch Ljava/lang/RuntimeException; {:try_start_40 .. :try_end_55} :catch_56

    .line 519
    goto :goto_5c

    :catch_56
    move-exception v0

    const-string v0, "wifi"

    invoke-virtual {p0, v0, v1}, Lcom/android/systemui/k4/K4Network$Session;->change(Ljava/lang/String;Ljava/lang/String;)V

    .line 520
    :goto_5c
    invoke-virtual {p0}, Lcom/android/systemui/k4/K4Network$Session;->networks()V

    .line 522
    :try_start_5f
    iget-object v0, p0, Lcom/android/systemui/k4/K4Network$Session;->this$0:Lcom/android/systemui/k4/K4Network;

    invoke-static {v0}, Lcom/android/systemui/k4/K4Network;->-$$Nest$fgetcontext(Lcom/android/systemui/k4/K4Network;)Landroid/content/Context;

    move-result-object v0

    const-class v2, Landroid/telephony/SubscriptionManager;

    invoke-virtual {v0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/SubscriptionManager;

    .line 523
    new-instance v2, Lcom/android/systemui/k4/K4Network$Session$2;

    invoke-direct {v2, p0}, Lcom/android/systemui/k4/K4Network$Session$2;-><init>(Lcom/android/systemui/k4/K4Network$Session;)V

    .line 527
    iget-object v3, p0, Lcom/android/systemui/k4/K4Network$Session;->this$0:Lcom/android/systemui/k4/K4Network;

    invoke-static {v3}, Lcom/android/systemui/k4/K4Network;->-$$Nest$fgetcontext(Lcom/android/systemui/k4/K4Network;)Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getMainExecutor()Ljava/util/concurrent/Executor;

    move-result-object v3

    invoke-virtual {v0, v3, v2}, Landroid/telephony/SubscriptionManager;->addOnSubscriptionsChangedListener(Ljava/util/concurrent/Executor;Landroid/telephony/SubscriptionManager$OnSubscriptionsChangedListener;)V

    .line 528
    iget-object v3, p0, Lcom/android/systemui/k4/K4Network$Session;->cleanup:Ljava/util/ArrayList;

    new-instance v4, Lcom/android/systemui/k4/K4Network$Session$$ExternalSyntheticLambda1;

    invoke-direct {v4, v0, v2}, Lcom/android/systemui/k4/K4Network$Session$$ExternalSyntheticLambda1;-><init>(Landroid/telephony/SubscriptionManager;Landroid/telephony/SubscriptionManager$OnSubscriptionsChangedListener;)V

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 529
    invoke-virtual {p0}, Lcom/android/systemui/k4/K4Network$Session;->sim()V
    :try_end_8c
    .catch Ljava/lang/RuntimeException; {:try_start_5f .. :try_end_8c} :catch_8d

    .line 530
    goto :goto_91

    :catch_8d
    move-exception v0

    invoke-virtual {p0}, Lcom/android/systemui/k4/K4Network$Session;->missingSim()V

    .line 532
    :goto_91
    :try_start_91
    iget-object v0, p0, Lcom/android/systemui/k4/K4Network$Session;->this$0:Lcom/android/systemui/k4/K4Network;

    invoke-static {v0}, Lcom/android/systemui/k4/K4Network;->-$$Nest$fgetcontext(Lcom/android/systemui/k4/K4Network;)Landroid/content/Context;

    move-result-object v0

    const-class v2, Landroid/telephony/TelephonyManager;

    invoke-virtual {v0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/TelephonyManager;

    .line 533
    iget-object v2, p0, Lcom/android/systemui/k4/K4Network$Session;->cleanup:Ljava/util/ArrayList;

    iget-object v3, p0, Lcom/android/systemui/k4/K4Network$Session;->audio:Lcom/android/systemui/k4/K4Audio;

    invoke-static {v3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v4, Lcom/android/systemui/k4/K4Network$Session$$ExternalSyntheticLambda2;

    invoke-direct {v4, v3}, Lcom/android/systemui/k4/K4Network$Session$$ExternalSyntheticLambda2;-><init>(Lcom/android/systemui/k4/K4Audio;)V

    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_ae
    .catch Ljava/lang/RuntimeException; {:try_start_91 .. :try_end_ae} :catch_d8

    .line 534
    :try_start_ae
    iget-object v2, p0, Lcom/android/systemui/k4/K4Network$Session;->audio:Lcom/android/systemui/k4/K4Audio;

    invoke-virtual {v2}, Lcom/android/systemui/k4/K4Audio;->open()V
    :try_end_b3
    .catch Ljava/lang/RuntimeException; {:try_start_ae .. :try_end_b3} :catch_b4
    .catch Ljava/lang/LinkageError; {:try_start_ae .. :try_end_b3} :catch_b4

    .line 535
    :goto_b3
    goto :goto_bb

    :catch_b4
    move-exception v2

    :try_start_b5
    const-string v2, "audio_gap"

    invoke-virtual {p0, v2, v1}, Lcom/android/systemui/k4/K4Network$Session;->send(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_b3

    .line 536
    :goto_bb
    new-instance v2, Lcom/android/systemui/k4/K4Network$Session$Calls;

    invoke-direct {v2, p0}, Lcom/android/systemui/k4/K4Network$Session$Calls;-><init>(Lcom/android/systemui/k4/K4Network$Session;)V

    .line 537
    iget-object v3, p0, Lcom/android/systemui/k4/K4Network$Session;->this$0:Lcom/android/systemui/k4/K4Network;

    invoke-static {v3}, Lcom/android/systemui/k4/K4Network;->-$$Nest$fgetcontext(Lcom/android/systemui/k4/K4Network;)Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getMainExecutor()Ljava/util/concurrent/Executor;

    move-result-object v3

    invoke-virtual {v0, v3, v2}, Landroid/telephony/TelephonyManager;->registerTelephonyCallback(Ljava/util/concurrent/Executor;Landroid/telephony/TelephonyCallback;)V

    .line 538
    iget-object v3, p0, Lcom/android/systemui/k4/K4Network$Session;->cleanup:Ljava/util/ArrayList;

    new-instance v4, Lcom/android/systemui/k4/K4Network$Session$$ExternalSyntheticLambda3;

    invoke-direct {v4, v0, v2}, Lcom/android/systemui/k4/K4Network$Session$$ExternalSyntheticLambda3;-><init>(Landroid/telephony/TelephonyManager;Lcom/android/systemui/k4/K4Network$Session$Calls;)V

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_d7
    .catch Ljava/lang/RuntimeException; {:try_start_b5 .. :try_end_d7} :catch_d8

    .line 539
    goto :goto_e1

    :catch_d8
    move-exception v0

    invoke-virtual {p0, v1}, Lcom/android/systemui/k4/K4Network$Session;->phase(Ljava/lang/String;)V

    const-string v0, "call"

    invoke-virtual {p0, v0, v1}, Lcom/android/systemui/k4/K4Network$Session;->change(Ljava/lang/String;Ljava/lang/String;)V

    .line 541
    :goto_e1
    :try_start_e1
    iget-object v0, p0, Lcom/android/systemui/k4/K4Network$Session;->this$0:Lcom/android/systemui/k4/K4Network;

    invoke-static {v0}, Lcom/android/systemui/k4/K4Network;->-$$Nest$fgetcontext(Lcom/android/systemui/k4/K4Network;)Landroid/content/Context;

    move-result-object v0

    const-class v2, Landroid/os/PowerManager;

    invoke-virtual {v0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/PowerManager;

    .line 542
    new-instance v2, Lcom/android/systemui/k4/K4Network$Session$$ExternalSyntheticLambda4;

    invoke-direct {v2, p0}, Lcom/android/systemui/k4/K4Network$Session$$ExternalSyntheticLambda4;-><init>(Lcom/android/systemui/k4/K4Network$Session;)V

    .line 544
    iget-object v3, p0, Lcom/android/systemui/k4/K4Network$Session;->this$0:Lcom/android/systemui/k4/K4Network;

    invoke-static {v3}, Lcom/android/systemui/k4/K4Network;->-$$Nest$fgetcontext(Lcom/android/systemui/k4/K4Network;)Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getMainExecutor()Ljava/util/concurrent/Executor;

    move-result-object v3

    invoke-virtual {v0, v3, v2}, Landroid/os/PowerManager;->addThermalStatusListener(Ljava/util/concurrent/Executor;Landroid/os/PowerManager$OnThermalStatusChangedListener;)V

    .line 545
    iget-object v3, p0, Lcom/android/systemui/k4/K4Network$Session;->cleanup:Ljava/util/ArrayList;

    new-instance v4, Lcom/android/systemui/k4/K4Network$Session$$ExternalSyntheticLambda5;

    invoke-direct {v4, v0, v2}, Lcom/android/systemui/k4/K4Network$Session$$ExternalSyntheticLambda5;-><init>(Landroid/os/PowerManager;Landroid/os/PowerManager$OnThermalStatusChangedListener;)V

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_10b
    .catch Ljava/lang/RuntimeException; {:try_start_e1 .. :try_end_10b} :catch_10c

    .line 546
    goto :goto_112

    :catch_10c
    move-exception v0

    const-string v0, "thermal"

    invoke-virtual {p0, v0, v1}, Lcom/android/systemui/k4/K4Network$Session;->change(Ljava/lang/String;Ljava/lang/String;)V

    .line 547
    :goto_112
    return-void
.end method

.method open()V
    .registers 5

    .line 494
    :try_start_0
    new-instance v0, Landroid/content/IntentFilter;

    const-string v1, "android.intent.action.SCREEN_OFF"

    invoke-direct {v0, v1}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 495
    const-string v1, "android.intent.action.SCREEN_ON"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 496
    const-string v1, "android.intent.action.AIRPLANE_MODE"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 497
    const-string v1, "android.intent.action.BATTERY_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 498
    const-string v1, "android.net.wifi.WIFI_STATE_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 499
    iget-object v1, p0, Lcom/android/systemui/k4/K4Network$Session;->this$0:Lcom/android/systemui/k4/K4Network;

    invoke-static {v1}, Lcom/android/systemui/k4/K4Network;->-$$Nest$fgetcontext(Lcom/android/systemui/k4/K4Network;)Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lcom/android/systemui/k4/K4Network$Session;->receiver:Landroid/content/BroadcastReceiver;

    const/4 v3, 0x4

    invoke-virtual {v1, v2, v0, v3}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;

    .line 500
    iget-object v0, p0, Lcom/android/systemui/k4/K4Network$Session;->cleanup:Ljava/util/ArrayList;

    new-instance v1, Lcom/android/systemui/k4/K4Network$Session$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/android/systemui/k4/K4Network$Session$$ExternalSyntheticLambda0;-><init>(Lcom/android/systemui/k4/K4Network$Session;)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 501
    iget-object v0, p0, Lcom/android/systemui/k4/K4Network$Session;->this$0:Lcom/android/systemui/k4/K4Network;

    invoke-static {v0}, Lcom/android/systemui/k4/K4Network;->-$$Nest$fgetcontext(Lcom/android/systemui/k4/K4Network;)Landroid/content/Context;

    move-result-object v0

    const-class v1, Landroid/os/PowerManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/PowerManager;

    invoke-virtual {v0}, Landroid/os/PowerManager;->isInteractive()Z

    move-result v0

    invoke-virtual {p0, v0}, Lcom/android/systemui/k4/K4Network$Session;->screen(Z)V
    :try_end_46
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_46} :catch_47

    .line 505
    goto :goto_52

    .line 502
    :catch_47
    move-exception v0

    .line 503
    const-string v0, "screen"

    const-string v1, "unknown"

    invoke-virtual {p0, v0, v1}, Lcom/android/systemui/k4/K4Network$Session;->send(Ljava/lang/String;Ljava/lang/String;)V

    .line 504
    invoke-virtual {p0}, Lcom/android/systemui/k4/K4Network$Session;->close()V

    .line 506
    :goto_52
    return-void
.end method

.method phase(Ljava/lang/String;)V
    .registers 3

    .line 474
    invoke-virtual {p0}, Lcom/android/systemui/k4/K4Network$Session;->live()Z

    move-result v0

    if-eqz v0, :cond_25

    iget-object v0, p0, Lcom/android/systemui/k4/K4Network$Session;->phase:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f

    goto :goto_25

    .line 475
    :cond_f
    iput-object p1, p0, Lcom/android/systemui/k4/K4Network$Session;->phase:Ljava/lang/String;

    .line 476
    const-string v0, "call_phase"

    invoke-virtual {p0, v0, p1}, Lcom/android/systemui/k4/K4Network$Session;->send(Ljava/lang/String;Ljava/lang/String;)V

    .line 477
    :try_start_16
    iget-object v0, p0, Lcom/android/systemui/k4/K4Network$Session;->audio:Lcom/android/systemui/k4/K4Audio;

    invoke-virtual {v0, p1}, Lcom/android/systemui/k4/K4Audio;->phase(Ljava/lang/String;)V
    :try_end_1b
    .catch Ljava/lang/RuntimeException; {:try_start_16 .. :try_end_1b} :catch_1c
    .catch Ljava/lang/LinkageError; {:try_start_16 .. :try_end_1b} :catch_1c

    .line 478
    goto :goto_24

    :catch_1c
    move-exception p1

    const-string p1, "audio_gap"

    const-string v0, "dropped"

    invoke-virtual {p0, p1, v0}, Lcom/android/systemui/k4/K4Network$Session;->send(Ljava/lang/String;Ljava/lang/String;)V

    .line 479
    :goto_24
    return-void

    .line 474
    :cond_25
    :goto_25
    return-void
.end method

.method policyChanged(Lcom/android/systemui/k4/K4Network$DataPolicy;Z)V
    .registers 4

    .line 461
    invoke-virtual {p0}, Lcom/android/systemui/k4/K4Network$Session;->live()Z

    move-result v0

    if-eqz v0, :cond_3e

    iget-object v0, p0, Lcom/android/systemui/k4/K4Network$Session;->policy:Lcom/android/systemui/k4/K4Network$DataPolicy;

    if-eq v0, p1, :cond_b

    goto :goto_3e

    .line 462
    :cond_b
    iget p1, p1, Lcom/android/systemui/k4/K4Network$DataPolicy;->sub:I

    iput p1, p0, Lcom/android/systemui/k4/K4Network$Session;->policySub:I

    .line 463
    if-eqz p2, :cond_13

    const/4 p1, 0x1

    goto :goto_14

    :cond_13
    const/4 p1, -0x1

    :goto_14
    iput p1, p0, Lcom/android/systemui/k4/K4Network$Session;->dataPolicy:I

    .line 464
    if-nez p2, :cond_1b

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/android/systemui/k4/K4Network$Session;->dataPending:Z

    .line 465
    :cond_1b
    iget-boolean p1, p0, Lcom/android/systemui/k4/K4Network$Session;->interactive:Z

    const-string v0, "data"

    if-eqz p1, :cond_35

    if-nez p2, :cond_35

    iget-object p1, p0, Lcom/android/systemui/k4/K4Network$Session;->latest:Ljava/util/HashMap;

    invoke-virtual {p1, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    const-string p2, "disconnected"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_35

    invoke-virtual {p0}, Lcom/android/systemui/k4/K4Network$Session;->sim()V

    goto :goto_3d

    .line 466
    :cond_35
    iget-boolean p1, p0, Lcom/android/systemui/k4/K4Network$Session;->interactive:Z

    if-eqz p1, :cond_3d

    const/4 p1, 0x0

    invoke-virtual {p0, v0, p1}, Lcom/android/systemui/k4/K4Network$Session;->send(Ljava/lang/String;Ljava/lang/String;)V

    .line 467
    :cond_3d
    :goto_3d
    return-void

    .line 461
    :cond_3e
    :goto_3e
    return-void
.end method

.method presence(I)Ljava/lang/String;
    .registers 2

    .line 339
    packed-switch p1, :pswitch_data_c

    .line 349
    :pswitch_3
    const-string p1, "unknown"

    return-object p1

    .line 348
    :pswitch_6
    const-string p1, "present"

    return-object p1

    .line 340
    :pswitch_9
    const-string p1, "absent"

    return-object p1

    :pswitch_data_c
    .packed-switch 0x1
        :pswitch_9
        :pswitch_6
        :pswitch_6
        :pswitch_6
        :pswitch_6
        :pswitch_3
        :pswitch_6
        :pswitch_6
        :pswitch_6
    .end packed-switch
.end method

.method retirePolicy()V
    .registers 4

    .line 431
    iget-object v0, p0, Lcom/android/systemui/k4/K4Network$Session;->policy:Lcom/android/systemui/k4/K4Network$DataPolicy;

    .line 432
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/android/systemui/k4/K4Network$Session;->policy:Lcom/android/systemui/k4/K4Network$DataPolicy;

    .line 433
    const/4 v1, 0x0

    iput v1, p0, Lcom/android/systemui/k4/K4Network$Session;->dataPolicy:I

    .line 434
    const/4 v2, -0x1

    iput v2, p0, Lcom/android/systemui/k4/K4Network$Session;->policySub:I

    .line 435
    iput-boolean v1, p0, Lcom/android/systemui/k4/K4Network$Session;->dataPending:Z

    .line 436
    if-eqz v0, :cond_1b

    invoke-virtual {v0}, Lcom/android/systemui/k4/K4Network$DataPolicy;->remove()Z

    move-result v1

    if-nez v1, :cond_1b

    .line 437
    invoke-static {v0}, Lcom/android/systemui/k4/K4Network;->-$$Nest$sfputpendingRemoval(Lcom/android/systemui/k4/K4Network$DataPolicy;)V

    .line 438
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/android/systemui/k4/K4Network$Session;->policyCleanupFailed:Z

    .line 440
    :cond_1b
    return-void
.end method

.method screen(Z)V
    .registers 14

    .line 186
    invoke-virtual {p0}, Lcom/android/systemui/k4/K4Network$Session;->live()Z

    move-result v0

    if-eqz v0, :cond_185

    iget-boolean v0, p0, Lcom/android/systemui/k4/K4Network$Session;->screenKnown:Z

    if-eqz v0, :cond_10

    iget-boolean v0, p0, Lcom/android/systemui/k4/K4Network$Session;->interactive:Z

    if-ne v0, p1, :cond_10

    goto/16 :goto_185

    .line 187
    :cond_10
    iget-boolean v0, p0, Lcom/android/systemui/k4/K4Network$Session;->screenKnown:Z

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_1a

    if-eqz p1, :cond_1a

    move v0, v1

    goto :goto_1b

    :cond_1a
    move v0, v2

    .line 188
    :goto_1b
    iput-boolean v1, p0, Lcom/android/systemui/k4/K4Network$Session;->screenKnown:Z

    .line 189
    iput-boolean p1, p0, Lcom/android/systemui/k4/K4Network$Session;->interactive:Z

    .line 190
    const-string v3, "screen"

    invoke-static {p1}, Lcom/android/systemui/k4/K4Network;->-$$Nest$smflag(Z)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v3, v4}, Lcom/android/systemui/k4/K4Network$Session;->send(Ljava/lang/String;Ljava/lang/String;)V

    .line 191
    if-eqz p1, :cond_184

    invoke-virtual {p0}, Lcom/android/systemui/k4/K4Network$Session;->live()Z

    move-result p1

    if-nez p1, :cond_32

    goto/16 :goto_184

    .line 192
    :cond_32
    if-eqz v0, :cond_3b

    const-string p1, "wake"

    const-string v3, "interactive"

    invoke-virtual {p0, p1, v3}, Lcom/android/systemui/k4/K4Network$Session;->send(Ljava/lang/String;Ljava/lang/String;)V

    .line 193
    :cond_3b
    iget-object p1, p0, Lcom/android/systemui/k4/K4Network$Session;->counts:Ljava/util/HashMap;

    const-string v3, "call"

    invoke-virtual {p1, v3}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result p1

    .line 194
    const-string v4, "unknown"

    if-eqz p1, :cond_67

    .line 195
    iget-boolean v5, p0, Lcom/android/systemui/k4/K4Network$Session;->airplaneChanged:Z

    const-string v6, "call_window"

    if-nez v5, :cond_64

    iget-boolean v5, p0, Lcom/android/systemui/k4/K4Network$Session;->simDirty:Z

    if-eqz v5, :cond_55

    iget v5, p0, Lcom/android/systemui/k4/K4Network$Session;->singleSub:I

    if-ltz v5, :cond_64

    :cond_55
    iget-boolean v5, p0, Lcom/android/systemui/k4/K4Network$Session;->callGap:Z

    if-eqz v5, :cond_5a

    goto :goto_64

    .line 196
    :cond_5a
    iget-object v5, p0, Lcom/android/systemui/k4/K4Network$Session;->darkWifi:Ljava/lang/String;

    if-eqz v5, :cond_67

    iget-object v5, p0, Lcom/android/systemui/k4/K4Network$Session;->darkWifi:Ljava/lang/String;

    invoke-virtual {p0, v6, v5}, Lcom/android/systemui/k4/K4Network$Session;->send(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_67

    .line 195
    :cond_64
    :goto_64
    invoke-virtual {p0, v6, v4}, Lcom/android/systemui/k4/K4Network$Session;->send(Ljava/lang/String;Ljava/lang/String;)V

    .line 198
    :cond_67
    :goto_67
    const/4 v5, 0x0

    iput-object v5, p0, Lcom/android/systemui/k4/K4Network$Session;->darkWifi:Ljava/lang/String;

    .line 199
    iput-boolean v2, p0, Lcom/android/systemui/k4/K4Network$Session;->callGap:Z

    .line 200
    iget-boolean v6, p0, Lcom/android/systemui/k4/K4Network$Session;->wifiPending:Z

    .line 201
    invoke-virtual {p0, v1}, Lcom/android/systemui/k4/K4Network$Session;->finishLoss(Z)V

    .line 202
    invoke-virtual {p0, v2}, Lcom/android/systemui/k4/K4Network$Session;->finishLoss(Z)V

    .line 203
    iget-object v7, p0, Lcom/android/systemui/k4/K4Network$Session;->counts:Ljava/util/HashMap;

    invoke-virtual {v7}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object v7

    invoke-interface {v7}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_7e
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_ce

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/util/Map$Entry;

    .line 204
    invoke-interface {v8}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    .line 205
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "off_"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-interface {v8}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Integer;

    invoke-virtual {v8}, Ljava/lang/Integer;->intValue()I

    move-result v8

    invoke-static {v8}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {p0, v10, v8}, Lcom/android/systemui/k4/K4Network$Session;->send(Ljava/lang/String;Ljava/lang/String;)V

    .line 206
    invoke-virtual {v3, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_cd

    iget-object v8, p0, Lcom/android/systemui/k4/K4Network$Session;->latest:Ljava/util/HashMap;

    invoke-virtual {v8, v9}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_cd

    iget-object v8, p0, Lcom/android/systemui/k4/K4Network$Session;->latest:Ljava/util/HashMap;

    invoke-virtual {v8, v9}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    invoke-virtual {p0, v9, v8}, Lcom/android/systemui/k4/K4Network$Session;->send(Ljava/lang/String;Ljava/lang/String;)V

    .line 207
    :cond_cd
    goto :goto_7e

    .line 208
    :cond_ce
    iget-object v7, p0, Lcom/android/systemui/k4/K4Network$Session;->counts:Ljava/util/HashMap;

    invoke-virtual {v7}, Ljava/util/HashMap;->clear()V

    .line 209
    iget-boolean v7, p0, Lcom/android/systemui/k4/K4Network$Session;->simDirty:Z

    const-string v8, "disconnected"

    if-nez v7, :cond_f0

    iget v7, p0, Lcom/android/systemui/k4/K4Network$Session;->dataPolicy:I

    const-string v9, "data"

    if-gez v7, :cond_ec

    iget-object v7, p0, Lcom/android/systemui/k4/K4Network$Session;->latest:Ljava/util/HashMap;

    invoke-virtual {v7, v9}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    invoke-virtual {v8, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_ec

    goto :goto_f0

    .line 210
    :cond_ec
    invoke-virtual {p0, v9, v5}, Lcom/android/systemui/k4/K4Network$Session;->send(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_f3

    .line 209
    :cond_f0
    :goto_f0
    invoke-virtual {p0}, Lcom/android/systemui/k4/K4Network$Session;->sim()V

    .line 212
    :goto_f3
    if-eqz p1, :cond_100

    iget-object p1, p0, Lcom/android/systemui/k4/K4Network$Session;->latest:Ljava/util/HashMap;

    invoke-virtual {p1, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, v3, p1}, Lcom/android/systemui/k4/K4Network$Session;->send(Ljava/lang/String;Ljava/lang/String;)V

    .line 213
    :cond_100
    if-eqz v0, :cond_105

    invoke-virtual {p0}, Lcom/android/systemui/k4/K4Network$Session;->firmware()V

    .line 214
    :cond_105
    if-eqz v0, :cond_15d

    iget-boolean p1, p0, Lcom/android/systemui/k4/K4Network$Session;->observing:Z

    if-eqz p1, :cond_15d

    .line 215
    iget-object p1, p0, Lcom/android/systemui/k4/K4Network$Session;->latest:Ljava/util/HashMap;

    const-string v0, "wifi"

    invoke-virtual {p1, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    const-string v0, "on"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_131

    iget-boolean p1, p0, Lcom/android/systemui/k4/K4Network$Session;->wifiStopping:Z

    if-nez p1, :cond_131

    iget-object p1, p0, Lcom/android/systemui/k4/K4Network$Session;->latest:Ljava/util/HashMap;

    .line 216
    const-string v0, "airplane"

    invoke-virtual {p1, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    const-string v0, "off"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_131

    move p1, v1

    goto :goto_132

    :cond_131
    move p1, v2

    .line 217
    :goto_132
    if-nez p1, :cond_135

    goto :goto_158

    .line 218
    :cond_135
    iget-object p1, p0, Lcom/android/systemui/k4/K4Network$Session;->latest:Ljava/util/HashMap;

    const-string v0, "wifi_network"

    invoke-virtual {p1, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    const-string v3, "connected"

    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_148

    const-string v4, "ok"

    goto :goto_158

    .line 219
    :cond_148
    if-eqz v6, :cond_158

    iget-object p1, p0, Lcom/android/systemui/k4/K4Network$Session;->latest:Ljava/util/HashMap;

    invoke-virtual {p1, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v8, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_158

    const-string v4, "bad"

    .line 217
    :cond_158
    :goto_158
    const-string p1, "standby_wifi"

    invoke-virtual {p0, p1, v4}, Lcom/android/systemui/k4/K4Network$Session;->send(Ljava/lang/String;Ljava/lang/String;)V

    .line 221
    :cond_15d
    iput-boolean v2, p0, Lcom/android/systemui/k4/K4Network$Session;->airplaneChanged:Z

    .line 222
    iget-boolean p1, p0, Lcom/android/systemui/k4/K4Network$Session;->observing:Z

    if-nez p1, :cond_183

    invoke-virtual {p0}, Lcom/android/systemui/k4/K4Network$Session;->live()Z

    move-result p1

    if-eqz p1, :cond_183

    .line 223
    iput-boolean v1, p0, Lcom/android/systemui/k4/K4Network$Session;->observing:Z

    .line 224
    :try_start_16b
    invoke-virtual {p0}, Lcom/android/systemui/k4/K4Network$Session;->observe()V
    :try_end_16e
    .catchall {:try_start_16b .. :try_end_16e} :catchall_178

    .line 225
    invoke-virtual {p0}, Lcom/android/systemui/k4/K4Network$Session;->live()Z

    move-result p1

    if-nez p1, :cond_183

    invoke-virtual {p0}, Lcom/android/systemui/k4/K4Network$Session;->close()V

    goto :goto_183

    :catchall_178
    move-exception p1

    invoke-virtual {p0}, Lcom/android/systemui/k4/K4Network$Session;->live()Z

    move-result v0

    if-nez v0, :cond_182

    invoke-virtual {p0}, Lcom/android/systemui/k4/K4Network$Session;->close()V

    :cond_182
    throw p1

    .line 227
    :cond_183
    :goto_183
    return-void

    .line 191
    :cond_184
    :goto_184
    return-void

    .line 186
    :cond_185
    :goto_185
    return-void
.end method

.method send(Ljava/lang/String;Ljava/lang/String;)V
    .registers 8

    .line 136
    invoke-virtual {p0}, Lcom/android/systemui/k4/K4Network$Session;->live()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 140
    :cond_7
    const-string v0, "data"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4e

    .line 141
    const/4 v0, 0x1

    const/4 v1, 0x0

    if-nez p2, :cond_15

    move v2, v0

    goto :goto_16

    :cond_15
    move v2, v1

    .line 142
    :goto_16
    if-eqz v2, :cond_20

    iget-object p2, p0, Lcom/android/systemui/k4/K4Network$Session;->latest:Ljava/util/HashMap;

    invoke-virtual {p2, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    .line 143
    :cond_20
    iget-boolean v3, p0, Lcom/android/systemui/k4/K4Network$Session;->interactive:Z

    if-eqz v3, :cond_4d

    if-nez p2, :cond_27

    goto :goto_4d

    .line 144
    :cond_27
    iget v3, p0, Lcom/android/systemui/k4/K4Network$Session;->singleSub:I

    if-ltz v3, :cond_3e

    iget v3, p0, Lcom/android/systemui/k4/K4Network$Session;->singleSub:I

    iget v4, p0, Lcom/android/systemui/k4/K4Network$Session;->policySub:I

    if-ne v3, v4, :cond_3e

    iget v3, p0, Lcom/android/systemui/k4/K4Network$Session;->dataPolicy:I

    if-gez v3, :cond_3e

    const-string v3, "disconnected"

    invoke-virtual {v3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3e

    goto :goto_3f

    :cond_3e
    move v0, v1

    .line 145
    :goto_3f
    if-eqz v2, :cond_46

    iget-boolean v1, p0, Lcom/android/systemui/k4/K4Network$Session;->dataMasked:Z

    if-ne v0, v1, :cond_46

    return-void

    .line 146
    :cond_46
    iput-boolean v0, p0, Lcom/android/systemui/k4/K4Network$Session;->dataMasked:Z

    .line 147
    if-eqz v0, :cond_4e

    const-string p2, "unknown"

    goto :goto_4e

    .line 143
    :cond_4d
    :goto_4d
    return-void

    .line 149
    :cond_4e
    :goto_4e
    :try_start_4e
    iget-object v0, p0, Lcom/android/systemui/k4/K4Network$Session;->this$0:Lcom/android/systemui/k4/K4Network;

    invoke-static {v0}, Lcom/android/systemui/k4/K4Network;->-$$Nest$fgetsink(Lcom/android/systemui/k4/K4Network;)Lcom/android/systemui/k4/K4Network$Sink;

    move-result-object v0

    invoke-interface {v0, p1, p2}, Lcom/android/systemui/k4/K4Network$Sink;->event(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_57
    .catch Ljava/lang/RuntimeException; {:try_start_4e .. :try_end_57} :catch_58

    .line 153
    goto :goto_60

    .line 150
    :catch_58
    move-exception p1

    .line 152
    const-string p1, "K4Network"

    const-string p2, "Event delivery failed"

    invoke-static {p1, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 154
    :goto_60
    return-void
.end method

.method sim()V
    .registers 17

    .line 367
    move-object/from16 v1, p0

    invoke-virtual {v1}, Lcom/android/systemui/k4/K4Network$Session;->live()Z

    move-result v0

    if-nez v0, :cond_9

    return-void

    .line 368
    :cond_9
    iget-boolean v0, v1, Lcom/android/systemui/k4/K4Network$Session;->interactive:Z

    const-string v2, "subscriptions"

    const/4 v3, 0x1

    if-nez v0, :cond_16

    .line 369
    iput-boolean v3, v1, Lcom/android/systemui/k4/K4Network$Session;->simDirty:Z

    .line 370
    invoke-virtual {v1, v2}, Lcom/android/systemui/k4/K4Network$Session;->count(Ljava/lang/String;)V

    .line 371
    return-void

    .line 373
    :cond_16
    iget-boolean v0, v1, Lcom/android/systemui/k4/K4Network$Session;->simDirty:Z

    const/4 v4, 0x0

    if-eqz v0, :cond_31

    iget-boolean v0, v1, Lcom/android/systemui/k4/K4Network$Session;->airplaneChanged:Z

    if-nez v0, :cond_31

    iget-object v0, v1, Lcom/android/systemui/k4/K4Network$Session;->latest:Ljava/util/HashMap;

    const-string v5, "airplane"

    invoke-virtual {v0, v5}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    const-string v5, "off"

    invoke-virtual {v5, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_31

    move v5, v3

    goto :goto_32

    :cond_31
    move v5, v4

    .line 374
    :goto_32
    iput-boolean v4, v1, Lcom/android/systemui/k4/K4Network$Session;->simDirty:Z

    .line 376
    :try_start_34
    iget-object v0, v1, Lcom/android/systemui/k4/K4Network$Session;->this$0:Lcom/android/systemui/k4/K4Network;

    invoke-static {v0}, Lcom/android/systemui/k4/K4Network;->-$$Nest$fgetcontext(Lcom/android/systemui/k4/K4Network;)Landroid/content/Context;

    move-result-object v0

    const-class v6, Landroid/telephony/TelephonyManager;

    invoke-virtual {v0, v6}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    move-object v6, v0

    check-cast v6, Landroid/telephony/TelephonyManager;

    .line 377
    invoke-virtual {v6}, Landroid/telephony/TelephonyManager;->getActiveModemCount()I

    move-result v7
    :try_end_47
    .catch Ljava/lang/RuntimeException; {:try_start_34 .. :try_end_47} :catch_10c

    .line 378
    const-string v8, "unknown"

    if-lez v7, :cond_51

    :try_start_4b
    invoke-virtual {v1, v6, v4}, Lcom/android/systemui/k4/K4Network$Session;->slot(Landroid/telephony/TelephonyManager;I)Ljava/lang/String;

    move-result-object v0

    move-object v9, v0

    goto :goto_52

    :cond_51
    move-object v9, v8

    .line 379
    :goto_52
    if-le v7, v3, :cond_5a

    invoke-virtual {v1, v6, v3}, Lcom/android/systemui/k4/K4Network$Session;->slot(Landroid/telephony/TelephonyManager;I)Ljava/lang/String;

    move-result-object v0

    move-object v10, v0

    goto :goto_5b

    :cond_5a
    move-object v10, v8

    .line 382
    :goto_5b
    if-eq v7, v3, :cond_60

    const/4 v0, 0x2

    if-ne v7, v0, :cond_70

    :cond_60
    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_70

    if-eq v7, v3, :cond_6e

    .line 383
    invoke-virtual {v8, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_6c
    .catch Ljava/lang/RuntimeException; {:try_start_4b .. :try_end_6c} :catch_10c

    if-nez v0, :cond_70

    :cond_6e
    move v11, v3

    goto :goto_71

    :cond_70
    move v11, v4

    .line 384
    :goto_71
    const-string v12, "absent"

    const-string v13, "present"

    const/4 v14, -0x1

    if-nez v11, :cond_7a

    move v15, v14

    goto :goto_96

    :cond_7a
    :try_start_7a
    invoke-virtual {v13, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8d

    .line 385
    if-eq v7, v3, :cond_8b

    invoke-virtual {v12, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_89

    goto :goto_8b

    :cond_89
    move v15, v14

    goto :goto_96

    :cond_8b
    :goto_8b
    move v15, v4

    goto :goto_96

    .line 386
    :cond_8d
    invoke-virtual {v13, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_95

    move v15, v3

    goto :goto_96

    :cond_95
    move v15, v14

    .line 387
    :goto_96
    iget v3, v1, Lcom/android/systemui/k4/K4Network$Session;->singleSub:I

    .line 388
    iput v14, v1, Lcom/android/systemui/k4/K4Network$Session;->singleSub:I
    :try_end_9a
    .catch Ljava/lang/RuntimeException; {:try_start_7a .. :try_end_9a} :catch_10c

    .line 389
    if-ltz v15, :cond_a5

    .line 390
    :try_start_9c
    invoke-static {v15}, Landroid/telephony/SubscriptionManager;->getSubscriptionId(I)I

    move-result v0

    iput v0, v1, Lcom/android/systemui/k4/K4Network$Session;->singleSub:I
    :try_end_a2
    .catch Ljava/lang/RuntimeException; {:try_start_9c .. :try_end_a2} :catch_a3

    goto :goto_a4

    .line 391
    :catch_a3
    move-exception v0

    :goto_a4
    nop

    .line 393
    :cond_a5
    :try_start_a5
    invoke-virtual {v1}, Lcom/android/systemui/k4/K4Network$Session;->defaultData()I

    move-result v0

    .line 394
    if-ltz v3, :cond_b6

    iget v14, v1, Lcom/android/systemui/k4/K4Network$Session;->singleSub:I

    if-ne v3, v14, :cond_b3

    iget v3, v1, Lcom/android/systemui/k4/K4Network$Session;->singleSub:I

    if-eq v0, v3, :cond_b6

    .line 395
    :cond_b3
    invoke-virtual {v1, v2, v8}, Lcom/android/systemui/k4/K4Network$Session;->send(Ljava/lang/String;Ljava/lang/String;)V

    .line 396
    :cond_b6
    if-eqz v11, :cond_ba

    if-ltz v15, :cond_ca

    :cond_ba
    iget v2, v1, Lcom/android/systemui/k4/K4Network$Session;->singleSub:I

    if-ltz v2, :cond_c4

    iget v2, v1, Lcom/android/systemui/k4/K4Network$Session;->singleSub:I

    iget v3, v1, Lcom/android/systemui/k4/K4Network$Session;->policySub:I

    if-ne v2, v3, :cond_ca

    :cond_c4
    if-ltz v0, :cond_cf

    iget v2, v1, Lcom/android/systemui/k4/K4Network$Session;->policySub:I

    if-eq v0, v2, :cond_cf

    .line 398
    :cond_ca
    iput v4, v1, Lcom/android/systemui/k4/K4Network$Session;->dataPolicy:I

    .line 399
    const/4 v2, -0x1

    iput v2, v1, Lcom/android/systemui/k4/K4Network$Session;->policySub:I

    .line 403
    :cond_cf
    if-gez v0, :cond_d4

    const/4 v2, -0x1

    iput v2, v1, Lcom/android/systemui/k4/K4Network$Session;->singleSub:I

    .line 404
    :cond_d4
    const-string v2, "sim0"

    invoke-virtual {v1, v2, v9, v5}, Lcom/android/systemui/k4/K4Network$Session;->simState(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 405
    const-string v2, "sim1"

    invoke-virtual {v1, v2, v10, v5}, Lcom/android/systemui/k4/K4Network$Session;->simState(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 406
    const-string v2, "sim"

    invoke-virtual {v13, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_fe

    invoke-virtual {v13, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_ed

    goto :goto_fe

    .line 407
    :cond_ed
    invoke-virtual {v12, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_ff

    const/4 v3, 0x1

    if-eq v7, v3, :cond_fc

    invoke-virtual {v12, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_ff

    :cond_fc
    move-object v8, v12

    goto :goto_ff

    .line 406
    :cond_fe
    :goto_fe
    move-object v8, v13

    :cond_ff
    :goto_ff
    invoke-virtual {v1, v2, v8, v5}, Lcom/android/systemui/k4/K4Network$Session;->simState(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 408
    invoke-virtual {v1, v6, v0}, Lcom/android/systemui/k4/K4Network$Session;->bindPolicy(Landroid/telephony/TelephonyManager;I)V

    .line 409
    const-string v0, "data"

    const/4 v2, 0x0

    invoke-virtual {v1, v0, v2}, Lcom/android/systemui/k4/K4Network$Session;->send(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_10b
    .catch Ljava/lang/RuntimeException; {:try_start_a5 .. :try_end_10b} :catch_10c

    .line 410
    goto :goto_110

    :catch_10c
    move-exception v0

    invoke-virtual {v1}, Lcom/android/systemui/k4/K4Network$Session;->missingSim()V

    .line 411
    :goto_110
    return-void
.end method

.method simState(Ljava/lang/String;Ljava/lang/String;Z)V
    .registers 5

    .line 361
    if-eqz p3, :cond_36

    iget-object p3, p0, Lcom/android/systemui/k4/K4Network$Session;->latest:Ljava/util/HashMap;

    invoke-virtual {p3, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p3

    const-string v0, "present"

    invoke-virtual {v0, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_36

    const-string p3, "absent"

    invoke-virtual {p3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_36

    .line 362
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "off_"

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string v0, "_loss"

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    const-string v0, "1"

    invoke-virtual {p0, p3, v0}, Lcom/android/systemui/k4/K4Network$Session;->send(Ljava/lang/String;Ljava/lang/String;)V

    .line 363
    :cond_36
    invoke-virtual {p0, p1, p2}, Lcom/android/systemui/k4/K4Network$Session;->change(Ljava/lang/String;Ljava/lang/String;)V

    .line 364
    return-void
.end method

.method slot(Landroid/telephony/TelephonyManager;I)Ljava/lang/String;
    .registers 3

    .line 354
    :try_start_0
    invoke-virtual {p1, p2}, Landroid/telephony/TelephonyManager;->getSimState(I)I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/android/systemui/k4/K4Network$Session;->presence(I)Ljava/lang/String;

    move-result-object p1
    :try_end_8
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_8} :catch_9

    return-object p1

    .line 355
    :catch_9
    move-exception p1

    const-string p1, "unknown"

    return-object p1
.end method

.method watch(Ljava/util/ArrayList;Ljava/lang/String;I)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Lcom/android/systemui/k4/K4Network$Session$Transport;",
            ">;",
            "Ljava/lang/String;",
            "I)V"
        }
    .end annotation

    .line 300
    :try_start_0
    iget-object v0, p0, Lcom/android/systemui/k4/K4Network$Session;->this$0:Lcom/android/systemui/k4/K4Network;

    invoke-static {v0}, Lcom/android/systemui/k4/K4Network;->-$$Nest$fgetcontext(Lcom/android/systemui/k4/K4Network;)Landroid/content/Context;

    move-result-object v0

    const-class v1, Landroid/net/ConnectivityManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/ConnectivityManager;

    .line 301
    new-instance v1, Landroid/net/NetworkRequest$Builder;

    invoke-direct {v1}, Landroid/net/NetworkRequest$Builder;-><init>()V

    invoke-virtual {v1, p3}, Landroid/net/NetworkRequest$Builder;->addTransportType(I)Landroid/net/NetworkRequest$Builder;

    move-result-object v1

    .line 302
    const/16 v2, 0xc

    invoke-virtual {v1, v2}, Landroid/net/NetworkRequest$Builder;->addCapability(I)Landroid/net/NetworkRequest$Builder;

    move-result-object v1

    invoke-virtual {v1}, Landroid/net/NetworkRequest$Builder;->build()Landroid/net/NetworkRequest;

    move-result-object v1

    .line 303
    new-instance v2, Lcom/android/systemui/k4/K4Network$Session$Transport;

    invoke-direct {v2, p0, p2, p3}, Lcom/android/systemui/k4/K4Network$Session$Transport;-><init>(Lcom/android/systemui/k4/K4Network$Session;Ljava/lang/String;I)V

    .line 304
    new-instance p3, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v3

    invoke-direct {p3, v3}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    invoke-virtual {v0, v1, v2, p3}, Landroid/net/ConnectivityManager;->registerNetworkCallback(Landroid/net/NetworkRequest;Landroid/net/ConnectivityManager$NetworkCallback;Landroid/os/Handler;)V

    .line 305
    iget-object p3, p0, Lcom/android/systemui/k4/K4Network$Session;->cleanup:Ljava/util/ArrayList;

    new-instance v1, Lcom/android/systemui/k4/K4Network$Session$$ExternalSyntheticLambda6;

    invoke-direct {v1, v0, v2}, Lcom/android/systemui/k4/K4Network$Session$$ExternalSyntheticLambda6;-><init>(Landroid/net/ConnectivityManager;Lcom/android/systemui/k4/K4Network$Session$Transport;)V

    invoke-virtual {p3, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 306
    invoke-virtual {p1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_3f
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_3f} :catch_40

    .line 307
    goto :goto_46

    :catch_40
    move-exception p1

    const-string p1, "unknown"

    invoke-virtual {p0, p2, p1}, Lcom/android/systemui/k4/K4Network$Session;->change(Ljava/lang/String;Ljava/lang/String;)V

    .line 308
    :goto_46
    return-void
.end method

.method wifi(I)V
    .registers 6

    .line 239
    invoke-virtual {p0}, Lcom/android/systemui/k4/K4Network$Session;->firmware()V

    .line 240
    const/4 v0, 0x1

    const/4 v1, 0x0

    const/4 v2, 0x3

    if-eq p1, v2, :cond_a

    move v3, v0

    goto :goto_b

    :cond_a
    move v3, v1

    :goto_b
    iput-boolean v3, p0, Lcom/android/systemui/k4/K4Network$Session;->wifiStopping:Z

    .line 241
    iget-boolean v3, p0, Lcom/android/systemui/k4/K4Network$Session;->wifiStopping:Z

    if-eqz v3, :cond_13

    iput-boolean v1, p0, Lcom/android/systemui/k4/K4Network$Session;->wifiPending:Z

    .line 242
    :cond_13
    const-string v1, "wifi"

    if-ne p1, v2, :cond_1d

    const-string p1, "on"

    invoke-virtual {p0, v1, p1}, Lcom/android/systemui/k4/K4Network$Session;->change(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_2d

    .line 243
    :cond_1d
    if-ne p1, v0, :cond_25

    const-string p1, "off"

    invoke-virtual {p0, v1, p1}, Lcom/android/systemui/k4/K4Network$Session;->change(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_2d

    .line 244
    :cond_25
    const/4 v0, 0x4

    if-ne p1, v0, :cond_2d

    const-string p1, "unknown"

    invoke-virtual {p0, v1, p1}, Lcom/android/systemui/k4/K4Network$Session;->change(Ljava/lang/String;Ljava/lang/String;)V

    .line 245
    :cond_2d
    :goto_2d
    return-void
.end method
