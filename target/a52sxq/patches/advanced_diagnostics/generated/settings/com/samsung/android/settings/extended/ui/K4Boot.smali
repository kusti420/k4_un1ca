.class public final Lcom/samsung/android/settings/extended/ui/K4Boot;
.super Landroid/content/BroadcastReceiver;
.source "K4Boot.java"


# static fields
.field private static final CHANNEL:Ljava/lang/String; = "k4_restart_reminder"

.field private static final NOTICE:I = 0x4b3401

.field static final OWNER_DEFAULT:Z

.field private static final TAG:Ljava/lang/String; = "K4Boot"

.field static consoles:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 29
    const-string v0, "owner_default_off"

    invoke-static {v0}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result v0

    sput-boolean v0, Lcom/samsung/android/settings/extended/ui/K4Boot;->OWNER_DEFAULT:Z

    .line 31
    const-string v0, "/sys/fs/pstore/console-ramoops-0"

    const-string v1, "/sys/fs/pstore/console-ramoops"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/settings/extended/ui/K4Boot;->consoles:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 23
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method

.method private static bootTime()J
    .registers 4

    .line 68
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    sub-long/2addr v0, v2

    return-wide v0
.end method

.method private static captureFacts(Landroid/content/Context;)Ljava/lang/String;
    .registers 2

    .line 132
    :try_start_0
    invoke-static {p0}, Lcom/samsung/android/settings/extended/ui/K4DeviceFacts;->summary(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/samsung/android/settings/extended/ui/K4Boot;->checkedFacts(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_8
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_8} :catch_9
    .catch Ljava/lang/LinkageError; {:try_start_0 .. :try_end_8} :catch_9

    return-object p0

    .line 133
    :catch_9
    move-exception p0

    .line 134
    const-string p0, "K4Boot"

    const-string v0, "Boot device facts unavailable"

    invoke-static {p0, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 135
    const-string p0, "unknown"

    return-object p0
.end method

.method private static checkedFacts(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 127
    if-eqz p0, :cond_17

    .line 126
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_17

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x2000

    if-gt v0, v1, :cond_17

    .line 127
    invoke-static {p0}, Lcom/samsung/android/settings/extended/ui/K4DeviceFacts;->valid(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_17

    goto :goto_19

    :cond_17
    const-string p0, "unknown"

    .line 126
    :goto_19
    return-object p0
.end method

.method static declared-synchronized clear(Landroid/content/Context;)V
    .registers 3

    const-class v0, Lcom/samsung/android/settings/extended/ui/K4Boot;

    monitor-enter v0

    .line 59
    const/4 v1, 0x0

    :try_start_4
    invoke-static {p0, v1}, Lcom/samsung/android/settings/extended/ui/K4Boot;->enable(Landroid/content/Context;Z)V

    .line 60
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

    .line 61
    monitor-exit v0

    return-void

    .line 60
    :cond_1b
    :try_start_1b
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v1, "History clear failed"

    invoke-direct {p0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 58
    :catchall_23
    move-exception p0

    monitor-exit v0
    :try_end_25
    .catchall {:try_start_1b .. :try_end_25} :catchall_23

    throw p0
.end method

.method private static count(Landroid/content/Context;)I
    .registers 3

    .line 64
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

    .line 45
    :try_start_3
    invoke-static {}, Landroid/os/Process;->myUid()I

    move-result v1

    const/16 v2, 0x3e8

    if-ne v1, v2, :cond_3d

    .line 46
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    new-instance v2, Landroid/content/ComponentName;

    const-class v3, Lcom/samsung/android/settings/extended/ui/K4Boot;

    invoke-direct {v2, p0, v3}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 47
    const/4 v3, 0x1

    if-eqz p1, :cond_1b

    move v4, v3

    goto :goto_1c

    .line 48
    :cond_1b
    const/4 v4, 0x2

    :goto_1c
    nop

    .line 46
    invoke-virtual {v1, v2, v4, v3}, Landroid/content/pm/PackageManager;->setComponentEnabledSetting(Landroid/content/ComponentName;II)V
    :try_end_20
    .catchall {:try_start_3 .. :try_end_20} :catchall_45

    .line 49
    if-nez p1, :cond_3b

    .line 51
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

    .line 54
    goto :goto_3b

    .line 52
    :catch_33
    move-exception p0

    .line 53
    :try_start_34
    const-string p0, "K4Boot"

    const-string p1, "Reminder cancellation unavailable"

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_3b
    .catchall {:try_start_34 .. :try_end_3b} :catchall_45

    .line 56
    :cond_3b
    :goto_3b
    monitor-exit v0

    return-void

    .line 45
    :cond_3d
    :try_start_3d
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Owner only"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 44
    :catchall_45
    move-exception p0

    monitor-exit v0
    :try_end_47
    .catchall {:try_start_3d .. :try_end_47} :catchall_45

    throw p0
.end method

.method static enabled(Landroid/content/Context;)Z
    .registers 5

    .line 38
    invoke-static {}, Landroid/os/Process;->myUid()I

    move-result v0

    const/16 v1, 0x3e8

    const/4 v2, 0x0

    if-eq v0, v1, :cond_a

    return v2

    .line 39
    :cond_a
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    new-instance v1, Landroid/content/ComponentName;

    const-class v3, Lcom/samsung/android/settings/extended/ui/K4Boot;

    invoke-direct {v1, p0, v3}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManager;->getComponentEnabledSetting(Landroid/content/ComponentName;)I

    move-result p0

    .line 40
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

    .line 150
    invoke-static {p0, p1}, Lcom/samsung/android/settings/extended/ui/K4Boot;->storedFacts(Landroid/content/SharedPreferences;I)Ljava/lang/String;

    move-result-object p0

    .line 151
    if-nez p1, :cond_9

    const-string p1, "boot_device_"

    goto :goto_b

    :cond_9
    const-string p1, "previous_boot_device_"

    .line 152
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

    .line 153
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

    .line 154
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

    .line 155
    const-string v1, "\n"

    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    array-length v1, p0

    const/4 v2, 0x0

    :goto_5e
    if-ge v2, v1, :cond_7a

    aget-object v3, p0, v2

    .line 156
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

    .line 155
    add-int/lit8 v2, v2, 0x1

    goto :goto_5e

    .line 158
    :cond_7a
    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static file(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 216
    :try_start_0
    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, p0}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_5} :catch_17
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_5} :catch_17

    .line 217
    :try_start_5
    invoke-static {v0}, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->read(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object p0
    :try_end_9
    .catchall {:try_start_5 .. :try_end_9} :catchall_d

    .line 218
    :try_start_9
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_c
    .catch Ljava/io/IOException; {:try_start_9 .. :try_end_c} :catch_17
    .catch Ljava/lang/RuntimeException; {:try_start_9 .. :try_end_c} :catch_17

    .line 217
    return-object p0

    .line 216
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

    .line 218
    :catch_17
    move-exception p0

    .line 219
    const-string p0, "unavailable"

    return-object p0
.end method

.method private static lastLog(Landroid/content/Context;)Ljava/lang/String;
    .registers 8

    .line 224
    const-string v0, "/sys/fs/pstore/pmsg-ramoops-0"

    invoke-static {v0}, Lcom/samsung/android/settings/extended/ui/K4Boot;->file(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 225
    const-string v1, "unavailable"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const-string v2, "empty"

    if-nez v1, :cond_2a

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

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

    .line 226
    :cond_2a
    :try_start_2a
    const-class v1, Landroid/os/DropBoxManager;

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/os/DropBoxManager;

    const-string v1, "SYSTEM_LAST_KMSG"

    .line 227
    invoke-static {}, Lcom/samsung/android/settings/extended/ui/K4Boot;->bootTime()J

    move-result-wide v3

    const-wide/16 v5, 0x1

    sub-long/2addr v3, v5

    invoke-virtual {p0, v1, v3, v4}, Landroid/os/DropBoxManager;->getNextEntry(Ljava/lang/String;J)Landroid/os/DropBoxManager$Entry;

    move-result-object p0

    .line 228
    if-nez p0, :cond_47

    .line 232
    if-eqz p0, :cond_46

    invoke-virtual {p0}, Landroid/os/DropBoxManager$Entry;->close()V
    :try_end_46
    .catch Ljava/io/IOException; {:try_start_2a .. :try_end_46} :catch_88
    .catch Ljava/lang/RuntimeException; {:try_start_2a .. :try_end_46} :catch_88

    .line 228
    :cond_46
    return-object v0

    .line 229
    :cond_47
    :try_start_47
    invoke-virtual {p0}, Landroid/os/DropBoxManager$Entry;->getInputStream()Ljava/io/InputStream;

    move-result-object v1
    :try_end_4b
    .catchall {:try_start_47 .. :try_end_4b} :catchall_7c

    .line 230
    if-nez v1, :cond_4e

    goto :goto_52

    :cond_4e
    :try_start_4e
    invoke-static {v1}, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->read(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object v2

    :goto_52
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\nlast_log_source=system_last_kmsg"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2
    :try_end_65
    .catchall {:try_start_4e .. :try_end_65} :catchall_70

    .line 231
    if-eqz v1, :cond_6a

    :try_start_67
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_6a
    .catchall {:try_start_67 .. :try_end_6a} :catchall_7c

    .line 232
    :cond_6a
    if-eqz p0, :cond_6f

    :try_start_6c
    invoke-virtual {p0}, Landroid/os/DropBoxManager$Entry;->close()V
    :try_end_6f
    .catch Ljava/io/IOException; {:try_start_6c .. :try_end_6f} :catch_88
    .catch Ljava/lang/RuntimeException; {:try_start_6c .. :try_end_6f} :catch_88

    .line 230
    :cond_6f
    return-object v2

    .line 229
    :catchall_70
    move-exception v2

    if-eqz v1, :cond_7b

    :try_start_73
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_76
    .catchall {:try_start_73 .. :try_end_76} :catchall_77

    goto :goto_7b

    :catchall_77
    move-exception v1

    :try_start_78
    invoke-virtual {v2, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_7b
    :goto_7b
    throw v2
    :try_end_7c
    .catchall {:try_start_78 .. :try_end_7c} :catchall_7c

    .line 226
    :catchall_7c
    move-exception v1

    if-eqz p0, :cond_87

    :try_start_7f
    invoke-virtual {p0}, Landroid/os/DropBoxManager$Entry;->close()V
    :try_end_82
    .catchall {:try_start_7f .. :try_end_82} :catchall_83

    goto :goto_87

    :catchall_83
    move-exception p0

    :try_start_84
    invoke-virtual {v1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_87
    :goto_87
    throw v1
    :try_end_88
    .catch Ljava/io/IOException; {:try_start_84 .. :try_end_88} :catch_88
    .catch Ljava/lang/RuntimeException; {:try_start_84 .. :try_end_88} :catch_88

    .line 232
    :catch_88
    move-exception p0

    .line 233
    return-object v0
.end method

.method private static prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .registers 3

    .line 34
    const-string v0, "k4_restart_history"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method

.method private static previousWlan()Ljava/lang/String;
    .registers 5

    .line 205
    sget-object v0, Lcom/samsung/android/settings/extended/ui/K4Boot;->consoles:[Ljava/lang/String;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_4
    if-ge v2, v1, :cond_23

    aget-object v3, v0, v2

    .line 206
    :try_start_8
    new-instance v4, Ljava/io/FileInputStream;

    invoke-direct {v4, v3}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V
    :try_end_d
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_d} :catch_1f
    .catch Ljava/lang/RuntimeException; {:try_start_8 .. :try_end_d} :catch_1f

    .line 207
    :try_start_d
    invoke-static {v4}, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->wlan(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object v3
    :try_end_11
    .catchall {:try_start_d .. :try_end_11} :catchall_15

    .line 208
    :try_start_11
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V
    :try_end_14
    .catch Ljava/io/IOException; {:try_start_11 .. :try_end_14} :catch_1f
    .catch Ljava/lang/RuntimeException; {:try_start_11 .. :try_end_14} :catch_1f

    .line 207
    return-object v3

    .line 206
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

    .line 208
    :catch_1f
    move-exception v3

    .line 205
    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    .line 212
    :cond_23
    const-string v0, "unavailable"

    return-object v0
.end method

.method private static property(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 73
    const-string v0, ""

    :try_start_2
    invoke-static {p0}, Landroid/os/SemSystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_6
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_6} :catch_b
    .catch Ljava/lang/LinkageError; {:try_start_2 .. :try_end_6} :catch_b

    .line 74
    if-nez p0, :cond_9

    goto :goto_a

    :cond_9
    move-object v0, p0

    :goto_a
    return-object v0

    .line 75
    :catch_b
    move-exception p0

    .line 76
    const-string p0, "K4Boot"

    const-string v1, "Restart property unavailable"

    invoke-static {p0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 77
    return-object v0
.end method

.method private static reason()Ljava/lang/String;
    .registers 3

    .line 83
    const-string v0, "sys.k4.reset_reason"

    invoke-static {v0}, Lcom/samsung/android/settings/extended/ui/K4Boot;->property(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "sys.boot.reason"

    invoke-static {v1}, Lcom/samsung/android/settings/extended/ui/K4Boot;->property(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 84
    const-string v2, "ro.boot.bootreason"

    invoke-static {v2}, Lcom/samsung/android/settings/extended/ui/K4Boot;->property(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    filled-new-array {v0, v1, v2}, [Ljava/lang/String;

    move-result-object v0

    .line 83
    invoke-static {v0}, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->reason([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static declared-synchronized record(Landroid/content/Context;)V
    .registers 14

    const-class v0, Lcom/samsung/android/settings/extended/ui/K4Boot;

    monitor-enter v0

    .line 100
    :try_start_3
    invoke-static {p0}, Lcom/samsung/android/settings/extended/ui/K4Boot;->enabled(Landroid/content/Context;)Z

    move-result v1
    :try_end_7
    .catchall {:try_start_3 .. :try_end_7} :catchall_113

    if-nez v1, :cond_b

    monitor-exit v0

    return-void

    .line 101
    :cond_b
    :try_start_b
    invoke-static {p0}, Lcom/samsung/android/settings/extended/ui/K4Boot;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 102
    invoke-static {p0}, Lcom/samsung/android/settings/extended/ui/K4Boot;->count(Landroid/content/Context;)I

    move-result v2

    .line 103
    if-ltz v2, :cond_20

    const-string v3, "boot"

    const/4 v4, -0x1

    invoke-interface {v1, v3, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3
    :try_end_1c
    .catchall {:try_start_b .. :try_end_1c} :catchall_113

    if-ne v2, v3, :cond_20

    monitor-exit v0

    return-void

    .line 104
    :cond_20
    :try_start_20
    invoke-static {}, Lcom/samsung/android/settings/extended/ui/K4Boot;->reason()Ljava/lang/String;

    move-result-object v3

    .line 105
    const-string v4, "ro.build.version.rom_release"

    invoke-static {v4}, Lcom/samsung/android/settings/extended/ui/K4Boot;->property(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->release(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 106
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

    .line 107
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

    .line 108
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

    .line 109
    invoke-static {v3}, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->unexpected(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_a3

    invoke-static {p0}, Lcom/samsung/android/settings/extended/ui/K4Boot;->remind(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    goto :goto_a5

    :cond_a3
    const-string v3, "not_needed"

    .line 110
    :goto_a5
    invoke-static {}, Lcom/samsung/android/settings/extended/ui/K4Boot;->previousWlan()Ljava/lang/String;

    move-result-object v7

    .line 111
    const-string v8, "sys.k4.reset_raw"

    invoke-static {v8}, Lcom/samsung/android/settings/extended/ui/K4Boot;->property(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->raw(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 113
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v9

    .line 114
    const/16 v10, 0xb

    :goto_b9
    if-lez v10, :cond_da

    .line 115
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "device_"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    add-int/lit8 v12, v10, -0x1

    invoke-static {v1, v12}, Lcom/samsung/android/settings/extended/ui/K4Boot;->storedFacts(Landroid/content/SharedPreferences;I)Ljava/lang/String;

    move-result-object v12

    invoke-interface {v9, v11, v12}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 114
    add-int/lit8 v10, v10, -0x1

    goto :goto_b9

    .line 117
    :cond_da
    const-string v1, "device_0"

    invoke-static {p0}, Lcom/samsung/android/settings/extended/ui/K4Boot;->captureFacts(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    invoke-interface {v9, v1, p0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v1, "boot"

    .line 118
    invoke-interface {p0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v1, "boot_release"

    invoke-interface {p0, v1, v4}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v1, "events"

    invoke-interface {p0, v1, v6}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v1, "versions"

    .line 119
    invoke-interface {p0, v1, v5}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v1, "notice"

    invoke-interface {p0, v1, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v1, "prev_wlan"

    .line 120
    invoke-interface {p0, v1, v7}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v1, "prev_reset_raw"

    invoke-interface {p0, v1, v8}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_111
    .catchall {:try_start_20 .. :try_end_111} :catchall_113

    .line 121
    monitor-exit v0

    return-void

    .line 99
    :catchall_113
    move-exception p0

    :try_start_114
    monitor-exit v0
    :try_end_115
    .catchall {:try_start_114 .. :try_end_115} :catchall_113

    throw p0
.end method

.method private static remind(Landroid/content/Context;)Ljava/lang/String;
    .registers 10

    .line 176
    const-string v0, "K4Boot"

    const-string v1, "k4_restart_reminder"

    :try_start_4
    const-class v2, Landroid/app/NotificationManager;

    invoke-virtual {p0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/app/NotificationManager;

    .line 177
    invoke-virtual {v2}, Landroid/app/NotificationManager;->areNotificationsEnabled()Z

    move-result v3
    :try_end_10
    .catch Ljava/lang/RuntimeException; {:try_start_4 .. :try_end_10} :catch_82

    const-string v4, "blocked"

    if-nez v3, :cond_15

    return-object v4

    .line 178
    :cond_15
    :try_start_15
    invoke-static {p0}, Lcom/samsung/android/settings/extended/ui/K4Boot;->reminderText(Landroid/content/Context;)[Ljava/lang/String;

    move-result-object v3

    .line 179
    new-instance v5, Landroid/app/NotificationChannel;

    const/4 v6, 0x0

    aget-object v7, v3, v6

    const/4 v8, 0x2

    invoke-direct {v5, v1, v7, v8}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    .line 181
    const/4 v7, 0x0

    invoke-virtual {v5, v7, v7}, Landroid/app/NotificationChannel;->setSound(Landroid/net/Uri;Landroid/media/AudioAttributes;)V

    .line 182
    invoke-virtual {v5, v6}, Landroid/app/NotificationChannel;->enableVibration(Z)V

    .line 183
    invoke-virtual {v5, v6}, Landroid/app/NotificationChannel;->setShowBadge(Z)V

    .line 184
    invoke-virtual {v2, v5}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V

    .line 185
    invoke-virtual {v2, v1}, Landroid/app/NotificationManager;->getNotificationChannel(Ljava/lang/String;)Landroid/app/NotificationChannel;

    move-result-object v5

    invoke-virtual {v5}, Landroid/app/NotificationChannel;->getImportance()I

    move-result v5

    if-nez v5, :cond_3a

    .line 186
    return-object v4

    .line 187
    :cond_3a
    new-instance v4, Landroid/content/Intent;

    invoke-direct {v4}, Landroid/content/Intent;-><init>()V

    const-string v5, "com.samsung.android.settings.extended.ui.K4DiagnosticsActivity"

    invoke-virtual {v4, p0, v5}, Landroid/content/Intent;->setClassName(Landroid/content/Context;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v4

    .line 189
    const/high16 v5, 0x4000000

    const v6, 0x4b3401

    invoke-static {p0, v6, v4, v5}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v4

    .line 190
    new-instance v5, Landroid/app/Notification$Builder;

    invoke-direct {v5, p0, v1}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 191
    const p0, 0x1080078

    invoke-virtual {v5, p0}, Landroid/app/Notification$Builder;->setSmallIcon(I)Landroid/app/Notification$Builder;

    move-result-object p0

    const/4 v1, 0x1

    aget-object v5, v3, v1

    .line 192
    invoke-virtual {p0, v5}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object p0

    aget-object v3, v3, v8

    .line 193
    invoke-virtual {p0, v3}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object p0

    .line 194
    invoke-virtual {p0, v4}, Landroid/app/Notification$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    move-result-object p0

    invoke-virtual {p0, v1}, Landroid/app/Notification$Builder;->setAutoCancel(Z)Landroid/app/Notification$Builder;

    move-result-object p0

    invoke-virtual {p0, v1}, Landroid/app/Notification$Builder;->setOnlyAlertOnce(Z)Landroid/app/Notification$Builder;

    move-result-object p0

    .line 195
    const/4 v1, -0x1

    invoke-virtual {p0, v1}, Landroid/app/Notification$Builder;->setVisibility(I)Landroid/app/Notification$Builder;

    move-result-object p0

    invoke-virtual {p0}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object p0

    .line 196
    invoke-virtual {v2, v0, v6, p0}, Landroid/app/NotificationManager;->notify(Ljava/lang/String;ILandroid/app/Notification;)V

    .line 197
    const-string p0, "posted"
    :try_end_81
    .catch Ljava/lang/RuntimeException; {:try_start_15 .. :try_end_81} :catch_82

    return-object p0

    .line 198
    :catch_82
    move-exception p0

    .line 199
    const-string p0, "Reminder unavailable"

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 200
    const-string p0, "unavailable"

    return-object p0
.end method

.method private static reminderText(Landroid/content/Context;)[Ljava/lang/String;
    .registers 3

    .line 162
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Configuration;->getLocales()Landroid/os/LocaleList;

    move-result-object p0

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/os/LocaleList;->get(I)Ljava/util/Locale;

    move-result-object p0

    .line 163
    if-nez p0, :cond_16

    const-string p0, ""

    goto :goto_1a

    :cond_16
    invoke-virtual {p0}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object p0

    :goto_1a
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v1

    sparse-switch v1, :sswitch_data_ac

    :cond_21
    goto :goto_5d

    :sswitch_22
    const-string v0, "tr"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_21

    const/4 v0, 0x5

    goto :goto_5e

    :sswitch_2c
    const-string v0, "ru"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_21

    const/4 v0, 0x4

    goto :goto_5e

    :sswitch_36
    const-string v0, "ja"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_21

    const/4 v0, 0x3

    goto :goto_5e

    :sswitch_40
    const-string v0, "es"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_21

    const/4 v0, 0x2

    goto :goto_5e

    :sswitch_4a
    const-string v0, "de"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_21

    const/4 v0, 0x1

    goto :goto_5e

    :sswitch_54
    const-string v1, "ar"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_21

    goto :goto_5e

    :goto_5d
    const/4 v0, -0x1

    :goto_5e
    packed-switch v0, :pswitch_data_c6

    .line 170
    const-string p0, "Unexpected restart"

    const-string v0, "Save a diagnostic report?"

    const-string v1, "Unexpected restarts"

    filled-new-array {v1, p0, v0}, [Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 169
    :pswitch_6c
    const-string p0, "Beklenmeyen yeniden ba\u015flatma"

    const-string v0, "Tan\u0131lama raporu kaydedilsin mi?"

    const-string v1, "Beklenmeyen yeniden ba\u015flatmalar"

    filled-new-array {v1, p0, v0}, [Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 168
    :pswitch_77
    const-string p0, "\u041d\u0435\u043e\u0436\u0438\u0434\u0430\u043d\u043d\u0430\u044f \u043f\u0435\u0440\u0435\u0437\u0430\u0433\u0440\u0443\u0437\u043a\u0430"

    const-string v0, "\u0421\u043e\u0445\u0440\u0430\u043d\u0438\u0442\u044c \u0434\u0438\u0430\u0433\u043d\u043e\u0441\u0442\u0438\u0447\u0435\u0441\u043a\u0438\u0439 \u043e\u0442\u0447\u0451\u0442?"

    const-string v1, "\u041d\u0435\u043e\u0436\u0438\u0434\u0430\u043d\u043d\u044b\u0435 \u043f\u0435\u0440\u0435\u0437\u0430\u0433\u0440\u0443\u0437\u043a\u0438"

    filled-new-array {v1, p0, v0}, [Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 167
    :pswitch_82
    const-string p0, "\u8a3a\u65ad\u30ec\u30dd\u30fc\u30c8\u3092\u4fdd\u5b58\u3057\u307e\u3059\u304b\uff1f"

    const-string v0, "\u4e88\u671f\u3057\u306a\u3044\u518d\u8d77\u52d5"

    filled-new-array {v0, v0, p0}, [Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 166
    :pswitch_8b
    const-string p0, "Reinicio inesperado"

    const-string v0, "\u00bfGuardar un informe de diagn\u00f3stico?"

    const-string v1, "Reinicios inesperados"

    filled-new-array {v1, p0, v0}, [Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 165
    :pswitch_96
    const-string p0, "Unerwarteter Neustart"

    const-string v0, "Diagnosebericht speichern?"

    const-string v1, "Unerwartete Neustarts"

    filled-new-array {v1, p0, v0}, [Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 164
    :pswitch_a1
    const-string p0, "\u0625\u0639\u0627\u062f\u0629 \u062a\u0634\u063a\u064a\u0644 \u063a\u064a\u0631 \u0645\u062a\u0648\u0642\u0639\u0629"

    const-string v0, "\u0647\u0644 \u062a\u0631\u064a\u062f \u062d\u0641\u0638 \u062a\u0642\u0631\u064a\u0631 \u062a\u0634\u062e\u064a\u0635\u064a\u061f"

    const-string v1, "\u0639\u0645\u0644\u064a\u0627\u062a \u0625\u0639\u0627\u062f\u0629 \u0627\u0644\u062a\u0634\u063a\u064a\u0644 \u063a\u064a\u0631 \u0627\u0644\u0645\u062a\u0648\u0642\u0639\u0629"

    filled-new-array {v1, p0, v0}, [Ljava/lang/String;

    move-result-object p0

    return-object p0

    :sswitch_data_ac
    .sparse-switch
        0xc31 -> :sswitch_54
        0xc81 -> :sswitch_4a
        0xcae -> :sswitch_40
        0xd37 -> :sswitch_36
        0xe43 -> :sswitch_2c
        0xe7e -> :sswitch_22
    .end sparse-switch

    :pswitch_data_c6
    .packed-switch 0x0
        :pswitch_a1
        :pswitch_96
        :pswitch_8b
        :pswitch_82
        :pswitch_77
        :pswitch_6c
    .end packed-switch
.end method

.method private static safe(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 266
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

.method private static storedFacts(Landroid/content/SharedPreferences;I)Ljava/lang/String;
    .registers 5

    .line 141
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

    .line 142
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

    .line 143
    :catch_25
    move-exception p0

    .line 144
    const-string p0, "K4Boot"

    const-string p1, "Stored boot device facts unavailable"

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 145
    const-string p0, "unknown"

    return-object p0
.end method

.method static summary(Landroid/content/Context;)Ljava/lang/String;
    .registers 15

    .line 239
    invoke-static {p0}, Lcom/samsung/android/settings/extended/ui/K4Boot;->enabled(Landroid/content/Context;)Z

    move-result v0

    .line 240
    invoke-static {p0}, Lcom/samsung/android/settings/extended/ui/K4Boot;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 241
    invoke-static {p0}, Lcom/samsung/android/settings/extended/ui/K4Boot;->count(Landroid/content/Context;)I

    move-result v2

    .line 242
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

    .line 243
    :goto_1c
    const-string v5, "unavailable"

    const-string v6, "off"

    const-string v7, "not_captured"

    if-nez v0, :cond_26

    move-object v8, v6

    goto :goto_2b

    :cond_26
    if-eqz v2, :cond_2a

    move-object v8, v5

    goto :goto_2b

    :cond_2a
    move-object v8, v7

    .line 244
    :goto_2b
    nop

    .line 246
    if-eqz v2, :cond_46

    .line 247
    const-string v8, "/sys/fs/pstore/console-ramoops-0"

    invoke-static {v8}, Lcom/samsung/android/settings/extended/ui/K4Boot;->file(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 248
    invoke-virtual {v5, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_41

    const-string v5, "/sys/fs/pstore/console-ramoops"

    invoke-static {v5}, Lcom/samsung/android/settings/extended/ui/K4Boot;->file(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    move-object v8, v5

    .line 249
    :cond_41
    invoke-static {p0}, Lcom/samsung/android/settings/extended/ui/K4Boot;->lastLog(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    goto :goto_47

    .line 246
    :cond_46
    move-object p0, v8

    .line 251
    :goto_47
    const-string v5, "notice"

    const-string v9, ""

    invoke-interface {v1, v5, v9}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 252
    if-eqz v2, :cond_59

    const-string v10, "not_needed|blocked|posted|unavailable"

    invoke-virtual {v5, v10}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v10

    if-nez v10, :cond_5a

    :cond_59
    move-object v5, v7

    .line 253
    :cond_5a
    if-eqz v0, :cond_5e

    const-string v6, "on"

    .line 254
    :cond_5e
    const-string v0, "unknown"

    if-eqz v2, :cond_67

    invoke-static {}, Lcom/samsung/android/settings/extended/ui/K4Boot;->reason()Ljava/lang/String;

    move-result-object v10

    goto :goto_68

    :cond_67
    move-object v10, v0

    .line 255
    :goto_68
    if-eqz v2, :cond_74

    const-string v0, "sys.k4.reset_raw"

    invoke-static {v0}, Lcom/samsung/android/settings/extended/ui/K4Boot;->property(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->raw(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 256
    :cond_74
    const-string v11, "events"

    invoke-interface {v1, v11, v9}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-static {v11, v4}, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->history(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v11

    .line 257
    const-string v12, "versions"

    invoke-interface {v1, v12, v9}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-static {v12, v3}, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->history(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v12

    .line 259
    if-eqz v2, :cond_95

    const-string v13, "prev_wlan"

    invoke-interface {v1, v13, v9}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    invoke-static {v13}, Lcom/samsung/android/settings/extended/ui/K4Boot;->safe(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    goto :goto_96

    :cond_95
    move-object v13, v7

    .line 260
    :goto_96
    if-eqz v2, :cond_a2

    const-string v7, "prev_reset_raw"

    invoke-interface {v1, v7, v9}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lcom/samsung/android/settings/extended/ui/K4Boot;->safe(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 261
    :cond_a2
    if-eqz v2, :cond_a7

    const-string v2, "current"

    goto :goto_a9

    :cond_a7
    const-string v2, "last_recorded"

    :goto_a9
    invoke-static {v1, v4, v2}, Lcom/samsung/android/settings/extended/ui/K4Boot;->factsBlock(Landroid/content/SharedPreferences;ILjava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 262
    const-string v4, "previous_recorded"

    invoke-static {v1, v3, v4}, Lcom/samsung/android/settings/extended/ui/K4Boot;->factsBlock(Landroid/content/SharedPreferences;ILjava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "boot_capture="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "\nboot_reason="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "\nreset_raw="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "\nboot_history="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "\nboot_releases="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "\nboot_notice="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "\npstore="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "\nlast_log="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "\nprevious_boot_wlan="

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "\nprevious_boot_reset_raw="

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "\n"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 253
    return-object p0
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 4

    .line 88
    if-eqz p2, :cond_1c

    const-string v0, "android.intent.action.BOOT_COMPLETED"

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_f

    goto :goto_1c

    .line 90
    :cond_f
    :try_start_f
    invoke-static {p1}, Lcom/samsung/android/settings/extended/ui/K4Boot;->record(Landroid/content/Context;)V
    :try_end_12
    .catch Ljava/lang/RuntimeException; {:try_start_f .. :try_end_12} :catch_13
    .catch Ljava/lang/LinkageError; {:try_start_f .. :try_end_12} :catch_13

    .line 93
    goto :goto_1b

    .line 91
    :catch_13
    move-exception p1

    .line 92
    const-string p1, "K4Boot"

    const-string p2, "Restart capture failed"

    invoke-static {p1, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 94
    :goto_1b
    return-void

    .line 88
    :cond_1c
    :goto_1c
    return-void
.end method
