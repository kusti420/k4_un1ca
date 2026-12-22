.class final Lcom/android/systemui/k4/K4Sims;
.super Ljava/lang/Object;
.source "K4Sims.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/systemui/k4/K4Sims$Slot;,
        Lcom/android/systemui/k4/K4Sims$Change;,
        Lcom/android/systemui/k4/K4Sims$Active;
    }
.end annotation


# static fields
.field private static final ABSENT:Ljava/lang/String; = "absent"

.field private static final SLOTS:I = 0x2

.field private static final UNKNOWN:Ljava/lang/String; = "unknown"


# instance fields
.field private active:Lcom/android/systemui/k4/K4Sims$Active;

.field private final context:Landroid/content/Context;

.field private final out:Lcom/android/systemui/k4/K4Sims$Change;

.field private final slots:[Lcom/android/systemui/k4/K4Sims$Slot;


# direct methods
.method static bridge synthetic -$$Nest$fgetactive(Lcom/android/systemui/k4/K4Sims;)Lcom/android/systemui/k4/K4Sims$Active;
    .registers 1

    iget-object p0, p0, Lcom/android/systemui/k4/K4Sims;->active:Lcom/android/systemui/k4/K4Sims$Active;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetout(Lcom/android/systemui/k4/K4Sims;)Lcom/android/systemui/k4/K4Sims$Change;
    .registers 1

    iget-object p0, p0, Lcom/android/systemui/k4/K4Sims;->out:Lcom/android/systemui/k4/K4Sims$Change;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetslots(Lcom/android/systemui/k4/K4Sims;)[Lcom/android/systemui/k4/K4Sims$Slot;
    .registers 1

    iget-object p0, p0, Lcom/android/systemui/k4/K4Sims;->slots:[Lcom/android/systemui/k4/K4Sims$Slot;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$smunregister(Landroid/telephony/TelephonyManager;Landroid/telephony/TelephonyCallback;)V
    .registers 2

    invoke-static {p0, p1}, Lcom/android/systemui/k4/K4Sims;->unregister(Landroid/telephony/TelephonyManager;Landroid/telephony/TelephonyCallback;)V

    return-void
.end method

.method constructor <init>(Landroid/content/Context;Lcom/android/systemui/k4/K4Sims$Change;)V
    .registers 4

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 31
    const/4 v0, 0x2

    new-array v0, v0, [Lcom/android/systemui/k4/K4Sims$Slot;

    iput-object v0, p0, Lcom/android/systemui/k4/K4Sims;->slots:[Lcom/android/systemui/k4/K4Sims$Slot;

    .line 35
    iput-object p1, p0, Lcom/android/systemui/k4/K4Sims;->context:Landroid/content/Context;

    .line 36
    iput-object p2, p0, Lcom/android/systemui/k4/K4Sims;->out:Lcom/android/systemui/k4/K4Sims$Change;

    .line 37
    return-void
.end method

.method private bindSlot(Landroid/telephony/TelephonyManager;I)V
    .registers 19

    .line 67
    move-object/from16 v1, p0

    move/from16 v2, p2

    const/4 v3, -0x2

    :try_start_5
    invoke-static {v2}, Landroid/telephony/SubscriptionManager;->getSubscriptionId(I)I

    move-result v0
    :try_end_9
    .catch Ljava/lang/RuntimeException; {:try_start_5 .. :try_end_9} :catch_a

    .line 68
    goto :goto_c

    :catch_a
    move-exception v0

    move v0, v3

    .line 69
    :goto_c
    const/4 v4, 0x0

    if-ltz v0, :cond_16

    const v5, 0x7fffffff

    if-eq v0, v5, :cond_16

    const/4 v5, 0x1

    goto :goto_17

    :cond_16
    move v5, v4

    .line 70
    :goto_17
    iget-object v6, v1, Lcom/android/systemui/k4/K4Sims;->slots:[Lcom/android/systemui/k4/K4Sims$Slot;

    aget-object v6, v6, v2

    .line 71
    if-eqz v6, :cond_24

    if-eqz v5, :cond_24

    iget v7, v6, Lcom/android/systemui/k4/K4Sims$Slot;->sub:I

    if-ne v7, v0, :cond_24

    return-void

    .line 72
    :cond_24
    iget-object v7, v1, Lcom/android/systemui/k4/K4Sims;->slots:[Lcom/android/systemui/k4/K4Sims$Slot;

    const/4 v8, 0x0

    aput-object v8, v7, v2

    .line 73
    if-eqz v6, :cond_2e

    invoke-virtual {v6}, Lcom/android/systemui/k4/K4Sims$Slot;->remove()V

    .line 74
    :cond_2e
    const-string v6, "unknown"

    if-nez v5, :cond_3b

    .line 76
    if-ne v0, v3, :cond_35

    goto :goto_37

    :cond_35
    const-string v6, "absent"

    :goto_37
    invoke-direct {v1, v2, v6}, Lcom/android/systemui/k4/K4Sims;->clear(ILjava/lang/String;)V

    .line 77
    return-void

    .line 80
    :cond_3b
    :try_start_3b
    new-instance v3, Lcom/android/systemui/k4/K4Sims$Slot;

    move-object/from16 v5, p1

    invoke-virtual {v5, v0}, Landroid/telephony/TelephonyManager;->createForSubscriptionId(I)Landroid/telephony/TelephonyManager;

    move-result-object v5

    invoke-direct {v3, v1, v5, v2, v0}, Lcom/android/systemui/k4/K4Sims$Slot;-><init>(Lcom/android/systemui/k4/K4Sims;Landroid/telephony/TelephonyManager;II)V

    .line 81
    iget-object v0, v1, Lcom/android/systemui/k4/K4Sims;->slots:[Lcom/android/systemui/k4/K4Sims$Slot;

    aput-object v3, v0, v2

    .line 82
    iget-object v0, v3, Lcom/android/systemui/k4/K4Sims$Slot;->manager:Landroid/telephony/TelephonyManager;

    iget-object v5, v1, Lcom/android/systemui/k4/K4Sims;->context:Landroid/content/Context;

    invoke-virtual {v5}, Landroid/content/Context;->getMainExecutor()Ljava/util/concurrent/Executor;

    move-result-object v5

    invoke-virtual {v0, v5, v3}, Landroid/telephony/TelephonyManager;->registerTelephonyCallback(Ljava/util/concurrent/Executor;Landroid/telephony/TelephonyCallback;)V
    :try_end_55
    .catch Ljava/lang/RuntimeException; {:try_start_3b .. :try_end_55} :catch_56

    .line 86
    goto :goto_8b

    .line 83
    :catch_56
    move-exception v0

    .line 84
    iget-object v0, v1, Lcom/android/systemui/k4/K4Sims;->slots:[Lcom/android/systemui/k4/K4Sims$Slot;

    aput-object v8, v0, v2

    .line 85
    const-string v14, "rat"

    const-string v15, "vrat"

    const-string v9, "radio"

    const-string v10, "svc"

    const-string v11, "ps"

    const-string v12, "rej"

    const-string v13, "pdn"

    filled-new-array/range {v9 .. v15}, [Ljava/lang/String;

    move-result-object v0

    :goto_6d
    const/4 v3, 0x7

    if-ge v4, v3, :cond_8b

    aget-object v3, v0, v4

    iget-object v5, v1, Lcom/android/systemui/k4/K4Sims;->out:Lcom/android/systemui/k4/K4Sims$Change;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v5, v3, v6}, Lcom/android/systemui/k4/K4Sims$Change;->change(Ljava/lang/String;Ljava/lang/String;)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_6d

    .line 87
    :cond_8b
    :goto_8b
    return-void
.end method

.method static cellular(Landroid/telephony/ServiceState;I)Landroid/telephony/NetworkRegistrationInfo;
    .registers 5

    .line 135
    invoke-virtual {p0}, Landroid/telephony/ServiceState;->getNetworkRegistrationInfoList()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_8
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_23

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/NetworkRegistrationInfo;

    .line 136
    invoke-virtual {v0}, Landroid/telephony/NetworkRegistrationInfo;->getTransportType()I

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_8

    invoke-virtual {v0}, Landroid/telephony/NetworkRegistrationInfo;->getDomain()I

    move-result v1

    and-int/2addr v1, p1

    if-eqz v1, :cond_8

    return-object v0

    .line 137
    :cond_23
    const/4 p0, 0x0

    return-object p0
.end method

.method private clear(ILjava/lang/String;)V
    .registers 10

    .line 62
    const-string v5, "rat"

    const-string v6, "vrat"

    const-string v0, "radio"

    const-string v1, "svc"

    const-string v2, "ps"

    const-string v3, "rej"

    const-string v4, "pdn"

    filled-new-array/range {v0 .. v6}, [Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    :goto_13
    const/4 v2, 0x7

    if-ge v1, v2, :cond_31

    aget-object v2, v0, v1

    iget-object v3, p0, Lcom/android/systemui/k4/K4Sims;->out:Lcom/android/systemui/k4/K4Sims$Change;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v3, v2, p2}, Lcom/android/systemui/k4/K4Sims$Change;->change(Ljava/lang/String;Ljava/lang/String;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_13

    .line 63
    :cond_31
    return-void
.end method

.method static generation(Landroid/telephony/NetworkRegistrationInfo;)Ljava/lang/String;
    .registers 2

    .line 122
    const-string v0, "unknown"

    if-nez p0, :cond_5

    return-object v0

    .line 123
    :cond_5
    invoke-virtual {p0}, Landroid/telephony/NetworkRegistrationInfo;->getAccessNetworkTechnology()I

    move-result p0

    packed-switch p0, :pswitch_data_20

    .line 130
    return-object v0

    .line 129
    :pswitch_d
    const-string p0, "5g"

    return-object p0

    .line 128
    :pswitch_10
    const-string p0, "wifi"

    return-object p0

    .line 127
    :pswitch_13
    const-string p0, "4g"

    return-object p0

    .line 126
    :pswitch_16
    const-string p0, "3g"

    return-object p0

    .line 125
    :pswitch_19
    const-string p0, "2g"

    return-object p0

    .line 124
    :pswitch_1c
    const-string p0, "none"

    return-object p0

    nop

    :pswitch_data_20
    .packed-switch 0x0
        :pswitch_1c
        :pswitch_19
        :pswitch_19
        :pswitch_16
        :pswitch_19
        :pswitch_16
        :pswitch_16
        :pswitch_19
        :pswitch_16
        :pswitch_16
        :pswitch_16
        :pswitch_19
        :pswitch_16
        :pswitch_13
        :pswitch_16
        :pswitch_16
        :pswitch_19
        :pswitch_16
        :pswitch_10
        :pswitch_13
        :pswitch_d
    .end packed-switch
.end method

.method static radio(Landroid/telephony/TelephonyManager;)Ljava/lang/String;
    .registers 3

    .line 158
    const-string v0, "getRadioPowerState"

    invoke-static {p0, v0}, Lcom/android/systemui/k4/K4Sims;->system(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 159
    instance-of v0, p0, Ljava/lang/Integer;

    const-string v1, "unknown"

    if-nez v0, :cond_d

    return-object v1

    .line 160
    :cond_d
    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    packed-switch p0, :pswitch_data_20

    .line 164
    return-object v1

    .line 163
    :pswitch_17
    const-string p0, "unavailable"

    return-object p0

    .line 162
    :pswitch_1a
    const-string p0, "on"

    return-object p0

    .line 161
    :pswitch_1d
    const-string p0, "off"

    return-object p0

    :pswitch_data_20
    .packed-switch 0x0
        :pswitch_1d
        :pswitch_1a
        :pswitch_17
    .end packed-switch
.end method

.method static reject(Landroid/telephony/ServiceState;)Ljava/lang/String;
    .registers 8

    .line 147
    nop

    .line 148
    const/4 v0, 0x1

    const/4 v1, 0x2

    filled-new-array {v0, v1}, [I

    move-result-object v0

    const/4 v2, 0x0

    move v3, v2

    :goto_9
    const-string v4, "unknown"

    if-ge v2, v1, :cond_2d

    aget v5, v0, v2

    .line 149
    invoke-static {p0, v5}, Lcom/android/systemui/k4/K4Sims;->cellular(Landroid/telephony/ServiceState;I)Landroid/telephony/NetworkRegistrationInfo;

    move-result-object v5

    .line 150
    if-nez v5, :cond_17

    const/4 v5, 0x0

    goto :goto_1d

    :cond_17
    const-string v6, "getRejectCause"

    invoke-static {v5, v6}, Lcom/android/systemui/k4/K4Sims;->system(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    .line 151
    :goto_1d
    instance-of v6, v5, Ljava/lang/Integer;

    if-nez v6, :cond_22

    return-object v4

    .line 152
    :cond_22
    if-nez v3, :cond_2a

    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v3

    .line 148
    :cond_2a
    add-int/lit8 v2, v2, 0x1

    goto :goto_9

    .line 154
    :cond_2d
    if-nez v3, :cond_32

    const-string v4, "none"

    goto :goto_4b

    :cond_32
    if-lez v3, :cond_4b

    const/16 p0, 0x3e7

    if-gt v3, p0, :cond_4b

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "cause_"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    :cond_4b
    :goto_4b
    return-object v4
.end method

.method static service(Landroid/telephony/ServiceState;)Ljava/lang/String;
    .registers 3

    .line 107
    invoke-virtual {p0}, Landroid/telephony/ServiceState;->getState()I

    move-result v0

    const-string v1, "emergency"

    packed-switch v0, :pswitch_data_2e

    .line 117
    const-string p0, "unknown"

    return-object p0

    .line 109
    :pswitch_c
    const-string p0, "off"

    return-object p0

    .line 110
    :pswitch_f
    return-object v1

    .line 114
    :pswitch_10
    const/4 v0, 0x1

    invoke-static {p0, v0}, Lcom/android/systemui/k4/K4Sims;->cellular(Landroid/telephony/ServiceState;I)Landroid/telephony/NetworkRegistrationInfo;

    move-result-object p0

    .line 115
    if-eqz p0, :cond_27

    invoke-virtual {p0}, Landroid/telephony/NetworkRegistrationInfo;->getAvailableServices()Ljava/util/List;

    move-result-object p0

    .line 116
    const/4 v0, 0x5

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p0, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_27

    goto :goto_29

    :cond_27
    const-string v1, "out"

    .line 115
    :goto_29
    return-object v1

    .line 108
    :pswitch_2a
    const-string p0, "in"

    return-object p0

    nop

    :pswitch_data_2e
    .packed-switch 0x0
        :pswitch_2a
        :pswitch_10
        :pswitch_f
        :pswitch_c
    .end packed-switch
.end method

.method private static system(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .registers 5

    .line 142
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Class;

    invoke-virtual {v0, p1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    new-array v0, v1, [Ljava/lang/Object;

    invoke-virtual {p1, p0, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_11
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_0 .. :try_end_11} :catch_12
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_11} :catch_12

    return-object p0

    .line 143
    :catch_12
    move-exception p0

    const/4 p0, 0x0

    return-object p0
.end method

.method private static unregister(Landroid/telephony/TelephonyManager;Landroid/telephony/TelephonyCallback;)V
    .registers 2

    .line 102
    :try_start_0
    invoke-virtual {p0, p1}, Landroid/telephony/TelephonyManager;->unregisterTelephonyCallback(Landroid/telephony/TelephonyCallback;)V
    :try_end_3
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_3} :catch_4

    .line 103
    goto :goto_c

    :catch_4
    move-exception p0

    const-string p0, "K4Sims"

    const-string p1, "Callback cleanup failed"

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 104
    :goto_c
    return-void
.end method


# virtual methods
.method bind(Landroid/telephony/TelephonyManager;I)V
    .registers 7

    .line 41
    const/4 v0, 0x0

    :goto_1
    const/4 v1, 0x2

    const/4 v2, 0x0

    if-ge v0, v1, :cond_24

    .line 42
    if-ge v0, p2, :cond_b

    invoke-direct {p0, p1, v0}, Lcom/android/systemui/k4/K4Sims;->bindSlot(Landroid/telephony/TelephonyManager;I)V

    goto :goto_21

    .line 43
    :cond_b
    iget-object v1, p0, Lcom/android/systemui/k4/K4Sims;->slots:[Lcom/android/systemui/k4/K4Sims$Slot;

    aget-object v1, v1, v0

    if-eqz v1, :cond_21

    .line 45
    iget-object v1, p0, Lcom/android/systemui/k4/K4Sims;->slots:[Lcom/android/systemui/k4/K4Sims$Slot;

    aget-object v1, v1, v0

    .line 46
    iget-object v3, p0, Lcom/android/systemui/k4/K4Sims;->slots:[Lcom/android/systemui/k4/K4Sims$Slot;

    aput-object v2, v3, v0

    .line 47
    invoke-virtual {v1}, Lcom/android/systemui/k4/K4Sims$Slot;->remove()V

    .line 48
    const-string v1, "absent"

    invoke-direct {p0, v0, v1}, Lcom/android/systemui/k4/K4Sims;->clear(ILjava/lang/String;)V

    .line 41
    :cond_21
    :goto_21
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 51
    :cond_24
    iget-object p2, p0, Lcom/android/systemui/k4/K4Sims;->active:Lcom/android/systemui/k4/K4Sims$Active;

    if-eqz p2, :cond_29

    return-void

    .line 52
    :cond_29
    new-instance p2, Lcom/android/systemui/k4/K4Sims$Active;

    invoke-direct {p2, p0, p1}, Lcom/android/systemui/k4/K4Sims$Active;-><init>(Lcom/android/systemui/k4/K4Sims;Landroid/telephony/TelephonyManager;)V

    .line 53
    iput-object p2, p0, Lcom/android/systemui/k4/K4Sims;->active:Lcom/android/systemui/k4/K4Sims$Active;

    .line 54
    :try_start_30
    iget-object v0, p0, Lcom/android/systemui/k4/K4Sims;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getMainExecutor()Ljava/util/concurrent/Executor;

    move-result-object v0

    invoke-virtual {p1, v0, p2}, Landroid/telephony/TelephonyManager;->registerTelephonyCallback(Ljava/util/concurrent/Executor;Landroid/telephony/TelephonyCallback;)V
    :try_end_39
    .catch Ljava/lang/RuntimeException; {:try_start_30 .. :try_end_39} :catch_3a

    .line 58
    goto :goto_46

    .line 55
    :catch_3a
    move-exception p1

    .line 56
    iput-object v2, p0, Lcom/android/systemui/k4/K4Sims;->active:Lcom/android/systemui/k4/K4Sims$Active;

    .line 57
    iget-object p1, p0, Lcom/android/systemui/k4/K4Sims;->out:Lcom/android/systemui/k4/K4Sims$Change;

    const-string p2, "data_slot"

    const-string v0, "unknown"

    invoke-interface {p1, p2, v0}, Lcom/android/systemui/k4/K4Sims$Change;->change(Ljava/lang/String;Ljava/lang/String;)V

    .line 59
    :goto_46
    return-void
.end method

.method close()V
    .registers 5

    .line 90
    const/4 v0, 0x0

    :goto_1
    const/4 v1, 0x2

    const/4 v2, 0x0

    if-ge v0, v1, :cond_15

    .line 91
    iget-object v1, p0, Lcom/android/systemui/k4/K4Sims;->slots:[Lcom/android/systemui/k4/K4Sims$Slot;

    aget-object v1, v1, v0

    .line 92
    iget-object v3, p0, Lcom/android/systemui/k4/K4Sims;->slots:[Lcom/android/systemui/k4/K4Sims$Slot;

    aput-object v2, v3, v0

    .line 93
    if-eqz v1, :cond_12

    invoke-virtual {v1}, Lcom/android/systemui/k4/K4Sims$Slot;->remove()V

    .line 90
    :cond_12
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 95
    :cond_15
    iget-object v0, p0, Lcom/android/systemui/k4/K4Sims;->active:Lcom/android/systemui/k4/K4Sims$Active;

    .line 96
    iput-object v2, p0, Lcom/android/systemui/k4/K4Sims;->active:Lcom/android/systemui/k4/K4Sims$Active;

    .line 97
    if-eqz v0, :cond_20

    iget-object v1, v0, Lcom/android/systemui/k4/K4Sims$Active;->manager:Landroid/telephony/TelephonyManager;

    invoke-static {v1, v0}, Lcom/android/systemui/k4/K4Sims;->unregister(Landroid/telephony/TelephonyManager;Landroid/telephony/TelephonyCallback;)V

    .line 98
    :cond_20
    return-void
.end method
