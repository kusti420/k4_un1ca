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

.field final cards:Landroid/content/BroadcastReceiver;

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

.field darkCause:Ljava/lang/String;

.field darkWifi:Ljava/lang/String;

.field dataMasked:Z

.field dataPolicy:I

.field final discharge:Lcom/android/systemui/k4/K4Discharge;

.field final flow:Lcom/android/systemui/k4/K4Flow;

.field interactive:Z

.field lastCause:Ljava/lang/String;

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

.field final simBoot:Lcom/android/systemui/k4/K4SimBoot;

.field simDirty:Z

.field final sims:Lcom/android/systemui/k4/K4Sims;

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

    .line 180
    iput-object p1, p0, Lcom/android/systemui/k4/K4Network$Session;->this$0:Lcom/android/systemui/k4/K4Network;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 181
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/android/systemui/k4/K4Network$Session;->cleanup:Ljava/util/ArrayList;

    .line 182
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lcom/android/systemui/k4/K4Network$Session;->latest:Ljava/util/HashMap;

    .line 183
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lcom/android/systemui/k4/K4Network$Session;->counts:Ljava/util/HashMap;

    .line 195
    const/4 p1, -0x1

    iput p1, p0, Lcom/android/systemui/k4/K4Network$Session;->policySub:I

    iput p1, p0, Lcom/android/systemui/k4/K4Network$Session;->singleSub:I

    .line 361
    new-instance p1, Lcom/android/systemui/k4/K4Network$Session$1;

    invoke-direct {p1, p0}, Lcom/android/systemui/k4/K4Network$Session$1;-><init>(Lcom/android/systemui/k4/K4Network$Session;)V

    iput-object p1, p0, Lcom/android/systemui/k4/K4Network$Session;->receiver:Landroid/content/BroadcastReceiver;

    .line 578
    new-instance p1, Lcom/android/systemui/k4/K4Sims;

    iget-object v0, p0, Lcom/android/systemui/k4/K4Network$Session;->this$0:Lcom/android/systemui/k4/K4Network;

    invoke-static {v0}, Lcom/android/systemui/k4/K4Network;->-$$Nest$fgetcontext(Lcom/android/systemui/k4/K4Network;)Landroid/content/Context;

    move-result-object v0

    new-instance v1, Lcom/android/systemui/k4/K4Network$Session$$ExternalSyntheticLambda10;

    invoke-direct {v1, p0}, Lcom/android/systemui/k4/K4Network$Session$$ExternalSyntheticLambda10;-><init>(Lcom/android/systemui/k4/K4Network$Session;)V

    invoke-direct {p1, v0, v1}, Lcom/android/systemui/k4/K4Sims;-><init>(Landroid/content/Context;Lcom/android/systemui/k4/K4Sims$Change;)V

    iput-object p1, p0, Lcom/android/systemui/k4/K4Network$Session;->sims:Lcom/android/systemui/k4/K4Sims;

    .line 657
    new-instance p1, Lcom/android/systemui/k4/K4Flow;

    iget-object v0, p0, Lcom/android/systemui/k4/K4Network$Session;->this$0:Lcom/android/systemui/k4/K4Network;

    invoke-static {v0}, Lcom/android/systemui/k4/K4Network;->-$$Nest$fgetcontext(Lcom/android/systemui/k4/K4Network;)Landroid/content/Context;

    move-result-object v0

    new-instance v1, Lcom/android/systemui/k4/K4Network$Session$$ExternalSyntheticLambda11;

    invoke-direct {v1, p0}, Lcom/android/systemui/k4/K4Network$Session$$ExternalSyntheticLambda11;-><init>(Lcom/android/systemui/k4/K4Network$Session;)V

    invoke-direct {p1, v0, v1}, Lcom/android/systemui/k4/K4Flow;-><init>(Landroid/content/Context;Lcom/android/systemui/k4/K4Network$Sink;)V

    iput-object p1, p0, Lcom/android/systemui/k4/K4Network$Session;->flow:Lcom/android/systemui/k4/K4Flow;

    .line 660
    new-instance p1, Lcom/android/systemui/k4/K4SimBoot;

    iget-object v0, p0, Lcom/android/systemui/k4/K4Network$Session;->this$0:Lcom/android/systemui/k4/K4Network;

    invoke-static {v0}, Lcom/android/systemui/k4/K4Network;->-$$Nest$fgetcontext(Lcom/android/systemui/k4/K4Network;)Landroid/content/Context;

    move-result-object v0

    invoke-direct {p1, v0}, Lcom/android/systemui/k4/K4SimBoot;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/android/systemui/k4/K4Network$Session;->simBoot:Lcom/android/systemui/k4/K4SimBoot;

    .line 661
    new-instance p1, Lcom/android/systemui/k4/K4Discharge;

    iget-object v0, p0, Lcom/android/systemui/k4/K4Network$Session;->this$0:Lcom/android/systemui/k4/K4Network;

    invoke-static {v0}, Lcom/android/systemui/k4/K4Network;->-$$Nest$fgetcontext(Lcom/android/systemui/k4/K4Network;)Landroid/content/Context;

    move-result-object v0

    new-instance v1, Lcom/android/systemui/k4/K4Network$Session$$ExternalSyntheticLambda12;

    invoke-direct {v1, p0}, Lcom/android/systemui/k4/K4Network$Session$$ExternalSyntheticLambda12;-><init>(Lcom/android/systemui/k4/K4Network$Session;)V

    invoke-direct {p1, v0, v1}, Lcom/android/systemui/k4/K4Discharge;-><init>(Landroid/content/Context;Lcom/android/systemui/k4/K4Network$Sink;)V

    iput-object p1, p0, Lcom/android/systemui/k4/K4Network$Session;->discharge:Lcom/android/systemui/k4/K4Discharge;

    .line 662
    new-instance p1, Lcom/android/systemui/k4/K4Audio;

    iget-object v0, p0, Lcom/android/systemui/k4/K4Network$Session;->this$0:Lcom/android/systemui/k4/K4Network;

    invoke-static {v0}, Lcom/android/systemui/k4/K4Network;->-$$Nest$fgetcontext(Lcom/android/systemui/k4/K4Network;)Landroid/content/Context;

    move-result-object v0

    new-instance v1, Lcom/android/systemui/k4/K4Network$Session$$ExternalSyntheticLambda13;

    invoke-direct {v1, p0}, Lcom/android/systemui/k4/K4Network$Session$$ExternalSyntheticLambda13;-><init>(Lcom/android/systemui/k4/K4Network$Session;)V

    invoke-direct {p1, v0, v1}, Lcom/android/systemui/k4/K4Audio;-><init>(Landroid/content/Context;Lcom/android/systemui/k4/K4Network$Sink;)V

    iput-object p1, p0, Lcom/android/systemui/k4/K4Network$Session;->audio:Lcom/android/systemui/k4/K4Audio;

    .line 687
    new-instance p1, Lcom/android/systemui/k4/K4Network$Session$4;

    invoke-direct {p1, p0}, Lcom/android/systemui/k4/K4Network$Session$4;-><init>(Lcom/android/systemui/k4/K4Network$Session;)V

    iput-object p1, p0, Lcom/android/systemui/k4/K4Network$Session;->cards:Landroid/content/BroadcastReceiver;

    .line 180
    return-void
.end method

.method synthetic constructor <init>(Lcom/android/systemui/k4/K4Network;Lcom/android/systemui/k4/K4Network-IA;)V
    .registers 3

    invoke-direct {p0, p1}, Lcom/android/systemui/k4/K4Network$Session;-><init>(Lcom/android/systemui/k4/K4Network;)V

    return-void
.end method

.method static synthetic lambda$defaultNetwork$0(Landroid/net/ConnectivityManager;Landroid/net/ConnectivityManager$NetworkCallback;)V
    .registers 2

    .line 453
    invoke-virtual {p0, p1}, Landroid/net/ConnectivityManager;->unregisterNetworkCallback(Landroid/net/ConnectivityManager$NetworkCallback;)V

    return-void
.end method

.method static synthetic lambda$observe$0(Landroid/telephony/SubscriptionManager;Landroid/telephony/SubscriptionManager$OnSubscriptionsChangedListener;)V
    .registers 2

    .line 733
    invoke-virtual {p0, p1}, Landroid/telephony/SubscriptionManager;->removeOnSubscriptionsChangedListener(Landroid/telephony/SubscriptionManager$OnSubscriptionsChangedListener;)V

    return-void
.end method

.method static synthetic lambda$observe$1(Landroid/telephony/TelephonyManager;Lcom/android/systemui/k4/K4Network$Session$Calls;)V
    .registers 2

    .line 743
    invoke-virtual {p0, p1}, Landroid/telephony/TelephonyManager;->unregisterTelephonyCallback(Landroid/telephony/TelephonyCallback;)V

    return-void
.end method

.method static synthetic lambda$observe$3(Landroid/os/PowerManager;Landroid/os/PowerManager$OnThermalStatusChangedListener;)V
    .registers 2

    .line 750
    invoke-virtual {p0, p1}, Landroid/os/PowerManager;->removeThermalStatusListener(Landroid/os/PowerManager$OnThermalStatusChangedListener;)V

    return-void
.end method

.method static synthetic lambda$watch$0(Landroid/net/ConnectivityManager;Lcom/android/systemui/k4/K4Network$Session$Transport;)V
    .registers 2

    .line 430
    invoke-virtual {p0, p1}, Landroid/net/ConnectivityManager;->unregisterNetworkCallback(Landroid/net/ConnectivityManager$NetworkCallback;)V

    return-void
.end method

.method static synthetic lambda$wifiRestarts$0(Landroid/net/wifi/WifiManager;Landroid/net/wifi/WifiManager$SubsystemRestartTrackingCallback;)V
    .registers 2

    .line 466
    invoke-virtual {p0, p1}, Landroid/net/wifi/WifiManager;->unregisterSubsystemRestartTrackingCallback(Landroid/net/wifi/WifiManager$SubsystemRestartTrackingCallback;)V

    return-void
.end method


# virtual methods
.method bindPolicy(Landroid/telephony/TelephonyManager;I)V
    .registers 6

    .line 620
    const-string v0, "K4Network"

    if-ltz p2, :cond_73

    const v1, 0x7fffffff

    if-eq p2, v1, :cond_73

    iget-boolean v1, p0, Lcom/android/systemui/k4/K4Network$Session;->policyCleanupFailed:Z

    if-nez v1, :cond_73

    iget-object v1, p0, Lcom/android/systemui/k4/K4Network$Session;->policy:Lcom/android/systemui/k4/K4Network$DataPolicy;

    if-eqz v1, :cond_18

    iget-object v1, p0, Lcom/android/systemui/k4/K4Network$Session;->policy:Lcom/android/systemui/k4/K4Network$DataPolicy;

    iget v1, v1, Lcom/android/systemui/k4/K4Network$DataPolicy;->sub:I

    if-ne v1, p2, :cond_18

    goto :goto_73

    .line 622
    :cond_18
    invoke-virtual {p0}, Lcom/android/systemui/k4/K4Network$Session;->retirePolicy()V

    .line 624
    iget-object v1, p0, Lcom/android/systemui/k4/K4Network$Session;->lastCause:Ljava/lang/String;

    if-eqz v1, :cond_2d

    const-string v1, "ok"

    iget-object v2, p0, Lcom/android/systemui/k4/K4Network$Session;->lastCause:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2d

    const-string v1, ""

    iput-object v1, p0, Lcom/android/systemui/k4/K4Network$Session;->lastCause:Ljava/lang/String;

    .line 625
    :cond_2d
    iget-boolean v1, p0, Lcom/android/systemui/k4/K4Network$Session;->policyCleanupFailed:Z

    if-eqz v1, :cond_32

    return-void

    .line 627
    :cond_32
    :try_start_32
    invoke-virtual {p1, p2}, Landroid/telephony/TelephonyManager;->createForSubscriptionId(I)Landroid/telephony/TelephonyManager;

    move-result-object p1

    .line 628
    if-nez p1, :cond_39

    return-void

    .line 629
    :cond_39
    new-instance v1, Lcom/android/systemui/k4/K4Network$DataPolicy;

    invoke-direct {v1, p1, p2, p0}, Lcom/android/systemui/k4/K4Network$DataPolicy;-><init>(Landroid/telephony/TelephonyManager;ILcom/android/systemui/k4/K4Network$Session;)V

    .line 630
    iput-object v1, p0, Lcom/android/systemui/k4/K4Network$Session;->policy:Lcom/android/systemui/k4/K4Network$DataPolicy;

    .line 631
    iget-object p2, p0, Lcom/android/systemui/k4/K4Network$Session;->this$0:Lcom/android/systemui/k4/K4Network;

    invoke-static {p2}, Lcom/android/systemui/k4/K4Network;->-$$Nest$fgetcontext(Lcom/android/systemui/k4/K4Network;)Landroid/content/Context;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/Context;->getMainExecutor()Ljava/util/concurrent/Executor;

    move-result-object p2

    invoke-virtual {p1, p2, v1}, Landroid/telephony/TelephonyManager;->registerTelephonyCallback(Ljava/util/concurrent/Executor;Landroid/telephony/TelephonyCallback;)V
    :try_end_4d
    .catch Ljava/lang/RuntimeException; {:try_start_32 .. :try_end_4d} :catch_69

    .line 634
    :try_start_4d
    new-instance p2, Lcom/android/systemui/k4/K4Network$DataCause;

    invoke-direct {p2, v1}, Lcom/android/systemui/k4/K4Network$DataCause;-><init>(Lcom/android/systemui/k4/K4Network$DataPolicy;)V

    .line 635
    iget-object v2, p0, Lcom/android/systemui/k4/K4Network$Session;->this$0:Lcom/android/systemui/k4/K4Network;

    invoke-static {v2}, Lcom/android/systemui/k4/K4Network;->-$$Nest$fgetcontext(Lcom/android/systemui/k4/K4Network;)Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getMainExecutor()Ljava/util/concurrent/Executor;

    move-result-object v2

    invoke-virtual {p1, v2, p2}, Landroid/telephony/TelephonyManager;->registerTelephonyCallback(Ljava/util/concurrent/Executor;Landroid/telephony/TelephonyCallback;)V

    .line 636
    iput-object p2, v1, Lcom/android/systemui/k4/K4Network$DataPolicy;->cause:Lcom/android/systemui/k4/K4Network$DataCause;
    :try_end_61
    .catch Ljava/lang/RuntimeException; {:try_start_4d .. :try_end_61} :catch_62

    .line 639
    goto :goto_68

    .line 637
    :catch_62
    move-exception p1

    .line 638
    :try_start_63
    const-string p1, "Data cause unavailable"

    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_68
    .catch Ljava/lang/RuntimeException; {:try_start_63 .. :try_end_68} :catch_69

    .line 643
    :goto_68
    goto :goto_72

    .line 640
    :catch_69
    move-exception p1

    .line 641
    invoke-virtual {p0}, Lcom/android/systemui/k4/K4Network$Session;->retirePolicy()V

    .line 642
    const-string p1, "Data policy unavailable"

    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 644
    :goto_72
    return-void

    .line 621
    :cond_73
    :goto_73
    return-void
.end method

.method card(Landroid/content/Intent;)V
    .registers 6

    .line 263
    const-string v0, "android.telephony.extra.SLOT_INDEX"

    const/4 v1, -0x1

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    .line 264
    const-string v2, "android.telephony.extra.SIM_STATE"

    invoke-virtual {p1, v2, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    .line 265
    const/4 v1, 0x1

    if-eqz v0, :cond_12

    if-ne v0, v1, :cond_3d

    :cond_12
    if-eq p1, v1, :cond_20

    const/16 v2, 0x8

    if-eq p1, v2, :cond_20

    const/16 v2, 0x9

    if-eq p1, v2, :cond_20

    const/16 v2, 0xb

    if-ne p1, v2, :cond_3d

    .line 266
    :cond_20
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "sim"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    if-ne p1, v1, :cond_38

    const-string p1, "absent"

    goto :goto_3a

    :cond_38
    const-string p1, "present"

    :goto_3a
    invoke-virtual {p0, v0, p1}, Lcom/android/systemui/k4/K4Network$Session;->moment(Ljava/lang/String;Ljava/lang/String;)V

    .line 267
    :cond_3d
    return-void
.end method

.method cause(Ljava/lang/String;)V
    .registers 5

    .line 601
    invoke-virtual {p0}, Lcom/android/systemui/k4/K4Network$Session;->live()Z

    move-result v0

    if-eqz v0, :cond_33

    iget-object v0, p0, Lcom/android/systemui/k4/K4Network$Session;->lastCause:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_33

    iget-object v0, p0, Lcom/android/systemui/k4/K4Network$Session;->lastCause:Ljava/lang/String;

    const-string v1, "ok"

    if-nez v0, :cond_1b

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1b

    goto :goto_33

    .line 602
    :cond_1b
    iput-object p1, p0, Lcom/android/systemui/k4/K4Network$Session;->lastCause:Ljava/lang/String;

    .line 603
    const-string v0, "data_cause"

    invoke-virtual {p0, v0, p1}, Lcom/android/systemui/k4/K4Network$Session;->moment(Ljava/lang/String;Ljava/lang/String;)V

    .line 604
    iget-boolean v2, p0, Lcom/android/systemui/k4/K4Network$Session;->interactive:Z

    if-eqz v2, :cond_2a

    invoke-virtual {p0, v0, p1}, Lcom/android/systemui/k4/K4Network$Session;->send(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_32

    .line 605
    :cond_2a
    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_32

    iput-object p1, p0, Lcom/android/systemui/k4/K4Network$Session;->darkCause:Ljava/lang/String;

    .line 606
    :cond_32
    :goto_32
    return-void

    .line 601
    :cond_33
    :goto_33
    return-void
.end method

.method change(Ljava/lang/String;Ljava/lang/String;)V
    .registers 8

    .line 230
    const-string v0, "sig"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_12

    invoke-virtual {p0}, Lcom/android/systemui/k4/K4Network$Session;->live()Z

    move-result v0

    if-eqz v0, :cond_11

    invoke-virtual {p0, p1, p2}, Lcom/android/systemui/k4/K4Network$Session;->moment(Ljava/lang/String;Ljava/lang/String;)V

    :cond_11
    return-void

    .line 231
    :cond_12
    invoke-virtual {p0}, Lcom/android/systemui/k4/K4Network$Session;->live()Z

    move-result v0

    if-eqz v0, :cond_91

    iget-object v0, p0, Lcom/android/systemui/k4/K4Network$Session;->latest:Ljava/util/HashMap;

    invoke-virtual {v0, p1, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_25

    goto :goto_91

    .line 232
    :cond_25
    invoke-virtual {p0, p1, p2}, Lcom/android/systemui/k4/K4Network$Session;->moment(Ljava/lang/String;Ljava/lang/String;)V

    .line 233
    iget-boolean v0, p0, Lcom/android/systemui/k4/K4Network$Session;->interactive:Z

    if-eqz v0, :cond_30

    .line 234
    invoke-virtual {p0, p1, p2}, Lcom/android/systemui/k4/K4Network$Session;->send(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_90

    .line 237
    :cond_30
    const-string v0, "airplane"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_3e

    .line 238
    iput-boolean v1, p0, Lcom/android/systemui/k4/K4Network$Session;->airplaneChanged:Z

    .line 239
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/systemui/k4/K4Network$Session;->wifiPending:Z

    .line 241
    :cond_3e
    const-string v0, "call"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const-string v3, "wifi"

    if-eqz v2, :cond_6f

    .line 242
    const-string v2, "active"

    invoke-virtual {v2, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const-string v4, "unknown"

    if-eqz v2, :cond_67

    .line 243
    iget-object p2, p0, Lcom/android/systemui/k4/K4Network$Session;->counts:Ljava/util/HashMap;

    invoke-virtual {p2, v0}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_5c

    iput-boolean v1, p0, Lcom/android/systemui/k4/K4Network$Session;->callGap:Z

    .line 244
    :cond_5c
    iget-object p2, p0, Lcom/android/systemui/k4/K4Network$Session;->latest:Ljava/util/HashMap;

    invoke-virtual {p2, v3, v4}, Ljava/util/HashMap;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    iput-object p2, p0, Lcom/android/systemui/k4/K4Network$Session;->darkWifi:Ljava/lang/String;

    goto :goto_6f

    .line 245
    :cond_67
    invoke-virtual {v4, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_6f

    iput-boolean v1, p0, Lcom/android/systemui/k4/K4Network$Session;->callGap:Z

    .line 248
    :cond_6f
    :goto_6f
    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_8d

    iget-object p2, p0, Lcom/android/systemui/k4/K4Network$Session;->counts:Ljava/util/HashMap;

    invoke-virtual {p2, v0}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_8d

    iget-object p2, p0, Lcom/android/systemui/k4/K4Network$Session;->latest:Ljava/util/HashMap;

    .line 249
    invoke-virtual {p2, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    const-string v0, "idle"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_8d

    iput-boolean v1, p0, Lcom/android/systemui/k4/K4Network$Session;->callGap:Z

    .line 250
    :cond_8d
    invoke-virtual {p0, p1}, Lcom/android/systemui/k4/K4Network$Session;->count(Ljava/lang/String;)V

    .line 252
    :goto_90
    return-void

    .line 231
    :cond_91
    :goto_91
    return-void
.end method

.method close()V
    .registers 4

    .line 755
    invoke-virtual {p0}, Lcom/android/systemui/k4/K4Network$Session;->retirePolicy()V

    .line 756
    iget-object v0, p0, Lcom/android/systemui/k4/K4Network$Session;->flow:Lcom/android/systemui/k4/K4Flow;

    invoke-virtual {v0}, Lcom/android/systemui/k4/K4Flow;->stop()V

    .line 757
    iget-object v0, p0, Lcom/android/systemui/k4/K4Network$Session;->sims:Lcom/android/systemui/k4/K4Sims;

    invoke-virtual {v0}, Lcom/android/systemui/k4/K4Sims;->close()V

    .line 758
    iget-object v0, p0, Lcom/android/systemui/k4/K4Network$Session;->cleanup:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_13
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2c

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Runnable;

    .line 759
    :try_start_1f
    invoke-interface {v1}, Ljava/lang/Runnable;->run()V
    :try_end_22
    .catch Ljava/lang/RuntimeException; {:try_start_1f .. :try_end_22} :catch_23
    .catch Ljava/lang/LinkageError; {:try_start_1f .. :try_end_22} :catch_23

    .line 762
    goto :goto_2b

    .line 760
    :catch_23
    move-exception v1

    .line 761
    const-string v1, "K4Network"

    const-string v2, "Listener cleanup failed"

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 763
    :goto_2b
    goto :goto_13

    .line 764
    :cond_2c
    iget-object v0, p0, Lcom/android/systemui/k4/K4Network$Session;->cleanup:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 765
    iget-object v0, p0, Lcom/android/systemui/k4/K4Network$Session;->latest:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V

    .line 766
    iget-object v0, p0, Lcom/android/systemui/k4/K4Network$Session;->counts:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V

    .line 767
    return-void
.end method

.method count(Ljava/lang/String;)V
    .registers 4

    .line 270
    iget-object v0, p0, Lcom/android/systemui/k4/K4Network$Session;->counts:Ljava/util/HashMap;

    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Ljava/util/HashMap;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 271
    const v1, 0x7fffffff

    if-ge v0, v1, :cond_21

    iget-object v1, p0, Lcom/android/systemui/k4/K4Network$Session;->counts:Ljava/util/HashMap;

    add-int/lit8 v0, v0, 0x1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v1, p1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 272
    :cond_21
    return-void
.end method

.method defaultData()I
    .registers 2

    .line 590
    :try_start_0
    invoke-static {}, Landroid/telephony/SubscriptionManager;->getDefaultDataSubscriptionId()I

    move-result v0
    :try_end_4
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_4} :catch_5

    return v0

    .line 591
    :catch_5
    move-exception v0

    const/4 v0, -0x1

    return v0
.end method

.method defaultNetwork()V
    .registers 5

    .line 438
    :try_start_0
    iget-object v0, p0, Lcom/android/systemui/k4/K4Network$Session;->this$0:Lcom/android/systemui/k4/K4Network;

    invoke-static {v0}, Lcom/android/systemui/k4/K4Network;->-$$Nest$fgetcontext(Lcom/android/systemui/k4/K4Network;)Landroid/content/Context;

    move-result-object v0

    const-class v1, Landroid/net/ConnectivityManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/ConnectivityManager;

    .line 439
    new-instance v1, Lcom/android/systemui/k4/K4Network$Session$2;

    invoke-direct {v1, p0}, Lcom/android/systemui/k4/K4Network$Session$2;-><init>(Lcom/android/systemui/k4/K4Network$Session;)V

    .line 452
    new-instance v2, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    invoke-virtual {v0, v1, v2}, Landroid/net/ConnectivityManager;->registerDefaultNetworkCallback(Landroid/net/ConnectivityManager$NetworkCallback;Landroid/os/Handler;)V

    .line 453
    iget-object v2, p0, Lcom/android/systemui/k4/K4Network$Session;->cleanup:Ljava/util/ArrayList;

    new-instance v3, Lcom/android/systemui/k4/K4Network$Session$$ExternalSyntheticLambda3;

    invoke-direct {v3, v0, v1}, Lcom/android/systemui/k4/K4Network$Session$$ExternalSyntheticLambda3;-><init>(Landroid/net/ConnectivityManager;Landroid/net/ConnectivityManager$NetworkCallback;)V

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_29
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_29} :catch_2a

    .line 454
    goto :goto_32

    :catch_2a
    move-exception v0

    const-string v0, "default_net"

    const-string v1, "unknown"

    invoke-virtual {p0, v0, v1}, Lcom/android/systemui/k4/K4Network$Session;->change(Ljava/lang/String;Ljava/lang/String;)V

    .line 455
    :goto_32
    return-void
.end method

.method finishWifiLoss()V
    .registers 2

    .line 201
    iget-boolean v0, p0, Lcom/android/systemui/k4/K4Network$Session;->wifiPending:Z

    if-eqz v0, :cond_9

    const-string v0, "wifi_loss"

    invoke-virtual {p0, v0}, Lcom/android/systemui/k4/K4Network$Session;->count(Ljava/lang/String;)V

    .line 202
    :cond_9
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/systemui/k4/K4Network$Session;->wifiPending:Z

    .line 203
    return-void
.end method

.method firmware()V
    .registers 4

    .line 328
    const/4 v0, 0x0

    :try_start_1
    const-string v1, "sys.wifi_fw_recovery"

    invoke-static {v1}, Landroid/os/SemSystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1
    :try_end_7
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_7} :catch_8
    .catch Ljava/lang/LinkageError; {:try_start_1 .. :try_end_7} :catch_8

    .line 329
    goto :goto_a

    :catch_8
    move-exception v1

    move-object v1, v0

    .line 330
    :goto_a
    const-string v2, "wifi_fw"

    invoke-static {v1}, Lcom/android/systemui/k4/K4Network;->fwState(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v2, v1}, Lcom/android/systemui/k4/K4Network$Session;->change(Ljava/lang/String;Ljava/lang/String;)V

    .line 331
    :try_start_13
    const-string v1, "sys.wifi_dp_watchdog"

    invoke-static {v1}, Landroid/os/SemSystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_19
    .catch Ljava/lang/RuntimeException; {:try_start_13 .. :try_end_19} :catch_1a
    .catch Ljava/lang/LinkageError; {:try_start_13 .. :try_end_19} :catch_1a

    goto :goto_1b

    .line 332
    :catch_1a
    move-exception v1

    :goto_1b
    nop

    .line 333
    invoke-static {v0}, Lcom/android/systemui/k4/K4Network;->dpState(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 334
    const-string v1, "unknown"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const-string v2, "wifi_dp"

    if-eqz v1, :cond_32

    iget-object v1, p0, Lcom/android/systemui/k4/K4Network$Session;->latest:Ljava/util/HashMap;

    invoke-virtual {v1, v2}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_35

    :cond_32
    invoke-virtual {p0, v2, v0}, Lcom/android/systemui/k4/K4Network$Session;->change(Ljava/lang/String;Ljava/lang/String;)V

    .line 335
    :cond_35
    return-void
.end method

.method synthetic lambda$new$0$com-android-systemui-k4-K4Network$Session(Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    .line 658
    invoke-virtual {p0}, Lcom/android/systemui/k4/K4Network$Session;->live()Z

    move-result v0

    if-eqz v0, :cond_f

    iget-object v0, p0, Lcom/android/systemui/k4/K4Network$Session;->this$0:Lcom/android/systemui/k4/K4Network;

    invoke-static {v0}, Lcom/android/systemui/k4/K4Network;->-$$Nest$fgetsink(Lcom/android/systemui/k4/K4Network;)Lcom/android/systemui/k4/K4Network$Sink;

    move-result-object v0

    invoke-interface {v0, p1, p2}, Lcom/android/systemui/k4/K4Network$Sink;->event(Ljava/lang/String;Ljava/lang/String;)V

    .line 659
    :cond_f
    return-void
.end method

.method synthetic lambda$new$1$com-android-systemui-k4-K4Network$Session(Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    .line 663
    invoke-virtual {p0}, Lcom/android/systemui/k4/K4Network$Session;->live()Z

    move-result v0

    if-eqz v0, :cond_f

    iget-object v0, p0, Lcom/android/systemui/k4/K4Network$Session;->this$0:Lcom/android/systemui/k4/K4Network;

    invoke-static {v0}, Lcom/android/systemui/k4/K4Network;->-$$Nest$fgetsink(Lcom/android/systemui/k4/K4Network;)Lcom/android/systemui/k4/K4Network$Sink;

    move-result-object v0

    invoke-interface {v0, p1, p2}, Lcom/android/systemui/k4/K4Network$Sink;->event(Ljava/lang/String;Ljava/lang/String;)V

    .line 664
    :cond_f
    return-void
.end method

.method synthetic lambda$observe$2$com-android-systemui-k4-K4Network$Session(I)V
    .registers 3

    .line 748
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

    .line 701
    iget-object v0, p0, Lcom/android/systemui/k4/K4Network$Session;->this$0:Lcom/android/systemui/k4/K4Network;

    invoke-static {v0}, Lcom/android/systemui/k4/K4Network;->-$$Nest$fgetcontext(Lcom/android/systemui/k4/K4Network;)Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/android/systemui/k4/K4Network$Session;->receiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    return-void
.end method

.method synthetic lambda$open$1$com-android-systemui-k4-K4Network$Session()V
    .registers 3

    .line 703
    iget-object v0, p0, Lcom/android/systemui/k4/K4Network$Session;->this$0:Lcom/android/systemui/k4/K4Network;

    invoke-static {v0}, Lcom/android/systemui/k4/K4Network;->-$$Nest$fgetcontext(Lcom/android/systemui/k4/K4Network;)Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/android/systemui/k4/K4Network$Session;->cards:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    return-void
.end method

.method live()Z
    .registers 2

    .line 205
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

    .line 581
    iget v0, p0, Lcom/android/systemui/k4/K4Network$Session;->singleSub:I

    const-string v1, "unknown"

    if-ltz v0, :cond_b

    const-string v0, "subscriptions"

    invoke-virtual {p0, v0, v1}, Lcom/android/systemui/k4/K4Network$Session;->send(Ljava/lang/String;Ljava/lang/String;)V

    .line 582
    :cond_b
    const/4 v0, -0x1

    iput v0, p0, Lcom/android/systemui/k4/K4Network$Session;->singleSub:I

    .line 583
    const-string v0, "data"

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v2}, Lcom/android/systemui/k4/K4Network$Session;->send(Ljava/lang/String;Ljava/lang/String;)V

    .line 584
    const-string v0, "sim0"

    invoke-virtual {p0, v0, v1}, Lcom/android/systemui/k4/K4Network$Session;->change(Ljava/lang/String;Ljava/lang/String;)V

    .line 585
    const-string v0, "sim1"

    invoke-virtual {p0, v0, v1}, Lcom/android/systemui/k4/K4Network$Session;->change(Ljava/lang/String;Ljava/lang/String;)V

    .line 586
    const-string v0, "sim"

    invoke-virtual {p0, v0, v1}, Lcom/android/systemui/k4/K4Network$Session;->change(Ljava/lang/String;Ljava/lang/String;)V

    .line 587
    return-void
.end method

.method moment(Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    .line 255
    :try_start_0
    iget-object v0, p0, Lcom/android/systemui/k4/K4Network$Session;->this$0:Lcom/android/systemui/k4/K4Network;

    invoke-static {v0}, Lcom/android/systemui/k4/K4Network;->-$$Nest$fgetsink(Lcom/android/systemui/k4/K4Network;)Lcom/android/systemui/k4/K4Network$Sink;

    move-result-object v0

    invoke-interface {v0, p1, p2}, Lcom/android/systemui/k4/K4Network$Sink;->moment(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_9
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_9} :catch_a

    .line 256
    goto :goto_12

    :catch_a
    move-exception p1

    const-string p1, "K4Network"

    const-string p2, "Moment delivery failed"

    invoke-static {p1, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 257
    :goto_12
    return-void
.end method

.method networks()V
    .registers 11

    .line 473
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 474
    const-string v1, "wifi_network"

    const/4 v2, 0x1

    invoke-virtual {p0, v0, v1, v2}, Lcom/android/systemui/k4/K4Network$Session;->watch(Ljava/util/ArrayList;Ljava/lang/String;I)V

    .line 475
    const-string v1, "data"

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2}, Lcom/android/systemui/k4/K4Network$Session;->watch(Ljava/util/ArrayList;Ljava/lang/String;I)V

    .line 476
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_18

    return-void

    .line 480
    :cond_18
    :try_start_18
    iget-object v1, p0, Lcom/android/systemui/k4/K4Network$Session;->this$0:Lcom/android/systemui/k4/K4Network;

    invoke-static {v1}, Lcom/android/systemui/k4/K4Network;->-$$Nest$fgetcontext(Lcom/android/systemui/k4/K4Network;)Landroid/content/Context;

    move-result-object v1

    const-class v3, Landroid/net/ConnectivityManager;

    invoke-virtual {v1, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/ConnectivityManager;

    .line 481
    invoke-virtual {v1}, Landroid/net/ConnectivityManager;->getAllNetworks()[Landroid/net/Network;

    move-result-object v3

    array-length v4, v3

    :goto_2b
    if-ge v2, v4, :cond_76

    aget-object v5, v3, v2

    .line 482
    invoke-virtual {v1, v5}, Landroid/net/ConnectivityManager;->getNetworkCapabilities(Landroid/net/Network;)Landroid/net/NetworkCapabilities;

    move-result-object v6

    .line 483
    if-eqz v6, :cond_73

    const/16 v7, 0xc

    invoke-virtual {v6, v7}, Landroid/net/NetworkCapabilities;->hasCapability(I)Z

    move-result v7

    if-eqz v7, :cond_73

    .line 484
    const/16 v7, 0xf

    invoke-virtual {v6, v7}, Landroid/net/NetworkCapabilities;->hasCapability(I)Z

    move-result v7

    if-eqz v7, :cond_73

    .line 485
    const/16 v7, 0xd

    invoke-virtual {v6, v7}, Landroid/net/NetworkCapabilities;->hasCapability(I)Z

    move-result v7

    if-eqz v7, :cond_73

    .line 486
    const/16 v7, 0xe

    invoke-virtual {v6, v7}, Landroid/net/NetworkCapabilities;->hasCapability(I)Z

    move-result v7

    if-eqz v7, :cond_73

    .line 487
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

    .line 481
    :cond_73
    add-int/lit8 v2, v2, 0x1

    goto :goto_2b

    .line 490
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

    .line 491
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

    .line 497
    :cond_99
    goto :goto_b8

    .line 492
    :catch_9a
    move-exception v1

    .line 493
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_9f
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_b8

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/systemui/k4/K4Network$Session$Transport;

    .line 494
    iget-object v2, v1, Lcom/android/systemui/k4/K4Network$Session$Transport;->seen:Ljava/util/HashSet;

    invoke-virtual {v2}, Ljava/util/HashSet;->clear()V

    .line 495
    iget-object v1, v1, Lcom/android/systemui/k4/K4Network$Session$Transport;->key:Ljava/lang/String;

    const-string v2, "unknown"

    invoke-virtual {p0, v1, v2}, Lcom/android/systemui/k4/K4Network$Session;->change(Ljava/lang/String;Ljava/lang/String;)V

    .line 496
    goto :goto_9f

    .line 498
    :cond_b8
    :goto_b8
    return-void
.end method

.method observe()V
    .registers 7

    .line 712
    const-string v0, "airplane"

    const-string v1, "unknown"

    invoke-static {}, Lcom/android/systemui/k4/K4Network;->-$$Nest$sfgetpendingRemoval()Lcom/android/systemui/k4/K4Network$DataPolicy;

    move-result-object v2

    const/4 v3, 0x1

    if-eqz v2, :cond_1c

    .line 713
    invoke-static {}, Lcom/android/systemui/k4/K4Network;->-$$Nest$sfgetpendingRemoval()Lcom/android/systemui/k4/K4Network$DataPolicy;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/systemui/k4/K4Network$DataPolicy;->remove()Z

    move-result v2

    if-eqz v2, :cond_1a

    const/4 v2, 0x0

    invoke-static {v2}, Lcom/android/systemui/k4/K4Network;->-$$Nest$sfputpendingRemoval(Lcom/android/systemui/k4/K4Network$DataPolicy;)V

    goto :goto_1c

    .line 714
    :cond_1a
    iput-boolean v3, p0, Lcom/android/systemui/k4/K4Network$Session;->policyCleanupFailed:Z

    .line 717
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

    .line 718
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

    .line 719
    goto :goto_40

    :catch_3c
    move-exception v2

    invoke-virtual {p0, v0, v1}, Lcom/android/systemui/k4/K4Network$Session;->change(Ljava/lang/String;Ljava/lang/String;)V

    .line 721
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

    .line 722
    goto :goto_5c

    :catch_56
    move-exception v0

    const-string v0, "wifi"

    invoke-virtual {p0, v0, v1}, Lcom/android/systemui/k4/K4Network$Session;->change(Ljava/lang/String;Ljava/lang/String;)V

    .line 723
    :goto_5c
    invoke-virtual {p0}, Lcom/android/systemui/k4/K4Network$Session;->networks()V

    .line 724
    invoke-virtual {p0}, Lcom/android/systemui/k4/K4Network$Session;->defaultNetwork()V

    .line 725
    invoke-virtual {p0}, Lcom/android/systemui/k4/K4Network$Session;->wifiRestarts()V

    .line 727
    :try_start_65
    iget-object v0, p0, Lcom/android/systemui/k4/K4Network$Session;->this$0:Lcom/android/systemui/k4/K4Network;

    invoke-static {v0}, Lcom/android/systemui/k4/K4Network;->-$$Nest$fgetcontext(Lcom/android/systemui/k4/K4Network;)Landroid/content/Context;

    move-result-object v0

    const-class v2, Landroid/telephony/SubscriptionManager;

    invoke-virtual {v0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/SubscriptionManager;

    .line 728
    new-instance v2, Lcom/android/systemui/k4/K4Network$Session$5;

    invoke-direct {v2, p0}, Lcom/android/systemui/k4/K4Network$Session$5;-><init>(Lcom/android/systemui/k4/K4Network$Session;)V

    .line 732
    iget-object v3, p0, Lcom/android/systemui/k4/K4Network$Session;->this$0:Lcom/android/systemui/k4/K4Network;

    invoke-static {v3}, Lcom/android/systemui/k4/K4Network;->-$$Nest$fgetcontext(Lcom/android/systemui/k4/K4Network;)Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getMainExecutor()Ljava/util/concurrent/Executor;

    move-result-object v3

    invoke-virtual {v0, v3, v2}, Landroid/telephony/SubscriptionManager;->addOnSubscriptionsChangedListener(Ljava/util/concurrent/Executor;Landroid/telephony/SubscriptionManager$OnSubscriptionsChangedListener;)V

    .line 733
    iget-object v3, p0, Lcom/android/systemui/k4/K4Network$Session;->cleanup:Ljava/util/ArrayList;

    new-instance v4, Lcom/android/systemui/k4/K4Network$Session$$ExternalSyntheticLambda4;

    invoke-direct {v4, v0, v2}, Lcom/android/systemui/k4/K4Network$Session$$ExternalSyntheticLambda4;-><init>(Landroid/telephony/SubscriptionManager;Landroid/telephony/SubscriptionManager$OnSubscriptionsChangedListener;)V

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 734
    invoke-virtual {p0}, Lcom/android/systemui/k4/K4Network$Session;->sim()V
    :try_end_92
    .catch Ljava/lang/RuntimeException; {:try_start_65 .. :try_end_92} :catch_93

    .line 735
    goto :goto_97

    :catch_93
    move-exception v0

    invoke-virtual {p0}, Lcom/android/systemui/k4/K4Network$Session;->missingSim()V

    .line 737
    :goto_97
    :try_start_97
    iget-object v0, p0, Lcom/android/systemui/k4/K4Network$Session;->this$0:Lcom/android/systemui/k4/K4Network;

    invoke-static {v0}, Lcom/android/systemui/k4/K4Network;->-$$Nest$fgetcontext(Lcom/android/systemui/k4/K4Network;)Landroid/content/Context;

    move-result-object v0

    const-class v2, Landroid/telephony/TelephonyManager;

    invoke-virtual {v0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/TelephonyManager;

    .line 738
    iget-object v2, p0, Lcom/android/systemui/k4/K4Network$Session;->cleanup:Ljava/util/ArrayList;

    iget-object v3, p0, Lcom/android/systemui/k4/K4Network$Session;->audio:Lcom/android/systemui/k4/K4Audio;

    invoke-static {v3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v4, Lcom/android/systemui/k4/K4Network$Session$$ExternalSyntheticLambda5;

    invoke-direct {v4, v3}, Lcom/android/systemui/k4/K4Network$Session$$ExternalSyntheticLambda5;-><init>(Lcom/android/systemui/k4/K4Audio;)V

    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_b4
    .catch Ljava/lang/RuntimeException; {:try_start_97 .. :try_end_b4} :catch_de

    .line 739
    :try_start_b4
    iget-object v2, p0, Lcom/android/systemui/k4/K4Network$Session;->audio:Lcom/android/systemui/k4/K4Audio;

    invoke-virtual {v2}, Lcom/android/systemui/k4/K4Audio;->open()V
    :try_end_b9
    .catch Ljava/lang/RuntimeException; {:try_start_b4 .. :try_end_b9} :catch_ba
    .catch Ljava/lang/LinkageError; {:try_start_b4 .. :try_end_b9} :catch_ba

    .line 740
    :goto_b9
    goto :goto_c1

    :catch_ba
    move-exception v2

    :try_start_bb
    const-string v2, "audio_gap"

    invoke-virtual {p0, v2, v1}, Lcom/android/systemui/k4/K4Network$Session;->send(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_b9

    .line 741
    :goto_c1
    new-instance v2, Lcom/android/systemui/k4/K4Network$Session$Calls;

    invoke-direct {v2, p0}, Lcom/android/systemui/k4/K4Network$Session$Calls;-><init>(Lcom/android/systemui/k4/K4Network$Session;)V

    .line 742
    iget-object v3, p0, Lcom/android/systemui/k4/K4Network$Session;->this$0:Lcom/android/systemui/k4/K4Network;

    invoke-static {v3}, Lcom/android/systemui/k4/K4Network;->-$$Nest$fgetcontext(Lcom/android/systemui/k4/K4Network;)Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getMainExecutor()Ljava/util/concurrent/Executor;

    move-result-object v3

    invoke-virtual {v0, v3, v2}, Landroid/telephony/TelephonyManager;->registerTelephonyCallback(Ljava/util/concurrent/Executor;Landroid/telephony/TelephonyCallback;)V

    .line 743
    iget-object v3, p0, Lcom/android/systemui/k4/K4Network$Session;->cleanup:Ljava/util/ArrayList;

    new-instance v4, Lcom/android/systemui/k4/K4Network$Session$$ExternalSyntheticLambda6;

    invoke-direct {v4, v0, v2}, Lcom/android/systemui/k4/K4Network$Session$$ExternalSyntheticLambda6;-><init>(Landroid/telephony/TelephonyManager;Lcom/android/systemui/k4/K4Network$Session$Calls;)V

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_dd
    .catch Ljava/lang/RuntimeException; {:try_start_bb .. :try_end_dd} :catch_de

    .line 744
    goto :goto_e7

    :catch_de
    move-exception v0

    invoke-virtual {p0, v1}, Lcom/android/systemui/k4/K4Network$Session;->phase(Ljava/lang/String;)V

    const-string v0, "call"

    invoke-virtual {p0, v0, v1}, Lcom/android/systemui/k4/K4Network$Session;->change(Ljava/lang/String;Ljava/lang/String;)V

    .line 746
    :goto_e7
    :try_start_e7
    iget-object v0, p0, Lcom/android/systemui/k4/K4Network$Session;->this$0:Lcom/android/systemui/k4/K4Network;

    invoke-static {v0}, Lcom/android/systemui/k4/K4Network;->-$$Nest$fgetcontext(Lcom/android/systemui/k4/K4Network;)Landroid/content/Context;

    move-result-object v0

    const-class v2, Landroid/os/PowerManager;

    invoke-virtual {v0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/PowerManager;

    .line 747
    new-instance v2, Lcom/android/systemui/k4/K4Network$Session$$ExternalSyntheticLambda7;

    invoke-direct {v2, p0}, Lcom/android/systemui/k4/K4Network$Session$$ExternalSyntheticLambda7;-><init>(Lcom/android/systemui/k4/K4Network$Session;)V

    .line 749
    iget-object v3, p0, Lcom/android/systemui/k4/K4Network$Session;->this$0:Lcom/android/systemui/k4/K4Network;

    invoke-static {v3}, Lcom/android/systemui/k4/K4Network;->-$$Nest$fgetcontext(Lcom/android/systemui/k4/K4Network;)Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getMainExecutor()Ljava/util/concurrent/Executor;

    move-result-object v3

    invoke-virtual {v0, v3, v2}, Landroid/os/PowerManager;->addThermalStatusListener(Ljava/util/concurrent/Executor;Landroid/os/PowerManager$OnThermalStatusChangedListener;)V

    .line 750
    iget-object v3, p0, Lcom/android/systemui/k4/K4Network$Session;->cleanup:Ljava/util/ArrayList;

    new-instance v4, Lcom/android/systemui/k4/K4Network$Session$$ExternalSyntheticLambda8;

    invoke-direct {v4, v0, v2}, Lcom/android/systemui/k4/K4Network$Session$$ExternalSyntheticLambda8;-><init>(Landroid/os/PowerManager;Landroid/os/PowerManager$OnThermalStatusChangedListener;)V

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_111
    .catch Ljava/lang/RuntimeException; {:try_start_e7 .. :try_end_111} :catch_112

    .line 751
    goto :goto_118

    :catch_112
    move-exception v0

    const-string v0, "thermal"

    invoke-virtual {p0, v0, v1}, Lcom/android/systemui/k4/K4Network$Session;->change(Ljava/lang/String;Ljava/lang/String;)V

    .line 752
    :goto_118
    return-void
.end method

.method open()V
    .registers 5

    .line 695
    :try_start_0
    new-instance v0, Landroid/content/IntentFilter;

    const-string v1, "android.intent.action.SCREEN_OFF"

    invoke-direct {v0, v1}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 696
    const-string v1, "android.intent.action.SCREEN_ON"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 697
    const-string v1, "android.intent.action.AIRPLANE_MODE"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 698
    const-string v1, "android.intent.action.BATTERY_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 699
    const-string v1, "android.net.wifi.WIFI_STATE_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 700
    iget-object v1, p0, Lcom/android/systemui/k4/K4Network$Session;->this$0:Lcom/android/systemui/k4/K4Network;

    invoke-static {v1}, Lcom/android/systemui/k4/K4Network;->-$$Nest$fgetcontext(Lcom/android/systemui/k4/K4Network;)Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lcom/android/systemui/k4/K4Network$Session;->receiver:Landroid/content/BroadcastReceiver;

    const/4 v3, 0x4

    invoke-virtual {v1, v2, v0, v3}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;

    .line 701
    iget-object v0, p0, Lcom/android/systemui/k4/K4Network$Session;->cleanup:Ljava/util/ArrayList;

    new-instance v1, Lcom/android/systemui/k4/K4Network$Session$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lcom/android/systemui/k4/K4Network$Session$$ExternalSyntheticLambda1;-><init>(Lcom/android/systemui/k4/K4Network$Session;)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 702
    iget-object v0, p0, Lcom/android/systemui/k4/K4Network$Session;->this$0:Lcom/android/systemui/k4/K4Network;

    invoke-static {v0}, Lcom/android/systemui/k4/K4Network;->-$$Nest$fgetcontext(Lcom/android/systemui/k4/K4Network;)Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/android/systemui/k4/K4Network$Session;->cards:Landroid/content/BroadcastReceiver;

    new-instance v2, Landroid/content/IntentFilter;

    const-string v3, "android.telephony.action.SIM_CARD_STATE_CHANGED"

    invoke-direct {v2, v3}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    const/4 v3, 0x2

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;

    .line 703
    iget-object v0, p0, Lcom/android/systemui/k4/K4Network$Session;->cleanup:Ljava/util/ArrayList;

    new-instance v1, Lcom/android/systemui/k4/K4Network$Session$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0}, Lcom/android/systemui/k4/K4Network$Session$$ExternalSyntheticLambda2;-><init>(Lcom/android/systemui/k4/K4Network$Session;)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 704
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
    :try_end_63
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_63} :catch_64

    .line 708
    goto :goto_6f

    .line 705
    :catch_64
    move-exception v0

    .line 706
    const-string v0, "screen"

    const-string v1, "unknown"

    invoke-virtual {p0, v0, v1}, Lcom/android/systemui/k4/K4Network$Session;->send(Ljava/lang/String;Ljava/lang/String;)V

    .line 707
    invoke-virtual {p0}, Lcom/android/systemui/k4/K4Network$Session;->close()V

    .line 709
    :goto_6f
    return-void
.end method

.method phase(Ljava/lang/String;)V
    .registers 3

    .line 667
    invoke-virtual {p0}, Lcom/android/systemui/k4/K4Network$Session;->live()Z

    move-result v0

    if-eqz v0, :cond_25

    iget-object v0, p0, Lcom/android/systemui/k4/K4Network$Session;->phase:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f

    goto :goto_25

    .line 668
    :cond_f
    iput-object p1, p0, Lcom/android/systemui/k4/K4Network$Session;->phase:Ljava/lang/String;

    .line 669
    const-string v0, "call_phase"

    invoke-virtual {p0, v0, p1}, Lcom/android/systemui/k4/K4Network$Session;->send(Ljava/lang/String;Ljava/lang/String;)V

    .line 670
    :try_start_16
    iget-object v0, p0, Lcom/android/systemui/k4/K4Network$Session;->audio:Lcom/android/systemui/k4/K4Audio;

    invoke-virtual {v0, p1}, Lcom/android/systemui/k4/K4Audio;->phase(Ljava/lang/String;)V
    :try_end_1b
    .catch Ljava/lang/RuntimeException; {:try_start_16 .. :try_end_1b} :catch_1c
    .catch Ljava/lang/LinkageError; {:try_start_16 .. :try_end_1b} :catch_1c

    .line 671
    goto :goto_24

    :catch_1c
    move-exception p1

    const-string p1, "audio_gap"

    const-string v0, "dropped"

    invoke-virtual {p0, p1, v0}, Lcom/android/systemui/k4/K4Network$Session;->send(Ljava/lang/String;Ljava/lang/String;)V

    .line 672
    :goto_24
    return-void

    .line 667
    :cond_25
    :goto_25
    return-void
.end method

.method policyChanged(Lcom/android/systemui/k4/K4Network$DataPolicy;Z)V
    .registers 4

    .line 648
    invoke-virtual {p0}, Lcom/android/systemui/k4/K4Network$Session;->live()Z

    move-result v0

    if-eqz v0, :cond_42

    iget-object v0, p0, Lcom/android/systemui/k4/K4Network$Session;->policy:Lcom/android/systemui/k4/K4Network$DataPolicy;

    if-eq v0, p1, :cond_b

    goto :goto_42

    .line 649
    :cond_b
    iget p1, p1, Lcom/android/systemui/k4/K4Network$DataPolicy;->sub:I

    iput p1, p0, Lcom/android/systemui/k4/K4Network$Session;->policySub:I

    .line 650
    if-eqz p2, :cond_13

    const/4 p1, 0x1

    goto :goto_14

    :cond_13
    const/4 p1, -0x1

    :goto_14
    iput p1, p0, Lcom/android/systemui/k4/K4Network$Session;->dataPolicy:I

    .line 652
    const-string p1, "data_on"

    invoke-static {p2}, Lcom/android/systemui/k4/K4Network;->-$$Nest$smflag(Z)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcom/android/systemui/k4/K4Network$Session;->change(Ljava/lang/String;Ljava/lang/String;)V

    .line 653
    iget-boolean p1, p0, Lcom/android/systemui/k4/K4Network$Session;->interactive:Z

    const-string v0, "data"

    if-eqz p1, :cond_39

    if-nez p2, :cond_39

    iget-object p1, p0, Lcom/android/systemui/k4/K4Network$Session;->latest:Ljava/util/HashMap;

    invoke-virtual {p1, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    const-string p2, "disconnected"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_39

    invoke-virtual {p0}, Lcom/android/systemui/k4/K4Network$Session;->sim()V

    goto :goto_41

    .line 654
    :cond_39
    iget-boolean p1, p0, Lcom/android/systemui/k4/K4Network$Session;->interactive:Z

    if-eqz p1, :cond_41

    const/4 p1, 0x0

    invoke-virtual {p0, v0, p1}, Lcom/android/systemui/k4/K4Network$Session;->send(Ljava/lang/String;Ljava/lang/String;)V

    .line 655
    :cond_41
    :goto_41
    return-void

    .line 648
    :cond_42
    :goto_42
    return-void
.end method

.method presence(I)Ljava/lang/String;
    .registers 2

    .line 501
    packed-switch p1, :pswitch_data_c

    .line 511
    :pswitch_3
    const-string p1, "unknown"

    return-object p1

    .line 510
    :pswitch_6
    const-string p1, "present"

    return-object p1

    .line 502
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
    .registers 3

    .line 609
    iget-object v0, p0, Lcom/android/systemui/k4/K4Network$Session;->policy:Lcom/android/systemui/k4/K4Network$DataPolicy;

    .line 610
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/android/systemui/k4/K4Network$Session;->policy:Lcom/android/systemui/k4/K4Network$DataPolicy;

    .line 611
    const/4 v1, 0x0

    iput v1, p0, Lcom/android/systemui/k4/K4Network$Session;->dataPolicy:I

    .line 612
    const/4 v1, -0x1

    iput v1, p0, Lcom/android/systemui/k4/K4Network$Session;->policySub:I

    .line 613
    if-eqz v0, :cond_19

    invoke-virtual {v0}, Lcom/android/systemui/k4/K4Network$DataPolicy;->remove()Z

    move-result v1

    if-nez v1, :cond_19

    .line 614
    invoke-static {v0}, Lcom/android/systemui/k4/K4Network;->-$$Nest$sfputpendingRemoval(Lcom/android/systemui/k4/K4Network$DataPolicy;)V

    .line 615
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/android/systemui/k4/K4Network$Session;->policyCleanupFailed:Z

    .line 617
    :cond_19
    return-void
.end method

.method screen(Z)V
    .registers 14

    .line 275
    invoke-virtual {p0}, Lcom/android/systemui/k4/K4Network$Session;->live()Z

    move-result v0

    if-eqz v0, :cond_1a7

    iget-boolean v0, p0, Lcom/android/systemui/k4/K4Network$Session;->screenKnown:Z

    if-eqz v0, :cond_10

    iget-boolean v0, p0, Lcom/android/systemui/k4/K4Network$Session;->interactive:Z

    if-ne v0, p1, :cond_10

    goto/16 :goto_1a7

    .line 276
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

    .line 277
    :goto_1b
    iput-boolean v1, p0, Lcom/android/systemui/k4/K4Network$Session;->screenKnown:Z

    .line 278
    iput-boolean p1, p0, Lcom/android/systemui/k4/K4Network$Session;->interactive:Z

    .line 279
    iget-object v3, p0, Lcom/android/systemui/k4/K4Network$Session;->flow:Lcom/android/systemui/k4/K4Flow;

    invoke-virtual {v3, p1}, Lcom/android/systemui/k4/K4Flow;->screen(Z)V

    .line 280
    invoke-virtual {p0}, Lcom/android/systemui/k4/K4Network$Session;->live()Z

    move-result v3

    if-nez v3, :cond_2b

    return-void

    .line 282
    :cond_2b
    if-nez p1, :cond_32

    iget-object v3, p0, Lcom/android/systemui/k4/K4Network$Session;->discharge:Lcom/android/systemui/k4/K4Discharge;

    invoke-virtual {v3}, Lcom/android/systemui/k4/K4Discharge;->sleep()V

    .line 283
    :cond_32
    const-string v3, "screen"

    invoke-static {p1}, Lcom/android/systemui/k4/K4Network;->-$$Nest$smflag(Z)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v3, v4}, Lcom/android/systemui/k4/K4Network$Session;->send(Ljava/lang/String;Ljava/lang/String;)V

    .line 284
    if-eqz p1, :cond_1a6

    invoke-virtual {p0}, Lcom/android/systemui/k4/K4Network$Session;->live()Z

    move-result p1

    if-nez p1, :cond_45

    goto/16 :goto_1a6

    .line 285
    :cond_45
    iget-object p1, p0, Lcom/android/systemui/k4/K4Network$Session;->discharge:Lcom/android/systemui/k4/K4Discharge;

    invoke-virtual {p1}, Lcom/android/systemui/k4/K4Discharge;->wake()V

    .line 286
    if-eqz v0, :cond_53

    const-string p1, "wake"

    const-string v3, "interactive"

    invoke-virtual {p0, p1, v3}, Lcom/android/systemui/k4/K4Network$Session;->send(Ljava/lang/String;Ljava/lang/String;)V

    .line 287
    :cond_53
    iget-object p1, p0, Lcom/android/systemui/k4/K4Network$Session;->counts:Ljava/util/HashMap;

    const-string v3, "call"

    invoke-virtual {p1, v3}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result p1

    .line 288
    const-string v4, "unknown"

    if-eqz p1, :cond_7f

    .line 289
    iget-boolean v5, p0, Lcom/android/systemui/k4/K4Network$Session;->airplaneChanged:Z

    const-string v6, "call_window"

    if-nez v5, :cond_7c

    iget-boolean v5, p0, Lcom/android/systemui/k4/K4Network$Session;->simDirty:Z

    if-eqz v5, :cond_6d

    iget v5, p0, Lcom/android/systemui/k4/K4Network$Session;->singleSub:I

    if-ltz v5, :cond_7c

    :cond_6d
    iget-boolean v5, p0, Lcom/android/systemui/k4/K4Network$Session;->callGap:Z

    if-eqz v5, :cond_72

    goto :goto_7c

    .line 290
    :cond_72
    iget-object v5, p0, Lcom/android/systemui/k4/K4Network$Session;->darkWifi:Ljava/lang/String;

    if-eqz v5, :cond_7f

    iget-object v5, p0, Lcom/android/systemui/k4/K4Network$Session;->darkWifi:Ljava/lang/String;

    invoke-virtual {p0, v6, v5}, Lcom/android/systemui/k4/K4Network$Session;->send(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_7f

    .line 289
    :cond_7c
    :goto_7c
    invoke-virtual {p0, v6, v4}, Lcom/android/systemui/k4/K4Network$Session;->send(Ljava/lang/String;Ljava/lang/String;)V

    .line 292
    :cond_7f
    :goto_7f
    iget-object v5, p0, Lcom/android/systemui/k4/K4Network$Session;->darkCause:Ljava/lang/String;

    if-eqz v5, :cond_8a

    const-string v5, "data_cause"

    iget-object v6, p0, Lcom/android/systemui/k4/K4Network$Session;->darkCause:Ljava/lang/String;

    invoke-virtual {p0, v5, v6}, Lcom/android/systemui/k4/K4Network$Session;->send(Ljava/lang/String;Ljava/lang/String;)V

    .line 293
    :cond_8a
    const/4 v5, 0x0

    iput-object v5, p0, Lcom/android/systemui/k4/K4Network$Session;->darkCause:Ljava/lang/String;

    .line 294
    iput-object v5, p0, Lcom/android/systemui/k4/K4Network$Session;->darkWifi:Ljava/lang/String;

    .line 295
    iput-boolean v2, p0, Lcom/android/systemui/k4/K4Network$Session;->callGap:Z

    .line 296
    iget-boolean v6, p0, Lcom/android/systemui/k4/K4Network$Session;->wifiPending:Z

    .line 297
    invoke-virtual {p0}, Lcom/android/systemui/k4/K4Network$Session;->finishWifiLoss()V

    .line 298
    iget-object v7, p0, Lcom/android/systemui/k4/K4Network$Session;->counts:Ljava/util/HashMap;

    invoke-virtual {v7}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object v7

    invoke-interface {v7}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_a0
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_f0

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/util/Map$Entry;

    .line 299
    invoke-interface {v8}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    .line 300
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

    .line 301
    invoke-virtual {v3, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_ef

    iget-object v8, p0, Lcom/android/systemui/k4/K4Network$Session;->latest:Ljava/util/HashMap;

    invoke-virtual {v8, v9}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_ef

    iget-object v8, p0, Lcom/android/systemui/k4/K4Network$Session;->latest:Ljava/util/HashMap;

    invoke-virtual {v8, v9}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    invoke-virtual {p0, v9, v8}, Lcom/android/systemui/k4/K4Network$Session;->send(Ljava/lang/String;Ljava/lang/String;)V

    .line 302
    :cond_ef
    goto :goto_a0

    .line 303
    :cond_f0
    iget-object v7, p0, Lcom/android/systemui/k4/K4Network$Session;->counts:Ljava/util/HashMap;

    invoke-virtual {v7}, Ljava/util/HashMap;->clear()V

    .line 304
    iget-boolean v7, p0, Lcom/android/systemui/k4/K4Network$Session;->simDirty:Z

    const-string v8, "disconnected"

    if-nez v7, :cond_112

    iget v7, p0, Lcom/android/systemui/k4/K4Network$Session;->dataPolicy:I

    const-string v9, "data"

    if-gez v7, :cond_10e

    iget-object v7, p0, Lcom/android/systemui/k4/K4Network$Session;->latest:Ljava/util/HashMap;

    invoke-virtual {v7, v9}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    invoke-virtual {v8, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_10e

    goto :goto_112

    .line 305
    :cond_10e
    invoke-virtual {p0, v9, v5}, Lcom/android/systemui/k4/K4Network$Session;->send(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_115

    .line 304
    :cond_112
    :goto_112
    invoke-virtual {p0}, Lcom/android/systemui/k4/K4Network$Session;->sim()V

    .line 307
    :goto_115
    if-eqz p1, :cond_122

    iget-object p1, p0, Lcom/android/systemui/k4/K4Network$Session;->latest:Ljava/util/HashMap;

    invoke-virtual {p1, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, v3, p1}, Lcom/android/systemui/k4/K4Network$Session;->send(Ljava/lang/String;Ljava/lang/String;)V

    .line 308
    :cond_122
    if-eqz v0, :cond_127

    invoke-virtual {p0}, Lcom/android/systemui/k4/K4Network$Session;->firmware()V

    .line 309
    :cond_127
    if-eqz v0, :cond_17f

    iget-boolean p1, p0, Lcom/android/systemui/k4/K4Network$Session;->observing:Z

    if-eqz p1, :cond_17f

    .line 310
    iget-object p1, p0, Lcom/android/systemui/k4/K4Network$Session;->latest:Ljava/util/HashMap;

    const-string v0, "wifi"

    invoke-virtual {p1, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    const-string v0, "on"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_153

    iget-boolean p1, p0, Lcom/android/systemui/k4/K4Network$Session;->wifiStopping:Z

    if-nez p1, :cond_153

    iget-object p1, p0, Lcom/android/systemui/k4/K4Network$Session;->latest:Ljava/util/HashMap;

    .line 311
    const-string v0, "airplane"

    invoke-virtual {p1, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    const-string v0, "off"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_153

    move p1, v1

    goto :goto_154

    :cond_153
    move p1, v2

    .line 312
    :goto_154
    if-nez p1, :cond_157

    goto :goto_17a

    .line 313
    :cond_157
    iget-object p1, p0, Lcom/android/systemui/k4/K4Network$Session;->latest:Ljava/util/HashMap;

    const-string v0, "wifi_network"

    invoke-virtual {p1, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    const-string v3, "connected"

    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_16a

    const-string v4, "ok"

    goto :goto_17a

    .line 314
    :cond_16a
    if-eqz v6, :cond_17a

    iget-object p1, p0, Lcom/android/systemui/k4/K4Network$Session;->latest:Ljava/util/HashMap;

    invoke-virtual {p1, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v8, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_17a

    const-string v4, "bad"

    .line 312
    :cond_17a
    :goto_17a
    const-string p1, "standby_wifi"

    invoke-virtual {p0, p1, v4}, Lcom/android/systemui/k4/K4Network$Session;->send(Ljava/lang/String;Ljava/lang/String;)V

    .line 316
    :cond_17f
    iput-boolean v2, p0, Lcom/android/systemui/k4/K4Network$Session;->airplaneChanged:Z

    .line 317
    iget-boolean p1, p0, Lcom/android/systemui/k4/K4Network$Session;->observing:Z

    if-nez p1, :cond_1a5

    invoke-virtual {p0}, Lcom/android/systemui/k4/K4Network$Session;->live()Z

    move-result p1

    if-eqz p1, :cond_1a5

    .line 318
    iput-boolean v1, p0, Lcom/android/systemui/k4/K4Network$Session;->observing:Z

    .line 319
    :try_start_18d
    invoke-virtual {p0}, Lcom/android/systemui/k4/K4Network$Session;->observe()V
    :try_end_190
    .catchall {:try_start_18d .. :try_end_190} :catchall_19a

    .line 320
    invoke-virtual {p0}, Lcom/android/systemui/k4/K4Network$Session;->live()Z

    move-result p1

    if-nez p1, :cond_1a5

    invoke-virtual {p0}, Lcom/android/systemui/k4/K4Network$Session;->close()V

    goto :goto_1a5

    :catchall_19a
    move-exception p1

    invoke-virtual {p0}, Lcom/android/systemui/k4/K4Network$Session;->live()Z

    move-result v0

    if-nez v0, :cond_1a4

    invoke-virtual {p0}, Lcom/android/systemui/k4/K4Network$Session;->close()V

    :cond_1a4
    throw p1

    .line 322
    :cond_1a5
    :goto_1a5
    return-void

    .line 284
    :cond_1a6
    :goto_1a6
    return-void

    .line 275
    :cond_1a7
    :goto_1a7
    return-void
.end method

.method send(Ljava/lang/String;Ljava/lang/String;)V
    .registers 8

    .line 208
    invoke-virtual {p0}, Lcom/android/systemui/k4/K4Network$Session;->live()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 212
    :cond_7
    const-string v0, "data"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4e

    .line 213
    const/4 v0, 0x1

    const/4 v1, 0x0

    if-nez p2, :cond_15

    move v2, v0

    goto :goto_16

    :cond_15
    move v2, v1

    .line 214
    :goto_16
    if-eqz v2, :cond_20

    iget-object p2, p0, Lcom/android/systemui/k4/K4Network$Session;->latest:Ljava/util/HashMap;

    invoke-virtual {p2, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    .line 215
    :cond_20
    iget-boolean v3, p0, Lcom/android/systemui/k4/K4Network$Session;->interactive:Z

    if-eqz v3, :cond_4d

    if-nez p2, :cond_27

    goto :goto_4d

    .line 216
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

    .line 217
    :goto_3f
    if-eqz v2, :cond_46

    iget-boolean v1, p0, Lcom/android/systemui/k4/K4Network$Session;->dataMasked:Z

    if-ne v0, v1, :cond_46

    return-void

    .line 218
    :cond_46
    iput-boolean v0, p0, Lcom/android/systemui/k4/K4Network$Session;->dataMasked:Z

    .line 219
    if-eqz v0, :cond_4e

    const-string p2, "unknown"

    goto :goto_4e

    .line 215
    :cond_4d
    :goto_4d
    return-void

    .line 221
    :cond_4e
    :goto_4e
    :try_start_4e
    iget-object v0, p0, Lcom/android/systemui/k4/K4Network$Session;->this$0:Lcom/android/systemui/k4/K4Network;

    invoke-static {v0}, Lcom/android/systemui/k4/K4Network;->-$$Nest$fgetsink(Lcom/android/systemui/k4/K4Network;)Lcom/android/systemui/k4/K4Network$Sink;

    move-result-object v0

    invoke-interface {v0, p1, p2}, Lcom/android/systemui/k4/K4Network$Sink;->event(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_57
    .catch Ljava/lang/RuntimeException; {:try_start_4e .. :try_end_57} :catch_58

    .line 225
    goto :goto_60

    .line 222
    :catch_58
    move-exception p1

    .line 224
    const-string p1, "K4Network"

    const-string p2, "Event delivery failed"

    invoke-static {p1, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 226
    :goto_60
    return-void
.end method

.method sim()V
    .registers 17

    .line 529
    move-object/from16 v1, p0

    invoke-virtual {v1}, Lcom/android/systemui/k4/K4Network$Session;->live()Z

    move-result v0

    if-nez v0, :cond_9

    return-void

    .line 530
    :cond_9
    iget-boolean v0, v1, Lcom/android/systemui/k4/K4Network$Session;->interactive:Z

    const-string v2, "subscriptions"

    const/4 v3, 0x1

    if-nez v0, :cond_16

    .line 531
    iput-boolean v3, v1, Lcom/android/systemui/k4/K4Network$Session;->simDirty:Z

    .line 532
    invoke-virtual {v1, v2}, Lcom/android/systemui/k4/K4Network$Session;->count(Ljava/lang/String;)V

    .line 533
    return-void

    .line 535
    :cond_16
    iget-boolean v0, v1, Lcom/android/systemui/k4/K4Network$Session;->simDirty:Z

    const-string v4, "airplane"

    const-string v5, "off"

    const/4 v6, 0x0

    if-eqz v0, :cond_31

    iget-boolean v0, v1, Lcom/android/systemui/k4/K4Network$Session;->airplaneChanged:Z

    if-nez v0, :cond_31

    iget-object v0, v1, Lcom/android/systemui/k4/K4Network$Session;->latest:Ljava/util/HashMap;

    invoke-virtual {v0, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v5, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_31

    move v7, v3

    goto :goto_32

    :cond_31
    move v7, v6

    .line 536
    :goto_32
    iput-boolean v6, v1, Lcom/android/systemui/k4/K4Network$Session;->simDirty:Z

    .line 538
    :try_start_34
    iget-object v0, v1, Lcom/android/systemui/k4/K4Network$Session;->this$0:Lcom/android/systemui/k4/K4Network;

    invoke-static {v0}, Lcom/android/systemui/k4/K4Network;->-$$Nest$fgetcontext(Lcom/android/systemui/k4/K4Network;)Landroid/content/Context;

    move-result-object v0

    const-class v8, Landroid/telephony/TelephonyManager;

    invoke-virtual {v0, v8}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    move-object v8, v0

    check-cast v8, Landroid/telephony/TelephonyManager;

    .line 539
    invoke-virtual {v8}, Landroid/telephony/TelephonyManager;->getActiveModemCount()I

    move-result v9
    :try_end_47
    .catch Ljava/lang/RuntimeException; {:try_start_34 .. :try_end_47} :catch_131

    .line 540
    const-string v10, "unknown"

    if-lez v9, :cond_51

    :try_start_4b
    invoke-virtual {v1, v8, v6}, Lcom/android/systemui/k4/K4Network$Session;->slot(Landroid/telephony/TelephonyManager;I)Ljava/lang/String;

    move-result-object v0

    move-object v11, v0

    goto :goto_52

    :cond_51
    move-object v11, v10

    .line 541
    :goto_52
    if-le v9, v3, :cond_5a

    invoke-virtual {v1, v8, v3}, Lcom/android/systemui/k4/K4Network$Session;->slot(Landroid/telephony/TelephonyManager;I)Ljava/lang/String;

    move-result-object v0

    move-object v12, v0

    goto :goto_5b

    :cond_5a
    move-object v12, v10

    .line 542
    :goto_5b
    iget-object v0, v1, Lcom/android/systemui/k4/K4Network$Session;->simBoot:Lcom/android/systemui/k4/K4SimBoot;

    filled-new-array {v11, v12}, [Ljava/lang/String;

    move-result-object v13

    iget-object v14, v1, Lcom/android/systemui/k4/K4Network$Session;->latest:Ljava/util/HashMap;

    invoke-virtual {v14, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_6f

    move v4, v3

    goto :goto_70

    :cond_6f
    move v4, v6

    :goto_70
    invoke-virtual {v0, v9, v13, v4}, Lcom/android/systemui/k4/K4SimBoot;->sample(I[Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v0

    .line 543
    if-eqz v0, :cond_7b

    const-string v4, "sim_boot"

    invoke-virtual {v1, v4, v0}, Lcom/android/systemui/k4/K4Network$Session;->change(Ljava/lang/String;Ljava/lang/String;)V

    .line 546
    :cond_7b
    if-eq v9, v3, :cond_80

    const/4 v0, 0x2

    if-ne v9, v0, :cond_90

    :cond_80
    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_90

    if-eq v9, v3, :cond_8e

    .line 547
    invoke-virtual {v10, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_8c
    .catch Ljava/lang/RuntimeException; {:try_start_4b .. :try_end_8c} :catch_131

    if-nez v0, :cond_90

    :cond_8e
    move v4, v3

    goto :goto_91

    :cond_90
    move v4, v6

    .line 548
    :goto_91
    const-string v5, "absent"

    const-string v13, "present"

    const/4 v14, -0x1

    if-nez v4, :cond_9a

    move v15, v14

    goto :goto_b6

    :cond_9a
    :try_start_9a
    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_ad

    .line 549
    if-eq v9, v3, :cond_ab

    invoke-virtual {v5, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a9

    goto :goto_ab

    :cond_a9
    move v15, v14

    goto :goto_b6

    :cond_ab
    :goto_ab
    move v15, v6

    goto :goto_b6

    .line 550
    :cond_ad
    invoke-virtual {v13, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b5

    move v15, v3

    goto :goto_b6

    :cond_b5
    move v15, v14

    .line 551
    :goto_b6
    iget v3, v1, Lcom/android/systemui/k4/K4Network$Session;->singleSub:I

    .line 552
    iput v14, v1, Lcom/android/systemui/k4/K4Network$Session;->singleSub:I
    :try_end_ba
    .catch Ljava/lang/RuntimeException; {:try_start_9a .. :try_end_ba} :catch_131

    .line 553
    if-ltz v15, :cond_c5

    .line 554
    :try_start_bc
    invoke-static {v15}, Landroid/telephony/SubscriptionManager;->getSubscriptionId(I)I

    move-result v0

    iput v0, v1, Lcom/android/systemui/k4/K4Network$Session;->singleSub:I
    :try_end_c2
    .catch Ljava/lang/RuntimeException; {:try_start_bc .. :try_end_c2} :catch_c3

    goto :goto_c4

    .line 555
    :catch_c3
    move-exception v0

    :goto_c4
    nop

    .line 557
    :cond_c5
    :try_start_c5
    invoke-virtual {v1}, Lcom/android/systemui/k4/K4Network$Session;->defaultData()I

    move-result v0

    .line 558
    if-ltz v3, :cond_d6

    iget v14, v1, Lcom/android/systemui/k4/K4Network$Session;->singleSub:I

    if-ne v3, v14, :cond_d3

    iget v3, v1, Lcom/android/systemui/k4/K4Network$Session;->singleSub:I

    if-eq v0, v3, :cond_d6

    .line 559
    :cond_d3
    invoke-virtual {v1, v2, v10}, Lcom/android/systemui/k4/K4Network$Session;->send(Ljava/lang/String;Ljava/lang/String;)V

    .line 560
    :cond_d6
    if-eqz v4, :cond_da

    if-ltz v15, :cond_ea

    :cond_da
    iget v2, v1, Lcom/android/systemui/k4/K4Network$Session;->singleSub:I

    if-ltz v2, :cond_e4

    iget v2, v1, Lcom/android/systemui/k4/K4Network$Session;->singleSub:I

    iget v3, v1, Lcom/android/systemui/k4/K4Network$Session;->policySub:I

    if-ne v2, v3, :cond_ea

    :cond_e4
    if-ltz v0, :cond_ef

    iget v2, v1, Lcom/android/systemui/k4/K4Network$Session;->policySub:I

    if-eq v0, v2, :cond_ef

    .line 562
    :cond_ea
    iput v6, v1, Lcom/android/systemui/k4/K4Network$Session;->dataPolicy:I

    .line 563
    const/4 v2, -0x1

    iput v2, v1, Lcom/android/systemui/k4/K4Network$Session;->policySub:I

    .line 567
    :cond_ef
    if-gez v0, :cond_f4

    const/4 v2, -0x1

    iput v2, v1, Lcom/android/systemui/k4/K4Network$Session;->singleSub:I

    .line 568
    :cond_f4
    const-string v2, "sim0"

    invoke-virtual {v1, v2, v11, v7}, Lcom/android/systemui/k4/K4Network$Session;->simState(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 569
    const-string v2, "sim1"

    invoke-virtual {v1, v2, v12, v7}, Lcom/android/systemui/k4/K4Network$Session;->simState(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 570
    const-string v2, "sim"

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_11e

    invoke-virtual {v13, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_10d

    goto :goto_11e

    .line 571
    :cond_10d
    invoke-virtual {v5, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_11f

    const/4 v3, 0x1

    if-eq v9, v3, :cond_11c

    invoke-virtual {v5, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_11f

    :cond_11c
    move-object v10, v5

    goto :goto_11f

    .line 570
    :cond_11e
    :goto_11e
    move-object v10, v13

    :cond_11f
    :goto_11f
    invoke-virtual {v1, v2, v10, v7}, Lcom/android/systemui/k4/K4Network$Session;->simState(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 572
    invoke-virtual {v1, v8, v0}, Lcom/android/systemui/k4/K4Network$Session;->bindPolicy(Landroid/telephony/TelephonyManager;I)V

    .line 573
    iget-object v0, v1, Lcom/android/systemui/k4/K4Network$Session;->sims:Lcom/android/systemui/k4/K4Sims;

    invoke-virtual {v0, v8, v9}, Lcom/android/systemui/k4/K4Sims;->bind(Landroid/telephony/TelephonyManager;I)V

    .line 574
    const-string v0, "data"

    const/4 v2, 0x0

    invoke-virtual {v1, v0, v2}, Lcom/android/systemui/k4/K4Network$Session;->send(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_130
    .catch Ljava/lang/RuntimeException; {:try_start_c5 .. :try_end_130} :catch_131

    .line 575
    goto :goto_135

    :catch_131
    move-exception v0

    invoke-virtual {v1}, Lcom/android/systemui/k4/K4Network$Session;->missingSim()V

    .line 576
    :goto_135
    return-void
.end method

.method simState(Ljava/lang/String;Ljava/lang/String;Z)V
    .registers 5

    .line 523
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

    .line 524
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

    .line 525
    :cond_36
    invoke-virtual {p0, p1, p2}, Lcom/android/systemui/k4/K4Network$Session;->change(Ljava/lang/String;Ljava/lang/String;)V

    .line 526
    return-void
.end method

.method slot(Landroid/telephony/TelephonyManager;I)Ljava/lang/String;
    .registers 3

    .line 516
    :try_start_0
    invoke-virtual {p1, p2}, Landroid/telephony/TelephonyManager;->getSimState(I)I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/android/systemui/k4/K4Network$Session;->presence(I)Ljava/lang/String;

    move-result-object p1
    :try_end_8
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_8} :catch_9

    return-object p1

    .line 517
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

    .line 425
    :try_start_0
    iget-object v0, p0, Lcom/android/systemui/k4/K4Network$Session;->this$0:Lcom/android/systemui/k4/K4Network;

    invoke-static {v0}, Lcom/android/systemui/k4/K4Network;->-$$Nest$fgetcontext(Lcom/android/systemui/k4/K4Network;)Landroid/content/Context;

    move-result-object v0

    const-class v1, Landroid/net/ConnectivityManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/ConnectivityManager;

    .line 426
    new-instance v1, Landroid/net/NetworkRequest$Builder;

    invoke-direct {v1}, Landroid/net/NetworkRequest$Builder;-><init>()V

    invoke-virtual {v1, p3}, Landroid/net/NetworkRequest$Builder;->addTransportType(I)Landroid/net/NetworkRequest$Builder;

    move-result-object v1

    .line 427
    const/16 v2, 0xc

    invoke-virtual {v1, v2}, Landroid/net/NetworkRequest$Builder;->addCapability(I)Landroid/net/NetworkRequest$Builder;

    move-result-object v1

    invoke-virtual {v1}, Landroid/net/NetworkRequest$Builder;->build()Landroid/net/NetworkRequest;

    move-result-object v1

    .line 428
    new-instance v2, Lcom/android/systemui/k4/K4Network$Session$Transport;

    invoke-direct {v2, p0, p2, p3}, Lcom/android/systemui/k4/K4Network$Session$Transport;-><init>(Lcom/android/systemui/k4/K4Network$Session;Ljava/lang/String;I)V

    .line 429
    new-instance p3, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v3

    invoke-direct {p3, v3}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    invoke-virtual {v0, v1, v2, p3}, Landroid/net/ConnectivityManager;->registerNetworkCallback(Landroid/net/NetworkRequest;Landroid/net/ConnectivityManager$NetworkCallback;Landroid/os/Handler;)V

    .line 430
    iget-object p3, p0, Lcom/android/systemui/k4/K4Network$Session;->cleanup:Ljava/util/ArrayList;

    new-instance v1, Lcom/android/systemui/k4/K4Network$Session$$ExternalSyntheticLambda9;

    invoke-direct {v1, v0, v2}, Lcom/android/systemui/k4/K4Network$Session$$ExternalSyntheticLambda9;-><init>(Landroid/net/ConnectivityManager;Lcom/android/systemui/k4/K4Network$Session$Transport;)V

    invoke-virtual {p3, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 431
    invoke-virtual {p1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_3f
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_3f} :catch_40

    .line 432
    goto :goto_46

    :catch_40
    move-exception p1

    const-string p1, "unknown"

    invoke-virtual {p0, p2, p1}, Lcom/android/systemui/k4/K4Network$Session;->change(Ljava/lang/String;Ljava/lang/String;)V

    .line 433
    :goto_46
    return-void
.end method

.method wifi(I)V
    .registers 6

    .line 338
    invoke-virtual {p0}, Lcom/android/systemui/k4/K4Network$Session;->firmware()V

    .line 339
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

    .line 340
    iget-boolean v3, p0, Lcom/android/systemui/k4/K4Network$Session;->wifiStopping:Z

    if-eqz v3, :cond_13

    iput-boolean v1, p0, Lcom/android/systemui/k4/K4Network$Session;->wifiPending:Z

    .line 341
    :cond_13
    const-string v1, "wifi_off"

    const-string v3, "wifi"

    if-ne p1, v2, :cond_24

    const-string p1, "on"

    invoke-virtual {p0, v3, p1}, Lcom/android/systemui/k4/K4Network$Session;->change(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "ok"

    invoke-virtual {p0, v1, p1}, Lcom/android/systemui/k4/K4Network$Session;->change(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_3b

    .line 342
    :cond_24
    if-ne p1, v0, :cond_33

    const-string p1, "off"

    invoke-virtual {p0, v3, p1}, Lcom/android/systemui/k4/K4Network$Session;->change(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/android/systemui/k4/K4Network$Session;->wifiOff()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v1, p1}, Lcom/android/systemui/k4/K4Network$Session;->change(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_3b

    .line 343
    :cond_33
    const/4 v0, 0x4

    if-ne p1, v0, :cond_3b

    const-string p1, "unknown"

    invoke-virtual {p0, v3, p1}, Lcom/android/systemui/k4/K4Network$Session;->change(Ljava/lang/String;Ljava/lang/String;)V

    .line 344
    :cond_3b
    :goto_3b
    return-void
.end method

.method wifiOff()Ljava/lang/String;
    .registers 5

    .line 350
    const-string v0, "unknown"

    :try_start_2
    iget-object v1, p0, Lcom/android/systemui/k4/K4Network$Session;->this$0:Lcom/android/systemui/k4/K4Network;

    invoke-static {v1}, Lcom/android/systemui/k4/K4Network;->-$$Nest$fgetcontext(Lcom/android/systemui/k4/K4Network;)Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const-string v2, "wifi_on"

    const/4 v3, -0x1

    invoke-static {v1, v2, v3}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v1
    :try_end_13
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_13} :catch_5d

    .line 351
    nop

    .line 352
    if-gez v1, :cond_17

    return-object v0

    .line 353
    :cond_17
    const/4 v2, 0x1

    const-string v3, "ok"

    if-eq v1, v2, :cond_1d

    return-object v3

    .line 354
    :cond_1d
    iget-object v1, p0, Lcom/android/systemui/k4/K4Network$Session;->latest:Ljava/util/HashMap;

    const-string v2, "airplane"

    invoke-virtual {v1, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 355
    const-string v2, "on"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_30

    return-object v3

    .line 356
    :cond_30
    const-string v2, "off"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5c

    iget-object v1, p0, Lcom/android/systemui/k4/K4Network$Session;->latest:Ljava/util/HashMap;

    const-string v2, "wifi_fw"

    invoke-virtual {v1, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    const-string v2, "recovering"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5c

    iget-object v1, p0, Lcom/android/systemui/k4/K4Network$Session;->latest:Ljava/util/HashMap;

    .line 357
    const-string v2, "wifi_dp"

    invoke-virtual {v1, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    const-string v2, "restarting"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_59

    goto :goto_5c

    .line 358
    :cond_59
    const-string v0, "bad"

    return-object v0

    .line 357
    :cond_5c
    :goto_5c
    return-object v0

    .line 351
    :catch_5d
    move-exception v1

    return-object v0
.end method

.method wifiRestarts()V
    .registers 5

    .line 460
    :try_start_0
    iget-object v0, p0, Lcom/android/systemui/k4/K4Network$Session;->this$0:Lcom/android/systemui/k4/K4Network;

    invoke-static {v0}, Lcom/android/systemui/k4/K4Network;->-$$Nest$fgetcontext(Lcom/android/systemui/k4/K4Network;)Landroid/content/Context;

    move-result-object v0

    const-class v1, Landroid/net/wifi/WifiManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/wifi/WifiManager;

    .line 461
    new-instance v1, Lcom/android/systemui/k4/K4Network$Session$3;

    invoke-direct {v1, p0}, Lcom/android/systemui/k4/K4Network$Session$3;-><init>(Lcom/android/systemui/k4/K4Network$Session;)V

    .line 465
    iget-object v2, p0, Lcom/android/systemui/k4/K4Network$Session;->this$0:Lcom/android/systemui/k4/K4Network;

    invoke-static {v2}, Lcom/android/systemui/k4/K4Network;->-$$Nest$fgetcontext(Lcom/android/systemui/k4/K4Network;)Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getMainExecutor()Ljava/util/concurrent/Executor;

    move-result-object v2

    invoke-virtual {v0, v2, v1}, Landroid/net/wifi/WifiManager;->registerSubsystemRestartTrackingCallback(Ljava/util/concurrent/Executor;Landroid/net/wifi/WifiManager$SubsystemRestartTrackingCallback;)V

    .line 466
    iget-object v2, p0, Lcom/android/systemui/k4/K4Network$Session;->cleanup:Ljava/util/ArrayList;

    new-instance v3, Lcom/android/systemui/k4/K4Network$Session$$ExternalSyntheticLambda0;

    invoke-direct {v3, v0, v1}, Lcom/android/systemui/k4/K4Network$Session$$ExternalSyntheticLambda0;-><init>(Landroid/net/wifi/WifiManager;Landroid/net/wifi/WifiManager$SubsystemRestartTrackingCallback;)V

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_2a
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_2a} :catch_2b
    .catch Ljava/lang/LinkageError; {:try_start_0 .. :try_end_2a} :catch_2b

    .line 469
    goto :goto_33

    .line 467
    :catch_2b
    move-exception v0

    .line 468
    const-string v0, "K4Network"

    const-string v1, "Wi-Fi restart tracking unavailable"

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 470
    :goto_33
    return-void
.end method
