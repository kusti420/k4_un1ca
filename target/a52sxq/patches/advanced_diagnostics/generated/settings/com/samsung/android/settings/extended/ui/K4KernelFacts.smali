.class final Lcom/samsung/android/settings/extended/ui/K4KernelFacts;
.super Ljava/lang/Object;
.source "K4KernelFacts.java"


# static fields
.field private static final SOURCE:Ljava/util/regex/Pattern;

.field private static final UNKNOWN:Ljava/lang/String; = "unknown"

.field private static final VARIANT:Ljava/lang/String; = "6[.]12(-susfs)?|5[.]4(-rootfree)?"


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 17
    const-string v0, "/(?:vendor/)?firmware/(wlan|modem|tee|fingerprint)/(a528[bn]/rev(?:[1-9]|1[01]))/([^/]+)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/settings/extended/ui/K4KernelFacts;->SOURCE:Ljava/util/regex/Pattern;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static collect(Landroid/content/Context;Ljava/util/Map;)V
    .registers 8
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

    .line 22
    const-string p0, "unknown"

    .line 24
    :try_start_2
    const-string v0, "^([0-9]{1,2}[.][0-9]{1,3}[.][0-9]{1,4})(?:[-+.]|$)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    .line 25
    invoke-static {}, Landroid/system/Os;->uname()Landroid/system/StructUtsname;

    move-result-object v1

    iget-object v1, v1, Landroid/system/StructUtsname;->release:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    .line 26
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->find()Z

    move-result v1

    if-eqz v1, :cond_1e

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v0
    :try_end_1d
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_1d} :catch_20
    .catch Ljava/lang/LinkageError; {:try_start_2 .. :try_end_1d} :catch_20

    goto :goto_1f

    :cond_1e
    move-object v0, p0

    .line 27
    :goto_1f
    goto :goto_22

    :catch_20
    move-exception v0

    move-object v0, p0

    .line 28
    :goto_22
    const-string v1, "kernel_running"

    invoke-interface {p1, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 29
    const-string v0, "kernel_variant"

    invoke-static {}, Lcom/samsung/android/settings/extended/ui/K4KernelFacts;->variant()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 30
    const-string v0, "/data/ota_package/kernel-switch.state"

    invoke-static {v0}, Lcom/samsung/android/settings/extended/ui/K4KernelFacts;->read(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 31
    const-string v1, "selected"

    const-string v2, "6[.]12(-susfs)?|5[.]4(-rootfree)?"

    invoke-static {v0, v1, v2}, Lcom/samsung/android/settings/extended/ui/K4KernelFacts;->field(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v3, "kernel_selected"

    invoke-interface {p1, v3, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 32
    const-string v1, "pending"

    invoke-static {v0, v1, v2}, Lcom/samsung/android/settings/extended/ui/K4KernelFacts;->field(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "kernel_pending"

    invoke-interface {p1, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 34
    const-string v0, "/tmp/k4-kernel-mode.prop"

    invoke-static {v0}, Lcom/samsung/android/settings/extended/ui/K4KernelFacts;->read(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "mode"

    const-string v2, "board54|legacy|own|rootfree"

    invoke-static {v0, v1, v2}, Lcom/samsung/android/settings/extended/ui/K4KernelFacts;->field(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "early_board_gate"

    invoke-interface {p1, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 36
    const-string v0, "tee_fw"

    const-string v1, "fingerprint_fw"

    const-string v2, "wlan_fw"

    const-string v3, "modem_fw"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    .line 37
    const/4 v1, 0x0

    move v2, v1

    :goto_6f
    const/4 v3, 0x4

    if-ge v2, v3, :cond_7a

    aget-object v3, v0, v2

    invoke-interface {p1, v3, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v2, v2, 0x1

    goto :goto_6f

    .line 38
    :cond_7a
    :try_start_7a
    new-instance v2, Ljava/io/BufferedReader;

    new-instance v4, Ljava/io/FileReader;

    const-string v5, "/proc/self/mountinfo"

    invoke-direct {v4, v5}, Ljava/io/FileReader;-><init>(Ljava/lang/String;)V

    invoke-direct {v2, v4}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_86
    .catch Ljava/io/IOException; {:try_start_7a .. :try_end_86} :catch_97
    .catch Ljava/lang/RuntimeException; {:try_start_7a .. :try_end_86} :catch_97

    .line 39
    :try_start_86
    invoke-static {v2, p1}, Lcom/samsung/android/settings/extended/ui/K4KernelFacts;->mounts(Ljava/io/BufferedReader;Ljava/util/Map;)V
    :try_end_89
    .catchall {:try_start_86 .. :try_end_89} :catchall_8d

    .line 40
    :try_start_89
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V
    :try_end_8c
    .catch Ljava/io/IOException; {:try_start_89 .. :try_end_8c} :catch_97
    .catch Ljava/lang/RuntimeException; {:try_start_89 .. :try_end_8c} :catch_97

    .line 42
    goto :goto_a3

    .line 38
    :catchall_8d
    move-exception v4

    :try_start_8e
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V
    :try_end_91
    .catchall {:try_start_8e .. :try_end_91} :catchall_92

    goto :goto_96

    :catchall_92
    move-exception v2

    :try_start_93
    invoke-virtual {v4, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_96
    throw v4
    :try_end_97
    .catch Ljava/io/IOException; {:try_start_93 .. :try_end_97} :catch_97
    .catch Ljava/lang/RuntimeException; {:try_start_93 .. :try_end_97} :catch_97

    .line 40
    :catch_97
    move-exception v2

    .line 41
    nop

    :goto_99
    if-ge v1, v3, :cond_a3

    aget-object v2, v0, v1

    invoke-interface {p1, v2, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v1, v1, 0x1

    goto :goto_99

    .line 43
    :cond_a3
    :goto_a3
    return-void
.end method

.method static field(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 10

    .line 77
    nop

    .line 78
    const-string v0, "\n"

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    array-length v0, p0

    const-string v1, "unknown"

    const/4 v2, 0x0

    move-object v3, v1

    :goto_c
    if-ge v2, v0, :cond_46

    aget-object v4, p0, v2

    .line 79
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_2a

    goto :goto_42

    .line 80
    :cond_2a
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v5

    add-int/lit8 v5, v5, 0x1

    invoke-virtual {v4, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    .line 81
    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_45

    invoke-virtual {v4, p2}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_41

    goto :goto_45

    .line 82
    :cond_41
    move-object v3, v4

    .line 78
    :goto_42
    add-int/lit8 v2, v2, 0x1

    goto :goto_c

    .line 81
    :cond_45
    :goto_45
    return-object v1

    .line 84
    :cond_46
    return-object v3
.end method

.method private static isModem(Ljava/lang/String;)Z
    .registers 4

    .line 88
    const-string v0, "/dev/block/(bootdevice/)?by-name/modem"

    invoke-virtual {p0, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_a

    const/4 p0, 0x1

    return p0

    .line 89
    :cond_a
    const-string v0, "/dev/block/(sd[a-z]|mmcblk[0-9]p)[0-9]{1,3}"

    invoke-virtual {p0, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_14

    return v1

    .line 91
    :cond_14
    :try_start_14
    new-instance v0, Ljava/io/File;

    const-string v2, "/dev/block/bootdevice/by-name/modem"

    invoke-direct {v0, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0
    :try_end_23
    .catch Ljava/io/IOException; {:try_start_14 .. :try_end_23} :catch_24
    .catch Ljava/lang/RuntimeException; {:try_start_14 .. :try_end_23} :catch_24

    return p0

    .line 92
    :catch_24
    move-exception p0

    return v1
.end method

.method private static marker(Ljava/lang/String;)Z
    .registers 3

    .line 56
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ro.boot.a52sxq."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/os/SemSystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 57
    if-eqz p0, :cond_38

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_38

    const-string v0, "0"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_28

    goto :goto_38

    .line 58
    :cond_28
    const-string v0, "1"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_32

    const/4 p0, 0x1

    return p0

    .line 59
    :cond_32
    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-direct {p0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p0

    .line 57
    :cond_38
    :goto_38
    const/4 p0, 0x0

    return p0
.end method

.method static mounts(Ljava/io/BufferedReader;Ljava/util/Map;)V
    .registers 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/BufferedReader;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 97
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 98
    const/4 v1, 0x0

    move v2, v1

    :goto_7
    const/16 v3, 0x2000

    if-ge v2, v3, :cond_10c

    .line 99
    invoke-virtual {p0}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v3

    .line 100
    if-nez v3, :cond_12

    return-void

    .line 101
    :cond_12
    const-string v4, "/firmware"

    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_1c

    goto/16 :goto_108

    .line 102
    :cond_1c
    const-string v4, " "

    const/4 v5, 0x6

    invoke-virtual {v3, v4, v5}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v3

    .line 103
    array-length v6, v3

    if-ge v6, v5, :cond_28

    goto/16 :goto_108

    .line 106
    :cond_28
    const/4 v5, 0x4

    aget-object v6, v3, v5

    const-string v7, "/vendor/firmware-modem"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    const/4 v7, 0x2

    const/4 v8, 0x3

    if-nez v6, :cond_d7

    aget-object v6, v3, v5

    const-string v9, "/vendor/firmware_mnt"

    invoke-virtual {v6, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_41

    goto/16 :goto_d7

    .line 115
    :cond_41
    aget-object v4, v3, v5

    invoke-virtual {v4}, Ljava/lang/String;->hashCode()I

    move-result v6

    const/4 v9, 0x1

    sparse-switch v6, :sswitch_data_112

    :cond_4b
    goto :goto_6a

    :sswitch_4c
    const-string v6, "/vendor/firmware/wpss.mdt"

    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_4b

    move v4, v1

    goto :goto_6b

    :sswitch_56
    const-string v6, "/vendor/firmware/fingerprint.mdt"

    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_4b

    move v4, v7

    goto :goto_6b

    :sswitch_60
    const-string v6, "/vendor/firmware/tee.mdt"

    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_4b

    move v4, v9

    goto :goto_6b

    :goto_6a
    const/4 v4, -0x1

    :goto_6b
    packed-switch v4, :pswitch_data_120

    .line 119
    goto/16 :goto_108

    .line 118
    :pswitch_70
    const-string v4, "fingerprint_fw"

    goto :goto_78

    .line 117
    :pswitch_73
    const-string v4, "tee_fw"

    goto :goto_78

    .line 116
    :pswitch_76
    const-string v4, "wlan_fw"

    .line 121
    :goto_78
    sget-object v6, Lcom/samsung/android/settings/extended/ui/K4KernelFacts;->SOURCE:Ljava/util/regex/Pattern;

    aget-object v10, v3, v8

    invoke-virtual {v6, v10}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v6

    .line 122
    invoke-interface {v0, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_c9

    invoke-virtual {v6}, Ljava/util/regex/Matcher;->matches()Z

    move-result v10

    if-eqz v10, :cond_c9

    invoke-virtual {v6, v9}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v10

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, "_fw"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v4, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_c9

    aget-object v3, v3, v5

    .line 123
    invoke-virtual {v6, v8}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v5

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "/vendor/firmware/"

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_c9

    goto :goto_ca

    :cond_c9
    move v9, v1

    .line 124
    :goto_ca
    if-eqz v9, :cond_d1

    invoke-virtual {v6, v7}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v3

    goto :goto_d3

    :cond_d1
    const-string v3, "unknown"

    :goto_d3
    invoke-interface {p1, v4, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_108

    .line 107
    :cond_d7
    :goto_d7
    const/4 v5, 0x5

    aget-object v6, v3, v5

    const-string v9, " - vfat "

    invoke-virtual {v6, v9}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v6

    .line 108
    if-ltz v6, :cond_108

    aget-object v8, v3, v8

    const-string v9, "/"

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_108

    .line 109
    aget-object v3, v3, v5

    add-int/lit8 v6, v6, 0x8

    invoke-virtual {v3, v6}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, v4, v7}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v3

    aget-object v3, v3, v1

    .line 110
    invoke-static {v3}, Lcom/samsung/android/settings/extended/ui/K4KernelFacts;->isModem(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_107

    const-string v3, "modem_fw"

    const-string v4, "modem"

    invoke-interface {p1, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 111
    :cond_107
    nop

    .line 98
    :cond_108
    :goto_108
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_7

    .line 126
    :cond_10c
    new-instance p0, Ljava/io/IOException;

    invoke-direct {p0}, Ljava/io/IOException;-><init>()V

    throw p0

    :sswitch_data_112
    .sparse-switch
        -0x2bdbbe99 -> :sswitch_60
        0x492bbe37 -> :sswitch_56
        0x497fa944 -> :sswitch_4c
    .end sparse-switch

    :pswitch_data_120
    .packed-switch 0x0
        :pswitch_76
        :pswitch_73
        :pswitch_70
    .end packed-switch
.end method

.method private static read(Ljava/lang/String;)Ljava/lang/String;
    .registers 6

    .line 63
    :try_start_0
    new-instance v0, Ljava/io/FileReader;

    invoke-direct {v0, p0}, Ljava/io/FileReader;-><init>(Ljava/lang/String;)V
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_5} :catch_31
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_5} :catch_31

    .line 64
    const/16 p0, 0x1001

    :try_start_7
    new-array v1, p0, [C

    .line 65
    const/4 v2, 0x0

    move v3, v2

    .line 66
    :goto_b
    if-ge v3, p0, :cond_23

    .line 67
    rsub-int v4, v3, 0x1001

    invoke-virtual {v0, v1, v3, v4}, Ljava/io/FileReader;->read([CII)I

    move-result v4

    .line 68
    if-gez v4, :cond_1e

    new-instance p0, Ljava/lang/String;

    invoke-direct {p0, v1, v2, v3}, Ljava/lang/String;-><init>([CII)V
    :try_end_1a
    .catchall {:try_start_7 .. :try_end_1a} :catchall_27

    .line 72
    :try_start_1a
    invoke-virtual {v0}, Ljava/io/FileReader;->close()V

    .line 68
    return-object p0

    .line 69
    :cond_1e
    if-nez v4, :cond_21

    goto :goto_23

    .line 70
    :cond_21
    add-int/2addr v3, v4

    .line 71
    goto :goto_b

    .line 72
    :cond_23
    :goto_23
    invoke-virtual {v0}, Ljava/io/FileReader;->close()V
    :try_end_26
    .catch Ljava/io/IOException; {:try_start_1a .. :try_end_26} :catch_31
    .catch Ljava/lang/RuntimeException; {:try_start_1a .. :try_end_26} :catch_31

    goto :goto_32

    .line 63
    :catchall_27
    move-exception p0

    :try_start_28
    invoke-virtual {v0}, Ljava/io/FileReader;->close()V
    :try_end_2b
    .catchall {:try_start_28 .. :try_end_2b} :catchall_2c

    goto :goto_30

    :catchall_2c
    move-exception v0

    :try_start_2d
    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_30
    throw p0
    :try_end_31
    .catch Ljava/io/IOException; {:try_start_2d .. :try_end_31} :catch_31
    .catch Ljava/lang/RuntimeException; {:try_start_2d .. :try_end_31} :catch_31

    .line 72
    :catch_31
    move-exception p0

    .line 73
    :goto_32
    const-string p0, ""

    return-object p0
.end method

.method private static variant()Ljava/lang/String;
    .registers 8

    .line 47
    const-string v0, "unknown"

    :try_start_2
    const-string v1, "susfs"

    invoke-static {v1}, Lcom/samsung/android/settings/extended/ui/K4KernelFacts;->marker(Ljava/lang/String;)Z

    move-result v1

    const-string v2, "k612vb"

    invoke-static {v2}, Lcom/samsung/android/settings/extended/ui/K4KernelFacts;->marker(Ljava/lang/String;)Z

    move-result v2

    .line 48
    const-string v3, "rootfree"

    invoke-static {v3}, Lcom/samsung/android/settings/extended/ui/K4KernelFacts;->marker(Ljava/lang/String;)Z

    move-result v3

    const-string v4, "k54"

    invoke-static {v4}, Lcom/samsung/android/settings/extended/ui/K4KernelFacts;->marker(Ljava/lang/String;)Z

    move-result v4

    .line 49
    const/4 v5, 0x0

    const/4 v6, 0x1

    if-nez v1, :cond_23

    if-eqz v2, :cond_21

    goto :goto_23

    :cond_21
    move v7, v5

    goto :goto_24

    :cond_23
    :goto_23
    move v7, v6

    :goto_24
    if-nez v3, :cond_28

    if-eqz v4, :cond_29

    :cond_28
    move v5, v6

    :cond_29
    if-ne v7, v5, :cond_2c

    return-object v0

    .line 50
    :cond_2c
    if-nez v1, :cond_39

    if-eqz v2, :cond_31

    goto :goto_39

    .line 51
    :cond_31
    if-eqz v3, :cond_36

    const-string v0, "5.4-rootfree"

    goto :goto_38

    :cond_36
    const-string v0, "5.4"

    :goto_38
    return-object v0

    .line 50
    :cond_39
    :goto_39
    if-eqz v1, :cond_3e

    const-string v0, "6.12-susfs"

    goto :goto_40

    :cond_3e
    const-string v0, "6.12"
    :try_end_40
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_40} :catch_41
    .catch Ljava/lang/LinkageError; {:try_start_2 .. :try_end_40} :catch_41

    :goto_40
    return-object v0

    .line 52
    :catch_41
    move-exception v1

    return-object v0
.end method
