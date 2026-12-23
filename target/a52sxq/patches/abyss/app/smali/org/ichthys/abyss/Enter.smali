.class final Lorg/ichthys/abyss/Enter;
.super Ljava/lang/Object;


# static fields
.field static final BUSY:I = 0x2

.field static final FAILED:I = 0x1

.field static final IN_CALL:I = 0x4

.field static final NOT_OWNER:I = 0x3

.field static final PROP_ENABLED:Ljava/lang/String; = "persist.abyss.enabled"

.field static final PROP_REQUEST:Ljava/lang/String; = "sys.abyss.request"

.field static final PROP_STATE:Ljava/lang/String; = "sys.abyss.state"

.field static final STARTED:I = 0x0

.field static final STATE_OFF:Ljava/lang/String; = "off"

.field private static final TAG:Ljava/lang/String; = "AbyssEntry"

.field static final TIMEOUT_MS:J = 0x1388L

.field private static final sInFlight:Ljava/util/concurrent/atomic/AtomicBoolean;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>()V

    sput-object v0, Lorg/ichthys/abyss/Enter;->sInFlight:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static enabled()Z
    .registers 2

    const-string v0, "persist.abyss.enabled"

    const-string v1, ""

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "1"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method private static flushBatteryStats()V
    .registers 5

    const-string v0, "AbyssEntry"

    const-string v1, "batterystats"

    invoke-static {v1}, Landroid/os/ServiceManager;->getService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v1

    if-nez v1, :cond_b

    goto :goto_38

    :cond_b
    :try_start_b
    new-instance v2, Ljava/io/FileOutputStream;

    const-string v3, "/dev/null"

    invoke-direct {v2, v3}, Ljava/io/FileOutputStream;-><init>(Ljava/lang/String;)V
    :try_end_12
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_12} :catch_32

    :try_start_12
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->getFD()Ljava/io/FileDescriptor;

    move-result-object v3

    const-string v4, "--write"

    filled-new-array {v4}, [Ljava/lang/String;

    move-result-object v4

    invoke-interface {v1, v3, v4}, Landroid/os/IBinder;->dump(Ljava/io/FileDescriptor;[Ljava/lang/String;)V

    const-string v1, "battery stats written before enter"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_24
    .catchall {:try_start_12 .. :try_end_24} :catchall_28

    :try_start_24
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V
    :try_end_27
    .catch Ljava/lang/Exception; {:try_start_24 .. :try_end_27} :catch_32

    return-void

    :catchall_28
    move-exception v1

    :try_start_29
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V
    :try_end_2c
    .catchall {:try_start_29 .. :try_end_2c} :catchall_2d

    goto :goto_31

    :catchall_2d
    move-exception v2

    :try_start_2e
    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_31
    throw v1
    :try_end_32
    .catch Ljava/lang/Exception; {:try_start_2e .. :try_end_32} :catch_32

    :catch_32
    move-exception v1

    const-string v2, "battery stats write failed"

    invoke-static {v0, v2, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_38
    return-void
.end method

.method static inCall(Landroid/content/Context;)Z
    .registers 5

    const-string v0, "AbyssEntry"

    const/4 v1, 0x1

    :try_start_3
    const-class v2, Landroid/telecom/TelecomManager;

    invoke-virtual {p0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/telecom/TelecomManager;

    if-eqz v2, :cond_20

    invoke-virtual {v2}, Landroid/telecom/TelecomManager;->isInCall()Z

    move-result v3

    if-nez v3, :cond_19

    invoke-virtual {v2}, Landroid/telecom/TelecomManager;->isInEmergencyCall()Z

    move-result v2
    :try_end_17
    .catch Ljava/lang/RuntimeException; {:try_start_3 .. :try_end_17} :catch_1a

    if-eqz v2, :cond_20

    :cond_19
    return v1

    :catch_1a
    move-exception v2

    const-string v3, "call check (telecom) failed"

    invoke-static {v0, v3, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_20
    :try_start_20
    const-class v2, Landroid/telephony/TelephonyManager;

    invoke-virtual {p0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/telephony/TelephonyManager;

    if-eqz p0, :cond_37

    invoke-virtual {p0}, Landroid/telephony/TelephonyManager;->getCallState()I

    move-result p0
    :try_end_2e
    .catch Ljava/lang/RuntimeException; {:try_start_20 .. :try_end_2e} :catch_31

    if-eqz p0, :cond_37

    return v1

    :catch_31
    move-exception p0

    const-string v1, "call check (telephony) failed"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_37
    const/4 p0, 0x0

    return p0
.end method

.method static inFlight()Z
    .registers 1

    sget-object v0, Lorg/ichthys/abyss/Enter;->sInFlight:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    return v0
.end method

.method static owner(Landroid/content/Context;)Z
    .registers 1

    invoke-static {p0}, Lorg/ichthys/abyss/Enter;->ownerState(Landroid/content/Context;)I

    move-result p0

    if-lez p0, :cond_8

    const/4 p0, 0x1

    return p0

    :cond_8
    const/4 p0, 0x0

    return p0
.end method

.method static ownerState(Landroid/content/Context;)I
    .registers 4

    const/4 v0, -0x1

    :try_start_1
    const-class v1, Landroid/os/UserManager;

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/os/UserManager;

    if-nez p0, :cond_c

    return v0

    :cond_c
    invoke-virtual {p0}, Landroid/os/UserManager;->isSystemUser()Z

    move-result v1

    if-eqz v1, :cond_20

    invoke-virtual {p0}, Landroid/os/UserManager;->isUserForeground()Z

    move-result p0

    if-eqz p0, :cond_20

    invoke-static {}, Landroid/app/ActivityManager;->getCurrentUser()I

    move-result p0
    :try_end_1c
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1c} :catch_22

    if-nez p0, :cond_20

    const/4 p0, 0x1

    return p0

    :cond_20
    const/4 p0, 0x0

    return p0

    :catch_22
    move-exception p0

    const-string v1, "AbyssEntry"

    const-string v2, "user check failed"

    invoke-static {v1, v2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return v0
.end method

.method static ready()Z
    .registers 2

    const-string v0, "off"

    invoke-static {}, Lorg/ichthys/abyss/Enter;->state()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method static request(Landroid/content/Context;)I
    .registers 10

    const-string v0, ""

    invoke-static {p0}, Lorg/ichthys/abyss/Enter;->owner(Landroid/content/Context;)Z

    move-result v1

    const/4 v2, 0x3

    const-string v3, "AbyssEntry"

    if-nez v1, :cond_11

    const-string p0, "enter refused: not the system user"

    invoke-static {v3, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    :cond_11
    sget-object v1, Lorg/ichthys/abyss/Enter;->sInFlight:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v4, 0x0

    const/4 v5, 0x1

    invoke-virtual {v1, v4, v5}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v6

    if-nez v6, :cond_22

    const-string p0, "enter already in progress"

    invoke-static {v3, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x2

    return p0

    :cond_22
    :try_start_22
    invoke-static {}, Lorg/ichthys/abyss/Enter;->ready()Z

    move-result v6
    :try_end_26
    .catchall {:try_start_22 .. :try_end_26} :catchall_f8

    if-nez v6, :cond_2f

    invoke-static {v4}, Lorg/ichthys/abyss/BootReceiver;->setEntering(Z)V

    invoke-virtual {v1, v4}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    return v5

    :cond_2f
    :try_start_2f
    invoke-static {p0}, Lorg/ichthys/abyss/Enter;->inCall(Landroid/content/Context;)Z

    move-result v6

    const/4 v7, 0x4

    if-eqz v6, :cond_42

    const-string p0, "enter refused: a call is going on"

    invoke-static {v3, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_3b
    .catchall {:try_start_2f .. :try_end_3b} :catchall_f8

    :goto_3b
    invoke-static {v4}, Lorg/ichthys/abyss/BootReceiver;->setEntering(Z)V

    invoke-virtual {v1, v4}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    return v7

    :cond_42
    :try_start_42
    const-string v6, "testing"

    const-string v8, "persist.sys.gpudrv.trial"

    invoke-static {v8, v0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v6, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_7e

    const-string v6, "0"

    const-string v8, "ro.gpudrv.rootfree"

    invoke-static {v8, v0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v6, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_7e

    const-string v6, "init.svc.gpudrv_settle"

    invoke-static {v6, v0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_72

    const-string v6, "running"

    invoke-virtual {v6, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7e

    :cond_72
    const-string p0, "enter refused during GPU driver trial"

    invoke-static {v3, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_77
    .catchall {:try_start_42 .. :try_end_77} :catchall_f8

    invoke-static {v4}, Lorg/ichthys/abyss/BootReceiver;->setEntering(Z)V

    invoke-virtual {v1, v4}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    return v5

    :cond_7e
    :try_start_7e
    invoke-static {v5}, Lorg/ichthys/abyss/BootReceiver;->setEntering(Z)V

    invoke-static {p0}, Lorg/ichthys/abyss/GoDark;->apply(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_91

    invoke-static {p0}, Lorg/ichthys/abyss/Enter;->rollback(Landroid/content/Context;)V
    :try_end_8a
    .catchall {:try_start_7e .. :try_end_8a} :catchall_f8

    invoke-static {v4}, Lorg/ichthys/abyss/BootReceiver;->setEntering(Z)V

    invoke-virtual {v1, v4}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    return v5

    :cond_91
    :try_start_91
    invoke-static {}, Lorg/ichthys/abyss/Enter;->flushBatteryStats()V

    invoke-static {p0}, Lorg/ichthys/abyss/Enter;->inCall(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_9e

    invoke-static {p0}, Lorg/ichthys/abyss/Enter;->rollback(Landroid/content/Context;)V

    goto :goto_3b

    :cond_9e
    invoke-static {p0}, Lorg/ichthys/abyss/Enter;->owner(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_ae

    invoke-static {p0}, Lorg/ichthys/abyss/Enter;->rollback(Landroid/content/Context;)V
    :try_end_a7
    .catchall {:try_start_91 .. :try_end_a7} :catchall_f8

    invoke-static {v4}, Lorg/ichthys/abyss/BootReceiver;->setEntering(Z)V

    invoke-virtual {v1, v4}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    return v2

    :cond_ae
    :try_start_ae
    const-string v0, "sys.abyss.request"

    const-string v2, "enter"

    invoke-static {v0, v2}, Landroid/os/SystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_b5
    .catch Ljava/lang/RuntimeException; {:try_start_ae .. :try_end_b5} :catch_e6
    .catchall {:try_start_ae .. :try_end_b5} :catchall_f8

    :try_start_b5
    const-string v0, "requested enter"

    invoke-static {v3, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const-wide/16 v6, 0x1388

    invoke-static {v6, v7}, Landroid/os/SystemClock;->sleep(J)V

    invoke-static {}, Lorg/ichthys/abyss/Enter;->ready()Z

    move-result v0

    if-nez v0, :cond_d7

    invoke-static {}, Lorg/ichthys/abyss/Enter;->state()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0
    :try_end_cd
    .catchall {:try_start_b5 .. :try_end_cd} :catchall_f8

    if-eqz v0, :cond_d0

    goto :goto_d7

    :cond_d0
    invoke-static {v4}, Lorg/ichthys/abyss/BootReceiver;->setEntering(Z)V

    invoke-virtual {v1, v4}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    return v4

    :cond_d7
    :goto_d7
    :try_start_d7
    const-string v0, "init did not pick up the enter request within 5000 ms"

    invoke-static {v3, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {p0}, Lorg/ichthys/abyss/Enter;->rollback(Landroid/content/Context;)V
    :try_end_df
    .catchall {:try_start_d7 .. :try_end_df} :catchall_f8

    invoke-static {v4}, Lorg/ichthys/abyss/BootReceiver;->setEntering(Z)V

    invoke-virtual {v1, v4}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    return v5

    :catch_e6
    move-exception v0

    :try_start_e7
    const-string v1, "setprop sys.abyss.request failed"

    invoke-static {v3, v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    invoke-static {p0}, Lorg/ichthys/abyss/Enter;->rollback(Landroid/content/Context;)V
    :try_end_ef
    .catchall {:try_start_e7 .. :try_end_ef} :catchall_f8

    invoke-static {v4}, Lorg/ichthys/abyss/BootReceiver;->setEntering(Z)V

    sget-object p0, Lorg/ichthys/abyss/Enter;->sInFlight:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p0, v4}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    return v5

    :catchall_f8
    move-exception p0

    invoke-static {v4}, Lorg/ichthys/abyss/BootReceiver;->setEntering(Z)V

    sget-object v0, Lorg/ichthys/abyss/Enter;->sInFlight:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0, v4}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    throw p0
.end method

.method static rollback(Landroid/content/Context;)V
    .registers 6

    const-string v0, ""

    const-string v1, "AbyssEntry"

    const-string v2, "sys.abyss.request"

    :try_start_6
    const-string v3, "enter"

    invoke-static {v2, v0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1c

    invoke-static {v2, v0}, Landroid/os/SystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_15
    .catch Ljava/lang/RuntimeException; {:try_start_6 .. :try_end_15} :catch_16

    goto :goto_1c

    :catch_16
    move-exception v0

    const-string v2, "could not withdraw sys.abyss.request"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_1c
    :goto_1c
    invoke-static {p0}, Lorg/ichthys/abyss/GoDark;->restore(Landroid/content/Context;)V

    invoke-static {}, Lorg/ichthys/abyss/WifiHandoff;->clear()V

    invoke-static {}, Lorg/ichthys/abyss/MobileHandoff;->clear()V

    invoke-static {}, Lorg/ichthys/abyss/BtHandoff;->clear()V

    invoke-static {}, Lorg/ichthys/abyss/GoDarkHandoff;->clear()V

    const-string p0, "enter rolled back: radios and double-tap wake restored, hand-overs deleted"

    invoke-static {v1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method static state()Ljava/lang/String;
    .registers 2

    const-string v0, "sys.abyss.state"

    const-string v1, ""

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static systemUser(Landroid/content/Context;)Z
    .registers 4

    const/4 v0, 0x0

    :try_start_1
    const-class v1, Landroid/os/UserManager;

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/os/UserManager;

    if-eqz p0, :cond_13

    invoke-virtual {p0}, Landroid/os/UserManager;->isSystemUser()Z

    move-result p0
    :try_end_f
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_f} :catch_14

    if-eqz p0, :cond_13

    const/4 p0, 0x1

    return p0

    :cond_13
    return v0

    :catch_14
    move-exception p0

    const-string v1, "AbyssEntry"

    const-string v2, "user check failed"

    invoke-static {v1, v2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return v0
.end method
