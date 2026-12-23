.class final Lcom/samsung/android/wallpaper/live/homeclock/EngineState;
.super Ljava/lang/Object;
.source "EngineState.java"


# instance fields
.field private final context:Landroid/content/Context;

.field private deferrals:I

.field private editorPending:Z

.field private final engine:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lf3/a;",
            ">;"
        }
    .end annotation
.end field

.field private lastSkip:Ljava/lang/String;

.field private lastSkipAt:J

.field private final main:Landroid/os/Handler;

.field private final reload:Ljava/lang/Runnable;

.field private reloadOn:Z

.field private reloadPending:Z

.field private final reloadReceiver:Landroid/content/BroadcastReceiver;

.field private final tickReceiver:Landroid/content/BroadcastReceiver;

.field private tickerOn:Z

.field private visible:Z


# direct methods
.method static bridge synthetic -$$Nest$fgetdeferrals(Lcom/samsung/android/wallpaper/live/homeclock/EngineState;)I
    .registers 1

    iget p0, p0, Lcom/samsung/android/wallpaper/live/homeclock/EngineState;->deferrals:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgeteditorPending(Lcom/samsung/android/wallpaper/live/homeclock/EngineState;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/samsung/android/wallpaper/live/homeclock/EngineState;->editorPending:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetengine(Lcom/samsung/android/wallpaper/live/homeclock/EngineState;)Ljava/lang/ref/WeakReference;
    .registers 1

    iget-object p0, p0, Lcom/samsung/android/wallpaper/live/homeclock/EngineState;->engine:Ljava/lang/ref/WeakReference;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmain(Lcom/samsung/android/wallpaper/live/homeclock/EngineState;)Landroid/os/Handler;
    .registers 1

    iget-object p0, p0, Lcom/samsung/android/wallpaper/live/homeclock/EngineState;->main:Landroid/os/Handler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetreload(Lcom/samsung/android/wallpaper/live/homeclock/EngineState;)Ljava/lang/Runnable;
    .registers 1

    iget-object p0, p0, Lcom/samsung/android/wallpaper/live/homeclock/EngineState;->reload:Ljava/lang/Runnable;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetvisible(Lcom/samsung/android/wallpaper/live/homeclock/EngineState;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/samsung/android/wallpaper/live/homeclock/EngineState;->visible:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fputdeferrals(Lcom/samsung/android/wallpaper/live/homeclock/EngineState;I)V
    .registers 2

    iput p1, p0, Lcom/samsung/android/wallpaper/live/homeclock/EngineState;->deferrals:I

    return-void
.end method

.method static bridge synthetic -$$Nest$fputeditorPending(Lcom/samsung/android/wallpaper/live/homeclock/EngineState;Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/samsung/android/wallpaper/live/homeclock/EngineState;->editorPending:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputreloadPending(Lcom/samsung/android/wallpaper/live/homeclock/EngineState;Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/samsung/android/wallpaper/live/homeclock/EngineState;->reloadPending:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$mcheck(Lcom/samsung/android/wallpaper/live/homeclock/EngineState;Lf3/a;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/samsung/android/wallpaper/live/homeclock/EngineState;->check(Lf3/a;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$minteractive(Lcom/samsung/android/wallpaper/live/homeclock/EngineState;)Z
    .registers 1

    invoke-direct {p0}, Lcom/samsung/android/wallpaper/live/homeclock/EngineState;->interactive()Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mretryWeather(Lcom/samsung/android/wallpaper/live/homeclock/EngineState;Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/samsung/android/wallpaper/live/homeclock/EngineState;->retryWeather(Ljava/lang/String;)V

    return-void
.end method

.method constructor <init>(Lf3/a;)V
    .registers 4

    .line 179
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 37
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/samsung/android/wallpaper/live/homeclock/EngineState;->main:Landroid/os/Handler;

    .line 48
    new-instance v0, Lcom/samsung/android/wallpaper/live/homeclock/EngineState$1;

    invoke-direct {v0, p0}, Lcom/samsung/android/wallpaper/live/homeclock/EngineState$1;-><init>(Lcom/samsung/android/wallpaper/live/homeclock/EngineState;)V

    iput-object v0, p0, Lcom/samsung/android/wallpaper/live/homeclock/EngineState;->reload:Ljava/lang/Runnable;

    .line 153
    new-instance v0, Lcom/samsung/android/wallpaper/live/homeclock/EngineState$2;

    invoke-direct {v0, p0}, Lcom/samsung/android/wallpaper/live/homeclock/EngineState$2;-><init>(Lcom/samsung/android/wallpaper/live/homeclock/EngineState;)V

    iput-object v0, p0, Lcom/samsung/android/wallpaper/live/homeclock/EngineState;->reloadReceiver:Landroid/content/BroadcastReceiver;

    .line 171
    new-instance v0, Lcom/samsung/android/wallpaper/live/homeclock/EngineState$3;

    invoke-direct {v0, p0}, Lcom/samsung/android/wallpaper/live/homeclock/EngineState$3;-><init>(Lcom/samsung/android/wallpaper/live/homeclock/EngineState;)V

    iput-object v0, p0, Lcom/samsung/android/wallpaper/live/homeclock/EngineState;->tickReceiver:Landroid/content/BroadcastReceiver;

    .line 180
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/samsung/android/wallpaper/live/homeclock/EngineState;->engine:Ljava/lang/ref/WeakReference;

    .line 181
    invoke-virtual {p1}, Lf3/a;->getAppContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/samsung/android/wallpaper/live/homeclock/EngineState;->context:Landroid/content/Context;

    .line 182
    return-void
.end method

.method private check(Lf3/a;)V
    .registers 11

    .line 101
    invoke-virtual {p1}, Lf3/a;->getWhich()I

    move-result v0

    .line 102
    iget-object v1, p0, Lcom/samsung/android/wallpaper/live/homeclock/EngineState;->context:Landroid/content/Context;

    invoke-static {v1}, Lcom/samsung/android/wallpaper/live/homeclock/HomeDepthClock;->enabled(Landroid/content/Context;)Z

    move-result v1

    .line 103
    invoke-static {}, Lcom/samsung/android/wallpaper/live/homeclock/HomeDepthClock;->sharedEnabled()Z

    move-result v2

    .line 104
    and-int/lit8 v3, v0, 0x1

    if-nez v3, :cond_16

    .line 108
    invoke-direct {p0, v0, v1, v2}, Lcom/samsung/android/wallpaper/live/homeclock/EngineState;->logNothingToDo(IZZ)V

    .line 109
    return-void

    .line 111
    :cond_16
    iget-object v3, p1, Lf3/a;->g:Lh3/a;

    .line 114
    const/4 v4, 0x0

    const/4 v5, 0x1

    if-eqz v1, :cond_31

    and-int/lit8 v6, v0, 0x3

    if-eq v6, v5, :cond_2f

    if-eqz v2, :cond_31

    const/4 v7, 0x3

    if-ne v6, v7, :cond_31

    if-eqz v3, :cond_31

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v6

    const-class v7, Lh3/b;

    if-ne v6, v7, :cond_31

    :cond_2f
    move v6, v5

    goto :goto_32

    :cond_31
    move v6, v4

    .line 115
    :goto_32
    invoke-static {p1}, Lcom/samsung/android/wallpaper/live/homeclock/HomeDepthClock;->clockOf(Lf3/a;)Lcom/samsung/android/wallpaper/live/homeclock/DepthClock;

    move-result-object v7

    if-nez v7, :cond_3c

    instance-of v7, v3, Lcom/samsung/android/wallpaper/live/homeclock/HomeClockPresenter;

    if-eqz v7, :cond_3d

    :cond_3c
    move v4, v5

    .line 116
    :cond_3d
    const/4 v5, 0x0

    if-eqz v4, :cond_47

    if-eqz v3, :cond_47

    invoke-static {v3}, Lcom/samsung/android/wallpaper/live/homeclock/HomeDepthClock;->builtFrom(Lh3/a;)Ljava/lang/String;

    move-result-object v3

    goto :goto_48

    :cond_47
    move-object v3, v5

    .line 117
    :goto_48
    if-eqz v6, :cond_52

    if-eqz v4, :cond_52

    iget-object v5, p0, Lcom/samsung/android/wallpaper/live/homeclock/EngineState;->context:Landroid/content/Context;

    invoke-static {v5}, Lcom/samsung/android/wallpaper/live/homeclock/HomeDepthClock;->fingerprint(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v5

    .line 118
    :cond_52
    sget-object v7, Lcom/samsung/android/wallpaper/live/homeclock/EngineState$4;->$SwitchMap$com$samsung$android$wallpaper$live$homeclock$ReloadPolicy$Action:[I

    invoke-static {v6, v4, v3, v5}, Lcom/samsung/android/wallpaper/live/homeclock/ReloadPolicy;->decide(ZZLjava/lang/String;Ljava/lang/String;)Lcom/samsung/android/wallpaper/live/homeclock/ReloadPolicy$Action;

    move-result-object v5

    invoke-virtual {v5}, Lcom/samsung/android/wallpaper/live/homeclock/ReloadPolicy$Action;->ordinal()I

    move-result v5

    aget v5, v7, v5

    const-string v7, "reload (which="

    const-string v8, "SecHomeClock"

    packed-switch v5, :pswitch_data_dc

    .line 126
    nop

    .line 127
    if-eqz v6, :cond_a4

    if-eqz v4, :cond_a4

    if-nez v3, :cond_8e

    const-string v1, "build settings unknown"

    goto :goto_90

    .line 123
    :pswitch_6f
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "): clock already built from the current settings, no rebuild"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v8, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 124
    return-void

    .line 120
    :pswitch_8a
    invoke-direct {p0, v0, v1, v2}, Lcom/samsung/android/wallpaper/live/homeclock/EngineState;->logNothingToDo(IZZ)V

    .line 121
    return-void

    .line 127
    :cond_8e
    const-string v1, "settings changed since the build"

    :goto_90
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, ", "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_a6

    :cond_a4
    const-string v1, ""

    :goto_a6
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", clock "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " -> "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "): rebuilding the engine"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 126
    invoke-static {v8, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 129
    invoke-virtual {p1}, Lf3/a;->stopSelf()V

    .line 131
    return-void

    :pswitch_data_dc
    .packed-switch 0x1
        :pswitch_8a
        :pswitch_6f
    .end packed-switch
.end method

.method private interactive()Z
    .registers 4

    .line 93
    const/4 v0, 0x1

    :try_start_1
    iget-object v1, p0, Lcom/samsung/android/wallpaper/live/homeclock/EngineState;->context:Landroid/content/Context;

    const-class v2, Landroid/os/PowerManager;

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/PowerManager;

    .line 94
    if-eqz v1, :cond_15

    invoke-virtual {v1}, Landroid/os/PowerManager;->isInteractive()Z

    move-result v1
    :try_end_11
    .catchall {:try_start_1 .. :try_end_11} :catchall_16

    if-eqz v1, :cond_14

    goto :goto_15

    :cond_14
    const/4 v0, 0x0

    :cond_15
    :goto_15
    return v0

    .line 95
    :catchall_16
    move-exception v1

    .line 96
    return v0
.end method

.method private logNothingToDo(IZZ)V
    .registers 12

    .line 138
    if-nez p2, :cond_5

    const-string v0, "switch off"

    goto :goto_18

    .line 139
    :cond_5
    and-int/lit8 v0, p1, 0x1

    if-nez v0, :cond_c

    const-string v0, "not a home screen wallpaper"

    goto :goto_18

    .line 140
    :cond_c
    and-int/lit8 v0, p1, 0x3

    const/4 v1, 0x3

    if-ne v0, v1, :cond_16

    if-nez p3, :cond_16

    const-string v0, "home+lock wallpaper, persist.sys.home_depth_clock_shared=0"

    goto :goto_18

    .line 141
    :cond_16
    const-string v0, "no clock for this wallpaper"

    .line 142
    :goto_18
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 143
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    .line 144
    iget-object v4, p0, Lcom/samsung/android/wallpaper/live/homeclock/EngineState;->lastSkip:Ljava/lang/String;

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_4f

    iget-wide v4, p0, Lcom/samsung/android/wallpaper/live/homeclock/EngineState;->lastSkipAt:J

    sub-long v4, v2, v4

    const-wide/32 v6, 0xea60

    cmp-long v4, v4, v6

    if-gez v4, :cond_4f

    .line 145
    return-void

    .line 147
    :cond_4f
    iput-object v1, p0, Lcom/samsung/android/wallpaper/live/homeclock/EngineState;->lastSkip:Ljava/lang/String;

    .line 148
    iput-wide v2, p0, Lcom/samsung/android/wallpaper/live/homeclock/EngineState;->lastSkipAt:J

    .line 149
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "reload (which="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, ", enabled="

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, ", shared="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "): no clock wanted or shown, nothing to rebuild ("

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, ")"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "SecHomeClock"

    invoke-static {p2, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 151
    return-void
.end method

.method private retryWeather(Ljava/lang/String;)V
    .registers 4

    .line 232
    :try_start_0
    iget-object v0, p0, Lcom/samsung/android/wallpaper/live/homeclock/EngineState;->engine:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lf3/a;

    .line 233
    if-eqz v0, :cond_14

    iget-boolean v1, p0, Lcom/samsung/android/wallpaper/live/homeclock/EngineState;->visible:Z

    if-nez v1, :cond_f

    goto :goto_14

    :cond_f
    invoke-static {v0}, Lcom/samsung/android/wallpaper/live/homeclock/HomeDepthClock;->clockOf(Lf3/a;)Lcom/samsung/android/wallpaper/live/homeclock/DepthClock;

    move-result-object v0

    goto :goto_15

    :cond_14
    :goto_14
    const/4 v0, 0x0

    .line 234
    :goto_15
    if-eqz v0, :cond_1a

    .line 235
    invoke-virtual {v0, p1}, Lcom/samsung/android/wallpaper/live/homeclock/DepthClock;->retryWeather(Ljava/lang/String;)V
    :try_end_1a
    .catchall {:try_start_0 .. :try_end_1a} :catchall_1b

    .line 239
    :cond_1a
    goto :goto_23

    .line 237
    :catchall_1b
    move-exception p1

    .line 238
    const-string v0, "SecHomeClock"

    const-string v1, "weather retry"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 240
    :goto_23
    return-void
.end method

.method private unregister(Landroid/content/BroadcastReceiver;)V
    .registers 3

    .line 272
    :try_start_0
    iget-object v0, p0, Lcom/samsung/android/wallpaper/live/homeclock/EngineState;->context:Landroid/content/Context;

    invoke-virtual {v0, p1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_end_5
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_5} :catch_6

    .line 274
    goto :goto_7

    .line 273
    :catch_6
    move-exception p1

    .line 275
    :goto_7
    return-void
.end method


# virtual methods
.method redrawIfStale(Ljava/lang/String;)V
    .registers 3

    .line 243
    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/samsung/android/wallpaper/live/homeclock/EngineState;->redrawIfStale(Ljava/lang/String;Z)V

    .line 244
    return-void
.end method

.method redrawIfStale(Ljava/lang/String;Z)V
    .registers 8

    .line 248
    const-string v0, "SecHomeClock"

    if-eqz p2, :cond_1a

    iget-boolean v1, p0, Lcom/samsung/android/wallpaper/live/homeclock/EngineState;->reloadPending:Z

    if-eqz v1, :cond_1a

    sget-boolean v1, Lcom/samsung/android/wallpaper/live/homeclock/KeyguardWatch;->locked:Z

    if-nez v1, :cond_1a

    .line 250
    iget-object v1, p0, Lcom/samsung/android/wallpaper/live/homeclock/EngineState;->main:Landroid/os/Handler;

    iget-object v2, p0, Lcom/samsung/android/wallpaper/live/homeclock/EngineState;->reload:Ljava/lang/Runnable;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 251
    iget-object v1, p0, Lcom/samsung/android/wallpaper/live/homeclock/EngineState;->main:Landroid/os/Handler;

    iget-object v2, p0, Lcom/samsung/android/wallpaper/live/homeclock/EngineState;->reload:Ljava/lang/Runnable;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 254
    :cond_1a
    :try_start_1a
    iget-object v1, p0, Lcom/samsung/android/wallpaper/live/homeclock/EngineState;->engine:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lf3/a;

    .line 255
    if-nez v1, :cond_26

    const/4 v2, 0x0

    goto :goto_2a

    :cond_26
    invoke-static {v1}, Lcom/samsung/android/wallpaper/live/homeclock/HomeDepthClock;->clockOf(Lf3/a;)Lcom/samsung/android/wallpaper/live/homeclock/DepthClock;

    move-result-object v2

    .line 256
    :goto_2a
    if-eqz v2, :cond_7a

    iget-boolean v3, p0, Lcom/samsung/android/wallpaper/live/homeclock/EngineState;->visible:Z

    if-nez v3, :cond_33

    if-nez p2, :cond_33

    goto :goto_7a

    .line 259
    :cond_33
    invoke-virtual {v2}, Lcom/samsung/android/wallpaper/live/homeclock/DepthClock;->expected()Ljava/lang/String;

    move-result-object p2

    .line 260
    iget-object v3, v2, Lcom/samsung/android/wallpaper/live/homeclock/DepthClock;->lastDrawn:Ljava/lang/String;

    invoke-virtual {p2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_40

    .line 261
    return-void

    .line 263
    :cond_40
    iget-object v2, v2, Lcom/samsung/android/wallpaper/live/homeclock/DepthClock;->lastDrawn:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "redraw ("

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v3, "): \'"

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v2, "\' -> \'"

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "\'"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 264
    invoke-virtual {v1}, Lf3/a;->getSurfaceHolder()Landroid/view/SurfaceHolder;

    move-result-object p1

    invoke-virtual {v1, p1}, Lf3/a;->b(Landroid/view/SurfaceHolder;)V
    :try_end_79
    .catchall {:try_start_1a .. :try_end_79} :catchall_7b

    .line 267
    goto :goto_81

    .line 257
    :cond_7a
    :goto_7a
    return-void

    .line 265
    :catchall_7b
    move-exception p1

    .line 266
    const-string p2, "redraw"

    invoke-static {v0, p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 268
    :goto_81
    return-void
.end method

.method setVisible(Z)V
    .registers 8

    .line 202
    iput-boolean p1, p0, Lcom/samsung/android/wallpaper/live/homeclock/EngineState;->visible:Z

    .line 203
    const/4 v0, 0x1

    if-eqz p1, :cond_1f

    iget-boolean v1, p0, Lcom/samsung/android/wallpaper/live/homeclock/EngineState;->reloadPending:Z

    if-eqz v1, :cond_1f

    .line 206
    iget-object v1, p0, Lcom/samsung/android/wallpaper/live/homeclock/EngineState;->main:Landroid/os/Handler;

    iget-object v2, p0, Lcom/samsung/android/wallpaper/live/homeclock/EngineState;->reload:Ljava/lang/Runnable;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 207
    iget-object v1, p0, Lcom/samsung/android/wallpaper/live/homeclock/EngineState;->main:Landroid/os/Handler;

    iget-object v2, p0, Lcom/samsung/android/wallpaper/live/homeclock/EngineState;->reload:Ljava/lang/Runnable;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 208
    iget v1, p0, Lcom/samsung/android/wallpaper/live/homeclock/EngineState;->deferrals:I

    invoke-static {v1, v0}, Ljava/lang/Math;->min(II)I

    move-result v1

    iput v1, p0, Lcom/samsung/android/wallpaper/live/homeclock/EngineState;->deferrals:I

    .line 210
    :cond_1f
    iget-object v1, p0, Lcom/samsung/android/wallpaper/live/homeclock/EngineState;->engine:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lf3/a;

    .line 211
    const/4 v2, 0x0

    if-eqz p1, :cond_34

    if-eqz v1, :cond_34

    invoke-static {v1}, Lcom/samsung/android/wallpaper/live/homeclock/HomeDepthClock;->clockOf(Lf3/a;)Lcom/samsung/android/wallpaper/live/homeclock/DepthClock;

    move-result-object p1

    if-eqz p1, :cond_34

    move p1, v0

    goto :goto_35

    :cond_34
    move p1, v2

    .line 212
    :goto_35
    if-eqz p1, :cond_5c

    iget-boolean v1, p0, Lcom/samsung/android/wallpaper/live/homeclock/EngineState;->tickerOn:Z

    if-nez v1, :cond_5c

    .line 213
    new-instance v1, Landroid/content/IntentFilter;

    const-string v3, "android.intent.action.TIME_TICK"

    invoke-direct {v1, v3}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 214
    const-string v3, "android.intent.action.TIME_SET"

    invoke-virtual {v1, v3}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 215
    const-string v3, "android.intent.action.TIMEZONE_CHANGED"

    invoke-virtual {v1, v3}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 216
    const-string v3, "android.intent.action.LOCALE_CHANGED"

    invoke-virtual {v1, v3}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 217
    iget-object v3, p0, Lcom/samsung/android/wallpaper/live/homeclock/EngineState;->context:Landroid/content/Context;

    iget-object v4, p0, Lcom/samsung/android/wallpaper/live/homeclock/EngineState;->tickReceiver:Landroid/content/BroadcastReceiver;

    const/4 v5, 0x4

    invoke-virtual {v3, v4, v1, v5}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;

    .line 218
    iput-boolean v0, p0, Lcom/samsung/android/wallpaper/live/homeclock/EngineState;->tickerOn:Z

    goto :goto_6a

    .line 219
    :cond_5c
    if-nez p1, :cond_6a

    iget-boolean v0, p0, Lcom/samsung/android/wallpaper/live/homeclock/EngineState;->tickerOn:Z

    if-eqz v0, :cond_6a

    .line 220
    iget-object v0, p0, Lcom/samsung/android/wallpaper/live/homeclock/EngineState;->tickReceiver:Landroid/content/BroadcastReceiver;

    invoke-direct {p0, v0}, Lcom/samsung/android/wallpaper/live/homeclock/EngineState;->unregister(Landroid/content/BroadcastReceiver;)V

    .line 221
    iput-boolean v2, p0, Lcom/samsung/android/wallpaper/live/homeclock/EngineState;->tickerOn:Z

    goto :goto_6b

    .line 219
    :cond_6a
    :goto_6a
    nop

    .line 223
    :goto_6b
    if-eqz p1, :cond_75

    .line 224
    const-string p1, "visible"

    invoke-virtual {p0, p1, v2}, Lcom/samsung/android/wallpaper/live/homeclock/EngineState;->redrawIfStale(Ljava/lang/String;Z)V

    .line 225
    invoke-direct {p0, p1}, Lcom/samsung/android/wallpaper/live/homeclock/EngineState;->retryWeather(Ljava/lang/String;)V

    .line 227
    :cond_75
    return-void
.end method

.method start()V
    .registers 7

    .line 185
    new-instance v2, Landroid/content/IntentFilter;

    const-string v0, "com.samsung.android.wallpaper.live.homeclock.action.RELOAD"

    invoke-direct {v2, v0}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 186
    iget-object v0, p0, Lcom/samsung/android/wallpaper/live/homeclock/EngineState;->context:Landroid/content/Context;

    iget-object v1, p0, Lcom/samsung/android/wallpaper/live/homeclock/EngineState;->reloadReceiver:Landroid/content/BroadcastReceiver;

    const/4 v4, 0x0

    const/4 v5, 0x2

    const-string v3, "android.permission.WRITE_SECURE_SETTINGS"

    invoke-virtual/range {v0 .. v5}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;I)Landroid/content/Intent;

    .line 187
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/samsung/android/wallpaper/live/homeclock/EngineState;->reloadOn:Z

    .line 188
    return-void
.end method

.method stop()V
    .registers 3

    .line 191
    iget-object v0, p0, Lcom/samsung/android/wallpaper/live/homeclock/EngineState;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/samsung/android/wallpaper/live/homeclock/EngineState;->reload:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 192
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/samsung/android/wallpaper/live/homeclock/EngineState;->reloadPending:Z

    .line 193
    iput-boolean v0, p0, Lcom/samsung/android/wallpaper/live/homeclock/EngineState;->editorPending:Z

    .line 194
    invoke-virtual {p0, v0}, Lcom/samsung/android/wallpaper/live/homeclock/EngineState;->setVisible(Z)V

    .line 195
    iget-boolean v1, p0, Lcom/samsung/android/wallpaper/live/homeclock/EngineState;->reloadOn:Z

    if-eqz v1, :cond_1a

    .line 196
    iget-object v1, p0, Lcom/samsung/android/wallpaper/live/homeclock/EngineState;->reloadReceiver:Landroid/content/BroadcastReceiver;

    invoke-direct {p0, v1}, Lcom/samsung/android/wallpaper/live/homeclock/EngineState;->unregister(Landroid/content/BroadcastReceiver;)V

    .line 197
    iput-boolean v0, p0, Lcom/samsung/android/wallpaper/live/homeclock/EngineState;->reloadOn:Z

    .line 199
    :cond_1a
    return-void
.end method
