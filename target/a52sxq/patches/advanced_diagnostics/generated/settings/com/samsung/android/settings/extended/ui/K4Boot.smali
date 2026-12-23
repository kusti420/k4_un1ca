.class public final Lcom/samsung/android/settings/extended/ui/K4Boot;
.super Landroid/content/BroadcastReceiver;
.source "K4Boot.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/samsung/android/settings/extended/ui/K4Boot$Console;
    }
.end annotation


# static fields
.field private static final CHANNEL:Ljava/lang/String; = "k4_restart_reminder"

.field private static final CONSOLE:I = 0x2ee0

.field private static final NOTICE:I = 0x4b3401

.field static final OWNER_DEFAULT:Z

.field private static final TAG:Ljava/lang/String; = "K4Boot"

.field static consoles:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 32
    const-string v0, "owner_default_off"

    invoke-static {v0}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result v0

    sput-boolean v0, Lcom/samsung/android/settings/extended/ui/K4Boot;->OWNER_DEFAULT:Z

    .line 35
    const-string v0, "/sys/fs/pstore/console-ramoops-0"

    const-string v1, "/sys/fs/pstore/console-ramoops"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/settings/extended/ui/K4Boot;->consoles:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 26
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method

.method private static bootTime()J
    .registers 4

    .line 72
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    sub-long/2addr v0, v2

    return-wide v0
.end method

.method private static captureFacts(Landroid/content/Context;)Ljava/lang/String;
    .registers 2

    .line 140
    :try_start_0
    invoke-static {p0}, Lcom/samsung/android/settings/extended/ui/K4DeviceFacts;->summary(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/samsung/android/settings/extended/ui/K4Boot;->checkedFacts(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_8
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_8} :catch_9
    .catch Ljava/lang/LinkageError; {:try_start_0 .. :try_end_8} :catch_9

    return-object p0

    .line 141
    :catch_9
    move-exception p0

    .line 142
    const-string p0, "K4Boot"

    const-string v0, "Boot device facts unavailable"

    invoke-static {p0, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 143
    const-string p0, "unknown"

    return-object p0
.end method

.method private static checkedFacts(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 135
    if-eqz p0, :cond_17

    .line 134
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_17

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x2000

    if-gt v0, v1, :cond_17

    .line 135
    invoke-static {p0}, Lcom/samsung/android/settings/extended/ui/K4DeviceFacts;->valid(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_17

    goto :goto_19

    :cond_17
    const-string p0, "unknown"

    .line 134
    :goto_19
    return-object p0
.end method

.method static declared-synchronized clear(Landroid/content/Context;)V
    .registers 3

    const-class v0, Lcom/samsung/android/settings/extended/ui/K4Boot;

    monitor-enter v0

    .line 63
    const/4 v1, 0x0

    :try_start_4
    invoke-static {p0, v1}, Lcom/samsung/android/settings/extended/ui/K4Boot;->enable(Landroid/content/Context;Z)V

    .line 64
    invoke-static {p0}, Lcom/samsung/android/settings/extended/ui/K4Boot;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->clear()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    move-result p0
    :try_end_17
    .catchall {:try_start_4 .. :try_end_17} :catchall_23

    if-eqz p0, :cond_1b

    .line 65
    monitor-exit v0

    return-void

    .line 64
    :cond_1b
    :try_start_1b
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v1, "History clear failed"

    invoke-direct {p0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 62
    :catchall_23
    move-exception p0

    monitor-exit v0
    :try_end_25
    .catchall {:try_start_1b .. :try_end_25} :catchall_23

    throw p0
.end method

.method private static consoleBlock(Ljava/lang/String;Ljava/lang/String;IZ)Ljava/lang/String;
    .registers 14

    .line 362
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 364
    const-string v1, "\n"

    invoke-virtual {p1, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 365
    const/4 v2, 0x0

    aget-object v3, p1, v2

    const-string v4, "[0-9]{1,7}"

    invoke-virtual {v3, v4}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v3

    const-string v4, "unknown"

    if-eqz v3, :cond_1b

    aget-object v3, p1, v2

    goto :goto_1c

    :cond_1b
    move-object v3, v4

    .line 366
    :goto_1c
    array-length v5, p1

    .line 367
    :goto_1d
    const/4 v6, 0x1

    if-le v5, v6, :cond_43

    add-int/lit8 v7, v5, -0x1

    aget-object v8, p1, v7

    const-string v9, "[a-zA-Z0-9._,:@=-]+"

    invoke-virtual {v8, v9}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_43

    aget-object v7, p1, v7

    .line 368
    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v7

    add-int/2addr v7, v2

    add-int/lit8 v7, v7, 0x16

    if-gt v7, p2, :cond_43

    add-int/lit8 v5, v5, -0x1

    aget-object v6, p1, v5

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v6

    add-int/lit8 v6, v6, 0x16

    add-int/2addr v2, v6

    goto :goto_1d

    .line 369
    :cond_43
    move p2, v5

    :goto_44
    array-length v2, p1

    if-ge p2, v2, :cond_68

    .line 370
    const-string v2, "previous_console_"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    sub-int v7, p2, v5

    add-int/2addr v7, v6

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const/16 v7, 0x3d

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v2

    aget-object v7, p1, p2

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const/16 v7, 0xa

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 369
    add-int/lit8 p2, p2, 0x1

    goto :goto_44

    .line 372
    :cond_68
    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_71

    const-string p1, "captured"

    goto :goto_77

    :cond_71
    if-eqz p3, :cond_76

    const-string p1, "off"

    goto :goto_77

    :cond_76
    move-object p1, v4

    .line 373
    :goto_77
    const-string p2, "[A-Za-z0-9_]{1,80}"

    invoke-virtual {p0, p2}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_80

    goto :goto_81

    :cond_80
    move-object p0, v4

    .line 375
    :goto_81
    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    const-string p3, ""

    if-eqz p2, :cond_8b

    move-object p2, p3

    goto :goto_9e

    :cond_8b
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\nconsole_lines_omitted="

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 376
    :goto_9e
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v2

    if-lez v2, :cond_a6

    const-string p3, "\nprevious_console_encoding=space:_,slash::,plus:@,other:-"

    :cond_a6
    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "last_kmsg_entry="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v2, "\nprevious_console="

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 373
    return-object p0
.end method

.method private static count(Landroid/content/Context;)I
    .registers 3

    .line 68
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string v0, "boot_count"

    const/4 v1, -0x1

    invoke-static {p0, v0, v1}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result p0

    return p0
.end method

.method static declared-synchronized enable(Landroid/content/Context;Z)V
    .registers 7

    const-class v0, Lcom/samsung/android/settings/extended/ui/K4Boot;

    monitor-enter v0

    .line 49
    :try_start_3
    invoke-static {}, Landroid/os/Process;->myUid()I

    move-result v1

    const/16 v2, 0x3e8

    if-ne v1, v2, :cond_3d

    .line 50
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    new-instance v2, Landroid/content/ComponentName;

    const-class v3, Lcom/samsung/android/settings/extended/ui/K4Boot;

    invoke-direct {v2, p0, v3}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 51
    const/4 v3, 0x1

    if-eqz p1, :cond_1b

    move v4, v3

    goto :goto_1c

    .line 52
    :cond_1b
    const/4 v4, 0x2

    :goto_1c
    nop

    .line 50
    invoke-virtual {v1, v2, v4, v3}, Landroid/content/pm/PackageManager;->setComponentEnabledSetting(Landroid/content/ComponentName;II)V
    :try_end_20
    .catchall {:try_start_3 .. :try_end_20} :catchall_45

    .line 53
    if-nez p1, :cond_3b

    .line 55
    :try_start_22
    const-class p1, Landroid/app/NotificationManager;

    invoke-virtual {p0, p1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/NotificationManager;

    const-string p1, "K4Boot"

    const v1, 0x4b3401

    invoke-virtual {p0, p1, v1}, Landroid/app/NotificationManager;->cancel(Ljava/lang/String;I)V
    :try_end_32
    .catch Ljava/lang/RuntimeException; {:try_start_22 .. :try_end_32} :catch_33
    .catchall {:try_start_22 .. :try_end_32} :catchall_45

    .line 58
    goto :goto_3b

    .line 56
    :catch_33
    move-exception p0

    .line 57
    :try_start_34
    const-string p0, "K4Boot"

    const-string p1, "Reminder cancellation unavailable"

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_3b
    .catchall {:try_start_34 .. :try_end_3b} :catchall_45

    .line 60
    :cond_3b
    :goto_3b
    monitor-exit v0

    return-void

    .line 49
    :cond_3d
    :try_start_3d
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Owner only"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 48
    :catchall_45
    move-exception p0

    monitor-exit v0
    :try_end_47
    .catchall {:try_start_3d .. :try_end_47} :catchall_45

    throw p0
.end method

.method static enabled(Landroid/content/Context;)Z
    .registers 5

    .line 42
    invoke-static {}, Landroid/os/Process;->myUid()I

    move-result v0

    const/16 v1, 0x3e8

    const/4 v2, 0x0

    if-eq v0, v1, :cond_a

    return v2

    .line 43
    :cond_a
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    new-instance v1, Landroid/content/ComponentName;

    const-class v3, Lcom/samsung/android/settings/extended/ui/K4Boot;

    invoke-direct {v1, p0, v3}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManager;->getComponentEnabledSetting(Landroid/content/ComponentName;)I

    move-result p0

    .line 44
    const/4 v0, 0x1

    if-eq p0, v0, :cond_22

    sget-boolean v1, Lcom/samsung/android/settings/extended/ui/K4Boot;->OWNER_DEFAULT:Z

    if-eqz v1, :cond_23

    if-nez p0, :cond_23

    :cond_22
    move v2, v0

    :cond_23
    return v2
.end method

.method private static factsBlock(Landroid/content/SharedPreferences;ILjava/lang/String;)Ljava/lang/String;
    .registers 9

    .line 158
    invoke-static {p0, p1}, Lcom/samsung/android/settings/extended/ui/K4Boot;->storedFacts(Landroid/content/SharedPreferences;I)Ljava/lang/String;

    move-result-object p0

    .line 159
    if-nez p1, :cond_9

    const-string p1, "boot_device_"

    goto :goto_b

    :cond_9
    const-string p1, "previous_boot_device_"

    .line 160
    :goto_b
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_25

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "capture=not_captured\n"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 161
    :cond_25
    const-string v0, "unknown"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_41

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "capture=unknown\n"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 162
    :cond_41
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, "capture="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const/16 v0, 0xa

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object p2

    .line 163
    const-string v1, "\n"

    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    array-length v1, p0

    const/4 v2, 0x0

    :goto_5e
    if-ge v2, v1, :cond_7a

    aget-object v3, p0, v2

    .line 164
    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "device."

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    invoke-virtual {v3, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 163
    add-int/lit8 v2, v2, 0x1

    goto :goto_5e

    .line 166
    :cond_7a
    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static file(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 291
    :try_start_0
    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, p0}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_5} :catch_17
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_5} :catch_17

    .line 292
    :try_start_5
    invoke-static {v0}, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->read(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object p0
    :try_end_9
    .catchall {:try_start_5 .. :try_end_9} :catchall_d

    .line 293
    :try_start_9
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_c
    .catch Ljava/io/IOException; {:try_start_9 .. :try_end_c} :catch_17
    .catch Ljava/lang/RuntimeException; {:try_start_9 .. :try_end_c} :catch_17

    .line 292
    return-object p0

    .line 291
    :catchall_d
    move-exception p0

    :try_start_e
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_11
    .catchall {:try_start_e .. :try_end_11} :catchall_12

    goto :goto_16

    :catchall_12
    move-exception v0

    :try_start_13
    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_16
    throw p0
    :try_end_17
    .catch Ljava/io/IOException; {:try_start_13 .. :try_end_17} :catch_17
    .catch Ljava/lang/RuntimeException; {:try_start_13 .. :try_end_17} :catch_17

    .line 293
    :catch_17
    move-exception p0

    .line 294
    const-string p0, "unavailable"

    return-object p0
.end method

.method private static lastLog(Lcom/samsung/android/settings/extended/ui/K4Boot$Console;)Ljava/lang/String;
    .registers 3

    .line 307
    const-string v0, "/sys/fs/pstore/pmsg-ramoops-0"

    invoke-static {v0}, Lcom/samsung/android/settings/extended/ui/K4Boot;->file(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 308
    const-string v1, "unavailable"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2a

    const-string v1, "empty"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2a

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "\nlast_log_source=pmsg"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 309
    :cond_2a
    if-nez p0, :cond_2d

    goto :goto_44

    :cond_2d
    invoke-static {p0}, Lcom/samsung/android/settings/extended/ui/K4Boot;->signatures(Lcom/samsung/android/settings/extended/ui/K4Boot$Console;)Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "\nlast_log_source=system_last_kmsg"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_44
    return-object v0
.end method

.method private static prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .registers 3

    .line 38
    const-string v0, "k4_restart_history"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method

.method private static previousWlan(Lcom/samsung/android/settings/extended/ui/K4Boot$Console;)Ljava/lang/String;
    .registers 6

    .line 214
    sget-object v0, Lcom/samsung/android/settings/extended/ui/K4Boot;->consoles:[Ljava/lang/String;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_4
    if-ge v2, v1, :cond_23

    aget-object v3, v0, v2

    .line 215
    :try_start_8
    new-instance v4, Ljava/io/FileInputStream;

    invoke-direct {v4, v3}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V
    :try_end_d
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_d} :catch_1f
    .catch Ljava/lang/RuntimeException; {:try_start_8 .. :try_end_d} :catch_1f

    .line 216
    :try_start_d
    invoke-static {v4}, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->wlan(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object v3
    :try_end_11
    .catchall {:try_start_d .. :try_end_11} :catchall_15

    .line 217
    :try_start_11
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V
    :try_end_14
    .catch Ljava/io/IOException; {:try_start_11 .. :try_end_14} :catch_1f
    .catch Ljava/lang/RuntimeException; {:try_start_11 .. :try_end_14} :catch_1f

    .line 216
    return-object v3

    .line 215
    :catchall_15
    move-exception v3

    :try_start_16
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V
    :try_end_19
    .catchall {:try_start_16 .. :try_end_19} :catchall_1a

    goto :goto_1e

    :catchall_1a
    move-exception v4

    :try_start_1b
    invoke-virtual {v3, v4}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1e
    throw v3
    :try_end_1f
    .catch Ljava/io/IOException; {:try_start_1b .. :try_end_1f} :catch_1f
    .catch Ljava/lang/RuntimeException; {:try_start_1b .. :try_end_1f} :catch_1f

    .line 217
    :catch_1f
    move-exception v3

    .line 214
    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    .line 221
    :cond_23
    if-eqz p0, :cond_3f

    .line 223
    :try_start_25
    new-instance v0, Ljava/io/ByteArrayInputStream;

    iget-object p0, p0, Lcom/samsung/android/settings/extended/ui/K4Boot$Console;->text:Ljava/lang/String;

    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p0, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    invoke-static {v0}, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->wlan(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object p0
    :try_end_36
    .catch Ljava/io/IOException; {:try_start_25 .. :try_end_36} :catch_37
    .catch Ljava/lang/RuntimeException; {:try_start_25 .. :try_end_36} :catch_37

    return-object p0

    .line 224
    :catch_37
    move-exception p0

    .line 225
    const-string p0, "K4Boot"

    const-string v0, "Saved console unreadable"

    invoke-static {p0, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 228
    :cond_3f
    const-string p0, "unavailable"

    return-object p0
.end method

.method private static property(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 77
    const-string v0, ""

    :try_start_2
    invoke-static {p0}, Landroid/os/SemSystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_6
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_6} :catch_b
    .catch Ljava/lang/LinkageError; {:try_start_2 .. :try_end_6} :catch_b

    .line 78
    if-nez p0, :cond_9

    goto :goto_a

    :cond_9
    move-object v0, p0

    :goto_a
    return-object v0

    .line 79
    :catch_b
    move-exception p0

    .line 80
    const-string p0, "K4Boot"

    const-string v1, "Restart property unavailable"

    invoke-static {p0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 81
    return-object v0
.end method

.method private static reason()Ljava/lang/String;
    .registers 3

    .line 87
    const-string v0, "sys.k4.reset_reason"

    invoke-static {v0}, Lcom/samsung/android/settings/extended/ui/K4Boot;->property(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "sys.boot.reason"

    invoke-static {v1}, Lcom/samsung/android/settings/extended/ui/K4Boot;->property(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 88
    const-string v2, "ro.boot.bootreason"

    invoke-static {v2}, Lcom/samsung/android/settings/extended/ui/K4Boot;->property(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    filled-new-array {v0, v1, v2}, [Ljava/lang/String;

    move-result-object v0

    .line 87
    invoke-static {v0}, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->reason([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static declared-synchronized record(Landroid/content/Context;)V
    .registers 16

    const-class v0, Lcom/samsung/android/settings/extended/ui/K4Boot;

    monitor-enter v0

    .line 104
    :try_start_3
    invoke-static {p0}, Lcom/samsung/android/settings/extended/ui/K4Boot;->enabled(Landroid/content/Context;)Z

    move-result v1
    :try_end_7
    .catchall {:try_start_3 .. :try_end_7} :catchall_137

    if-nez v1, :cond_b

    monitor-exit v0

    return-void

    .line 105
    :cond_b
    :try_start_b
    invoke-static {p0}, Lcom/samsung/android/settings/extended/ui/K4Boot;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 106
    invoke-static {p0}, Lcom/samsung/android/settings/extended/ui/K4Boot;->count(Landroid/content/Context;)I

    move-result v2

    .line 107
    if-ltz v2, :cond_20

    const-string v3, "boot"

    const/4 v4, -0x1

    invoke-interface {v1, v3, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3
    :try_end_1c
    .catchall {:try_start_b .. :try_end_1c} :catchall_137

    if-ne v2, v3, :cond_20

    monitor-exit v0

    return-void

    .line 108
    :cond_20
    :try_start_20
    invoke-static {}, Lcom/samsung/android/settings/extended/ui/K4Boot;->reason()Ljava/lang/String;

    move-result-object v3

    .line 109
    const-string v4, "ro.build.version.rom_release"

    invoke-static {v4}, Lcom/samsung/android/settings/extended/ui/K4Boot;->property(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->release(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 110
    invoke-static {}, Lcom/samsung/android/settings/extended/ui/K4Boot;->bootTime()J

    move-result-wide v5

    const-wide/16 v7, 0x3e8

    div-long/2addr v5, v7

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ":"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 111
    const-string v6, "events"

    const-string v7, ""

    invoke-interface {v1, v6, v7}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, ","

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x0

    invoke-static {v6, v7}, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->history(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v6

    .line 112
    const-string v7, "versions"

    const-string v8, ""

    invoke-interface {v1, v7, v8}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v8, ","

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const/4 v7, 0x1

    invoke-static {v5, v7}, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->history(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v5

    .line 113
    invoke-static {v3}, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->unexpected(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_a3

    invoke-static {p0}, Lcom/samsung/android/settings/extended/ui/K4Boot;->remind(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    goto :goto_a5

    :cond_a3
    const-string v3, "not_needed"

    .line 114
    :goto_a5
    invoke-static {p0}, Lcom/samsung/android/settings/extended/ui/K4Boot;->savedConsole(Landroid/content/Context;)Lcom/samsung/android/settings/extended/ui/K4Boot$Console;

    move-result-object v7

    .line 115
    invoke-static {v7}, Lcom/samsung/android/settings/extended/ui/K4Boot;->previousWlan(Lcom/samsung/android/settings/extended/ui/K4Boot$Console;)Ljava/lang/String;

    move-result-object v8

    .line 116
    if-nez v7, :cond_b2

    const-string v9, ""

    goto :goto_ba

    :cond_b2
    iget-object v9, v7, Lcom/samsung/android/settings/extended/ui/K4Boot$Console;->text:Ljava/lang/String;

    const/16 v10, 0x2ee0

    invoke-static {v9, v10}, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->console(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v9

    .line 117
    :goto_ba
    const-string v10, "sys.k4.reset_raw"

    invoke-static {v10}, Lcom/samsung/android/settings/extended/ui/K4Boot;->property(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-static {v10}, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->raw(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 119
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v11

    .line 120
    const/16 v12, 0xb

    :goto_ca
    if-lez v12, :cond_eb

    .line 121
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "device_"

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    add-int/lit8 v14, v12, -0x1

    invoke-static {v1, v14}, Lcom/samsung/android/settings/extended/ui/K4Boot;->storedFacts(Landroid/content/SharedPreferences;I)Ljava/lang/String;

    move-result-object v14

    invoke-interface {v11, v13, v14}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 120
    add-int/lit8 v12, v12, -0x1

    goto :goto_ca

    .line 124
    :cond_eb
    const-string v1, "device_0"

    invoke-static {p0}, Lcom/samsung/android/settings/extended/ui/K4Boot;->captureFacts(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    invoke-interface {v11, v1, p0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v1, "console"

    .line 125
    invoke-interface {p0, v1, v9}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v1, "console_tag"

    if-nez v7, :cond_102

    const-string v7, ""

    goto :goto_104

    :cond_102
    iget-object v7, v7, Lcom/samsung/android/settings/extended/ui/K4Boot$Console;->tag:Ljava/lang/String;

    :goto_104
    invoke-interface {p0, v1, v7}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v1, "boot"

    .line 126
    invoke-interface {p0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v1, "boot_release"

    invoke-interface {p0, v1, v4}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v1, "events"

    invoke-interface {p0, v1, v6}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v1, "versions"

    .line 127
    invoke-interface {p0, v1, v5}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v1, "notice"

    invoke-interface {p0, v1, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v1, "prev_wlan"

    .line 128
    invoke-interface {p0, v1, v8}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v1, "prev_reset_raw"

    invoke-interface {p0, v1, v10}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_135
    .catchall {:try_start_20 .. :try_end_135} :catchall_137

    .line 129
    monitor-exit v0

    return-void

    .line 103
    :catchall_137
    move-exception p0

    :try_start_138
    monitor-exit v0
    :try_end_139
    .catchall {:try_start_138 .. :try_end_139} :catchall_137

    throw p0
.end method

.method private static remind(Landroid/content/Context;)Ljava/lang/String;
    .registers 10

    .line 185
    const-string v0, "K4Boot"

    const-string v1, "k4_restart_reminder"

    :try_start_4
    const-class v2, Landroid/app/NotificationManager;

    invoke-virtual {p0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/app/NotificationManager;

    .line 186
    invoke-virtual {v2}, Landroid/app/NotificationManager;->areNotificationsEnabled()Z

    move-result v3
    :try_end_10
    .catch Ljava/lang/RuntimeException; {:try_start_4 .. :try_end_10} :catch_82

    const-string v4, "blocked"

    if-nez v3, :cond_15

    return-object v4

    .line 187
    :cond_15
    :try_start_15
    invoke-static {p0}, Lcom/samsung/android/settings/extended/ui/K4Boot;->reminderText(Landroid/content/Context;)[Ljava/lang/String;

    move-result-object v3

    .line 188
    new-instance v5, Landroid/app/NotificationChannel;

    const/4 v6, 0x0

    aget-object v7, v3, v6

    const/4 v8, 0x2

    invoke-direct {v5, v1, v7, v8}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    .line 190
    const/4 v7, 0x0

    invoke-virtual {v5, v7, v7}, Landroid/app/NotificationChannel;->setSound(Landroid/net/Uri;Landroid/media/AudioAttributes;)V

    .line 191
    invoke-virtual {v5, v6}, Landroid/app/NotificationChannel;->enableVibration(Z)V

    .line 192
    invoke-virtual {v5, v6}, Landroid/app/NotificationChannel;->setShowBadge(Z)V

    .line 193
    invoke-virtual {v2, v5}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V

    .line 194
    invoke-virtual {v2, v1}, Landroid/app/NotificationManager;->getNotificationChannel(Ljava/lang/String;)Landroid/app/NotificationChannel;

    move-result-object v5

    invoke-virtual {v5}, Landroid/app/NotificationChannel;->getImportance()I

    move-result v5

    if-nez v5, :cond_3a

    .line 195
    return-object v4

    .line 196
    :cond_3a
    new-instance v4, Landroid/content/Intent;

    invoke-direct {v4}, Landroid/content/Intent;-><init>()V

    const-string v5, "com.samsung.android.settings.extended.ui.K4DiagnosticsActivity"

    invoke-virtual {v4, p0, v5}, Landroid/content/Intent;->setClassName(Landroid/content/Context;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v4

    .line 198
    const/high16 v5, 0x4000000

    const v6, 0x4b3401

    invoke-static {p0, v6, v4, v5}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v4

    .line 199
    new-instance v5, Landroid/app/Notification$Builder;

    invoke-direct {v5, p0, v1}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 200
    const p0, 0x1080078

    invoke-virtual {v5, p0}, Landroid/app/Notification$Builder;->setSmallIcon(I)Landroid/app/Notification$Builder;

    move-result-object p0

    const/4 v1, 0x1

    aget-object v5, v3, v1

    .line 201
    invoke-virtual {p0, v5}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object p0

    aget-object v3, v3, v8

    .line 202
    invoke-virtual {p0, v3}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object p0

    .line 203
    invoke-virtual {p0, v4}, Landroid/app/Notification$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    move-result-object p0

    invoke-virtual {p0, v1}, Landroid/app/Notification$Builder;->setAutoCancel(Z)Landroid/app/Notification$Builder;

    move-result-object p0

    invoke-virtual {p0, v1}, Landroid/app/Notification$Builder;->setOnlyAlertOnce(Z)Landroid/app/Notification$Builder;

    move-result-object p0

    .line 204
    const/4 v1, -0x1

    invoke-virtual {p0, v1}, Landroid/app/Notification$Builder;->setVisibility(I)Landroid/app/Notification$Builder;

    move-result-object p0

    invoke-virtual {p0}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object p0

    .line 205
    invoke-virtual {v2, v0, v6, p0}, Landroid/app/NotificationManager;->notify(Ljava/lang/String;ILandroid/app/Notification;)V

    .line 206
    const-string p0, "posted"
    :try_end_81
    .catch Ljava/lang/RuntimeException; {:try_start_15 .. :try_end_81} :catch_82

    return-object p0

    .line 207
    :catch_82
    move-exception p0

    .line 208
    const-string p0, "Reminder unavailable"

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 209
    const-string p0, "unavailable"

    return-object p0
.end method

.method private static reminderText(Landroid/content/Context;)[Ljava/lang/String;
    .registers 3

    .line 170
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Configuration;->getLocales()Landroid/os/LocaleList;

    move-result-object p0

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/os/LocaleList;->get(I)Ljava/util/Locale;

    move-result-object p0

    .line 171
    if-nez p0, :cond_16

    const-string p0, ""

    goto :goto_1a

    :cond_16
    invoke-virtual {p0}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object p0

    :goto_1a
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v1

    sparse-switch v1, :sswitch_data_c2

    :cond_21
    goto :goto_67

    :sswitch_22
    const-string v0, "tr"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_21

    const/4 v0, 0x6

    goto :goto_68

    :sswitch_2c
    const-string v0, "ru"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_21

    const/4 v0, 0x5

    goto :goto_68

    :sswitch_36
    const-string v0, "ja"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_21

    const/4 v0, 0x4

    goto :goto_68

    :sswitch_40
    const-string v0, "fr"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_21

    const/4 v0, 0x3

    goto :goto_68

    :sswitch_4a
    const-string v0, "es"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_21

    const/4 v0, 0x2

    goto :goto_68

    :sswitch_54
    const-string v0, "de"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_21

    const/4 v0, 0x1

    goto :goto_68

    :sswitch_5e
    const-string v1, "ar"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_21

    goto :goto_68

    :goto_67
    const/4 v0, -0x1

    :goto_68
    packed-switch v0, :pswitch_data_e0

    .line 179
    const-string p0, "Unexpected restart"

    const-string v0, "Save a diagnostic report?"

    const-string v1, "Unexpected restarts"

    filled-new-array {v1, p0, v0}, [Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 178
    :pswitch_76
    const-string p0, "Beklenmeyen yeniden ba\u015flatma"

    const-string v0, "Tan\u0131lama raporu kaydedilsin mi?"

    const-string v1, "Beklenmeyen yeniden ba\u015flatmalar"

    filled-new-array {v1, p0, v0}, [Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 177
    :pswitch_81
    const-string p0, "\u041d\u0435\u043e\u0436\u0438\u0434\u0430\u043d\u043d\u0430\u044f \u043f\u0435\u0440\u0435\u0437\u0430\u0433\u0440\u0443\u0437\u043a\u0430"

    const-string v0, "\u0421\u043e\u0445\u0440\u0430\u043d\u0438\u0442\u044c \u0434\u0438\u0430\u0433\u043d\u043e\u0441\u0442\u0438\u0447\u0435\u0441\u043a\u0438\u0439 \u043e\u0442\u0447\u0451\u0442?"

    const-string v1, "\u041d\u0435\u043e\u0436\u0438\u0434\u0430\u043d\u043d\u044b\u0435 \u043f\u0435\u0440\u0435\u0437\u0430\u0433\u0440\u0443\u0437\u043a\u0438"

    filled-new-array {v1, p0, v0}, [Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 176
    :pswitch_8c
    const-string p0, "\u8a3a\u65ad\u30ec\u30dd\u30fc\u30c8\u3092\u4fdd\u5b58\u3057\u307e\u3059\u304b\uff1f"

    const-string v0, "\u4e88\u671f\u3057\u306a\u3044\u518d\u8d77\u52d5"

    filled-new-array {v0, v0, p0}, [Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 175
    :pswitch_95
    const-string p0, "Red\u00e9marrage inattendu"

    const-string v0, "Enregistrer un rapport de diagnostic ?"

    const-string v1, "Red\u00e9marrages inattendus"

    filled-new-array {v1, p0, v0}, [Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 174
    :pswitch_a0
    const-string p0, "Reinicio inesperado"

    const-string v0, "\u00bfGuardar un informe de diagn\u00f3stico?"

    const-string v1, "Reinicios inesperados"

    filled-new-array {v1, p0, v0}, [Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 173
    :pswitch_ab
    const-string p0, "Unerwarteter Neustart"

    const-string v0, "Diagnosebericht speichern?"

    const-string v1, "Unerwartete Neustarts"

    filled-new-array {v1, p0, v0}, [Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 172
    :pswitch_b6
    const-string p0, "\u0625\u0639\u0627\u062f\u0629 \u062a\u0634\u063a\u064a\u0644 \u063a\u064a\u0631 \u0645\u062a\u0648\u0642\u0639\u0629"

    const-string v0, "\u0647\u0644 \u062a\u0631\u064a\u062f \u062d\u0641\u0638 \u062a\u0642\u0631\u064a\u0631 \u062a\u0634\u062e\u064a\u0635\u064a\u061f"

    const-string v1, "\u0639\u0645\u0644\u064a\u0627\u062a \u0625\u0639\u0627\u062f\u0629 \u0627\u0644\u062a\u0634\u063a\u064a\u0644 \u063a\u064a\u0631 \u0627\u0644\u0645\u062a\u0648\u0642\u0639\u0629"

    filled-new-array {v1, p0, v0}, [Ljava/lang/String;

    move-result-object p0

    return-object p0

    nop

    :sswitch_data_c2
    .sparse-switch
        0xc31 -> :sswitch_5e
        0xc81 -> :sswitch_54
        0xcae -> :sswitch_4a
        0xccc -> :sswitch_40
        0xd37 -> :sswitch_36
        0xe43 -> :sswitch_2c
        0xe7e -> :sswitch_22
    .end sparse-switch

    :pswitch_data_e0
    .packed-switch 0x0
        :pswitch_b6
        :pswitch_ab
        :pswitch_a0
        :pswitch_95
        :pswitch_8c
        :pswitch_81
        :pswitch_76
    .end packed-switch
.end method

.method private static safe(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 381
    if-eqz p0, :cond_b

    const-string v0, "[a-z0-9_:,=]{1,600}"

    invoke-virtual {p0, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_b

    goto :goto_d

    :cond_b
    const-string p0, "unknown"

    :goto_d
    return-object p0
.end method

.method private static savedConsole(Landroid/content/Context;)Lcom/samsung/android/settings/extended/ui/K4Boot$Console;
    .registers 13

    .line 248
    const/4 v0, 0x0

    :try_start_1
    const-class v1, Landroid/os/DropBoxManager;

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/os/DropBoxManager;

    .line 249
    invoke-static {}, Lcom/samsung/android/settings/extended/ui/K4Boot;->bootTime()J

    move-result-wide v1

    const-wide/16 v3, 0x7d0

    sub-long/2addr v1, v3

    .line 250
    const/4 v3, 0x0

    const-wide/16 v4, -0x1

    move v6, v3

    :goto_14
    const/16 v7, 0x10

    if-ge v6, v7, :cond_3f

    .line 251
    const-string v7, "SYSTEM_BOOT"

    invoke-virtual {p0, v7, v1, v2}, Landroid/os/DropBoxManager;->getNextEntry(Ljava/lang/String;J)Landroid/os/DropBoxManager$Entry;

    move-result-object v1

    .line 252
    if-nez v1, :cond_26

    .line 254
    if-eqz v1, :cond_3f

    invoke-virtual {v1}, Landroid/os/DropBoxManager$Entry;->close()V
    :try_end_25
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_25} :catch_d5
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_25} :catch_d5

    goto :goto_3f

    .line 253
    :cond_26
    :try_start_26
    invoke-virtual {v1}, Landroid/os/DropBoxManager$Entry;->getTimeMillis()J

    move-result-wide v4
    :try_end_2a
    .catchall {:try_start_26 .. :try_end_2a} :catchall_33

    .line 254
    if-eqz v1, :cond_2f

    :try_start_2c
    invoke-virtual {v1}, Landroid/os/DropBoxManager$Entry;->close()V
    :try_end_2f
    .catch Ljava/io/IOException; {:try_start_2c .. :try_end_2f} :catch_d5
    .catch Ljava/lang/RuntimeException; {:try_start_2c .. :try_end_2f} :catch_d5

    .line 250
    :cond_2f
    add-int/lit8 v6, v6, 0x1

    move-wide v1, v4

    goto :goto_14

    .line 251
    :catchall_33
    move-exception p0

    if-eqz v1, :cond_3e

    :try_start_36
    invoke-virtual {v1}, Landroid/os/DropBoxManager$Entry;->close()V
    :try_end_39
    .catchall {:try_start_36 .. :try_end_39} :catchall_3a

    goto :goto_3e

    :catchall_3a
    move-exception v1

    :try_start_3b
    invoke-virtual {p0, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_3e
    :goto_3e
    throw p0

    .line 256
    :cond_3f
    :goto_3f
    const-wide/16 v1, 0x0

    cmp-long v1, v4, v1

    if-gez v1, :cond_46

    return-object v0

    .line 257
    :cond_46
    nop

    .line 258
    move-wide v1, v4

    :goto_48
    const/16 v6, 0x40

    if-ge v3, v6, :cond_d4

    .line 259
    invoke-virtual {p0, v0, v1, v2}, Landroid/os/DropBoxManager;->getNextEntry(Ljava/lang/String;J)Landroid/os/DropBoxManager$Entry;

    move-result-object v1
    :try_end_50
    .catch Ljava/io/IOException; {:try_start_3b .. :try_end_50} :catch_d5
    .catch Ljava/lang/RuntimeException; {:try_start_3b .. :try_end_50} :catch_d5

    .line 260
    if-eqz v1, :cond_cf

    :try_start_52
    invoke-virtual {v1}, Landroid/os/DropBoxManager$Entry;->getTimeMillis()J

    move-result-wide v6

    const-wide/32 v8, 0xea60

    add-long/2addr v8, v4

    cmp-long v2, v6, v8

    if-lez v2, :cond_60

    goto/16 :goto_cf

    .line 261
    :cond_60
    invoke-virtual {v1}, Landroid/os/DropBoxManager$Entry;->getTimeMillis()J

    move-result-wide v6

    .line 262
    invoke-virtual {v1}, Landroid/os/DropBoxManager$Entry;->getTag()Ljava/lang/String;

    move-result-object v2

    .line 263
    const-string v8, "SYSTEM_LAST_KMSG"

    invoke-virtual {v2, v8}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v8
    :try_end_6e
    .catchall {:try_start_52 .. :try_end_6e} :catchall_c3

    if-nez v8, :cond_76

    .line 271
    if-eqz v1, :cond_b3

    :goto_72
    :try_start_72
    invoke-virtual {v1}, Landroid/os/DropBoxManager$Entry;->close()V
    :try_end_75
    .catch Ljava/io/IOException; {:try_start_72 .. :try_end_75} :catch_d5
    .catch Ljava/lang/RuntimeException; {:try_start_72 .. :try_end_75} :catch_d5

    goto :goto_b3

    .line 264
    :cond_76
    :try_start_76
    invoke-virtual {v1}, Landroid/os/DropBoxManager$Entry;->getInputStream()Ljava/io/InputStream;

    move-result-object v8
    :try_end_7a
    .catchall {:try_start_76 .. :try_end_7a} :catchall_c3

    .line 265
    const-string v9, ""

    if-nez v8, :cond_80

    move-object v10, v9

    goto :goto_84

    :cond_80
    :try_start_80
    invoke-static {v8}, Lcom/samsung/android/settings/extended/ui/K4Boot;->whole(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object v10

    .line 266
    :goto_84
    invoke-virtual {v10}, Ljava/lang/String;->isEmpty()Z

    move-result v11

    if-nez v11, :cond_ab

    .line 267
    const-string p0, "\\s"

    invoke-virtual {v2, p0, v9}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 268
    new-instance v2, Lcom/samsung/android/settings/extended/ui/K4Boot$Console;

    const-string v3, "[A-Za-z0-9_]{1,80}"

    invoke-virtual {p0, v3}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_9b

    goto :goto_9d

    :cond_9b
    const-string p0, "unknown"

    :goto_9d
    invoke-direct {v2, p0, v10}, Lcom/samsung/android/settings/extended/ui/K4Boot$Console;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_a0
    .catchall {:try_start_80 .. :try_end_a0} :catchall_b7

    .line 270
    if-eqz v8, :cond_a5

    :try_start_a2
    invoke-virtual {v8}, Ljava/io/InputStream;->close()V
    :try_end_a5
    .catchall {:try_start_a2 .. :try_end_a5} :catchall_c3

    .line 271
    :cond_a5
    if-eqz v1, :cond_aa

    :try_start_a7
    invoke-virtual {v1}, Landroid/os/DropBoxManager$Entry;->close()V
    :try_end_aa
    .catch Ljava/io/IOException; {:try_start_a7 .. :try_end_aa} :catch_d5
    .catch Ljava/lang/RuntimeException; {:try_start_a7 .. :try_end_aa} :catch_d5

    .line 268
    :cond_aa
    return-object v2

    .line 270
    :cond_ab
    if-eqz v8, :cond_b0

    :try_start_ad
    invoke-virtual {v8}, Ljava/io/InputStream;->close()V
    :try_end_b0
    .catchall {:try_start_ad .. :try_end_b0} :catchall_c3

    .line 271
    :cond_b0
    if-eqz v1, :cond_b3

    goto :goto_72

    .line 258
    :cond_b3
    :goto_b3
    add-int/lit8 v3, v3, 0x1

    move-wide v1, v6

    goto :goto_48

    .line 264
    :catchall_b7
    move-exception p0

    if-eqz v8, :cond_c2

    :try_start_ba
    invoke-virtual {v8}, Ljava/io/InputStream;->close()V
    :try_end_bd
    .catchall {:try_start_ba .. :try_end_bd} :catchall_be

    goto :goto_c2

    :catchall_be
    move-exception v2

    :try_start_bf
    invoke-virtual {p0, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_c2
    :goto_c2
    throw p0
    :try_end_c3
    .catchall {:try_start_bf .. :try_end_c3} :catchall_c3

    .line 259
    :catchall_c3
    move-exception p0

    if-eqz v1, :cond_ce

    :try_start_c6
    invoke-virtual {v1}, Landroid/os/DropBoxManager$Entry;->close()V
    :try_end_c9
    .catchall {:try_start_c6 .. :try_end_c9} :catchall_ca

    goto :goto_ce

    :catchall_ca
    move-exception v1

    :try_start_cb
    invoke-virtual {p0, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_ce
    :goto_ce
    throw p0

    .line 271
    :cond_cf
    :goto_cf
    if-eqz v1, :cond_d4

    invoke-virtual {v1}, Landroid/os/DropBoxManager$Entry;->close()V
    :try_end_d4
    .catch Ljava/io/IOException; {:try_start_cb .. :try_end_d4} :catch_d5
    .catch Ljava/lang/RuntimeException; {:try_start_cb .. :try_end_d4} :catch_d5

    .line 275
    :cond_d4
    goto :goto_dd

    .line 273
    :catch_d5
    move-exception p0

    .line 274
    const-string p0, "K4Boot"

    const-string v1, "Saved console unavailable"

    invoke-static {p0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 276
    :goto_dd
    return-object v0
.end method

.method private static signatures(Lcom/samsung/android/settings/extended/ui/K4Boot$Console;)Ljava/lang/String;
    .registers 3

    .line 300
    :try_start_0
    new-instance v0, Ljava/io/ByteArrayInputStream;

    iget-object p0, p0, Lcom/samsung/android/settings/extended/ui/K4Boot$Console;->text:Ljava/lang/String;

    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p0, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    invoke-static {v0}, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->read(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object p0
    :try_end_11
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_11} :catch_12
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_11} :catch_12

    return-object p0

    .line 301
    :catch_12
    move-exception p0

    .line 302
    const-string p0, "unavailable"

    return-object p0
.end method

.method private static storedFacts(Landroid/content/SharedPreferences;I)Ljava/lang/String;
    .registers 5

    .line 149
    const-string v0, ""

    :try_start_2
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "device_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, p1, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 150
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_20

    goto :goto_24

    :cond_20
    invoke-static {p0}, Lcom/samsung/android/settings/extended/ui/K4Boot;->checkedFacts(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_24
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_24} :catch_25
    .catch Ljava/lang/LinkageError; {:try_start_2 .. :try_end_24} :catch_25

    :goto_24
    return-object v0

    .line 151
    :catch_25
    move-exception p0

    .line 152
    const-string p0, "K4Boot"

    const-string p1, "Stored boot device facts unavailable"

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 153
    const-string p0, "unknown"

    return-object p0
.end method

.method static summary(Landroid/content/Context;)Ljava/lang/String;
    .registers 21

    .line 314
    invoke-static/range {p0 .. p0}, Lcom/samsung/android/settings/extended/ui/K4Boot;->enabled(Landroid/content/Context;)Z

    move-result v0

    .line 315
    invoke-static/range {p0 .. p0}, Lcom/samsung/android/settings/extended/ui/K4Boot;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 316
    invoke-static/range {p0 .. p0}, Lcom/samsung/android/settings/extended/ui/K4Boot;->count(Landroid/content/Context;)I

    move-result v2

    .line 317
    const/4 v3, 0x1

    const/4 v4, 0x0

    if-ltz v2, :cond_1b

    const-string v5, "boot"

    const/4 v6, -0x1

    invoke-interface {v1, v5, v6}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v5

    if-ne v5, v2, :cond_1b

    move v2, v3

    goto :goto_1c

    :cond_1b
    move v2, v4

    .line 318
    :goto_1c
    const-string v5, "off"

    const-string v6, "unavailable"

    const-string v7, "not_captured"

    if-nez v0, :cond_26

    move-object v8, v5

    goto :goto_2b

    :cond_26
    if-eqz v2, :cond_2a

    move-object v8, v6

    goto :goto_2b

    :cond_2a
    move-object v8, v7

    .line 319
    :goto_2b
    nop

    .line 321
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v9

    new-instance v10, Landroid/content/ComponentName;

    const-class v11, Lcom/samsung/android/settings/extended/ui/K4Boot;

    move-object/from16 v12, p0

    invoke-direct {v10, v12, v11}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v9, v10}, Landroid/content/pm/PackageManager;->getComponentEnabledSetting(Landroid/content/ComponentName;)I

    move-result v9

    const/4 v10, 0x2

    if-ne v9, v10, :cond_42

    move v9, v3

    goto :goto_43

    :cond_42
    move v9, v4

    .line 323
    :goto_43
    if-eqz v9, :cond_47

    if-eqz v2, :cond_4f

    :cond_47
    invoke-static {}, Landroid/os/Process;->myUid()I

    move-result v10

    const/16 v11, 0x3e8

    if-eq v10, v11, :cond_51

    :cond_4f
    const/4 v10, 0x0

    goto :goto_55

    :cond_51
    invoke-static {v12}, Lcom/samsung/android/settings/extended/ui/K4Boot;->savedConsole(Landroid/content/Context;)Lcom/samsung/android/settings/extended/ui/K4Boot$Console;

    move-result-object v10

    .line 325
    :goto_55
    if-eqz v2, :cond_8d

    .line 326
    const-string v8, "/sys/fs/pstore/console-ramoops-0"

    invoke-static {v8}, Lcom/samsung/android/settings/extended/ui/K4Boot;->file(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 327
    invoke-virtual {v6, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_69

    const-string v8, "/sys/fs/pstore/console-ramoops"

    invoke-static {v8}, Lcom/samsung/android/settings/extended/ui/K4Boot;->file(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 328
    :cond_69
    invoke-virtual {v6, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_88

    if-eqz v10, :cond_88

    .line 329
    invoke-static {v10}, Lcom/samsung/android/settings/extended/ui/K4Boot;->signatures(Lcom/samsung/android/settings/extended/ui/K4Boot$Console;)Ljava/lang/String;

    move-result-object v8

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v11, "\npstore_source=system_last_kmsg"

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 331
    :cond_88
    invoke-static {v10}, Lcom/samsung/android/settings/extended/ui/K4Boot;->lastLog(Lcom/samsung/android/settings/extended/ui/K4Boot$Console;)Ljava/lang/String;

    move-result-object v11

    goto :goto_8e

    .line 325
    :cond_8d
    move-object v11, v8

    .line 333
    :goto_8e
    const-string v12, ""

    if-eqz v2, :cond_9d

    const-string v13, "prev_wlan"

    invoke-interface {v1, v13, v12}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    invoke-static {v13}, Lcom/samsung/android/settings/extended/ui/K4Boot;->safe(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    goto :goto_9e

    :cond_9d
    move-object v13, v7

    .line 335
    :goto_9e
    if-eqz v10, :cond_aa

    invoke-virtual {v6, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_aa

    invoke-static {v10}, Lcom/samsung/android/settings/extended/ui/K4Boot;->previousWlan(Lcom/samsung/android/settings/extended/ui/K4Boot$Console;)Ljava/lang/String;

    move-result-object v13

    .line 336
    :cond_aa
    const-string v6, "notice"

    invoke-interface {v1, v6, v12}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 337
    if-eqz v2, :cond_ba

    const-string v14, "not_needed|blocked|posted|unavailable"

    invoke-virtual {v6, v14}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v14

    if-nez v14, :cond_bb

    :cond_ba
    move-object v6, v7

    .line 338
    :cond_bb
    if-eqz v0, :cond_bf

    const-string v5, "on"

    .line 339
    :cond_bf
    const-string v0, "unknown"

    if-eqz v2, :cond_c8

    invoke-static {}, Lcom/samsung/android/settings/extended/ui/K4Boot;->reason()Ljava/lang/String;

    move-result-object v14

    goto :goto_c9

    :cond_c8
    move-object v14, v0

    .line 340
    :goto_c9
    if-eqz v2, :cond_d5

    const-string v0, "sys.k4.reset_raw"

    invoke-static {v0}, Lcom/samsung/android/settings/extended/ui/K4Boot;->property(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->raw(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 341
    :cond_d5
    const-string v15, "events"

    invoke-interface {v1, v15, v12}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    invoke-static {v15, v4}, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->history(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v15

    .line 342
    const-string v4, "versions"

    invoke-interface {v1, v4, v12}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, v3}, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->history(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v4

    .line 345
    if-eqz v2, :cond_f5

    const-string v7, "prev_reset_raw"

    invoke-interface {v1, v7, v12}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lcom/samsung/android/settings/extended/ui/K4Boot;->safe(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 346
    :cond_f5
    if-eqz v2, :cond_fa

    const-string v17, "current"

    goto :goto_fc

    :cond_fa
    const-string v17, "last_recorded"

    :goto_fc
    move-object/from16 v3, v17

    move/from16 v17, v2

    const/4 v2, 0x0

    invoke-static {v1, v2, v3}, Lcom/samsung/android/settings/extended/ui/K4Boot;->factsBlock(Landroid/content/SharedPreferences;ILjava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 347
    const-string v3, "previous_recorded"

    move/from16 v16, v9

    const/4 v9, 0x1

    invoke-static {v1, v9, v3}, Lcom/samsung/android/settings/extended/ui/K4Boot;->factsBlock(Landroid/content/SharedPreferences;ILjava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 348
    const-string v9, "sys.k4.reset_cause"

    invoke-static {v9}, Lcom/samsung/android/settings/extended/ui/K4Boot;->property(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->cause(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 349
    const-string v18, "persist.sys.bootreset_history"

    invoke-static/range {v18 .. v18}, Lcom/samsung/android/settings/extended/ui/K4Boot;->property(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v18

    move-object/from16 p0, v10

    invoke-static/range {v18 .. v18}, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->resetHistory(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    move-object/from16 v18, v1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v19, v12

    const-string v12, "boot_capture="

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v5, "\nboot_reason="

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v5, "\nreset_raw="

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\nboot_history="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\nboot_releases="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\nboot_notice="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\npstore="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\nlast_log="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\nprevious_boot_wlan="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\nprevious_boot_reset_raw="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "reset_cause="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "\nreset_history="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 351
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    rsub-int v1, v1, 0x7d00

    const/16 v2, 0x2ee0

    invoke-static {v2, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    .line 352
    if-eqz v17, :cond_1d4

    const-string v2, "console"

    move-object/from16 v3, v18

    move-object/from16 v4, v19

    invoke-interface {v3, v2, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    goto :goto_1d9

    :cond_1d4
    move-object/from16 v3, v18

    move-object/from16 v4, v19

    move-object v2, v4

    .line 353
    :goto_1d9
    if-eqz v17, :cond_1e2

    const-string v5, "console_tag"

    invoke-interface {v3, v5, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    goto :goto_1e3

    :cond_1e2
    move-object v12, v4

    .line 354
    :goto_1e3
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_1f5

    if-eqz p0, :cond_1f5

    .line 355
    move-object/from16 v10, p0

    iget-object v2, v10, Lcom/samsung/android/settings/extended/ui/K4Boot$Console;->text:Ljava/lang/String;

    invoke-static {v2, v1}, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->console(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v2

    .line 356
    iget-object v12, v10, Lcom/samsung/android/settings/extended/ui/K4Boot$Console;->tag:Ljava/lang/String;

    .line 358
    :cond_1f5
    move/from16 v3, v16

    invoke-static {v12, v2, v1, v3}, Lcom/samsung/android/settings/extended/ui/K4Boot;->consoleBlock(Ljava/lang/String;Ljava/lang/String;IZ)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static whole(Ljava/io/InputStream;)Ljava/lang/String;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 280
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 281
    const/16 v1, 0x2000

    new-array v1, v1, [B

    .line 282
    :goto_9
    invoke-virtual {p0, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    if-ltz v2, :cond_20

    .line 284
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v3

    add-int/2addr v3, v2

    const/high16 v4, 0x100000

    if-le v3, v4, :cond_1b

    const-string p0, ""

    return-object p0

    .line 285
    :cond_1b
    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_9

    .line 287
    :cond_20
    new-instance p0, Ljava/lang/String;

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {p0, v0, v1}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    return-object p0
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 4

    .line 92
    if-eqz p2, :cond_1c

    const-string v0, "android.intent.action.BOOT_COMPLETED"

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_f

    goto :goto_1c

    .line 94
    :cond_f
    :try_start_f
    invoke-static {p1}, Lcom/samsung/android/settings/extended/ui/K4Boot;->record(Landroid/content/Context;)V
    :try_end_12
    .catch Ljava/lang/RuntimeException; {:try_start_f .. :try_end_12} :catch_13
    .catch Ljava/lang/LinkageError; {:try_start_f .. :try_end_12} :catch_13

    .line 97
    goto :goto_1b

    .line 95
    :catch_13
    move-exception p1

    .line 96
    const-string p1, "K4Boot"

    const-string p2, "Restart capture failed"

    invoke-static {p1, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 98
    :goto_1b
    return-void

    .line 92
    :cond_1c
    :goto_1c
    return-void
.end method
