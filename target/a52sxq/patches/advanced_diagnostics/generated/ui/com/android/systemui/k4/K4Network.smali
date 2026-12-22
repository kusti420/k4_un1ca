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

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 39
    iput-object p1, p0, Lcom/android/systemui/k4/K4Network;->context:Landroid/content/Context;

    .line 40
    iput-object p2, p0, Lcom/android/systemui/k4/K4Network;->sink:Lcom/android/systemui/k4/K4Network$Sink;

    .line 41
    return-void
.end method

.method private static flag(Z)Ljava/lang/String;
    .registers 1

    .line 75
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

    .line 60
    const-string v0, "unknown"

    if-nez p0, :cond_5

    return-object v0

    .line 61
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

    .line 65
    return-object v0

    .line 64
    :pswitch_58
    return-object v2

    .line 63
    :pswitch_59
    const-string p0, "recovering"

    return-object p0

    .line 62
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


# virtual methods
.method drainWake()Z
    .registers 3

    .line 53
    iget-object v0, p0, Lcom/android/systemui/k4/K4Network;->current:Lcom/android/systemui/k4/K4Network$Session;

    .line 54
    if-eqz v0, :cond_e

    iget-boolean v1, v0, Lcom/android/systemui/k4/K4Network$Session;->screenKnown:Z

    if-nez v1, :cond_9

    goto :goto_e

    .line 55
    :cond_9
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/android/systemui/k4/K4Network$Session;->screen(Z)V

    .line 56
    return v1

    .line 54
    :cond_e
    :goto_e
    const/4 v0, 0x0

    return v0
.end method

.method public start()V
    .registers 3

    .line 44
    iget-object v0, p0, Lcom/android/systemui/k4/K4Network;->current:Lcom/android/systemui/k4/K4Network$Session;

    if-eqz v0, :cond_5

    return-void

    .line 45
    :cond_5
    new-instance v0, Lcom/android/systemui/k4/K4Network$Session;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/android/systemui/k4/K4Network$Session;-><init>(Lcom/android/systemui/k4/K4Network;Lcom/android/systemui/k4/K4Network-IA;)V

    iput-object v0, p0, Lcom/android/systemui/k4/K4Network;->current:Lcom/android/systemui/k4/K4Network$Session;

    .line 46
    iget-object v0, p0, Lcom/android/systemui/k4/K4Network;->current:Lcom/android/systemui/k4/K4Network$Session;

    invoke-virtual {v0}, Lcom/android/systemui/k4/K4Network$Session;->open()V

    .line 47
    return-void
.end method

.method public stop()V
    .registers 3

    .line 70
    iget-object v0, p0, Lcom/android/systemui/k4/K4Network;->current:Lcom/android/systemui/k4/K4Network$Session;

    .line 71
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/android/systemui/k4/K4Network;->current:Lcom/android/systemui/k4/K4Network$Session;

    .line 72
    if-eqz v0, :cond_a

    invoke-virtual {v0}, Lcom/android/systemui/k4/K4Network$Session;->close()V

    .line 73
    :cond_a
    return-void
.end method
