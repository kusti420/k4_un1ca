.class final Lcom/samsung/android/wallpaper/live/homeclock/AodHost;
.super Ljava/lang/Object;
.source "AodHost.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/samsung/android/wallpaper/live/homeclock/AodHost$PluginContext;
    }
.end annotation


# static fields
.field static final AOD:Ljava/lang/String; = "com.samsung.android.app.aodservice"

.field private static final CATEGORY_LOCK_SCREEN:I = 0x2

.field static final CP:Ljava/lang/String; = "com.samsung.android.clockpack.plugins.clock."

.field private static final DESTROY:Ljava/lang/Runnable;

.field private static final DESTROY_DELAY_MS:J = 0x1388L

.field private static final PROVIDER:Ljava/lang/String; = "com.samsung.android.uniform.plugins.UfClockProvider"

.field private static final REFETCH_DELAY_MS:J = 0x3e8L

.field private static final REGISTER_DELAY_MS:J = 0x190L

.field private static final RETRY_FAST:I = 0xa

.field private static final RETRY_MS:J = 0xd6d8L

.field private static final RETRY_SLOW_MS:J = 0xdbba0L

.field private static final SETTING_LOCATION:Ljava/lang/String; = "clock_weather_location_exist"

.field private static final SETTING_TEMPERATURE:Ljava/lang/String; = "clock_weather_temperature"

.field private static sHost:Lcom/samsung/android/wallpaper/live/homeclock/AodHost;

.field private static sMain:Landroid/os/Handler;


# instance fields
.field final aod:Landroid/content/Context;

.field private final hostContext:Landroid/content/Context;

.field private lastFetch:J

.field final loader:Ljava/lang/ClassLoader;

.field private final plugin:Landroid/content/Context;

.field private final provider:Ljava/lang/Object;

.field private final refetch:Ljava/lang/Runnable;

.field private refs:I

.field private retries:I

.field private final sourceDir:Ljava/lang/String;

.field private weatherEnabled:Z

.field private weatherFailed:Z

.field weatherInfo:Ljava/lang/Object;

.field weatherKey:Ljava/lang/String;

.field private weatherListener:Ljava/lang/Object;

.field private weatherManager:Ljava/lang/Object;

.field private weatherObserver:Landroid/database/ContentObserver;

.field private weatherRegistered:Z

.field private weatherTemperature:Ljava/lang/String;


# direct methods
.method static bridge synthetic -$$Nest$fgetrefetch(Lcom/samsung/android/wallpaper/live/homeclock/AodHost;)Ljava/lang/Runnable;
    .registers 1

    iget-object p0, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodHost;->refetch:Ljava/lang/Runnable;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetrefs(Lcom/samsung/android/wallpaper/live/homeclock/AodHost;)I
    .registers 1

    iget p0, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodHost;->refs:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetweatherListener(Lcom/samsung/android/wallpaper/live/homeclock/AodHost;)Ljava/lang/Object;
    .registers 1

    iget-object p0, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodHost;->weatherListener:Ljava/lang/Object;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetweatherManager(Lcom/samsung/android/wallpaper/live/homeclock/AodHost;)Ljava/lang/Object;
    .registers 1

    iget-object p0, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodHost;->weatherManager:Ljava/lang/Object;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputweatherFailed(Lcom/samsung/android/wallpaper/live/homeclock/AodHost;Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodHost;->weatherFailed:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputweatherRegistered(Lcom/samsung/android/wallpaper/live/homeclock/AodHost;Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodHost;->weatherRegistered:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$mdestroy(Lcom/samsung/android/wallpaper/live/homeclock/AodHost;)V
    .registers 1

    invoke-direct {p0}, Lcom/samsung/android/wallpaper/live/homeclock/AodHost;->destroy()V

    return-void
.end method

.method static bridge synthetic -$$Nest$monWeather(Lcom/samsung/android/wallpaper/live/homeclock/AodHost;Ljava/lang/Object;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/samsung/android/wallpaper/live/homeclock/AodHost;->onWeather(Ljava/lang/Object;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mrefetchWeather(Lcom/samsung/android/wallpaper/live/homeclock/AodHost;Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/samsung/android/wallpaper/live/homeclock/AodHost;->refetchWeather(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mstopWeather(Lcom/samsung/android/wallpaper/live/homeclock/AodHost;)V
    .registers 1

    invoke-direct {p0}, Lcom/samsung/android/wallpaper/live/homeclock/AodHost;->stopWeather()V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetsHost()Lcom/samsung/android/wallpaper/live/homeclock/AodHost;
    .registers 1

    sget-object v0, Lcom/samsung/android/wallpaper/live/homeclock/AodHost;->sHost:Lcom/samsung/android/wallpaper/live/homeclock/AodHost;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfputsHost(Lcom/samsung/android/wallpaper/live/homeclock/AodHost;)V
    .registers 1

    sput-object p0, Lcom/samsung/android/wallpaper/live/homeclock/AodHost;->sHost:Lcom/samsung/android/wallpaper/live/homeclock/AodHost;

    return-void
.end method

.method static bridge synthetic -$$Nest$smmain()Landroid/os/Handler;
    .registers 1

    invoke-static {}, Lcom/samsung/android/wallpaper/live/homeclock/AodHost;->main()Landroid/os/Handler;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 1

    .line 51
    new-instance v0, Lcom/samsung/android/wallpaper/live/homeclock/AodHost$1;

    invoke-direct {v0}, Lcom/samsung/android/wallpaper/live/homeclock/AodHost$1;-><init>()V

    sput-object v0, Lcom/samsung/android/wallpaper/live/homeclock/AodHost;->DESTROY:Ljava/lang/Runnable;

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;)V
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 135
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 82
    const-string v0, ""

    iput-object v0, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodHost;->weatherKey:Ljava/lang/String;

    .line 84
    iput-object v0, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodHost;->weatherTemperature:Ljava/lang/String;

    .line 85
    new-instance v0, Lcom/samsung/android/wallpaper/live/homeclock/AodHost$2;

    invoke-direct {v0, p0}, Lcom/samsung/android/wallpaper/live/homeclock/AodHost$2;-><init>(Lcom/samsung/android/wallpaper/live/homeclock/AodHost;)V

    iput-object v0, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodHost;->refetch:Ljava/lang/Runnable;

    .line 136
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    .line 137
    const/4 v2, 0x3

    const-string v3, "com.samsung.android.app.aodservice"

    invoke-virtual {p1, v3, v2}, Landroid/content/Context;->createPackageContext(Ljava/lang/String;I)Landroid/content/Context;

    move-result-object v2

    iput-object v2, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodHost;->aod:Landroid/content/Context;

    .line 138
    iget-object v2, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodHost;->aod:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v2

    iput-object v2, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodHost;->loader:Ljava/lang/ClassLoader;

    .line 139
    iget-object v2, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodHost;->aod:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v2

    iget-object v2, v2, Landroid/content/pm/ApplicationInfo;->sourceDir:Ljava/lang/String;

    iput-object v2, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodHost;->sourceDir:Ljava/lang/String;

    .line 140
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    .line 141
    if-eqz v2, :cond_36

    move-object p1, v2

    :cond_36
    iput-object p1, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodHost;->hostContext:Landroid/content/Context;

    .line 142
    new-instance p1, Lcom/samsung/android/wallpaper/live/homeclock/AodHost$PluginContext;

    iget-object v2, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodHost;->aod:Landroid/content/Context;

    iget-object v4, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodHost;->loader:Ljava/lang/ClassLoader;

    iget-object v5, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodHost;->hostContext:Landroid/content/Context;

    invoke-direct {p1, v2, v4, v5}, Lcom/samsung/android/wallpaper/live/homeclock/AodHost$PluginContext;-><init>(Landroid/content/Context;Ljava/lang/ClassLoader;Landroid/content/Context;)V

    iput-object p1, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodHost;->plugin:Landroid/content/Context;

    .line 143
    const/4 p1, 0x1

    iget-object v2, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodHost;->loader:Ljava/lang/ClassLoader;

    const-string v4, "com.samsung.android.uniform.plugins.UfClockProvider"

    invoke-static {v4, p1, v2}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object p1

    .line 144
    const/4 v2, 0x0

    new-array v4, v2, [Ljava/lang/Class;

    invoke-virtual {p1, v4}, Ljava/lang/Class;->getDeclaredConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v4

    new-array v5, v2, [Ljava/lang/Object;

    invoke-virtual {v4, v5}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    iput-object v4, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodHost;->provider:Ljava/lang/Object;

    .line 145
    const-class v4, Landroid/content/Context;

    const-class v5, Landroid/content/Context;

    filled-new-array {v4, v5}, [Ljava/lang/Class;

    move-result-object v4

    const-string v5, "onCreate"

    invoke-virtual {p1, v5, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    iget-object v4, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodHost;->provider:Ljava/lang/Object;

    iget-object v5, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodHost;->hostContext:Landroid/content/Context;

    iget-object v6, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodHost;->plugin:Landroid/content/Context;

    filled-new-array {v5, v6}, [Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {p1, v4, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 146
    iget-object p1, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodHost;->sourceDir:Ljava/lang/String;

    iget-object v4, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodHost;->aod:Landroid/content/Context;

    .line 147
    invoke-virtual {v4}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v4

    invoke-virtual {v4, v3, v2}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v2

    iget-object v2, v2, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    .line 148
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    sub-long/2addr v3, v0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "AOD clock plugin loaded from "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " ("

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "), "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " ms"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 146
    const-string v0, "SecHomeClock"

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 149
    return-void
.end method

.method static acquire(Landroid/content/Context;)Lcom/samsung/android/wallpaper/live/homeclock/AodHost;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 152
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    if-ne v0, v1, :cond_3f

    .line 155
    invoke-static {}, Lcom/samsung/android/wallpaper/live/homeclock/AodHost;->main()Landroid/os/Handler;

    move-result-object v0

    sget-object v1, Lcom/samsung/android/wallpaper/live/homeclock/AodHost;->DESTROY:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 156
    sget-object v0, Lcom/samsung/android/wallpaper/live/homeclock/AodHost;->sHost:Lcom/samsung/android/wallpaper/live/homeclock/AodHost;

    .line 157
    if-eqz v0, :cond_2f

    invoke-direct {v0, p0}, Lcom/samsung/android/wallpaper/live/homeclock/AodHost;->current(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_2f

    .line 158
    const-string v1, "SecHomeClock"

    const-string v2, "AOD clock plugin: AODService was updated, reloading"

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 159
    const/4 v1, 0x0

    sput-object v1, Lcom/samsung/android/wallpaper/live/homeclock/AodHost;->sHost:Lcom/samsung/android/wallpaper/live/homeclock/AodHost;

    .line 160
    iget v2, v0, Lcom/samsung/android/wallpaper/live/homeclock/AodHost;->refs:I

    if-nez v2, :cond_2e

    .line 161
    invoke-direct {v0}, Lcom/samsung/android/wallpaper/live/homeclock/AodHost;->destroy()V

    .line 163
    :cond_2e
    move-object v0, v1

    .line 165
    :cond_2f
    if-nez v0, :cond_38

    .line 166
    new-instance v0, Lcom/samsung/android/wallpaper/live/homeclock/AodHost;

    invoke-direct {v0, p0}, Lcom/samsung/android/wallpaper/live/homeclock/AodHost;-><init>(Landroid/content/Context;)V

    .line 167
    sput-object v0, Lcom/samsung/android/wallpaper/live/homeclock/AodHost;->sHost:Lcom/samsung/android/wallpaper/live/homeclock/AodHost;

    .line 169
    :cond_38
    iget p0, v0, Lcom/samsung/android/wallpaper/live/homeclock/AodHost;->refs:I

    add-int/lit8 p0, p0, 0x1

    iput p0, v0, Lcom/samsung/android/wallpaper/live/homeclock/AodHost;->refs:I

    .line 170
    return-object v0

    .line 153
    :cond_3f
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "AOD clock: not on the main thread"

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private current(Landroid/content/Context;)Z
    .registers 5

    .line 196
    const/4 v0, 0x0

    :try_start_1
    iget-object v1, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodHost;->sourceDir:Ljava/lang/String;

    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p1

    const-string v2, "com.samsung.android.app.aodservice"

    invoke-virtual {p1, v2, v0}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object p1

    iget-object p1, p1, Landroid/content/pm/ApplicationInfo;->sourceDir:Ljava/lang/String;

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1
    :try_end_13
    .catchall {:try_start_1 .. :try_end_13} :catchall_14

    return p1

    .line 197
    :catchall_14
    move-exception p1

    .line 198
    return v0
.end method

.method private destroy()V
    .registers 6

    .line 442
    const-string v0, "SecHomeClock"

    invoke-direct {p0}, Lcom/samsung/android/wallpaper/live/homeclock/AodHost;->stopWeather()V

    .line 444
    :try_start_5
    iget-object v1, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodHost;->provider:Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "onDestroy"

    const/4 v3, 0x0

    new-array v4, v3, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    iget-object v2, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodHost;->provider:Ljava/lang/Object;

    new-array v3, v3, [Ljava/lang/Object;

    invoke-virtual {v1, v2, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 445
    const-string v1, "AOD clock plugin destroyed"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_20
    .catchall {:try_start_5 .. :try_end_20} :catchall_21

    .line 448
    goto :goto_27

    .line 446
    :catchall_21
    move-exception v1

    .line 447
    const-string v2, "AOD clock plugin onDestroy"

    invoke-static {v0, v2, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 449
    :goto_27
    return-void
.end method

.method private fetch()V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 374
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodHost;->lastFetch:J

    .line 375
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/samsung/android/wallpaper/live/homeclock/AodHost;->resume(Z)V

    .line 376
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/samsung/android/wallpaper/live/homeclock/AodHost;->resume(Z)V

    .line 377
    return-void
.end method

.method private static declared-synchronized main()Landroid/os/Handler;
    .registers 3

    const-class v0, Lcom/samsung/android/wallpaper/live/homeclock/AodHost;

    monitor-enter v0

    .line 174
    :try_start_3
    sget-object v1, Lcom/samsung/android/wallpaper/live/homeclock/AodHost;->sMain:Landroid/os/Handler;

    if-nez v1, :cond_12

    .line 175
    new-instance v1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v1, Lcom/samsung/android/wallpaper/live/homeclock/AodHost;->sMain:Landroid/os/Handler;

    .line 177
    :cond_12
    sget-object v1, Lcom/samsung/android/wallpaper/live/homeclock/AodHost;->sMain:Landroid/os/Handler;
    :try_end_14
    .catchall {:try_start_3 .. :try_end_14} :catchall_16

    monitor-exit v0

    return-object v1

    .line 173
    :catchall_16
    move-exception v1

    :try_start_17
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_17 .. :try_end_18} :catchall_16

    throw v1
.end method

.method private onWeather(Ljava/lang/Object;)V
    .registers 11

    .line 387
    const-string v0, "|"

    const-string v1, "SecHomeClock"

    if-eqz p1, :cond_106

    iget-object v2, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodHost;->weatherManager:Ljava/lang/Object;

    if-nez v2, :cond_c

    goto/16 :goto_106

    .line 391
    :cond_c
    :try_start_c
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    .line 392
    sget-object v3, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const-string v4, "isEnabled"

    const/4 v5, 0x0

    new-array v6, v5, [Ljava/lang/Class;

    invoke-virtual {v2, v4, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    new-array v6, v5, [Ljava/lang/Object;

    invoke-virtual {v4, p1, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v3

    .line 393
    const-string v4, "getTemperature"

    new-array v6, v5, [Ljava/lang/Class;

    invoke-virtual {v2, v4, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    new-array v6, v5, [Ljava/lang/Object;

    invoke-virtual {v4, p1, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    .line 394
    const-string v6, "getWeatherIconDrawable"

    new-array v7, v5, [Ljava/lang/Class;

    invoke-virtual {v2, v6, v7}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    new-array v6, v5, [Ljava/lang/Object;

    invoke-virtual {v2, p1, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 395
    instance-of v6, v2, Landroid/graphics/drawable/Drawable;

    if-eqz v6, :cond_4d

    .line 396
    move-object v6, v2

    check-cast v6, Landroid/graphics/drawable/Drawable;

    invoke-virtual {v6}, Landroid/graphics/drawable/Drawable;->getConstantState()Landroid/graphics/drawable/Drawable$ConstantState;

    move-result-object v6

    goto :goto_4e

    :cond_4d
    const/4 v6, 0x0

    .line 397
    :goto_4e
    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    if-nez v2, :cond_57

    const-string v2, "-"

    goto :goto_82

    .line 398
    :cond_57
    nop

    .line 397
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v8

    .line 398
    if-eqz v6, :cond_63

    move-object v2, v6

    :cond_63
    invoke-static {v2}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v2

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v8, "@"

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    :goto_82
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 399
    iput-object p1, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodHost;->weatherInfo:Ljava/lang/Object;

    .line 400
    iput-boolean v3, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodHost;->weatherEnabled:Z

    .line 401
    if-eqz v3, :cond_a7

    .line 402
    iput v5, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodHost;->retries:I

    .line 404
    :cond_a7
    if-nez v4, :cond_ac

    const-string v2, ""

    goto :goto_b0

    :cond_ac
    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    :goto_b0
    iput-object v2, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodHost;->weatherTemperature:Ljava/lang/String;

    .line 405
    iget-object v2, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodHost;->weatherKey:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_db

    .line 406
    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "AOD clock weather: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 407
    iput-object v0, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodHost;->weatherKey:Ljava/lang/String;

    .line 408
    const-string v0, "weather"

    invoke-static {v0}, Lcom/samsung/android/wallpaper/live/homeclock/HomeDepthClock;->redrawStale(Ljava/lang/String;)V
    :try_end_db
    .catchall {:try_start_c .. :try_end_db} :catchall_dc

    .line 412
    :cond_db
    goto :goto_105

    .line 410
    :catchall_dc
    move-exception v0

    .line 411
    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "AOD clock weather: unreadable "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v2, ": "

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 413
    :goto_105
    return-void

    .line 388
    :cond_106
    :goto_106
    return-void
.end method

.method private refetchWeather(Ljava/lang/String;)V
    .registers 7

    .line 314
    iget-object v0, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodHost;->weatherManager:Ljava/lang/Object;

    if-eqz v0, :cond_8d

    iget-boolean v0, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodHost;->weatherRegistered:Z

    if-nez v0, :cond_a

    goto/16 :goto_8d

    .line 317
    :cond_a
    iget-object v0, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodHost;->hostContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 318
    const-string v1, "clock_weather_temperature"

    invoke-static {v0, v1}, Landroid/provider/Settings$System;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 319
    const-string v2, "clock_weather_location_exist"

    const/4 v3, 0x0

    invoke-static {v0, v2, v3}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    .line 320
    iget-object v2, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodHost;->weatherInfo:Ljava/lang/Object;

    if-eqz v2, :cond_39

    if-eqz v0, :cond_25

    const/4 v2, 0x1

    goto :goto_26

    :cond_25
    move v2, v3

    :goto_26
    iget-boolean v4, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodHost;->weatherEnabled:Z

    if-ne v2, v4, :cond_39

    if-nez v1, :cond_2f

    const-string v2, ""

    goto :goto_30

    :cond_2f
    move-object v2, v1

    :goto_30
    iget-object v4, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodHost;->weatherTemperature:Ljava/lang/String;

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_39

    .line 321
    return-void

    .line 323
    :cond_39
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "AOD clock weather: "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v2, " ("

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, ", location "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "), fetching"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "SecHomeClock"

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 325
    :try_start_6b
    iput v3, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodHost;->retries:I

    .line 326
    invoke-direct {p0}, Lcom/samsung/android/wallpaper/live/homeclock/AodHost;->fetch()V
    :try_end_70
    .catchall {:try_start_6b .. :try_end_70} :catchall_71

    .line 329
    goto :goto_8c

    .line 327
    :catchall_71
    move-exception p1

    .line 328
    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "AOD clock weather: fetch failed: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 330
    :goto_8c
    return-void

    .line 315
    :cond_8d
    :goto_8d
    return-void
.end method

.method private resume(Z)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 381
    const-string v0, "com.samsung.android.clockpack.plugins.Plugin"

    invoke-virtual {p0, v0}, Lcom/samsung/android/wallpaper/live/homeclock/AodHost;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-class v1, Ljava/lang/Boolean;

    filled-new-array {v1}, [Ljava/lang/Class;

    move-result-object v1

    const-string v2, "onResume"

    invoke-virtual {v0, v2, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    iget-object v1, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodHost;->provider:Ljava/lang/Object;

    .line 382
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 383
    return-void
.end method

.method private stopWeather()V
    .registers 6

    .line 416
    invoke-static {}, Lcom/samsung/android/wallpaper/live/homeclock/AodHost;->main()Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodHost;->refetch:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 417
    iget-object v0, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodHost;->weatherObserver:Landroid/database/ContentObserver;

    .line 418
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodHost;->weatherObserver:Landroid/database/ContentObserver;

    .line 419
    if-eqz v0, :cond_1b

    .line 421
    :try_start_10
    iget-object v2, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodHost;->hostContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/content/ContentResolver;->unregisterContentObserver(Landroid/database/ContentObserver;)V
    :try_end_19
    .catchall {:try_start_10 .. :try_end_19} :catchall_1a

    .line 423
    goto :goto_1b

    .line 422
    :catchall_1a
    move-exception v0

    .line 425
    :cond_1b
    :goto_1b
    iget-object v0, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodHost;->weatherManager:Ljava/lang/Object;

    .line 426
    iget-object v2, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodHost;->weatherListener:Ljava/lang/Object;

    .line 427
    iget-boolean v3, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodHost;->weatherRegistered:Z

    .line 428
    iput-object v1, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodHost;->weatherManager:Ljava/lang/Object;

    .line 429
    iput-object v1, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodHost;->weatherListener:Ljava/lang/Object;

    .line 430
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodHost;->weatherRegistered:Z

    .line 431
    if-eqz v0, :cond_69

    if-eqz v2, :cond_69

    if-eqz v3, :cond_69

    .line 433
    :try_start_2e
    const-string v1, "com.samsung.android.clockpack.plugins.clock.IWeatherManager"

    invoke-virtual {p0, v1}, Lcom/samsung/android/wallpaper/live/homeclock/AodHost;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const-string v3, "unregisterListener"

    const-string v4, "com.samsung.android.clockpack.plugins.clock.IWeatherManager$Listener"

    invoke-virtual {p0, v4}, Lcom/samsung/android/wallpaper/live/homeclock/AodHost;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v4

    filled-new-array {v4}, [Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v1, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    .line 434
    invoke-virtual {v1, v0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_4b
    .catchall {:try_start_2e .. :try_end_4b} :catchall_4c

    .line 437
    goto :goto_69

    .line 435
    :catchall_4c
    move-exception v0

    .line 436
    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "AOD clock weather: unregisterListener: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "SecHomeClock"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 439
    :cond_69
    :goto_69
    return-void
.end method


# virtual methods
.method clockView(I)Landroid/view/View;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 204
    iget-object v0, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodHost;->provider:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    sget-object v2, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v1, v2}, [Ljava/lang/Class;

    move-result-object v1

    const-string v2, "getClockView"

    invoke-virtual {v0, v2, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    iget-object v1, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodHost;->provider:Ljava/lang/Object;

    .line 205
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x2

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v2, v3}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 206
    instance-of v1, v0, Landroid/view/View;

    if-eqz v1, :cond_2e

    .line 209
    check-cast v0, Landroid/view/View;

    return-object v0

    .line 207
    :cond_2e
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "AOD clock: no view for clockType "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method cls(Ljava/lang/String;)Ljava/lang/Class;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/ClassNotFoundException;
        }
    .end annotation

    .line 213
    const/4 v0, 0x0

    iget-object v1, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodHost;->loader:Ljava/lang/ClassLoader;

    invoke-static {p1, v0, v1}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object p1

    return-object p1
.end method

.method release()V
    .registers 5

    .line 181
    iget v0, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodHost;->refs:I

    if-lez v0, :cond_a

    .line 182
    iget v0, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodHost;->refs:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodHost;->refs:I

    .line 184
    :cond_a
    iget v0, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodHost;->refs:I

    if-nez v0, :cond_2a

    .line 185
    sget-object v0, Lcom/samsung/android/wallpaper/live/homeclock/AodHost;->sHost:Lcom/samsung/android/wallpaper/live/homeclock/AodHost;

    if-ne v0, p0, :cond_27

    .line 186
    invoke-static {}, Lcom/samsung/android/wallpaper/live/homeclock/AodHost;->main()Landroid/os/Handler;

    move-result-object v0

    sget-object v1, Lcom/samsung/android/wallpaper/live/homeclock/AodHost;->DESTROY:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 187
    invoke-static {}, Lcom/samsung/android/wallpaper/live/homeclock/AodHost;->main()Landroid/os/Handler;

    move-result-object v0

    sget-object v1, Lcom/samsung/android/wallpaper/live/homeclock/AodHost;->DESTROY:Ljava/lang/Runnable;

    const-wide/16 v2, 0x1388

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_2a

    .line 189
    :cond_27
    invoke-direct {p0}, Lcom/samsung/android/wallpaper/live/homeclock/AodHost;->destroy()V

    .line 192
    :cond_2a
    :goto_2a
    return-void
.end method

.method retryWeather(Ljava/lang/String;)V
    .registers 9

    .line 348
    const-string v0, "SecHomeClock"

    iget-object v1, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodHost;->weatherManager:Ljava/lang/Object;

    if-eqz v1, :cond_9a

    iget-boolean v1, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodHost;->weatherRegistered:Z

    if-nez v1, :cond_c

    goto/16 :goto_9a

    .line 351
    :cond_c
    iget-object v1, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodHost;->weatherInfo:Ljava/lang/Object;

    if-eqz v1, :cond_18

    iget-boolean v1, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodHost;->weatherEnabled:Z

    if-eqz v1, :cond_18

    .line 352
    const/4 p1, 0x0

    iput p1, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodHost;->retries:I

    .line 353
    return-void

    .line 355
    :cond_18
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    .line 356
    iget-wide v3, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodHost;->lastFetch:J

    const-wide/16 v5, 0x0

    cmp-long v3, v3, v5

    if-eqz v3, :cond_39

    iget-wide v3, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodHost;->lastFetch:J

    sub-long/2addr v1, v3

    iget v3, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodHost;->retries:I

    const/16 v4, 0xa

    if-ge v3, v4, :cond_31

    const-wide/32 v3, 0xd6d8

    goto :goto_34

    :cond_31
    const-wide/32 v3, 0xdbba0

    :goto_34
    cmp-long v1, v1, v3

    if-gez v1, :cond_39

    .line 357
    return-void

    .line 360
    :cond_39
    :try_start_39
    iget-object v1, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodHost;->hostContext:Landroid/content/Context;

    const-class v2, Landroid/os/UserManager;

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/UserManager;

    .line 361
    if-eqz v1, :cond_4c

    invoke-virtual {v1}, Landroid/os/UserManager;->isUserUnlocked()Z

    move-result v1

    if-nez v1, :cond_4c

    .line 362
    return-void

    .line 364
    :cond_4c
    iget v1, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodHost;->retries:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodHost;->retries:I

    .line 365
    iget v1, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodHost;->retries:I

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "AOD clock weather: none yet ("

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v2, ", try "

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, "), fetching"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 366
    invoke-direct {p0}, Lcom/samsung/android/wallpaper/live/homeclock/AodHost;->fetch()V
    :try_end_7d
    .catchall {:try_start_39 .. :try_end_7d} :catchall_7e

    .line 369
    goto :goto_99

    .line 367
    :catchall_7e
    move-exception p1

    .line 368
    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "AOD clock weather: retry failed: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 370
    :goto_99
    return-void

    .line 349
    :cond_9a
    :goto_9a
    return-void
.end method

.method startWeather()V
    .registers 8

    .line 232
    const-string v0, "SecHomeClock"

    iget-object v1, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodHost;->weatherManager:Ljava/lang/Object;

    if-nez v1, :cond_9b

    iget-boolean v1, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodHost;->weatherFailed:Z

    if-eqz v1, :cond_c

    goto/16 :goto_9b

    .line 236
    :cond_c
    :try_start_c
    const-string v1, "com.samsung.android.clockpack.plugins.clock.ClockProvider"

    invoke-virtual {p0, v1}, Lcom/samsung/android/wallpaper/live/homeclock/AodHost;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const-string v2, "getWeatherManager"

    const/4 v3, 0x0

    new-array v4, v3, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    iget-object v2, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodHost;->provider:Ljava/lang/Object;

    new-array v4, v3, [Ljava/lang/Object;

    invoke-virtual {v1, v2, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 237
    if-eqz v1, :cond_78

    .line 240
    const-string v2, "com.samsung.android.clockpack.plugins.clock.IWeatherManager$Listener"

    invoke-virtual {p0, v2}, Lcom/samsung/android/wallpaper/live/homeclock/AodHost;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    .line 241
    iget-object v4, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodHost;->loader:Ljava/lang/ClassLoader;

    filled-new-array {v2}, [Ljava/lang/Class;

    move-result-object v5

    new-instance v6, Lcom/samsung/android/wallpaper/live/homeclock/AodHost$3;

    invoke-direct {v6, p0}, Lcom/samsung/android/wallpaper/live/homeclock/AodHost$3;-><init>(Lcom/samsung/android/wallpaper/live/homeclock/AodHost;)V

    invoke-static {v4, v5, v6}, Ljava/lang/reflect/Proxy;->newProxyInstance(Ljava/lang/ClassLoader;[Ljava/lang/Class;Ljava/lang/reflect/InvocationHandler;)Ljava/lang/Object;

    move-result-object v4

    .line 272
    invoke-direct {p0}, Lcom/samsung/android/wallpaper/live/homeclock/AodHost;->fetch()V

    .line 273
    iput-object v1, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodHost;->weatherManager:Ljava/lang/Object;

    .line 274
    iput-object v4, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodHost;->weatherListener:Ljava/lang/Object;

    .line 275
    invoke-static {}, Lcom/samsung/android/wallpaper/live/homeclock/AodHost;->main()Landroid/os/Handler;

    move-result-object v5

    new-instance v6, Lcom/samsung/android/wallpaper/live/homeclock/AodHost$4;

    invoke-direct {v6, p0, v1, v4, v2}, Lcom/samsung/android/wallpaper/live/homeclock/AodHost$4;-><init>(Lcom/samsung/android/wallpaper/live/homeclock/AodHost;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Class;)V

    const-wide/16 v1, 0x190

    invoke-virtual {v5, v6, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 292
    new-instance v1, Lcom/samsung/android/wallpaper/live/homeclock/AodHost$5;

    invoke-static {}, Lcom/samsung/android/wallpaper/live/homeclock/AodHost;->main()Landroid/os/Handler;

    move-result-object v2

    invoke-direct {v1, p0, v2}, Lcom/samsung/android/wallpaper/live/homeclock/AodHost$5;-><init>(Lcom/samsung/android/wallpaper/live/homeclock/AodHost;Landroid/os/Handler;)V

    .line 299
    iget-object v2, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodHost;->hostContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    .line 300
    const-string v4, "clock_weather_temperature"

    invoke-static {v4}, Landroid/provider/Settings$System;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v4

    invoke-virtual {v2, v4, v3, v1}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 301
    const-string v4, "clock_weather_location_exist"

    invoke-static {v4}, Landroid/provider/Settings$System;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v4

    invoke-virtual {v2, v4, v3, v1}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 302
    iput-object v1, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodHost;->weatherObserver:Landroid/database/ContentObserver;

    .line 303
    const-string v1, "AOD clock weather: listening to the plugin\'s weather manager"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 309
    goto :goto_9a

    .line 238
    :cond_78
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "no weather manager"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1
    :try_end_80
    .catchall {:try_start_c .. :try_end_80} :catchall_80

    .line 304
    :catchall_80
    move-exception v1

    .line 305
    instance-of v2, v1, Ljava/lang/reflect/InvocationTargetException;

    if-eqz v2, :cond_8f

    invoke-virtual {v1}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v2

    if-eqz v2, :cond_8f

    invoke-virtual {v1}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v1

    .line 306
    :cond_8f
    const-string v2, "AOD clock weather unavailable, date line without weather"

    invoke-static {v0, v2, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 307
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodHost;->weatherFailed:Z

    .line 308
    invoke-direct {p0}, Lcom/samsung/android/wallpaper/live/homeclock/AodHost;->stopWeather()V

    .line 310
    :goto_9a
    return-void

    .line 233
    :cond_9b
    :goto_9b
    return-void
.end method

.method supportsWeather(I)Z
    .registers 7

    .line 219
    :try_start_0
    const-string v0, "com.samsung.android.clockpack.plugins.Category"

    invoke-virtual {p0, v0}, Lcom/samsung/android/wallpaper/live/homeclock/AodHost;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 220
    const-string v1, "LOCK_SCREEN"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 221
    const-string v2, "com.samsung.android.clockpack.plugins.clock.ClockProvider"

    invoke-virtual {p0, v2}, Lcom/samsung/android/wallpaper/live/homeclock/AodHost;->cls(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    const-string v3, "isSupportWeatherInfo"

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v0, v4}, [Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v2, v3, v0}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    iget-object v2, p0, Lcom/samsung/android/wallpaper/live/homeclock/AodHost;->provider:Ljava/lang/Object;

    .line 222
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {v1, p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v0, v2, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 223
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v0, p1}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result p1
    :try_end_37
    .catchall {:try_start_0 .. :try_end_37} :catchall_38

    return p1

    .line 224
    :catchall_38
    move-exception p1

    .line 225
    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "AOD clock: isSupportWeatherInfo failed: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "SecHomeClock"

    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 226
    const/4 p1, 0x0

    return p1
.end method
