.class final Lcom/samsung/android/wallpaper/live/homeclock/KeyguardWatch;
.super Ljava/lang/Object;
.source "KeyguardWatch.java"


# static fields
.field private static active:Landroid/app/KeyguardManager$KeyguardLockedStateListener;

.field static volatile locked:Z


# direct methods
.method static bridge synthetic -$$Nest$sfgetactive()Landroid/app/KeyguardManager$KeyguardLockedStateListener;
    .registers 1

    sget-object v0, Lcom/samsung/android/wallpaper/live/homeclock/KeyguardWatch;->active:Landroid/app/KeyguardManager$KeyguardLockedStateListener;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 1

    .line 17
    const/4 v0, 0x1

    sput-boolean v0, Lcom/samsung/android/wallpaper/live/homeclock/KeyguardWatch;->locked:Z

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static declared-synchronized ensure(Landroid/content/Context;)Z
    .registers 10

    const-class v0, Lcom/samsung/android/wallpaper/live/homeclock/KeyguardWatch;

    monitor-enter v0

    .line 24
    :try_start_3
    sget-object v1, Lcom/samsung/android/wallpaper/live/homeclock/KeyguardWatch;->active:Landroid/app/KeyguardManager$KeyguardLockedStateListener;
    :try_end_5
    .catchall {:try_start_3 .. :try_end_5} :catchall_79

    const/4 v2, 0x1

    if-eqz v1, :cond_a

    .line 25
    monitor-exit v0

    return v2

    .line 27
    :cond_a
    nop

    .line 28
    nop

    .line 30
    const/4 v1, 0x0

    const/4 v3, 0x0

    :try_start_e
    const-class v4, Landroid/app/KeyguardManager;

    invoke-virtual {p0, v4}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/app/KeyguardManager;
    :try_end_16
    .catchall {:try_start_e .. :try_end_16} :catchall_5b

    .line 31
    if-nez v4, :cond_21

    .line 32
    :try_start_18
    const-string p0, "SecHomeClock"

    const-string v5, "keyguard watch: no KeyguardManager"

    invoke-static {p0, v5}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1f
    .catchall {:try_start_18 .. :try_end_1f} :catchall_58

    .line 33
    monitor-exit v0

    return v1

    .line 35
    :cond_21
    :try_start_21
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getMainExecutor()Ljava/util/concurrent/Executor;

    move-result-object p0

    .line 36
    nop

    .line 37
    new-instance v5, Lcom/samsung/android/wallpaper/live/homeclock/KeyguardWatch$1;

    invoke-direct {v5, v4}, Lcom/samsung/android/wallpaper/live/homeclock/KeyguardWatch$1;-><init>(Landroid/app/KeyguardManager;)V
    :try_end_2f
    .catchall {:try_start_21 .. :try_end_2f} :catchall_58

    .line 58
    :try_start_2f
    invoke-virtual {v4, p0, v5}, Landroid/app/KeyguardManager;->addKeyguardLockedStateListener(Ljava/util/concurrent/Executor;Landroid/app/KeyguardManager$KeyguardLockedStateListener;)V

    .line 59
    invoke-virtual {v4}, Landroid/app/KeyguardManager;->isKeyguardLocked()Z

    move-result p0

    sput-boolean p0, Lcom/samsung/android/wallpaper/live/homeclock/KeyguardWatch;->locked:Z

    .line 60
    sput-object v5, Lcom/samsung/android/wallpaper/live/homeclock/KeyguardWatch;->active:Landroid/app/KeyguardManager$KeyguardLockedStateListener;

    .line 61
    const-string p0, "SecHomeClock"

    sget-boolean v6, Lcom/samsung/android/wallpaper/live/homeclock/KeyguardWatch;->locked:Z

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "keyguard watch installed, locked="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {p0, v6}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_54
    .catchall {:try_start_2f .. :try_end_54} :catchall_56

    .line 62
    monitor-exit v0

    return v2

    .line 63
    :catchall_56
    move-exception p0

    goto :goto_5e

    :catchall_58
    move-exception p0

    move-object v5, v3

    goto :goto_5e

    :catchall_5b
    move-exception p0

    move-object v4, v3

    move-object v5, v4

    .line 64
    :goto_5e
    :try_start_5e
    sput-boolean v2, Lcom/samsung/android/wallpaper/live/homeclock/KeyguardWatch;->locked:Z

    .line 65
    sput-object v3, Lcom/samsung/android/wallpaper/live/homeclock/KeyguardWatch;->active:Landroid/app/KeyguardManager$KeyguardLockedStateListener;
    :try_end_62
    .catchall {:try_start_5e .. :try_end_62} :catchall_79

    .line 68
    if-eqz v5, :cond_70

    .line 70
    :try_start_64
    invoke-virtual {v4, v5}, Landroid/app/KeyguardManager;->removeKeyguardLockedStateListener(Landroid/app/KeyguardManager$KeyguardLockedStateListener;)V
    :try_end_67
    .catchall {:try_start_64 .. :try_end_67} :catchall_68

    .line 73
    goto :goto_70

    .line 71
    :catchall_68
    move-exception v2

    .line 72
    :try_start_69
    const-string v3, "SecHomeClock"

    const-string v4, "keyguard watch: listener cleanup failed"

    invoke-static {v3, v4, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 75
    :cond_70
    :goto_70
    const-string v2, "SecHomeClock"

    const-string v3, "keyguard watch: not installed, the shared clock stays off"

    invoke-static {v2, v3, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_77
    .catchall {:try_start_69 .. :try_end_77} :catchall_79

    .line 76
    monitor-exit v0

    return v1

    .line 23
    :catchall_79
    move-exception p0

    :try_start_7a
    monitor-exit v0
    :try_end_7b
    .catchall {:try_start_7a .. :try_end_7b} :catchall_79

    throw p0
.end method
