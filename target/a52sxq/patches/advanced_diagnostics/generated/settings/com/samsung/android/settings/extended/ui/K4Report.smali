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

.field private static final RADIO:Ljava/util/regex/Pattern;

.field static final RESTART_NOTICE:Ljava/lang/String; = "After an unexpected restart, please also save a full Android bug report. It may contain private information. Review it before sharing."

.field private static final UNKNOWN:Ljava/lang/String; = "unavailable"


# direct methods
.method static constructor <clinit>()V
    .registers 17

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
    const-string v0, "(off_)?(baseline|reboot|recorder|standby_wifi|standby|display|wifi_fw|wifi_loss|data_loss|data_cause|sim[01]?_loss|elapsed_ms|uptime_ms|suspend_ms|airplane|subscriptions|wifi|wifi_network|data|sim[01]?|(radio|svc|ps|rej|pdn|rat|vrat)[01]|data_slot|data_on|screen|wake|call|battery|charging|thermal|font_scale|rotation|tuning|touch_sensitivity|property|default_home|default_dialer|doze|permission|abyss|dex|package_version|camera|hotspot|update|watch|status_icons)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/settings/extended/ui/K4Report;->EVENT_KEY:Ljava/util/regex/Pattern;

    .line 59
    const-string v0, "on|off|connected|disconnected|present|absent|interactive|active|idle|low|normal|same|changed|good|bad|begin|end|ok|recovering|stuck|in|out|emergency|suspended|unavailable|none|cause_[0-9]{1,6}|[2-5]g|wifi|unknown|[0-6]"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/settings/extended/ui/K4Report;->EVENT_VALUE:Ljava/util/regex/Pattern;

    .line 62
    const-string v15, "settings_helper_exit_reasons"

    const-string v16, "systemui_helper_exit_reasons"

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

    const-string v13, "settings_exit_reasons"

    const-string v14, "systemui_exit_reasons"

    filled-new-array/range {v1 .. v16}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/settings/extended/ui/K4Report;->KEYS:[Ljava/lang/String;

    .line 202
    const-string v0, "[a-z0-9_]+=[a-z0-9_,]+|[0-9]{1,13}\\t[a-z0-9_]+( (dir|slot|error|cause|reason|step|errno)=[A-Za-z0-9_-]+){0,4}"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/settings/extended/ui/K4Report;->RADIO:Ljava/util/regex/Pattern;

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

    .line 70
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

    .line 340
    :try_start_3
    invoke-virtual {p0}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object p0

    .line 341
    if-eqz p0, :cond_3f

    .line 342
    invoke-virtual {p0}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object p0

    const-string v1, "k4reports"

    invoke-interface {p0, v1}, Ljava/nio/file/Path;->resolve(Ljava/lang/String;)Ljava/nio/file/Path;

    move-result-object p0

    .line 343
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

    .line 344
    :cond_21
    :try_start_21
    sget-object v1, Ljava/nio/file/LinkOption;->NOFOLLOW_LINKS:Ljava/nio/file/LinkOption;

    filled-new-array {v1}, [Ljava/nio/file/LinkOption;

    move-result-object v1

    invoke-static {p0, v1}, Ljava/nio/file/Files;->isDirectory(Ljava/nio/file/Path;[Ljava/nio/file/LinkOption;)Z

    move-result v1

    if-eqz v1, :cond_37

    .line 345
    invoke-interface {p0}, Ljava/nio/file/Path;->toFile()Ljava/io/File;

    move-result-object p0

    const/4 v1, 0x0

    invoke-static {p0, v1}, Lcom/samsung/android/settings/extended/ui/K4Report;->prune(Ljava/io/File;Ljava/io/File;)V
    :try_end_35
    .catchall {:try_start_21 .. :try_end_35} :catchall_47

    .line 346
    monitor-exit v0

    return-void

    .line 344
    :cond_37
    :try_start_37
    new-instance p0, Ljava/io/IOException;

    const-string v1, "Invalid report cache"

    invoke-direct {p0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 341
    :cond_3f
    new-instance p0, Ljava/io/IOException;

    const-string v1, "Private cache unavailable"

    invoke-direct {p0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 339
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

    .line 376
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

    .line 380
    :try_start_3
    invoke-virtual {p0}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v1

    .line 381
    if-eqz v1, :cond_e2

    .line 382
    invoke-virtual {v1}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v1

    const-string v2, "k4reports"

    invoke-interface {v1, v2}, Ljava/nio/file/Path;->resolve(Ljava/lang/String;)Ljava/nio/file/Path;

    move-result-object v1

    .line 383
    sget-object v2, Ljava/nio/file/LinkOption;->NOFOLLOW_LINKS:Ljava/nio/file/LinkOption;

    filled-new-array {v2}, [Ljava/nio/file/LinkOption;

    move-result-object v2

    invoke-static {v1, v2}, Ljava/nio/file/Files;->exists(Ljava/nio/file/Path;[Ljava/nio/file/LinkOption;)Z

    move-result v2

    if-nez v2, :cond_30

    .line 384
    const-string v2, "rwx------"

    .line 385
    invoke-static {v2}, Ljava/nio/file/attribute/PosixFilePermissions;->fromString(Ljava/lang/String;)Ljava/util/Set;

    move-result-object v2

    .line 384
    invoke-static {v2}, Ljava/nio/file/attribute/PosixFilePermissions;->asFileAttribute(Ljava/util/Set;)Ljava/nio/file/attribute/FileAttribute;

    move-result-object v2

    filled-new-array {v2}, [Ljava/nio/file/attribute/FileAttribute;

    move-result-object v2

    invoke-static {v1, v2}, Ljava/nio/file/Files;->createDirectory(Ljava/nio/file/Path;[Ljava/nio/file/attribute/FileAttribute;)Ljava/nio/file/Path;

    .line 387
    :cond_30
    sget-object v2, Ljava/nio/file/LinkOption;->NOFOLLOW_LINKS:Ljava/nio/file/LinkOption;

    filled-new-array {v2}, [Ljava/nio/file/LinkOption;

    move-result-object v2

    invoke-static {v1, v2}, Ljava/nio/file/Files;->isDirectory(Ljava/nio/file/Path;[Ljava/nio/file/LinkOption;)Z

    move-result v2

    if-eqz v2, :cond_da

    .line 388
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

    .line 389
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

    .line 390
    invoke-static {v4}, Ljava/nio/file/attribute/PosixFilePermissions;->fromString(Ljava/lang/String;)Ljava/util/Set;

    move-result-object v4

    .line 389
    invoke-static {v4}, Ljava/nio/file/attribute/PosixFilePermissions;->asFileAttribute(Ljava/util/Set;)Ljava/nio/file/attribute/FileAttribute;

    move-result-object v4

    filled-new-array {v4}, [Ljava/nio/file/attribute/FileAttribute;

    move-result-object v4

    invoke-static {v3, v4}, Ljava/nio/file/Files;->createFile(Ljava/nio/file/Path;[Ljava/nio/file/attribute/FileAttribute;)Ljava/nio/file/Path;

    move-result-object v3

    .line 391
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

    .line 393
    :try_start_97
    invoke-static {p0, v3, p1}, Lcom/samsung/android/settings/extended/ui/K4Report;->write(Landroid/content/Context;Ljava/nio/file/Path;Ljava/lang/StringBuilder;)V

    .line 394
    invoke-static {v3}, Ljava/nio/file/Files;->size(Ljava/nio/file/Path;)J

    move-result-wide p0

    .line 395
    const-wide/16 v4, 0x0

    cmp-long v4, p0, v4

    if-lez v4, :cond_cd

    const-wide/32 v4, 0x1312d00

    cmp-long p0, p0, v4

    if-gez p0, :cond_cd

    .line 396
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

    .line 398
    :try_start_bb
    invoke-interface {v1}, Ljava/nio/file/Path;->toFile()Ljava/io/File;

    move-result-object p1

    invoke-static {p1, p0}, Lcom/samsung/android/settings/extended/ui/K4Report;->prune(Ljava/io/File;Ljava/io/File;)V
    :try_end_c2
    .catch Ljava/io/IOException; {:try_start_bb .. :try_end_c2} :catch_c8
    .catch Ljava/lang/RuntimeException; {:try_start_bb .. :try_end_c2} :catch_c8
    .catchall {:try_start_bb .. :try_end_c2} :catchall_d5

    .line 399
    nop

    .line 405
    :try_start_c3
    invoke-static {v3}, Ljava/nio/file/Files;->deleteIfExists(Ljava/nio/file/Path;)Z
    :try_end_c6
    .catchall {:try_start_c3 .. :try_end_c6} :catchall_ea

    .line 399
    monitor-exit v0

    return-object p0

    .line 400
    :catch_c8
    move-exception p0

    .line 401
    :try_start_c9
    invoke-static {v2}, Ljava/nio/file/Files;->deleteIfExists(Ljava/nio/file/Path;)Z

    .line 402
    throw p0

    .line 395
    :cond_cd
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Invalid report size"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_d5
    .catchall {:try_start_c9 .. :try_end_d5} :catchall_d5

    .line 405
    :catchall_d5
    move-exception p0

    :try_start_d6
    invoke-static {v3}, Ljava/nio/file/Files;->deleteIfExists(Ljava/nio/file/Path;)Z

    .line 406
    throw p0

    .line 387
    :cond_da
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Invalid report cache"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 381
    :cond_e2
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Private cache unavailable"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 379
    :catchall_ea
    move-exception p0

    monitor-exit v0
    :try_end_ec
    .catchall {:try_start_d6 .. :try_end_ec} :catchall_ea

    throw p0
.end method

.method private static local(Landroid/content/Context;Z)Ljava/lang/String;
    .registers 8

    .line 189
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

    .line 190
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

    .line 191
    :cond_2b
    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    array-length v2, v0

    const/4 v3, 0x0

    :goto_31
    if-ge v3, v2, :cond_5c

    aget-object v4, v0, v3

    .line 192
    if-eqz p1, :cond_50

    const-string v5, "boot_device_"

    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_47

    const-string v5, "previous_boot_device_"

    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_50

    .line 193
    :cond_47
    const-string v5, "[a-z0-9_]+=[a-zA-Z0-9._,: /-]+"

    invoke-virtual {v4, v5}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_59

    return-object v1

    .line 194
    :cond_50
    const-string v5, "[a-z0-9_]+=[a-zA-Z0-9._,:@=-]+"

    invoke-virtual {v4, v5}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v4
    :try_end_56
    .catch Ljava/lang/RuntimeException; {:try_start_5 .. :try_end_56} :catch_5e
    .catch Ljava/lang/LinkageError; {:try_start_5 .. :try_end_56} :catch_5e

    if-nez v4, :cond_59

    return-object v1

    .line 191
    :cond_59
    add-int/lit8 v3, v3, 0x1

    goto :goto_31

    .line 196
    :cond_5c
    return-object p0

    .line 190
    :cond_5d
    :goto_5d
    return-object v1

    .line 197
    :catch_5e
    move-exception p0

    .line 198
    return-object v1
.end method

.method private static prune(Ljava/io/File;Ljava/io/File;)V
    .registers 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 351
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p0

    .line 352
    if-eqz p0, :cond_ba

    .line 353
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const-wide/32 v2, 0x5265c00

    sub-long/2addr v0, v2

    .line 354
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 355
    array-length v3, p0

    const/4 v4, 0x0

    move v5, v4

    :goto_16
    if-ge v5, v3, :cond_b9

    aget-object v6, p0, v5

    .line 356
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

    .line 357
    :cond_32
    if-nez p1, :cond_54

    .line 358
    invoke-virtual {v6}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v7

    sget-object v8, Ljava/nio/file/LinkOption;->NOFOLLOW_LINKS:Ljava/nio/file/LinkOption;

    filled-new-array {v8}, [Ljava/nio/file/LinkOption;

    move-result-object v8

    invoke-static {v7, v8}, Ljava/nio/file/Files;->isDirectory(Ljava/nio/file/Path;[Ljava/nio/file/LinkOption;)Z

    move-result v7

    if-nez v7, :cond_4c

    .line 360
    invoke-virtual {v6}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v6

    invoke-static {v6}, Ljava/nio/file/Files;->deleteIfExists(Ljava/nio/file/Path;)Z

    .line 361
    goto :goto_b5

    .line 359
    :cond_4c
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Unexpected report directory"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 363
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

    .line 364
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

    .line 367
    :cond_7a
    move v7, v4

    .line 368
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

    .line 369
    :cond_96
    invoke-virtual {v2, v7, v6}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    .line 370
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

    .line 365
    :cond_ae
    :goto_ae
    invoke-virtual {v6}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v6

    invoke-static {v6}, Ljava/nio/file/Files;->deleteIfExists(Ljava/nio/file/Path;)Z

    .line 355
    :cond_b5
    :goto_b5
    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_16

    .line 373
    :cond_b9
    return-void

    .line 352
    :cond_ba
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Report cache cannot be listed"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static radio(Landroid/content/Context;)Ljava/lang/String;
    .registers 7

    .line 207
    const-string v0, "\n"

    const/4 v1, 0x0

    :try_start_3
    invoke-static {p0}, Lcom/samsung/android/settings/extended/ui/K4Radio;->summary(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    .line 208
    if-eqz p0, :cond_39

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_39

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    const/high16 v3, 0x10000

    if-gt v2, v3, :cond_39

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_1e

    goto :goto_39

    .line 209
    :cond_1e
    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    array-length v2, v0

    const/4 v3, 0x0

    :goto_24
    if-ge v3, v2, :cond_38

    aget-object v4, v0, v3

    sget-object v5, Lcom/samsung/android/settings/extended/ui/K4Report;->RADIO:Ljava/util/regex/Pattern;

    invoke-virtual {v5, v4}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v4

    invoke-virtual {v4}, Ljava/util/regex/Matcher;->matches()Z

    move-result v4
    :try_end_32
    .catch Ljava/lang/RuntimeException; {:try_start_3 .. :try_end_32} :catch_3a
    .catch Ljava/lang/LinkageError; {:try_start_3 .. :try_end_32} :catch_3a

    if-nez v4, :cond_35

    return-object v1

    :cond_35
    add-int/lit8 v3, v3, 0x1

    goto :goto_24

    .line 210
    :cond_38
    return-object p0

    .line 208
    :cond_39
    :goto_39
    return-object v1

    .line 211
    :catch_3a
    move-exception p0

    return-object v1
.end method

.method private static read(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .registers 21

    .line 75
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const-string v2, "unavailable"

    :try_start_6
    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v3
    :try_end_a
    .catch Ljava/lang/RuntimeException; {:try_start_6 .. :try_end_a} :catch_27b
    .catch Ljava/lang/LinkageError; {:try_start_6 .. :try_end_a} :catch_27b

    const/4 v4, 0x3

    const/16 v5, 0x8

    const/4 v6, 0x2

    const-string v7, "boot_count"

    const/4 v8, -0x1

    const/4 v9, 0x1

    const/4 v10, 0x0

    sparse-switch v3, :sswitch_data_27e

    :cond_16
    goto/16 :goto_94

    :sswitch_18
    :try_start_18
    invoke-virtual {v1, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_16

    move v3, v4

    goto/16 :goto_95

    :sswitch_21
    const-string v3, "settings_exit_reasons"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_16

    move v3, v5

    goto/16 :goto_95

    :sswitch_2c
    const-string v3, "power_saver"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_16

    const/4 v3, 0x5

    goto/16 :goto_95

    :sswitch_37
    const-string v3, "rom_release"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_16

    move v3, v10

    goto :goto_95

    :sswitch_41
    const-string v3, "thermal_status"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_16

    const/4 v3, 0x6

    goto :goto_95

    :sswitch_4b
    const-string v3, "sdk"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_16

    move v3, v6

    goto :goto_95

    :sswitch_55
    const-string v3, "systemui_helper_exit_reasons"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_16

    const/16 v3, 0xb

    goto :goto_95

    :sswitch_60
    const-string v3, "settings_helper_exit_reasons"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_16

    const/16 v3, 0xa

    goto :goto_95

    :sswitch_6b
    const-string v3, "memory"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_16

    const/4 v3, 0x7

    goto :goto_95

    :sswitch_75
    const-string v3, "systemui_exit_reasons"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_16

    const/16 v3, 0x9

    goto :goto_95

    :sswitch_80
    const-string v3, "elapsed_seconds"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_16

    const/4 v3, 0x4

    goto :goto_95

    :sswitch_8a
    const-string v3, "rom_commit"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_16

    move v3, v9

    goto :goto_95

    :goto_94
    move v3, v8

    :goto_95
    const-wide/16 v11, 0x0

    packed-switch v3, :pswitch_data_2b0

    .line 123
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    goto/16 :goto_1ff

    .line 103
    :pswitch_a0
    const-string v3, "_helper_"

    invoke-virtual {v1, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    .line 104
    const-string v4, "settings_"

    invoke-virtual {v1, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_b3

    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    goto :goto_b5

    :cond_b3
    const-string v1, "com.android.systemui"

    .line 106
    :goto_b5
    const-class v4, Landroid/app/ActivityManager;

    invoke-virtual {v0, v4}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/ActivityManager;

    .line 107
    invoke-virtual {v0, v1, v10, v10}, Landroid/app/ActivityManager;->getHistoricalProcessExitReasons(Ljava/lang/String;II)Ljava/util/List;

    move-result-object v0

    .line 108
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    .line 109
    nop

    .line 110
    move v6, v10

    move v7, v6

    :goto_c9
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v8

    if-ge v6, v8, :cond_142

    if-ge v7, v5, :cond_142

    .line 111
    invoke-interface {v0, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroid/app/ApplicationExitInfo;

    .line 112
    invoke-static {v8, v1}, Lcom/samsung/android/settings/extended/ui/K4Exits;->helper(Landroid/app/ApplicationExitInfo;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    .line 113
    if-eqz v13, :cond_df

    move v14, v9

    goto :goto_e0

    :cond_df
    move v14, v10

    :goto_e0
    if-eq v14, v3, :cond_e3

    goto :goto_13f

    .line 114
    :cond_e3
    add-int/lit8 v14, v7, 0x1

    if-lez v7, :cond_ec

    const/16 v7, 0x2c

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 115
    :cond_ec
    if-eqz v3, :cond_f7

    invoke-virtual {v4, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const/16 v13, 0x3a

    invoke-virtual {v7, v13}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 116
    :cond_f7
    invoke-virtual {v8}, Landroid/app/ApplicationExitInfo;->getTimestamp()J

    move-result-wide v15

    .line 117
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v17

    sub-long v17, v17, v15

    .line 118
    invoke-virtual {v8}, Landroid/app/ApplicationExitInfo;->getReason()I

    move-result v7

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    const/16 v8, 0x40

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v7

    cmp-long v8, v15, v11

    if-lez v8, :cond_139

    cmp-long v8, v17, v11

    if-gez v8, :cond_118

    goto :goto_139

    .line 119
    :cond_118
    const-wide/32 v15, 0xea60

    cmp-long v8, v17, v15

    if-gez v8, :cond_122

    const-string v8, "minute"

    goto :goto_13b

    :cond_122
    const-wide/32 v15, 0x36ee80

    cmp-long v8, v17, v15

    if-gez v8, :cond_12c

    const-string v8, "hour"

    goto :goto_13b

    :cond_12c
    const-wide/32 v15, 0x5265c00

    cmp-long v8, v17, v15

    if-gez v8, :cond_136

    const-string v8, "day"

    goto :goto_13b

    :cond_136
    const-string v8, "older"

    goto :goto_13b

    .line 118
    :cond_139
    :goto_139
    const-string v8, "unknown"

    :goto_13b
    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move v7, v14

    .line 110
    :goto_13f
    add-int/lit8 v6, v6, 0x1

    goto :goto_c9

    .line 121
    :cond_142
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->length()I

    move-result v0

    if-nez v0, :cond_14b

    const-string v0, "none_returned"

    goto :goto_14f

    :cond_14b
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_14f
    return-object v0

    .line 94
    :pswitch_150
    new-instance v1, Landroid/app/ActivityManager$MemoryInfo;

    invoke-direct {v1}, Landroid/app/ActivityManager$MemoryInfo;-><init>()V

    .line 95
    const-class v3, Landroid/app/ActivityManager;

    invoke-virtual {v0, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/ActivityManager;

    invoke-virtual {v0, v1}, Landroid/app/ActivityManager;->getMemoryInfo(Landroid/app/ActivityManager$MemoryInfo;)V

    .line 96
    iget-wide v3, v1, Landroid/app/ActivityManager$MemoryInfo;->totalMem:J

    cmp-long v0, v3, v11

    if-lez v0, :cond_19f

    iget-wide v3, v1, Landroid/app/ActivityManager$MemoryInfo;->availMem:J

    cmp-long v0, v3, v11

    if-gez v0, :cond_16d

    goto :goto_19f

    .line 97
    :cond_16d
    iget-wide v3, v1, Landroid/app/ActivityManager$MemoryInfo;->availMem:J

    const/16 v0, 0x14

    shr-long/2addr v3, v0

    iget-wide v5, v1, Landroid/app/ActivityManager$MemoryInfo;->totalMem:J

    shr-long/2addr v5, v0

    iget-boolean v0, v1, Landroid/app/ActivityManager$MemoryInfo;->lowMemory:Z

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "available_mib="

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " total_mib="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " low="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 96
    :cond_19f
    :goto_19f
    return-object v2

    .line 92
    :pswitch_1a0
    const-class v1, Landroid/os/PowerManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/PowerManager;

    invoke-virtual {v0}, Landroid/os/PowerManager;->getCurrentThermalStatus()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 90
    :pswitch_1b1
    const-class v1, Landroid/os/PowerManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/PowerManager;

    invoke-virtual {v0}, Landroid/os/PowerManager;->isPowerSaveMode()Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->toString(Z)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 88
    :pswitch_1c2
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    const-wide/16 v3, 0x3e8

    div-long/2addr v0, v3

    invoke-static {v0, v1}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 85
    :pswitch_1ce
    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    invoke-static {v0, v7, v8}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    .line 86
    if-gez v0, :cond_1d9

    goto :goto_1dd

    :cond_1d9
    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    :goto_1dd
    return-object v2

    .line 83
    :pswitch_1de
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 80
    :pswitch_1e5
    const-string v0, "ro.build.version.rom_commit"

    invoke-static {v0}, Landroid/os/SemSystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "[a-f0-9]{7,40}(-dirty)?"

    invoke-static {v0, v1}, Lcom/samsung/android/settings/extended/ui/K4Report;->checked(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 77
    :pswitch_1f2
    const-string v0, "ro.build.version.rom_release"

    invoke-static {v0}, Landroid/os/SemSystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "[0-9]{1,4}[.][0-9]{1,4}[.][0-9]{1,6}(-degoogled)?"

    invoke-static {v0, v1}, Lcom/samsung/android/settings/extended/ui/K4Report;->checked(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 123
    :goto_1ff
    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    .line 124
    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v3

    sparse-switch v3, :sswitch_data_2cc

    :cond_20a
    goto :goto_232

    :sswitch_20b
    const-string v3, "density_dpi"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_20a

    move v4, v9

    goto :goto_233

    :sswitch_215
    const-string v3, "rtl"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_20a

    goto :goto_233

    :sswitch_21e
    const-string v3, "font_scale"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_20a

    move v4, v10

    goto :goto_233

    :sswitch_228
    const-string v3, "language"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_20a

    move v4, v6

    goto :goto_233

    :goto_232
    move v4, v8

    :goto_233
    packed-switch v4, :pswitch_data_2de

    .line 136
    goto :goto_27a

    .line 134
    :pswitch_237
    invoke-virtual {v0}, Landroid/content/res/Configuration;->getLayoutDirection()I

    move-result v0

    if-ne v0, v9, :cond_23e

    goto :goto_23f

    :cond_23e
    move v9, v10

    :goto_23f
    invoke-static {v9}, Ljava/lang/Boolean;->toString(Z)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 132
    :pswitch_244
    invoke-virtual {v0}, Landroid/content/res/Configuration;->getLocales()Landroid/os/LocaleList;

    move-result-object v0

    invoke-virtual {v0, v10}, Landroid/os/LocaleList;->get(I)Ljava/util/Locale;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v0

    const-string v1, "[a-z]{2,3}"

    invoke-static {v0, v1}, Lcom/samsung/android/settings/extended/ui/K4Report;->checked(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 129
    :pswitch_257
    iget v1, v0, Landroid/content/res/Configuration;->densityDpi:I

    if-lez v1, :cond_261

    iget v0, v0, Landroid/content/res/Configuration;->densityDpi:I

    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    :cond_261
    return-object v2

    .line 126
    :pswitch_262
    iget v1, v0, Landroid/content/res/Configuration;->fontScale:F

    invoke-static {v1}, Ljava/lang/Float;->isFinite(F)Z

    move-result v1

    if-eqz v1, :cond_278

    iget v1, v0, Landroid/content/res/Configuration;->fontScale:F

    const/4 v3, 0x0

    cmpl-float v1, v1, v3

    if-lez v1, :cond_278

    .line 127
    iget v0, v0, Landroid/content/res/Configuration;->fontScale:F

    invoke-static {v0}, Ljava/lang/Float;->toString(F)Ljava/lang/String;

    move-result-object v2
    :try_end_277
    .catch Ljava/lang/RuntimeException; {:try_start_18 .. :try_end_277} :catch_27b
    .catch Ljava/lang/LinkageError; {:try_start_18 .. :try_end_277} :catch_27b

    goto :goto_279

    :cond_278
    nop

    .line 126
    :goto_279
    return-object v2

    .line 136
    :goto_27a
    return-object v2

    .line 139
    :catch_27b
    move-exception v0

    .line 141
    return-object v2

    nop

    :sswitch_data_27e
    .sparse-switch
        -0x62103d7a -> :sswitch_8a
        -0x5511f944 -> :sswitch_80
        -0x4dc031b6 -> :sswitch_75
        -0x403d42ff -> :sswitch_6b
        -0x1d9e489d -> :sswitch_60
        -0x20383bd -> :sswitch_55
        0x1bc3a -> :sswitch_4b
        0x517cd9a -> :sswitch_41
        0x2863b898 -> :sswitch_37
        0x2eb1c2db -> :sswitch_2c
        0x7428d72a -> :sswitch_21
        0x78827182 -> :sswitch_18
    .end sparse-switch

    :pswitch_data_2b0
    .packed-switch 0x0
        :pswitch_1f2
        :pswitch_1e5
        :pswitch_1de
        :pswitch_1ce
        :pswitch_1c2
        :pswitch_1b1
        :pswitch_1a0
        :pswitch_150
        :pswitch_a0
        :pswitch_a0
        :pswitch_a0
        :pswitch_a0
    .end packed-switch

    :sswitch_data_2cc
    .sparse-switch
        -0x602d6ca8 -> :sswitch_228
        -0x1d5d3ea6 -> :sswitch_21e
        0x1ba6a -> :sswitch_215
        0x69149586 -> :sswitch_20b
    .end sparse-switch

    :pswitch_data_2de
    .packed-switch 0x0
        :pswitch_262
        :pswitch_257
        :pswitch_244
        :pswitch_237
    .end packed-switch
.end method

.method static request(Landroid/content/Context;Ljava/lang/String;)Landroid/os/Bundle;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 179
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    .line 180
    const-string v0, "content://com.android.systemui.k4diagnostics"

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/content/ContentResolver;->acquireUnstableContentProviderClient(Landroid/net/Uri;)Landroid/content/ContentProviderClient;

    move-result-object p0

    .line 181
    const/4 v0, 0x0

    if-nez p0, :cond_12

    goto :goto_16

    :cond_12
    :try_start_12
    invoke-virtual {p0, p1, v0, v0}, Landroid/content/ContentProviderClient;->call(Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;

    move-result-object v0
    :try_end_16
    .catchall {:try_start_12 .. :try_end_16} :catchall_1c

    .line 182
    :goto_16
    if-eqz p0, :cond_1b

    invoke-virtual {p0}, Landroid/content/ContentProviderClient;->close()V

    .line 181
    :cond_1b
    return-object v0

    .line 179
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

    .line 215
    if-nez p0, :cond_5

    const-string p0, "unavailable"

    return-object p0

    .line 216
    :cond_5
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_e

    const-string p0, "empty"

    return-object p0

    .line 217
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

    .line 218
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

    .line 219
    const-string v7, "\t"

    invoke-virtual {v6, v7, v1}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v6

    .line 220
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

    .line 221
    const-string v9, "unknown|user|settings|samsung|patch|system"

    invoke-virtual {v8, v9}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v8

    if-nez v8, :cond_59

    goto/16 :goto_18b

    .line 222
    :cond_59
    const-string v8, "unknown"

    if-nez p1, :cond_70

    aget-object v9, v6, v3

    const-string v10, "call_window|owner_foreground|camera_other|user_switch|call_phase|audio_mode|mic_mute|comm_route|audio_gap"

    invoke-virtual {v9, v10}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_70

    aget-object v9, v6, v7

    .line 223
    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_70

    return-object v2

    .line 224
    :cond_70
    const/4 v9, 0x2

    if-eqz p1, :cond_86

    .line 225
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

    .line 226
    :cond_86
    const-string v10, "call_phase"

    aget-object v11, v6, v3

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_9b

    .line 227
    aget-object v6, v6, v9

    const-string v7, "idle|ringing|offhook|unknown"

    invoke-virtual {v6, v7}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_187

    return-object v2

    .line 228
    :cond_9b
    const-string v10, "audio_mode"

    aget-object v11, v6, v3

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_b0

    .line 229
    aget-object v6, v6, v9

    const-string v7, "normal|ringtone|call|communication|other|unknown"

    invoke-virtual {v6, v7}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_187

    return-object v2

    .line 230
    :cond_b0
    const-string v10, "mic_mute"

    aget-object v11, v6, v3

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    const-string v11, "on|off|unknown"

    if-eqz v10, :cond_c5

    .line 231
    aget-object v6, v6, v9

    invoke-virtual {v6, v11}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_187

    return-object v2

    .line 232
    :cond_c5
    const-string v10, "comm_route"

    aget-object v12, v6, v3

    invoke-virtual {v10, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_da

    .line 233
    aget-object v6, v6, v9

    const-string v7, "earpiece|speaker|wired|bluetooth|usb|other|none|unknown"

    invoke-virtual {v6, v7}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_187

    return-object v2

    .line 234
    :cond_da
    const-string v10, "audio_gap"

    aget-object v12, v6, v3

    invoke-virtual {v10, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_ef

    .line 235
    aget-object v6, v6, v9

    const-string v7, "dropped|unknown"

    invoke-virtual {v6, v7}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_187

    return-object v2

    .line 236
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

    .line 238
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

    .line 241
    :cond_11a
    const-string v7, "user_switch"

    aget-object v8, v6, v3

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_12f

    .line 242
    const-string v7, "changed"

    aget-object v6, v6, v9

    invoke-virtual {v7, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_187

    return-object v2

    .line 243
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

    .line 244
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

    .line 239
    :cond_161
    :goto_161
    aget-object v10, v6, v9

    const-string v11, "active|idle|observed_end|unknown"

    invoke-virtual {v10, v11}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_17d

    aget-object v9, v6, v9

    .line 240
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

    .line 237
    :cond_17e
    :goto_17e
    aget-object v6, v6, v9

    invoke-virtual {v6, v11}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_187

    return-object v2

    .line 218
    :cond_187
    :goto_187
    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_34

    .line 221
    :cond_18b
    :goto_18b
    return-object v2

    .line 246
    :cond_18c
    const-string p0, "received"

    return-object p0

    .line 217
    :cond_18f
    :goto_18f
    return-object v2
.end method

.method private static validate(Ljava/lang/String;)Ljava/lang/String;
    .registers 12

    .line 148
    if-nez p0, :cond_5

    const-string p0, "missing"

    return-object p0

    .line 149
    :cond_5
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const v1, 0x1e000

    if-le v0, v1, :cond_11

    const-string p0, "oversized"

    return-object p0

    .line 150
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

    .line 151
    :cond_25
    const/4 v2, -0x1

    invoke-virtual {p0, v0, v2}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object p0

    .line 152
    array-length v0, p0

    add-int/lit8 v0, v0, -0x3

    .line 153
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

    .line 154
    :cond_4e
    nop

    .line 155
    move v5, v2

    move v4, v3

    :goto_51
    if-gt v4, v0, :cond_94

    .line 156
    aget-object v6, p0, v4

    const-string v7, " "

    invoke-virtual {v6, v7, v2}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v6

    array-length v7, v6

    const/4 v8, 0x0

    :goto_5d
    if-ge v8, v7, :cond_91

    aget-object v9, v6, v8

    .line 157
    sget-object v10, Lcom/samsung/android/settings/extended/ui/K4Report;->FIELD:Ljava/util/regex/Pattern;

    invoke-virtual {v10, v9}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v10

    invoke-virtual {v10}, Ljava/util/regex/Matcher;->matches()Z

    move-result v10

    if-nez v10, :cond_6e

    return-object v1

    .line 158
    :cond_6e
    if-ne v4, v3, :cond_8e

    const-string v10, "events="

    invoke-virtual {v9, v10}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_8e

    .line 159
    const/4 v10, 0x7

    invoke-virtual {v9, v10}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v9

    .line 160
    if-ne v5, v2, :cond_8d

    const-string v5, "[0-9]{1,9}"

    invoke-virtual {v9, v5}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_88

    goto :goto_8d

    .line 161
    :cond_88
    invoke-static {v9}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    goto :goto_8e

    .line 160
    :cond_8d
    :goto_8d
    return-object v1

    .line 156
    :cond_8e
    :goto_8e
    add-int/lit8 v8, v8, 0x1

    goto :goto_5d

    .line 155
    :cond_91
    add-int/lit8 v4, v4, 0x1

    goto :goto_51

    .line 165
    :cond_94
    if-gez v5, :cond_97

    return-object v1

    .line 166
    :cond_97
    if-nez v5, :cond_9c

    const-string p0, "incomplete_no_events"

    goto :goto_9e

    :cond_9c
    const-string p0, "snapshot_received"

    :goto_9e
    return-object p0

    .line 153
    :cond_9f
    :goto_9f
    return-object v1

    .line 150
    :cond_a0
    :goto_a0
    return-object v1
.end method

.method private static write(Landroid/content/Context;Ljava/nio/file/Path;Ljava/lang/StringBuilder;)V
    .registers 33
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 250
    move-object/from16 v1, p0

    move-object/from16 v2, p2

    .line 251
    nop

    .line 254
    const/4 v3, 0x0

    const/4 v4, -0x1

    :try_start_7
    const-string v0, "snapshot"

    invoke-static {v1, v0}, Lcom/samsung/android/settings/extended/ui/K4Report;->request(Landroid/content/Context;Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v0

    .line 255
    if-eqz v0, :cond_5a

    .line 256
    const-string v5, "trace"

    invoke-virtual {v0, v5}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5
    :try_end_15
    .catch Landroid/os/RemoteException; {:try_start_7 .. :try_end_15} :catch_6d
    .catch Ljava/lang/RuntimeException; {:try_start_7 .. :try_end_15} :catch_6d
    .catch Ljava/lang/LinkageError; {:try_start_7 .. :try_end_15} :catch_6d

    .line 257
    :try_start_15
    const-string v6, "incident"

    invoke-virtual {v0, v6}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6
    :try_end_1b
    .catch Landroid/os/RemoteException; {:try_start_15 .. :try_end_1b} :catch_54
    .catch Ljava/lang/RuntimeException; {:try_start_15 .. :try_end_1b} :catch_54
    .catch Ljava/lang/LinkageError; {:try_start_15 .. :try_end_1b} :catch_54

    .line 258
    :try_start_1b
    const-string v7, "events"

    invoke-virtual {v0, v7}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7
    :try_end_21
    .catch Landroid/os/RemoteException; {:try_start_1b .. :try_end_21} :catch_4f
    .catch Ljava/lang/RuntimeException; {:try_start_1b .. :try_end_21} :catch_4f
    .catch Ljava/lang/LinkageError; {:try_start_1b .. :try_end_21} :catch_4f

    .line 259
    :try_start_21
    const-string v8, "rules"

    invoke-virtual {v0, v8}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8
    :try_end_27
    .catch Landroid/os/RemoteException; {:try_start_21 .. :try_end_27} :catch_4b
    .catch Ljava/lang/RuntimeException; {:try_start_21 .. :try_end_27} :catch_4b
    .catch Ljava/lang/LinkageError; {:try_start_21 .. :try_end_27} :catch_4b

    .line 260
    :try_start_27
    const-string v9, "events_lost"

    invoke-virtual {v0, v9, v4}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v9
    :try_end_2d
    .catch Landroid/os/RemoteException; {:try_start_27 .. :try_end_2d} :catch_48
    .catch Ljava/lang/RuntimeException; {:try_start_27 .. :try_end_2d} :catch_48
    .catch Ljava/lang/LinkageError; {:try_start_27 .. :try_end_2d} :catch_48

    .line 261
    :try_start_2d
    const-string v10, "rules_lost"

    invoke-virtual {v0, v10, v4}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v4
    :try_end_33
    .catch Landroid/os/RemoteException; {:try_start_2d .. :try_end_33} :catch_3d
    .catch Ljava/lang/RuntimeException; {:try_start_2d .. :try_end_33} :catch_3d
    .catch Ljava/lang/LinkageError; {:try_start_2d .. :try_end_33} :catch_3d

    move-object/from16 v29, v5

    move v5, v4

    move v4, v9

    move-object v9, v8

    move-object v8, v7

    move-object v7, v6

    move-object/from16 v6, v29

    goto :goto_5f

    .line 264
    :catch_3d
    move-exception v0

    move-object/from16 v29, v5

    move v5, v4

    move v4, v9

    move-object v9, v8

    move-object v8, v7

    move-object v7, v6

    move-object/from16 v6, v29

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

    .line 255
    :cond_5a
    move-object v6, v3

    move-object v7, v6

    move-object v8, v7

    move-object v9, v8

    move v5, v4

    .line 263
    :goto_5f
    :try_start_5f
    invoke-static {v6}, Lcom/samsung/android/settings/extended/ui/K4Report;->validate(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_63
    .catch Landroid/os/RemoteException; {:try_start_5f .. :try_end_63} :catch_6b
    .catch Ljava/lang/RuntimeException; {:try_start_5f .. :try_end_63} :catch_6b
    .catch Ljava/lang/LinkageError; {:try_start_5f .. :try_end_63} :catch_6b

    .line 266
    move-object v10, v9

    move-object v9, v8

    move-object v8, v7

    move-object v7, v6

    move v6, v5

    move v5, v4

    move-object v4, v0

    goto :goto_7c

    .line 264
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

    .line 265
    :goto_73
    const-string v0, "read_failed"

    move-object v10, v9

    move-object v9, v8

    move-object v8, v7

    move-object v7, v6

    move v6, v5

    move v5, v4

    move-object v4, v0

    .line 268
    :goto_7c
    :try_start_7c
    const-string v0, "previous"

    invoke-static {v1, v0}, Lcom/samsung/android/settings/extended/ui/K4Report;->request(Landroid/content/Context;Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v0

    .line 269
    if-eqz v0, :cond_93

    .line 270
    const-string v11, "events_previous"

    invoke-virtual {v0, v11}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    .line 271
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

    .line 269
    :cond_93
    move-object v0, v3

    .line 275
    :goto_94
    goto :goto_9d

    .line 273
    :catch_95
    move-exception v0

    .line 274
    const-string v0, ""

    move-object/from16 v29, v3

    move-object v3, v0

    move-object/from16 v0, v29

    .line 276
    :goto_9d
    new-instance v11, Ljava/lang/StringBuilder;

    const-string v12, "K4REPORT v1\n"

    invoke-direct {v11, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 277
    const-string v12, "systemui="

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    const/16 v13, 0xa

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 278
    const-string v12, "none"

    if-nez v8, :cond_b9

    move-object v14, v12

    goto :goto_bd

    :cond_b9
    invoke-static {v8}, Lcom/samsung/android/settings/extended/ui/K4Report;->validate(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    .line 279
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

    .line 281
    :cond_ce
    const-string v13, " lost=0 "

    invoke-virtual {v7, v13}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v13

    if-eqz v13, :cond_f2

    const-string v13, " gaps=0 "

    invoke-virtual {v7, v13}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v13

    if-eqz v13, :cond_f2

    .line 282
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

    .line 283
    :cond_f2
    const-string v13, "Some events were skipped or overwritten. The report is partial."

    invoke-virtual {v2, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_fd

    .line 280
    :cond_f8
    :goto_f8
    const-string v13, "No usable status bar samples. The ZIP still contains system details."

    invoke-virtual {v2, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 285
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

    .line 286
    const/4 v5, 0x1

    invoke-static {v1, v5}, Lcom/samsung/android/settings/extended/ui/K4Report;->local(Landroid/content/Context;Z)Ljava/lang/String;

    move-result-object v13

    const/4 v5, 0x0

    move/from16 v18, v6

    invoke-static {v1, v5}, Lcom/samsung/android/settings/extended/ui/K4Report;->local(Landroid/content/Context;Z)Ljava/lang/String;

    move-result-object v6

    move-object/from16 v19, v12

    invoke-static {v1}, Lcom/samsung/android/settings/extended/ui/K4Report;->radio(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v12

    .line 287
    move-object/from16 v20, v12

    invoke-static {v9, v5}, Lcom/samsung/android/settings/extended/ui/K4Report;->timeline(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v12

    move-object/from16 v22, v9

    const/4 v5, 0x1

    invoke-static {v10, v5}, Lcom/samsung/android/settings/extended/ui/K4Report;->timeline(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v9

    .line 289
    if-nez v3, :cond_130

    goto :goto_135

    :cond_130
    const/4 v5, 0x0

    invoke-static {v3, v5}, Lcom/samsung/android/settings/extended/ui/K4Report;->timeline(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v19

    :goto_135
    move-object/from16 v5, v19

    .line 290
    nop

    .line 291
    const-wide/16 v23, -0x1

    if-eqz v0, :cond_14d

    move-object/from16 v19, v3

    :try_start_13e
    const-string v3, "[0-9]{1,12}"

    invoke-virtual {v0, v3}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_14f

    invoke-static {v0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v23
    :try_end_14a
    .catch Ljava/lang/NumberFormatException; {:try_start_13e .. :try_end_14a} :catch_14b

    goto :goto_14f

    .line 292
    :catch_14b
    move-exception v0

    goto :goto_14f

    .line 291
    :cond_14d
    move-object/from16 v19, v3

    .line 292
    :cond_14f
    :goto_14f
    nop

    .line 293
    const-string v0, "boot="

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "unavailable"

    move-object/from16 v25, v3

    const-string v3, "received"

    move-object/from16 v26, v10

    if-nez v13, :cond_163

    move-object/from16 v10, v25

    goto :goto_164

    :cond_163
    move-object v10, v3

    :goto_164
    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v10, 0xa

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 294
    const-string v10, "state="

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    if-nez v6, :cond_179

    move-object/from16 v10, v25

    goto :goto_17a

    :cond_179
    move-object v10, v3

    :goto_17a
    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v10, 0xa

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 295
    const-string v10, "radio="

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    if-nez v20, :cond_18f

    move-object/from16 v10, v25

    goto :goto_190

    :cond_18f
    move-object v10, v3

    :goto_190
    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v10, 0xa

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 296
    const-string v10, "events="

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v10, 0xa

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 297
    const-string v10, "events_lost="

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    if-gez v17, :cond_1b5

    move-object/from16 v10, v25

    goto :goto_1b9

    :cond_1b5
    invoke-static/range {v17 .. v17}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v10

    :goto_1b9
    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v10, 0xa

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 298
    const-string v10, "rules_lost="

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    if-gez v18, :cond_1ce

    move-object/from16 v10, v25

    goto :goto_1d2

    :cond_1ce
    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v10

    :goto_1d2
    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v10, 0xa

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 299
    const-string v10, "rules="

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v10, 0xa

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 301
    if-eqz v19, :cond_223

    const-string v0, "events_previous="

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 302
    const-string v10, "events_previous_boot_utc_minute="

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-wide/16 v27, 0x0

    cmp-long v10, v23, v27

    if-gez v10, :cond_20a

    move-object/from16 v10, v25

    goto :goto_214

    :cond_20a
    const-wide/16 v27, 0x3c

    rem-long v27, v23, v27

    sub-long v23, v23, v27

    invoke-static/range {v23 .. v24}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v10

    :goto_214
    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v10, 0xa

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 303
    const-string v10, "events_previous_scope=last_recorded_boot\n"

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 304
    :cond_223
    if-nez v17, :cond_23b

    if-eqz v26, :cond_229

    if-nez v18, :cond_23b

    :cond_229
    if-eqz v13, :cond_23b

    if-eqz v6, :cond_23b

    .line 305
    invoke-virtual {v3, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_23b

    const-string v0, "invalid"

    invoke-virtual {v0, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_240

    .line 306
    :cond_23b
    const-string v0, " Some diagnostic sections are incomplete. See summary.txt."

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 309
    :cond_240
    if-eqz v13, :cond_280

    .line 310
    const-string v0, "\n"

    invoke-virtual {v13, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    array-length v10, v0

    move-object/from16 v17, v0

    const/4 v0, 0x0

    :goto_24c
    if-ge v0, v10, :cond_280

    move/from16 v18, v0

    aget-object v0, v17, v18

    .line 311
    move/from16 v23, v10

    const-string v10, "boot_reason="

    invoke-virtual {v0, v10}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v24

    if-eqz v24, :cond_27b

    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v10

    invoke-virtual {v0, v10}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->unexpected(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_27b

    .line 312
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->length()I

    move-result v0

    if-lez v0, :cond_275

    const/16 v0, 0x20

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 313
    :cond_275
    const-string v0, "After an unexpected restart, please also save a full Android bug report. It may contain private information. Review it before sharing."

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 314
    goto :goto_280

    .line 310
    :cond_27b
    add-int/lit8 v0, v18, 0x1

    move/from16 v10, v23

    goto :goto_24c

    .line 318
    :cond_280
    :goto_280
    sget-object v0, Lcom/samsung/android/settings/extended/ui/K4Report;->KEYS:[Ljava/lang/String;

    array-length v2, v0

    const/4 v10, 0x0

    :goto_284
    if-ge v10, v2, :cond_2ad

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

    goto :goto_284

    .line 319
    :cond_2ad
    invoke-static {v1}, Lcom/samsung/android/settings/extended/ui/K4DeviceFacts;->summary(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 320
    const-string v0, "Values describe export time. SystemUI history is bounded and may have gaps or losses.\n"

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 321
    const-string v1, "Missing or empty history cannot rule out failures. This report does not determine cause.\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 322
    const-string v1, "Up to eight exits per host, reason@age at export. History can predate capture. boot.txt includes crash lines from the previous boot (fixed kernel crash and reset patterns only).\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 323
    const-string v1, "The private cache keeps up to four reports and prunes files older than one day on export.\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 324
    new-instance v1, Ljava/util/zip/ZipOutputStream;

    const/4 v2, 0x1

    new-array v0, v2, [Ljava/nio/file/OpenOption;

    sget-object v2, Ljava/nio/file/StandardOpenOption;->WRITE:Ljava/nio/file/StandardOpenOption;

    const/16 v21, 0x0

    aput-object v2, v0, v21

    move-object/from16 v2, p1

    invoke-static {v2, v0}, Ljava/nio/file/Files;->newOutputStream(Ljava/nio/file/Path;[Ljava/nio/file/OpenOption;)Ljava/io/OutputStream;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/util/zip/ZipOutputStream;-><init>(Ljava/io/OutputStream;)V

    .line 325
    :try_start_2df
    const-string v0, "summary.txt"

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v0, v2}, Lcom/samsung/android/settings/extended/ui/K4Report;->writeEntry(Ljava/util/zip/ZipOutputStream;Ljava/lang/String;Ljava/lang/String;)V

    .line 326
    invoke-virtual {v15, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2f6

    const-string v0, "incomplete_no_events"

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2fb

    .line 327
    :cond_2f6
    const-string v0, "systemui.txt"

    invoke-static {v1, v0, v7}, Lcom/samsung/android/settings/extended/ui/K4Report;->writeEntry(Ljava/util/zip/ZipOutputStream;Ljava/lang/String;Ljava/lang/String;)V

    .line 329
    :cond_2fb
    invoke-virtual {v15, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_306

    const-string v0, "incident.txt"

    invoke-static {v1, v0, v8}, Lcom/samsung/android/settings/extended/ui/K4Report;->writeEntry(Ljava/util/zip/ZipOutputStream;Ljava/lang/String;Ljava/lang/String;)V

    .line 330
    :cond_306
    if-eqz v13, :cond_30d

    const-string v0, "boot.txt"

    invoke-static {v1, v0, v13}, Lcom/samsung/android/settings/extended/ui/K4Report;->writeEntry(Ljava/util/zip/ZipOutputStream;Ljava/lang/String;Ljava/lang/String;)V

    .line 331
    :cond_30d
    if-eqz v6, :cond_314

    const-string v0, "state.txt"

    invoke-static {v1, v0, v6}, Lcom/samsung/android/settings/extended/ui/K4Report;->writeEntry(Ljava/util/zip/ZipOutputStream;Ljava/lang/String;Ljava/lang/String;)V

    .line 332
    :cond_314
    if-eqz v20, :cond_31d

    const-string v0, "radio.txt"

    move-object/from16 v2, v20

    invoke-static {v1, v0, v2}, Lcom/samsung/android/settings/extended/ui/K4Report;->writeEntry(Ljava/util/zip/ZipOutputStream;Ljava/lang/String;Ljava/lang/String;)V

    .line 333
    :cond_31d
    invoke-virtual {v3, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_32a

    const-string v0, "events.txt"

    move-object/from16 v8, v22

    invoke-static {v1, v0, v8}, Lcom/samsung/android/settings/extended/ui/K4Report;->writeEntry(Ljava/util/zip/ZipOutputStream;Ljava/lang/String;Ljava/lang/String;)V

    .line 334
    :cond_32a
    invoke-virtual {v3, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_337

    const-string v0, "rules.txt"

    move-object/from16 v9, v26

    invoke-static {v1, v0, v9}, Lcom/samsung/android/settings/extended/ui/K4Report;->writeEntry(Ljava/util/zip/ZipOutputStream;Ljava/lang/String;Ljava/lang/String;)V

    .line 335
    :cond_337
    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_344

    const-string v0, "events_previous.txt"

    move-object/from16 v3, v19

    invoke-static {v1, v0, v3}, Lcom/samsung/android/settings/extended/ui/K4Report;->writeEntry(Ljava/util/zip/ZipOutputStream;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_344
    .catchall {:try_start_2df .. :try_end_344} :catchall_348

    .line 336
    :cond_344
    invoke-virtual {v1}, Ljava/util/zip/ZipOutputStream;->close()V

    .line 337
    return-void

    .line 324
    :catchall_348
    move-exception v0

    move-object v2, v0

    :try_start_34a
    invoke-virtual {v1}, Ljava/util/zip/ZipOutputStream;->close()V
    :try_end_34d
    .catchall {:try_start_34a .. :try_end_34d} :catchall_34e

    goto :goto_352

    :catchall_34e
    move-exception v0

    invoke-virtual {v2, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_352
    throw v2
.end method

.method private static writeEntry(Ljava/util/zip/ZipOutputStream;Ljava/lang/String;Ljava/lang/String;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 170
    new-instance v0, Ljava/util/zip/ZipEntry;

    invoke-direct {v0, p1}, Ljava/util/zip/ZipEntry;-><init>(Ljava/lang/String;)V

    .line 171
    const-wide/16 v1, 0x0

    invoke-virtual {v0, v1, v2}, Ljava/util/zip/ZipEntry;->setTime(J)V

    .line 172
    invoke-virtual {p0, v0}, Ljava/util/zip/ZipOutputStream;->putNextEntry(Ljava/util/zip/ZipEntry;)V

    .line 173
    sget-object p1, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-virtual {p2, p1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/util/zip/ZipOutputStream;->write([B)V

    .line 174
    invoke-virtual {p0}, Ljava/util/zip/ZipOutputStream;->closeEntry()V

    .line 175
    return-void
.end method
