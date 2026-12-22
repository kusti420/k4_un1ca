.class public final Lorg/ichthys/abyss/BootReceiver;
.super Landroid/content/BroadcastReceiver;


# static fields
.field static final PROP_AFTER_LEAVE:Ljava/lang/String; = "persist.abyss.after_leave"

.field private static final TAG:Ljava/lang/String; = "AbyssEntry"

.field private static entering:Z


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method

.method private finishRestore(Ljava/lang/Runnable;)V
    .registers 4

    invoke-virtual {p0}, Lorg/ichthys/abyss/BootReceiver;->goAsync()Landroid/content/BroadcastReceiver$PendingResult;

    move-result-object p0

    if-nez p0, :cond_7

    goto :goto_24

    :cond_7
    :try_start_7
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lorg/ichthys/abyss/BootReceiver$$ExternalSyntheticLambda0;

    invoke-direct {v1, p1, p0}, Lorg/ichthys/abyss/BootReceiver$$ExternalSyntheticLambda0;-><init>(Ljava/lang/Runnable;Landroid/content/BroadcastReceiver$PendingResult;)V

    const-string p1, "AbyssWakeRestore"

    invoke-direct {v0, v1, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V
    :try_end_16
    .catch Ljava/lang/RuntimeException; {:try_start_7 .. :try_end_16} :catch_19
    .catchall {:try_start_7 .. :try_end_16} :catchall_17

    return-void

    :catchall_17
    move-exception p1

    goto :goto_25

    :catch_19
    move-exception p1

    :try_start_1a
    const-string v0, "AbyssEntry"

    const-string v1, "cannot start locked wake retry"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_21
    .catchall {:try_start_1a .. :try_end_21} :catchall_17

    invoke-virtual {p0}, Landroid/content/BroadcastReceiver$PendingResult;->finish()V

    :goto_24
    return-void

    :goto_25
    invoke-virtual {p0}, Landroid/content/BroadcastReceiver$PendingResult;->finish()V

    throw p1
.end method

.method static synthetic lambda$finishRestore$0(Ljava/lang/Runnable;Landroid/content/BroadcastReceiver$PendingResult;)V
    .registers 2

    :try_start_0
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V
    :try_end_3
    .catchall {:try_start_0 .. :try_end_3} :catchall_7

    invoke-virtual {p1}, Landroid/content/BroadcastReceiver$PendingResult;->finish()V

    return-void

    :catchall_7
    move-exception p0

    invoke-virtual {p1}, Landroid/content/BroadcastReceiver$PendingResult;->finish()V

    throw p0
.end method

.method private static declared-synchronized restoreIfIdle(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/Runnable;
    .registers 6

    const-class v0, Lorg/ichthys/abyss/BootReceiver;

    monitor-enter v0

    :try_start_3
    invoke-static {}, Lorg/ichthys/abyss/Enter;->state()Ljava/lang/String;

    move-result-object v1

    sget-boolean v2, Lorg/ichthys/abyss/BootReceiver;->entering:Z

    const/4 v3, 0x0

    if-nez v2, :cond_59

    const-string v2, "entering"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_59

    const-string v2, "active"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1d

    goto :goto_59

    :cond_1d
    const-string v1, "android.intent.action.LOCKED_BOOT_COMPLETED"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2a

    invoke-static {p0}, Lorg/ichthys/abyss/GoDark;->restoreLocked(Landroid/content/Context;)Ljava/lang/Runnable;

    move-result-object v3

    goto :goto_2d

    :cond_2a
    invoke-static {p0}, Lorg/ichthys/abyss/GoDark;->restore(Landroid/content/Context;)V

    :goto_2d
    invoke-static {}, Lorg/ichthys/abyss/WifiHandoff;->clear()V

    invoke-static {}, Lorg/ichthys/abyss/MobileHandoff;->clear()V

    invoke-static {}, Lorg/ichthys/abyss/BtHandoff;->clear()V

    invoke-static {}, Lorg/ichthys/abyss/GoDarkHandoff;->clear()V

    const-string p0, "persist.abyss.after_leave"

    const-string p1, ""

    invoke-static {p0, p1}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p0
    :try_end_45
    .catchall {:try_start_3 .. :try_end_45} :catchall_5b

    if-nez p0, :cond_57

    :try_start_47
    const-string p0, "persist.abyss.after_leave"

    const-string p1, ""

    invoke-static {p0, p1}, Landroid/os/SystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_4e
    .catch Ljava/lang/RuntimeException; {:try_start_47 .. :try_end_4e} :catch_4f
    .catchall {:try_start_47 .. :try_end_4e} :catchall_5b

    goto :goto_57

    :catch_4f
    move-exception p0

    :try_start_50
    const-string p1, "AbyssEntry"

    const-string v1, "could not clear persist.abyss.after_leave"

    invoke-static {p1, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_57
    .catchall {:try_start_50 .. :try_end_57} :catchall_5b

    :cond_57
    :goto_57
    monitor-exit v0

    return-object v3

    :cond_59
    :goto_59
    monitor-exit v0

    return-object v3

    :catchall_5b
    move-exception p0

    :try_start_5c
    monitor-exit v0
    :try_end_5d
    .catchall {:try_start_5c .. :try_end_5d} :catchall_5b

    throw p0
.end method

.method static declared-synchronized setEntering(Z)V
    .registers 2

    const-class v0, Lorg/ichthys/abyss/BootReceiver;

    monitor-enter v0

    :try_start_3
    sput-boolean p0, Lorg/ichthys/abyss/BootReceiver;->entering:Z
    :try_end_5
    .catchall {:try_start_3 .. :try_end_5} :catchall_7

    monitor-exit v0

    return-void

    :catchall_7
    move-exception p0

    :try_start_8
    monitor-exit v0
    :try_end_9
    .catchall {:try_start_8 .. :try_end_9} :catchall_7

    throw p0
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 4

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p2

    const-string v0, "android.intent.action.LOCKED_BOOT_COMPLETED"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_15

    const-string v0, "android.intent.action.BOOT_COMPLETED"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_15

    goto :goto_2f

    :cond_15
    const-class v0, Landroid/os/UserManager;

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/UserManager;

    if-eqz v0, :cond_2f

    invoke-virtual {v0}, Landroid/os/UserManager;->isSystemUser()Z

    move-result v0

    if-nez v0, :cond_26

    goto :goto_2f

    :cond_26
    invoke-static {p1, p2}, Lorg/ichthys/abyss/BootReceiver;->restoreIfIdle(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/Runnable;

    move-result-object p1

    if-eqz p1, :cond_2f

    invoke-direct {p0, p1}, Lorg/ichthys/abyss/BootReceiver;->finishRestore(Ljava/lang/Runnable;)V

    :cond_2f
    :goto_2f
    return-void
.end method
