.class final Lcom/android/systemui/k4/K4Audio;
.super Ljava/lang/Object;
.source "K4Audio.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/systemui/k4/K4Audio$Session;,
        Lcom/android/systemui/k4/K4Audio$Sample;
    }
.end annotation


# static fields
.field private static final UNKNOWN:Ljava/lang/String; = "unknown"


# instance fields
.field private final context:Landroid/content/Context;

.field private current:Lcom/android/systemui/k4/K4Audio$Session;

.field private final sink:Lcom/android/systemui/k4/K4Network$Sink;


# direct methods
.method static bridge synthetic -$$Nest$fgetcontext(Lcom/android/systemui/k4/K4Audio;)Landroid/content/Context;
    .registers 1

    iget-object p0, p0, Lcom/android/systemui/k4/K4Audio;->context:Landroid/content/Context;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetcurrent(Lcom/android/systemui/k4/K4Audio;)Lcom/android/systemui/k4/K4Audio$Session;
    .registers 1

    iget-object p0, p0, Lcom/android/systemui/k4/K4Audio;->current:Lcom/android/systemui/k4/K4Audio$Session;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetsink(Lcom/android/systemui/k4/K4Audio;)Lcom/android/systemui/k4/K4Network$Sink;
    .registers 1

    iget-object p0, p0, Lcom/android/systemui/k4/K4Audio;->sink:Lcom/android/systemui/k4/K4Network$Sink;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$smmode(I)Ljava/lang/String;
    .registers 1

    invoke-static {p0}, Lcom/android/systemui/k4/K4Audio;->mode(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$smroute(Landroid/media/AudioDeviceInfo;)Ljava/lang/String;
    .registers 1

    invoke-static {p0}, Lcom/android/systemui/k4/K4Audio;->route(Landroid/media/AudioDeviceInfo;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method constructor <init>(Landroid/content/Context;Lcom/android/systemui/k4/K4Network$Sink;)V
    .registers 3

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 21
    iput-object p1, p0, Lcom/android/systemui/k4/K4Audio;->context:Landroid/content/Context;

    .line 22
    iput-object p2, p0, Lcom/android/systemui/k4/K4Audio;->sink:Lcom/android/systemui/k4/K4Network$Sink;

    .line 23
    return-void
.end method

.method private static mode(I)Ljava/lang/String;
    .registers 1

    .line 42
    packed-switch p0, :pswitch_data_18

    .line 47
    if-gez p0, :cond_14

    const-string p0, "unknown"

    goto :goto_16

    .line 46
    :pswitch_8
    const-string p0, "communication"

    return-object p0

    .line 45
    :pswitch_b
    const-string p0, "call"

    return-object p0

    .line 44
    :pswitch_e
    const-string p0, "ringtone"

    return-object p0

    .line 43
    :pswitch_11
    const-string p0, "normal"

    return-object p0

    .line 47
    :cond_14
    const-string p0, "other"

    :goto_16
    return-object p0

    nop

    :pswitch_data_18
    .packed-switch 0x0
        :pswitch_11
        :pswitch_e
        :pswitch_b
        :pswitch_8
    .end packed-switch
.end method

.method private static route(Landroid/media/AudioDeviceInfo;)Ljava/lang/String;
    .registers 1

    .line 52
    if-nez p0, :cond_5

    const-string p0, "none"

    return-object p0

    .line 53
    :cond_5
    invoke-virtual {p0}, Landroid/media/AudioDeviceInfo;->getType()I

    move-result p0

    sparse-switch p0, :sswitch_data_22

    .line 68
    const-string p0, "other"

    return-object p0

    .line 66
    :sswitch_f
    const-string p0, "usb"

    return-object p0

    .line 63
    :sswitch_12
    const-string p0, "bluetooth"

    return-object p0

    .line 58
    :sswitch_15
    const-string p0, "wired"

    return-object p0

    .line 56
    :sswitch_18
    const-string p0, "speaker"

    return-object p0

    .line 54
    :sswitch_1b
    const-string p0, "earpiece"

    return-object p0

    .line 67
    :sswitch_1e
    const-string p0, "unknown"

    return-object p0

    nop

    :sswitch_data_22
    .sparse-switch
        0x0 -> :sswitch_1e
        0x1 -> :sswitch_1b
        0x2 -> :sswitch_18
        0x3 -> :sswitch_15
        0x4 -> :sswitch_15
        0x7 -> :sswitch_12
        0x8 -> :sswitch_12
        0xb -> :sswitch_f
        0xc -> :sswitch_f
        0x16 -> :sswitch_f
        0x17 -> :sswitch_12
        0x18 -> :sswitch_18
        0x1a -> :sswitch_12
        0x1b -> :sswitch_12
    .end sparse-switch
.end method


# virtual methods
.method close()V
    .registers 3

    .line 32
    iget-object v0, p0, Lcom/android/systemui/k4/K4Audio;->current:Lcom/android/systemui/k4/K4Audio$Session;

    .line 33
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/android/systemui/k4/K4Audio;->current:Lcom/android/systemui/k4/K4Audio$Session;

    .line 34
    if-eqz v0, :cond_a

    invoke-virtual {v0}, Lcom/android/systemui/k4/K4Audio$Session;->unregister()V

    .line 35
    :cond_a
    return-void
.end method

.method open()V
    .registers 3

    .line 26
    iget-object v0, p0, Lcom/android/systemui/k4/K4Audio;->current:Lcom/android/systemui/k4/K4Audio$Session;

    if-eqz v0, :cond_5

    return-void

    .line 27
    :cond_5
    new-instance v0, Lcom/android/systemui/k4/K4Audio$Session;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/android/systemui/k4/K4Audio$Session;-><init>(Lcom/android/systemui/k4/K4Audio;Lcom/android/systemui/k4/K4Audio-IA;)V

    iput-object v0, p0, Lcom/android/systemui/k4/K4Audio;->current:Lcom/android/systemui/k4/K4Audio$Session;

    .line 28
    iget-object v0, p0, Lcom/android/systemui/k4/K4Audio;->current:Lcom/android/systemui/k4/K4Audio$Session;

    invoke-virtual {v0}, Lcom/android/systemui/k4/K4Audio$Session;->register()V

    .line 29
    return-void
.end method

.method phase(Ljava/lang/String;)V
    .registers 3

    .line 38
    iget-object v0, p0, Lcom/android/systemui/k4/K4Audio;->current:Lcom/android/systemui/k4/K4Audio$Session;

    if-eqz v0, :cond_9

    iget-object v0, p0, Lcom/android/systemui/k4/K4Audio;->current:Lcom/android/systemui/k4/K4Audio$Session;

    invoke-virtual {v0, p1}, Lcom/android/systemui/k4/K4Audio$Session;->phase(Ljava/lang/String;)V

    .line 39
    :cond_9
    return-void
.end method
