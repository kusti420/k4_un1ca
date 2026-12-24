.class final Lcom/android/systemui/k4/K4Watch$Session;
.super Landroid/content/BroadcastReceiver;
.source "K4Watch.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemui/k4/K4Watch;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "Session"
.end annotation


# instance fields
.field private awake:I

.field private blind:Z

.field final cleanup:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/Runnable;",
            ">;"
        }
    .end annotation
.end field

.field final confirmDisplay:Ljava/lang/Runnable;

.field private deaf:Z

.field failed:Z

.field interactive:Z

.field final last:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final main:Landroid/os/Handler;

.field offElapsed:J

.field offUptime:J

.field private final reasons:[Ljava/lang/String;

.field final state:Lcom/android/systemui/k4/K4Watch$State;

.field switched:Z

.field final synthetic this$0:Lcom/android/systemui/k4/K4Watch;


# direct methods
.method private constructor <init>(Lcom/android/systemui/k4/K4Watch;)V
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            null
        }
    .end annotation

    .line 114
    iput-object p1, p0, Lcom/android/systemui/k4/K4Watch$Session;->this$0:Lcom/android/systemui/k4/K4Watch;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    .line 115
    new-instance p1, Lcom/android/systemui/k4/K4Watch$State;

    invoke-direct {p1}, Lcom/android/systemui/k4/K4Watch$State;-><init>()V

    iput-object p1, p0, Lcom/android/systemui/k4/K4Watch$Session;->state:Lcom/android/systemui/k4/K4Watch$State;

    .line 116
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lcom/android/systemui/k4/K4Watch$Session;->last:Ljava/util/HashMap;

    .line 117
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/android/systemui/k4/K4Watch$Session;->cleanup:Ljava/util/ArrayList;

    .line 153
    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lcom/android/systemui/k4/K4Watch$Session;->offElapsed:J

    .line 154
    new-instance p1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {p1, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object p1, p0, Lcom/android/systemui/k4/K4Watch$Session;->main:Landroid/os/Handler;

    .line 155
    new-instance p1, Lcom/android/systemui/k4/K4Watch$Session$$ExternalSyntheticLambda4;

    invoke-direct {p1, p0}, Lcom/android/systemui/k4/K4Watch$Session$$ExternalSyntheticLambda4;-><init>(Lcom/android/systemui/k4/K4Watch$Session;)V

    iput-object p1, p0, Lcom/android/systemui/k4/K4Watch$Session;->confirmDisplay:Ljava/lang/Runnable;

    .line 178
    const-string p1, "call"

    const-string v0, "audio"

    const-string v1, "charging"

    const-string v2, "hotspot"

    filled-new-array {v1, v2, p1, v0}, [Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/android/systemui/k4/K4Watch$Session;->reasons:[Ljava/lang/String;

    .line 114
    return-void
.end method

.method synthetic constructor <init>(Lcom/android/systemui/k4/K4Watch;Lcom/android/systemui/k4/K4Watch-IA;)V
    .registers 3

    invoke-direct {p0, p1}, Lcom/android/systemui/k4/K4Watch$Session;-><init>(Lcom/android/systemui/k4/K4Watch;)V

    return-void
.end method

.method static synthetic lambda$listen$1(Landroid/media/AudioManager;Landroid/media/AudioManager$OnModeChangedListener;)V
    .registers 2

    .line 222
    invoke-virtual {p0, p1}, Landroid/media/AudioManager;->removeOnModeChangedListener(Landroid/media/AudioManager$OnModeChangedListener;)V

    return-void
.end method

.method static synthetic lambda$listen$2(Landroid/media/AudioManager;Landroid/media/AudioManager$AudioPlaybackCallback;)V
    .registers 2

    .line 229
    invoke-virtual {p0, p1}, Landroid/media/AudioManager;->unregisterAudioPlaybackCallback(Landroid/media/AudioManager$AudioPlaybackCallback;)V

    return-void
.end method

.method static synthetic lambda$modes$0()Ljava/lang/String;
    .registers 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 312
    const-string v0, "persist.abyss.enabled"

    invoke-static {v0}, Landroid/os/SemSystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static synthetic lambda$watchCamera$1(Landroid/app/AppOpsManager;Landroid/app/AppOpsManager$OnOpActiveChangedListener;)V
    .registers 2

    .line 378
    invoke-virtual {p0, p1}, Landroid/app/AppOpsManager;->stopWatchingActive(Landroid/app/AppOpsManager$OnOpActiveChangedListener;)V

    return-void
.end method


# virtual methods
.method accessPoint()I
    .registers 5

    .line 186
    :try_start_0
    const-class v0, Landroid/net/wifi/WifiManager;

    const-string v1, "getWifiApState"

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Class;

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    iget-object v1, p0, Lcom/android/systemui/k4/K4Watch$Session;->this$0:Lcom/android/systemui/k4/K4Watch;

    invoke-static {v1}, Lcom/android/systemui/k4/K4Watch;->-$$Nest$fgetcontext(Lcom/android/systemui/k4/K4Watch;)Landroid/content/Context;

    move-result-object v1

    const-class v3, Landroid/net/wifi/WifiManager;

    .line 187
    invoke-virtual {v1, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {v0, v1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    .line 186
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0
    :try_end_23
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_23} :catch_24
    .catch Ljava/lang/LinkageError; {:try_start_0 .. :try_end_23} :catch_24

    return v0

    .line 188
    :catch_24
    move-exception v0

    const/4 v0, -0x1

    return v0
.end method

.method accessPoint(I)V
    .registers 4

    .line 193
    const/16 v0, 0xa

    const/4 v1, 0x1

    if-eq p1, v0, :cond_15

    const/16 v0, 0xc

    if-eq p1, v0, :cond_15

    const/16 v0, 0xd

    if-ne p1, v0, :cond_e

    goto :goto_15

    .line 194
    :cond_e
    const/16 v0, 0xb

    if-eq p1, v0, :cond_18

    iput-boolean v1, p0, Lcom/android/systemui/k4/K4Watch$Session;->blind:Z

    goto :goto_18

    .line 193
    :cond_15
    :goto_15
    invoke-virtual {p0, v1}, Lcom/android/systemui/k4/K4Watch$Session;->reason(I)V

    .line 195
    :cond_18
    :goto_18
    return-void
.end method

.method apps()V
    .registers 9

    .line 325
    new-instance v0, Lcom/android/systemui/k4/K4Watch$Session$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/android/systemui/k4/K4Watch$Session$$ExternalSyntheticLambda0;-><init>(Lcom/android/systemui/k4/K4Watch$Session;)V

    const-string v1, "default_home"

    invoke-virtual {p0, v1, v0}, Lcom/android/systemui/k4/K4Watch$Session;->read(Ljava/lang/String;Lcom/android/systemui/k4/K4Watch$Read;)V

    .line 333
    new-instance v0, Lcom/android/systemui/k4/K4Watch$Session$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lcom/android/systemui/k4/K4Watch$Session$$ExternalSyntheticLambda1;-><init>(Lcom/android/systemui/k4/K4Watch$Session;)V

    const-string v1, "default_dialer"

    invoke-virtual {p0, v1, v0}, Lcom/android/systemui/k4/K4Watch$Session;->read(Ljava/lang/String;Lcom/android/systemui/k4/K4Watch$Read;)V

    .line 335
    new-instance v0, Lcom/android/systemui/k4/K4Watch$Session$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0}, Lcom/android/systemui/k4/K4Watch$Session$$ExternalSyntheticLambda2;-><init>(Lcom/android/systemui/k4/K4Watch$Session;)V

    const-string v1, "doze"

    invoke-virtual {p0, v1, v0}, Lcom/android/systemui/k4/K4Watch$Session;->read(Ljava/lang/String;Lcom/android/systemui/k4/K4Watch$Read;)V

    .line 337
    new-instance v0, Lcom/android/systemui/k4/K4Watch$Session$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0}, Lcom/android/systemui/k4/K4Watch$Session$$ExternalSyntheticLambda3;-><init>(Lcom/android/systemui/k4/K4Watch$Session;)V

    const-string v1, "permission"

    invoke-virtual {p0, v1, v0}, Lcom/android/systemui/k4/K4Watch$Session;->read(Ljava/lang/String;Lcom/android/systemui/k4/K4Watch$Read;)V

    .line 339
    nop

    .line 340
    const-string v0, "good"

    const/4 v1, 0x0

    move-object v3, v0

    move v2, v1

    :goto_2e
    invoke-static {}, Lcom/android/systemui/k4/K4Watch;->-$$Nest$sfgetPACKAGES()[Ljava/lang/String;

    move-result-object v4

    array-length v4, v4

    if-ge v2, v4, :cond_6c

    .line 343
    :try_start_35
    iget-object v4, p0, Lcom/android/systemui/k4/K4Watch$Session;->this$0:Lcom/android/systemui/k4/K4Watch;

    invoke-static {v4}, Lcom/android/systemui/k4/K4Watch;->-$$Nest$fgetcontext(Lcom/android/systemui/k4/K4Watch;)Landroid/content/Context;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v4

    invoke-static {}, Lcom/android/systemui/k4/K4Watch;->-$$Nest$sfgetPACKAGES()[Ljava/lang/String;

    move-result-object v5

    aget-object v5, v5, v2

    invoke-virtual {v4, v5, v1}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v4

    .line 344
    iget-object v5, v4, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget-object v5, v5, Landroid/content/pm/ApplicationInfo;->sourceDir:Ljava/lang/String;

    invoke-virtual {v4}, Landroid/content/pm/PackageInfo;->getLongVersionCode()J

    move-result-wide v6

    invoke-static {v2, v5, v6, v7}, Lcom/android/systemui/k4/K4Watch$State;->pinned(ILjava/lang/String;J)Ljava/lang/String;

    move-result-object v4
    :try_end_55
    .catch Ljava/lang/Exception; {:try_start_35 .. :try_end_55} :catch_56
    .catch Ljava/lang/LinkageError; {:try_start_35 .. :try_end_55} :catch_56

    .line 345
    goto :goto_59

    :catch_56
    move-exception v4

    const-string v4, "unknown"

    .line 346
    :goto_59
    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_60

    move-object v3, v4

    .line 347
    :cond_60
    const-string v4, "bad"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_69

    goto :goto_6c

    .line 340
    :cond_69
    add-int/lit8 v2, v2, 0x1

    goto :goto_2e

    .line 349
    :cond_6c
    :goto_6c
    const-string v0, "package_version"

    invoke-virtual {p0, v0, v3}, Lcom/android/systemui/k4/K4Watch$Session;->emit(Ljava/lang/String;Ljava/lang/String;)V

    .line 350
    return-void
.end method

.method attempt(Ljava/lang/Runnable;)V
    .registers 3

    .line 278
    :try_start_0
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V
    :try_end_3
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_3} :catch_4
    .catch Ljava/lang/LinkageError; {:try_start_0 .. :try_end_3} :catch_4

    .line 282
    goto :goto_13

    .line 279
    :catch_4
    move-exception p1

    .line 280
    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/android/systemui/k4/K4Watch$Session;->failed:Z

    .line 281
    iget-boolean p1, p0, Lcom/android/systemui/k4/K4Watch$Session;->interactive:Z

    if-eqz p1, :cond_13

    const-string p1, "watch"

    const-string v0, "unknown"

    invoke-virtual {p0, p1, v0}, Lcom/android/systemui/k4/K4Watch$Session;->emit(Ljava/lang/String;Ljava/lang/String;)V

    .line 283
    :cond_13
    :goto_13
    return-void
.end method

.method close()V
    .registers 4

    .line 502
    iget-object v0, p0, Lcom/android/systemui/k4/K4Watch$Session;->state:Lcom/android/systemui/k4/K4Watch$State;

    invoke-static {v0}, Lcom/android/systemui/k4/K4Watch$State;->-$$Nest$fgetcameras(Lcom/android/systemui/k4/K4Watch$State;)Ljava/util/HashMap;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V

    .line 503
    iget-object v0, p0, Lcom/android/systemui/k4/K4Watch$Session;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/android/systemui/k4/K4Watch$Session;->confirmDisplay:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 504
    iget-object v0, p0, Lcom/android/systemui/k4/K4Watch$Session;->cleanup:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_16
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2f

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Runnable;

    .line 505
    :try_start_22
    invoke-interface {v1}, Ljava/lang/Runnable;->run()V
    :try_end_25
    .catch Ljava/lang/RuntimeException; {:try_start_22 .. :try_end_25} :catch_26
    .catch Ljava/lang/LinkageError; {:try_start_22 .. :try_end_25} :catch_26

    .line 508
    goto :goto_2e

    .line 506
    :catch_26
    move-exception v1

    .line 507
    const-string v1, "K4Watch"

    const-string v2, "Unregister failed"

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 509
    :goto_2e
    goto :goto_16

    .line 510
    :cond_2f
    iget-object v0, p0, Lcom/android/systemui/k4/K4Watch$Session;->cleanup:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 511
    return-void
.end method

.method display(Z)V
    .registers 7

    .line 165
    const-string v0, "unknown"

    const-string v1, "display"

    :try_start_4
    iget-object v2, p0, Lcom/android/systemui/k4/K4Watch$Session;->this$0:Lcom/android/systemui/k4/K4Watch;

    invoke-static {v2}, Lcom/android/systemui/k4/K4Watch;->-$$Nest$fgetcontext(Lcom/android/systemui/k4/K4Watch;)Landroid/content/Context;

    move-result-object v2

    const-class v3, Landroid/hardware/display/DisplayManager;

    invoke-virtual {v2, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/hardware/display/DisplayManager;

    .line 166
    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/hardware/display/DisplayManager;->getDisplay(I)Landroid/view/Display;

    move-result-object v2

    .line 167
    if-nez v2, :cond_1a

    goto :goto_1e

    :cond_1a
    invoke-virtual {v2}, Landroid/view/Display;->getState()I

    move-result v3

    .line 168
    :goto_1e
    const/4 v2, 0x2

    if-ne v3, v2, :cond_27

    const-string p1, "on"

    invoke-virtual {p0, v1, p1}, Lcom/android/systemui/k4/K4Watch$Session;->send(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_49

    .line 169
    :cond_27
    const/4 v2, 0x1

    if-ne v3, v2, :cond_46

    .line 170
    if-eqz p1, :cond_2f

    const-string v2, "bad"

    goto :goto_31

    :cond_2f
    const-string v2, "off"

    :goto_31
    invoke-virtual {p0, v1, v2}, Lcom/android/systemui/k4/K4Watch$Session;->send(Ljava/lang/String;Ljava/lang/String;)V

    .line 171
    if-nez p1, :cond_49

    iget-object p1, p0, Lcom/android/systemui/k4/K4Watch$Session;->main:Landroid/os/Handler;

    iget-object v2, p0, Lcom/android/systemui/k4/K4Watch$Session;->confirmDisplay:Ljava/lang/Runnable;

    const-wide/16 v3, 0x7d0

    invoke-virtual {p1, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    move-result p1

    if-nez p1, :cond_49

    invoke-virtual {p0, v1, v0}, Lcom/android/systemui/k4/K4Watch$Session;->send(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_49

    .line 172
    :cond_46
    invoke-virtual {p0, v1, v0}, Lcom/android/systemui/k4/K4Watch$Session;->send(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_49
    .catch Ljava/lang/RuntimeException; {:try_start_4 .. :try_end_49} :catch_4a
    .catch Ljava/lang/LinkageError; {:try_start_4 .. :try_end_49} :catch_4a

    .line 173
    :cond_49
    :goto_49
    goto :goto_4e

    :catch_4a
    move-exception p1

    invoke-virtual {p0, v1, v0}, Lcom/android/systemui/k4/K4Watch$Session;->send(Ljava/lang/String;Ljava/lang/String;)V

    .line 174
    :goto_4e
    return-void
.end method

.method emit(Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    .line 274
    iget-object v0, p0, Lcom/android/systemui/k4/K4Watch$Session;->last:Ljava/util/HashMap;

    invoke-virtual {v0, p1, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_f

    invoke-virtual {p0, p1, p2}, Lcom/android/systemui/k4/K4Watch$Session;->send(Ljava/lang/String;Ljava/lang/String;)V

    .line 275
    :cond_f
    return-void
.end method

.method foreground()V
    .registers 3

    .line 124
    iget-boolean v0, p0, Lcom/android/systemui/k4/K4Watch$Session;->switched:Z

    if-eqz v0, :cond_e

    .line 125
    const-string v0, "user_switch"

    const-string v1, "changed"

    invoke-virtual {p0, v0, v1}, Lcom/android/systemui/k4/K4Watch$Session;->send(Ljava/lang/String;Ljava/lang/String;)V

    .line 126
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/systemui/k4/K4Watch$Session;->switched:Z

    .line 128
    :cond_e
    nop

    .line 131
    :try_start_f
    iget-object v0, p0, Lcom/android/systemui/k4/K4Watch$Session;->this$0:Lcom/android/systemui/k4/K4Watch;

    invoke-static {v0}, Lcom/android/systemui/k4/K4Watch;->-$$Nest$fgetcontext(Lcom/android/systemui/k4/K4Watch;)Landroid/content/Context;

    move-result-object v0

    const-class v1, Landroid/os/UserManager;

    .line 130
    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/UserManager;

    .line 131
    invoke-virtual {v0}, Landroid/os/UserManager;->isUserForeground()Z

    move-result v0

    if-eqz v0, :cond_26

    const-string v0, "on"

    goto :goto_28

    :cond_26
    const-string v0, "off"
    :try_end_28
    .catch Ljava/lang/RuntimeException; {:try_start_f .. :try_end_28} :catch_29
    .catch Ljava/lang/LinkageError; {:try_start_f .. :try_end_28} :catch_29

    .line 134
    :goto_28
    goto :goto_2c

    .line 132
    :catch_29
    move-exception v0

    const-string v0, "unknown"

    .line 135
    :goto_2c
    const-string v1, "owner_foreground"

    invoke-virtual {p0, v1, v0}, Lcom/android/systemui/k4/K4Watch$Session;->send(Ljava/lang/String;Ljava/lang/String;)V

    .line 136
    return-void
.end method

.method interval(JJ)V
    .registers 11

    .line 240
    iget-wide v0, p0, Lcom/android/systemui/k4/K4Watch$Session;->offElapsed:J

    sub-long/2addr p1, v0

    .line 241
    iget-wide v0, p0, Lcom/android/systemui/k4/K4Watch$Session;->offUptime:J

    sub-long/2addr p3, v0

    .line 242
    iget-wide v0, p0, Lcom/android/systemui/k4/K4Watch$Session;->offElapsed:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    const/4 v1, 0x1

    if-ltz v0, :cond_26

    cmp-long v0, p1, v2

    if-ltz v0, :cond_26

    const-wide v4, 0x2540be3ffL

    cmp-long v0, p1, v4

    if-gtz v0, :cond_26

    cmp-long v0, p3, v2

    if-ltz v0, :cond_26

    cmp-long v0, p3, p1

    if-gtz v0, :cond_26

    move v0, v1

    goto :goto_27

    :cond_26
    const/4 v0, 0x0

    .line 244
    :goto_27
    if-eqz v0, :cond_2c

    invoke-virtual {p0}, Lcom/android/systemui/k4/K4Watch$Session;->look()V

    .line 245
    :cond_2c
    const-wide/16 v2, -0x1

    iput-wide v2, p0, Lcom/android/systemui/k4/K4Watch$Session;->offElapsed:J

    .line 246
    const-string v2, "standby"

    const-string v3, "unknown"

    if-nez v0, :cond_3f

    .line 247
    invoke-virtual {p0, v2, v3}, Lcom/android/systemui/k4/K4Watch$Session;->send(Ljava/lang/String;Ljava/lang/String;)V

    .line 248
    const-string p1, "watch"

    invoke-virtual {p0, p1, v3}, Lcom/android/systemui/k4/K4Watch$Session;->send(Ljava/lang/String;Ljava/lang/String;)V

    .line 249
    return-void

    .line 251
    :cond_3f
    const-string v0, "off_elapsed_ms"

    invoke-static {p1, p2}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v0, v4}, Lcom/android/systemui/k4/K4Watch$Session;->send(Ljava/lang/String;Ljava/lang/String;)V

    .line 252
    const-string v0, "off_uptime_ms"

    invoke-static {p3, p4}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v0, v4}, Lcom/android/systemui/k4/K4Watch$Session;->send(Ljava/lang/String;Ljava/lang/String;)V

    .line 253
    sub-long p3, p1, p3

    invoke-static {p3, p4}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v0

    const-string v4, "off_suspend_ms"

    invoke-virtual {p0, v4, v0}, Lcom/android/systemui/k4/K4Watch$Session;->send(Ljava/lang/String;Ljava/lang/String;)V

    .line 256
    nop

    .line 257
    const-wide/32 v4, 0xea60

    cmp-long v0, p1, v4

    if-ltz v0, :cond_9b

    const-wide/16 v4, 0xa

    mul-long/2addr p3, v4

    cmp-long p1, p3, p1

    if-gez p1, :cond_9b

    .line 258
    iget-boolean p1, p0, Lcom/android/systemui/k4/K4Watch$Session;->blind:Z

    const-string p2, "none"

    if-nez p1, :cond_78

    iget-boolean p1, p0, Lcom/android/systemui/k4/K4Watch$Session;->deaf:Z

    if-eqz p1, :cond_76

    goto :goto_78

    :cond_76
    move-object p1, p2

    goto :goto_79

    :cond_78
    :goto_78
    move-object p1, v3

    .line 259
    :goto_79
    iget-object p3, p0, Lcom/android/systemui/k4/K4Watch$Session;->reasons:[Ljava/lang/String;

    array-length p3, p3

    sub-int/2addr p3, v1

    :goto_7d
    if-ltz p3, :cond_8d

    .line 260
    iget p4, p0, Lcom/android/systemui/k4/K4Watch$Session;->awake:I

    shl-int v0, v1, p3

    and-int/2addr p4, v0

    if-eqz p4, :cond_8a

    iget-object p1, p0, Lcom/android/systemui/k4/K4Watch$Session;->reasons:[Ljava/lang/String;

    aget-object p1, p1, p3

    .line 259
    :cond_8a
    add-int/lit8 p3, p3, -0x1

    goto :goto_7d

    .line 261
    :cond_8d
    const-string p3, "standby_why"

    invoke-virtual {p0, p3, p1}, Lcom/android/systemui/k4/K4Watch$Session;->send(Ljava/lang/String;Ljava/lang/String;)V

    .line 262
    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_9d

    const-string v3, "bad"

    goto :goto_9d

    .line 264
    :cond_9b
    const-string v3, "ok"

    :cond_9d
    :goto_9d
    invoke-virtual {p0, v2, v3}, Lcom/android/systemui/k4/K4Watch$Session;->send(Ljava/lang/String;Ljava/lang/String;)V

    .line 265
    return-void
.end method

.method synthetic lambda$apps$0$com-android-systemui-k4-K4Watch$Session()Ljava/lang/String;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 326
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.MAIN"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v1, "android.intent.category.HOME"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    .line 327
    iget-object v1, p0, Lcom/android/systemui/k4/K4Watch$Session;->this$0:Lcom/android/systemui/k4/K4Watch;

    invoke-static {v1}, Lcom/android/systemui/k4/K4Watch;->-$$Nest$fgetcontext(Lcom/android/systemui/k4/K4Watch;)Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    const/high16 v2, 0x10000

    invoke-virtual {v1, v0, v2}, Landroid/content/pm/PackageManager;->resolveActivity(Landroid/content/Intent;I)Landroid/content/pm/ResolveInfo;

    move-result-object v0

    .line 329
    if-eqz v0, :cond_35

    iget-object v1, v0, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    if-eqz v1, :cond_35

    iget-object v1, v0, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v1, v1, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    .line 330
    const-string v2, "android"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_30

    goto :goto_35

    .line 331
    :cond_30
    iget-object v0, v0, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v0, v0, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    return-object v0

    .line 330
    :cond_35
    :goto_35
    const/4 v0, 0x0

    return-object v0
.end method

.method synthetic lambda$apps$1$com-android-systemui-k4-K4Watch$Session()Ljava/lang/String;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 334
    iget-object v0, p0, Lcom/android/systemui/k4/K4Watch$Session;->this$0:Lcom/android/systemui/k4/K4Watch;

    invoke-static {v0}, Lcom/android/systemui/k4/K4Watch;->-$$Nest$fgetcontext(Lcom/android/systemui/k4/K4Watch;)Landroid/content/Context;

    move-result-object v0

    const-class v1, Landroid/telecom/TelecomManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telecom/TelecomManager;

    invoke-virtual {v0}, Landroid/telecom/TelecomManager;->getDefaultDialerPackage()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method synthetic lambda$apps$2$com-android-systemui-k4-K4Watch$Session()Ljava/lang/String;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 335
    iget-object v0, p0, Lcom/android/systemui/k4/K4Watch$Session;->this$0:Lcom/android/systemui/k4/K4Watch;

    invoke-static {v0}, Lcom/android/systemui/k4/K4Watch;->-$$Nest$fgetcontext(Lcom/android/systemui/k4/K4Watch;)Landroid/content/Context;

    move-result-object v0

    const-class v1, Landroid/os/PowerManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/PowerManager;

    iget-object v1, p0, Lcom/android/systemui/k4/K4Watch$Session;->this$0:Lcom/android/systemui/k4/K4Watch;

    invoke-static {v1}, Lcom/android/systemui/k4/K4Watch;->-$$Nest$fgetcontext(Lcom/android/systemui/k4/K4Watch;)Landroid/content/Context;

    move-result-object v1

    .line 336
    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/PowerManager;->isIgnoringBatteryOptimizations(Ljava/lang/String;)Z

    move-result v0

    .line 335
    invoke-static {v0}, Ljava/lang/Boolean;->toString(Z)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method synthetic lambda$apps$3$com-android-systemui-k4-K4Watch$Session()Ljava/lang/String;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 337
    iget-object v0, p0, Lcom/android/systemui/k4/K4Watch$Session;->this$0:Lcom/android/systemui/k4/K4Watch;

    invoke-static {v0}, Lcom/android/systemui/k4/K4Watch;->-$$Nest$fgetcontext(Lcom/android/systemui/k4/K4Watch;)Landroid/content/Context;

    move-result-object v0

    const-string v1, "android.permission.READ_PHONE_STATE"

    invoke-virtual {v0, v1}, Landroid/content/Context;->checkSelfPermission(Ljava/lang/String;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method synthetic lambda$listen$0$com-android-systemui-k4-K4Watch$Session(I)V
    .registers 3

    .line 219
    iget-object v0, p0, Lcom/android/systemui/k4/K4Watch$Session;->this$0:Lcom/android/systemui/k4/K4Watch;

    invoke-static {v0}, Lcom/android/systemui/k4/K4Watch;->-$$Nest$fgetcurrent(Lcom/android/systemui/k4/K4Watch;)Lcom/android/systemui/k4/K4Watch$Session;

    move-result-object v0

    if-ne v0, p0, :cond_e

    if-lez p1, :cond_e

    const/4 p1, 0x2

    invoke-virtual {p0, p1}, Lcom/android/systemui/k4/K4Watch$Session;->reason(I)V

    .line 220
    :cond_e
    return-void
.end method

.method synthetic lambda$new$0$com-android-systemui-k4-K4Watch$Session()V
    .registers 3

    .line 156
    iget-object v0, p0, Lcom/android/systemui/k4/K4Watch$Session;->this$0:Lcom/android/systemui/k4/K4Watch;

    invoke-static {v0}, Lcom/android/systemui/k4/K4Watch;->-$$Nest$fgetcurrent(Lcom/android/systemui/k4/K4Watch;)Lcom/android/systemui/k4/K4Watch$Session;

    move-result-object v0

    if-ne v0, p0, :cond_2f

    iget-boolean v0, p0, Lcom/android/systemui/k4/K4Watch$Session;->interactive:Z

    if-nez v0, :cond_d

    goto :goto_2f

    .line 158
    :cond_d
    :try_start_d
    iget-object v0, p0, Lcom/android/systemui/k4/K4Watch$Session;->this$0:Lcom/android/systemui/k4/K4Watch;

    invoke-static {v0}, Lcom/android/systemui/k4/K4Watch;->-$$Nest$fgetcontext(Lcom/android/systemui/k4/K4Watch;)Landroid/content/Context;

    move-result-object v0

    const-class v1, Landroid/os/PowerManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/PowerManager;

    invoke-virtual {v0}, Landroid/os/PowerManager;->isInteractive()Z

    move-result v0

    if-eqz v0, :cond_25

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/android/systemui/k4/K4Watch$Session;->display(Z)V
    :try_end_25
    .catch Ljava/lang/RuntimeException; {:try_start_d .. :try_end_25} :catch_26
    .catch Ljava/lang/LinkageError; {:try_start_d .. :try_end_25} :catch_26

    .line 159
    :cond_25
    goto :goto_2e

    :catch_26
    move-exception v0

    const-string v0, "display"

    const-string v1, "unknown"

    invoke-virtual {p0, v0, v1}, Lcom/android/systemui/k4/K4Watch$Session;->send(Ljava/lang/String;Ljava/lang/String;)V

    .line 160
    :goto_2e
    return-void

    .line 156
    :cond_2f
    :goto_2f
    return-void
.end method

.method synthetic lambda$open$0$com-android-systemui-k4-K4Watch$Session()V
    .registers 2

    .line 391
    iget-object v0, p0, Lcom/android/systemui/k4/K4Watch$Session;->this$0:Lcom/android/systemui/k4/K4Watch;

    invoke-static {v0}, Lcom/android/systemui/k4/K4Watch;->-$$Nest$fgetcontext(Lcom/android/systemui/k4/K4Watch;)Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    return-void
.end method

.method synthetic lambda$open$1$com-android-systemui-k4-K4Watch$Session(Landroid/content/IntentFilter;)V
    .registers 4

    .line 405
    iget-object v0, p0, Lcom/android/systemui/k4/K4Watch$Session;->this$0:Lcom/android/systemui/k4/K4Watch;

    invoke-static {v0}, Lcom/android/systemui/k4/K4Watch;->-$$Nest$fgetcontext(Lcom/android/systemui/k4/K4Watch;)Landroid/content/Context;

    move-result-object v0

    const/4 v1, 0x4

    invoke-virtual {v0, p0, p1, v1}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;

    .line 406
    return-void
.end method

.method synthetic lambda$open$2$com-android-systemui-k4-K4Watch$Session(Ljava/lang/String;Landroid/database/ContentObserver;)V
    .registers 5

    .line 413
    iget-object v0, p0, Lcom/android/systemui/k4/K4Watch$Session;->this$0:Lcom/android/systemui/k4/K4Watch;

    invoke-static {v0}, Lcom/android/systemui/k4/K4Watch;->-$$Nest$fgetcontext(Lcom/android/systemui/k4/K4Watch;)Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 414
    invoke-static {p1}, Landroid/provider/Settings$System;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    .line 413
    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1, p2}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    return-void
.end method

.method synthetic lambda$open$3$com-android-systemui-k4-K4Watch$Session(Landroid/database/ContentObserver;)V
    .registers 3

    .line 416
    iget-object v0, p0, Lcom/android/systemui/k4/K4Watch$Session;->this$0:Lcom/android/systemui/k4/K4Watch;

    invoke-static {v0}, Lcom/android/systemui/k4/K4Watch;->-$$Nest$fgetcontext(Lcom/android/systemui/k4/K4Watch;)Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/ContentResolver;->unregisterContentObserver(Landroid/database/ContentObserver;)V

    return-void
.end method

.method synthetic lambda$settings$0$com-android-systemui-k4-K4Watch$Session()Ljava/lang/String;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 300
    iget-object v0, p0, Lcom/android/systemui/k4/K4Watch$Session;->this$0:Lcom/android/systemui/k4/K4Watch;

    invoke-static {v0}, Lcom/android/systemui/k4/K4Watch;->-$$Nest$fgetcontext(Lcom/android/systemui/k4/K4Watch;)Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "font_scale"

    invoke-static {v0, v1}, Landroid/provider/Settings$System;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method synthetic lambda$settings$1$com-android-systemui-k4-K4Watch$Session()Ljava/lang/String;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 301
    iget-object v0, p0, Lcom/android/systemui/k4/K4Watch$Session;->this$0:Lcom/android/systemui/k4/K4Watch;

    invoke-static {v0}, Lcom/android/systemui/k4/K4Watch;->-$$Nest$fgetcontext(Lcom/android/systemui/k4/K4Watch;)Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "accelerometer_rotation"

    invoke-static {v0, v1}, Landroid/provider/Settings$System;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method synthetic lambda$settings$2$com-android-systemui-k4-K4Watch$Session()Ljava/lang/String;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 302
    iget-object v0, p0, Lcom/android/systemui/k4/K4Watch$Session;->this$0:Lcom/android/systemui/k4/K4Watch;

    invoke-static {v0}, Lcom/android/systemui/k4/K4Watch;->-$$Nest$fgetcontext(Lcom/android/systemui/k4/K4Watch;)Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "peak_refresh_rate"

    invoke-static {v0, v1}, Landroid/provider/Settings$System;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method synthetic lambda$watchCamera$0$com-android-systemui-k4-K4Watch$Session(Ljava/lang/String;ILjava/lang/String;Z)V
    .registers 8

    .line 367
    invoke-virtual {p0}, Lcom/android/systemui/k4/K4Watch$Session;->ready()Z

    move-result p1

    if-nez p1, :cond_7

    return-void

    .line 368
    :cond_7
    iget-object p1, p0, Lcom/android/systemui/k4/K4Watch$Session;->state:Lcom/android/systemui/k4/K4Watch$State;

    invoke-virtual {p1, p2, p3, p4}, Lcom/android/systemui/k4/K4Watch$State;->camera(ILjava/lang/String;Z)Ljava/lang/String;

    move-result-object p1

    .line 369
    const-string v0, "camera"

    const-string v1, "camera_other"

    if-ltz p2, :cond_1b

    if-eqz p3, :cond_1b

    invoke-virtual {p3}, Ljava/lang/String;->isEmpty()Z

    move-result p3

    if-eqz p3, :cond_25

    .line 370
    :cond_1b
    iget-object p3, p0, Lcom/android/systemui/k4/K4Watch$Session;->last:Ljava/util/HashMap;

    invoke-virtual {p3, v1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 371
    iget-object p3, p0, Lcom/android/systemui/k4/K4Watch$Session;->last:Ljava/util/HashMap;

    invoke-virtual {p3, v0}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 373
    :cond_25
    const-string p3, "unknown"

    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2e

    goto :goto_32

    :cond_2e
    invoke-virtual {p0, p2, p4}, Lcom/android/systemui/k4/K4Watch$Session;->otherCamera(IZ)Ljava/lang/String;

    move-result-object p3

    :goto_32
    invoke-virtual {p0, v1, p3}, Lcom/android/systemui/k4/K4Watch$Session;->emit(Ljava/lang/String;Ljava/lang/String;)V

    .line 374
    invoke-virtual {p0, v0, p1}, Lcom/android/systemui/k4/K4Watch$Session;->emit(Ljava/lang/String;Ljava/lang/String;)V

    .line 375
    return-void
.end method

.method listen()V
    .registers 5

    .line 217
    :try_start_0
    iget-object v0, p0, Lcom/android/systemui/k4/K4Watch$Session;->this$0:Lcom/android/systemui/k4/K4Watch;

    invoke-static {v0}, Lcom/android/systemui/k4/K4Watch;->-$$Nest$fgetcontext(Lcom/android/systemui/k4/K4Watch;)Landroid/content/Context;

    move-result-object v0

    const-class v1, Landroid/media/AudioManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/AudioManager;

    .line 218
    new-instance v1, Lcom/android/systemui/k4/K4Watch$Session$$ExternalSyntheticLambda13;

    invoke-direct {v1, p0}, Lcom/android/systemui/k4/K4Watch$Session$$ExternalSyntheticLambda13;-><init>(Lcom/android/systemui/k4/K4Watch$Session;)V

    .line 221
    iget-object v2, p0, Lcom/android/systemui/k4/K4Watch$Session;->this$0:Lcom/android/systemui/k4/K4Watch;

    invoke-static {v2}, Lcom/android/systemui/k4/K4Watch;->-$$Nest$fgetcontext(Lcom/android/systemui/k4/K4Watch;)Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getMainExecutor()Ljava/util/concurrent/Executor;

    move-result-object v2

    invoke-virtual {v0, v2, v1}, Landroid/media/AudioManager;->addOnModeChangedListener(Ljava/util/concurrent/Executor;Landroid/media/AudioManager$OnModeChangedListener;)V

    .line 222
    iget-object v2, p0, Lcom/android/systemui/k4/K4Watch$Session;->cleanup:Ljava/util/ArrayList;

    new-instance v3, Lcom/android/systemui/k4/K4Watch$Session$$ExternalSyntheticLambda14;

    invoke-direct {v3, v0, v1}, Lcom/android/systemui/k4/K4Watch$Session$$ExternalSyntheticLambda14;-><init>(Landroid/media/AudioManager;Landroid/media/AudioManager$OnModeChangedListener;)V

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 223
    new-instance v1, Lcom/android/systemui/k4/K4Watch$Session$1;

    invoke-direct {v1, p0, v0}, Lcom/android/systemui/k4/K4Watch$Session$1;-><init>(Lcom/android/systemui/k4/K4Watch$Session;Landroid/media/AudioManager;)V

    .line 228
    iget-object v2, p0, Lcom/android/systemui/k4/K4Watch$Session;->main:Landroid/os/Handler;

    invoke-virtual {v0, v1, v2}, Landroid/media/AudioManager;->registerAudioPlaybackCallback(Landroid/media/AudioManager$AudioPlaybackCallback;Landroid/os/Handler;)V

    .line 229
    iget-object v2, p0, Lcom/android/systemui/k4/K4Watch$Session;->cleanup:Ljava/util/ArrayList;

    new-instance v3, Lcom/android/systemui/k4/K4Watch$Session$$ExternalSyntheticLambda15;

    invoke-direct {v3, v0, v1}, Lcom/android/systemui/k4/K4Watch$Session$$ExternalSyntheticLambda15;-><init>(Landroid/media/AudioManager;Landroid/media/AudioManager$AudioPlaybackCallback;)V

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_3e
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_3e} :catch_3f
    .catch Ljava/lang/LinkageError; {:try_start_0 .. :try_end_3e} :catch_3f

    .line 234
    goto :goto_4a

    .line 230
    :catch_3f
    move-exception v0

    .line 232
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/android/systemui/k4/K4Watch$Session;->deaf:Z

    .line 233
    const-string v0, "K4Watch"

    const-string v1, "Audio observer unavailable"

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 235
    :goto_4a
    return-void
.end method

.method look()V
    .registers 5

    .line 199
    const/4 v0, 0x1

    :try_start_1
    iget-object v1, p0, Lcom/android/systemui/k4/K4Watch$Session;->this$0:Lcom/android/systemui/k4/K4Watch;

    invoke-static {v1}, Lcom/android/systemui/k4/K4Watch;->-$$Nest$fgetcontext(Lcom/android/systemui/k4/K4Watch;)Landroid/content/Context;

    move-result-object v1

    new-instance v2, Landroid/content/IntentFilter;

    const-string v3, "android.intent.action.BATTERY_CHANGED"

    invoke-direct {v2, v3}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    const/4 v3, 0x0

    invoke-virtual {v1, v3, v2}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    move-result-object v1

    const-string v2, "plugged"

    .line 200
    const/4 v3, -0x1

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v1

    .line 201
    if-lez v1, :cond_21

    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Lcom/android/systemui/k4/K4Watch$Session;->reason(I)V

    goto :goto_25

    .line 202
    :cond_21
    if-gez v1, :cond_25

    iput-boolean v0, p0, Lcom/android/systemui/k4/K4Watch$Session;->blind:Z
    :try_end_25
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_25} :catch_26
    .catch Ljava/lang/LinkageError; {:try_start_1 .. :try_end_25} :catch_26

    .line 203
    :cond_25
    :goto_25
    goto :goto_29

    :catch_26
    move-exception v1

    iput-boolean v0, p0, Lcom/android/systemui/k4/K4Watch$Session;->blind:Z

    .line 204
    :goto_29
    invoke-virtual {p0}, Lcom/android/systemui/k4/K4Watch$Session;->accessPoint()I

    move-result v1

    invoke-virtual {p0, v1}, Lcom/android/systemui/k4/K4Watch$Session;->accessPoint(I)V

    .line 206
    :try_start_30
    iget-object v1, p0, Lcom/android/systemui/k4/K4Watch$Session;->this$0:Lcom/android/systemui/k4/K4Watch;

    invoke-static {v1}, Lcom/android/systemui/k4/K4Watch;->-$$Nest$fgetcontext(Lcom/android/systemui/k4/K4Watch;)Landroid/content/Context;

    move-result-object v1

    const-class v2, Landroid/media/AudioManager;

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/media/AudioManager;

    .line 207
    invoke-virtual {v1}, Landroid/media/AudioManager;->getMode()I

    move-result v2

    .line 208
    if-lez v2, :cond_49

    const/4 v2, 0x2

    invoke-virtual {p0, v2}, Lcom/android/systemui/k4/K4Watch$Session;->reason(I)V

    goto :goto_4d

    .line 209
    :cond_49
    if-gez v2, :cond_4d

    iput-boolean v0, p0, Lcom/android/systemui/k4/K4Watch$Session;->blind:Z

    .line 210
    :cond_4d
    :goto_4d
    invoke-virtual {v1}, Landroid/media/AudioManager;->isMusicActive()Z

    move-result v1

    if-eqz v1, :cond_57

    const/4 v1, 0x3

    invoke-virtual {p0, v1}, Lcom/android/systemui/k4/K4Watch$Session;->reason(I)V
    :try_end_57
    .catch Ljava/lang/RuntimeException; {:try_start_30 .. :try_end_57} :catch_58
    .catch Ljava/lang/LinkageError; {:try_start_30 .. :try_end_57} :catch_58

    .line 211
    :cond_57
    goto :goto_5b

    :catch_58
    move-exception v1

    iput-boolean v0, p0, Lcom/android/systemui/k4/K4Watch$Session;->blind:Z

    .line 212
    :goto_5b
    return-void
.end method

.method modes()V
    .registers 8

    .line 312
    const-string v0, "unknown"

    const-string v1, "dex"

    new-instance v2, Lcom/android/systemui/k4/K4Watch$Session$$ExternalSyntheticLambda7;

    invoke-direct {v2}, Lcom/android/systemui/k4/K4Watch$Session$$ExternalSyntheticLambda7;-><init>()V

    const-string v3, "property"

    invoke-virtual {p0, v3, v2}, Lcom/android/systemui/k4/K4Watch$Session;->read(Ljava/lang/String;Lcom/android/systemui/k4/K4Watch$Read;)V

    .line 316
    :try_start_e
    iget-object v2, p0, Lcom/android/systemui/k4/K4Watch$Session;->this$0:Lcom/android/systemui/k4/K4Watch;

    invoke-static {v2}, Lcom/android/systemui/k4/K4Watch;->-$$Nest$fgetcontext(Lcom/android/systemui/k4/K4Watch;)Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v2

    .line 317
    const-class v3, Landroid/content/res/Configuration;

    const-string v4, "semDesktopModeEnabled"

    invoke-virtual {v3, v4}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v2

    .line 318
    const-class v3, Landroid/content/res/Configuration;

    const-string v4, "SEM_DESKTOP_MODE_ENABLED"

    invoke-virtual {v3, v4}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v3

    .line 319
    const-class v5, Landroid/content/res/Configuration;

    const-string v6, "SEM_DESKTOP_MODE_DISABLED"

    invoke-virtual {v5, v6}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v4

    .line 320
    if-ne v2, v3, :cond_46

    const-string v2, "active"

    goto :goto_4c

    :cond_46
    if-ne v2, v4, :cond_4b

    const-string v2, "idle"

    goto :goto_4c

    :cond_4b
    move-object v2, v0

    :goto_4c
    invoke-virtual {p0, v1, v2}, Lcom/android/systemui/k4/K4Watch$Session;->emit(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_4f
    .catch Ljava/lang/Exception; {:try_start_e .. :try_end_4f} :catch_50
    .catch Ljava/lang/LinkageError; {:try_start_e .. :try_end_4f} :catch_50

    .line 321
    goto :goto_54

    :catch_50
    move-exception v2

    invoke-virtual {p0, v1, v0}, Lcom/android/systemui/k4/K4Watch$Session;->emit(Ljava/lang/String;Ljava/lang/String;)V

    .line 322
    :goto_54
    return-void
.end method

.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 10

    .line 429
    iget-object p1, p0, Lcom/android/systemui/k4/K4Watch$Session;->this$0:Lcom/android/systemui/k4/K4Watch;

    invoke-static {p1}, Lcom/android/systemui/k4/K4Watch;->-$$Nest$fgetcurrent(Lcom/android/systemui/k4/K4Watch;)Lcom/android/systemui/k4/K4Watch$Session;

    move-result-object p1

    if-eq p1, p0, :cond_9

    return-void

    .line 430
    :cond_9
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    .line 431
    const-string v0, "android.intent.action.USER_SWITCHED"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_20

    .line 432
    iput-boolean v1, p0, Lcom/android/systemui/k4/K4Watch$Session;->switched:Z

    .line 433
    iget-boolean p1, p0, Lcom/android/systemui/k4/K4Watch$Session;->interactive:Z

    if-eqz p1, :cond_1f

    invoke-virtual {p0}, Lcom/android/systemui/k4/K4Watch$Session;->foreground()V

    .line 434
    :cond_1f
    return-void

    .line 436
    :cond_20
    const-string v0, "android.intent.action.SCREEN_OFF"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v2, "screen"

    const/4 v3, 0x0

    if-eqz v0, :cond_5b

    .line 437
    iget-boolean p1, p0, Lcom/android/systemui/k4/K4Watch$Session;->interactive:Z

    if-nez p1, :cond_30

    return-void

    .line 438
    :cond_30
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide p1

    iput-wide p1, p0, Lcom/android/systemui/k4/K4Watch$Session;->offElapsed:J

    .line 439
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide p1

    iput-wide p1, p0, Lcom/android/systemui/k4/K4Watch$Session;->offUptime:J

    .line 440
    iput v3, p0, Lcom/android/systemui/k4/K4Watch$Session;->awake:I

    .line 441
    iput-boolean v3, p0, Lcom/android/systemui/k4/K4Watch$Session;->blind:Z

    .line 442
    invoke-virtual {p0}, Lcom/android/systemui/k4/K4Watch$Session;->look()V

    .line 443
    iget-object p1, p0, Lcom/android/systemui/k4/K4Watch$Session;->main:Landroid/os/Handler;

    iget-object p2, p0, Lcom/android/systemui/k4/K4Watch$Session;->confirmDisplay:Ljava/lang/Runnable;

    invoke-virtual {p1, p2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 444
    const-string p1, "off"

    invoke-virtual {p0, v2, p1}, Lcom/android/systemui/k4/K4Watch$Session;->send(Ljava/lang/String;Ljava/lang/String;)V

    .line 445
    iget-object p1, p0, Lcom/android/systemui/k4/K4Watch$Session;->state:Lcom/android/systemui/k4/K4Watch$State;

    invoke-static {p1}, Lcom/android/systemui/k4/K4Watch$State;->-$$Nest$fgetcameras(Lcom/android/systemui/k4/K4Watch$State;)Ljava/util/HashMap;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/HashMap;->clear()V

    .line 446
    iput-boolean v3, p0, Lcom/android/systemui/k4/K4Watch$Session;->interactive:Z

    .line 447
    return-void

    .line 449
    :cond_5b
    const-string v0, "android.intent.action.SCREEN_ON"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v4, "hotspot"

    if-eqz v0, :cond_c7

    .line 450
    iget-boolean p1, p0, Lcom/android/systemui/k4/K4Watch$Session;->interactive:Z

    if-eqz p1, :cond_6a

    return-void

    .line 451
    :cond_6a
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide p1

    .line 452
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v5

    .line 453
    iput-boolean v1, p0, Lcom/android/systemui/k4/K4Watch$Session;->interactive:Z

    .line 455
    const-string v0, "on"

    invoke-virtual {p0, v2, v0}, Lcom/android/systemui/k4/K4Watch$Session;->send(Ljava/lang/String;Ljava/lang/String;)V

    .line 456
    invoke-virtual {p0}, Lcom/android/systemui/k4/K4Watch$Session;->foreground()V

    .line 457
    invoke-virtual {p0, p1, p2, v5, v6}, Lcom/android/systemui/k4/K4Watch$Session;->interval(JJ)V

    .line 458
    invoke-virtual {p0, v3}, Lcom/android/systemui/k4/K4Watch$Session;->display(Z)V

    .line 459
    iget-object p1, p0, Lcom/android/systemui/k4/K4Watch$Session;->state:Lcom/android/systemui/k4/K4Watch$State;

    iget p1, p1, Lcom/android/systemui/k4/K4Watch$State;->off:I

    if-eqz p1, :cond_99

    .line 460
    iget-object p1, p0, Lcom/android/systemui/k4/K4Watch$Session;->state:Lcom/android/systemui/k4/K4Watch$State;

    iget p1, p1, Lcom/android/systemui/k4/K4Watch$State;->off:I

    invoke-static {p1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p1

    const-string p2, "off_watch"

    invoke-virtual {p0, p2, p1}, Lcom/android/systemui/k4/K4Watch$Session;->send(Ljava/lang/String;Ljava/lang/String;)V

    .line 461
    iget-object p1, p0, Lcom/android/systemui/k4/K4Watch$Session;->state:Lcom/android/systemui/k4/K4Watch$State;

    iput v3, p1, Lcom/android/systemui/k4/K4Watch$State;->off:I

    .line 463
    :cond_99
    iget-object p1, p0, Lcom/android/systemui/k4/K4Watch$Session;->state:Lcom/android/systemui/k4/K4Watch$State;

    invoke-static {p1}, Lcom/android/systemui/k4/K4Watch$State;->-$$Nest$fgetcameras(Lcom/android/systemui/k4/K4Watch$State;)Ljava/util/HashMap;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/HashMap;->clear()V

    .line 464
    iget-object p1, p0, Lcom/android/systemui/k4/K4Watch$Session;->last:Ljava/util/HashMap;

    const-string p2, "camera_other"

    invoke-virtual {p1, p2}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 465
    iget-object p1, p0, Lcom/android/systemui/k4/K4Watch$Session;->last:Ljava/util/HashMap;

    const-string v0, "camera"

    invoke-virtual {p1, v0}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 466
    const-string p1, "unknown"

    invoke-virtual {p0, p2, p1}, Lcom/android/systemui/k4/K4Watch$Session;->emit(Ljava/lang/String;Ljava/lang/String;)V

    .line 467
    invoke-virtual {p0, v0, p1}, Lcom/android/systemui/k4/K4Watch$Session;->emit(Ljava/lang/String;Ljava/lang/String;)V

    .line 468
    invoke-virtual {p0}, Lcom/android/systemui/k4/K4Watch$Session;->accessPoint()I

    move-result p1

    invoke-static {p1}, Lcom/android/systemui/k4/K4Watch$State;->hotspot(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v4, p1}, Lcom/android/systemui/k4/K4Watch$Session;->emit(Ljava/lang/String;Ljava/lang/String;)V

    .line 469
    invoke-virtual {p0}, Lcom/android/systemui/k4/K4Watch$Session;->sample()V

    .line 470
    return-void

    .line 472
    :cond_c7
    const-string v0, "android.intent.action.ACTION_POWER_CONNECTED"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_d3

    .line 473
    invoke-virtual {p0, v3}, Lcom/android/systemui/k4/K4Watch$Session;->reason(I)V

    .line 474
    return-void

    .line 476
    :cond_d3
    const-string v0, "android.net.wifi.WIFI_AP_STATE_CHANGED"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, -0x1

    const-string v5, "wifi_state"

    if-eqz v1, :cond_ea

    iget-boolean v1, p0, Lcom/android/systemui/k4/K4Watch$Session;->interactive:Z

    if-nez v1, :cond_ea

    .line 477
    invoke-virtual {p2, v5, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/android/systemui/k4/K4Watch$Session;->accessPoint(I)V

    .line 478
    return-void

    .line 480
    :cond_ea
    invoke-virtual {p0}, Lcom/android/systemui/k4/K4Watch$Session;->ready()Z

    move-result v1

    if-nez v1, :cond_f1

    return-void

    .line 481
    :cond_f1
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_106

    .line 482
    invoke-virtual {p2, v5, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    invoke-static {p1}, Lcom/android/systemui/k4/K4Watch$State;->hotspot(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v4, p1}, Lcom/android/systemui/k4/K4Watch$Session;->emit(Ljava/lang/String;Ljava/lang/String;)V

    .line 483
    invoke-virtual {p0}, Lcom/android/systemui/k4/K4Watch$Session;->modes()V

    .line 484
    return-void

    .line 486
    :cond_106
    const-string v0, "android.intent.action.CONFIGURATION_CHANGED"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_115

    .line 487
    invoke-virtual {p0}, Lcom/android/systemui/k4/K4Watch$Session;->modes()V

    .line 488
    invoke-virtual {p0}, Lcom/android/systemui/k4/K4Watch$Session;->settings()V

    .line 489
    return-void

    .line 491
    :cond_115
    const-string v0, "android.intent.extra.REPLACING"

    invoke-virtual {p2, v0, v3}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result p2

    .line 492
    const-string v0, "update"

    if-eqz p2, :cond_12d

    const-string v1, "android.intent.action.PACKAGE_REMOVED"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_12d

    .line 493
    const-string p1, "begin"

    invoke-virtual {p0, v0, p1}, Lcom/android/systemui/k4/K4Watch$Session;->send(Ljava/lang/String;Ljava/lang/String;)V

    .line 494
    return-void

    .line 496
    :cond_12d
    invoke-virtual {p0}, Lcom/android/systemui/k4/K4Watch$Session;->apps()V

    .line 497
    invoke-virtual {p0}, Lcom/android/systemui/k4/K4Watch$Session;->modes()V

    .line 498
    if-eqz p2, :cond_142

    const-string p2, "android.intent.action.PACKAGE_ADDED"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_142

    const-string p1, "end"

    invoke-virtual {p0, v0, p1}, Lcom/android/systemui/k4/K4Watch$Session;->send(Ljava/lang/String;Ljava/lang/String;)V

    .line 499
    :cond_142
    return-void
.end method

.method open()V
    .registers 12

    .line 382
    const-string v1, "unknown"

    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 383
    const-string v9, "android.intent.action.ACTION_POWER_CONNECTED"

    const-string v10, "android.net.wifi.WIFI_AP_STATE_CHANGED"

    const-string v2, "android.intent.action.SCREEN_ON"

    const-string v3, "android.intent.action.SCREEN_OFF"

    const-string v4, "android.intent.action.USER_SWITCHED"

    const-string v5, "android.intent.action.CONFIGURATION_CHANGED"

    const-string v6, "android.intent.action.ACTION_PREFERRED_ACTIVITY_CHANGED"

    const-string v7, "android.os.action.POWER_SAVE_WHITELIST_CHANGED"

    const-string v8, "android.telecom.action.DEFAULT_DIALER_CHANGED"

    filled-new-array/range {v2 .. v10}, [Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    move v4, v3

    :goto_1f
    const/16 v5, 0x9

    if-ge v4, v5, :cond_2b

    aget-object v5, v2, v4

    .line 388
    invoke-virtual {v0, v5}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 383
    add-int/lit8 v4, v4, 0x1

    goto :goto_1f

    .line 390
    :cond_2b
    :try_start_2b
    iget-object v2, p0, Lcom/android/systemui/k4/K4Watch$Session;->this$0:Lcom/android/systemui/k4/K4Watch;

    invoke-static {v2}, Lcom/android/systemui/k4/K4Watch;->-$$Nest$fgetcontext(Lcom/android/systemui/k4/K4Watch;)Landroid/content/Context;

    move-result-object v2

    const/4 v4, 0x4

    invoke-virtual {v2, p0, v0, v4}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;

    .line 391
    iget-object v0, p0, Lcom/android/systemui/k4/K4Watch$Session;->cleanup:Ljava/util/ArrayList;

    new-instance v2, Lcom/android/systemui/k4/K4Watch$Session$$ExternalSyntheticLambda8;

    invoke-direct {v2, p0}, Lcom/android/systemui/k4/K4Watch$Session$$ExternalSyntheticLambda8;-><init>(Lcom/android/systemui/k4/K4Watch$Session;)V

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 392
    iget-object v0, p0, Lcom/android/systemui/k4/K4Watch$Session;->this$0:Lcom/android/systemui/k4/K4Watch;

    invoke-static {v0}, Lcom/android/systemui/k4/K4Watch;->-$$Nest$fgetcontext(Lcom/android/systemui/k4/K4Watch;)Landroid/content/Context;

    move-result-object v0

    const-class v2, Landroid/os/PowerManager;

    invoke-virtual {v0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/PowerManager;

    invoke-virtual {v0}, Landroid/os/PowerManager;->isInteractive()Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/systemui/k4/K4Watch$Session;->interactive:Z
    :try_end_53
    .catch Ljava/lang/RuntimeException; {:try_start_2b .. :try_end_53} :catch_c6
    .catch Ljava/lang/LinkageError; {:try_start_2b .. :try_end_53} :catch_c6

    .line 400
    nop

    .line 401
    new-instance v0, Landroid/content/IntentFilter;

    const-string v2, "android.intent.action.PACKAGE_REMOVED"

    invoke-direct {v0, v2}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 402
    const-string v2, "android.intent.action.PACKAGE_ADDED"

    invoke-virtual {v0, v2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 403
    const-string v2, "package"

    invoke-virtual {v0, v2}, Landroid/content/IntentFilter;->addDataScheme(Ljava/lang/String;)V

    .line 404
    new-instance v2, Lcom/android/systemui/k4/K4Watch$Session$$ExternalSyntheticLambda9;

    invoke-direct {v2, p0, v0}, Lcom/android/systemui/k4/K4Watch$Session$$ExternalSyntheticLambda9;-><init>(Lcom/android/systemui/k4/K4Watch$Session;Landroid/content/IntentFilter;)V

    invoke-virtual {p0, v2}, Lcom/android/systemui/k4/K4Watch$Session;->attempt(Ljava/lang/Runnable;)V

    .line 407
    new-instance v0, Lcom/android/systemui/k4/K4Watch$Session$2;

    iget-object v2, p0, Lcom/android/systemui/k4/K4Watch$Session;->main:Landroid/os/Handler;

    invoke-direct {v0, p0, v2}, Lcom/android/systemui/k4/K4Watch$Session$2;-><init>(Lcom/android/systemui/k4/K4Watch$Session;Landroid/os/Handler;)V

    .line 412
    const-string v2, "peak_refresh_rate"

    const-string v5, "auto_adjust_touch"

    const-string v6, "font_scale"

    const-string v7, "accelerometer_rotation"

    filled-new-array {v6, v7, v2, v5}, [Ljava/lang/String;

    move-result-object v2

    :goto_80
    if-ge v3, v4, :cond_8f

    aget-object v5, v2, v3

    .line 413
    new-instance v6, Lcom/android/systemui/k4/K4Watch$Session$$ExternalSyntheticLambda10;

    invoke-direct {v6, p0, v5, v0}, Lcom/android/systemui/k4/K4Watch$Session$$ExternalSyntheticLambda10;-><init>(Lcom/android/systemui/k4/K4Watch$Session;Ljava/lang/String;Landroid/database/ContentObserver;)V

    invoke-virtual {p0, v6}, Lcom/android/systemui/k4/K4Watch$Session;->attempt(Ljava/lang/Runnable;)V

    .line 412
    add-int/lit8 v3, v3, 0x1

    goto :goto_80

    .line 416
    :cond_8f
    iget-object v2, p0, Lcom/android/systemui/k4/K4Watch$Session;->cleanup:Ljava/util/ArrayList;

    new-instance v3, Lcom/android/systemui/k4/K4Watch$Session$$ExternalSyntheticLambda11;

    invoke-direct {v3, p0, v0}, Lcom/android/systemui/k4/K4Watch$Session$$ExternalSyntheticLambda11;-><init>(Lcom/android/systemui/k4/K4Watch$Session;Landroid/database/ContentObserver;)V

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 417
    new-instance v0, Lcom/android/systemui/k4/K4Watch$Session$$ExternalSyntheticLambda12;

    invoke-direct {v0, p0}, Lcom/android/systemui/k4/K4Watch$Session$$ExternalSyntheticLambda12;-><init>(Lcom/android/systemui/k4/K4Watch$Session;)V

    invoke-virtual {p0, v0}, Lcom/android/systemui/k4/K4Watch$Session;->attempt(Ljava/lang/Runnable;)V

    .line 418
    invoke-virtual {p0}, Lcom/android/systemui/k4/K4Watch$Session;->listen()V

    .line 419
    iget-boolean v0, p0, Lcom/android/systemui/k4/K4Watch$Session;->interactive:Z

    if-eqz v0, :cond_c5

    .line 420
    invoke-virtual {p0}, Lcom/android/systemui/k4/K4Watch$Session;->foreground()V

    .line 421
    const-string v0, "camera_other"

    invoke-virtual {p0, v0, v1}, Lcom/android/systemui/k4/K4Watch$Session;->emit(Ljava/lang/String;Ljava/lang/String;)V

    .line 422
    invoke-virtual {p0}, Lcom/android/systemui/k4/K4Watch$Session;->accessPoint()I

    move-result v0

    invoke-static {v0}, Lcom/android/systemui/k4/K4Watch$State;->hotspot(I)Ljava/lang/String;

    move-result-object v0

    const-string v2, "hotspot"

    invoke-virtual {p0, v2, v0}, Lcom/android/systemui/k4/K4Watch$Session;->emit(Ljava/lang/String;Ljava/lang/String;)V

    .line 423
    const-string v0, "camera"

    invoke-virtual {p0, v0, v1}, Lcom/android/systemui/k4/K4Watch$Session;->emit(Ljava/lang/String;Ljava/lang/String;)V

    .line 424
    invoke-virtual {p0}, Lcom/android/systemui/k4/K4Watch$Session;->sample()V

    .line 426
    :cond_c5
    return-void

    .line 393
    :catch_c6
    move-exception v0

    .line 395
    const-string v0, "Screen observer unavailable"

    const-string v2, "K4Watch"

    invoke-static {v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 396
    :try_start_ce
    iget-object v0, p0, Lcom/android/systemui/k4/K4Watch$Session;->this$0:Lcom/android/systemui/k4/K4Watch;

    invoke-static {v0}, Lcom/android/systemui/k4/K4Watch;->-$$Nest$fgetsink(Lcom/android/systemui/k4/K4Watch;)Lcom/android/systemui/k4/K4Network$Sink;

    move-result-object v0

    const-string v3, "watch"

    invoke-interface {v0, v3, v1}, Lcom/android/systemui/k4/K4Network$Sink;->event(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_d9
    .catch Ljava/lang/RuntimeException; {:try_start_ce .. :try_end_d9} :catch_da

    .line 397
    goto :goto_e0

    :catch_da
    move-exception v0

    const-string v0, "Delivery failed"

    invoke-static {v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 398
    :goto_e0
    invoke-virtual {p0}, Lcom/android/systemui/k4/K4Watch$Session;->close()V

    .line 399
    return-void
.end method

.method otherCamera(IZ)Ljava/lang/String;
    .registers 8

    .line 140
    const-string v0, "unknown"

    :try_start_2
    invoke-static {}, Landroid/os/Process;->myUserHandle()Landroid/os/UserHandle;

    move-result-object v1

    .line 141
    iget-object v2, p0, Lcom/android/systemui/k4/K4Watch$Session;->state:Lcom/android/systemui/k4/K4Watch$State;

    invoke-static {v2}, Lcom/android/systemui/k4/K4Watch$State;->-$$Nest$fgetcameras(Lcom/android/systemui/k4/K4Watch$State;)Ljava/util/HashMap;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_14
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3
    :try_end_18
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_18} :catch_53
    .catch Ljava/lang/LinkageError; {:try_start_2 .. :try_end_18} :catch_53

    const-string v4, "active"

    if-eqz v3, :cond_35

    :try_start_1c
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    .line 142
    if-gez v3, :cond_29

    return-object v0

    .line 143
    :cond_29
    invoke-static {v3}, Landroid/os/UserHandle;->getUserHandleForUid(I)Landroid/os/UserHandle;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/os/UserHandle;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_34

    return-object v4

    .line 144
    :cond_34
    goto :goto_14

    .line 145
    :cond_35
    if-nez p2, :cond_52

    iget-object p2, p0, Lcom/android/systemui/k4/K4Watch$Session;->last:Ljava/util/HashMap;

    const-string v2, "camera_other"

    invoke-virtual {p2, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {v4, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_52

    .line 146
    invoke-static {p1}, Landroid/os/UserHandle;->getUserHandleForUid(I)Landroid/os/UserHandle;

    move-result-object p1

    invoke-virtual {v1, p1}, Landroid/os/UserHandle;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_52

    .line 147
    const-string p1, "observed_end"
    :try_end_51
    .catch Ljava/lang/RuntimeException; {:try_start_1c .. :try_end_51} :catch_53
    .catch Ljava/lang/LinkageError; {:try_start_1c .. :try_end_51} :catch_53

    return-object p1

    .line 148
    :cond_52
    return-object v0

    .line 149
    :catch_53
    move-exception p1

    .line 150
    return-object v0
.end method

.method read(Ljava/lang/String;Lcom/android/systemui/k4/K4Watch$Read;)V
    .registers 4

    .line 294
    :try_start_0
    invoke-interface {p2}, Lcom/android/systemui/k4/K4Watch$Read;->get()Ljava/lang/String;

    move-result-object p2
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_4} :catch_5
    .catch Ljava/lang/LinkageError; {:try_start_0 .. :try_end_4} :catch_5

    .line 295
    goto :goto_7

    :catch_5
    move-exception p2

    const/4 p2, 0x0

    .line 296
    :goto_7
    iget-object v0, p0, Lcom/android/systemui/k4/K4Watch$Session;->state:Lcom/android/systemui/k4/K4Watch$State;

    invoke-virtual {v0, p1, p2}, Lcom/android/systemui/k4/K4Watch$State;->relative(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lcom/android/systemui/k4/K4Watch$Session;->emit(Ljava/lang/String;Ljava/lang/String;)V

    .line 297
    return-void
.end method

.method ready()Z
    .registers 3

    .line 286
    iget-object v0, p0, Lcom/android/systemui/k4/K4Watch$Session;->this$0:Lcom/android/systemui/k4/K4Watch;

    invoke-static {v0}, Lcom/android/systemui/k4/K4Watch;->-$$Nest$fgetcurrent(Lcom/android/systemui/k4/K4Watch;)Lcom/android/systemui/k4/K4Watch$Session;

    move-result-object v0

    const/4 v1, 0x0

    if-eq v0, p0, :cond_a

    return v1

    .line 287
    :cond_a
    iget-boolean v0, p0, Lcom/android/systemui/k4/K4Watch$Session;->interactive:Z

    if-eqz v0, :cond_10

    const/4 v0, 0x1

    return v0

    .line 288
    :cond_10
    iget-object v0, p0, Lcom/android/systemui/k4/K4Watch$Session;->state:Lcom/android/systemui/k4/K4Watch$State;

    invoke-virtual {v0}, Lcom/android/systemui/k4/K4Watch$State;->count()V

    .line 289
    return v1
.end method

.method reason(I)V
    .registers 6

    .line 182
    iget-wide v0, p0, Lcom/android/systemui/k4/K4Watch$Session;->offElapsed:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-ltz v0, :cond_10

    iget v0, p0, Lcom/android/systemui/k4/K4Watch$Session;->awake:I

    const/4 v1, 0x1

    shl-int p1, v1, p1

    or-int/2addr p1, v0

    iput p1, p0, Lcom/android/systemui/k4/K4Watch$Session;->awake:I

    :cond_10
    return-void
.end method

.method sample()V
    .registers 3

    .line 353
    iget-boolean v0, p0, Lcom/android/systemui/k4/K4Watch$Session;->failed:Z

    if-eqz v0, :cond_b

    const-string v0, "watch"

    const-string v1, "unknown"

    invoke-virtual {p0, v0, v1}, Lcom/android/systemui/k4/K4Watch$Session;->emit(Ljava/lang/String;Ljava/lang/String;)V

    .line 354
    :cond_b
    invoke-virtual {p0}, Lcom/android/systemui/k4/K4Watch$Session;->settings()V

    .line 355
    invoke-virtual {p0}, Lcom/android/systemui/k4/K4Watch$Session;->modes()V

    .line 356
    invoke-virtual {p0}, Lcom/android/systemui/k4/K4Watch$Session;->apps()V

    .line 357
    return-void
.end method

.method send(Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    .line 268
    iget-object v0, p0, Lcom/android/systemui/k4/K4Watch$Session;->this$0:Lcom/android/systemui/k4/K4Watch;

    invoke-static {v0}, Lcom/android/systemui/k4/K4Watch;->-$$Nest$fgetcurrent(Lcom/android/systemui/k4/K4Watch;)Lcom/android/systemui/k4/K4Watch$Session;

    move-result-object v0

    if-ne v0, p0, :cond_20

    iget-boolean v0, p0, Lcom/android/systemui/k4/K4Watch$Session;->interactive:Z

    if-nez v0, :cond_d

    goto :goto_20

    .line 269
    :cond_d
    :try_start_d
    iget-object v0, p0, Lcom/android/systemui/k4/K4Watch$Session;->this$0:Lcom/android/systemui/k4/K4Watch;

    invoke-static {v0}, Lcom/android/systemui/k4/K4Watch;->-$$Nest$fgetsink(Lcom/android/systemui/k4/K4Watch;)Lcom/android/systemui/k4/K4Network$Sink;

    move-result-object v0

    invoke-interface {v0, p1, p2}, Lcom/android/systemui/k4/K4Network$Sink;->event(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_16
    .catch Ljava/lang/RuntimeException; {:try_start_d .. :try_end_16} :catch_17

    .line 270
    goto :goto_1f

    :catch_17
    move-exception p1

    const-string p1, "K4Watch"

    const-string p2, "Delivery failed"

    invoke-static {p1, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 271
    :goto_1f
    return-void

    .line 268
    :cond_20
    :goto_20
    return-void
.end method

.method settings()V
    .registers 5

    .line 300
    const-string v0, "unknown"

    const-string v1, "touch_sensitivity"

    new-instance v2, Lcom/android/systemui/k4/K4Watch$Session$$ExternalSyntheticLambda16;

    invoke-direct {v2, p0}, Lcom/android/systemui/k4/K4Watch$Session$$ExternalSyntheticLambda16;-><init>(Lcom/android/systemui/k4/K4Watch$Session;)V

    const-string v3, "font_scale"

    invoke-virtual {p0, v3, v2}, Lcom/android/systemui/k4/K4Watch$Session;->read(Ljava/lang/String;Lcom/android/systemui/k4/K4Watch$Read;)V

    .line 301
    new-instance v2, Lcom/android/systemui/k4/K4Watch$Session$$ExternalSyntheticLambda17;

    invoke-direct {v2, p0}, Lcom/android/systemui/k4/K4Watch$Session$$ExternalSyntheticLambda17;-><init>(Lcom/android/systemui/k4/K4Watch$Session;)V

    const-string v3, "rotation"

    invoke-virtual {p0, v3, v2}, Lcom/android/systemui/k4/K4Watch$Session;->read(Ljava/lang/String;Lcom/android/systemui/k4/K4Watch$Read;)V

    .line 302
    new-instance v2, Lcom/android/systemui/k4/K4Watch$Session$$ExternalSyntheticLambda18;

    invoke-direct {v2, p0}, Lcom/android/systemui/k4/K4Watch$Session$$ExternalSyntheticLambda18;-><init>(Lcom/android/systemui/k4/K4Watch$Session;)V

    const-string v3, "tuning"

    invoke-virtual {p0, v3, v2}, Lcom/android/systemui/k4/K4Watch$Session;->read(Ljava/lang/String;Lcom/android/systemui/k4/K4Watch$Read;)V

    .line 305
    :try_start_22
    iget-object v2, p0, Lcom/android/systemui/k4/K4Watch$Session;->this$0:Lcom/android/systemui/k4/K4Watch;

    invoke-static {v2}, Lcom/android/systemui/k4/K4Watch;->-$$Nest$fgetcontext(Lcom/android/systemui/k4/K4Watch;)Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    const-string v3, "auto_adjust_touch"

    invoke-static {v2, v3}, Landroid/provider/Settings$System;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 306
    const-string v3, "1"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3d

    const-string v2, "on"

    goto :goto_4c

    .line 307
    :cond_3d
    if-eqz v2, :cond_4a

    const-string v3, "0"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_48

    goto :goto_4a

    :cond_48
    move-object v2, v0

    goto :goto_4c

    :cond_4a
    :goto_4a
    const-string v2, "off"

    .line 306
    :goto_4c
    invoke-virtual {p0, v1, v2}, Lcom/android/systemui/k4/K4Watch$Session;->emit(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_4f
    .catch Ljava/lang/RuntimeException; {:try_start_22 .. :try_end_4f} :catch_50
    .catch Ljava/lang/LinkageError; {:try_start_22 .. :try_end_4f} :catch_50

    .line 308
    goto :goto_54

    :catch_50
    move-exception v2

    invoke-virtual {p0, v1, v0}, Lcom/android/systemui/k4/K4Watch$Session;->emit(Ljava/lang/String;Ljava/lang/String;)V

    .line 309
    :goto_54
    return-void
.end method

.method watchCamera()V
    .registers 5

    .line 360
    iget-object v0, p0, Lcom/android/systemui/k4/K4Watch$Session;->this$0:Lcom/android/systemui/k4/K4Watch;

    invoke-static {v0}, Lcom/android/systemui/k4/K4Watch;->-$$Nest$fgetcontext(Lcom/android/systemui/k4/K4Watch;)Landroid/content/Context;

    move-result-object v0

    const-string v1, "android.permission.WATCH_APPOPS"

    invoke-virtual {v0, v1}, Landroid/content/Context;->checkSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_12

    .line 362
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/android/systemui/k4/K4Watch$Session;->failed:Z

    .line 363
    return-void

    .line 365
    :cond_12
    iget-object v0, p0, Lcom/android/systemui/k4/K4Watch$Session;->this$0:Lcom/android/systemui/k4/K4Watch;

    invoke-static {v0}, Lcom/android/systemui/k4/K4Watch;->-$$Nest$fgetcontext(Lcom/android/systemui/k4/K4Watch;)Landroid/content/Context;

    move-result-object v0

    const-class v1, Landroid/app/AppOpsManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/AppOpsManager;

    .line 366
    new-instance v1, Lcom/android/systemui/k4/K4Watch$Session$$ExternalSyntheticLambda5;

    invoke-direct {v1, p0}, Lcom/android/systemui/k4/K4Watch$Session$$ExternalSyntheticLambda5;-><init>(Lcom/android/systemui/k4/K4Watch$Session;)V

    .line 376
    const-string v2, "android:camera"

    filled-new-array {v2}, [Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/android/systemui/k4/K4Watch$Session;->this$0:Lcom/android/systemui/k4/K4Watch;

    invoke-static {v3}, Lcom/android/systemui/k4/K4Watch;->-$$Nest$fgetcontext(Lcom/android/systemui/k4/K4Watch;)Landroid/content/Context;

    move-result-object v3

    .line 377
    invoke-virtual {v3}, Landroid/content/Context;->getMainExecutor()Ljava/util/concurrent/Executor;

    move-result-object v3

    .line 376
    invoke-virtual {v0, v2, v3, v1}, Landroid/app/AppOpsManager;->startWatchingActive([Ljava/lang/String;Ljava/util/concurrent/Executor;Landroid/app/AppOpsManager$OnOpActiveChangedListener;)V

    .line 378
    iget-object v2, p0, Lcom/android/systemui/k4/K4Watch$Session;->cleanup:Ljava/util/ArrayList;

    new-instance v3, Lcom/android/systemui/k4/K4Watch$Session$$ExternalSyntheticLambda6;

    invoke-direct {v3, v0, v1}, Lcom/android/systemui/k4/K4Watch$Session$$ExternalSyntheticLambda6;-><init>(Landroid/app/AppOpsManager;Landroid/app/AppOpsManager$OnOpActiveChangedListener;)V

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 379
    return-void
.end method
