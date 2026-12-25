.class final Lcom/samsung/android/settings/extended/ui/K4InstallFacts;
.super Ljava/lang/Object;
.source "K4InstallFacts.java"


# static fields
.field private static final MANAGERS:[[Ljava/lang/String;

.field private static final UNKNOWN:Ljava/lang/String; = "unknown"


# direct methods
.method static constructor <clinit>()V
    .registers 5

    .line 15
    const-string v0, "com.resukisu.resukisu"

    const-string v1, "resukisu"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    const-string v1, "me.weishu.kernelsu"

    const-string v2, "kernelsu"

    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "com.topjohnwu.magisk"

    const-string v3, "magisk"

    filled-new-array {v2, v3}, [Ljava/lang/String;

    move-result-object v2

    const-string v3, "me.bmax.apatch"

    const-string v4, "apatch"

    filled-new-array {v3, v4}, [Ljava/lang/String;

    move-result-object v3

    filled-new-array {v0, v1, v2, v3}, [[Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/settings/extended/ui/K4InstallFacts;->MANAGERS:[[Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static capturedPrevious(Ljava/lang/String;)Ljava/lang/String;
    .registers 7

    .line 55
    const-string v0, "unknown"

    if-eqz p0, :cond_40

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0x2000

    if-gt v1, v2, :cond_40

    invoke-static {p0}, Lcom/samsung/android/settings/extended/ui/K4DeviceFacts;->valid(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_13

    goto :goto_40

    .line 56
    :cond_13
    nop

    .line 57
    const-string v1, "\n"

    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    array-length v1, p0

    const/4 v2, 0x0

    :goto_1c
    if-ge v2, v1, :cond_3f

    aget-object v3, p0, v2

    .line 58
    const-string v4, "device.previous_boot_release="

    invoke-virtual {v3, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_3c

    .line 59
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result p0

    invoke-virtual {v3, p0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    .line 60
    const-string v1, "[0-9]{1,3}[.][0-9]{1,3}[.][0-9]{1,5}(-degoogled)?"

    invoke-virtual {p0, v1}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3a

    .line 61
    move-object v0, p0

    goto :goto_3b

    :cond_3a
    nop

    .line 60
    :goto_3b
    return-object v0

    .line 57
    :cond_3c
    add-int/lit8 v2, v2, 0x1

    goto :goto_1c

    .line 64
    :cond_3f
    return-object v0

    .line 55
    :cond_40
    :goto_40
    return-object v0
.end method

.method static collect(Landroid/content/Context;Ljava/util/Map;)V
    .registers 16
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

    .line 68
    const-string v1, "boot"

    const-string v2, "update"

    const-string v3, "install_type"

    const-string v12, "dark_mode"

    const-string v13, "navigation"

    const-string v4, "install_type"

    const-string v5, "update_from"

    const-string v6, "previous_boot_release"

    const-string v7, "root_manager"

    const-string v8, "module_count"

    const-string v9, "data_state"

    const-string v10, "language"

    const-string v11, "font_scale"

    filled-new-array/range {v4 .. v13}, [Ljava/lang/String;

    move-result-object v0

    const/4 v4, 0x0

    move v5, v4

    :goto_20
    const-string v6, "unknown"

    const/16 v7, 0xa

    if-ge v5, v7, :cond_2e

    aget-object v7, v0, v5

    .line 70
    invoke-interface {p1, v7, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 68
    add-int/lit8 v5, v5, 0x1

    goto :goto_20

    .line 74
    :cond_2e
    :try_start_2e
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/pm/PackageManager;->isDeviceUpgrading()Z

    move-result v0

    if-eqz v0, :cond_3d

    invoke-interface {p1, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_3b
    .catch Ljava/lang/RuntimeException; {:try_start_2e .. :try_end_3b} :catch_3c
    .catch Ljava/lang/LinkageError; {:try_start_2e .. :try_end_3b} :catch_3c

    goto :goto_3d

    .line 75
    :catch_3c
    move-exception v0

    :cond_3d
    :goto_3d
    nop

    .line 77
    const/4 v5, -0x1

    :try_start_3f
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v7, "boot_count"

    invoke-static {v0, v7, v5}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    .line 78
    const-string v7, "k4_restart_history"

    invoke-virtual {p0, v7, v4}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v7

    .line 79
    invoke-interface {v7, v1, v5}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v8
    :try_end_53
    .catch Ljava/lang/RuntimeException; {:try_start_3f .. :try_end_53} :catch_8b
    .catch Ljava/lang/LinkageError; {:try_start_3f .. :try_end_53} :catch_8b

    .line 80
    const-string v9, ""

    if-lez v0, :cond_64

    if-ne v8, v0, :cond_64

    :try_start_59
    const-string v0, "device_0"

    invoke-interface {v7, v0, v9}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/samsung/android/settings/extended/ui/K4InstallFacts;->capturedPrevious(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_6e

    .line 81
    :cond_64
    const-string v10, "boot_release"

    invoke-interface {v7, v10, v9}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-static {v0, v8, v9}, Lcom/samsung/android/settings/extended/ui/K4InstallFacts;->previous(IILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 82
    :goto_6e
    invoke-interface {v7, v1, v5}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    if-eq v1, v8, :cond_75

    goto :goto_76

    :cond_75
    move-object v6, v0

    .line 83
    :goto_76
    const-string v0, "previous_boot_release"

    invoke-interface {p1, v0, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 84
    invoke-interface {p1, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8c

    const-string v0, "update_from"

    invoke-interface {p1, v0, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_8a
    .catch Ljava/lang/RuntimeException; {:try_start_59 .. :try_end_8a} :catch_8b
    .catch Ljava/lang/LinkageError; {:try_start_59 .. :try_end_8a} :catch_8b

    goto :goto_8c

    .line 85
    :catch_8b
    move-exception v0

    :cond_8c
    :goto_8c
    nop

    .line 87
    :try_start_8d
    const-string v0, "root_manager"

    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    invoke-static {v1}, Lcom/samsung/android/settings/extended/ui/K4InstallFacts;->manager(Landroid/content/pm/PackageManager;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_9a
    .catch Ljava/lang/RuntimeException; {:try_start_8d .. :try_end_9a} :catch_9b
    .catch Ljava/lang/LinkageError; {:try_start_8d .. :try_end_9a} :catch_9b

    goto :goto_9c

    .line 88
    :catch_9b
    move-exception v0

    :goto_9c
    nop

    .line 90
    :try_start_9d
    const-string v0, "module_count"

    const-string v1, "sys.module_count"

    invoke-static {v1}, Landroid/os/SemSystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/samsung/android/settings/extended/ui/K4InstallFacts;->modules(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_ac
    .catch Ljava/lang/RuntimeException; {:try_start_9d .. :try_end_ac} :catch_ad
    .catch Ljava/lang/LinkageError; {:try_start_9d .. :try_end_ac} :catch_ad

    goto :goto_ae

    .line 91
    :catch_ad
    move-exception v0

    :goto_ae
    nop

    .line 94
    :try_start_af
    const-class v0, Landroid/os/UserManager;

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/UserManager;

    invoke-virtual {v0}, Landroid/os/UserManager;->isUserUnlocked()Z

    move-result v0

    .line 95
    const-string v1, "data_state"

    if-eqz v0, :cond_c2

    const-string v0, "unlocked"

    goto :goto_c4

    :cond_c2
    const-string v0, "locked"

    :goto_c4
    invoke-interface {p1, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_c7
    .catch Ljava/lang/RuntimeException; {:try_start_af .. :try_end_c7} :catch_c8
    .catch Ljava/lang/LinkageError; {:try_start_af .. :try_end_c7} :catch_c8

    goto :goto_c9

    .line 96
    :catch_c8
    move-exception v0

    :goto_c9
    nop

    .line 98
    :try_start_ca
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    .line 99
    iget v1, v0, Landroid/content/res/Configuration;->uiMode:I
    :try_end_d4
    .catch Ljava/lang/RuntimeException; {:try_start_ca .. :try_end_d4} :catch_11e
    .catch Ljava/lang/LinkageError; {:try_start_ca .. :try_end_d4} :catch_11e

    and-int/lit8 v1, v1, 0x30

    .line 100
    const/16 v2, 0x20

    const-string v3, "dark_mode"

    if-ne v1, v2, :cond_e1

    :try_start_dc
    const-string v2, "on"

    invoke-interface {p1, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 101
    :cond_e1
    const/16 v2, 0x10

    if-ne v1, v2, :cond_ea

    const-string v1, "off"

    invoke-interface {p1, v3, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 102
    :cond_ea
    iget v1, v0, Landroid/content/res/Configuration;->fontScale:F

    invoke-static {v1}, Ljava/lang/Float;->toString(F)Ljava/lang/String;

    move-result-object v1

    .line 103
    iget v2, v0, Landroid/content/res/Configuration;->fontScale:F

    const/4 v3, 0x0

    cmpl-float v2, v2, v3

    if-lez v2, :cond_104

    const-string v2, "[0-4][.][0-9]{1,6}"

    invoke-virtual {v1, v2}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_104

    .line 104
    const-string v2, "font_scale"

    invoke-interface {p1, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 105
    :cond_104
    invoke-virtual {v0}, Landroid/content/res/Configuration;->getLocales()Landroid/os/LocaleList;

    move-result-object v0

    invoke-virtual {v0, v4}, Landroid/os/LocaleList;->get(I)Ljava/util/Locale;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v0

    .line 106
    const-string v1, "[a-z]{2,3}"

    invoke-virtual {v0, v1}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_11f

    const-string v1, "language"

    invoke-interface {p1, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_11d
    .catch Ljava/lang/RuntimeException; {:try_start_dc .. :try_end_11d} :catch_11e
    .catch Ljava/lang/LinkageError; {:try_start_dc .. :try_end_11d} :catch_11e

    goto :goto_11f

    .line 107
    :catch_11e
    move-exception v0

    :cond_11f
    :goto_11f
    nop

    .line 109
    :try_start_120
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string v0, "navigation_mode"

    invoke-static {p0, v0, v5}, Landroid/provider/Settings$Secure;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result p0
    :try_end_12a
    .catch Ljava/lang/RuntimeException; {:try_start_120 .. :try_end_12a} :catch_142
    .catch Ljava/lang/LinkageError; {:try_start_120 .. :try_end_12a} :catch_142

    const-string v0, "navigation"

    packed-switch p0, :pswitch_data_146

    goto :goto_143

    .line 112
    :pswitch_130
    :try_start_130
    const-string p0, "gestures"

    invoke-interface {p1, v0, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_143

    .line 111
    :pswitch_136
    const-string p0, "two_button"

    invoke-interface {p1, v0, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_143

    .line 110
    :pswitch_13c
    const-string p0, "buttons"

    invoke-interface {p1, v0, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_141
    .catch Ljava/lang/RuntimeException; {:try_start_130 .. :try_end_141} :catch_142
    .catch Ljava/lang/LinkageError; {:try_start_130 .. :try_end_141} :catch_142

    goto :goto_143

    .line 115
    :catch_142
    move-exception v0

    :goto_143
    nop

    .line 116
    return-void

    nop

    :pswitch_data_146
    .packed-switch 0x0
        :pswitch_13c
        :pswitch_136
        :pswitch_130
    .end packed-switch
.end method

.method private static manager(Landroid/content/pm/PackageManager;)Ljava/lang/String;
    .registers 9

    .line 24
    nop

    .line 25
    sget-object v0, Lcom/samsung/android/settings/extended/ui/K4InstallFacts;->MANAGERS:[[Ljava/lang/String;

    array-length v1, v0

    const-string v2, "unknown"

    const/4 v3, 0x0

    move-object v5, v2

    move v4, v3

    :goto_9
    if-ge v4, v1, :cond_27

    aget-object v6, v0, v4

    .line 27
    :try_start_d
    aget-object v7, v6, v3

    invoke-virtual {p0, v7, v3}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v7

    if-nez v7, :cond_16

    goto :goto_24

    .line 28
    :cond_16
    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_1f

    const-string p0, "multiple"

    return-object p0

    .line 29
    :cond_1f
    const/4 v7, 0x1

    aget-object v5, v6, v7
    :try_end_22
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_d .. :try_end_22} :catch_23

    .line 32
    goto :goto_24

    .line 30
    :catch_23
    move-exception v6

    .line 25
    :goto_24
    add-int/lit8 v4, v4, 0x1

    goto :goto_9

    .line 34
    :cond_27
    return-object v5
.end method

.method static modules(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 40
    if-eqz p0, :cond_b

    const-string v0, "0|[1-9][0-9]{0,2}"

    invoke-virtual {p0, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_b

    goto :goto_d

    :cond_b
    const-string p0, "unknown"

    :goto_d
    return-object p0
.end method

.method static previous(IILjava/lang/String;)Ljava/lang/String;
    .registers 5

    .line 46
    const-string v0, "unknown"

    const/4 v1, 0x1

    if-lt p0, v1, :cond_16

    sub-int/2addr p0, v1

    if-ne p1, p0, :cond_16

    if-nez p2, :cond_b

    goto :goto_16

    .line 47
    :cond_b
    const-string p0, "[0-9]{1,3}[.][0-9]{1,3}[.][0-9]{1,5}(-degoogled)?"

    invoke-virtual {p2, p0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_14

    .line 48
    goto :goto_15

    :cond_14
    move-object p2, v0

    .line 47
    :goto_15
    return-object p2

    .line 46
    :cond_16
    :goto_16
    return-object v0
.end method
