.class public final Lcom/android/systemui/k4/K4Network;
.super Ljava/lang/Object;
.source "K4Network.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/systemui/k4/K4Network$Sink;,
        Lcom/android/systemui/k4/K4Network$Session;,
        Lcom/android/systemui/k4/K4Network$DataCause;,
        Lcom/android/systemui/k4/K4Network$DataPolicy;
    }
.end annotation


# static fields
.field private static final SIM_CARD_STATE:Ljava/lang/String; = "android.telephony.action.SIM_CARD_STATE_CHANGED"

.field private static final UNKNOWN:Ljava/lang/String; = "unknown"

.field private static pendingRemoval:Lcom/android/systemui/k4/K4Network$DataPolicy;


# instance fields
.field private final context:Landroid/content/Context;

.field private current:Lcom/android/systemui/k4/K4Network$Session;

.field private final sink:Lcom/android/systemui/k4/K4Network$Sink;


# direct methods
.method static bridge synthetic -$$Nest$fgetcontext(Lcom/android/systemui/k4/K4Network;)Landroid/content/Context;
    .registers 1

    iget-object p0, p0, Lcom/android/systemui/k4/K4Network;->context:Landroid/content/Context;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetcurrent(Lcom/android/systemui/k4/K4Network;)Lcom/android/systemui/k4/K4Network$Session;
    .registers 1

    iget-object p0, p0, Lcom/android/systemui/k4/K4Network;->current:Lcom/android/systemui/k4/K4Network$Session;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetsink(Lcom/android/systemui/k4/K4Network;)Lcom/android/systemui/k4/K4Network$Sink;
    .registers 1

    iget-object p0, p0, Lcom/android/systemui/k4/K4Network;->sink:Lcom/android/systemui/k4/K4Network$Sink;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$sfgetpendingRemoval()Lcom/android/systemui/k4/K4Network$DataPolicy;
    .registers 1

    sget-object v0, Lcom/android/systemui/k4/K4Network;->pendingRemoval:Lcom/android/systemui/k4/K4Network$DataPolicy;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfputpendingRemoval(Lcom/android/systemui/k4/K4Network$DataPolicy;)V
    .registers 1

    sput-object p0, Lcom/android/systemui/k4/K4Network;->pendingRemoval:Lcom/android/systemui/k4/K4Network$DataPolicy;

    return-void
.end method

.method static bridge synthetic -$$Nest$smflag(Z)Ljava/lang/String;
    .registers 1

    invoke-static {p0}, Lcom/android/systemui/k4/K4Network;->flag(Z)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/android/systemui/k4/K4Network$Sink;)V
    .registers 3

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 45
    iput-object p1, p0, Lcom/android/systemui/k4/K4Network;->context:Landroid/content/Context;

    .line 46
    iput-object p2, p0, Lcom/android/systemui/k4/K4Network;->sink:Lcom/android/systemui/k4/K4Network$Sink;

    .line 47
    return-void
.end method

.method static atExport(Landroid/os/Bundle;)V
    .registers 4

    .line 89
    const-string v0, "unknown"

    :try_start_2
    const-string v1, "sys.wifi_fw_recovery"

    invoke-static {v1}, Landroid/os/SemSystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/android/systemui/k4/K4Network;->fwState(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1
    :try_end_c
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_c} :catch_d
    .catch Ljava/lang/LinkageError; {:try_start_2 .. :try_end_c} :catch_d

    .line 90
    goto :goto_f

    :catch_d
    move-exception v1

    move-object v1, v0

    .line 91
    :goto_f
    :try_start_f
    const-string v2, "sys.wifi_dp_watchdog"

    invoke-static {v2}, Landroid/os/SemSystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/android/systemui/k4/K4Network;->dpState(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_19
    .catch Ljava/lang/RuntimeException; {:try_start_f .. :try_end_19} :catch_1a
    .catch Ljava/lang/LinkageError; {:try_start_f .. :try_end_19} :catch_1a

    goto :goto_1b

    .line 92
    :catch_1a
    move-exception v2

    :goto_1b
    nop

    .line 93
    const-string v2, "export_wifi_fw"

    invoke-virtual {p0, v2, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 94
    const-string v1, "export_wifi_dp"

    invoke-virtual {p0, v1, v0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 95
    return-void
.end method

.method static dpState(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 77
    const-string v0, "unknown"

    if-nez p0, :cond_5

    return-object v0

    .line 78
    :cond_5
    const-string v1, "unwedge:"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_10

    const-string p0, "restarting"

    return-object p0

    .line 79
    :cond_10
    const-string v1, "recovered:"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1b

    const-string p0, "recovered"

    return-object p0

    .line 80
    :cond_1b
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v1

    sparse-switch v1, :sswitch_data_52

    :cond_22
    goto :goto_4b

    :sswitch_23
    const-string v1, "idle"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_22

    const/4 v1, 0x0

    goto :goto_4c

    :sswitch_2d
    const-string v1, "off"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_22

    const/4 v1, 0x2

    goto :goto_4c

    :sswitch_37
    const-string v1, "ok"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_22

    const/4 v1, 0x1

    goto :goto_4c

    :sswitch_41
    const-string v1, "failed"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_22

    const/4 v1, 0x3

    goto :goto_4c

    :goto_4b
    const/4 v1, -0x1

    :goto_4c
    packed-switch v1, :pswitch_data_64

    .line 82
    return-object v0

    .line 81
    :pswitch_50
    return-object p0

    nop

    :sswitch_data_52
    .sparse-switch
        -0x4c696bc3 -> :sswitch_41
        0xddc -> :sswitch_37
        0x1ad6f -> :sswitch_2d
        0x313fd4 -> :sswitch_23
    .end sparse-switch

    :pswitch_data_64
    .packed-switch 0x0
        :pswitch_50
        :pswitch_50
        :pswitch_50
        :pswitch_50
    .end packed-switch
.end method

.method private static flag(Z)Ljava/lang/String;
    .registers 1

    .line 118
    if-eqz p0, :cond_5

    const-string p0, "on"

    goto :goto_7

    :cond_5
    const-string p0, "off"

    :goto_7
    return-object p0
.end method

.method static fwState(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 66
    const-string v0, "unknown"

    if-nez p0, :cond_5

    return-object v0

    .line 67
    :cond_5
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v1

    const-string v2, "stuck"

    sparse-switch v1, :sswitch_data_60

    :cond_e
    goto :goto_53

    :sswitch_f
    const-string v1, "recovered"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_e

    const/4 p0, 0x2

    goto :goto_54

    :sswitch_19
    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_e

    const/4 p0, 0x5

    goto :goto_54

    :sswitch_21
    const-string v1, "idle"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_e

    const/4 p0, 0x0

    goto :goto_54

    :sswitch_2b
    const-string v1, "failed"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_e

    const/4 p0, 0x6

    goto :goto_54

    :sswitch_35
    const-string v1, "completed"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_e

    const/4 p0, 0x1

    goto :goto_54

    :sswitch_3f
    const-string v1, "restarted"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_e

    const/4 p0, 0x4

    goto :goto_54

    :sswitch_49
    const-string v1, "started"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_e

    const/4 p0, 0x3

    goto :goto_54

    :goto_53
    const/4 p0, -0x1

    :goto_54
    packed-switch p0, :pswitch_data_7e

    .line 71
    return-object v0

    .line 70
    :pswitch_58
    return-object v2

    .line 69
    :pswitch_59
    const-string p0, "recovering"

    return-object p0

    .line 68
    :pswitch_5c
    const-string p0, "ok"

    return-object p0

    nop

    :sswitch_data_60
    .sparse-switch
        -0x7114bf7f -> :sswitch_49
        -0x6ec49d12 -> :sswitch_3f
        -0x539f09b5 -> :sswitch_35
        -0x4c696bc3 -> :sswitch_2b
        0x313fd4 -> :sswitch_21
        0x68b0d9c -> :sswitch_19
        0x3b717103 -> :sswitch_f
    .end sparse-switch

    :pswitch_data_7e
    .packed-switch 0x0
        :pswitch_5c
        :pswitch_5c
        :pswitch_5c
        :pswitch_59
        :pswitch_59
        :pswitch_58
        :pswitch_58
    .end packed-switch
.end method

.method static transport(Landroid/net/NetworkCapabilities;)Ljava/lang/String;
    .registers 2

    .line 106
    const/4 v0, 0x4

    invoke-virtual {p0, v0}, Landroid/net/NetworkCapabilities;->hasTransport(I)Z

    move-result v0

    if-eqz v0, :cond_a

    const-string p0, "vpn"

    return-object p0

    .line 107
    :cond_a
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Landroid/net/NetworkCapabilities;->hasTransport(I)Z

    move-result v0

    if-eqz v0, :cond_14

    const-string p0, "wifi"

    return-object p0

    .line 108
    :cond_14
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/net/NetworkCapabilities;->hasTransport(I)Z

    move-result p0

    if-eqz p0, :cond_1e

    const-string p0, "cellular"

    return-object p0

    .line 109
    :cond_1e
    const-string p0, "other"

    return-object p0
.end method

.method static validity(Landroid/net/NetworkCapabilities;)Ljava/lang/String;
    .registers 2

    .line 99
    const/16 v0, 0x11

    invoke-virtual {p0, v0}, Landroid/net/NetworkCapabilities;->hasCapability(I)Z

    move-result v0

    if-eqz v0, :cond_b

    const-string p0, "captive"

    return-object p0

    .line 100
    :cond_b
    const/16 v0, 0x10

    invoke-virtual {p0, v0}, Landroid/net/NetworkCapabilities;->hasCapability(I)Z

    move-result v0

    if-eqz v0, :cond_16

    const-string p0, "yes"

    return-object p0

    .line 101
    :cond_16
    const/16 v0, 0x18

    invoke-virtual {p0, v0}, Landroid/net/NetworkCapabilities;->hasCapability(I)Z

    move-result p0

    if-eqz p0, :cond_21

    const-string p0, "partial"

    goto :goto_23

    :cond_21
    const-string p0, "no"

    :goto_23
    return-object p0
.end method


# virtual methods
.method drainWake()Z
    .registers 3

    .line 59
    iget-object v0, p0, Lcom/android/systemui/k4/K4Network;->current:Lcom/android/systemui/k4/K4Network$Session;

    .line 60
    if-eqz v0, :cond_e

    iget-boolean v1, v0, Lcom/android/systemui/k4/K4Network$Session;->screenKnown:Z

    if-nez v1, :cond_9

    goto :goto_e

    .line 61
    :cond_9
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/android/systemui/k4/K4Network$Session;->screen(Z)V

    .line 62
    return v1

    .line 60
    :cond_e
    :goto_e
    const/4 v0, 0x0

    return v0
.end method

.method public start()V
    .registers 3

    .line 50
    iget-object v0, p0, Lcom/android/systemui/k4/K4Network;->current:Lcom/android/systemui/k4/K4Network$Session;

    if-eqz v0, :cond_5

    return-void

    .line 51
    :cond_5
    new-instance v0, Lcom/android/systemui/k4/K4Network$Session;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/android/systemui/k4/K4Network$Session;-><init>(Lcom/android/systemui/k4/K4Network;Lcom/android/systemui/k4/K4Network-IA;)V

    iput-object v0, p0, Lcom/android/systemui/k4/K4Network;->current:Lcom/android/systemui/k4/K4Network$Session;

    .line 52
    iget-object v0, p0, Lcom/android/systemui/k4/K4Network;->current:Lcom/android/systemui/k4/K4Network$Session;

    invoke-virtual {v0}, Lcom/android/systemui/k4/K4Network$Session;->open()V

    .line 53
    return-void
.end method

.method public stop()V
    .registers 3

    .line 113
    iget-object v0, p0, Lcom/android/systemui/k4/K4Network;->current:Lcom/android/systemui/k4/K4Network$Session;

    .line 114
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/android/systemui/k4/K4Network;->current:Lcom/android/systemui/k4/K4Network$Session;

    .line 115
    if-eqz v0, :cond_a

    invoke-virtual {v0}, Lcom/android/systemui/k4/K4Network$Session;->close()V

    .line 116
    :cond_a
    return-void
.end method
