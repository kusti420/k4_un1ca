.class final Lcom/samsung/android/settings/extended/ui/K4HardwareFacts;
.super Ljava/lang/Object;
.source "K4HardwareFacts.java"


# static fields
.field private static final UNKNOWN:Ljava/lang/String; = "unknown"


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static allowed(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    .line 42
    const-string v0, "unknown"

    if-eqz p0, :cond_9e

    if-eqz p1, :cond_9e

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0x80

    if-gt v1, v2, :cond_9e

    const-string v1, "[ -~]+"

    invoke-virtual {p1, v1}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_18

    goto/16 :goto_9e

    .line 43
    :cond_18
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p1, v1}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    .line 45
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v1

    sparse-switch v1, :sswitch_data_a0

    :cond_29
    goto :goto_7a

    :sswitch_2a
    const-string v1, "camera_rear"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_29

    const/4 p0, 0x2

    goto :goto_7b

    :sswitch_34
    const-string v1, "param_byte0"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_29

    const/4 p0, 0x7

    goto :goto_7b

    :sswitch_3e
    const-string v1, "touch"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_29

    const/4 p0, 0x1

    goto :goto_7b

    :sswitch_48
    const-string v1, "panel"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_29

    const/4 p0, 0x0

    goto :goto_7b

    :sswitch_52
    const-string v1, "camera_rear2"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_29

    const/4 p0, 0x4

    goto :goto_7b

    :sswitch_5c
    const-string v1, "camera_front"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_29

    const/4 p0, 0x3

    goto :goto_7b

    :sswitch_66
    const-string v1, "storage_vendor"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_29

    const/4 p0, 0x6

    goto :goto_7b

    :sswitch_70
    const-string v1, "battery_vendor"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_29

    const/4 p0, 0x5

    goto :goto_7b

    :goto_7a
    const/4 p0, -0x1

    :goto_7b
    packed-switch p0, :pswitch_data_c2

    .line 54
    return-object v0

    .line 53
    :pswitch_7f
    const-string p0, "[0-9]|[1-9][0-9]|1[0-9]{2}|2[0-4][0-9]|25[0-5]"

    goto :goto_96

    .line 52
    :pswitch_82
    const-string p0, "SAMSUNG|SKHYNIX|SK HYNIX|HYNIX|MICRON|TOSHIBA|KIOXIA|WDC|SANDISK"

    goto :goto_96

    .line 51
    :pswitch_85
    const-string p0, "SDI|SAMSUNG|SAMSUNG SDI|ATL|BYD|LG|LGC|SCUD|SUNWODA|COSMX"

    goto :goto_96

    .line 50
    :pswitch_88
    const-string p0, "SLSI_S5K3L6"

    goto :goto_96

    .line 49
    :pswitch_8b
    const-string p0, "SONY_IMX616|SLSI_S5KGD2"

    goto :goto_96

    .line 48
    :pswitch_8e
    const-string p0, "SONY_IMX682|SLSI_S5KGW1P"

    goto :goto_96

    .line 47
    :pswitch_91
    const-string p0, "STM_TS|FTS5CU56A"

    goto :goto_96

    .line 46
    :pswitch_94
    const-string p0, "SDC_(?!000000|FFFFFF)[0-9A-F]{6}"

    .line 56
    :goto_96
    invoke-virtual {p1, p0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_9d

    move-object v0, p1

    :cond_9d
    return-object v0

    .line 42
    :cond_9e
    :goto_9e
    return-object v0

    nop

    :sswitch_data_a0
    .sparse-switch
        -0x43e38446 -> :sswitch_70
        -0x2e5f5074 -> :sswitch_66
        -0x23eeab71 -> :sswitch_5c
        -0x234bae8c -> :sswitch_52
        0x6580a04 -> :sswitch_48
        0x696df3f -> :sswitch_3e
        0x446eddf6 -> :sswitch_34
        0x7abb7e7e -> :sswitch_2a
    .end sparse-switch

    :pswitch_data_c2
    .packed-switch 0x0
        :pswitch_94
        :pswitch_91
        :pswitch_8e
        :pswitch_8b
        :pswitch_88
        :pswitch_85
        :pswitch_82
        :pswitch_7f
    .end packed-switch
.end method

.method private static bootFlag()Ljava/lang/String;
    .registers 4

    .line 79
    const-string v0, "unknown"

    new-instance v1, Ljava/io/File;

    const-string v2, "/dev/block/by-name/param"

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 81
    :try_start_9
    invoke-virtual {v1}, Ljava/io/File;->canRead()Z

    move-result v2

    if-eqz v2, :cond_3d

    invoke-virtual {v1}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object v2

    const-string v3, "/dev/block/sd[a-z][0-9]+"

    invoke-virtual {v2, v3}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_1c

    goto :goto_3d

    .line 83
    :cond_1c
    new-instance v2, Ljava/io/FileInputStream;

    invoke-direct {v2, v1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_21
    .catch Ljava/io/IOException; {:try_start_9 .. :try_end_21} :catch_3e
    .catch Ljava/lang/SecurityException; {:try_start_9 .. :try_end_21} :catch_3e

    .line 84
    :try_start_21
    const-string v1, "param_byte0"

    invoke-virtual {v2}, Ljava/io/FileInputStream;->read()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Lcom/samsung/android/settings/extended/ui/K4HardwareFacts;->allowed(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1
    :try_end_2f
    .catchall {:try_start_21 .. :try_end_2f} :catchall_33

    .line 85
    :try_start_2f
    invoke-virtual {v2}, Ljava/io/FileInputStream;->close()V
    :try_end_32
    .catch Ljava/io/IOException; {:try_start_2f .. :try_end_32} :catch_3e
    .catch Ljava/lang/SecurityException; {:try_start_2f .. :try_end_32} :catch_3e

    .line 84
    return-object v1

    .line 83
    :catchall_33
    move-exception v1

    :try_start_34
    invoke-virtual {v2}, Ljava/io/FileInputStream;->close()V
    :try_end_37
    .catchall {:try_start_34 .. :try_end_37} :catchall_38

    goto :goto_3c

    :catchall_38
    move-exception v2

    :try_start_39
    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_3c
    throw v1
    :try_end_3d
    .catch Ljava/io/IOException; {:try_start_39 .. :try_end_3d} :catch_3e
    .catch Ljava/lang/SecurityException; {:try_start_39 .. :try_end_3d} :catch_3e

    .line 82
    :cond_3d
    :goto_3d
    return-object v0

    .line 86
    :catch_3e
    move-exception v1

    .line 87
    return-object v0
.end method

.method private static camera(Ljava/lang/String;)Ljava/lang/String;
    .registers 6

    .line 32
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "/sys/class/camera/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "_cam"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 35
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "fw"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/samsung/android/settings/extended/ui/K4HardwareFacts;->read(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 36
    const-string v2, "unknown"

    if-eqz v1, :cond_8b

    const-string v3, "[A-Za-z0-9]{11} [A-Za-z0-9]{11}"

    invoke-virtual {v1, v3}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_47

    goto :goto_8b

    .line 37
    :cond_47
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "camera_"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "type"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/samsung/android/settings/extended/ui/K4HardwareFacts;->read(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/samsung/android/settings/extended/ui/K4HardwareFacts;->allowed(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 38
    const/4 v0, 0x4

    invoke-virtual {v1, v0}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v1, 0x4c

    if-ne v0, v1, :cond_80

    const/4 v0, 0x1

    goto :goto_81

    :cond_80
    const/4 v0, 0x0

    :goto_81
    const-string v1, "SLSI_"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-ne v0, v1, :cond_8a

    move-object v2, p0

    :cond_8a
    return-object v2

    .line 36
    :cond_8b
    :goto_8b
    return-object v2
.end method

.method static collect(Landroid/content/Context;Ljava/util/Map;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 18
    const-string p0, "/sys/class/lcd/panel/lcd_type"

    invoke-static {p0}, Lcom/samsung/android/settings/extended/ui/K4HardwareFacts;->read(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "panel"

    invoke-static {v0, p0}, Lcom/samsung/android/settings/extended/ui/K4HardwareFacts;->allowed(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-interface {p1, v0, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 19
    const-string p0, "/sys/class/sec/tsp/input/device/name"

    invoke-static {p0}, Lcom/samsung/android/settings/extended/ui/K4HardwareFacts;->read(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "touch"

    invoke-static {v0, p0}, Lcom/samsung/android/settings/extended/ui/K4HardwareFacts;->allowed(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-interface {p1, v0, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 20
    const-string p0, "rear"

    invoke-static {p0}, Lcom/samsung/android/settings/extended/ui/K4HardwareFacts;->camera(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "camera_rear"

    invoke-interface {p1, v0, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 21
    const-string p0, "front"

    invoke-static {p0}, Lcom/samsung/android/settings/extended/ui/K4HardwareFacts;->camera(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "camera_front"

    invoke-interface {p1, v0, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 22
    const-string p0, "/sys/class/camera/rear/rear2_camtype"

    invoke-static {p0}, Lcom/samsung/android/settings/extended/ui/K4HardwareFacts;->read(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "camera_rear2"

    invoke-static {v0, p0}, Lcom/samsung/android/settings/extended/ui/K4HardwareFacts;->allowed(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-interface {p1, v0, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 23
    const-string p0, "/sys/class/power_supply/battery/manufacturer"

    invoke-static {p0}, Lcom/samsung/android/settings/extended/ui/K4HardwareFacts;->read(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "battery_vendor"

    invoke-static {v0, p0}, Lcom/samsung/android/settings/extended/ui/K4HardwareFacts;->allowed(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 24
    const-string v1, "unknown"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_61

    .line 25
    const-string p0, "/sys/class/power_supply/battery/batt_type"

    invoke-static {p0}, Lcom/samsung/android/settings/extended/ui/K4HardwareFacts;->read(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/samsung/android/settings/extended/ui/K4HardwareFacts;->allowed(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 26
    :cond_61
    invoke-interface {p1, v0, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 27
    const-string p0, "/sys/block/sda/device/vendor"

    invoke-static {p0}, Lcom/samsung/android/settings/extended/ui/K4HardwareFacts;->read(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "storage_vendor"

    invoke-static {v0, p0}, Lcom/samsung/android/settings/extended/ui/K4HardwareFacts;->allowed(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-interface {p1, v0, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 28
    const-string p0, "param_byte0"

    invoke-static {}, Lcom/samsung/android/settings/extended/ui/K4HardwareFacts;->bootFlag()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, p0, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 29
    return-void
.end method

.method private static read(Ljava/lang/String;)Ljava/lang/String;
    .registers 7

    .line 60
    const/4 v0, 0x0

    :try_start_1
    new-instance v1, Ljava/io/FileInputStream;

    invoke-direct {v1, p0}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_6} :catch_41
    .catch Ljava/lang/SecurityException; {:try_start_1 .. :try_end_6} :catch_41

    .line 61
    const/16 p0, 0x81

    :try_start_8
    new-array v2, p0, [B

    .line 62
    const/4 v3, 0x0

    move v4, v3

    .line 63
    :goto_c
    if-ge v4, p0, :cond_32

    .line 64
    rsub-int v5, v4, 0x81

    invoke-virtual {v1, v2, v4, v5}, Ljava/io/FileInputStream;->read([BII)I

    move-result v5

    .line 65
    if-gez v5, :cond_2d

    .line 66
    if-lez v4, :cond_22

    add-int/lit8 p0, v4, -0x1

    aget-byte p0, v2, p0

    const/16 v5, 0xa

    if-ne p0, v5, :cond_22

    add-int/lit8 v4, v4, -0x1

    .line 67
    :cond_22
    new-instance p0, Ljava/lang/String;

    sget-object v5, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-direct {p0, v2, v3, v4, v5}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V
    :try_end_29
    .catchall {:try_start_8 .. :try_end_29} :catchall_37

    .line 72
    :try_start_29
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V

    .line 67
    return-object p0

    .line 69
    :cond_2d
    if-nez v5, :cond_30

    goto :goto_32

    .line 70
    :cond_30
    add-int/2addr v4, v5

    .line 71
    goto :goto_c

    .line 72
    :cond_32
    :goto_32
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V
    :try_end_35
    .catch Ljava/io/IOException; {:try_start_29 .. :try_end_35} :catch_41
    .catch Ljava/lang/SecurityException; {:try_start_29 .. :try_end_35} :catch_41

    .line 74
    nop

    .line 75
    return-object v0

    .line 60
    :catchall_37
    move-exception p0

    :try_start_38
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V
    :try_end_3b
    .catchall {:try_start_38 .. :try_end_3b} :catchall_3c

    goto :goto_40

    :catchall_3c
    move-exception v1

    :try_start_3d
    invoke-virtual {p0, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_40
    throw p0
    :try_end_41
    .catch Ljava/io/IOException; {:try_start_3d .. :try_end_41} :catch_41
    .catch Ljava/lang/SecurityException; {:try_start_3d .. :try_end_41} :catch_41

    .line 72
    :catch_41
    move-exception p0

    .line 73
    return-object v0
.end method
