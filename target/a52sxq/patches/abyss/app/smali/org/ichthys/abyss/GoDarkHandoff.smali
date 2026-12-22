.class final Lorg/ichthys/abyss/GoDarkHandoff;
.super Ljava/lang/Object;


# static fields
.field private static final DT2W:Ljava/lang/String; = "double_tap_to_wake"

.field private static final DT2W_SEM:Ljava/lang/String; = "double_tab_to_wake_up"

.field static final FILE:Ljava/lang/String; = "/data/misc/abyss/handoff/godark.json"

.field private static final TAG:Ljava/lang/String; = "AbyssEntry"


# direct methods
.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static btWord(ZLjava/lang/Integer;)Ljava/lang/String;
    .registers 4

    if-eqz p1, :cond_19

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/16 v1, 0xa

    if-ne v0, v1, :cond_b

    goto :goto_19

    :cond_b
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p0

    const/16 p1, 0xd

    if-ne p0, p1, :cond_16

    const-string p0, "turning_off"

    return-object p0

    :cond_16
    const-string p0, "on"

    return-object p0

    :cond_19
    :goto_19
    if-eqz p0, :cond_1e

    const-string p0, "off"

    return-object p0

    :cond_1e
    const-string p0, "was_off"

    return-object p0
.end method

.method static clear()V
    .registers 5

    const-string v0, "/data/misc/abyss/handoff/godark.json"

    const-string v1, "/data/misc/abyss/handoff/godark.json.tmp"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    :goto_9
    const/4 v2, 0x2

    if-ge v1, v2, :cond_35

    aget-object v2, v0, v1

    new-instance v3, Ljava/io/File;

    invoke-direct {v3, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v4

    if-eqz v4, :cond_32

    invoke-virtual {v3}, Ljava/io/File;->delete()Z

    move-result v3

    if-nez v3, :cond_32

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "could not delete "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "AbyssEntry"

    invoke-static {v3, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_32
    add-int/lit8 v1, v1, 0x1

    goto :goto_9

    :cond_35
    return-void
.end method

.method static json(ZZLjava/lang/String;Z)Ljava/lang/String;
    .registers 6

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "{\"v\":1,\"airplane_on\":"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p0, ",\"wifi_off\":"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p0, ",\"bt\":\""

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "\",\"dt2w_off\":"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p0, "}"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static write(Landroid/content/Context;Z)V
    .registers 11

    const-string v0, "AbyssEntry"

    const-string v1, "rename "

    const-string v2, "go dark hand-over: "

    :try_start_6
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    const-string v4, "airplane_mode_on"

    const/4 v5, 0x0

    invoke-static {v3, v4, v5}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v3

    const/4 v4, 0x1

    if-ne v3, v4, :cond_16

    move v3, v4

    goto :goto_17

    :cond_16
    move v3, v5

    :goto_17
    const-class v6, Landroid/net/wifi/WifiManager;

    invoke-virtual {p0, v6}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/net/wifi/WifiManager;

    if-eqz v6, :cond_2a

    invoke-virtual {v6}, Landroid/net/wifi/WifiManager;->getWifiState()I

    move-result v6

    if-ne v6, v4, :cond_28

    goto :goto_2a

    :cond_28
    move v6, v5

    goto :goto_2b

    :cond_2a
    :goto_2a
    move v6, v4

    :goto_2b
    const-class v7, Landroid/bluetooth/BluetoothManager;

    invoke-virtual {p0, v7}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/bluetooth/BluetoothManager;

    const/4 v8, 0x0

    if-nez v7, :cond_38

    move-object v7, v8

    goto :goto_3c

    :cond_38
    invoke-virtual {v7}, Landroid/bluetooth/BluetoothManager;->getAdapter()Landroid/bluetooth/BluetoothAdapter;

    move-result-object v7

    :goto_3c
    if-nez v7, :cond_3f

    goto :goto_47

    :cond_3f
    invoke-virtual {v7}, Landroid/bluetooth/BluetoothAdapter;->getState()I

    move-result v7

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    :goto_47
    invoke-static {p1, v8}, Lorg/ichthys/abyss/GoDarkHandoff;->btWord(ZLjava/lang/Integer;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v7

    const-string v8, "double_tap_to_wake"

    invoke-static {v7, v8, v5}, Landroid/provider/Settings$Secure;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v7

    if-nez v7, :cond_64

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string v7, "double_tab_to_wake_up"

    invoke-static {p0, v7, v5}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result p0

    if-nez p0, :cond_64

    move v5, v4

    :cond_64
    invoke-static {v3, v6, p1, v5}, Lorg/ichthys/abyss/GoDarkHandoff;->json(ZZLjava/lang/String;Z)Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/io/File;

    const-string v3, "/data/misc/abyss/handoff/godark.json"

    invoke-direct {p1, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    new-instance v3, Ljava/io/File;

    const-string v4, "/data/misc/abyss/handoff/godark.json.tmp"

    invoke-direct {v3, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    new-instance v4, Ljava/io/FileOutputStream;

    invoke-direct {v4, v3}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_7b
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_7b} :catch_d9
    .catch Landroid/system/ErrnoException; {:try_start_6 .. :try_end_7b} :catch_d9
    .catch Ljava/lang/RuntimeException; {:try_start_6 .. :try_end_7b} :catch_d9

    :try_start_7b
    sget-object v5, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p0, v5}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/io/FileOutputStream;->write([B)V

    invoke-virtual {v4}, Ljava/io/FileOutputStream;->getFD()Ljava/io/FileDescriptor;

    move-result-object v5

    invoke-virtual {v5}, Ljava/io/FileDescriptor;->sync()V
    :try_end_8b
    .catchall {:try_start_7b .. :try_end_8b} :catchall_cf

    :try_start_8b
    invoke-virtual {v4}, Ljava/io/FileOutputStream;->close()V

    invoke-virtual {v3}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v4

    const/16 v5, 0x1a0

    invoke-static {v4, v5}, Landroid/system/Os;->chmod(Ljava/lang/String;I)V

    invoke-virtual {v3, p1}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v4

    if-eqz v4, :cond_ad

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_ad
    new-instance p0, Ljava/io/IOException;

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " -> "

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_cf
    .catch Ljava/io/IOException; {:try_start_8b .. :try_end_cf} :catch_d9
    .catch Landroid/system/ErrnoException; {:try_start_8b .. :try_end_cf} :catch_d9
    .catch Ljava/lang/RuntimeException; {:try_start_8b .. :try_end_cf} :catch_d9

    :catchall_cf
    move-exception p0

    :try_start_d0
    invoke-virtual {v4}, Ljava/io/FileOutputStream;->close()V
    :try_end_d3
    .catchall {:try_start_d0 .. :try_end_d3} :catchall_d4

    goto :goto_d8

    :catchall_d4
    move-exception p1

    :try_start_d5
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_d8
    throw p0
    :try_end_d9
    .catch Ljava/io/IOException; {:try_start_d5 .. :try_end_d9} :catch_d9
    .catch Landroid/system/ErrnoException; {:try_start_d5 .. :try_end_d9} :catch_d9
    .catch Ljava/lang/RuntimeException; {:try_start_d5 .. :try_end_d9} :catch_d9

    :catch_d9
    move-exception p0

    const-string p1, "go dark hand-over failed; Abyss shows those lines unchecked"

    invoke-static {v0, p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    invoke-static {}, Lorg/ichthys/abyss/GoDarkHandoff;->clear()V

    return-void
.end method
