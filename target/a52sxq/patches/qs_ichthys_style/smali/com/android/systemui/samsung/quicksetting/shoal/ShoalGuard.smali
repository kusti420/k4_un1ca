.class final Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGuard;
.super Ljava/lang/Object;
.source "ShoalGuard.java"


# static fields
.field private static final FILE:Ljava/lang/String; = "shoal_guard"

.field static final FORCED_OFF:Ljava/lang/String; = "k4_shoal_forced_off"

.field private static begun:Z

.field private static file:Ljava/io/File;

.field private static off:Z

.field private static strikes:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalStrikes;


# direct methods
.method public static synthetic $r8$lambda$gHnUnqJN66EY2l-KXrZuFHAmU6Y()V
    .registers 0

    invoke-static {}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGuard;->healthy()V

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static declared-synchronized begin(Landroid/content/Context;)Z
    .registers 10

    const-class v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGuard;

    monitor-enter v0

    .line 58
    :try_start_3
    sget-boolean v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGuard;->begun:Z

    const/4 v2, 0x1

    if-eqz v1, :cond_d

    sget-boolean p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGuard;->off:Z
    :try_end_a
    .catchall {:try_start_3 .. :try_end_a} :catchall_92

    xor-int/2addr p0, v2

    monitor-exit v0

    return p0

    .line 59
    :cond_d
    :try_start_d
    sput-boolean v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGuard;->begun:Z
    :try_end_f
    .catchall {:try_start_d .. :try_end_f} :catchall_92

    .line 61
    :try_start_f
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    .line 62
    invoke-static {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGuard;->forcedOff(Landroid/content/ContentResolver;)Z

    move-result v3

    const/4 v4, 0x0

    if-eqz v3, :cond_36

    .line 63
    sput-boolean v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGuard;->off:Z

    .line 66
    new-instance v1, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->createDeviceProtectedStorageContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p0

    const-string v3, "shoal_guard"

    invoke-direct {v1, p0, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    sput-object v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGuard;->file:Ljava/io/File;

    .line 67
    const-string p0, "ShoalQs"

    const-string v1, "IchthysOS quick panel stays off: it was turned off after repeated SystemUI crashes (turn the Settings switch on again, or: settings delete global k4_shoal_forced_off)"

    invoke-static {p0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_34
    .catchall {:try_start_f .. :try_end_34} :catchall_85

    .line 69
    monitor-exit v0

    return v4

    .line 71
    :cond_36
    :try_start_36
    new-instance v3, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->createDeviceProtectedStorageContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p0

    const-string v5, "shoal_guard"

    invoke-direct {v3, p0, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    sput-object v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGuard;->file:Ljava/io/File;

    .line 72
    invoke-static {}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGuard;->read()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalStrikes;->parse(Ljava/lang/String;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalStrikes;

    move-result-object p0

    sput-object p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGuard;->strikes:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalStrikes;

    .line 73
    const-string p0, "boot_count"

    invoke-static {v1, p0, v4}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result p0

    int-to-long v5, p0

    .line 74
    sget-object p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGuard;->strikes:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalStrikes;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v7

    invoke-virtual {p0, v5, v6, v7, v8}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalStrikes;->begin(JJ)Z

    move-result p0

    if-eqz p0, :cond_6b

    .line 75
    sput-boolean v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGuard;->off:Z

    .line 76
    invoke-static {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGuard;->turnOff(Landroid/content/ContentResolver;)V
    :try_end_69
    .catchall {:try_start_36 .. :try_end_69} :catchall_85

    .line 77
    monitor-exit v0

    return v4

    .line 79
    :cond_6b
    :try_start_6b
    invoke-static {}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGuard;->write()V

    .line 80
    invoke-static {}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGuard;->watchCrashes()V

    .line 81
    new-instance p0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {p0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGuard$$ExternalSyntheticLambda1;

    invoke-direct {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGuard$$ExternalSyntheticLambda1;-><init>()V

    const-wide/16 v3, 0x4e20

    invoke-virtual {p0, v1, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_84
    .catchall {:try_start_6b .. :try_end_84} :catchall_85

    .line 84
    goto :goto_8d

    .line 82
    :catchall_85
    move-exception p0

    .line 83
    :try_start_86
    const-string v1, "ShoalQs"

    const-string v3, "crash guard not running"

    invoke-static {v1, v3, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 85
    :goto_8d
    sget-boolean p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGuard;->off:Z
    :try_end_8f
    .catchall {:try_start_86 .. :try_end_8f} :catchall_92

    xor-int/2addr p0, v2

    monitor-exit v0

    return p0

    .line 57
    :catchall_92
    move-exception p0

    :try_start_93
    monitor-exit v0
    :try_end_94
    .catchall {:try_start_93 .. :try_end_94} :catchall_92

    throw p0
.end method

.method private static declared-synchronized crashed(Ljava/lang/Throwable;)V
    .registers 5

    const-class v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGuard;

    monitor-enter v0

    .line 135
    :try_start_3
    sget-object v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGuard;->strikes:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalStrikes;

    if-eqz v1, :cond_42

    invoke-static {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalStrikes;->blames(Ljava/lang/Throwable;)Z

    move-result p0

    if-nez p0, :cond_e

    goto :goto_42

    .line 136
    :cond_e
    sget-object p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGuard;->strikes:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalStrikes;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    invoke-virtual {p0, v1, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalStrikes;->crash(J)V

    .line 137
    invoke-static {}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGuard;->write()V

    .line 138
    const-string p0, "ShoalQs"

    sget-object v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGuard;->strikes:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalStrikes;

    iget-object v1, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalStrikes;->crashes:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "SystemUI is going down in the IchthysOS quick panel (crash "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " of 3 before it is turned off)"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_40
    .catchall {:try_start_3 .. :try_end_40} :catchall_44

    .line 140
    monitor-exit v0

    return-void

    .line 135
    :cond_42
    :goto_42
    monitor-exit v0

    return-void

    .line 134
    :catchall_44
    move-exception p0

    :try_start_45
    monitor-exit v0
    :try_end_46
    .catchall {:try_start_45 .. :try_end_46} :catchall_44

    throw p0
.end method

.method static declared-synchronized deliberate()V
    .registers 4

    const-class v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGuard;

    monitor-enter v0

    .line 128
    :try_start_3
    sget-boolean v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGuard;->off:Z

    if-eqz v1, :cond_12

    sget-object v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGuard;->file:Ljava/io/File;

    if-eqz v1, :cond_12

    new-instance v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalStrikes;

    invoke-direct {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalStrikes;-><init>()V

    sput-object v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGuard;->strikes:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalStrikes;

    .line 129
    :cond_12
    sget-object v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGuard;->strikes:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalStrikes;
    :try_end_14
    .catchall {:try_start_3 .. :try_end_14} :catchall_26

    if-nez v1, :cond_18

    monitor-exit v0

    return-void

    .line 130
    :cond_18
    :try_start_18
    sget-object v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGuard;->strikes:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalStrikes;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalStrikes;->deliberate(J)V

    .line 131
    invoke-static {}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGuard;->write()V
    :try_end_24
    .catchall {:try_start_18 .. :try_end_24} :catchall_26

    .line 132
    monitor-exit v0

    return-void

    .line 127
    :catchall_26
    move-exception v1

    :try_start_27
    monitor-exit v0
    :try_end_28
    .catchall {:try_start_27 .. :try_end_28} :catchall_26

    throw v1
.end method

.method static forcedOff(Landroid/content/ContentResolver;)Z
    .registers 3

    .line 47
    :try_start_0
    const-string v0, "1"

    const-string v1, "k4_shoal_forced_off"

    invoke-static {p0, v1}, Landroid/provider/Settings$Global;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0
    :try_end_c
    .catchall {:try_start_0 .. :try_end_c} :catchall_d

    return p0

    .line 48
    :catchall_d
    move-exception p0

    .line 49
    const/4 p0, 0x0

    return p0
.end method

.method private static declared-synchronized healthy()V
    .registers 4

    const-class v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGuard;

    monitor-enter v0

    .line 119
    :try_start_3
    sget-object v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGuard;->strikes:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalStrikes;
    :try_end_5
    .catchall {:try_start_3 .. :try_end_5} :catchall_17

    if-nez v1, :cond_9

    monitor-exit v0

    return-void

    .line 120
    :cond_9
    :try_start_9
    sget-object v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGuard;->strikes:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalStrikes;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalStrikes;->healthy(J)V

    .line 121
    invoke-static {}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGuard;->write()V
    :try_end_15
    .catchall {:try_start_9 .. :try_end_15} :catchall_17

    .line 122
    monitor-exit v0

    return-void

    .line 118
    :catchall_17
    move-exception v1

    :try_start_18
    monitor-exit v0
    :try_end_19
    .catchall {:try_start_18 .. :try_end_19} :catchall_17

    throw v1
.end method

.method static synthetic lambda$watchCrashes$0(Ljava/lang/Thread$UncaughtExceptionHandler;Ljava/lang/Thread;Ljava/lang/Throwable;)V
    .registers 4

    .line 147
    :try_start_0
    invoke-static {p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGuard;->crashed(Ljava/lang/Throwable;)V
    :try_end_3
    .catchall {:try_start_0 .. :try_end_3} :catchall_4

    .line 149
    goto :goto_5

    .line 148
    :catchall_4
    move-exception v0

    .line 150
    :goto_5
    if-eqz p0, :cond_b

    .line 151
    invoke-interface {p0, p1, p2}, Ljava/lang/Thread$UncaughtExceptionHandler;->uncaughtException(Ljava/lang/Thread;Ljava/lang/Throwable;)V

    goto :goto_17

    .line 153
    :cond_b
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result p0

    invoke-static {p0}, Landroid/os/Process;->killProcess(I)V

    .line 154
    const/16 p0, 0xa

    invoke-static {p0}, Ljava/lang/System;->exit(I)V

    .line 156
    :goto_17
    return-void
.end method

.method private static read()Ljava/lang/String;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 164
    const/4 v0, 0x0

    :try_start_1
    sget-object v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGuard;->file:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v1

    const-class v2, Ljava/nio/file/attribute/BasicFileAttributes;

    const/4 v3, 0x0

    new-array v3, v3, [Ljava/nio/file/LinkOption;

    invoke-static {v1, v2, v3}, Ljava/nio/file/Files;->readAttributes(Ljava/nio/file/Path;Ljava/lang/Class;[Ljava/nio/file/LinkOption;)Ljava/nio/file/attribute/BasicFileAttributes;

    move-result-object v1
    :try_end_10
    .catch Ljava/nio/file/NoSuchFileException; {:try_start_1 .. :try_end_10} :catch_3c

    .line 167
    nop

    .line 168
    invoke-interface {v1}, Ljava/nio/file/attribute/BasicFileAttributes;->isRegularFile()Z

    move-result v2

    if-eqz v2, :cond_34

    .line 169
    invoke-interface {v1}, Ljava/nio/file/attribute/BasicFileAttributes;->size()J

    move-result-wide v1

    const-wide/16 v3, 0x1000

    cmp-long v1, v1, v3

    if-lez v1, :cond_22

    return-object v0

    .line 170
    :cond_22
    new-instance v0, Ljava/lang/String;

    sget-object v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGuard;->file:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v1

    invoke-static {v1}, Ljava/nio/file/Files;->readAllBytes(Ljava/nio/file/Path;)[B

    move-result-object v1

    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v0, v1, v2}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    return-object v0

    .line 168
    :cond_34
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Unexpected crash guard file type"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 165
    :catch_3c
    move-exception v1

    .line 166
    return-object v0
.end method

.method private static turnOff(Landroid/content/ContentResolver;)V
    .registers 7

    .line 89
    const-string v0, "off"

    const-string v1, "persist.sys.qs_panel_style"

    sget-object v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGuard;->strikes:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalStrikes;

    iget v2, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalStrikes;->early:I

    sget-object v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGuard;->strikes:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalStrikes;

    iget-object v3, v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalStrikes;->crashes:Ljava/util/ArrayList;

    .line 90
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "IchthysOS quick panel turned off after repeated SystemUI crashes (early deaths "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, ", panel crashes "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ")"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 89
    const-string v3, "ShoalQs"

    invoke-static {v3, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 93
    nop

    .line 95
    const/4 v2, 0x0

    :try_start_3a
    const-string v4, "k4_shoal_forced_off"

    const-string v5, "1"

    invoke-static {p0, v4, v5}, Landroid/provider/Settings$Global;->putString(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_4b

    invoke-static {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGuard;->forcedOff(Landroid/content/ContentResolver;)Z

    move-result v4
    :try_end_48
    .catchall {:try_start_3a .. :try_end_48} :catchall_4c

    if-eqz v4, :cond_4b

    const/4 v2, 0x1

    .line 98
    :cond_4b
    goto :goto_52

    .line 96
    :catchall_4c
    move-exception v4

    .line 97
    const-string v5, "crash guard: could not store panel choice"

    invoke-static {v3, v5, v4}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 100
    :goto_52
    :try_start_52
    invoke-static {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSplit;->restore(Landroid/content/ContentResolver;)V
    :try_end_55
    .catchall {:try_start_52 .. :try_end_55} :catchall_56

    .line 103
    goto :goto_5c

    .line 101
    :catchall_56
    move-exception p0

    .line 102
    const-string v4, "could not restore the shade mode"

    invoke-static {v3, v4, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 105
    :goto_5c
    :try_start_5c
    invoke-static {v1, v0}, Landroid/os/SystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 106
    const-string p0, ""

    invoke-static {v1, p0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0
    :try_end_69
    .catchall {:try_start_5c .. :try_end_69} :catchall_6b

    or-int/2addr v2, p0

    .line 109
    goto :goto_6c

    .line 107
    :catchall_6b
    move-exception p0

    .line 110
    :goto_6c
    if-eqz v2, :cond_77

    .line 111
    sget-object p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGuard;->strikes:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalStrikes;

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalStrikes;->clear()V

    .line 112
    invoke-static {}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGuard;->write()V

    goto :goto_7c

    .line 114
    :cond_77
    const-string p0, "crash guard: keeping strikes for the next start"

    invoke-static {v3, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 116
    :goto_7c
    return-void
.end method

.method private static watchCrashes()V
    .registers 2

    .line 144
    invoke-static {}, Ljava/lang/Thread;->getDefaultUncaughtExceptionHandler()Ljava/lang/Thread$UncaughtExceptionHandler;

    move-result-object v0

    .line 145
    new-instance v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGuard$$ExternalSyntheticLambda0;

    invoke-direct {v1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGuard$$ExternalSyntheticLambda0;-><init>(Ljava/lang/Thread$UncaughtExceptionHandler;)V

    invoke-static {v1}, Ljava/lang/Thread;->setDefaultUncaughtExceptionHandler(Ljava/lang/Thread$UncaughtExceptionHandler;)V

    .line 157
    return-void
.end method

.method private static write()V
    .registers 5

    .line 176
    const-string v0, "ShoalQs"

    :try_start_2
    new-instance v1, Ljava/io/File;

    sget-object v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGuard;->file:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ".tmp"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 177
    new-instance v2, Ljava/io/FileOutputStream;

    invoke-direct {v2, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_25
    .catchall {:try_start_2 .. :try_end_25} :catchall_6d

    .line 178
    :try_start_25
    sget-object v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGuard;->strikes:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalStrikes;

    invoke-virtual {v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalStrikes;->encode()Ljava/lang/String;

    move-result-object v3

    sget-object v4, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v3, v4}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/io/FileOutputStream;->write([B)V

    .line 179
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->getFD()Ljava/io/FileDescriptor;

    move-result-object v3

    invoke-virtual {v3}, Ljava/io/FileDescriptor;->sync()V
    :try_end_3b
    .catchall {:try_start_25 .. :try_end_3b} :catchall_63

    .line 180
    :try_start_3b
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V

    .line 181
    sget-object v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGuard;->file:Ljava/io/File;

    invoke-virtual {v1, v2}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v1

    if-nez v1, :cond_62

    sget-object v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGuard;->file:Ljava/io/File;

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "crash guard: could not replace "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_62
    .catchall {:try_start_3b .. :try_end_62} :catchall_6d

    .line 184
    :cond_62
    goto :goto_8a

    .line 177
    :catchall_63
    move-exception v1

    :try_start_64
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V
    :try_end_67
    .catchall {:try_start_64 .. :try_end_67} :catchall_68

    goto :goto_6c

    :catchall_68
    move-exception v2

    :try_start_69
    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_6c
    throw v1
    :try_end_6d
    .catchall {:try_start_69 .. :try_end_6d} :catchall_6d

    .line 182
    :catchall_6d
    move-exception v1

    .line 183
    sget-object v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGuard;->file:Ljava/io/File;

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "crash guard: could not write "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 185
    :goto_8a
    return-void
.end method
