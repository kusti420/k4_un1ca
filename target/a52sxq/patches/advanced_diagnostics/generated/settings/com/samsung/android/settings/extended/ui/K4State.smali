.class public final Lcom/samsung/android/settings/extended/ui/K4State;
.super Ljava/lang/Object;
.source "K4State.java"


# static fields
.field private static final GOOD_LOCK:[[Ljava/lang/String;

.field private static final NA:Ljava/lang/String; = "unavailable"

.field private static final RELEASE:Ljava/lang/String; = "[0-9]{1,3}\\.[0-9]{1,3}\\.[0-9]{1,5}(-degoogled)?"

.field private static final SETTINGS:Ljava/lang/String; = "com.android.settings"

.field private static final UI:Ljava/lang/String; = "com.android.systemui"


# direct methods
.method static constructor <clinit>()V
    .registers 27

    .line 31
    const-string v0, "goodlock"

    const-string v1, "android.goodlock"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v2

    const-string v0, "quickstar"

    const-string v1, "android.qstuner"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v3

    const-string v0, "lockstar"

    const-string v1, "systemui.lockstar"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v4

    const-string v0, "navstar"

    const-string v1, "systemui.navillera"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v5

    const-string v0, "registar"

    const-string v1, "android.app.galaxyregistry"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v6

    const-string v0, "homeup"

    const-string v1, "android.app.homestar"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v7

    const-string v0, "themepark"

    const-string v1, "android.themedesigner"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v8

    const-string v0, "notistar"

    const-string v1, "systemui.notilus"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v9

    const-string v0, "multistar"

    const-string v1, "android.multistar"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v10

    const-string v0, "clockface"

    const-string v1, "android.app.clockface"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v11

    const-string v0, "routineplus"

    const-string v1, "android.app.routineplus"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v12

    const-string v0, "pentastic"

    const-string v1, "android.pentastic"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v13

    const-string v0, "keyscafe"

    const-string v1, "android.keyscafe"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v14

    const-string v0, "goodcatch"

    const-string v1, "android.app.goodcatch"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v15

    const-string v0, "edgelightingplus"

    const-string v1, "android.edgelightingplus"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v16

    const-string v0, "displayassistant"

    const-string v1, "android.displayassistant"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v17

    const-string v0, "onehand"

    const-string v1, "android.sidegesturepad"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v18

    const-string v0, "cameraassistant"

    const-string v1, "android.app.cameraassistant"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v19

    const-string v0, "wonderland"

    const-string v1, "android.wonderland.wallpaper"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v20

    const-string v0, "edgetouch"

    const-string v1, "android.app.edgetouch"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v21

    const-string v0, "soundassistant"

    const-string v1, "android.soundassistant"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v22

    const-string v0, "gts"

    const-string v1, "android.gts"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v23

    const-string v0, "dropship"

    const-string v1, "dropship_client"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v24

    const-string v0, "recents"

    const-string v1, "android.pluginrecents"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v25

    const-string v0, "capture"

    const-string v1, "android.app.captureplugin"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v26

    filled-new-array/range {v2 .. v26}, [[Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/settings/extended/ui/K4State;->GOOD_LOCK:[[Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static bounded(III)Ljava/lang/String;
    .registers 3

    .line 120
    if-lt p0, p1, :cond_a

    if-le p0, p2, :cond_5

    goto :goto_a

    :cond_5
    invoke-static {p0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p0

    goto :goto_c

    :cond_a
    :goto_a
    const-string p0, "unavailable"

    :goto_c
    return-object p0
.end method

.method static category(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 147
    const-string v0, "(?i).*(wlan|wifi).*"

    invoke-virtual {p0, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_b

    const-string p0, "wifi"

    return-object p0

    .line 148
    :cond_b
    const-string v0, "(?i).*(bluetooth|bt_host).*"

    invoke-virtual {p0, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_16

    const-string p0, "bluetooth"

    return-object p0

    .line 149
    :cond_16
    const-string v0, "(?i).*(modem|qcom_rmtfs).*"

    invoke-virtual {p0, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_21

    const-string p0, "modem"

    return-object p0

    .line 150
    :cond_21
    const-string v0, "(?i).*(alarm|timer).*"

    invoke-virtual {p0, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2c

    const-string p0, "timer"

    return-object p0

    .line 151
    :cond_2c
    const-string v0, "(?i).*(usb|charger).*"

    invoke-virtual {p0, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_37

    const-string p0, "usb_power"

    return-object p0

    .line 152
    :cond_37
    const-string v0, "(?i).*(powermanagerservice|suspend_backoff).*"

    invoke-virtual {p0, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_42

    const-string p0, "framework"

    return-object p0

    .line 153
    :cond_42
    const-string p0, "other"

    return-object p0
.end method

.method private static exits(Landroid/content/Context;Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V
    .registers 11

    .line 223
    const-string v0, "unavailable"

    .line 225
    :try_start_2
    const-class v1, Landroid/app/ActivityManager;

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/ActivityManager;

    .line 226
    const/4 v1, 0x0

    const/16 v2, 0x20

    invoke-virtual {p0, p2, v1, v2}, Landroid/app/ActivityManager;->getHistoricalProcessExitReasons(Ljava/lang/String;II)Ljava/util/List;

    move-result-object p0

    .line 227
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    .line 228
    nop

    :goto_17
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v3

    invoke-static {v3, v2}, Ljava/lang/Math;->min(II)I

    move-result v3

    if-ge v1, v3, :cond_5d

    .line 229
    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/app/ApplicationExitInfo;

    .line 231
    invoke-virtual {v3}, Landroid/app/ApplicationExitInfo;->getReason()I

    move-result v4

    packed-switch v4, :pswitch_data_96

    .line 236
    goto :goto_5a

    .line 234
    :pswitch_2f
    const-string v4, "anr"

    goto :goto_3a

    .line 233
    :pswitch_32
    const-string v4, "native"

    goto :goto_3a

    .line 232
    :pswitch_35
    const-string v4, "crash"

    goto :goto_3a

    .line 235
    :pswitch_38
    const-string v4, "low_memory"

    .line 238
    :goto_3a
    invoke-virtual {p2}, Ljava/lang/StringBuilder;->length()I

    move-result v5

    if-lez v5, :cond_45

    const/16 v5, 0x2c

    invoke-virtual {p2, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 239
    :cond_45
    invoke-virtual {p2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const/16 v5, 0x40

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v3}, Landroid/app/ApplicationExitInfo;->getTimestamp()J

    move-result-wide v5

    invoke-static {v5, v6}, Lcom/samsung/android/settings/extended/ui/K4State;->time(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 228
    :goto_5a
    add-int/lit8 v1, v1, 0x1

    goto :goto_17

    .line 241
    :cond_5d
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    if-lt p0, v2, :cond_66

    const-string p0, "at_limit"

    goto :goto_68

    :cond_66
    const-string p0, "below_limit"
    :try_end_68
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_68} :catch_79

    .line 242
    :goto_68
    :try_start_68
    invoke-virtual {p2}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-nez v1, :cond_71

    const-string p2, "none_returned"

    goto :goto_75

    :cond_71
    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2
    :try_end_75
    .catch Ljava/lang/RuntimeException; {:try_start_68 .. :try_end_75} :catch_77

    :goto_75
    move-object v0, p2

    goto :goto_7b

    .line 243
    :catch_77
    move-exception p2

    goto :goto_7b

    :catch_79
    move-exception p0

    move-object p0, v0

    :goto_7b
    nop

    .line 244
    invoke-static {p1, p3, v0}, Lcom/samsung/android/settings/extended/ui/K4State;->put(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V

    .line 245
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, "_window"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2, p0}, Lcom/samsung/android/settings/extended/ui/K4State;->put(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V

    .line 246
    return-void

    :pswitch_data_96
    .packed-switch 0x3
        :pswitch_38
        :pswitch_35
        :pswitch_32
        :pswitch_2f
    .end packed-switch
.end method

.method static field(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 10

    .line 78
    nop

    .line 79
    const-string v0, "\n"

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    array-length v0, p0

    const-string v1, "unavailable"

    const/4 v2, 0x0

    move-object v3, v1

    :goto_c
    if-ge v2, v0, :cond_45

    aget-object v4, p0, v2

    .line 80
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

    if-eqz v5, :cond_42

    .line 81
    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_30

    return-object v1

    .line 82
    :cond_30
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v3

    add-int/lit8 v3, v3, 0x1

    invoke-virtual {v4, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    .line 83
    invoke-virtual {v3, p2}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_41

    return-object v1

    .line 84
    :cond_41
    nop

    .line 79
    :cond_42
    add-int/lit8 v2, v2, 0x1

    goto :goto_c

    .line 87
    :cond_45
    return-object v3
.end method

.method private static install(Landroid/content/Context;Ljava/lang/StringBuilder;Ljava/io/File;)V
    .registers 10

    .line 91
    const-string v0, "[0-9]{1,3}\\.[0-9]{1,3}\\.[0-9]{1,5}(-degoogled)?"

    const-string v1, "unavailable"

    .line 92
    :try_start_4
    new-instance v2, Ljava/io/File;

    const-string v3, "proc/sys/kernel/osrelease"

    invoke-direct {v2, p2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const/16 v3, 0x100

    invoke-static {v2, v3}, Lcom/samsung/android/settings/extended/ui/K4State;->read(Ljava/io/File;I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/samsung/android/settings/extended/ui/K4State;->kernel(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2
    :try_end_15
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_15} :catch_16
    .catch Ljava/lang/RuntimeException; {:try_start_4 .. :try_end_15} :catch_16

    .line 93
    goto :goto_18

    :catch_16
    move-exception v2

    move-object v2, v1

    .line 95
    :goto_18
    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2b

    .line 96
    :try_start_1e
    invoke-static {}, Landroid/system/Os;->uname()Landroid/system/StructUtsname;

    move-result-object v3

    iget-object v3, v3, Landroid/system/StructUtsname;->release:Ljava/lang/String;

    invoke-static {v3}, Lcom/samsung/android/settings/extended/ui/K4State;->kernel(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2
    :try_end_28
    .catch Ljava/lang/RuntimeException; {:try_start_1e .. :try_end_28} :catch_29
    .catch Ljava/lang/LinkageError; {:try_start_1e .. :try_end_28} :catch_29

    .line 97
    :goto_28
    goto :goto_2b

    :catch_29
    move-exception v3

    goto :goto_28

    .line 100
    :cond_2b
    :goto_2b
    :try_start_2b
    const-string v3, "ro.build.version.rom_release"

    invoke-static {v3}, Landroid/os/SemSystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 101
    invoke-virtual {v3, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v4
    :try_end_35
    .catch Ljava/lang/RuntimeException; {:try_start_2b .. :try_end_35} :catch_3a
    .catch Ljava/lang/LinkageError; {:try_start_2b .. :try_end_35} :catch_3a

    if-eqz v4, :cond_38

    goto :goto_39

    :cond_38
    move-object v3, v1

    .line 102
    :goto_39
    goto :goto_3c

    :catch_3a
    move-exception v3

    move-object v3, v1

    .line 104
    :goto_3c
    :try_start_3c
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    const-string v4, "com.android.settings"

    const/4 v5, 0x0

    invoke-virtual {p0, v4, v5}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p0

    .line 105
    iget-wide v4, p0, Landroid/content/pm/PackageInfo;->firstInstallTime:J

    invoke-static {v4, v5}, Lcom/samsung/android/settings/extended/ui/K4State;->time(J)Ljava/lang/String;

    move-result-object v4
    :try_end_4d
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_3c .. :try_end_4d} :catch_56
    .catch Ljava/lang/RuntimeException; {:try_start_3c .. :try_end_4d} :catch_56

    .line 106
    :try_start_4d
    iget-wide v5, p0, Landroid/content/pm/PackageInfo;->lastUpdateTime:J

    invoke-static {v5, v6}, Lcom/samsung/android/settings/extended/ui/K4State;->time(J)Ljava/lang/String;

    move-result-object v1
    :try_end_53
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_4d .. :try_end_53} :catch_54
    .catch Ljava/lang/RuntimeException; {:try_start_4d .. :try_end_53} :catch_54

    goto :goto_58

    .line 107
    :catch_54
    move-exception p0

    goto :goto_58

    :catch_56
    move-exception p0

    move-object v4, v1

    :goto_58
    nop

    .line 108
    :try_start_59
    new-instance p0, Ljava/io/File;

    const-string v5, "data/ota_package/kernel-switch.state"

    invoke-direct {p0, p2, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const/16 p2, 0x1000

    invoke-static {p0, p2}, Lcom/samsung/android/settings/extended/ui/K4State;->read(Ljava/io/File;I)Ljava/lang/String;

    move-result-object p0
    :try_end_66
    .catch Ljava/io/IOException; {:try_start_59 .. :try_end_66} :catch_67
    .catch Ljava/lang/RuntimeException; {:try_start_59 .. :try_end_66} :catch_67

    .line 109
    goto :goto_6a

    :catch_67
    move-exception p0

    const-string p0, ""

    .line 110
    :goto_6a
    const-string p2, "kernel_release"

    invoke-static {p1, p2, v2}, Lcom/samsung/android/settings/extended/ui/K4State;->put(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V

    .line 111
    const-string p2, "rom_release"

    invoke-static {p1, p2, v3}, Lcom/samsung/android/settings/extended/ui/K4State;->put(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V

    .line 112
    const-string p2, "settings_first_install_utc"

    invoke-static {p1, p2, v4}, Lcom/samsung/android/settings/extended/ui/K4State;->put(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V

    .line 113
    const-string p2, "settings_update_utc"

    invoke-static {p1, p2, v1}, Lcom/samsung/android/settings/extended/ui/K4State;->put(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V

    .line 114
    const-string p2, "selected"

    const-string v1, "5\\.4|6\\.12(-susfs)?"

    invoke-static {p0, p2, v1}, Lcom/samsung/android/settings/extended/ui/K4State;->field(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    const-string v1, "kernel_selected"

    invoke-static {p1, v1, p2}, Lcom/samsung/android/settings/extended/ui/K4State;->put(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V

    .line 115
    const-string p2, "keepRom"

    invoke-static {p0, p2, v0}, Lcom/samsung/android/settings/extended/ui/K4State;->field(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    const-string v0, "kernel_keep_rom"

    invoke-static {p1, v0, p2}, Lcom/samsung/android/settings/extended/ui/K4State;->put(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V

    .line 116
    const-string p2, "keepResult"

    const-string v0, "kept|running|failed"

    invoke-static {p0, p2, v0}, Lcom/samsung/android/settings/extended/ui/K4State;->field(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string p2, "kernel_keep"

    invoke-static {p1, p2, p0}, Lcom/samsung/android/settings/extended/ui/K4State;->put(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V

    .line 117
    return-void
.end method

.method static kernel(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 72
    const-string v0, "unavailable"

    if-nez p0, :cond_5

    return-object v0

    .line 73
    :cond_5
    const-string v1, "^([0-9]{1,2}\\.[0-9]{1,3}\\.[0-9]{1,4})(?:[-+.]|$)"

    invoke-static {v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    .line 74
    invoke-virtual {p0}, Ljava/util/regex/Matcher;->find()Z

    move-result v1

    if-eqz v1, :cond_1a

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v0

    :cond_1a
    return-object v0
.end method

.method private static modules(Landroid/content/Context;Ljava/lang/StringBuilder;)V
    .registers 12

    .line 194
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 195
    const-string v1, "unavailable"

    .line 197
    const/4 v2, 0x0

    :try_start_8
    const-class v3, Landroid/app/ActivityManager;

    invoke-virtual {p0, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/app/ActivityManager;

    .line 198
    const/16 v4, 0x100

    invoke-virtual {v3, v4}, Landroid/app/ActivityManager;->getRunningServices(I)Ljava/util/List;

    move-result-object v3

    .line 199
    move v5, v2

    :goto_17
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v6

    invoke-static {v4, v6}, Ljava/lang/Math;->min(II)I

    move-result v6

    if-ge v5, v6, :cond_50

    .line 200
    invoke-interface {v3, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/app/ActivityManager$RunningServiceInfo;

    .line 201
    if-eqz v6, :cond_4d

    iget-object v7, v6, Landroid/app/ActivityManager$RunningServiceInfo;->service:Landroid/content/ComponentName;

    if-eqz v7, :cond_4d

    iget v7, v6, Landroid/app/ActivityManager$RunningServiceInfo;->pid:I

    if-lez v7, :cond_4d

    iget v7, v6, Landroid/app/ActivityManager$RunningServiceInfo;->uid:I

    if-ltz v7, :cond_4d

    iget v7, v6, Landroid/app/ActivityManager$RunningServiceInfo;->uid:I

    const v8, 0x186a0

    if-ge v7, v8, :cond_4d

    iget-boolean v7, v6, Landroid/app/ActivityManager$RunningServiceInfo;->started:Z

    if-nez v7, :cond_44

    iget v7, v6, Landroid/app/ActivityManager$RunningServiceInfo;->clientCount:I

    if-lez v7, :cond_4d

    .line 203
    :cond_44
    iget-object v6, v6, Landroid/app/ActivityManager$RunningServiceInfo;->service:Landroid/content/ComponentName;

    invoke-virtual {v6}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v0, v6}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 199
    :cond_4d
    add-int/lit8 v5, v5, 0x1

    goto :goto_17

    .line 205
    :cond_50
    const-string v3, "partial"
    :try_end_52
    .catch Ljava/lang/RuntimeException; {:try_start_8 .. :try_end_52} :catch_53

    .line 206
    goto :goto_55

    :catch_53
    move-exception v3

    move-object v3, v1

    .line 207
    :goto_55
    const-string v4, "goodlock_service_visibility"

    invoke-static {p1, v4, v3}, Lcom/samsung/android/settings/extended/ui/K4State;->put(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V

    .line 209
    sget-object v3, Lcom/samsung/android/settings/extended/ui/K4State;->GOOD_LOCK:[[Ljava/lang/String;

    array-length v4, v3

    move v5, v2

    :goto_5e
    if-ge v5, v4, :cond_b3

    aget-object v6, v3, v5

    .line 210
    const/4 v7, 0x1

    aget-object v7, v6, v7

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "com.samsung."

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 211
    nop

    .line 212
    invoke-interface {v0, v7}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_82

    const-string v7, "active_service"

    goto :goto_98

    .line 214
    :cond_82
    :try_start_82
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v8

    invoke-virtual {v8, v7, v2}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v7

    if-eqz v7, :cond_8f

    const-string v7, "installed_activity_unknown"
    :try_end_8e
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_82 .. :try_end_8e} :catch_94
    .catch Ljava/lang/RuntimeException; {:try_start_82 .. :try_end_8e} :catch_91

    goto :goto_90

    :cond_8f
    move-object v7, v1

    .line 217
    :goto_90
    goto :goto_98

    :catch_91
    move-exception v7

    move-object v7, v1

    goto :goto_98

    .line 215
    :catch_94
    move-exception v7

    .line 216
    nop

    .line 217
    const-string v7, "not_visible"

    .line 218
    :goto_98
    aget-object v6, v6, v2

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "goodlock_"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {p1, v6, v7}, Lcom/samsung/android/settings/extended/ui/K4State;->put(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V

    .line 209
    add-int/lit8 v5, v5, 0x1

    goto :goto_5e

    .line 220
    :cond_b3
    return-void
.end method

.method private static power(Landroid/content/Context;Ljava/lang/StringBuilder;)V
    .registers 11

    .line 124
    const-string v0, "unavailable"

    .line 126
    const/4 v1, 0x0

    :try_start_3
    const-class v2, Landroid/os/PowerManager;

    invoke-virtual {p0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/PowerManager;

    invoke-virtual {v2}, Landroid/os/PowerManager;->getCurrentThermalStatus()I

    move-result v2

    const/4 v3, 0x6

    invoke-static {v2, v1, v3}, Lcom/samsung/android/settings/extended/ui/K4State;->bounded(III)Ljava/lang/String;

    move-result-object v2
    :try_end_14
    .catch Ljava/lang/RuntimeException; {:try_start_3 .. :try_end_14} :catch_15

    .line 127
    goto :goto_17

    :catch_15
    move-exception v2

    move-object v2, v0

    .line 129
    :goto_17
    :try_start_17
    new-instance v3, Landroid/content/IntentFilter;

    const-string v4, "android.intent.action.BATTERY_CHANGED"

    invoke-direct {v3, v4}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    const/4 v4, 0x0

    invoke-virtual {p0, v4, v3}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    move-result-object p0

    .line 130
    if-eqz p0, :cond_77

    .line 131
    const-string v3, "level"

    const/4 v4, -0x1

    invoke-virtual {p0, v3, v4}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v3

    const-string v5, "scale"

    invoke-virtual {p0, v5, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v5

    .line 132
    if-lez v5, :cond_44

    const/16 v6, 0x2710

    if-gt v5, v6, :cond_44

    if-ltz v3, :cond_44

    if-gt v3, v5, :cond_44

    .line 133
    mul-int/lit8 v3, v3, 0x64

    div-int/2addr v3, v5

    invoke-static {v3}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v3
    :try_end_43
    .catch Ljava/lang/RuntimeException; {:try_start_17 .. :try_end_43} :catch_7b

    goto :goto_45

    .line 134
    :cond_44
    move-object v3, v0

    :goto_45
    :try_start_45
    const-string v5, "temperature"

    const/16 v6, -0x3e7

    invoke-virtual {p0, v5, v6}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v5

    const/16 v6, -0x1f4

    const/16 v7, 0x4b0

    invoke-static {v5, v6, v7}, Lcom/samsung/android/settings/extended/ui/K4State;->bounded(III)Ljava/lang/String;

    move-result-object v5
    :try_end_55
    .catch Ljava/lang/RuntimeException; {:try_start_45 .. :try_end_55} :catch_74

    .line 135
    :try_start_55
    const-string v6, "status"

    invoke-virtual {p0, v6, v4}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v6

    const/4 v7, 0x1

    const/4 v8, 0x5

    invoke-static {v6, v7, v8}, Lcom/samsung/android/settings/extended/ui/K4State;->bounded(III)Ljava/lang/String;

    move-result-object v6
    :try_end_61
    .catch Ljava/lang/RuntimeException; {:try_start_55 .. :try_end_61} :catch_71

    .line 136
    :try_start_61
    const-string v7, "plugged"

    invoke-virtual {p0, v7, v4}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p0

    const/16 v4, 0xf

    invoke-static {p0, v1, v4}, Lcom/samsung/android/settings/extended/ui/K4State;->bounded(III)Ljava/lang/String;

    move-result-object p0
    :try_end_6d
    .catch Ljava/lang/RuntimeException; {:try_start_61 .. :try_end_6d} :catch_6f

    move-object v0, v3

    goto :goto_7a

    .line 138
    :catch_6f
    move-exception p0

    goto :goto_7f

    :catch_71
    move-exception p0

    move-object v6, v0

    goto :goto_7f

    :catch_74
    move-exception p0

    move-object v5, v0

    goto :goto_7e

    .line 130
    :cond_77
    move-object p0, v0

    move-object v5, p0

    move-object v6, v5

    .line 138
    :goto_7a
    goto :goto_81

    :catch_7b
    move-exception p0

    move-object v3, v0

    move-object v5, v3

    :goto_7e
    move-object v6, v5

    :goto_7f
    move-object p0, v0

    move-object v0, v3

    .line 139
    :goto_81
    const-string v1, "thermal_status"

    invoke-static {p1, v1, v2}, Lcom/samsung/android/settings/extended/ui/K4State;->put(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V

    .line 140
    const-string v1, "battery_percent"

    invoke-static {p1, v1, v0}, Lcom/samsung/android/settings/extended/ui/K4State;->put(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V

    .line 141
    const-string v0, "battery_deci_c"

    invoke-static {p1, v0, v5}, Lcom/samsung/android/settings/extended/ui/K4State;->put(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V

    .line 142
    const-string v0, "battery_status"

    invoke-static {p1, v0, v6}, Lcom/samsung/android/settings/extended/ui/K4State;->put(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V

    .line 143
    const-string v0, "battery_plugged_mask"

    invoke-static {p1, v0, p0}, Lcom/samsung/android/settings/extended/ui/K4State;->put(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V

    .line 144
    return-void
.end method

.method private static put(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    .line 48
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const/16 p1, 0x3d

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const/16 p1, 0xa

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 49
    return-void
.end method

.method private static read(Ljava/io/File;I)Ljava/lang/String;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 58
    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 59
    add-int/lit8 p0, p1, 0x1

    :try_start_7
    new-array v1, p0, [B

    .line 60
    const/4 v2, 0x0

    move v3, v2

    .line 61
    :goto_b
    if-gt v3, p1, :cond_28

    .line 62
    sub-int v4, p0, v3

    invoke-virtual {v0, v1, v3, v4}, Ljava/io/FileInputStream;->read([BII)I

    move-result v4

    .line 63
    if-gez v4, :cond_24

    new-instance p0, Ljava/lang/String;

    sget-object p1, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-direct {p0, v1, v2, v3, p1}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0
    :try_end_20
    .catchall {:try_start_7 .. :try_end_20} :catchall_2e

    .line 68
    invoke-virtual {v0}, Ljava/io/FileInputStream;->close()V

    .line 63
    return-object p0

    .line 64
    :cond_24
    if-eqz v4, :cond_28

    .line 65
    add-int/2addr v3, v4

    .line 66
    goto :goto_b

    .line 67
    :cond_28
    :try_start_28
    new-instance p0, Ljava/io/IOException;

    invoke-direct {p0}, Ljava/io/IOException;-><init>()V

    throw p0
    :try_end_2e
    .catchall {:try_start_28 .. :try_end_2e} :catchall_2e

    .line 58
    :catchall_2e
    move-exception p0

    :try_start_2f
    invoke-virtual {v0}, Ljava/io/FileInputStream;->close()V
    :try_end_32
    .catchall {:try_start_2f .. :try_end_32} :catchall_33

    goto :goto_37

    :catchall_33
    move-exception p1

    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_37
    throw p0
.end method

.method private static sleep(Ljava/lang/StringBuilder;Ljava/io/File;)V
    .registers 13

    .line 157
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    .line 158
    const-wide/16 v2, 0x3e8

    div-long v4, v0, v2

    invoke-static {v4, v5}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v4

    const-string v5, "elapsed_seconds"

    invoke-static {p0, v5, v4}, Lcom/samsung/android/settings/extended/ui/K4State;->put(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V

    .line 159
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    sub-long/2addr v0, v4

    const-wide/16 v4, 0x0

    invoke-static {v4, v5, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    div-long/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v0

    const-string v1, "asleep_seconds"

    invoke-static {p0, v1, v0}, Lcom/samsung/android/settings/extended/ui/K4State;->put(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V

    .line 160
    const-string v0, "success"

    const-string v1, "fail"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    move v2, v1

    :goto_30
    const/16 v3, 0x20

    const-string v6, "unavailable"

    const/4 v7, 0x2

    if-ge v2, v7, :cond_6f

    aget-object v7, v0, v2

    .line 161
    nop

    .line 163
    :try_start_3a
    new-instance v8, Ljava/io/File;

    new-instance v9, Ljava/io/File;

    const-string v10, "sys/power/suspend_stats"

    invoke-direct {v9, p1, v10}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {v8, v9, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v8, v3}, Lcom/samsung/android/settings/extended/ui/K4State;->read(Ljava/io/File;I)Ljava/lang/String;

    move-result-object v3

    .line 164
    const-string v8, "0|[1-9][0-9]{0,6}"

    invoke-virtual {v3, v8}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v8
    :try_end_50
    .catch Ljava/io/IOException; {:try_start_3a .. :try_end_50} :catch_54
    .catch Ljava/lang/RuntimeException; {:try_start_3a .. :try_end_50} :catch_54

    if-eqz v8, :cond_55

    move-object v6, v3

    goto :goto_55

    .line 165
    :catch_54
    move-exception v3

    :cond_55
    :goto_55
    nop

    .line 166
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "suspend_"

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {p0, v3, v6}, Lcom/samsung/android/settings/extended/ui/K4State;->put(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V

    .line 160
    add-int/lit8 v2, v2, 0x1

    goto :goto_30

    .line 169
    :cond_6f
    nop

    .line 170
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 172
    :try_start_75
    new-instance v2, Ljava/io/File;

    const-string v7, "sys/class/wakeup"

    invoke-direct {v2, p1, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p1

    .line 173
    if-eqz p1, :cond_fd

    array-length v2, p1

    if-lez v2, :cond_fd

    .line 174
    nop

    .line 175
    move v2, v1

    :goto_87
    array-length v7, p1

    const/16 v8, 0x80

    invoke-static {v8, v7}, Ljava/lang/Math;->min(II)I

    move-result v7

    if-ge v1, v7, :cond_db

    .line 176
    aget-object v7, p1, v1

    invoke-virtual {v7}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v7

    const-string v8, "wakeup[0-9]{1,6}"

    invoke-virtual {v7, v8}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v7
    :try_end_9c
    .catch Ljava/lang/RuntimeException; {:try_start_75 .. :try_end_9c} :catch_ff

    if-nez v7, :cond_9f

    goto :goto_d8

    .line 178
    :cond_9f
    :try_start_9f
    new-instance v7, Ljava/io/File;

    aget-object v8, p1, v1

    const-string v9, "active_time_ms"

    invoke-direct {v7, v8, v9}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v7, v3}, Lcom/samsung/android/settings/extended/ui/K4State;->read(Ljava/io/File;I)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v7

    .line 179
    cmp-long v7, v7, v4

    if-gez v7, :cond_b5

    goto :goto_d8

    .line 180
    :cond_b5
    if-lez v7, :cond_cd

    new-instance v7, Ljava/io/File;

    aget-object v8, p1, v1

    const-string v9, "name"

    invoke-direct {v7, v8, v9}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const/16 v8, 0x100

    invoke-static {v7, v8}, Lcom/samsung/android/settings/extended/ui/K4State;->read(Ljava/io/File;I)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lcom/samsung/android/settings/extended/ui/K4State;->category(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-interface {v0, v7}, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    :try_end_cd
    .catch Ljava/io/IOException; {:try_start_9f .. :try_end_cd} :catch_d0
    .catch Ljava/lang/RuntimeException; {:try_start_9f .. :try_end_cd} :catch_d0

    .line 181
    :cond_cd
    add-int/lit8 v2, v2, 0x1

    goto :goto_d1

    .line 182
    :catch_d0
    move-exception v7

    :goto_d1
    nop

    .line 183
    const/4 v7, 0x3

    if-lt v1, v7, :cond_d8

    if-nez v2, :cond_d8

    goto :goto_db

    .line 175
    :cond_d8
    :goto_d8
    add-int/lit8 v1, v1, 0x1

    goto :goto_87

    .line 185
    :cond_db
    :goto_db
    if-lez v2, :cond_fd

    :try_start_dd
    array-length p1, p1

    if-ne v2, p1, :cond_e3

    const-string p1, "sampled"

    goto :goto_e5

    :cond_e3
    const-string p1, "partial"

    :goto_e5
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, ":"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1
    :try_end_fc
    .catch Ljava/lang/RuntimeException; {:try_start_dd .. :try_end_fc} :catch_ff

    goto :goto_fe

    .line 187
    :cond_fd
    move-object p1, v6

    :goto_fe
    goto :goto_101

    :catch_ff
    move-exception p1

    move-object p1, v6

    .line 188
    :goto_101
    const-string v1, "wakeup_sources"

    invoke-static {p0, v1, p1}, Lcom/samsung/android/settings/extended/ui/K4State;->put(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V

    .line 189
    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_116

    invoke-virtual {v6, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_113

    goto :goto_11c

    :cond_113
    const-string v6, "none_seen"

    goto :goto_11c

    :cond_116
    const-string p1, ","

    invoke-static {p1, v0}, Ljava/lang/String;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object v6

    :goto_11c
    const-string p1, "active_wakeup_categories"

    invoke-static {p0, p1, v6}, Lcom/samsung/android/settings/extended/ui/K4State;->put(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V

    .line 190
    return-void
.end method

.method public static summary(Landroid/content/Context;)Ljava/lang/String;
    .registers 3

    .line 249
    new-instance v0, Ljava/io/File;

    const-string v1, "/"

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {p0, v0}, Lcom/samsung/android/settings/extended/ui/K4State;->summary(Landroid/content/Context;Ljava/io/File;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static summary(Landroid/content/Context;Ljava/io/File;)Ljava/lang/String;
    .registers 4

    .line 253
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 254
    invoke-static {p0, v0, p1}, Lcom/samsung/android/settings/extended/ui/K4State;->install(Landroid/content/Context;Ljava/lang/StringBuilder;Ljava/io/File;)V

    .line 255
    invoke-static {p0, v0}, Lcom/samsung/android/settings/extended/ui/K4State;->power(Landroid/content/Context;Ljava/lang/StringBuilder;)V

    .line 256
    invoke-static {v0, p1}, Lcom/samsung/android/settings/extended/ui/K4State;->sleep(Ljava/lang/StringBuilder;Ljava/io/File;)V

    .line 257
    invoke-static {p0, v0}, Lcom/samsung/android/settings/extended/ui/K4State;->modules(Landroid/content/Context;Ljava/lang/StringBuilder;)V

    .line 258
    const-string p1, "com.android.settings"

    const-string v1, "settings_exits"

    invoke-static {p0, v0, p1, v1}, Lcom/samsung/android/settings/extended/ui/K4State;->exits(Landroid/content/Context;Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V

    .line 259
    const-string p1, "com.android.systemui"

    const-string v1, "systemui_exits"

    invoke-static {p0, v0, p1, v1}, Lcom/samsung/android/settings/extended/ui/K4State;->exits(Landroid/content/Context;Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V

    .line 260
    const-string p1, "com.sec.android.app.launcher"

    const-string v1, "launcher_exits"

    invoke-static {p0, v0, p1, v1}, Lcom/samsung/android/settings/extended/ui/K4State;->exits(Landroid/content/Context;Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V

    .line 261
    const-string p1, "com.sec.android.app.camera"

    const-string v1, "camera_exits"

    invoke-static {p0, v0, p1, v1}, Lcom/samsung/android/settings/extended/ui/K4State;->exits(Landroid/content/Context;Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V

    .line 262
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result p0

    const/16 p1, 0x3000

    if-gt p0, p1, :cond_3a

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_3c

    :cond_3a
    const-string p0, "state=oversize\n"

    :goto_3c
    return-object p0
.end method

.method private static time(J)Ljava/lang/String;
    .registers 4

    .line 52
    const-wide v0, 0xdc6acfac00L

    cmp-long v0, p0, v0

    if-ltz v0, :cond_22

    const-wide v0, 0x3bb2cc3d800L

    cmp-long v0, p0, v0

    if-ltz v0, :cond_13

    goto :goto_22

    .line 53
    :cond_13
    invoke-static {p0, p1}, Ljava/time/Instant;->ofEpochMilli(J)Ljava/time/Instant;

    move-result-object p0

    sget-object p1, Ljava/time/temporal/ChronoUnit;->MINUTES:Ljava/time/temporal/ChronoUnit;

    invoke-virtual {p0, p1}, Ljava/time/Instant;->truncatedTo(Ljava/time/temporal/TemporalUnit;)Ljava/time/Instant;

    move-result-object p0

    invoke-virtual {p0}, Ljava/time/Instant;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 52
    :cond_22
    :goto_22
    const-string p0, "unavailable"

    return-object p0
.end method
