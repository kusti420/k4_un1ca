.class public Lorg/ichthys/abyss/NetLogService;
.super Landroid/app/Service;


# static fields
.field static final ACTION_MARK:Ljava/lang/String; = "org.ichthys.abyss.netlog.MARK"

.field private static final CHANNEL:Ljava/lang/String; = "netlog"

.field private static final EXTRA_TILE:Ljava/lang/String; = "tile"

.field private static final NOTE_ID:I = 0x4e4c

.field private static final PROBE_HOST:Ljava/lang/String; = "1.1.1.1"

.field private static final PROBE_PORT:I = 0x1bb

.field private static final PROBE_TIMEOUT_MS:I = 0x7d0


# instance fields
.field private dir:Ljava/io/File;

.field private main:Ljava/lang/Process;

.field private prober:Ljava/lang/Thread;

.field private radio:Ljava/lang/Process;

.field private volatile running:Z

.field private sampler:Ljava/lang/Thread;


# direct methods
.method public static synthetic $r8$lambda$-qoQXbJhzRrxBVU0SOKVuSilJmU(Lorg/ichthys/abyss/NetLogService;)V
    .registers 1

    invoke-direct {p0}, Lorg/ichthys/abyss/NetLogService;->sample()V

    return-void
.end method

.method public static synthetic $r8$lambda$Y1mKPbmui_IZleSwd3uJftOTLd0(Lorg/ichthys/abyss/NetLogService;)V
    .registers 1

    invoke-direct {p0}, Lorg/ichthys/abyss/NetLogService;->probe()V

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    return-void
.end method

.method private static connect(Landroid/net/Network;)Ljava/lang/String;
    .registers 6

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    :try_start_4
    invoke-virtual {p0}, Landroid/net/Network;->getSocketFactory()Ljavax/net/SocketFactory;

    move-result-object p0

    invoke-virtual {p0}, Ljavax/net/SocketFactory;->createSocket()Ljava/net/Socket;

    move-result-object p0
    :try_end_c
    .catch Ljava/net/SocketTimeoutException; {:try_start_4 .. :try_end_c} :catch_4d
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_c} :catch_35
    .catch Ljava/lang/RuntimeException; {:try_start_4 .. :try_end_c} :catch_35

    :try_start_c
    new-instance v2, Ljava/net/InetSocketAddress;

    const-string v3, "1.1.1.1"

    const/16 v4, 0x1bb

    invoke-direct {v2, v3, v4}, Ljava/net/InetSocketAddress;-><init>(Ljava/lang/String;I)V

    const/16 v3, 0x7d0

    invoke-virtual {p0, v2, v3}, Ljava/net/Socket;->connect(Ljava/net/SocketAddress;I)V

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    sub-long/2addr v2, v0

    invoke-static {v2, v3}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v0
    :try_end_23
    .catchall {:try_start_c .. :try_end_23} :catchall_29

    if-eqz p0, :cond_28

    :try_start_25
    invoke-virtual {p0}, Ljava/net/Socket;->close()V
    :try_end_28
    .catch Ljava/net/SocketTimeoutException; {:try_start_25 .. :try_end_28} :catch_4d
    .catch Ljava/io/IOException; {:try_start_25 .. :try_end_28} :catch_35
    .catch Ljava/lang/RuntimeException; {:try_start_25 .. :try_end_28} :catch_35

    :cond_28
    return-object v0

    :catchall_29
    move-exception v0

    if-eqz p0, :cond_34

    :try_start_2c
    invoke-virtual {p0}, Ljava/net/Socket;->close()V
    :try_end_2f
    .catchall {:try_start_2c .. :try_end_2f} :catchall_30

    goto :goto_34

    :catchall_30
    move-exception p0

    :try_start_31
    invoke-virtual {v0, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_34
    :goto_34
    throw v0
    :try_end_35
    .catch Ljava/net/SocketTimeoutException; {:try_start_31 .. :try_end_35} :catch_4d
    .catch Ljava/io/IOException; {:try_start_31 .. :try_end_35} :catch_35
    .catch Ljava/lang/RuntimeException; {:try_start_31 .. :try_end_35} :catch_35

    :catch_35
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "ERR:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :catch_4d
    const-string p0, "LOSS"

    return-object p0
.end method

.method private counters()Ljava/util/Map;
    .registers 19
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "[J>;"
        }
    .end annotation

    new-instance v1, Ljava/util/LinkedHashMap;

    invoke-direct {v1}, Ljava/util/LinkedHashMap;-><init>()V

    const/4 v2, 0x3

    const/4 v3, 0x2

    const/4 v4, 0x4

    const/4 v5, 0x1

    const/4 v6, 0x0

    :try_start_a
    new-instance v7, Ljava/io/BufferedReader;

    new-instance v0, Ljava/io/FileReader;

    const-string v8, "/proc/net/dev"

    invoke-direct {v0, v8}, Ljava/io/FileReader;-><init>(Ljava/lang/String;)V

    invoke-direct {v7, v0}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_16
    .catch Ljava/io/IOException; {:try_start_a .. :try_end_16} :catch_a7
    .catch Ljava/lang/RuntimeException; {:try_start_a .. :try_end_16} :catch_a7

    :goto_16
    :try_start_16
    invoke-virtual {v7}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_8e

    const/16 v8, 0x3a

    invoke-virtual {v0, v8}, Ljava/lang/String;->indexOf(I)I

    move-result v8

    if-gez v8, :cond_25

    goto :goto_16

    :cond_25
    invoke-virtual {v0, v6, v8}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v9

    const-string v10, "rmnet"

    invoke-virtual {v9, v10}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v10

    if-nez v10, :cond_4e

    const-string v10, "wlan"

    invoke-virtual {v9, v10}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v10

    if-nez v10, :cond_4e

    const-string v10, "tun"

    invoke-virtual {v9, v10}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v10

    if-nez v10, :cond_4e

    const-string v10, "swlan"

    invoke-virtual {v9, v10}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v10

    if-nez v10, :cond_4e

    goto :goto_16

    :cond_4e
    add-int/lit8 v8, v8, 0x1

    invoke-virtual {v0, v8}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    const-string v8, "\\s+"

    invoke-virtual {v0, v8}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    array-length v8, v0

    const/16 v10, 0xa

    if-ge v8, v10, :cond_64

    goto :goto_16

    :cond_64
    aget-object v8, v0, v5

    invoke-static {v8}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v10

    const/16 v8, 0x9

    aget-object v8, v0, v8

    invoke-static {v8}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v12

    aget-object v8, v0, v6

    invoke-static {v8}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v14

    const/16 v8, 0x8

    aget-object v0, v0, v8

    invoke-static {v0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v16

    new-array v0, v4, [J

    aput-wide v10, v0, v6

    aput-wide v12, v0, v5

    aput-wide v14, v0, v3

    aput-wide v16, v0, v2

    invoke-interface {v1, v9, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_16

    :cond_8e
    invoke-interface {v1}, Ljava/util/Map;->isEmpty()Z

    move-result v0
    :try_end_92
    .catchall {:try_start_16 .. :try_end_92} :catchall_9c

    if-nez v0, :cond_98

    :try_start_94
    invoke-virtual {v7}, Ljava/io/BufferedReader;->close()V

    return-object v1

    :cond_98
    invoke-virtual {v7}, Ljava/io/BufferedReader;->close()V
    :try_end_9b
    .catch Ljava/io/IOException; {:try_start_94 .. :try_end_9b} :catch_a7
    .catch Ljava/lang/RuntimeException; {:try_start_94 .. :try_end_9b} :catch_a7

    goto :goto_a7

    :catchall_9c
    move-exception v0

    move-object v8, v0

    :try_start_9e
    invoke-virtual {v7}, Ljava/io/BufferedReader;->close()V
    :try_end_a1
    .catchall {:try_start_9e .. :try_end_a1} :catchall_a2

    goto :goto_a6

    :catchall_a2
    move-exception v0

    :try_start_a3
    invoke-virtual {v8, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_a6
    throw v8
    :try_end_a7
    .catch Ljava/io/IOException; {:try_start_a3 .. :try_end_a7} :catch_a7
    .catch Ljava/lang/RuntimeException; {:try_start_a3 .. :try_end_a7} :catch_a7

    :catch_a7
    :goto_a7
    invoke-direct/range {p0 .. p0}, Lorg/ichthys/abyss/NetLogService;->interfaces()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_af
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_dd

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    invoke-static {v7}, Landroid/net/TrafficStats;->getRxPackets(Ljava/lang/String;)J

    move-result-wide v8

    invoke-static {v7}, Landroid/net/TrafficStats;->getTxPackets(Ljava/lang/String;)J

    move-result-wide v10

    invoke-static {v7}, Landroid/net/TrafficStats;->getRxBytes(Ljava/lang/String;)J

    move-result-wide v12

    invoke-static {v7}, Landroid/net/TrafficStats;->getTxBytes(Ljava/lang/String;)J

    move-result-wide v14

    move/from16 v16, v2

    new-array v2, v4, [J

    aput-wide v8, v2, v6

    aput-wide v10, v2, v5

    aput-wide v12, v2, v3

    aput-wide v14, v2, v16

    invoke-interface {v1, v7, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move/from16 v2, v16

    goto :goto_af

    :cond_dd
    return-object v1
.end method

.method private foreground()V
    .registers 6

    const-class v0, Landroid/app/NotificationManager;

    invoke-virtual {p0, v0}, Lorg/ichthys/abyss/NetLogService;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    new-instance v1, Landroid/app/NotificationChannel;

    const v2, 0x7f040118

    invoke-virtual {p0, v2}, Lorg/ichthys/abyss/NetLogService;->getString(I)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x2

    const-string v4, "netlog"

    invoke-direct {v1, v4, v2, v3}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    invoke-virtual {v0, v1}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V

    new-instance v0, Landroid/content/Intent;

    const-class v1, Lorg/ichthys/abyss/NetLogActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/high16 v1, 0x4000000

    const/4 v2, 0x0

    invoke-static {p0, v2, v0, v1}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v0

    new-instance v1, Landroid/app/Notification$Builder;

    invoke-direct {v1, p0, v4}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    const v2, 0x108007d

    invoke-virtual {v1, v2}, Landroid/app/Notification$Builder;->setSmallIcon(I)Landroid/app/Notification$Builder;

    move-result-object v1

    const v2, 0x7f040111

    invoke-virtual {p0, v2}, Lorg/ichthys/abyss/NetLogService;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v1

    const v2, 0x7f040107

    invoke-virtual {p0, v2}, Lorg/ichthys/abyss/NetLogService;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/app/Notification$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/app/Notification$Builder;->setOngoing(Z)Landroid/app/Notification$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object v0

    const/16 v1, 0x4e4c

    const/high16 v2, 0x40000000    # 2.0f

    invoke-virtual {p0, v1, v0, v2}, Lorg/ichthys/abyss/NetLogService;->startForeground(ILandroid/app/Notification;I)V

    return-void
.end method

.method private interfaces()Ljava/util/List;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const-class v1, Landroid/net/ConnectivityManager;

    invoke-virtual {p0, v1}, Lorg/ichthys/abyss/NetLogService;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/ConnectivityManager;

    invoke-virtual {p0}, Landroid/net/ConnectivityManager;->getAllNetworks()[Landroid/net/Network;

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x0

    :goto_13
    if-ge v3, v2, :cond_37

    aget-object v4, v1, v3

    invoke-virtual {p0, v4}, Landroid/net/ConnectivityManager;->getLinkProperties(Landroid/net/Network;)Landroid/net/LinkProperties;

    move-result-object v4

    if-eqz v4, :cond_34

    invoke-virtual {v4}, Landroid/net/LinkProperties;->getInterfaceName()Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_34

    invoke-virtual {v4}, Landroid/net/LinkProperties;->getInterfaceName()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v0, v5}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_34

    invoke-virtual {v4}, Landroid/net/LinkProperties;->getInterfaceName()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_34
    add-int/lit8 v3, v3, 0x1

    goto :goto_13

    :cond_37
    const-string p0, "rmnet_ipa0"

    invoke-interface {v0, p0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_42

    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_42
    return-object v0
.end method

.method private logcat(Ljava/lang/String;Ljava/lang/String;II)Ljava/lang/Process;
    .registers 17

    :try_start_0
    new-instance v0, Ljava/lang/ProcessBuilder;

    const-string v1, "logcat"

    const-string v2, "-b"

    const-string v4, "-v"

    const-string v5, "threadtime"

    const-string v6, "-f"

    const-string v8, "-r"

    invoke-static {p3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v9

    const-string v10, "-n"

    invoke-static/range {p4 .. p4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v11

    move-object v3, p1

    move-object v7, p2

    filled-new-array/range {v1 .. v11}, [Ljava/lang/String;

    move-result-object p2

    invoke-direct {v0, p2}, Ljava/lang/ProcessBuilder;-><init>([Ljava/lang/String;)V

    iget-object p2, p0, Lorg/ichthys/abyss/NetLogService;->dir:Ljava/io/File;

    invoke-virtual {v0, p2}, Ljava/lang/ProcessBuilder;->directory(Ljava/io/File;)Ljava/lang/ProcessBuilder;

    move-result-object p2

    const/4 v0, 0x1

    invoke-virtual {p2, v0}, Ljava/lang/ProcessBuilder;->redirectErrorStream(Z)Ljava/lang/ProcessBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    move-result-object p0
    :try_end_30
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_30} :catch_31

    return-object p0

    :catch_31
    move-exception v0

    move-object p2, v0

    iget-object v0, p0, Lorg/ichthys/abyss/NetLogService;->dir:Ljava/io/File;

    new-instance v1, Ljava/io/File;

    iget-object p0, p0, Lorg/ichthys/abyss/NetLogService;->dir:Ljava/io/File;

    const-string v2, "stalls.log"

    invoke-direct {v1, p0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {p2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v2, "=== logcat "

    invoke-direct {p2, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " failed: "

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, v1, p0}, Lorg/ichthys/abyss/NetLog;->append(Ljava/io/File;Ljava/io/File;Ljava/lang/String;)Z

    const/4 p0, 0x0

    return-object p0
.end method

.method private mark(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 7

    invoke-static {}, Lorg/ichthys/abyss/NetLog;->now()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "=== "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    iget-object v0, p0, Lorg/ichthys/abyss/NetLogService;->dir:Ljava/io/File;

    new-instance v1, Ljava/io/File;

    iget-object v2, p0, Lorg/ichthys/abyss/NetLogService;->dir:Ljava/io/File;

    const-string v3, "stalls.log"

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v0, v1, p2}, Lorg/ichthys/abyss/NetLog;->append(Ljava/io/File;Ljava/io/File;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_36

    const-string v1, "K4NetLog"

    invoke-static {v1, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_36
    iget-object v1, p0, Lorg/ichthys/abyss/NetLogService;->dir:Ljava/io/File;

    invoke-static {v1, p1}, Lorg/ichthys/abyss/NetLog;->snapshotFile(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    if-nez p1, :cond_3f

    return v0

    :cond_3f
    iget-object v1, p0, Lorg/ichthys/abyss/NetLogService;->dir:Ljava/io/File;

    invoke-virtual {p0}, Lorg/ichthys/abyss/NetLogService;->state()Ljava/lang/String;

    move-result-object p0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "\n"

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p1, p0}, Lorg/ichthys/abyss/NetLog;->append(Ljava/io/File;Ljava/io/File;Ljava/lang/String;)Z

    return v0
.end method

.method private physicalDefault()Ljava/lang/String;
    .registers 6

    const-class v0, Landroid/net/ConnectivityManager;

    invoke-virtual {p0, v0}, Lorg/ichthys/abyss/NetLogService;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/ConnectivityManager;

    invoke-virtual {p0}, Landroid/net/ConnectivityManager;->getActiveNetwork()Landroid/net/Network;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_10

    return-object v1

    :cond_10
    invoke-virtual {p0, v0}, Landroid/net/ConnectivityManager;->getNetworkCapabilities(Landroid/net/Network;)Landroid/net/NetworkCapabilities;

    move-result-object v2

    if-nez v2, :cond_17

    return-object v1

    :cond_17
    const/4 v3, 0x4

    invoke-virtual {v2, v3}, Landroid/net/NetworkCapabilities;->hasTransport(I)Z

    move-result v4

    if-eqz v4, :cond_43

    invoke-virtual {v2}, Landroid/net/NetworkCapabilities;->getUnderlyingNetworks()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_42

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    const/4 v4, 0x1

    if-eq v2, v4, :cond_2c

    goto :goto_42

    :cond_2c
    const/4 v2, 0x0

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/Network;

    if-nez v0, :cond_36

    return-object v1

    :cond_36
    invoke-virtual {p0, v0}, Landroid/net/ConnectivityManager;->getNetworkCapabilities(Landroid/net/Network;)Landroid/net/NetworkCapabilities;

    move-result-object v2

    if-eqz v2, :cond_42

    invoke-virtual {v2, v3}, Landroid/net/NetworkCapabilities;->hasTransport(I)Z

    move-result v2

    if-eqz v2, :cond_43

    :cond_42
    :goto_42
    return-object v1

    :cond_43
    invoke-virtual {p0, v0}, Landroid/net/ConnectivityManager;->getLinkProperties(Landroid/net/Network;)Landroid/net/LinkProperties;

    move-result-object p0

    if-nez p0, :cond_4a

    return-object v1

    :cond_4a
    invoke-virtual {p0}, Landroid/net/LinkProperties;->getInterfaceName()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private probe()V
    .registers 22

    move-object/from16 v1, p0

    new-instance v2, Ljava/io/File;

    iget-object v0, v1, Lorg/ichthys/abyss/NetLogService;->dir:Ljava/io/File;

    const-string v3, "probe.log"

    invoke-direct {v2, v0, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const-class v0, Landroid/os/PowerManager;

    invoke-virtual {v1, v0}, Lorg/ichthys/abyss/NetLogService;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Landroid/os/PowerManager;

    const-class v0, Landroid/net/ConnectivityManager;

    invoke-virtual {v1, v0}, Lorg/ichthys/abyss/NetLogService;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    move-object v4, v0

    check-cast v4, Landroid/net/ConnectivityManager;

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    move-object v5, v0

    :goto_23
    iget-boolean v0, v1, Lorg/ichthys/abyss/NetLogService;->running:Z

    if-eqz v0, :cond_19d

    const-wide/16 v6, 0xbb8

    :try_start_29
    invoke-static {v6, v7}, Ljava/lang/Thread;->sleep(J)V
    :try_end_2c
    .catch Ljava/lang/InterruptedException; {:try_start_29 .. :try_end_2c} :catch_19d

    invoke-virtual {v3}, Landroid/os/PowerManager;->isInteractive()Z

    move-result v0

    if-nez v0, :cond_36

    invoke-interface {v5}, Ljava/util/Map;->clear()V

    goto :goto_23

    :cond_36
    :try_start_36
    new-instance v6, Ljava/util/LinkedHashMap;

    invoke-direct {v6}, Ljava/util/LinkedHashMap;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-static {}, Lorg/ichthys/abyss/NetLog;->now()Ljava/lang/String;

    move-result-object v8

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4}, Landroid/net/ConnectivityManager;->getAllNetworks()[Landroid/net/Network;

    move-result-object v8

    array-length v9, v8

    const/4 v11, 0x0

    :goto_4f
    if-ge v11, v9, :cond_135

    aget-object v12, v8, v11

    invoke-virtual {v4, v12}, Landroid/net/ConnectivityManager;->getNetworkCapabilities(Landroid/net/Network;)Landroid/net/NetworkCapabilities;

    move-result-object v13

    invoke-virtual {v4, v12}, Landroid/net/ConnectivityManager;->getLinkProperties(Landroid/net/Network;)Landroid/net/LinkProperties;

    move-result-object v14

    if-eqz v13, :cond_11f

    if-eqz v14, :cond_11f

    const/16 v15, 0xc

    invoke-virtual {v13, v15}, Landroid/net/NetworkCapabilities;->hasCapability(I)Z

    move-result v15

    if-nez v15, :cond_69

    goto/16 :goto_11f

    :cond_69
    const/4 v15, 0x4

    invoke-virtual {v13, v15}, Landroid/net/NetworkCapabilities;->hasTransport(I)Z

    move-result v15
    :try_end_6e
    .catch Ljava/lang/RuntimeException; {:try_start_36 .. :try_end_6e} :catch_16e

    const/4 v10, 0x1

    if-eqz v15, :cond_7b

    :try_start_71
    const-string v13, "vpn"
    :try_end_73
    .catch Ljava/lang/RuntimeException; {:try_start_71 .. :try_end_73} :catch_75

    :goto_73
    const/4 v15, 0x0

    goto :goto_90

    :catch_75
    move-exception v0

    move-object v15, v3

    move-object/from16 v17, v4

    goto/16 :goto_174

    :cond_7b
    :try_start_7b
    invoke-virtual {v13, v10}, Landroid/net/NetworkCapabilities;->hasTransport(I)Z

    move-result v15
    :try_end_7f
    .catch Ljava/lang/RuntimeException; {:try_start_7b .. :try_end_7f} :catch_16e

    if-eqz v15, :cond_84

    :try_start_81
    const-string v13, "wifi"
    :try_end_83
    .catch Ljava/lang/RuntimeException; {:try_start_81 .. :try_end_83} :catch_75

    goto :goto_73

    :cond_84
    const/4 v15, 0x0

    :try_start_85
    invoke-virtual {v13, v15}, Landroid/net/NetworkCapabilities;->hasTransport(I)Z

    move-result v13
    :try_end_89
    .catch Ljava/lang/RuntimeException; {:try_start_85 .. :try_end_89} :catch_16e

    if-eqz v13, :cond_8e

    :try_start_8b
    const-string v13, "mobile"
    :try_end_8d
    .catch Ljava/lang/RuntimeException; {:try_start_8b .. :try_end_8d} :catch_75

    goto :goto_90

    :cond_8e
    :try_start_8e
    const-string v13, "other"

    :goto_90
    invoke-static {v12}, Lorg/ichthys/abyss/NetLogService;->connect(Landroid/net/Network;)Ljava/lang/String;

    move-result-object v10

    const-string v15, "LOSS"

    invoke-virtual {v15, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v15
    :try_end_9a
    .catch Ljava/lang/RuntimeException; {:try_start_8e .. :try_end_9a} :catch_16e

    if-eqz v15, :cond_f9

    move-object v15, v3

    move-object/from16 v17, v4

    :try_start_9f
    invoke-virtual {v12}, Landroid/net/Network;->getNetworkHandle()J

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v12

    invoke-interface {v5, v12}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/Boolean;
    :try_end_ad
    .catch Ljava/lang/RuntimeException; {:try_start_9f .. :try_end_ad} :catch_f6

    move-object/from16 v18, v5

    :try_start_af
    sget-object v5, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {v5, v12}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_df

    invoke-virtual {v14}, Landroid/net/LinkProperties;->getInterfaceName()Ljava/lang/String;

    move-result-object v5

    move-object/from16 v19, v8

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v20, v9

    const-string v9, "("

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, ") handle="

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_e3

    :cond_df
    move-object/from16 v19, v8

    move/from16 v20, v9

    :goto_e3
    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    if-eqz v12, :cond_ec

    const/16 v16, 0x1

    goto :goto_ee

    :cond_ec
    const/16 v16, 0x0

    :goto_ee
    invoke-static/range {v16 .. v16}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    invoke-interface {v6, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_102

    :catch_f6
    move-exception v0

    goto/16 :goto_172

    :cond_f9
    move-object v15, v3

    move-object/from16 v17, v4

    move-object/from16 v18, v5

    move-object/from16 v19, v8

    move/from16 v20, v9

    :goto_102
    const/16 v3, 0x20

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v3, 0x28

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Landroid/net/LinkProperties;->getInterfaceName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ")="

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_128

    :cond_11f
    :goto_11f
    move-object v15, v3

    move-object/from16 v17, v4

    move-object/from16 v18, v5

    move-object/from16 v19, v8

    move/from16 v20, v9

    :goto_128
    add-int/lit8 v11, v11, 0x1

    move-object v3, v15

    move-object/from16 v4, v17

    move-object/from16 v5, v18

    move-object/from16 v8, v19

    move/from16 v9, v20

    goto/16 :goto_4f

    :cond_135
    move-object v15, v3

    move-object/from16 v17, v4

    move-object/from16 v18, v5

    iget-object v3, v1, Lorg/ichthys/abyss/NetLogService;->dir:Ljava/io/File;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v2, v4}, Lorg/ichthys/abyss/NetLog;->append(Ljava/io/File;Ljava/io/File;Ljava/lang/String;)Z
    :try_end_143
    .catch Ljava/lang/RuntimeException; {:try_start_af .. :try_end_143} :catch_16a

    :try_start_143
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_165

    const-string v3, "STALL"

    const-string v4, ", "

    invoke-static {v4, v0}, Ljava/lang/String;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object v0

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "probe lost twice: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v3, v0}, Lorg/ichthys/abyss/NetLogService;->mark(Ljava/lang/String;Ljava/lang/String;)Z
    :try_end_165
    .catch Ljava/lang/RuntimeException; {:try_start_143 .. :try_end_165} :catch_167

    :cond_165
    move-object v5, v6

    goto :goto_198

    :catch_167
    move-exception v0

    move-object v5, v6

    goto :goto_174

    :catch_16a
    move-exception v0

    move-object/from16 v5, v18

    goto :goto_174

    :catch_16e
    move-exception v0

    move-object v15, v3

    move-object/from16 v17, v4

    :goto_172
    move-object/from16 v18, v5

    :goto_174
    invoke-interface {v5}, Ljava/util/Map;->clear()V

    iget-object v3, v1, Lorg/ichthys/abyss/NetLogService;->dir:Ljava/io/File;

    invoke-static {}, Lorg/ichthys/abyss/NetLog;->now()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " probe error "

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v2, v0}, Lorg/ichthys/abyss/NetLog;->append(Ljava/io/File;Ljava/io/File;Ljava/lang/String;)Z

    :goto_198
    move-object v3, v15

    move-object/from16 v4, v17

    goto/16 :goto_23

    :catch_19d
    :cond_19d
    return-void
.end method

.method static requestMark(Landroid/content/Context;)V
    .registers 4

    new-instance v0, Landroid/content/Intent;

    const-class v1, Lorg/ichthys/abyss/NetLogService;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "org.ichthys.abyss.netlog.MARK"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    const-string v1, "tile"

    instance-of v2, p0, Lorg/ichthys/abyss/MarkTile;

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    move-result-object v0

    :try_start_15
    invoke-virtual {p0, v0}, Landroid/content/Context;->startForegroundService(Landroid/content/Intent;)Landroid/content/ComponentName;

    move-result-object v0
    :try_end_19
    .catch Ljava/lang/IllegalStateException; {:try_start_15 .. :try_end_19} :catch_1c
    .catch Ljava/lang/SecurityException; {:try_start_15 .. :try_end_19} :catch_1c

    if-eqz v0, :cond_1c

    return-void

    :catch_1c
    :cond_1c
    const v0, 0x7f040145

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method private sample()V
    .registers 30

    move-object/from16 v1, p0

    new-instance v2, Ljava/io/File;

    iget-object v0, v1, Lorg/ichthys/abyss/NetLogService;->dir:Ljava/io/File;

    const-string v3, "net1hz.log"

    invoke-direct {v2, v0, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance v3, Ljava/io/File;

    iget-object v0, v1, Lorg/ichthys/abyss/NetLogService;->dir:Ljava/io/File;

    const-string v4, "stalls.log"

    invoke-direct {v3, v0, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const/4 v4, 0x3

    new-array v5, v4, [[J

    new-array v6, v4, [J

    const/4 v0, 0x0

    const/4 v11, 0x0

    const-wide/16 v12, 0x0

    const/4 v14, 0x0

    :goto_1e
    iget-boolean v15, v1, Lorg/ichthys/abyss/NetLogService;->running:Z

    if-eqz v15, :cond_1c8

    const-wide/16 v15, 0x3e8

    :try_start_24
    invoke-static/range {v15 .. v16}, Ljava/lang/Thread;->sleep(J)V
    :try_end_27
    .catch Ljava/lang/InterruptedException; {:try_start_24 .. :try_end_27} :catch_1c8

    :try_start_27
    invoke-direct {v1}, Lorg/ichthys/abyss/NetLogService;->counters()Ljava/util/Map;

    move-result-object v15

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v16

    invoke-direct {v1}, Lorg/ichthys/abyss/NetLogService;->physicalDefault()Ljava/lang/String;

    move-result-object v8
    :try_end_33
    .catch Ljava/lang/RuntimeException; {:try_start_27 .. :try_end_33} :catch_1a8

    const-wide/16 v18, 0x0

    :try_start_35
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-static {}, Lorg/ichthys/abyss/NetLog;->now()Ljava/lang/String;

    move-result-object v10

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v10, " default="

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v15}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v10

    invoke-interface {v10}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :goto_4e
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v20
    :try_end_52
    .catch Ljava/lang/RuntimeException; {:try_start_35 .. :try_end_52} :catch_1a4

    const/16 v21, 0x0

    const/16 v22, 0x2

    const/4 v7, 0x1

    if-eqz v20, :cond_bb

    :try_start_59
    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v20

    check-cast v20, Ljava/util/Map$Entry;

    invoke-interface/range {v20 .. v20}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v23

    check-cast v23, [J

    aget-wide v24, v23, v21
    :try_end_67
    .catch Ljava/lang/RuntimeException; {:try_start_59 .. :try_end_67} :catch_b5

    cmp-long v24, v24, v18

    if-nez v24, :cond_76

    :try_start_6b
    aget-wide v24, v23, v7
    :try_end_6d
    .catch Ljava/lang/RuntimeException; {:try_start_6b .. :try_end_6d} :catch_72

    cmp-long v24, v24, v18

    if-nez v24, :cond_76

    goto :goto_4e

    :catch_72
    move-exception v0

    move v7, v4

    goto/16 :goto_1a1

    :cond_76
    move/from16 v24, v7

    const/16 v7, 0x20

    :try_start_7a
    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-interface/range {v20 .. v20}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, " rxp="

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_8b
    .catch Ljava/lang/RuntimeException; {:try_start_7a .. :try_end_8b} :catch_b5

    move v7, v4

    move-object/from16 v20, v5

    :try_start_8e
    aget-wide v4, v23, v21

    invoke-virtual {v9, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v4, " txp="

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-wide v4, v23, v24

    invoke-virtual {v9, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v4, " rxb="

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-wide v4, v23, v22

    invoke-virtual {v9, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v4, " txb="

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-wide v4, v23, v7

    invoke-virtual {v9, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move v4, v7

    move-object/from16 v5, v20

    goto :goto_4e

    :catch_b5
    move-exception v0

    move v7, v4

    move-object/from16 v20, v5

    goto/16 :goto_1a1

    :cond_bb
    move-object/from16 v20, v5

    move/from16 v24, v7

    move v7, v4

    iget-object v4, v1, Lorg/ichthys/abyss/NetLogService;->dir:Ljava/io/File;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v2, v5}, Lorg/ichthys/abyss/NetLog;->append(Ljava/io/File;Ljava/io/File;Ljava/lang/String;)Z

    if-nez v8, :cond_cd

    const/4 v4, 0x0

    goto :goto_d3

    :cond_cd
    invoke-interface {v15, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [J

    :goto_d3
    if-eqz v4, :cond_176

    aget-wide v9, v4, v21

    cmp-long v5, v9, v18

    if-ltz v5, :cond_176

    aget-wide v9, v4, v24

    cmp-long v5, v9, v18

    if-gez v5, :cond_e3

    goto/16 :goto_176

    :cond_e3
    if-lez v0, :cond_101

    add-int/lit8 v5, v0, -0x1

    aget-object v5, v20, v5

    invoke-virtual {v8, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_ff

    aget-wide v9, v4, v21

    aget-wide v25, v5, v21

    cmp-long v9, v9, v25

    if-ltz v9, :cond_ff

    aget-wide v9, v4, v24

    aget-wide v25, v5, v24

    cmp-long v5, v9, v25

    if-gez v5, :cond_101

    :cond_ff
    move/from16 v0, v21

    :cond_101
    if-ne v0, v7, :cond_166

    aget-wide v9, v4, v24

    aget-object v5, v20, v21

    aget-wide v25, v5, v24

    sub-long v9, v9, v25

    aget-wide v25, v6, v21

    sub-long v25, v16, v25

    const-wide/16 v27, 0xdac

    cmp-long v15, v25, v27

    if-gez v15, :cond_155

    const-wide/16 v25, 0x5

    cmp-long v15, v9, v25

    if-ltz v15, :cond_155

    aget-wide v25, v4, v21

    aget-wide v27, v5, v21
    :try_end_11f
    .catch Ljava/lang/RuntimeException; {:try_start_8e .. :try_end_11f} :catch_19e

    cmp-long v5, v25, v27

    if-nez v5, :cond_155

    sub-long v25, v16, v12

    const-wide/16 v27, 0x3a98

    cmp-long v5, v25, v27

    if-lez v5, :cond_155

    :try_start_12b
    const-string v5, "STALL"

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "default="

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v13, " tx+"

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v9, " rx+0 in 3 s"

    invoke-virtual {v12, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-direct {v1, v5, v9}, Lorg/ichthys/abyss/NetLogService;->mark(Ljava/lang/String;Ljava/lang/String;)Z
    :try_end_14e
    .catch Ljava/lang/RuntimeException; {:try_start_12b .. :try_end_14e} :catch_151

    move-wide/from16 v12, v16

    goto :goto_155

    :catch_151
    move-exception v0

    move-wide/from16 v12, v16

    goto :goto_19f

    :cond_155
    :goto_155
    move-object/from16 v5, v20

    move/from16 v15, v21

    move/from16 v9, v22

    move/from16 v10, v24

    :try_start_15d
    invoke-static {v5, v10, v5, v15, v9}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    invoke-static {v6, v10, v6, v15, v9}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
    :try_end_163
    .catch Ljava/lang/RuntimeException; {:try_start_15d .. :try_end_163} :catch_19c

    add-int/lit8 v0, v0, -0x1

    goto :goto_16a

    :cond_166
    move-object/from16 v5, v20

    move/from16 v15, v21

    :goto_16a
    :try_start_16a
    aput-object v4, v5, v0

    add-int/lit8 v4, v0, 0x1

    aput-wide v16, v6, v0
    :try_end_170
    .catch Ljava/lang/RuntimeException; {:try_start_16a .. :try_end_170} :catch_173

    move v0, v4

    move-object v11, v8

    goto :goto_17b

    :catch_173
    move-exception v0

    move-object v11, v8

    goto :goto_1ad

    :cond_176
    :goto_176
    move-object/from16 v5, v20

    move/from16 v15, v21

    move v0, v15

    :goto_17b
    add-int/lit8 v14, v14, 0x1

    :try_start_17d
    rem-int/lit16 v4, v14, 0x258

    if-nez v4, :cond_199

    iget-object v4, v1, Lorg/ichthys/abyss/NetLogService;->dir:Ljava/io/File;

    invoke-static {v4, v2}, Lorg/ichthys/abyss/NetLog;->cap(Ljava/io/File;Ljava/io/File;)V

    iget-object v4, v1, Lorg/ichthys/abyss/NetLogService;->dir:Ljava/io/File;

    invoke-static {v4, v3}, Lorg/ichthys/abyss/NetLog;->cap(Ljava/io/File;Ljava/io/File;)V

    iget-object v4, v1, Lorg/ichthys/abyss/NetLogService;->dir:Ljava/io/File;

    new-instance v8, Ljava/io/File;

    iget-object v9, v1, Lorg/ichthys/abyss/NetLogService;->dir:Ljava/io/File;

    const-string v10, "probe.log"

    invoke-direct {v8, v9, v10}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v4, v8}, Lorg/ichthys/abyss/NetLog;->cap(Ljava/io/File;Ljava/io/File;)V
    :try_end_199
    .catch Ljava/lang/RuntimeException; {:try_start_17d .. :try_end_199} :catch_19c

    :cond_199
    move v4, v7

    goto/16 :goto_1e

    :catch_19c
    move-exception v0

    goto :goto_1ad

    :catch_19e
    move-exception v0

    :goto_19f
    move-object/from16 v5, v20

    :goto_1a1
    move/from16 v15, v21

    goto :goto_1ad

    :catch_1a4
    move-exception v0

    move v7, v4

    const/4 v15, 0x0

    goto :goto_1ad

    :catch_1a8
    move-exception v0

    move v7, v4

    const/4 v15, 0x0

    const-wide/16 v18, 0x0

    :goto_1ad
    iget-object v4, v1, Lorg/ichthys/abyss/NetLogService;->dir:Ljava/io/File;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "=== sampler error "

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v3, v0}, Lorg/ichthys/abyss/NetLog;->append(Ljava/io/File;Ljava/io/File;Ljava/lang/String;)Z

    move v4, v7

    move v0, v15

    goto/16 :goto_1e

    :catch_1c8
    :cond_1c8
    return-void
.end method

.method private declared-synchronized start()V
    .registers 11

    const-string v0, "recording to "

    const-string v1, "=== START "

    monitor-enter p0

    :try_start_5
    iget-boolean v2, p0, Lorg/ichthys/abyss/NetLogService;->running:Z
    :try_end_7
    .catchall {:try_start_5 .. :try_end_7} :catchall_aa

    if-eqz v2, :cond_b

    monitor-exit p0

    return-void

    :cond_b
    const/4 v2, 0x1

    :try_start_c
    iput-boolean v2, p0, Lorg/ichthys/abyss/NetLogService;->running:Z

    invoke-static {p0}, Lorg/ichthys/abyss/NetLog;->begin(Landroid/content/Context;)Ljava/io/File;

    move-result-object v2

    iput-object v2, p0, Lorg/ichthys/abyss/NetLogService;->dir:Ljava/io/File;

    invoke-direct {p0}, Lorg/ichthys/abyss/NetLogService;->foreground()V

    iget-object v2, p0, Lorg/ichthys/abyss/NetLogService;->dir:Ljava/io/File;

    new-instance v3, Ljava/io/File;

    iget-object v4, p0, Lorg/ichthys/abyss/NetLogService;->dir:Ljava/io/File;

    const-string v5, "stalls.log"

    invoke-direct {v3, v4, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {}, Lorg/ichthys/abyss/NetLog;->now()Ljava/lang/String;

    move-result-object v4

    sget-object v5, Landroid/os/Build;->DISPLAY:Ljava/lang/String;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v6

    const-wide/16 v8, 0x3e8

    div-long/2addr v6, v8

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " "

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " uptime "

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, " s"

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v3, v1}, Lorg/ichthys/abyss/NetLog;->append(Ljava/io/File;Ljava/io/File;Ljava/lang/String;)Z

    const-string v1, "radio"

    const-string v2, "radio.log"

    const/4 v3, 0x4

    const/16 v4, 0x2000

    invoke-direct {p0, v1, v2, v4, v3}, Lorg/ichthys/abyss/NetLogService;->logcat(Ljava/lang/String;Ljava/lang/String;II)Ljava/lang/Process;

    move-result-object v1

    iput-object v1, p0, Lorg/ichthys/abyss/NetLogService;->radio:Ljava/lang/Process;

    const-string v1, "main,system,crash"

    const-string v2, "main.log"

    const/4 v3, 0x6

    invoke-direct {p0, v1, v2, v4, v3}, Lorg/ichthys/abyss/NetLogService;->logcat(Ljava/lang/String;Ljava/lang/String;II)Ljava/lang/Process;

    move-result-object v1

    iput-object v1, p0, Lorg/ichthys/abyss/NetLogService;->main:Ljava/lang/Process;

    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lorg/ichthys/abyss/NetLogService$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0}, Lorg/ichthys/abyss/NetLogService$$ExternalSyntheticLambda0;-><init>(Lorg/ichthys/abyss/NetLogService;)V

    const-string v3, "netlog-1hz"

    invoke-direct {v1, v2, v3}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    iput-object v1, p0, Lorg/ichthys/abyss/NetLogService;->sampler:Ljava/lang/Thread;

    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lorg/ichthys/abyss/NetLogService$$ExternalSyntheticLambda1;

    invoke-direct {v2, p0}, Lorg/ichthys/abyss/NetLogService$$ExternalSyntheticLambda1;-><init>(Lorg/ichthys/abyss/NetLogService;)V

    const-string v3, "netlog-probe"

    invoke-direct {v1, v2, v3}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    iput-object v1, p0, Lorg/ichthys/abyss/NetLogService;->prober:Ljava/lang/Thread;

    iget-object v1, p0, Lorg/ichthys/abyss/NetLogService;->sampler:Ljava/lang/Thread;

    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    iget-object v1, p0, Lorg/ichthys/abyss/NetLogService;->prober:Ljava/lang/Thread;

    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    const-string v1, "K4NetLog"

    iget-object v2, p0, Lorg/ichthys/abyss/NetLogService;->dir:Ljava/io/File;

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_a8
    .catchall {:try_start_c .. :try_end_a8} :catchall_aa

    monitor-exit p0

    return-void

    :catchall_aa
    move-exception v0

    :try_start_ab
    monitor-exit p0
    :try_end_ac
    .catchall {:try_start_ab .. :try_end_ac} :catchall_aa

    throw v0
.end method


# virtual methods
.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .registers 2

    const/4 p0, 0x0

    return-object p0
.end method

.method public onDestroy()V
    .registers 2

    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/ichthys/abyss/NetLogService;->running:Z

    iget-object v0, p0, Lorg/ichthys/abyss/NetLogService;->radio:Ljava/lang/Process;

    if-eqz v0, :cond_a

    invoke-virtual {v0}, Ljava/lang/Process;->destroy()V

    :cond_a
    iget-object v0, p0, Lorg/ichthys/abyss/NetLogService;->main:Ljava/lang/Process;

    if-eqz v0, :cond_11

    invoke-virtual {v0}, Ljava/lang/Process;->destroy()V

    :cond_11
    iget-object v0, p0, Lorg/ichthys/abyss/NetLogService;->sampler:Ljava/lang/Thread;

    if-eqz v0, :cond_18

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    :cond_18
    iget-object v0, p0, Lorg/ichthys/abyss/NetLogService;->prober:Ljava/lang/Thread;

    if-eqz v0, :cond_1f

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    :cond_1f
    iget-object v0, p0, Lorg/ichthys/abyss/NetLogService;->dir:Ljava/io/File;

    invoke-static {v0}, Lorg/ichthys/abyss/NetLog;->finish(Ljava/io/File;)V

    invoke-super {p0}, Landroid/app/Service;->onDestroy()V

    return-void
.end method

.method public onStartCommand(Landroid/content/Intent;II)I
    .registers 6

    const/4 p2, 0x1

    const/4 p3, 0x0

    if-eqz p1, :cond_12

    const-string v0, "org.ichthys.abyss.netlog.MARK"

    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_12

    move v0, p2

    goto :goto_13

    :cond_12
    move v0, p3

    :goto_13
    invoke-static {p0}, Lorg/ichthys/abyss/NetLog;->isOn(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_34

    iget-boolean p1, p0, Lorg/ichthys/abyss/NetLogService;->running:Z

    if-nez p1, :cond_23

    invoke-direct {p0}, Lorg/ichthys/abyss/NetLogService;->foreground()V

    invoke-virtual {p0, p2}, Lorg/ichthys/abyss/NetLogService;->stopForeground(I)V

    :cond_23
    if-eqz v0, :cond_2f

    const p1, 0x7f04011a

    invoke-static {p0, p1, p3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    :cond_2f
    invoke-virtual {p0}, Lorg/ichthys/abyss/NetLogService;->stopSelf()V

    const/4 p0, 0x2

    return p0

    :cond_34
    invoke-direct {p0}, Lorg/ichthys/abyss/NetLogService;->start()V

    if-eqz v0, :cond_5d

    const-string v0, "tile"

    invoke-virtual {p1, v0, p3}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_45

    const p1, 0x7f040117

    goto :goto_48

    :cond_45
    const p1, 0x7f040110

    :goto_48
    const-string v0, "MARK"

    const-string v1, "user marked a problem"

    invoke-direct {p0, v0, v1}, Lorg/ichthys/abyss/NetLogService;->mark(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_53

    goto :goto_56

    :cond_53
    const p1, 0x7f040145

    :goto_56
    invoke-static {p0, p1, p3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    :cond_5d
    return p2
.end method

.method state()Ljava/lang/String;
    .registers 14

    const-string v0, "* "

    const-string v1, "  "

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v3, 0x0

    const/16 v4, 0xa

    :try_start_c
    const-class v5, Landroid/telephony/TelephonyManager;

    invoke-virtual {p0, v5}, Lorg/ichthys/abyss/NetLogService;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/telephony/TelephonyManager;

    move v6, v3

    :goto_15
    invoke-virtual {v5}, Landroid/telephony/TelephonyManager;->getActiveModemCount()I

    move-result v7

    if-ge v6, v7, :cond_35

    const-string v7, "slot"

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, " simState="

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v6}, Landroid/telephony/TelephonyManager;->getSimState(I)I

    move-result v7

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v6, v6, 0x1

    goto :goto_15

    :cond_35
    const-class v6, Landroid/telephony/SubscriptionManager;

    invoke-virtual {p0, v6}, Lorg/ichthys/abyss/NetLogService;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/telephony/SubscriptionManager;

    invoke-virtual {v6}, Landroid/telephony/SubscriptionManager;->getActiveSubscriptionInfoList()Ljava/util/List;

    move-result-object v6

    invoke-static {}, Landroid/telephony/SubscriptionManager;->getDefaultDataSubscriptionId()I

    move-result v7

    if-eqz v6, :cond_106

    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_4b
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_106

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroid/telephony/SubscriptionInfo;

    invoke-virtual {v8}, Landroid/telephony/SubscriptionInfo;->getSubscriptionId()I

    move-result v9

    invoke-virtual {v5, v9}, Landroid/telephony/TelephonyManager;->createForSubscriptionId(I)Landroid/telephony/TelephonyManager;

    move-result-object v9

    invoke-virtual {v8}, Landroid/telephony/SubscriptionInfo;->getSubscriptionId()I

    move-result v10

    if-ne v10, v7, :cond_67

    move-object v10, v0

    goto :goto_68

    :cond_67
    move-object v10, v1

    :goto_68
    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v10, "sub"

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Landroid/telephony/SubscriptionInfo;->getSubscriptionId()I

    move-result v10

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v10, " slot"

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Landroid/telephony/SubscriptionInfo;->getSimSlotIndex()I

    move-result v8

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, " operator="

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Landroid/telephony/TelephonyManager;->getNetworkOperatorName()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, " mccmnc="

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Landroid/telephony/TelephonyManager;->getNetworkOperator()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, " dataNetworkType="

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Landroid/telephony/TelephonyManager;->getDataNetworkType()I

    move-result v8

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, " voiceNetworkType="

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Landroid/telephony/TelephonyManager;->getVoiceNetworkType()I

    move-result v8

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, " dataState="

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Landroid/telephony/TelephonyManager;->getDataState()I

    move-result v8

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, " dataEnabled="

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Landroid/telephony/TelephonyManager;->isDataEnabled()Z

    move-result v8

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v8, " roaming="

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Landroid/telephony/TelephonyManager;->isNetworkRoaming()Z

    move-result v8

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v8, "    serviceState="

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Landroid/telephony/TelephonyManager;->getServiceState()Landroid/telephony/ServiceState;

    move-result-object v8

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Landroid/telephony/TelephonyManager;->getSignalStrength()Landroid/telephony/SignalStrength;

    move-result-object v8

    const-string v9, "    signal="

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    :try_end_f8
    .catch Ljava/lang/RuntimeException; {:try_start_c .. :try_end_f8} :catch_fa

    goto/16 :goto_4b

    :catch_fa
    move-exception v5

    const-string v6, "telephony: "

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_106
    :try_start_106
    const-class v5, Landroid/net/wifi/WifiManager;

    invoke-virtual {p0, v5}, Lorg/ichthys/abyss/NetLogService;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/net/wifi/WifiManager;

    invoke-virtual {v5}, Landroid/net/wifi/WifiManager;->getConnectionInfo()Landroid/net/wifi/WifiInfo;

    move-result-object v5

    if-eqz v5, :cond_160

    const-string v6, "wifi rssi="

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Landroid/net/wifi/WifiInfo;->getRssi()I

    move-result v6

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, " linkSpeed="

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Landroid/net/wifi/WifiInfo;->getLinkSpeed()I

    move-result v6

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, " freq="

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Landroid/net/wifi/WifiInfo;->getFrequency()I

    move-result v6

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, " standard="

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Landroid/net/wifi/WifiInfo;->getWifiStandard()I

    move-result v6

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, " state="

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Landroid/net/wifi/WifiInfo;->getSupplicantState()Landroid/net/wifi/SupplicantState;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    :try_end_153
    .catch Ljava/lang/RuntimeException; {:try_start_106 .. :try_end_153} :catch_154

    goto :goto_160

    :catch_154
    move-exception v5

    const-string v6, "wifi: "

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_160
    :goto_160
    const/16 v5, 0x20

    :try_start_162
    const-class v6, Landroid/net/ConnectivityManager;

    invoke-virtual {p0, v6}, Lorg/ichthys/abyss/NetLogService;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/net/ConnectivityManager;

    invoke-virtual {v6}, Landroid/net/ConnectivityManager;->getActiveNetwork()Landroid/net/Network;

    move-result-object v7

    invoke-virtual {v6}, Landroid/net/ConnectivityManager;->getAllNetworks()[Landroid/net/Network;

    move-result-object v8

    array-length v9, v8

    move v10, v3

    :goto_174
    if-ge v10, v9, :cond_1b7

    aget-object v11, v8, v10

    invoke-virtual {v11, v7}, Landroid/net/Network;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_180

    move-object v12, v0

    goto :goto_181

    :cond_180
    move-object v12, v1

    :goto_181
    invoke-virtual {v2, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v12, "network "

    invoke-virtual {v2, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v11}, Landroid/net/ConnectivityManager;->getNetworkCapabilities(Landroid/net/Network;)Landroid/net/NetworkCapabilities;

    move-result-object v12

    invoke-virtual {v2, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v12, "    "

    invoke-virtual {v2, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v11}, Landroid/net/ConnectivityManager;->getLinkProperties(Landroid/net/Network;)Landroid/net/LinkProperties;

    move-result-object v11

    invoke-virtual {v2, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    :try_end_1a8
    .catch Ljava/lang/RuntimeException; {:try_start_162 .. :try_end_1a8} :catch_1ab

    add-int/lit8 v10, v10, 0x1

    goto :goto_174

    :catch_1ab
    move-exception v0

    const-string v1, "connectivity: "

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_1b7
    const-string v0, "counters:"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct {p0}, Lorg/ichthys/abyss/NetLogService;->counters()Ljava/util/Map;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_1c8
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_21d

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [J

    aget-wide v6, v1, v3

    const-wide/16 v8, 0x0

    cmp-long v1, v6, v8

    const/4 v6, 0x1

    if-nez v1, :cond_1f0

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [J

    aget-wide v10, v1, v6

    cmp-long v1, v10, v8

    if-nez v1, :cond_1f0

    goto :goto_1c8

    :cond_1f0
    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " rxp="

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [J

    aget-wide v7, v1, v3

    invoke-virtual {v2, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, " txp="

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [J

    aget-wide v0, v0, v6

    invoke-virtual {v2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    goto :goto_1c8

    :cond_21d
    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
