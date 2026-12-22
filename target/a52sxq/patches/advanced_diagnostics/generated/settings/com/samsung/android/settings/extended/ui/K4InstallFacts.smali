.class final Lcom/samsung/android/settings/extended/ui/K4InstallFacts;
.super Ljava/lang/Object;
.source "K4InstallFacts.java"


# static fields
.field private static final MANAGERS:[[Ljava/lang/String;

.field private static final UNKNOWN:Ljava/lang/String; = "unknown"


# direct methods
.method static constructor <clinit>()V
    .registers 5

    .line 22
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

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static capturedPrevious(Ljava/lang/String;)Ljava/lang/String;
    .registers 7

    .line 82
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

    .line 83
    :cond_13
    nop

    .line 84
    const-string v1, "\n"

    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    array-length v1, p0

    const/4 v2, 0x0

    :goto_1c
    if-ge v2, v1, :cond_3f

    aget-object v3, p0, v2

    .line 85
    const-string v4, "device.previous_boot_release="

    invoke-virtual {v3, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_3c

    .line 86
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result p0

    invoke-virtual {v3, p0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    .line 87
    const-string v1, "[0-9]{1,3}[.][0-9]{1,3}[.][0-9]{1,5}(-degoogled)?"

    invoke-virtual {p0, v1}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3a

    .line 88
    move-object v0, p0

    goto :goto_3b

    :cond_3a
    nop

    .line 87
    :goto_3b
    return-object v0

    .line 84
    :cond_3c
    add-int/lit8 v2, v2, 0x1

    goto :goto_1c

    .line 91
    :cond_3f
    return-object v0

    .line 82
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

    .line 95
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

    .line 97
    invoke-interface {p1, v7, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 95
    add-int/lit8 v5, v5, 0x1

    goto :goto_20

    .line 101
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

    .line 102
    :catch_3c
    move-exception v0

    :cond_3d
    :goto_3d
    nop

    .line 104
    const/4 v5, -0x1

    :try_start_3f
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v7, "boot_count"

    invoke-static {v0, v7, v5}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    .line 105
    const-string v7, "k4_restart_history"

    invoke-virtual {p0, v7, v4}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v7

    .line 106
    invoke-interface {v7, v1, v5}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v8
    :try_end_53
    .catch Ljava/lang/RuntimeException; {:try_start_3f .. :try_end_53} :catch_8b
    .catch Ljava/lang/LinkageError; {:try_start_3f .. :try_end_53} :catch_8b

    .line 107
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

    .line 108
    :cond_64
    const-string v10, "boot_release"

    invoke-interface {v7, v10, v9}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-static {v0, v8, v9}, Lcom/samsung/android/settings/extended/ui/K4InstallFacts;->previous(IILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 109
    :goto_6e
    invoke-interface {v7, v1, v5}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    if-eq v1, v8, :cond_75

    goto :goto_76

    :cond_75
    move-object v6, v0

    .line 110
    :goto_76
    const-string v0, "previous_boot_release"

    invoke-interface {p1, v0, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 111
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

    .line 112
    :catch_8b
    move-exception v0

    :cond_8c
    :goto_8c
    nop

    .line 114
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

    .line 115
    :catch_9b
    move-exception v0

    :goto_9c
    nop

    .line 117
    :try_start_9d
    const-string v0, "module_count"

    const-string v1, "/data/adb/modules"

    new-array v2, v4, [Ljava/lang/String;

    invoke-static {v1, v2}, Ljava/nio/file/Paths;->get(Ljava/lang/String;[Ljava/lang/String;)Ljava/nio/file/Path;

    move-result-object v1

    invoke-static {v1}, Lcom/samsung/android/settings/extended/ui/K4InstallFacts;->modules(Ljava/nio/file/Path;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_ae
    .catch Ljava/io/IOException; {:try_start_9d .. :try_end_ae} :catch_af
    .catch Ljava/lang/RuntimeException; {:try_start_9d .. :try_end_ae} :catch_af
    .catch Ljava/lang/LinkageError; {:try_start_9d .. :try_end_ae} :catch_af

    goto :goto_b0

    .line 118
    :catch_af
    move-exception v0

    :goto_b0
    nop

    .line 121
    :try_start_b1
    const-class v0, Landroid/os/UserManager;

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/UserManager;

    invoke-virtual {v0}, Landroid/os/UserManager;->isUserUnlocked()Z

    move-result v0

    .line 122
    const-string v1, "data_state"

    if-eqz v0, :cond_c4

    const-string v0, "unlocked"

    goto :goto_c6

    :cond_c4
    const-string v0, "locked"

    :goto_c6
    invoke-interface {p1, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_c9
    .catch Ljava/lang/RuntimeException; {:try_start_b1 .. :try_end_c9} :catch_ca
    .catch Ljava/lang/LinkageError; {:try_start_b1 .. :try_end_c9} :catch_ca

    goto :goto_cb

    .line 123
    :catch_ca
    move-exception v0

    :goto_cb
    nop

    .line 125
    :try_start_cc
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    .line 126
    iget v1, v0, Landroid/content/res/Configuration;->uiMode:I
    :try_end_d6
    .catch Ljava/lang/RuntimeException; {:try_start_cc .. :try_end_d6} :catch_120
    .catch Ljava/lang/LinkageError; {:try_start_cc .. :try_end_d6} :catch_120

    and-int/lit8 v1, v1, 0x30

    .line 127
    const/16 v2, 0x20

    const-string v3, "dark_mode"

    if-ne v1, v2, :cond_e3

    :try_start_de
    const-string v2, "on"

    invoke-interface {p1, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 128
    :cond_e3
    const/16 v2, 0x10

    if-ne v1, v2, :cond_ec

    const-string v1, "off"

    invoke-interface {p1, v3, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 129
    :cond_ec
    iget v1, v0, Landroid/content/res/Configuration;->fontScale:F

    invoke-static {v1}, Ljava/lang/Float;->toString(F)Ljava/lang/String;

    move-result-object v1

    .line 130
    iget v2, v0, Landroid/content/res/Configuration;->fontScale:F

    const/4 v3, 0x0

    cmpl-float v2, v2, v3

    if-lez v2, :cond_106

    const-string v2, "[0-4][.][0-9]{1,6}"

    invoke-virtual {v1, v2}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_106

    .line 131
    const-string v2, "font_scale"

    invoke-interface {p1, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 132
    :cond_106
    invoke-virtual {v0}, Landroid/content/res/Configuration;->getLocales()Landroid/os/LocaleList;

    move-result-object v0

    invoke-virtual {v0, v4}, Landroid/os/LocaleList;->get(I)Ljava/util/Locale;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v0

    .line 133
    const-string v1, "[a-z]{2,3}"

    invoke-virtual {v0, v1}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_121

    const-string v1, "language"

    invoke-interface {p1, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_11f
    .catch Ljava/lang/RuntimeException; {:try_start_de .. :try_end_11f} :catch_120
    .catch Ljava/lang/LinkageError; {:try_start_de .. :try_end_11f} :catch_120

    goto :goto_121

    .line 134
    :catch_120
    move-exception v0

    :cond_121
    :goto_121
    nop

    .line 136
    :try_start_122
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string v0, "navigation_mode"

    invoke-static {p0, v0, v5}, Landroid/provider/Settings$Secure;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result p0
    :try_end_12c
    .catch Ljava/lang/RuntimeException; {:try_start_122 .. :try_end_12c} :catch_144
    .catch Ljava/lang/LinkageError; {:try_start_122 .. :try_end_12c} :catch_144

    const-string v0, "navigation"

    packed-switch p0, :pswitch_data_148

    goto :goto_145

    .line 139
    :pswitch_132
    :try_start_132
    const-string p0, "gestures"

    invoke-interface {p1, v0, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_145

    .line 138
    :pswitch_138
    const-string p0, "two_button"

    invoke-interface {p1, v0, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_145

    .line 137
    :pswitch_13e
    const-string p0, "buttons"

    invoke-interface {p1, v0, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_143
    .catch Ljava/lang/RuntimeException; {:try_start_132 .. :try_end_143} :catch_144
    .catch Ljava/lang/LinkageError; {:try_start_132 .. :try_end_143} :catch_144

    goto :goto_145

    .line 142
    :catch_144
    move-exception v0

    :goto_145
    nop

    .line 143
    return-void

    nop

    :pswitch_data_148
    .packed-switch 0x0
        :pswitch_13e
        :pswitch_138
        :pswitch_132
    .end packed-switch
.end method

.method private static manager(Landroid/content/pm/PackageManager;)Ljava/lang/String;
    .registers 9

    .line 31
    nop

    .line 32
    sget-object v0, Lcom/samsung/android/settings/extended/ui/K4InstallFacts;->MANAGERS:[[Ljava/lang/String;

    array-length v1, v0

    const-string v2, "unknown"

    const/4 v3, 0x0

    move-object v5, v2

    move v4, v3

    :goto_9
    if-ge v4, v1, :cond_27

    aget-object v6, v0, v4

    .line 34
    :try_start_d
    aget-object v7, v6, v3

    invoke-virtual {p0, v7, v3}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v7

    if-nez v7, :cond_16

    goto :goto_24

    .line 35
    :cond_16
    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_1f

    const-string p0, "multiple"

    return-object p0

    .line 36
    :cond_1f
    const/4 v7, 0x1

    aget-object v5, v6, v7
    :try_end_22
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_d .. :try_end_22} :catch_23

    .line 39
    goto :goto_24

    .line 37
    :catch_23
    move-exception v6

    .line 32
    :goto_24
    add-int/lit8 v4, v4, 0x1

    goto :goto_9

    .line 41
    :cond_27
    return-object v5
.end method

.method static modules(Ljava/nio/file/Path;)Ljava/lang/String;
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 47
    const-class v0, Ljava/nio/file/attribute/BasicFileAttributes;

    sget-object v1, Ljava/nio/file/LinkOption;->NOFOLLOW_LINKS:Ljava/nio/file/LinkOption;

    filled-new-array {v1}, [Ljava/nio/file/LinkOption;

    move-result-object v1

    invoke-static {p0, v0, v1}, Ljava/nio/file/Files;->readAttributes(Ljava/nio/file/Path;Ljava/lang/Class;[Ljava/nio/file/LinkOption;)Ljava/nio/file/attribute/BasicFileAttributes;

    move-result-object v0

    .line 48
    invoke-interface {v0}, Ljava/nio/file/attribute/BasicFileAttributes;->isDirectory()Z

    move-result v0

    const-string v1, "unknown"

    if-nez v0, :cond_15

    return-object v1

    .line 49
    :cond_15
    nop

    .line 50
    invoke-static {p0}, Ljava/nio/file/Files;->newDirectoryStream(Ljava/nio/file/Path;)Ljava/nio/file/DirectoryStream;

    move-result-object p0

    .line 51
    :try_start_1a
    invoke-interface {p0}, Ljava/nio/file/DirectoryStream;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v2, 0x0

    move v3, v2

    :goto_20
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_95

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/nio/file/Path;
    :try_end_2c
    .catchall {:try_start_1a .. :try_end_2c} :catchall_9f

    .line 52
    add-int/lit8 v3, v3, 0x1

    const/16 v5, 0x400

    if-le v3, v5, :cond_38

    .line 66
    if-eqz p0, :cond_37

    invoke-interface {p0}, Ljava/nio/file/DirectoryStream;->close()V

    .line 52
    :cond_37
    return-object v1

    .line 53
    :cond_38
    :try_start_38
    invoke-interface {v4}, Ljava/nio/file/Path;->getFileName()Ljava/nio/file/Path;

    move-result-object v5

    invoke-interface {v5}, Ljava/nio/file/Path;->toString()Ljava/lang/String;

    move-result-object v5

    const-string v6, "."

    invoke-virtual {v5, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_49

    goto :goto_20

    .line 54
    :cond_49
    const-class v5, Ljava/nio/file/attribute/BasicFileAttributes;

    sget-object v6, Ljava/nio/file/LinkOption;->NOFOLLOW_LINKS:Ljava/nio/file/LinkOption;

    filled-new-array {v6}, [Ljava/nio/file/LinkOption;

    move-result-object v6

    invoke-static {v4, v5, v6}, Ljava/nio/file/Files;->readAttributes(Ljava/nio/file/Path;Ljava/lang/Class;[Ljava/nio/file/LinkOption;)Ljava/nio/file/attribute/BasicFileAttributes;

    move-result-object v5

    .line 56
    invoke-interface {v5}, Ljava/nio/file/attribute/BasicFileAttributes;->isSymbolicLink()Z

    move-result v6
    :try_end_59
    .catchall {:try_start_38 .. :try_end_59} :catchall_9f

    if-eqz v6, :cond_61

    .line 66
    if-eqz p0, :cond_60

    invoke-interface {p0}, Ljava/nio/file/DirectoryStream;->close()V

    .line 56
    :cond_60
    return-object v1

    .line 57
    :cond_61
    :try_start_61
    invoke-interface {v5}, Ljava/nio/file/attribute/BasicFileAttributes;->isDirectory()Z

    move-result v5
    :try_end_65
    .catchall {:try_start_61 .. :try_end_65} :catchall_9f

    if-nez v5, :cond_68

    goto :goto_20

    .line 59
    :cond_68
    :try_start_68
    const-string v5, "module.prop"

    invoke-interface {v4, v5}, Ljava/nio/file/Path;->resolve(Ljava/lang/String;)Ljava/nio/file/Path;

    move-result-object v4

    const-class v5, Ljava/nio/file/attribute/BasicFileAttributes;

    sget-object v6, Ljava/nio/file/LinkOption;->NOFOLLOW_LINKS:Ljava/nio/file/LinkOption;

    filled-new-array {v6}, [Ljava/nio/file/LinkOption;

    move-result-object v6

    invoke-static {v4, v5, v6}, Ljava/nio/file/Files;->readAttributes(Ljava/nio/file/Path;Ljava/lang/Class;[Ljava/nio/file/LinkOption;)Ljava/nio/file/attribute/BasicFileAttributes;

    move-result-object v4

    .line 60
    invoke-interface {v4}, Ljava/nio/file/attribute/BasicFileAttributes;->isRegularFile()Z

    move-result v4
    :try_end_7e
    .catch Ljava/nio/file/NoSuchFileException; {:try_start_68 .. :try_end_7e} :catch_93
    .catchall {:try_start_68 .. :try_end_7e} :catchall_9f

    if-nez v4, :cond_86

    .line 66
    if-eqz p0, :cond_85

    invoke-interface {p0}, Ljava/nio/file/DirectoryStream;->close()V

    .line 60
    :cond_85
    return-object v1

    .line 61
    :cond_86
    add-int/lit8 v2, v2, 0x1

    const/16 v4, 0x3e7

    if-le v2, v4, :cond_92

    .line 66
    if-eqz p0, :cond_91

    invoke-interface {p0}, Ljava/nio/file/DirectoryStream;->close()V

    .line 61
    :cond_91
    return-object v1

    .line 64
    :cond_92
    goto :goto_94

    .line 62
    :catch_93
    move-exception v4

    .line 65
    :goto_94
    goto :goto_20

    .line 66
    :cond_95
    if-eqz p0, :cond_9a

    invoke-interface {p0}, Ljava/nio/file/DirectoryStream;->close()V

    .line 67
    :cond_9a
    invoke-static {v2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 50
    :catchall_9f
    move-exception v0

    if-eqz p0, :cond_aa

    :try_start_a2
    invoke-interface {p0}, Ljava/nio/file/DirectoryStream;->close()V
    :try_end_a5
    .catchall {:try_start_a2 .. :try_end_a5} :catchall_a6

    goto :goto_aa

    :catchall_a6
    move-exception p0

    invoke-virtual {v0, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_aa
    :goto_aa
    throw v0
.end method

.method static previous(IILjava/lang/String;)Ljava/lang/String;
    .registers 5

    .line 73
    const-string v0, "unknown"

    const/4 v1, 0x1

    if-lt p0, v1, :cond_16

    sub-int/2addr p0, v1

    if-ne p1, p0, :cond_16

    if-nez p2, :cond_b

    goto :goto_16

    .line 74
    :cond_b
    const-string p0, "[0-9]{1,3}[.][0-9]{1,3}[.][0-9]{1,5}(-degoogled)?"

    invoke-virtual {p2, p0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_14

    .line 75
    goto :goto_15

    :cond_14
    move-object p2, v0

    .line 74
    :goto_15
    return-object p2

    .line 73
    :cond_16
    :goto_16
    return-object v0
.end method
