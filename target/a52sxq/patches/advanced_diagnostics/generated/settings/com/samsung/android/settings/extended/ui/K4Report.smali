.class public final Lcom/samsung/android/settings/extended/ui/K4Report;
.super Ljava/lang/Object;
.source "K4Report.java"


# static fields
.field private static final DAY_MS:J = 0x5265c00L

.field private static final EVENT_KEY:Ljava/util/regex/Pattern;

.field private static final EVENT_VALUE:Ljava/util/regex/Pattern;

.field private static final FIELD:Ljava/util/regex/Pattern;

.field private static final KEYS:[Ljava/lang/String;

.field private static final MANAGED:Ljava/util/regex/Pattern;

.field private static final PROVIDER:Ljava/lang/String; = "content://com.android.systemui.k4diagnostics"

.field static final RESTART_NOTICE:Ljava/lang/String; = "After an unexpected restart, please also save a full Android bug report. It may contain private information. Review it before sharing."

.field private static final UNKNOWN:Ljava/lang/String; = "unavailable"


# direct methods
.method static constructor <clinit>()V
    .registers 15

    .line 44
    const-string v0, "k4-[a-f0-9]{8}-[a-f0-9]{4}-[a-f0-9]{4}-[a-f0-9]{4}-[a-f0-9]{12}[.](zip|part)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/settings/extended/ui/K4Report;->MANAGED:Ljava/util/regex/Pattern;

    .line 46
    const-string v0, "(active|lost|events|gaps|sampledOut|rows|startElapsed|nowElapsed|seq|ms|id|res|container|width|measured|icons|budget|wanted|shown|inBounds|blocked|ignored|dots|hiddenParent|clipped|partial|zero|batteryWidth|batteryMeasured|batteryVisible|clockPair|rtl|height|parent|spec|field|vis)=-?[0-9]{1,16}|(alpha|value|x)=-?[0-9]{1,12}([.][0-9]{1,12})?(E-?[0-9]{1,3})?|kind=(row|measure|write)|check=(bad_counts|no_eligible|ancestor_hidden|zero_budget|none_visible|hidden_or_clipped|overflow_or_dot|ok)|(children|screen|boxes)=(none|[-0-9,;]{1,8192})|callers=(unknown|((android|com[.]android[.]systemui)[.][A-Za-z0-9_.$<>-]+@-?[0-9]{1,10},?){1,4})"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/settings/extended/ui/K4Report;->FIELD:Ljava/util/regex/Pattern;

    .line 55
    const-string v0, "(off_)?(baseline|reboot|recorder|standby_wifi|standby|display|wifi_fw|wifi_loss|data_loss|sim[01]?_loss|elapsed_ms|uptime_ms|suspend_ms|airplane|subscriptions|wifi|wifi_network|data|sim[01]?|screen|wake|call|battery|charging|thermal|font_scale|rotation|tuning|property|default_home|default_dialer|doze|permission|abyss|dex|package_version|camera|hotspot|update|watch|status_icons)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/settings/extended/ui/K4Report;->EVENT_KEY:Ljava/util/regex/Pattern;

    .line 59
    const-string v0, "on|off|connected|disconnected|present|absent|interactive|active|idle|low|normal|same|changed|good|bad|begin|end|ok|recovering|stuck|unknown|[0-6]"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/settings/extended/ui/K4Report;->EVENT_VALUE:Ljava/util/regex/Pattern;

    .line 62
    const-string v13, "settings_exit_reasons"

    const-string v14, "systemui_exit_reasons"

    const-string v1, "rom_release"

    const-string v2, "rom_commit"

    const-string v3, "sdk"

    const-string v4, "boot_count"

    const-string v5, "elapsed_seconds"

    const-string v6, "font_scale"

    const-string v7, "density_dpi"

    const-string v8, "language"

    const-string v9, "rtl"

    const-string v10, "power_saver"

    const-string v11, "thermal_status"

    const-string v12, "memory"

    filled-new-array/range {v1 .. v14}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/settings/extended/ui/K4Report;->KEYS:[Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static checked(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 69
    if-eqz p0, :cond_9

    invoke-virtual {p0, p1}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_9

    goto :goto_b

    :cond_9
    const-string p0, "unavailable"

    :goto_b
    return-object p0
.end method

.method public static declared-synchronized clearCache(Landroid/content/Context;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-class v0, Lcom/samsung/android/settings/extended/ui/K4Report;

    monitor-enter v0

    .line 317
    :try_start_3
    invoke-virtual {p0}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object p0

    .line 318
    if-eqz p0, :cond_3f

    .line 319
    invoke-virtual {p0}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object p0

    const-string v1, "k4reports"

    invoke-interface {p0, v1}, Ljava/nio/file/Path;->resolve(Ljava/lang/String;)Ljava/nio/file/Path;

    move-result-object p0

    .line 320
    sget-object v1, Ljava/nio/file/LinkOption;->NOFOLLOW_LINKS:Ljava/nio/file/LinkOption;

    filled-new-array {v1}, [Ljava/nio/file/LinkOption;

    move-result-object v1

    invoke-static {p0, v1}, Ljava/nio/file/Files;->notExists(Ljava/nio/file/Path;[Ljava/nio/file/LinkOption;)Z

    move-result v1
    :try_end_1d
    .catchall {:try_start_3 .. :try_end_1d} :catchall_47

    if-eqz v1, :cond_21

    monitor-exit v0

    return-void

    .line 321
    :cond_21
    :try_start_21
    sget-object v1, Ljava/nio/file/LinkOption;->NOFOLLOW_LINKS:Ljava/nio/file/LinkOption;

    filled-new-array {v1}, [Ljava/nio/file/LinkOption;

    move-result-object v1

    invoke-static {p0, v1}, Ljava/nio/file/Files;->isDirectory(Ljava/nio/file/Path;[Ljava/nio/file/LinkOption;)Z

    move-result v1

    if-eqz v1, :cond_37

    .line 322
    invoke-interface {p0}, Ljava/nio/file/Path;->toFile()Ljava/io/File;

    move-result-object p0

    const/4 v1, 0x0

    invoke-static {p0, v1}, Lcom/samsung/android/settings/extended/ui/K4Report;->prune(Ljava/io/File;Ljava/io/File;)V
    :try_end_35
    .catchall {:try_start_21 .. :try_end_35} :catchall_47

    .line 323
    monitor-exit v0

    return-void

    .line 321
    :cond_37
    :try_start_37
    new-instance p0, Ljava/io/IOException;

    const-string v1, "Invalid report cache"

    invoke-direct {p0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 318
    :cond_3f
    new-instance p0, Ljava/io/IOException;

    const-string v1, "Private cache unavailable"

    invoke-direct {p0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 316
    :catchall_47
    move-exception p0

    monitor-exit v0
    :try_end_49
    .catchall {:try_start_37 .. :try_end_49} :catchall_47

    throw p0
.end method

.method public static create(Landroid/content/Context;)Ljava/io/File;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 353
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p0, v0}, Lcom/samsung/android/settings/extended/ui/K4Report;->create(Landroid/content/Context;Ljava/lang/StringBuilder;)Ljava/io/File;

    move-result-object p0

    return-object p0
.end method

.method static declared-synchronized create(Landroid/content/Context;Ljava/lang/StringBuilder;)Ljava/io/File;
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-class v0, Lcom/samsung/android/settings/extended/ui/K4Report;

    monitor-enter v0

    .line 357
    :try_start_3
    invoke-virtual {p0}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v1

    .line 358
    if-eqz v1, :cond_e2

    .line 359
    invoke-virtual {v1}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v1

    const-string v2, "k4reports"

    invoke-interface {v1, v2}, Ljava/nio/file/Path;->resolve(Ljava/lang/String;)Ljava/nio/file/Path;

    move-result-object v1

    .line 360
    sget-object v2, Ljava/nio/file/LinkOption;->NOFOLLOW_LINKS:Ljava/nio/file/LinkOption;

    filled-new-array {v2}, [Ljava/nio/file/LinkOption;

    move-result-object v2

    invoke-static {v1, v2}, Ljava/nio/file/Files;->exists(Ljava/nio/file/Path;[Ljava/nio/file/LinkOption;)Z

    move-result v2

    if-nez v2, :cond_30

    .line 361
    const-string v2, "rwx------"

    .line 362
    invoke-static {v2}, Ljava/nio/file/attribute/PosixFilePermissions;->fromString(Ljava/lang/String;)Ljava/util/Set;

    move-result-object v2

    .line 361
    invoke-static {v2}, Ljava/nio/file/attribute/PosixFilePermissions;->asFileAttribute(Ljava/util/Set;)Ljava/nio/file/attribute/FileAttribute;

    move-result-object v2

    filled-new-array {v2}, [Ljava/nio/file/attribute/FileAttribute;

    move-result-object v2

    invoke-static {v1, v2}, Ljava/nio/file/Files;->createDirectory(Ljava/nio/file/Path;[Ljava/nio/file/attribute/FileAttribute;)Ljava/nio/file/Path;

    .line 364
    :cond_30
    sget-object v2, Ljava/nio/file/LinkOption;->NOFOLLOW_LINKS:Ljava/nio/file/LinkOption;

    filled-new-array {v2}, [Ljava/nio/file/LinkOption;

    move-result-object v2

    invoke-static {v1, v2}, Ljava/nio/file/Files;->isDirectory(Ljava/nio/file/Path;[Ljava/nio/file/LinkOption;)Z

    move-result v2

    if-eqz v2, :cond_da

    .line 365
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "k4-"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 366
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ".part"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v3}, Ljava/nio/file/Path;->resolve(Ljava/lang/String;)Ljava/nio/file/Path;

    move-result-object v3

    const-string v4, "rw-------"

    .line 367
    invoke-static {v4}, Ljava/nio/file/attribute/PosixFilePermissions;->fromString(Ljava/lang/String;)Ljava/util/Set;

    move-result-object v4

    .line 366
    invoke-static {v4}, Ljava/nio/file/attribute/PosixFilePermissions;->asFileAttribute(Ljava/util/Set;)Ljava/nio/file/attribute/FileAttribute;

    move-result-object v4

    filled-new-array {v4}, [Ljava/nio/file/attribute/FileAttribute;

    move-result-object v4

    invoke-static {v3, v4}, Ljava/nio/file/Files;->createFile(Ljava/nio/file/Path;[Ljava/nio/file/attribute/FileAttribute;)Ljava/nio/file/Path;

    move-result-object v3

    .line 368
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, ".zip"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/nio/file/Path;->resolve(Ljava/lang/String;)Ljava/nio/file/Path;

    move-result-object v2
    :try_end_97
    .catchall {:try_start_3 .. :try_end_97} :catchall_ea

    .line 370
    :try_start_97
    invoke-static {p0, v3, p1}, Lcom/samsung/android/settings/extended/ui/K4Report;->write(Landroid/content/Context;Ljava/nio/file/Path;Ljava/lang/StringBuilder;)V

    .line 371
    invoke-static {v3}, Ljava/nio/file/Files;->size(Ljava/nio/file/Path;)J

    move-result-wide p0

    .line 372
    const-wide/16 v4, 0x0

    cmp-long v4, p0, v4

    if-lez v4, :cond_cd

    const-wide/32 v4, 0x1312d00

    cmp-long p0, p0, v4

    if-gez p0, :cond_cd

    .line 373
    const/4 p0, 0x1

    new-array p0, p0, [Ljava/nio/file/CopyOption;

    sget-object p1, Ljava/nio/file/StandardCopyOption;->ATOMIC_MOVE:Ljava/nio/file/StandardCopyOption;

    const/4 v4, 0x0

    aput-object p1, p0, v4

    invoke-static {v3, v2, p0}, Ljava/nio/file/Files;->move(Ljava/nio/file/Path;Ljava/nio/file/Path;[Ljava/nio/file/CopyOption;)Ljava/nio/file/Path;

    move-result-object p0

    invoke-interface {p0}, Ljava/nio/file/Path;->toFile()Ljava/io/File;

    move-result-object p0
    :try_end_bb
    .catchall {:try_start_97 .. :try_end_bb} :catchall_d5

    .line 375
    :try_start_bb
    invoke-interface {v1}, Ljava/nio/file/Path;->toFile()Ljava/io/File;

    move-result-object p1

    invoke-static {p1, p0}, Lcom/samsung/android/settings/extended/ui/K4Report;->prune(Ljava/io/File;Ljava/io/File;)V
    :try_end_c2
    .catch Ljava/io/IOException; {:try_start_bb .. :try_end_c2} :catch_c8
    .catch Ljava/lang/RuntimeException; {:try_start_bb .. :try_end_c2} :catch_c8
    .catchall {:try_start_bb .. :try_end_c2} :catchall_d5

    .line 376
    nop

    .line 382
    :try_start_c3
    invoke-static {v3}, Ljava/nio/file/Files;->deleteIfExists(Ljava/nio/file/Path;)Z
    :try_end_c6
    .catchall {:try_start_c3 .. :try_end_c6} :catchall_ea

    .line 376
    monitor-exit v0

    return-object p0

    .line 377
    :catch_c8
    move-exception p0

    .line 378
    :try_start_c9
    invoke-static {v2}, Ljava/nio/file/Files;->deleteIfExists(Ljava/nio/file/Path;)Z

    .line 379
    throw p0

    .line 372
    :cond_cd
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Invalid report size"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_d5
    .catchall {:try_start_c9 .. :try_end_d5} :catchall_d5

    .line 382
    :catchall_d5
    move-exception p0

    :try_start_d6
    invoke-static {v3}, Ljava/nio/file/Files;->deleteIfExists(Ljava/nio/file/Path;)Z

    .line 383
    throw p0

    .line 364
    :cond_da
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Invalid report cache"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 358
    :cond_e2
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Private cache unavailable"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 356
    :catchall_ea
    move-exception p0

    monitor-exit v0
    :try_end_ec
    .catchall {:try_start_d6 .. :try_end_ec} :catchall_ea

    throw p0
.end method

.method private static local(Landroid/content/Context;Z)Ljava/lang/String;
    .registers 8

    .line 180
    const-string v0, "\n"

    const/4 v1, 0x0

    if-eqz p1, :cond_a

    :try_start_5
    invoke-static {p0}, Lcom/samsung/android/settings/extended/ui/K4Boot;->summary(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    goto :goto_e

    :cond_a
    invoke-static {p0}, Lcom/samsung/android/settings/extended/ui/K4State;->summary(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    .line 181
    :goto_e
    if-eqz p0, :cond_5d

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_5d

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-eqz p1, :cond_20

    const v3, 0x8000

    goto :goto_22

    :cond_20
    const/16 v3, 0x3000

    :goto_22
    if-gt v2, v3, :cond_5d

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_2b

    goto :goto_5d

    .line 182
    :cond_2b
    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    array-length v2, v0

    const/4 v3, 0x0

    :goto_31
    if-ge v3, v2, :cond_5c

    aget-object v4, v0, v3

    .line 183
    if-eqz p1, :cond_50

    const-string v5, "boot_device_"

    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_47

    const-string v5, "previous_boot_device_"

    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_50

    .line 184
    :cond_47
    const-string v5, "[a-z0-9_]+=[a-zA-Z0-9._,: /-]+"

    invoke-virtual {v4, v5}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_59

    return-object v1

    .line 185
    :cond_50
    const-string v5, "[a-z0-9_]+=[a-zA-Z0-9._,:@=-]+"

    invoke-virtual {v4, v5}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v4
    :try_end_56
    .catch Ljava/lang/RuntimeException; {:try_start_5 .. :try_end_56} :catch_5e
    .catch Ljava/lang/LinkageError; {:try_start_5 .. :try_end_56} :catch_5e

    if-nez v4, :cond_59

    return-object v1

    .line 182
    :cond_59
    add-int/lit8 v3, v3, 0x1

    goto :goto_31

    .line 187
    :cond_5c
    return-object p0

    .line 181
    :cond_5d
    :goto_5d
    return-object v1

    .line 188
    :catch_5e
    move-exception p0

    .line 189
    return-object v1
.end method

.method private static prune(Ljava/io/File;Ljava/io/File;)V
    .registers 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 328
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p0

    .line 329
    if-eqz p0, :cond_ba

    .line 330
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const-wide/32 v2, 0x5265c00

    sub-long/2addr v0, v2

    .line 331
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 332
    array-length v3, p0

    const/4 v4, 0x0

    move v5, v4

    :goto_16
    if-ge v5, v3, :cond_b9

    aget-object v6, p0, v5

    .line 333
    invoke-virtual {v6, p1}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_b5

    sget-object v7, Lcom/samsung/android/settings/extended/ui/K4Report;->MANAGED:Ljava/util/regex/Pattern;

    invoke-virtual {v6}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v7

    invoke-virtual {v7}, Ljava/util/regex/Matcher;->matches()Z

    move-result v7

    if-nez v7, :cond_32

    goto/16 :goto_b5

    .line 334
    :cond_32
    if-nez p1, :cond_54

    .line 335
    invoke-virtual {v6}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v7

    sget-object v8, Ljava/nio/file/LinkOption;->NOFOLLOW_LINKS:Ljava/nio/file/LinkOption;

    filled-new-array {v8}, [Ljava/nio/file/LinkOption;

    move-result-object v8

    invoke-static {v7, v8}, Ljava/nio/file/Files;->isDirectory(Ljava/nio/file/Path;[Ljava/nio/file/LinkOption;)Z

    move-result v7

    if-nez v7, :cond_4c

    .line 337
    invoke-virtual {v6}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v6

    invoke-static {v6}, Ljava/nio/file/Files;->deleteIfExists(Ljava/nio/file/Path;)Z

    .line 338
    goto :goto_b5

    .line 336
    :cond_4c
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Unexpected report directory"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 340
    :cond_54
    invoke-virtual {v6}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v7

    sget-object v8, Ljava/nio/file/LinkOption;->NOFOLLOW_LINKS:Ljava/nio/file/LinkOption;

    filled-new-array {v8}, [Ljava/nio/file/LinkOption;

    move-result-object v8

    invoke-static {v7, v8}, Ljava/nio/file/Files;->isRegularFile(Ljava/nio/file/Path;[Ljava/nio/file/LinkOption;)Z

    move-result v7

    if-nez v7, :cond_65

    goto :goto_b5

    .line 341
    :cond_65
    invoke-virtual {v6}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v7

    const-string v8, ".part"

    invoke-virtual {v7, v8}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_ae

    invoke-virtual {v6}, Ljava/io/File;->lastModified()J

    move-result-wide v7

    cmp-long v7, v7, v0

    if-gez v7, :cond_7a

    goto :goto_ae

    .line 344
    :cond_7a
    move v7, v4

    .line 345
    :goto_7b
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v8

    if-ge v7, v8, :cond_96

    invoke-virtual {v2, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/io/File;

    invoke-virtual {v8}, Ljava/io/File;->lastModified()J

    move-result-wide v8

    invoke-virtual {v6}, Ljava/io/File;->lastModified()J

    move-result-wide v10

    cmp-long v8, v8, v10

    if-ltz v8, :cond_96

    add-int/lit8 v7, v7, 0x1

    goto :goto_7b

    .line 346
    :cond_96
    invoke-virtual {v2, v7, v6}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    .line 347
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v6

    const/4 v7, 0x3

    if-le v6, v7, :cond_b5

    invoke-virtual {v2, v7}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/io/File;

    invoke-virtual {v6}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v6

    invoke-static {v6}, Ljava/nio/file/Files;->deleteIfExists(Ljava/nio/file/Path;)Z

    goto :goto_b5

    .line 342
    :cond_ae
    :goto_ae
    invoke-virtual {v6}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v6

    invoke-static {v6}, Ljava/nio/file/Files;->deleteIfExists(Ljava/nio/file/Path;)Z

    .line 332
    :cond_b5
    :goto_b5
    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_16

    .line 350
    :cond_b9
    return-void

    .line 329
    :cond_ba
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Report cache cannot be listed"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static read(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .registers 14

    .line 74
    const-string v0, "unavailable"

    :try_start_2
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v1
    :try_end_6
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_6} :catch_23c
    .catch Ljava/lang/LinkageError; {:try_start_2 .. :try_end_6} :catch_23c

    const/4 v2, 0x3

    const/4 v3, 0x2

    const-string v4, "boot_count"

    const-string v5, "settings_exit_reasons"

    const/16 v6, 0x8

    const/4 v7, -0x1

    const/4 v8, 0x1

    const/4 v9, 0x0

    sparse-switch v1, :sswitch_data_23e

    :cond_14
    goto/16 :goto_78

    :sswitch_16
    :try_start_16
    invoke-virtual {p1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_14

    move v1, v2

    goto/16 :goto_79

    :sswitch_1f
    invoke-virtual {p1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_14

    move v1, v6

    goto :goto_79

    :sswitch_27
    const-string v1, "power_saver"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_14

    const/4 v1, 0x5

    goto :goto_79

    :sswitch_31
    const-string v1, "rom_release"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_14

    move v1, v9

    goto :goto_79

    :sswitch_3b
    const-string v1, "thermal_status"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_14

    const/4 v1, 0x6

    goto :goto_79

    :sswitch_45
    const-string v1, "sdk"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_14

    move v1, v3

    goto :goto_79

    :sswitch_4f
    const-string v1, "memory"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_14

    const/4 v1, 0x7

    goto :goto_79

    :sswitch_59
    const-string v1, "systemui_exit_reasons"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_14

    const/16 v1, 0x9

    goto :goto_79

    :sswitch_64
    const-string v1, "elapsed_seconds"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_14

    const/4 v1, 0x4

    goto :goto_79

    :sswitch_6e
    const-string v1, "rom_commit"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_14

    move v1, v8

    goto :goto_79

    :goto_78
    move v1, v7

    :goto_79
    const-wide/16 v10, 0x0

    packed-switch v1, :pswitch_data_268

    .line 114
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    goto/16 :goto_1c0

    .line 100
    :pswitch_84
    invoke-virtual {p1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_8f

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p1

    goto :goto_91

    :cond_8f
    const-string p1, "com.android.systemui"

    .line 101
    :goto_91
    const-class v1, Landroid/app/ActivityManager;

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/ActivityManager;

    .line 102
    invoke-virtual {p0, p1, v9, v6}, Landroid/app/ActivityManager;->getHistoricalProcessExitReasons(Ljava/lang/String;II)Ljava/util/List;

    move-result-object p0

    .line 103
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    .line 104
    nop

    :goto_a3
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v1

    invoke-static {v6, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    if-ge v9, v1, :cond_103

    .line 105
    if-lez v9, :cond_b4

    const/16 v1, 0x2c

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 106
    :cond_b4
    invoke-interface {p0, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/ApplicationExitInfo;

    .line 107
    invoke-virtual {v1}, Landroid/app/ApplicationExitInfo;->getTimestamp()J

    move-result-wide v2

    .line 108
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    sub-long/2addr v4, v2

    .line 109
    invoke-virtual {v1}, Landroid/app/ApplicationExitInfo;->getReason()I

    move-result v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const/16 v7, 0x40

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v1

    cmp-long v2, v2, v10

    if-lez v2, :cond_fb

    cmp-long v2, v4, v10

    if-gez v2, :cond_da

    goto :goto_fb

    .line 110
    :cond_da
    const-wide/32 v2, 0xea60

    cmp-long v2, v4, v2

    if-gez v2, :cond_e4

    const-string v2, "minute"

    goto :goto_fd

    :cond_e4
    const-wide/32 v2, 0x36ee80

    cmp-long v2, v4, v2

    if-gez v2, :cond_ee

    const-string v2, "hour"

    goto :goto_fd

    :cond_ee
    const-wide/32 v2, 0x5265c00

    cmp-long v2, v4, v2

    if-gez v2, :cond_f8

    const-string v2, "day"

    goto :goto_fd

    :cond_f8
    const-string v2, "older"

    goto :goto_fd

    .line 109
    :cond_fb
    :goto_fb
    const-string v2, "unknown"

    :goto_fd
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 104
    add-int/lit8 v9, v9, 0x1

    goto :goto_a3

    .line 112
    :cond_103
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->length()I

    move-result p0

    if-nez p0, :cond_10c

    const-string p0, "none_returned"

    goto :goto_110

    :cond_10c
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :goto_110
    return-object p0

    .line 93
    :pswitch_111
    new-instance p1, Landroid/app/ActivityManager$MemoryInfo;

    invoke-direct {p1}, Landroid/app/ActivityManager$MemoryInfo;-><init>()V

    .line 94
    const-class v1, Landroid/app/ActivityManager;

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/ActivityManager;

    invoke-virtual {p0, p1}, Landroid/app/ActivityManager;->getMemoryInfo(Landroid/app/ActivityManager$MemoryInfo;)V

    .line 95
    iget-wide v1, p1, Landroid/app/ActivityManager$MemoryInfo;->totalMem:J

    cmp-long p0, v1, v10

    if-lez p0, :cond_160

    iget-wide v1, p1, Landroid/app/ActivityManager$MemoryInfo;->availMem:J

    cmp-long p0, v1, v10

    if-gez p0, :cond_12e

    goto :goto_160

    .line 96
    :cond_12e
    iget-wide v1, p1, Landroid/app/ActivityManager$MemoryInfo;->availMem:J

    const/16 p0, 0x14

    shr-long/2addr v1, p0

    iget-wide v3, p1, Landroid/app/ActivityManager$MemoryInfo;->totalMem:J

    shr-long/2addr v3, p0

    iget-boolean p0, p1, Landroid/app/ActivityManager$MemoryInfo;->lowMemory:Z

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "available_mib="

    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, " total_mib="

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, " low="

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 95
    :cond_160
    :goto_160
    return-object v0

    .line 91
    :pswitch_161
    const-class p1, Landroid/os/PowerManager;

    invoke-virtual {p0, p1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/os/PowerManager;

    invoke-virtual {p0}, Landroid/os/PowerManager;->getCurrentThermalStatus()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 89
    :pswitch_172
    const-class p1, Landroid/os/PowerManager;

    invoke-virtual {p0, p1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/os/PowerManager;

    invoke-virtual {p0}, Landroid/os/PowerManager;->isPowerSaveMode()Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->toString(Z)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 87
    :pswitch_183
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide p0

    const-wide/16 v1, 0x3e8

    div-long/2addr p0, v1

    invoke-static {p0, p1}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 84
    :pswitch_18f
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    invoke-static {p0, v4, v7}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result p0

    .line 85
    if-gez p0, :cond_19a

    goto :goto_19e

    :cond_19a
    invoke-static {p0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    :goto_19e
    return-object v0

    .line 82
    :pswitch_19f
    sget p0, Landroid/os/Build$VERSION;->SDK_INT:I

    invoke-static {p0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 79
    :pswitch_1a6
    const-string p0, "ro.build.version.rom_commit"

    invoke-static {p0}, Landroid/os/SemSystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string p1, "[a-f0-9]{7,40}(-dirty)?"

    invoke-static {p0, p1}, Lcom/samsung/android/settings/extended/ui/K4Report;->checked(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 76
    :pswitch_1b3
    const-string p0, "ro.build.version.rom_release"

    invoke-static {p0}, Landroid/os/SemSystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string p1, "[0-9]{1,4}[.][0-9]{1,4}[.][0-9]{1,6}(-degoogled)?"

    invoke-static {p0, p1}, Lcom/samsung/android/settings/extended/ui/K4Report;->checked(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 114
    :goto_1c0
    invoke-virtual {p0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p0

    .line 115
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v1

    sparse-switch v1, :sswitch_data_280

    :cond_1cb
    goto :goto_1f3

    :sswitch_1cc
    const-string v1, "density_dpi"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1cb

    move v2, v8

    goto :goto_1f4

    :sswitch_1d6
    const-string v1, "rtl"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1cb

    goto :goto_1f4

    :sswitch_1df
    const-string v1, "font_scale"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1cb

    move v2, v9

    goto :goto_1f4

    :sswitch_1e9
    const-string v1, "language"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1cb

    move v2, v3

    goto :goto_1f4

    :goto_1f3
    move v2, v7

    :goto_1f4
    packed-switch v2, :pswitch_data_292

    .line 127
    goto :goto_23b

    .line 125
    :pswitch_1f8
    invoke-virtual {p0}, Landroid/content/res/Configuration;->getLayoutDirection()I

    move-result p0

    if-ne p0, v8, :cond_1ff

    goto :goto_200

    :cond_1ff
    move v8, v9

    :goto_200
    invoke-static {v8}, Ljava/lang/Boolean;->toString(Z)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 123
    :pswitch_205
    invoke-virtual {p0}, Landroid/content/res/Configuration;->getLocales()Landroid/os/LocaleList;

    move-result-object p0

    invoke-virtual {p0, v9}, Landroid/os/LocaleList;->get(I)Ljava/util/Locale;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object p0

    const-string p1, "[a-z]{2,3}"

    invoke-static {p0, p1}, Lcom/samsung/android/settings/extended/ui/K4Report;->checked(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 120
    :pswitch_218
    iget p1, p0, Landroid/content/res/Configuration;->densityDpi:I

    if-lez p1, :cond_222

    iget p0, p0, Landroid/content/res/Configuration;->densityDpi:I

    invoke-static {p0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    :cond_222
    return-object v0

    .line 117
    :pswitch_223
    iget p1, p0, Landroid/content/res/Configuration;->fontScale:F

    invoke-static {p1}, Ljava/lang/Float;->isFinite(F)Z

    move-result p1

    if-eqz p1, :cond_239

    iget p1, p0, Landroid/content/res/Configuration;->fontScale:F

    const/4 v1, 0x0

    cmpl-float p1, p1, v1

    if-lez p1, :cond_239

    .line 118
    iget p0, p0, Landroid/content/res/Configuration;->fontScale:F

    invoke-static {p0}, Ljava/lang/Float;->toString(F)Ljava/lang/String;

    move-result-object v0
    :try_end_238
    .catch Ljava/lang/RuntimeException; {:try_start_16 .. :try_end_238} :catch_23c
    .catch Ljava/lang/LinkageError; {:try_start_16 .. :try_end_238} :catch_23c

    goto :goto_23a

    :cond_239
    nop

    .line 117
    :goto_23a
    return-object v0

    .line 127
    :goto_23b
    return-object v0

    .line 130
    :catch_23c
    move-exception p0

    .line 132
    return-object v0

    :sswitch_data_23e
    .sparse-switch
        -0x62103d7a -> :sswitch_6e
        -0x5511f944 -> :sswitch_64
        -0x4dc031b6 -> :sswitch_59
        -0x403d42ff -> :sswitch_4f
        0x1bc3a -> :sswitch_45
        0x517cd9a -> :sswitch_3b
        0x2863b898 -> :sswitch_31
        0x2eb1c2db -> :sswitch_27
        0x7428d72a -> :sswitch_1f
        0x78827182 -> :sswitch_16
    .end sparse-switch

    :pswitch_data_268
    .packed-switch 0x0
        :pswitch_1b3
        :pswitch_1a6
        :pswitch_19f
        :pswitch_18f
        :pswitch_183
        :pswitch_172
        :pswitch_161
        :pswitch_111
        :pswitch_84
        :pswitch_84
    .end packed-switch

    :sswitch_data_280
    .sparse-switch
        -0x602d6ca8 -> :sswitch_1e9
        -0x1d5d3ea6 -> :sswitch_1df
        0x1ba6a -> :sswitch_1d6
        0x69149586 -> :sswitch_1cc
    .end sparse-switch

    :pswitch_data_292
    .packed-switch 0x0
        :pswitch_223
        :pswitch_218
        :pswitch_205
        :pswitch_1f8
    .end packed-switch
.end method

.method static request(Landroid/content/Context;Ljava/lang/String;)Landroid/os/Bundle;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 170
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    .line 171
    const-string v0, "content://com.android.systemui.k4diagnostics"

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/content/ContentResolver;->acquireUnstableContentProviderClient(Landroid/net/Uri;)Landroid/content/ContentProviderClient;

    move-result-object p0

    .line 172
    const/4 v0, 0x0

    if-nez p0, :cond_12

    goto :goto_16

    :cond_12
    :try_start_12
    invoke-virtual {p0, p1, v0, v0}, Landroid/content/ContentProviderClient;->call(Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;

    move-result-object v0
    :try_end_16
    .catchall {:try_start_12 .. :try_end_16} :catchall_1c

    .line 173
    :goto_16
    if-eqz p0, :cond_1b

    invoke-virtual {p0}, Landroid/content/ContentProviderClient;->close()V

    .line 172
    :cond_1b
    return-object v0

    .line 170
    :catchall_1c
    move-exception p1

    if-eqz p0, :cond_27

    :try_start_1f
    invoke-virtual {p0}, Landroid/content/ContentProviderClient;->close()V
    :try_end_22
    .catchall {:try_start_1f .. :try_end_22} :catchall_23

    goto :goto_27

    :catchall_23
    move-exception p0

    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_27
    :goto_27
    throw p1
.end method

.method private static timeline(Ljava/lang/String;Z)Ljava/lang/String;
    .registers 15

    .line 194
    if-nez p0, :cond_5

    const-string p0, "unavailable"

    return-object p0

    .line 195
    :cond_5
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_e

    const-string p0, "empty"

    return-object p0

    .line 196
    :cond_e
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/high16 v1, 0x10000

    const-string v2, "invalid"

    if-gt v0, v1, :cond_18f

    const-string v0, "\n"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_22

    goto/16 :goto_18f

    .line 197
    :cond_22
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v3, 0x1

    sub-int/2addr v1, v3

    const/4 v4, 0x0

    invoke-virtual {p0, v4, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    const/4 v1, -0x1

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object p0

    array-length v0, p0

    move v5, v4

    :goto_34
    if-ge v5, v0, :cond_18c

    aget-object v6, p0, v5

    .line 198
    const-string v7, "\t"

    invoke-virtual {v6, v7, v1}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v6

    .line 199
    array-length v7, v6

    const/4 v8, 0x4

    if-ne v7, v8, :cond_18b

    aget-object v7, v6, v4

    const-string v8, "[0-9]{1,16}"

    invoke-virtual {v7, v8}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_18b

    const/4 v7, 0x3

    aget-object v8, v6, v7

    .line 200
    const-string v9, "unknown|user|settings|samsung|patch|system"

    invoke-virtual {v8, v9}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v8

    if-nez v8, :cond_59

    goto/16 :goto_18b

    .line 201
    :cond_59
    const-string v8, "unknown"

    if-nez p1, :cond_70

    aget-object v9, v6, v3

    const-string v10, "call_window|owner_foreground|camera_other|user_switch|call_phase|audio_mode|mic_mute|comm_route|audio_gap"

    invoke-virtual {v9, v10}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_70

    aget-object v9, v6, v7

    .line 202
    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_70

    return-object v2

    .line 203
    :cond_70
    const/4 v9, 0x2

    if-eqz p1, :cond_86

    .line 204
    aget-object v7, v6, v3

    invoke-static {v7}, Lcom/samsung/android/settings/extended/ui/K4RuleIds;->valid(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_85

    aget-object v6, v6, v9

    const-string v7, "info|warn|error|critical"

    invoke-virtual {v6, v7}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_187

    :cond_85
    return-object v2

    .line 205
    :cond_86
    const-string v10, "call_phase"

    aget-object v11, v6, v3

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_9b

    .line 206
    aget-object v6, v6, v9

    const-string v7, "idle|ringing|offhook|unknown"

    invoke-virtual {v6, v7}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_187

    return-object v2

    .line 207
    :cond_9b
    const-string v10, "audio_mode"

    aget-object v11, v6, v3

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_b0

    .line 208
    aget-object v6, v6, v9

    const-string v7, "normal|ringtone|call|communication|other|unknown"

    invoke-virtual {v6, v7}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_187

    return-object v2

    .line 209
    :cond_b0
    const-string v10, "mic_mute"

    aget-object v11, v6, v3

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    const-string v11, "on|off|unknown"

    if-eqz v10, :cond_c5

    .line 210
    aget-object v6, v6, v9

    invoke-virtual {v6, v11}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_187

    return-object v2

    .line 211
    :cond_c5
    const-string v10, "comm_route"

    aget-object v12, v6, v3

    invoke-virtual {v10, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_da

    .line 212
    aget-object v6, v6, v9

    const-string v7, "earpiece|speaker|wired|bluetooth|usb|other|none|unknown"

    invoke-virtual {v6, v7}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_187

    return-object v2

    .line 213
    :cond_da
    const-string v10, "audio_gap"

    aget-object v12, v6, v3

    invoke-virtual {v10, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_ef

    .line 214
    aget-object v6, v6, v9

    const-string v7, "dropped|unknown"

    invoke-virtual {v6, v7}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_187

    return-object v2

    .line 215
    :cond_ef
    const-string v10, "owner_foreground"

    aget-object v12, v6, v3

    invoke-virtual {v10, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_17e

    const-string v10, "call_window"

    aget-object v12, v6, v3

    invoke-virtual {v10, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_105

    goto/16 :goto_17e

    .line 217
    :cond_105
    const-string v10, "camera_other"

    aget-object v11, v6, v3

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_161

    const-string v10, "camera"

    aget-object v11, v6, v3

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_11a

    goto :goto_161

    .line 220
    :cond_11a
    const-string v7, "user_switch"

    aget-object v8, v6, v3

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_12f

    .line 221
    const-string v7, "changed"

    aget-object v6, v6, v9

    invoke-virtual {v7, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_187

    return-object v2

    .line 222
    :cond_12f
    sget-object v7, Lcom/samsung/android/settings/extended/ui/K4Report;->EVENT_KEY:Ljava/util/regex/Pattern;

    aget-object v8, v6, v3

    invoke-virtual {v7, v8}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v7

    invoke-virtual {v7}, Ljava/util/regex/Matcher;->matches()Z

    move-result v7

    if-eqz v7, :cond_160

    aget-object v7, v6, v3

    const-string v8, "off_"

    invoke-virtual {v7, v8}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_152

    aget-object v6, v6, v9

    .line 223
    const-string v7, "[0-9]{1,10}"

    invoke-virtual {v6, v7}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_160

    goto :goto_187

    :cond_152
    sget-object v7, Lcom/samsung/android/settings/extended/ui/K4Report;->EVENT_VALUE:Ljava/util/regex/Pattern;

    aget-object v6, v6, v9

    invoke-virtual {v7, v6}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v6

    invoke-virtual {v6}, Ljava/util/regex/Matcher;->matches()Z

    move-result v6

    if-nez v6, :cond_187

    :cond_160
    return-object v2

    .line 218
    :cond_161
    :goto_161
    aget-object v10, v6, v9

    const-string v11, "active|idle|observed_end|unknown"

    invoke-virtual {v10, v11}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_17d

    aget-object v9, v6, v9

    .line 219
    const-string v10, "observed_end"

    invoke-virtual {v10, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_187

    aget-object v6, v6, v7

    invoke-virtual {v8, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_187

    :cond_17d
    return-object v2

    .line 216
    :cond_17e
    :goto_17e
    aget-object v6, v6, v9

    invoke-virtual {v6, v11}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_187

    return-object v2

    .line 197
    :cond_187
    :goto_187
    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_34

    .line 200
    :cond_18b
    :goto_18b
    return-object v2

    .line 225
    :cond_18c
    const-string p0, "received"

    return-object p0

    .line 196
    :cond_18f
    :goto_18f
    return-object v2
.end method

.method private static validate(Ljava/lang/String;)Ljava/lang/String;
    .registers 12

    .line 139
    if-nez p0, :cond_5

    const-string p0, "missing"

    return-object p0

    .line 140
    :cond_5
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const v1, 0x1e000

    if-le v0, v1, :cond_11

    const-string p0, "oversized"

    return-object p0

    .line 141
    :cond_11
    const-string v0, "K4TRACE v1\n"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    const-string v1, "invalid"

    if-eqz v0, :cond_a0

    const-string v0, "\n"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_25

    goto/16 :goto_a0

    .line 142
    :cond_25
    const/4 v2, -0x1

    invoke-virtual {p0, v0, v2}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object p0

    .line 143
    array-length v0, p0

    add-int/lit8 v0, v0, -0x3

    .line 144
    const/4 v3, 0x1

    if-lt v0, v3, :cond_9f

    add-int/lit8 v4, v0, 0x1

    aget-object v4, p0, v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "END count="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_4e

    goto :goto_9f

    .line 145
    :cond_4e
    nop

    .line 146
    move v5, v2

    move v4, v3

    :goto_51
    if-gt v4, v0, :cond_94

    .line 147
    aget-object v6, p0, v4

    const-string v7, " "

    invoke-virtual {v6, v7, v2}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v6

    array-length v7, v6

    const/4 v8, 0x0

    :goto_5d
    if-ge v8, v7, :cond_91

    aget-object v9, v6, v8

    .line 148
    sget-object v10, Lcom/samsung/android/settings/extended/ui/K4Report;->FIELD:Ljava/util/regex/Pattern;

    invoke-virtual {v10, v9}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v10

    invoke-virtual {v10}, Ljava/util/regex/Matcher;->matches()Z

    move-result v10

    if-nez v10, :cond_6e

    return-object v1

    .line 149
    :cond_6e
    if-ne v4, v3, :cond_8e

    const-string v10, "events="

    invoke-virtual {v9, v10}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_8e

    .line 150
    const/4 v10, 0x7

    invoke-virtual {v9, v10}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v9

    .line 151
    if-ne v5, v2, :cond_8d

    const-string v5, "[0-9]{1,9}"

    invoke-virtual {v9, v5}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_88

    goto :goto_8d

    .line 152
    :cond_88
    invoke-static {v9}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    goto :goto_8e

    .line 151
    :cond_8d
    :goto_8d
    return-object v1

    .line 147
    :cond_8e
    :goto_8e
    add-int/lit8 v8, v8, 0x1

    goto :goto_5d

    .line 146
    :cond_91
    add-int/lit8 v4, v4, 0x1

    goto :goto_51

    .line 156
    :cond_94
    if-gez v5, :cond_97

    return-object v1

    .line 157
    :cond_97
    if-nez v5, :cond_9c

    const-string p0, "incomplete_no_events"

    goto :goto_9e

    :cond_9c
    const-string p0, "snapshot_received"

    :goto_9e
    return-object p0

    .line 144
    :cond_9f
    :goto_9f
    return-object v1

    .line 141
    :cond_a0
    :goto_a0
    return-object v1
.end method

.method private static write(Landroid/content/Context;Ljava/nio/file/Path;Ljava/lang/StringBuilder;)V
    .registers 32
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 229
    move-object/from16 v1, p0

    move-object/from16 v2, p2

    .line 230
    nop

    .line 233
    const/4 v3, 0x0

    const/4 v4, -0x1

    :try_start_7
    const-string v0, "snapshot"

    invoke-static {v1, v0}, Lcom/samsung/android/settings/extended/ui/K4Report;->request(Landroid/content/Context;Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v0

    .line 234
    if-eqz v0, :cond_5a

    .line 235
    const-string v5, "trace"

    invoke-virtual {v0, v5}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5
    :try_end_15
    .catch Landroid/os/RemoteException; {:try_start_7 .. :try_end_15} :catch_6d
    .catch Ljava/lang/RuntimeException; {:try_start_7 .. :try_end_15} :catch_6d
    .catch Ljava/lang/LinkageError; {:try_start_7 .. :try_end_15} :catch_6d

    .line 236
    :try_start_15
    const-string v6, "incident"

    invoke-virtual {v0, v6}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6
    :try_end_1b
    .catch Landroid/os/RemoteException; {:try_start_15 .. :try_end_1b} :catch_54
    .catch Ljava/lang/RuntimeException; {:try_start_15 .. :try_end_1b} :catch_54
    .catch Ljava/lang/LinkageError; {:try_start_15 .. :try_end_1b} :catch_54

    .line 237
    :try_start_1b
    const-string v7, "events"

    invoke-virtual {v0, v7}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7
    :try_end_21
    .catch Landroid/os/RemoteException; {:try_start_1b .. :try_end_21} :catch_4f
    .catch Ljava/lang/RuntimeException; {:try_start_1b .. :try_end_21} :catch_4f
    .catch Ljava/lang/LinkageError; {:try_start_1b .. :try_end_21} :catch_4f

    .line 238
    :try_start_21
    const-string v8, "rules"

    invoke-virtual {v0, v8}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8
    :try_end_27
    .catch Landroid/os/RemoteException; {:try_start_21 .. :try_end_27} :catch_4b
    .catch Ljava/lang/RuntimeException; {:try_start_21 .. :try_end_27} :catch_4b
    .catch Ljava/lang/LinkageError; {:try_start_21 .. :try_end_27} :catch_4b

    .line 239
    :try_start_27
    const-string v9, "events_lost"

    invoke-virtual {v0, v9, v4}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v9
    :try_end_2d
    .catch Landroid/os/RemoteException; {:try_start_27 .. :try_end_2d} :catch_48
    .catch Ljava/lang/RuntimeException; {:try_start_27 .. :try_end_2d} :catch_48
    .catch Ljava/lang/LinkageError; {:try_start_27 .. :try_end_2d} :catch_48

    .line 240
    :try_start_2d
    const-string v10, "rules_lost"

    invoke-virtual {v0, v10, v4}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v4
    :try_end_33
    .catch Landroid/os/RemoteException; {:try_start_2d .. :try_end_33} :catch_3d
    .catch Ljava/lang/RuntimeException; {:try_start_2d .. :try_end_33} :catch_3d
    .catch Ljava/lang/LinkageError; {:try_start_2d .. :try_end_33} :catch_3d

    move-object/from16 v28, v5

    move v5, v4

    move v4, v9

    move-object v9, v8

    move-object v8, v7

    move-object v7, v6

    move-object/from16 v6, v28

    goto :goto_5f

    .line 243
    :catch_3d
    move-exception v0

    move-object/from16 v28, v5

    move v5, v4

    move v4, v9

    move-object v9, v8

    move-object v8, v7

    move-object v7, v6

    move-object/from16 v6, v28

    goto :goto_73

    :catch_48
    move-exception v0

    move-object v9, v8

    goto :goto_4d

    :catch_4b
    move-exception v0

    move-object v9, v3

    :goto_4d
    move-object v8, v7

    goto :goto_52

    :catch_4f
    move-exception v0

    move-object v8, v3

    move-object v9, v8

    :goto_52
    move-object v7, v6

    goto :goto_58

    :catch_54
    move-exception v0

    move-object v7, v3

    move-object v8, v7

    move-object v9, v8

    :goto_58
    move-object v6, v5

    goto :goto_72

    .line 234
    :cond_5a
    move-object v6, v3

    move-object v7, v6

    move-object v8, v7

    move-object v9, v8

    move v5, v4

    .line 242
    :goto_5f
    :try_start_5f
    invoke-static {v6}, Lcom/samsung/android/settings/extended/ui/K4Report;->validate(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_63
    .catch Landroid/os/RemoteException; {:try_start_5f .. :try_end_63} :catch_6b
    .catch Ljava/lang/RuntimeException; {:try_start_5f .. :try_end_63} :catch_6b
    .catch Ljava/lang/LinkageError; {:try_start_5f .. :try_end_63} :catch_6b

    .line 245
    move-object v10, v9

    move-object v9, v8

    move-object v8, v7

    move-object v7, v6

    move v6, v5

    move v5, v4

    move-object v4, v0

    goto :goto_7c

    .line 243
    :catch_6b
    move-exception v0

    goto :goto_73

    :catch_6d
    move-exception v0

    move-object v6, v3

    move-object v7, v6

    move-object v8, v7

    move-object v9, v8

    :goto_72
    move v5, v4

    .line 244
    :goto_73
    const-string v0, "read_failed"

    move-object v10, v9

    move-object v9, v8

    move-object v8, v7

    move-object v7, v6

    move v6, v5

    move v5, v4

    move-object v4, v0

    .line 247
    :goto_7c
    :try_start_7c
    const-string v0, "previous"

    invoke-static {v1, v0}, Lcom/samsung/android/settings/extended/ui/K4Report;->request(Landroid/content/Context;Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v0

    .line 248
    if-eqz v0, :cond_93

    .line 249
    const-string v11, "events_previous"

    invoke-virtual {v0, v11}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    .line 250
    const-string v12, "events_previous_start"

    invoke-virtual {v0, v12}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3
    :try_end_90
    .catch Landroid/os/RemoteException; {:try_start_7c .. :try_end_90} :catch_95
    .catch Ljava/lang/RuntimeException; {:try_start_7c .. :try_end_90} :catch_95
    .catch Ljava/lang/LinkageError; {:try_start_7c .. :try_end_90} :catch_95

    move-object v0, v3

    move-object v3, v11

    goto :goto_94

    .line 248
    :cond_93
    move-object v0, v3

    .line 254
    :goto_94
    goto :goto_9d

    .line 252
    :catch_95
    move-exception v0

    .line 253
    const-string v0, ""

    move-object/from16 v28, v3

    move-object v3, v0

    move-object/from16 v0, v28

    .line 255
    :goto_9d
    new-instance v11, Ljava/lang/StringBuilder;

    const-string v12, "K4REPORT v1\n"

    invoke-direct {v11, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 256
    const-string v12, "systemui="

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    const/16 v13, 0xa

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 257
    const-string v12, "none"

    if-nez v8, :cond_b9

    move-object v14, v12

    goto :goto_bd

    :cond_b9
    invoke-static {v8}, Lcom/samsung/android/settings/extended/ui/K4Report;->validate(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    .line 258
    :goto_bd
    const-string v15, "snapshot_received"

    invoke-virtual {v15, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v16

    if-eqz v16, :cond_f8

    const-string v13, " rows=0 "

    invoke-virtual {v7, v13}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v13

    if-eqz v13, :cond_ce

    goto :goto_f8

    .line 260
    :cond_ce
    const-string v13, " lost=0 "

    invoke-virtual {v7, v13}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v13

    if-eqz v13, :cond_f2

    const-string v13, " gaps=0 "

    invoke-virtual {v7, v13}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v13

    if-eqz v13, :cond_f2

    .line 261
    const-string v13, " sampledOut=0 "

    invoke-virtual {v7, v13}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v13

    if-eqz v13, :cond_f2

    invoke-virtual {v12, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-nez v13, :cond_fd

    invoke-virtual {v15, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-nez v13, :cond_fd

    .line 262
    :cond_f2
    const-string v13, "Some events were skipped or overwritten. The report is partial."

    invoke-virtual {v2, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_fd

    .line 259
    :cond_f8
    :goto_f8
    const-string v13, "No usable status bar samples. The ZIP still contains system details."

    invoke-virtual {v2, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 264
    :cond_fd
    :goto_fd
    const-string v13, "incident="

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    move/from16 v17, v5

    const/16 v5, 0xa

    invoke-virtual {v13, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 265
    const/4 v5, 0x1

    invoke-static {v1, v5}, Lcom/samsung/android/settings/extended/ui/K4Report;->local(Landroid/content/Context;Z)Ljava/lang/String;

    move-result-object v13

    const/4 v5, 0x0

    move/from16 v18, v6

    invoke-static {v1, v5}, Lcom/samsung/android/settings/extended/ui/K4Report;->local(Landroid/content/Context;Z)Ljava/lang/String;

    move-result-object v6

    .line 266
    move-object/from16 v19, v12

    invoke-static {v9, v5}, Lcom/samsung/android/settings/extended/ui/K4Report;->timeline(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v12

    move-object/from16 v21, v9

    const/4 v5, 0x1

    invoke-static {v10, v5}, Lcom/samsung/android/settings/extended/ui/K4Report;->timeline(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v9

    .line 268
    if-nez v3, :cond_12a

    goto :goto_12f

    :cond_12a
    const/4 v5, 0x0

    invoke-static {v3, v5}, Lcom/samsung/android/settings/extended/ui/K4Report;->timeline(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v19

    :goto_12f
    move-object/from16 v5, v19

    .line 269
    nop

    .line 270
    const-wide/16 v22, -0x1

    if-eqz v0, :cond_147

    move-object/from16 v19, v3

    :try_start_138
    const-string v3, "[0-9]{1,12}"

    invoke-virtual {v0, v3}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_149

    invoke-static {v0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v22
    :try_end_144
    .catch Ljava/lang/NumberFormatException; {:try_start_138 .. :try_end_144} :catch_145

    goto :goto_149

    .line 271
    :catch_145
    move-exception v0

    goto :goto_149

    .line 270
    :cond_147
    move-object/from16 v19, v3

    .line 271
    :cond_149
    :goto_149
    nop

    .line 272
    const-string v0, "boot="

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "unavailable"

    move-object/from16 v24, v3

    const-string v3, "received"

    move-object/from16 v25, v10

    if-nez v13, :cond_15d

    move-object/from16 v10, v24

    goto :goto_15e

    :cond_15d
    move-object v10, v3

    :goto_15e
    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v10, 0xa

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 273
    const-string v10, "state="

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    if-nez v6, :cond_173

    move-object/from16 v10, v24

    goto :goto_174

    :cond_173
    move-object v10, v3

    :goto_174
    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v10, 0xa

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 274
    const-string v10, "events="

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v10, 0xa

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 275
    const-string v10, "events_lost="

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    if-gez v17, :cond_199

    move-object/from16 v10, v24

    goto :goto_19d

    :cond_199
    invoke-static/range {v17 .. v17}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v10

    :goto_19d
    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v10, 0xa

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 276
    const-string v10, "rules_lost="

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    if-gez v18, :cond_1b2

    move-object/from16 v10, v24

    goto :goto_1b6

    :cond_1b2
    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v10

    :goto_1b6
    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v10, 0xa

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 277
    const-string v10, "rules="

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v10, 0xa

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 279
    if-eqz v19, :cond_207

    const-string v0, "events_previous="

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 280
    const-string v10, "events_previous_boot_utc_minute="

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-wide/16 v26, 0x0

    cmp-long v10, v22, v26

    if-gez v10, :cond_1ee

    move-object/from16 v10, v24

    goto :goto_1f8

    :cond_1ee
    const-wide/16 v26, 0x3c

    rem-long v26, v22, v26

    sub-long v22, v22, v26

    invoke-static/range {v22 .. v23}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v10

    :goto_1f8
    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v10, 0xa

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 281
    const-string v10, "events_previous_scope=last_recorded_boot\n"

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 282
    :cond_207
    if-nez v17, :cond_21f

    if-eqz v25, :cond_20d

    if-nez v18, :cond_21f

    :cond_20d
    if-eqz v13, :cond_21f

    if-eqz v6, :cond_21f

    .line 283
    invoke-virtual {v3, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_21f

    const-string v0, "invalid"

    invoke-virtual {v0, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_224

    .line 284
    :cond_21f
    const-string v0, " Some diagnostic sections are incomplete. See summary.txt."

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 287
    :cond_224
    if-eqz v13, :cond_264

    .line 288
    const-string v0, "\n"

    invoke-virtual {v13, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    array-length v10, v0

    move-object/from16 v17, v0

    const/4 v0, 0x0

    :goto_230
    if-ge v0, v10, :cond_264

    move/from16 v18, v0

    aget-object v0, v17, v18

    .line 289
    move/from16 v22, v10

    const-string v10, "boot_reason="

    invoke-virtual {v0, v10}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v23

    if-eqz v23, :cond_25f

    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v10

    invoke-virtual {v0, v10}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->unexpected(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_25f

    .line 290
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->length()I

    move-result v0

    if-lez v0, :cond_259

    const/16 v0, 0x20

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 291
    :cond_259
    const-string v0, "After an unexpected restart, please also save a full Android bug report. It may contain private information. Review it before sharing."

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 292
    goto :goto_264

    .line 288
    :cond_25f
    add-int/lit8 v0, v18, 0x1

    move/from16 v10, v22

    goto :goto_230

    .line 296
    :cond_264
    :goto_264
    sget-object v0, Lcom/samsung/android/settings/extended/ui/K4Report;->KEYS:[Ljava/lang/String;

    array-length v2, v0

    const/4 v10, 0x0

    :goto_268
    if-ge v10, v2, :cond_291

    move-object/from16 p2, v0

    aget-object v0, p2, v10

    move/from16 v17, v2

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    move/from16 v18, v10

    const/16 v10, 0x3d

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {v1, v0}, Lcom/samsung/android/settings/extended/ui/K4Report;->read(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v10, 0xa

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v0, v18, 0x1

    move v10, v0

    move/from16 v2, v17

    move-object/from16 v0, p2

    goto :goto_268

    .line 297
    :cond_291
    invoke-static {v1}, Lcom/samsung/android/settings/extended/ui/K4DeviceFacts;->summary(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 298
    const-string v0, "Values describe export time. SystemUI history is bounded and may have gaps or losses.\n"

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 299
    const-string v1, "Missing or empty history cannot rule out failures. This report does not determine cause.\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 300
    const-string v1, "Up to eight exits per host, reason@age at export. History can predate capture. No raw logs included.\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 301
    const-string v1, "The private cache keeps up to four reports and prunes files older than one day on export.\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 302
    new-instance v1, Ljava/util/zip/ZipOutputStream;

    const/4 v2, 0x1

    new-array v0, v2, [Ljava/nio/file/OpenOption;

    sget-object v2, Ljava/nio/file/StandardOpenOption;->WRITE:Ljava/nio/file/StandardOpenOption;

    const/16 v20, 0x0

    aput-object v2, v0, v20

    move-object/from16 v2, p1

    invoke-static {v2, v0}, Ljava/nio/file/Files;->newOutputStream(Ljava/nio/file/Path;[Ljava/nio/file/OpenOption;)Ljava/io/OutputStream;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/util/zip/ZipOutputStream;-><init>(Ljava/io/OutputStream;)V

    .line 303
    :try_start_2c3
    const-string v0, "summary.txt"

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v0, v2}, Lcom/samsung/android/settings/extended/ui/K4Report;->writeEntry(Ljava/util/zip/ZipOutputStream;Ljava/lang/String;Ljava/lang/String;)V

    .line 304
    invoke-virtual {v15, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2da

    const-string v0, "incomplete_no_events"

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2df

    .line 305
    :cond_2da
    const-string v0, "systemui.txt"

    invoke-static {v1, v0, v7}, Lcom/samsung/android/settings/extended/ui/K4Report;->writeEntry(Ljava/util/zip/ZipOutputStream;Ljava/lang/String;Ljava/lang/String;)V

    .line 307
    :cond_2df
    invoke-virtual {v15, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2ea

    const-string v0, "incident.txt"

    invoke-static {v1, v0, v8}, Lcom/samsung/android/settings/extended/ui/K4Report;->writeEntry(Ljava/util/zip/ZipOutputStream;Ljava/lang/String;Ljava/lang/String;)V

    .line 308
    :cond_2ea
    if-eqz v13, :cond_2f1

    const-string v0, "boot.txt"

    invoke-static {v1, v0, v13}, Lcom/samsung/android/settings/extended/ui/K4Report;->writeEntry(Ljava/util/zip/ZipOutputStream;Ljava/lang/String;Ljava/lang/String;)V

    .line 309
    :cond_2f1
    if-eqz v6, :cond_2f8

    const-string v0, "state.txt"

    invoke-static {v1, v0, v6}, Lcom/samsung/android/settings/extended/ui/K4Report;->writeEntry(Ljava/util/zip/ZipOutputStream;Ljava/lang/String;Ljava/lang/String;)V

    .line 310
    :cond_2f8
    invoke-virtual {v3, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_305

    const-string v0, "events.txt"

    move-object/from16 v8, v21

    invoke-static {v1, v0, v8}, Lcom/samsung/android/settings/extended/ui/K4Report;->writeEntry(Ljava/util/zip/ZipOutputStream;Ljava/lang/String;Ljava/lang/String;)V

    .line 311
    :cond_305
    invoke-virtual {v3, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_312

    const-string v0, "rules.txt"

    move-object/from16 v9, v25

    invoke-static {v1, v0, v9}, Lcom/samsung/android/settings/extended/ui/K4Report;->writeEntry(Ljava/util/zip/ZipOutputStream;Ljava/lang/String;Ljava/lang/String;)V

    .line 312
    :cond_312
    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_31f

    const-string v0, "events_previous.txt"

    move-object/from16 v3, v19

    invoke-static {v1, v0, v3}, Lcom/samsung/android/settings/extended/ui/K4Report;->writeEntry(Ljava/util/zip/ZipOutputStream;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_31f
    .catchall {:try_start_2c3 .. :try_end_31f} :catchall_323

    .line 313
    :cond_31f
    invoke-virtual {v1}, Ljava/util/zip/ZipOutputStream;->close()V

    .line 314
    return-void

    .line 302
    :catchall_323
    move-exception v0

    move-object v2, v0

    :try_start_325
    invoke-virtual {v1}, Ljava/util/zip/ZipOutputStream;->close()V
    :try_end_328
    .catchall {:try_start_325 .. :try_end_328} :catchall_329

    goto :goto_32d

    :catchall_329
    move-exception v0

    invoke-virtual {v2, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_32d
    throw v2
.end method

.method private static writeEntry(Ljava/util/zip/ZipOutputStream;Ljava/lang/String;Ljava/lang/String;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 161
    new-instance v0, Ljava/util/zip/ZipEntry;

    invoke-direct {v0, p1}, Ljava/util/zip/ZipEntry;-><init>(Ljava/lang/String;)V

    .line 162
    const-wide/16 v1, 0x0

    invoke-virtual {v0, v1, v2}, Ljava/util/zip/ZipEntry;->setTime(J)V

    .line 163
    invoke-virtual {p0, v0}, Ljava/util/zip/ZipOutputStream;->putNextEntry(Ljava/util/zip/ZipEntry;)V

    .line 164
    sget-object p1, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-virtual {p2, p1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/util/zip/ZipOutputStream;->write([B)V

    .line 165
    invoke-virtual {p0}, Ljava/util/zip/ZipOutputStream;->closeEntry()V

    .line 166
    return-void
.end method
