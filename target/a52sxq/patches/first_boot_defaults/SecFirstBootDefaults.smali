.class public final Lcom/samsung/android/server/util/SecFirstBootDefaults;
.super Ljava/lang/Object;
.source "SecFirstBootDefaults.java"


# static fields
.field private static final HOME_CLOCK_RELOAD:Ljava/lang/String; = "com.samsung.android.wallpaper.live.homeclock.action.RELOAD"

.field private static final LIST_MIGRATION:I = 0x4

.field private static final MARKER:Ljava/lang/String; = "persist.sys.setup_defaults_v1"

.field private static final NEW:Ljava/lang/String; = "sec_ext_"

.field static final PURE_BLACK:Ljava/lang/String; = "com.android.theme.surface.pureblack"

.field private static final RENAMED_A:[Ljava/lang/String;

.field private static final RENAMED_B:[Ljava/lang/String;

.field private static final RETRY:Ljava/io/File;

.field private static final RETRY_CLEANUP:Ljava/io/File;

.field private static final RETRY_NAMES:Ljava/io/File;

.field private static final TABLES:[Ljava/lang/String;

.field private static final TAG:Ljava/lang/String; = "SecFirstBootDefaults"

.field private static final TRANSPARENCY:Ljava/lang/String; = "accessibility_reduce_transparency"

.field private static final WALLPAPER_PACKAGE:Ljava/lang/String; = "com.samsung.android.wallpaper.live"

.field private static volatile capturedUsers:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 7

    .line 44
    const-string v5, "hide_dev"

    const-string v6, "hide_dev_list"

    const-string v0, "secure_ss"

    const-string v1, "ss_detection"

    const-string v2, "allow_downgrade"

    const-string v3, "allow_sdkbypass"

    const-string v4, "hma"

    filled-new-array/range {v0 .. v6}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/server/util/SecFirstBootDefaults;->RENAMED_A:[Ljava/lang/String;

    .line 49
    const-string v0, "home_clock_bundle"

    const-string v1, "home_clock_xf"

    const-string v2, "home_clock_item"

    const-string v3, "home_clock_item_rect"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/server/util/SecFirstBootDefaults;->RENAMED_B:[Ljava/lang/String;

    .line 52
    const-string v0, "secure"

    const-string v1, "global"

    const-string v2, "system"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/server/util/SecFirstBootDefaults;->TABLES:[Ljava/lang/String;

    .line 86
    new-instance v0, Ljava/io/File;

    const-string v1, "/data/system/setup_defaults_v1.pending"

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/samsung/android/server/util/SecFirstBootDefaults;->RETRY:Ljava/io/File;

    .line 112
    new-instance v0, Ljava/io/File;

    const-string v1, "/data/system/setup_defaults_v2.pending"

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/samsung/android/server/util/SecFirstBootDefaults;->RETRY_NAMES:Ljava/io/File;

    .line 113
    new-instance v0, Ljava/io/File;

    const-string v1, "/data/system/setup_defaults_v3.pending"

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/samsung/android/server/util/SecFirstBootDefaults;->RETRY_CLEANUP:Ljava/io/File;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 66
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static apply(Landroid/content/Context;)V
    .registers 11

    .line 131
    const-string v0, "persist.sys.setup_defaults_v1"

    const-string v1, "SecFirstBootDefaults"

    if-nez p0, :cond_7

    return-void

    .line 133
    :cond_7
    :try_start_7
    invoke-static {p0}, Lcom/samsung/android/server/util/SecManagerRepair;->start(Landroid/content/Context;)V

    .line 135
    invoke-static {p0}, Lcom/samsung/android/server/util/SecUserSettings;->start(Landroid/content/Context;)V

    .line 136
    invoke-static {}, Lcom/samsung/android/server/util/SecHmaMigration;->settleStamp()V

    .line 137
    const/4 v2, 0x0

    invoke-static {v0, v2}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v3

    .line 138
    sget-object v4, Lcom/samsung/android/server/util/SecFirstBootDefaults;->RETRY:Ljava/io/File;

    invoke-virtual {v4}, Ljava/io/File;->isFile()Z

    move-result v4

    .line 139
    const/4 v5, 0x1

    if-lt v3, v5, :cond_20

    if-eqz v4, :cond_5a

    .line 140
    :cond_20
    invoke-static {p0}, Lcom/samsung/android/server/util/SecFirstBootDefaults;->applyTransparency(Landroid/content/Context;)Z

    move-result v6

    if-eqz v6, :cond_3d

    .line 141
    if-ge v3, v5, :cond_2d

    const-string v6, "1"

    invoke-static {v0, v6}, Landroid/os/SystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 142
    :cond_2d
    if-eqz v4, :cond_5a

    sget-object v4, Lcom/samsung/android/server/util/SecFirstBootDefaults;->RETRY:Ljava/io/File;

    invoke-virtual {v4}, Ljava/io/File;->delete()Z

    move-result v4

    if-nez v4, :cond_5a

    const-string v4, "defaults v1 retry flag not cleared"

    invoke-static {v1, v4}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_5a

    .line 144
    :cond_3d
    const-string v6, "defaults v1 incomplete, will retry next boot"

    invoke-static {v1, v6}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 146
    if-nez v4, :cond_5a

    sget-object v4, Lcom/samsung/android/server/util/SecFirstBootDefaults;->RETRY:Ljava/io/File;

    invoke-virtual {v4}, Ljava/io/File;->createNewFile()Z

    move-result v4

    if-nez v4, :cond_5a

    sget-object v4, Lcom/samsung/android/server/util/SecFirstBootDefaults;->RETRY:Ljava/io/File;

    invoke-virtual {v4}, Ljava/io/File;->isFile()Z

    move-result v4

    if-nez v4, :cond_5a

    .line 147
    const-string p0, "defaults v1 retry flag unavailable"

    invoke-static {v1, p0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 148
    return-void

    .line 152
    :cond_5a
    :goto_5a
    nop

    .line 153
    const/4 v4, 0x4

    const/4 v6, 0x2

    if-lt v3, v6, :cond_6a

    sget-object v7, Lcom/samsung/android/server/util/SecFirstBootDefaults;->RETRY_NAMES:Ljava/io/File;

    invoke-virtual {v7}, Ljava/io/File;->isFile()Z

    move-result v7
    :try_end_65
    .catchall {:try_start_7 .. :try_end_65} :catchall_e4

    if-eqz v7, :cond_68

    goto :goto_6a

    :cond_68
    move v8, v5

    goto :goto_94

    .line 154
    :cond_6a
    :goto_6a
    nop

    .line 156
    :try_start_6b
    invoke-static {p0}, Lcom/samsung/android/server/util/SecFirstBootDefaults;->migrateNames(Landroid/content/Context;)Z

    move-result v7
    :try_end_6f
    .catch Ljava/lang/RuntimeException; {:try_start_6b .. :try_end_6f} :catch_70
    .catchall {:try_start_6b .. :try_end_6f} :catchall_e4

    .line 159
    goto :goto_77

    .line 157
    :catch_70
    move-exception v7

    .line 158
    :try_start_71
    const-string v8, "defaults v2 names unavailable"

    invoke-static {v1, v8, v7}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_76
    .catchall {:try_start_71 .. :try_end_76} :catchall_e4

    move v7, v2

    .line 161
    :goto_77
    if-ge v3, v4, :cond_87

    .line 163
    :try_start_79
    invoke-static {p0}, Lcom/samsung/android/server/util/SecFirstBootDefaults;->migrateListNames(Landroid/content/Context;)Z

    move-result v8
    :try_end_7d
    .catch Ljava/lang/RuntimeException; {:try_start_79 .. :try_end_7d} :catch_7e
    .catchall {:try_start_79 .. :try_end_7d} :catchall_e4

    .line 167
    goto :goto_88

    .line 164
    :catch_7e
    move-exception v8

    .line 165
    nop

    .line 166
    :try_start_80
    const-string v9, "defaults v2 list unavailable"

    invoke-static {v1, v9, v8}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    move v8, v2

    goto :goto_88

    .line 161
    :cond_87
    move v8, v5

    .line 169
    :goto_88
    sget-object v9, Lcom/samsung/android/server/util/SecFirstBootDefaults;->RETRY_NAMES:Ljava/io/File;

    if-eqz v7, :cond_90

    if-eqz v8, :cond_90

    move v7, v5

    goto :goto_91

    :cond_90
    move v7, v2

    :goto_91
    invoke-static {v3, v6, v9, v7}, Lcom/samsung/android/server/util/SecFirstBootDefaults;->record(IILjava/io/File;Z)V

    .line 171
    :goto_94
    const/4 v6, 0x3

    if-lt v3, v6, :cond_9f

    sget-object v7, Lcom/samsung/android/server/util/SecFirstBootDefaults;->RETRY_CLEANUP:Ljava/io/File;

    invoke-virtual {v7}, Ljava/io/File;->isFile()Z

    move-result v7
    :try_end_9d
    .catchall {:try_start_80 .. :try_end_9d} :catchall_e4

    if-eqz v7, :cond_b1

    .line 172
    :cond_9f
    nop

    .line 174
    :try_start_a0
    invoke-static {p0}, Lcom/samsung/android/server/util/SecFirstBootDefaults;->removeImportedKeybox(Landroid/content/Context;)Z

    move-result v7
    :try_end_a4
    .catch Ljava/lang/RuntimeException; {:try_start_a0 .. :try_end_a4} :catch_a5
    .catchall {:try_start_a0 .. :try_end_a4} :catchall_e4

    .line 177
    goto :goto_ac

    .line 175
    :catch_a5
    move-exception v7

    .line 176
    :try_start_a6
    const-string v9, "defaults v3 unavailable"

    invoke-static {v1, v9, v7}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    move v7, v2

    .line 178
    :goto_ac
    sget-object v9, Lcom/samsung/android/server/util/SecFirstBootDefaults;->RETRY_CLEANUP:Ljava/io/File;

    invoke-static {v3, v6, v9, v7}, Lcom/samsung/android/server/util/SecFirstBootDefaults;->record(IILjava/io/File;Z)V

    .line 180
    :cond_b1
    if-ge v3, v4, :cond_e3

    .line 182
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    .line 183
    invoke-static {}, Lcom/samsung/android/server/util/SecFirstBootDefaults;->userIds()[I

    move-result-object v3

    .line 185
    if-eqz v8, :cond_c7

    const-string v4, "com.resukisu.resukisu"

    invoke-static {p0, v3, v4}, Lcom/samsung/android/server/util/SecHmaMigration;->moveHmaList(Landroid/content/ContentResolver;[ILjava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_c7

    move v4, v5

    goto :goto_c8

    :cond_c7
    move v4, v2

    .line 186
    :goto_c8
    invoke-static {p0, v3}, Lcom/samsung/android/server/util/SecHmaMigration;->removeKeyboxKeys(Landroid/content/ContentResolver;[I)Z

    move-result p0

    if-eqz p0, :cond_d1

    if-eqz v4, :cond_d1

    move v2, v5

    .line 187
    :cond_d1
    if-eqz v2, :cond_de

    .line 188
    const-string p0, "defaults v4 applied: Hide-my-applist list moved to hma_config_prop, keybox keys wiped"

    invoke-static {v1, p0}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 189
    const-string p0, "4"

    invoke-static {v0, p0}, Landroid/os/SystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_e3

    .line 191
    :cond_de
    const-string p0, "defaults v4 incomplete, will retry next boot"

    invoke-static {v1, p0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_e3
    .catchall {:try_start_a6 .. :try_end_e3} :catchall_e4

    .line 196
    :cond_e3
    :goto_e3
    goto :goto_ea

    .line 194
    :catchall_e4
    move-exception p0

    .line 195
    const-string v0, "defaults not applied"

    invoke-static {v1, v0, p0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 197
    :goto_ea
    return-void
.end method

.method private static applyTransparency(Landroid/content/Context;)Z
    .registers 5

    .line 99
    const-string v0, "SecFirstBootDefaults"

    const/4 v1, 0x0

    :try_start_3
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    .line 101
    invoke-static {p0}, Lcom/samsung/android/server/util/SecFirstBootDefaults;->transparency(Landroid/content/ContentResolver;)Ljava/lang/Object;

    move-result-object v2

    const/4 v3, 0x1

    if-eqz v2, :cond_f

    return v3

    .line 102
    :cond_f
    const-string v2, "accessibility_reduce_transparency"

    invoke-static {p0, v2, v3}, Landroid/provider/Settings$Global;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    move-result v2

    if-nez v2, :cond_18

    return v1

    .line 103
    :cond_18
    const-string v2, "1"

    invoke-static {p0}, Lcom/samsung/android/server/util/SecFirstBootDefaults;->transparency(Landroid/content/ContentResolver;)Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_25

    return v1

    .line 104
    :cond_25
    const-string p0, "defaults v1 applied: Reduce transparency and blur on"

    invoke-static {v0, p0}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2a
    .catch Ljava/lang/RuntimeException; {:try_start_3 .. :try_end_2a} :catch_2b

    .line 105
    return v3

    .line 106
    :catch_2b
    move-exception p0

    .line 107
    const-string v2, "Reduce transparency setting unavailable"

    invoke-static {v0, v2, p0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 108
    return v1
.end method

.method public static captureLegacyOverlayState()V
    .registers 9

    .line 355
    const-string v0, "SecFirstBootDefaults"

    :try_start_2
    const-string v1, "persist.sys.setup_defaults_v1"

    const/4 v2, 0x0

    invoke-static {v1, v2}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v1

    const/4 v2, 0x2

    if-lt v1, v2, :cond_15

    sget-object v1, Lcom/samsung/android/server/util/SecFirstBootDefaults;->RETRY_NAMES:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result v1

    if-nez v1, :cond_15

    return-void

    .line 356
    :cond_15
    new-instance v1, Ljava/io/File;

    const-string v3, "/data/system/overlays.xml"

    invoke-direct {v1, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 357
    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result v3

    if-nez v3, :cond_23

    return-void

    .line 358
    :cond_23
    invoke-static {}, Lcom/samsung/android/server/util/SecFirstBootDefaults;->oldPureBlack()Ljava/lang/String;

    move-result-object v3

    .line 359
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 360
    new-instance v5, Ljava/io/FileInputStream;

    invoke-direct {v5, v1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_31
    .catchall {:try_start_2 .. :try_end_31} :catchall_d8

    .line 361
    :try_start_31
    const-string v1, "android.util.Xml"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const-string v6, "resolvePullParser"

    const-class v7, Ljava/io/InputStream;

    filled-new-array {v7}, [Ljava/lang/Class;

    move-result-object v7

    .line 362
    invoke-virtual {v1, v6, v7}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    filled-new-array {v5}, [Ljava/lang/Object;

    move-result-object v6

    const/4 v7, 0x0

    invoke-virtual {v1, v7, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/xmlpull/v1/XmlPullParser;

    .line 363
    :cond_4e
    :goto_4e
    invoke-interface {v1}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v6

    const/4 v8, 0x1

    if-eq v6, v8, :cond_94

    .line 364
    if-ne v6, v2, :cond_4e

    const-string v6, "item"

    invoke-interface {v1}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v6, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_64

    goto :goto_4e

    .line 365
    :cond_64
    const-string v6, "packageName"

    invoke-interface {v1, v7, v6}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_71

    goto :goto_4e

    .line 366
    :cond_71
    const-string v6, "true"

    const-string v8, "isEnabled"

    invoke-interface {v1, v7, v8}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v6, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6
    :try_end_7d
    .catchall {:try_start_31 .. :try_end_7d} :catchall_ce

    if-nez v6, :cond_80

    goto :goto_4e

    .line 368
    :cond_80
    :try_start_80
    const-string v6, "userId"

    invoke-interface {v1, v7, v6}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v4, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_91
    .catch Ljava/lang/NumberFormatException; {:try_start_80 .. :try_end_91} :catch_92
    .catchall {:try_start_80 .. :try_end_91} :catchall_ce

    .line 371
    goto :goto_4e

    .line 369
    :catch_92
    move-exception v6

    goto :goto_4e

    .line 373
    :cond_94
    :try_start_94
    invoke-virtual {v5}, Ljava/io/InputStream;->close()V

    .line 374
    sput-object v4, Lcom/samsung/android/server/util/SecFirstBootDefaults;->capturedUsers:Ljava/util/List;

    .line 375
    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_9d
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_cd

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2
    :try_end_ad
    .catchall {:try_start_94 .. :try_end_ad} :catchall_d8

    .line 377
    :try_start_ad
    invoke-static {v2}, Lcom/samsung/android/server/util/SecFirstBootDefaults;->overlayRequest(I)Ljava/io/File;

    move-result-object v3

    invoke-virtual {v3}, Ljava/io/File;->createNewFile()Z
    :try_end_b4
    .catch Ljava/io/IOException; {:try_start_ad .. :try_end_b4} :catch_b5
    .catchall {:try_start_ad .. :try_end_b4} :catchall_d8

    .line 380
    goto :goto_cc

    .line 378
    :catch_b5
    move-exception v3

    .line 379
    :try_start_b6
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "overlay request not saved for user "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2, v3}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_cc
    .catchall {:try_start_b6 .. :try_end_cc} :catchall_d8

    .line 381
    :goto_cc
    goto :goto_9d

    .line 384
    :cond_cd
    goto :goto_de

    .line 360
    :catchall_ce
    move-exception v1

    :try_start_cf
    invoke-virtual {v5}, Ljava/io/InputStream;->close()V
    :try_end_d2
    .catchall {:try_start_cf .. :try_end_d2} :catchall_d3

    goto :goto_d7

    :catchall_d3
    move-exception v2

    :try_start_d4
    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_d7
    throw v1
    :try_end_d8
    .catchall {:try_start_d4 .. :try_end_d8} :catchall_d8

    .line 382
    :catchall_d8
    move-exception v1

    .line 383
    const-string v2, "overlay state not read"

    invoke-static {v0, v2, v1}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 385
    :goto_de
    return-void
.end method

.method private static varargs chars([C)Ljava/lang/String;
    .registers 2

    .line 69
    new-instance v0, Ljava/lang/String;

    invoke-direct {v0, p0}, Ljava/lang/String;-><init>([C)V

    return-object v0
.end method

.method private static delete(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;I)V
    .registers 6

    .line 242
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "DELETE_"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p3}, Lcom/samsung/android/server/util/SecFirstBootDefaults;->user(I)Landroid/os/Bundle;

    move-result-object p3

    const-string v0, "settings"

    invoke-virtual {p0, v0, p1, p2, p3}, Landroid/content/ContentResolver;->call(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;

    .line 243
    return-void
.end method

.method private static enablePureBlack(Landroid/content/Context;)I
    .registers 16

    .line 388
    const-string v0, "SecFirstBootDefaults"

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 389
    sget-object v2, Lcom/samsung/android/server/util/SecFirstBootDefaults;->capturedUsers:Ljava/util/List;

    .line 390
    const/4 v3, 0x0

    sput-object v3, Lcom/samsung/android/server/util/SecFirstBootDefaults;->capturedUsers:Ljava/util/List;

    .line 391
    invoke-static {}, Lcom/samsung/android/server/util/SecFirstBootDefaults;->userIds()[I

    move-result-object v3

    array-length v4, v3

    const/4 v5, 0x0

    move v6, v5

    :goto_13
    if-ge v6, v4, :cond_37

    aget v7, v3, v6

    .line 392
    invoke-static {v7}, Lcom/samsung/android/server/util/SecFirstBootDefaults;->overlayRequest(I)Ljava/io/File;

    move-result-object v8

    invoke-virtual {v8}, Ljava/io/File;->isFile()Z

    move-result v8

    if-nez v8, :cond_2d

    if-eqz v2, :cond_34

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-interface {v2, v8}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_34

    :cond_2d
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-interface {v1, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 391
    :cond_34
    add-int/lit8 v6, v6, 0x1

    goto :goto_13

    .line 394
    :cond_37
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_3e

    return v5

    .line 395
    :cond_3e
    nop

    .line 397
    :try_start_3f
    const-string v2, "overlay"

    invoke-virtual {p0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 398
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v3, "setEnabled"

    const-class v4, Ljava/lang/String;

    sget-object v6, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const-class v7, Landroid/os/UserHandle;

    filled-new-array {v4, v6, v7}, [Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    .line 400
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3
    :try_end_5d
    .catchall {:try_start_3f .. :try_end_5d} :catchall_11a

    move v4, v5

    :goto_5e
    :try_start_5e
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_116

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Integer;

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6
    :try_end_6e
    .catchall {:try_start_5e .. :try_end_6e} :catchall_117

    .line 402
    :try_start_6e
    invoke-static {v6}, Lcom/samsung/android/server/util/SecFirstBootDefaults;->overlayRequest(I)Ljava/io/File;

    move-result-object v7

    .line 405
    nop

    .line 406
    invoke-virtual {v7}, Ljava/io/File;->length()J

    move-result-wide v8

    const-wide/16 v10, 0x1

    cmp-long v8, v8, v10

    const/4 v9, 0x1

    if-nez v8, :cond_9a

    .line 407
    new-instance v8, Ljava/io/FileInputStream;

    invoke-direct {v8, v7}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_83
    .catchall {:try_start_6e .. :try_end_83} :catchall_fd

    .line 408
    :try_start_83
    invoke-virtual {v8}, Ljava/io/InputStream;->read()I

    move-result v12
    :try_end_87
    .catchall {:try_start_83 .. :try_end_87} :catchall_90

    if-ne v12, v9, :cond_8b

    move v12, v9

    goto :goto_8c

    :cond_8b
    move v12, v5

    .line 409
    :goto_8c
    :try_start_8c
    invoke-virtual {v8}, Ljava/io/InputStream;->close()V
    :try_end_8f
    .catchall {:try_start_8c .. :try_end_8f} :catchall_fd

    goto :goto_9b

    .line 407
    :catchall_90
    move-exception v7

    :try_start_91
    invoke-virtual {v8}, Ljava/io/InputStream;->close()V
    :try_end_94
    .catchall {:try_start_91 .. :try_end_94} :catchall_95

    goto :goto_99

    :catchall_95
    move-exception v8

    :try_start_96
    invoke-virtual {v7, v8}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_99
    throw v7

    .line 406
    :cond_9a
    move v12, v5

    .line 411
    :goto_9b
    if-nez v12, :cond_b2

    .line 412
    const-string v8, "com.android.theme.surface.pureblack"

    invoke-static {v9}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v13

    const v14, 0x186a0

    mul-int/2addr v14, v6

    invoke-static {v14}, Landroid/os/UserHandle;->getUserHandleForUid(I)Landroid/os/UserHandle;

    move-result-object v14

    filled-new-array {v8, v13, v14}, [Ljava/lang/Object;

    move-result-object v8

    invoke-virtual {v2, p0, v8}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 414
    :cond_b2
    invoke-virtual {v7}, Ljava/io/File;->exists()Z

    move-result v8

    if-eqz v8, :cond_fa

    invoke-virtual {v7}, Ljava/io/File;->delete()Z

    move-result v8

    if-eqz v8, :cond_bf

    goto :goto_fa

    .line 417
    :cond_bf
    if-nez v12, :cond_e3

    .line 418
    new-instance v8, Ljava/io/RandomAccessFile;

    const-string v12, "rw"

    invoke-direct {v8, v7, v12}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V
    :try_end_c8
    .catchall {:try_start_96 .. :try_end_c8} :catchall_fd

    .line 419
    :try_start_c8
    invoke-virtual {v8, v9}, Ljava/io/RandomAccessFile;->write(I)V

    .line 420
    invoke-virtual {v8, v10, v11}, Ljava/io/RandomAccessFile;->setLength(J)V

    .line 421
    invoke-virtual {v8}, Ljava/io/RandomAccessFile;->getFD()Ljava/io/FileDescriptor;

    move-result-object v7

    invoke-virtual {v7}, Ljava/io/FileDescriptor;->sync()V
    :try_end_d5
    .catchall {:try_start_c8 .. :try_end_d5} :catchall_d9

    .line 422
    :try_start_d5
    invoke-virtual {v8}, Ljava/io/RandomAccessFile;->close()V
    :try_end_d8
    .catchall {:try_start_d5 .. :try_end_d8} :catchall_fd

    goto :goto_e3

    .line 418
    :catchall_d9
    move-exception v7

    :try_start_da
    invoke-virtual {v8}, Ljava/io/RandomAccessFile;->close()V
    :try_end_dd
    .catchall {:try_start_da .. :try_end_dd} :catchall_de

    goto :goto_e2

    :catchall_de
    move-exception v8

    :try_start_df
    invoke-virtual {v7, v8}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_e2
    throw v7

    .line 424
    :cond_e3
    :goto_e3
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "overlay request not cleared for user "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v0, v7}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_f9
    .catchall {:try_start_df .. :try_end_f9} :catchall_fd

    goto :goto_fc

    .line 415
    :cond_fa
    :goto_fa
    add-int/lit8 v4, v4, 0x1

    .line 428
    :goto_fc
    goto :goto_114

    .line 426
    :catchall_fd
    move-exception v7

    .line 427
    :try_start_fe
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "pure black overlay not enabled for user "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v0, v6, v7}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_114
    .catchall {:try_start_fe .. :try_end_114} :catchall_117

    .line 429
    :goto_114
    goto/16 :goto_5e

    .line 432
    :cond_116
    goto :goto_121

    .line 430
    :catchall_117
    move-exception p0

    move v5, v4

    goto :goto_11b

    :catchall_11a
    move-exception p0

    .line 431
    :goto_11b
    const-string v2, "pure black overlay not enabled"

    invoke-static {v0, v2, p0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    move v4, v5

    .line 433
    :goto_121
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result p0

    if-ne v4, p0, :cond_128

    goto :goto_129

    :cond_128
    const/4 v4, -0x1

    :goto_129
    return v4
.end method

.method static get(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;
    .registers 6

    .line 230
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "GET_"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p3}, Lcom/samsung/android/server/util/SecFirstBootDefaults;->user(I)Landroid/os/Bundle;

    move-result-object p3

    const-string v0, "settings"

    invoke-virtual {p0, v0, p1, p2, p3}, Landroid/content/ContentResolver;->call(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;

    move-result-object p0

    .line 231
    if-eqz p0, :cond_2e

    const-string p1, "value"

    invoke-virtual {p0, p1}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_2e

    .line 232
    invoke-virtual {p0, p1}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0

    .line 231
    :cond_2e
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Missing setting reply"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static migrateListNames(Landroid/content/Context;)Z
    .registers 13

    .line 261
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    .line 262
    nop

    .line 263
    invoke-static {}, Lcom/samsung/android/server/util/SecFirstBootDefaults;->userIds()[I

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x1

    const/4 v3, 0x0

    move v4, v3

    :goto_d
    if-ge v4, v1, :cond_72

    aget v5, v0, v4

    .line 264
    sget-object v6, Lcom/samsung/android/server/util/SecFirstBootDefaults;->TABLES:[Ljava/lang/String;

    array-length v7, v6

    move v8, v3

    :goto_15
    if-ge v8, v7, :cond_6f

    aget-object v9, v6, v8

    .line 265
    const-string v10, "global"

    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_24

    if-eqz v5, :cond_24

    goto :goto_6c

    .line 267
    :cond_24
    :try_start_24
    invoke-static {}, Lcom/samsung/android/server/util/SecFirstBootDefaults;->oldPrefixA()Ljava/lang/String;

    move-result-object v10

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, "hma_list"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    const-string v11, "sec_ext_hma_list"

    invoke-static {p0, v9, v10, v11, v5}, Lcom/samsung/android/server/util/SecFirstBootDefaults;->move(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Z
    :try_end_40
    .catch Ljava/lang/RuntimeException; {:try_start_24 .. :try_end_40} :catch_41

    .line 271
    goto :goto_6c

    .line 268
    :catch_41
    move-exception v2

    .line 269
    nop

    .line 270
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "list (user "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, ", "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, ") not moved"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    const-string v10, "SecFirstBootDefaults"

    invoke-static {v10, v9, v2}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    move v2, v3

    .line 264
    :goto_6c
    add-int/lit8 v8, v8, 0x1

    goto :goto_15

    .line 263
    :cond_6f
    add-int/lit8 v4, v4, 0x1

    goto :goto_d

    .line 274
    :cond_72
    return v2
.end method

.method private static migrateNames(Landroid/content/Context;)Z
    .registers 27

    .line 278
    nop

    .line 279
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    .line 280
    nop

    .line 281
    nop

    .line 282
    invoke-static {}, Lcom/samsung/android/server/util/SecFirstBootDefaults;->userIds()[I

    move-result-object v2

    array-length v3, v2

    const/4 v0, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x1

    const/4 v8, 0x0

    :goto_10
    const-string v9, "SecFirstBootDefaults"

    if-ge v6, v3, :cond_16f

    aget v10, v2, v6

    .line 283
    sget-object v11, Lcom/samsung/android/server/util/SecFirstBootDefaults;->TABLES:[Ljava/lang/String;

    array-length v12, v11

    move v13, v7

    move v7, v0

    move v0, v13

    const/4 v13, 0x0

    :goto_1d
    if-ge v13, v12, :cond_15c

    aget-object v14, v11, v13

    .line 285
    const-string v15, "global"

    invoke-virtual {v14, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v15

    if-eqz v15, :cond_37

    if-eqz v10, :cond_37

    move-object/from16 v18, v2

    move/from16 v19, v3

    move/from16 v20, v6

    const/16 v16, 0x1

    const/16 v17, 0x0

    goto/16 :goto_152

    .line 286
    :cond_37
    sget-object v15, Lcom/samsung/android/server/util/SecFirstBootDefaults;->RENAMED_A:[Ljava/lang/String;

    const/16 v16, 0x1

    array-length v4, v15

    const/4 v5, 0x0

    const/16 v17, 0x0

    :goto_3f
    move-object/from16 v18, v2

    const-string v2, "sec_ext_"

    move/from16 v19, v3

    const-string v3, ") not moved"

    move/from16 v20, v6

    const-string v6, ", "

    move/from16 v21, v7

    const-string v7, " (user "

    move/from16 v22, v8

    const-string v8, "setting sec_ext_"

    if-ge v5, v4, :cond_d1

    move/from16 v23, v4

    aget-object v4, v15, v5

    .line 288
    move/from16 v24, v0

    :try_start_5b
    invoke-static {}, Lcom/samsung/android/server/util/SecFirstBootDefaults;->oldPrefixA()Ljava/lang/String;

    move-result-object v0
    :try_end_5f
    .catch Ljava/lang/RuntimeException; {:try_start_5b .. :try_end_5f} :catch_93

    move/from16 v25, v5

    :try_start_61
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v14, v0, v2, v10}, Lcom/samsung/android/server/util/SecFirstBootDefaults;->move(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Z

    move-result v0
    :try_end_87
    .catch Ljava/lang/RuntimeException; {:try_start_61 .. :try_end_87} :catch_91

    if-eqz v0, :cond_8c

    add-int/lit8 v8, v22, 0x1

    goto :goto_8e

    :cond_8c
    move/from16 v8, v22

    .line 292
    :goto_8e
    move/from16 v0, v24

    goto :goto_c3

    .line 289
    :catch_91
    move-exception v0

    goto :goto_96

    :catch_93
    move-exception v0

    move/from16 v25, v5

    .line 290
    :goto_96
    nop

    .line 291
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v9, v2, v0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    move/from16 v0, v17

    move/from16 v8, v22

    .line 286
    :goto_c3
    add-int/lit8 v5, v25, 0x1

    move-object/from16 v2, v18

    move/from16 v3, v19

    move/from16 v6, v20

    move/from16 v7, v21

    move/from16 v4, v23

    goto/16 :goto_3f

    .line 294
    :cond_d1
    move/from16 v24, v0

    sget-object v4, Lcom/samsung/android/server/util/SecFirstBootDefaults;->RENAMED_B:[Ljava/lang/String;

    array-length v5, v4

    move/from16 v15, v17

    :goto_d8
    if-ge v15, v5, :cond_14c

    move-object/from16 v23, v4

    aget-object v4, v23, v15

    .line 296
    move/from16 v24, v0

    :try_start_e0
    invoke-static {}, Lcom/samsung/android/server/util/SecFirstBootDefaults;->oldPrefixB()Ljava/lang/String;

    move-result-object v0
    :try_end_e4
    .catch Ljava/lang/RuntimeException; {:try_start_e0 .. :try_end_e4} :catch_117

    move/from16 v25, v5

    :try_start_e6
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v1, v14, v0, v5, v10}, Lcom/samsung/android/server/util/SecFirstBootDefaults;->move(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Z

    move-result v0
    :try_end_10c
    .catch Ljava/lang/RuntimeException; {:try_start_e6 .. :try_end_10c} :catch_115

    if-eqz v0, :cond_112

    .line 297
    add-int/lit8 v22, v22, 0x1

    .line 298
    move/from16 v21, v16

    .line 303
    :cond_112
    move/from16 v0, v24

    goto :goto_145

    .line 300
    :catch_115
    move-exception v0

    goto :goto_11a

    :catch_117
    move-exception v0

    move/from16 v25, v5

    .line 301
    :goto_11a
    nop

    .line 302
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v9, v4, v0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    move/from16 v0, v17

    .line 294
    :goto_145
    add-int/lit8 v15, v15, 0x1

    move-object/from16 v4, v23

    move/from16 v5, v25

    goto :goto_d8

    :cond_14c
    move/from16 v24, v0

    move/from16 v7, v21

    move/from16 v8, v22

    .line 283
    :goto_152
    add-int/lit8 v13, v13, 0x1

    move-object/from16 v2, v18

    move/from16 v3, v19

    move/from16 v6, v20

    goto/16 :goto_1d

    .line 282
    :cond_15c
    move-object/from16 v18, v2

    move/from16 v19, v3

    move/from16 v20, v6

    move/from16 v21, v7

    const/16 v16, 0x1

    const/16 v17, 0x0

    add-int/lit8 v6, v20, 0x1

    move v7, v0

    move/from16 v0, v21

    goto/16 :goto_10

    .line 307
    :cond_16f
    const/16 v16, 0x1

    const/16 v17, 0x0

    if-eqz v0, :cond_199

    .line 310
    :try_start_175
    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.samsung.android.wallpaper.live.homeclock.action.RELOAD"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v1, "com.samsung.android.wallpaper.live"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    .line 311
    const/high16 v1, 0x10000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object v0
    :try_end_188
    .catch Ljava/lang/RuntimeException; {:try_start_175 .. :try_end_188} :catch_190

    .line 310
    move-object/from16 v1, p0

    :try_start_18a
    invoke-virtual {v1, v0}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V
    :try_end_18d
    .catch Ljava/lang/RuntimeException; {:try_start_18a .. :try_end_18d} :catch_18e

    .line 314
    goto :goto_19b

    .line 312
    :catch_18e
    move-exception v0

    goto :goto_193

    :catch_190
    move-exception v0

    move-object/from16 v1, p0

    .line 313
    :goto_193
    const-string v2, "home clock reload not sent"

    invoke-static {v9, v2, v0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_19b

    .line 307
    :cond_199
    move-object/from16 v1, p0

    .line 316
    :goto_19b
    invoke-static {v1}, Lcom/samsung/android/server/util/SecFirstBootDefaults;->enablePureBlack(Landroid/content/Context;)I

    move-result v0

    .line 317
    if-eqz v7, :cond_1cb

    if-gez v0, :cond_1a4

    goto :goto_1cb

    .line 318
    :cond_1a4
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "defaults v2 names: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " renamed setting(s) moved, pure black overlay re-enabled for "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " user(s)"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v9, v0}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 320
    return v16

    .line 317
    :cond_1cb
    :goto_1cb
    return v17
.end method

.method private static move(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Z
    .registers 7

    .line 247
    invoke-static {p0, p1, p2, p4}, Lcom/samsung/android/server/util/SecFirstBootDefaults;->get(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    .line 248
    if-nez v0, :cond_8

    const/4 p0, 0x0

    return p0

    .line 249
    :cond_8
    invoke-static {p0, p1, p3, p4}, Lcom/samsung/android/server/util/SecFirstBootDefaults;->get(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_24

    .line 250
    invoke-static {p0, p1, p3, v0, p4}, Lcom/samsung/android/server/util/SecFirstBootDefaults;->put(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 251
    invoke-static {p0, p1, p3, p4}, Lcom/samsung/android/server/util/SecFirstBootDefaults;->get(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {v0, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_1c

    goto :goto_24

    :cond_1c
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Copy not confirmed"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 253
    :cond_24
    :goto_24
    invoke-static {p0, p1, p2, p4}, Lcom/samsung/android/server/util/SecFirstBootDefaults;->delete(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;I)V

    .line 254
    invoke-static {p0, p1, p2, p4}, Lcom/samsung/android/server/util/SecFirstBootDefaults;->get(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_2f

    .line 255
    const/4 p0, 0x1

    return p0

    .line 254
    :cond_2f
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Retirement incomplete"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static oldPrefixA()Ljava/lang/String;
    .registers 1

    .line 73
    const/4 v0, 0x6

    new-array v0, v0, [C

    fill-array-data v0, :array_c

    invoke-static {v0}, Lcom/samsung/android/server/util/SecFirstBootDefaults;->chars([C)Ljava/lang/String;

    move-result-object v0

    return-object v0

    nop

    :array_c
    .array-data 2
        0x75s
        0x6es
        0x69s
        0x63s
        0x61s
        0x5fs
    .end array-data
.end method

.method private static oldPrefixB()Ljava/lang/String;
    .registers 1

    .line 77
    const/4 v0, 0x3

    new-array v0, v0, [C

    fill-array-data v0, :array_c

    invoke-static {v0}, Lcom/samsung/android/server/util/SecFirstBootDefaults;->chars([C)Ljava/lang/String;

    move-result-object v0

    return-object v0

    nop

    :array_c
    .array-data 2
        0x6bs
        0x34s
        0x5fs
    .end array-data
.end method

.method static oldPureBlack()Ljava/lang/String;
    .registers 3

    .line 81
    const/4 v0, 0x2

    new-array v0, v0, [C

    fill-array-data v0, :array_24

    invoke-static {v0}, Lcom/samsung/android/server/util/SecFirstBootDefaults;->chars([C)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "com."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ".overlay.pureblack"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :array_24
    .array-data 2
        0x6bs
        0x34s
    .end array-data
.end method

.method private static overlayRequest(I)Ljava/io/File;
    .registers 4

    .line 63
    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "/data/system/users/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, "/setup_defaults_v2.pending"

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method static put(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    .registers 6

    .line 236
    invoke-static {p4}, Lcom/samsung/android/server/util/SecFirstBootDefaults;->user(I)Landroid/os/Bundle;

    move-result-object p4

    .line 237
    const-string v0, "value"

    invoke-virtual {p4, v0, p3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 238
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "PUT_"

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p3, "settings"

    invoke-virtual {p0, p3, p1, p2, p4}, Landroid/content/ContentResolver;->call(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;

    .line 239
    return-void
.end method

.method private static record(IILjava/io/File;Z)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 118
    const-string v0, "SecFirstBootDefaults"

    const-string v1, "defaults v"

    if-eqz p3, :cond_38

    .line 119
    if-ge p0, p1, :cond_11

    const-string p0, "persist.sys.setup_defaults_v1"

    invoke-static {p1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p3

    invoke-static {p0, p3}, Landroid/os/SystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 120
    :cond_11
    invoke-virtual {p2}, Ljava/io/File;->isFile()Z

    move-result p0

    if-eqz p0, :cond_82

    invoke-virtual {p2}, Ljava/io/File;->delete()Z

    move-result p0

    if-nez p0, :cond_82

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " retry flag not cleared"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_82

    .line 122
    :cond_38
    invoke-virtual {p2}, Ljava/io/File;->isFile()Z

    move-result p0

    if-nez p0, :cond_68

    invoke-virtual {p2}, Ljava/io/File;->createNewFile()Z

    move-result p0

    if-nez p0, :cond_68

    invoke-virtual {p2}, Ljava/io/File;->isFile()Z

    move-result p0

    if-eqz p0, :cond_4b

    goto :goto_68

    .line 123
    :cond_4b
    new-instance p0, Ljava/io/IOException;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " retry flag unavailable"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 125
    :cond_68
    :goto_68
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " incomplete, will retry next boot"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 127
    :cond_82
    :goto_82
    return-void
.end method

.method private static removeImportedKeybox(Landroid/content/Context;)Z
    .registers 14

    .line 329
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    .line 330
    nop

    .line 331
    invoke-static {}, Lcom/samsung/android/server/util/SecFirstBootDefaults;->userIds()[I

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x1

    const/4 v3, 0x0

    move v4, v3

    :goto_d
    const-string v5, "SecFirstBootDefaults"

    if-ge v4, v1, :cond_75

    aget v6, v0, v4

    .line 332
    sget-object v7, Lcom/samsung/android/server/util/SecFirstBootDefaults;->TABLES:[Ljava/lang/String;

    array-length v8, v7

    move v9, v3

    :goto_17
    if-ge v9, v8, :cond_72

    aget-object v10, v7, v9

    .line 333
    const-string v11, "global"

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_26

    if-eqz v6, :cond_26

    goto :goto_6f

    .line 335
    :cond_26
    :try_start_26
    const-string v11, "sec_ext_keybox_data"

    invoke-static {p0, v10, v11, v6}, Lcom/samsung/android/server/util/SecFirstBootDefaults;->delete(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;I)V

    .line 336
    invoke-static {}, Lcom/samsung/android/server/util/SecFirstBootDefaults;->oldPrefixA()Ljava/lang/String;

    move-result-object v11

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v12, "keybox_data"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {p0, v10, v11, v6}, Lcom/samsung/android/server/util/SecFirstBootDefaults;->delete(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;I)V
    :try_end_45
    .catch Ljava/lang/RuntimeException; {:try_start_26 .. :try_end_45} :catch_46

    .line 340
    goto :goto_6f

    .line 337
    :catch_46
    move-exception v2

    .line 338
    nop

    .line 339
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "keybox_data (user "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v12, ", "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, ") not cleared"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v5, v10, v2}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    move v2, v3

    .line 332
    :goto_6f
    add-int/lit8 v9, v9, 0x1

    goto :goto_17

    .line 331
    :cond_72
    add-int/lit8 v4, v4, 0x1

    goto :goto_d

    .line 343
    :cond_75
    if-eqz v2, :cond_7c

    const-string p0, "defaults v3 applied: imported keybox wiped"

    invoke-static {v5, p0}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 344
    :cond_7c
    return v2
.end method

.method private static transparency(Landroid/content/ContentResolver;)Ljava/lang/Object;
    .registers 5

    .line 90
    const/4 v0, 0x0

    invoke-static {v0}, Lcom/samsung/android/server/util/SecFirstBootDefaults;->user(I)Landroid/os/Bundle;

    move-result-object v0

    const-string v1, "settings"

    const-string v2, "GET_global"

    const-string v3, "accessibility_reduce_transparency"

    invoke-virtual {p0, v1, v2, v3, v0}, Landroid/content/ContentResolver;->call(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;

    move-result-object p0

    .line 91
    if-eqz p0, :cond_1e

    const-string v0, "value"

    invoke-virtual {p0, v0}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1e

    .line 94
    invoke-virtual {p0, v0}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 92
    :cond_1e
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "Reduce transparency read unavailable"

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static user(I)Landroid/os/Bundle;
    .registers 3

    .line 224
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 225
    const-string v1, "_user"

    invoke-virtual {v0, v1, p0}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 226
    return-object v0
.end method

.method static userIds()[I
    .registers 9

    .line 202
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 203
    new-instance v1, Ljava/io/File;

    const-string v2, "/data/system/users"

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->list()[Ljava/lang/String;

    move-result-object v1

    .line 204
    if-eqz v1, :cond_82

    .line 205
    array-length v2, v1

    const/4 v3, 0x0

    move v4, v3

    :goto_15
    if-ge v4, v2, :cond_58

    aget-object v5, v1, v4

    .line 206
    const-string v6, ".xml"

    invoke-virtual {v5, v6}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_22

    goto :goto_55

    .line 207
    :cond_22
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v6

    add-int/lit8 v6, v6, -0x4

    invoke-virtual {v5, v3, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    .line 208
    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    .line 209
    xor-int/lit8 v6, v6, 0x1

    move v7, v3

    :goto_33
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v8

    if-ge v7, v8, :cond_45

    invoke-virtual {v5, v7}, Ljava/lang/String;->charAt(I)C

    move-result v8

    invoke-static {v8}, Ljava/lang/Character;->isDigit(C)Z

    move-result v8

    and-int/2addr v6, v8

    add-int/lit8 v7, v7, 0x1

    goto :goto_33

    .line 210
    :cond_45
    if-nez v6, :cond_48

    goto :goto_55

    .line 212
    :cond_48
    :try_start_48
    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_53
    .catch Ljava/lang/NumberFormatException; {:try_start_48 .. :try_end_53} :catch_54

    .line 215
    goto :goto_55

    .line 213
    :catch_54
    move-exception v5

    .line 205
    :goto_55
    add-int/lit8 v4, v4, 0x1

    goto :goto_15

    .line 217
    :cond_58
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_69

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 218
    :cond_69
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    new-array v2, v1, [I

    .line 219
    nop

    :goto_70
    if-ge v3, v1, :cond_81

    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    aput v4, v2, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_70

    .line 220
    :cond_81
    return-object v2

    .line 204
    :cond_82
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "User list unavailable"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
