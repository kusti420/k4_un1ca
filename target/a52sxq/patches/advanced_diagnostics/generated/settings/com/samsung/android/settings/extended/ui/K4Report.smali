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

    .line 45
    const-string v0, "k4-[a-f0-9]{8}-[a-f0-9]{4}-[a-f0-9]{4}-[a-f0-9]{4}-[a-f0-9]{12}[.](zip|part)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/settings/extended/ui/K4Report;->MANAGED:Ljava/util/regex/Pattern;

    .line 47
    const-string v0, "(active|lost|events|gaps|sampledOut|rows|startElapsed|nowElapsed|seq|ms|id|res|container|width|measured|icons|budget|wanted|shown|inBounds|blocked|ignored|dots|hiddenParent|clipped|partial|zero|batteryWidth|batteryMeasured|batteryVisible|clockPair|rtl|height|parent|spec|field|vis)=-?[0-9]{1,16}|(alpha|value|x)=-?[0-9]{1,12}([.][0-9]{1,12})?(E-?[0-9]{1,3})?|kind=(row|measure|write)|check=(bad_counts|no_eligible|ancestor_hidden|zero_budget|none_visible|hidden_or_clipped|overflow_or_dot|ok)|(children|screen|boxes)=(none|[-0-9,;]{1,8192})|callers=(unknown|((android|com[.]android[.]systemui)[.][A-Za-z0-9_.$<>-]+@-?[0-9]{1,10},?){1,4})"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/settings/extended/ui/K4Report;->FIELD:Ljava/util/regex/Pattern;

    .line 56
    const-string v0, "(off_)?(standby_wifi|standby_why|standby|display|wifi_fw|wifi_dp|wifi_valid|wifi_restart|default_net|wifi_loss|data_loss|data_cause|data_flow|sim[01]?_loss|mo_(sim|svc|radio|rej|sig)[01]|mo_(data|cause)[01]?|mo_more_(data[01]?|(sim|svc|radio|rej)[01])|log_(sim_error[01]|card[01]|radio[01]|radio_off[01]?|held[01]|sim_slots|modem|rild|read)|elapsed_ms|uptime_ms|suspend_ms|airplane|subscriptions|wifi|wifi_network|data|sim[01]?|(radio|svc|ps|rej|pdn|rat|vrat)[01]|data_slot|data_on|screen|wake|call|battery|sim_boot|wifi_off|wifi_rx|drain|charging|thermal|font_scale|rotation|tuning|touch_sensitivity|property|default_home|default_dialer|doze|permission|abyss|dex|package_version|camera|hotspot|update|watch|status_icons|baseline|reboot|recorder)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/settings/extended/ui/K4Report;->EVENT_KEY:Ljava/util/regex/Pattern;

    .line 57
    const-string v0, "on|off|connected|disconnected|present|absent|interactive|active|idle|yes|no|partial|captive|cellular|vpn|other|restarting|recovered|failed|low|normal|same|changed|good|bad|begin|end|ok|recovering|stuck|after_call|skipped|cut|in|out|emergency|suspended|unavailable|none|charging|hotspot|call|audio|denied|(cause|reason|count)_[0-9]{1,6}(_ago_[0-9]{1,7})?|(present|absent|error|on|off|unavailable|card_swap|sim_count_unreadable|cp_[a-z_]+|modem_[a-z_]+)_ago_[0-9]{1,7}|no_rx|unvalidated|level_([0-4]_ago_[0-9]{1,7}|unknown)_rat_([2-5]g|unknown)|[2-5]g|wifi|unknown|[0-6]"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/settings/extended/ui/K4Report;->EVENT_VALUE:Ljava/util/regex/Pattern;

    .line 58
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

    .line 219
    const-string v0, "[a-z0-9_]+=[a-z0-9_,]+|[0-9]{1,13}\\t[a-z0-9_]+( (dir|slot|error|cause|reason|state|step|errno)=[A-Za-z0-9_-]+){0,4}"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/settings/extended/ui/K4Report;->RADIO:Ljava/util/regex/Pattern;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static anr(Landroid/content/Context;)Ljava/lang/String;
    .registers 1

    .line 238
    :try_start_0
    invoke-static {p0}, Lcom/samsung/android/settings/extended/ui/K4Anr;->report(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0
    :try_end_4
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_4} :catch_5
    .catch Ljava/lang/LinkageError; {:try_start_0 .. :try_end_4} :catch_5

    return-object p0

    .line 239
    :catch_5
    move-exception p0

    const-string p0, "K4ANR v1\nstatus=unavailable\n"

    return-object p0
.end method

.method private static checked(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 66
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

    .line 413
    :try_start_3
    invoke-virtual {p0}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object p0

    .line 414
    if-eqz p0, :cond_3f

    .line 415
    invoke-virtual {p0}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object p0

    const-string v1, "k4reports"

    invoke-interface {p0, v1}, Ljava/nio/file/Path;->resolve(Ljava/lang/String;)Ljava/nio/file/Path;

    move-result-object p0

    .line 416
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

    .line 417
    :cond_21
    :try_start_21
    sget-object v1, Ljava/nio/file/LinkOption;->NOFOLLOW_LINKS:Ljava/nio/file/LinkOption;

    filled-new-array {v1}, [Ljava/nio/file/LinkOption;

    move-result-object v1

    invoke-static {p0, v1}, Ljava/nio/file/Files;->isDirectory(Ljava/nio/file/Path;[Ljava/nio/file/LinkOption;)Z

    move-result v1

    if-eqz v1, :cond_37

    .line 418
    invoke-interface {p0}, Ljava/nio/file/Path;->toFile()Ljava/io/File;

    move-result-object p0

    const/4 v1, 0x0

    invoke-static {p0, v1}, Lcom/samsung/android/settings/extended/ui/K4Report;->prune(Ljava/io/File;Ljava/io/File;)V
    :try_end_35
    .catchall {:try_start_21 .. :try_end_35} :catchall_47

    .line 419
    monitor-exit v0

    return-void

    .line 417
    :cond_37
    :try_start_37
    new-instance p0, Ljava/io/IOException;

    const-string v1, "Invalid report cache"

    invoke-direct {p0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 414
    :cond_3f
    new-instance p0, Ljava/io/IOException;

    const-string v1, "Private cache unavailable"

    invoke-direct {p0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 412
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

    .line 449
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

    .line 453
    :try_start_3
    invoke-virtual {p0}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v1

    .line 454
    if-eqz v1, :cond_e2

    .line 455
    invoke-virtual {v1}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v1

    const-string v2, "k4reports"

    invoke-interface {v1, v2}, Ljava/nio/file/Path;->resolve(Ljava/lang/String;)Ljava/nio/file/Path;

    move-result-object v1

    .line 456
    sget-object v2, Ljava/nio/file/LinkOption;->NOFOLLOW_LINKS:Ljava/nio/file/LinkOption;

    filled-new-array {v2}, [Ljava/nio/file/LinkOption;

    move-result-object v2

    invoke-static {v1, v2}, Ljava/nio/file/Files;->exists(Ljava/nio/file/Path;[Ljava/nio/file/LinkOption;)Z

    move-result v2

    if-nez v2, :cond_30

    .line 457
    const-string v2, "rwx------"

    .line 458
    invoke-static {v2}, Ljava/nio/file/attribute/PosixFilePermissions;->fromString(Ljava/lang/String;)Ljava/util/Set;

    move-result-object v2

    .line 457
    invoke-static {v2}, Ljava/nio/file/attribute/PosixFilePermissions;->asFileAttribute(Ljava/util/Set;)Ljava/nio/file/attribute/FileAttribute;

    move-result-object v2

    filled-new-array {v2}, [Ljava/nio/file/attribute/FileAttribute;

    move-result-object v2

    invoke-static {v1, v2}, Ljava/nio/file/Files;->createDirectory(Ljava/nio/file/Path;[Ljava/nio/file/attribute/FileAttribute;)Ljava/nio/file/Path;

    .line 460
    :cond_30
    sget-object v2, Ljava/nio/file/LinkOption;->NOFOLLOW_LINKS:Ljava/nio/file/LinkOption;

    filled-new-array {v2}, [Ljava/nio/file/LinkOption;

    move-result-object v2

    invoke-static {v1, v2}, Ljava/nio/file/Files;->isDirectory(Ljava/nio/file/Path;[Ljava/nio/file/LinkOption;)Z

    move-result v2

    if-eqz v2, :cond_da

    .line 461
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

    .line 462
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

    .line 463
    invoke-static {v4}, Ljava/nio/file/attribute/PosixFilePermissions;->fromString(Ljava/lang/String;)Ljava/util/Set;

    move-result-object v4

    .line 462
    invoke-static {v4}, Ljava/nio/file/attribute/PosixFilePermissions;->asFileAttribute(Ljava/util/Set;)Ljava/nio/file/attribute/FileAttribute;

    move-result-object v4

    filled-new-array {v4}, [Ljava/nio/file/attribute/FileAttribute;

    move-result-object v4

    invoke-static {v3, v4}, Ljava/nio/file/Files;->createFile(Ljava/nio/file/Path;[Ljava/nio/file/attribute/FileAttribute;)Ljava/nio/file/Path;

    move-result-object v3

    .line 464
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

    .line 466
    :try_start_97
    invoke-static {p0, v3, p1}, Lcom/samsung/android/settings/extended/ui/K4Report;->write(Landroid/content/Context;Ljava/nio/file/Path;Ljava/lang/StringBuilder;)V

    .line 467
    invoke-static {v3}, Ljava/nio/file/Files;->size(Ljava/nio/file/Path;)J

    move-result-wide p0

    .line 468
    const-wide/16 v4, 0x0

    cmp-long v4, p0, v4

    if-lez v4, :cond_cd

    const-wide/32 v4, 0x1312d00

    cmp-long p0, p0, v4

    if-gez p0, :cond_cd

    .line 469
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

    .line 471
    :try_start_bb
    invoke-interface {v1}, Ljava/nio/file/Path;->toFile()Ljava/io/File;

    move-result-object p1

    invoke-static {p1, p0}, Lcom/samsung/android/settings/extended/ui/K4Report;->prune(Ljava/io/File;Ljava/io/File;)V
    :try_end_c2
    .catch Ljava/io/IOException; {:try_start_bb .. :try_end_c2} :catch_c8
    .catch Ljava/lang/RuntimeException; {:try_start_bb .. :try_end_c2} :catch_c8
    .catchall {:try_start_bb .. :try_end_c2} :catchall_d5

    .line 472
    nop

    .line 478
    :try_start_c3
    invoke-static {v3}, Ljava/nio/file/Files;->deleteIfExists(Ljava/nio/file/Path;)Z
    :try_end_c6
    .catchall {:try_start_c3 .. :try_end_c6} :catchall_ea

    .line 472
    monitor-exit v0

    return-object p0

    .line 473
    :catch_c8
    move-exception p0

    .line 474
    :try_start_c9
    invoke-static {v2}, Ljava/nio/file/Files;->deleteIfExists(Ljava/nio/file/Path;)Z

    .line 475
    throw p0

    .line 468
    :cond_cd
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Invalid report size"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_d5
    .catchall {:try_start_c9 .. :try_end_d5} :catchall_d5

    .line 478
    :catchall_d5
    move-exception p0

    :try_start_d6
    invoke-static {v3}, Ljava/nio/file/Files;->deleteIfExists(Ljava/nio/file/Path;)Z

    .line 479
    throw p0

    .line 460
    :cond_da
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Invalid report cache"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 454
    :cond_e2
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Private cache unavailable"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 452
    :catchall_ea
    move-exception p0

    monitor-exit v0
    :try_end_ec
    .catchall {:try_start_d6 .. :try_end_ec} :catchall_ea

    throw p0
.end method

.method private static known(Ljava/lang/String;Z)Z
    .registers 9

    .line 257
    const-string v0, "\t"

    const/4 v1, -0x1

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object p0

    .line 258
    array-length v0, p0

    const/4 v1, 0x4

    const/4 v2, 0x0

    if-ne v0, v1, :cond_181

    aget-object v0, p0, v2

    const-string v1, "[0-9]{1,16}"

    invoke-virtual {v0, v1}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_181

    const/4 v0, 0x3

    aget-object v1, p0, v0

    .line 259
    const-string v3, "unknown|user|settings|samsung|patch|system"

    invoke-virtual {v1, v3}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_23

    goto/16 :goto_181

    .line 260
    :cond_23
    const-string v1, "unknown"

    const/4 v3, 0x1

    if-nez p1, :cond_3b

    aget-object v4, p0, v3

    const-string v5, "call_window|owner_foreground|camera_other|user_switch|call_phase|audio_mode|mic_mute|comm_route|audio_gap"

    invoke-virtual {v4, v5}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_3b

    aget-object v4, p0, v0

    .line 261
    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_3b

    return v2

    .line 262
    :cond_3b
    const/4 v4, 0x2

    if-eqz p1, :cond_51

    .line 263
    aget-object p1, p0, v3

    invoke-static {p1}, Lcom/samsung/android/settings/extended/ui/K4RuleIds;->valid(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_50

    aget-object p0, p0, v4

    const-string p1, "info|warn|error|critical"

    invoke-virtual {p0, p1}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_180

    :cond_50
    return v2

    .line 264
    :cond_51
    aget-object p1, p0, v3

    const-string v5, "freeze|freeze_(focus|input_focus|top|top[1-8]|top_more|consumers|resumed|transition)"

    invoke-virtual {p1, v5}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_6e

    .line 265
    aget-object p1, p0, v4

    const-string v4, "requested|saved|failed|yes|none|unavailable|idle|running|(launcher|recents|systemui|shade|statusbar|navbar|keyboard|wallpaper|bouncer|recents_input|pip_input|settings|camera|gallery|edge_panel|monitor|other)_(full|part)_(focus|nofocus)_(overlay|window)|(launcher|recents|systemui|shade|statusbar|navbar|keyboard|wallpaper|bouncer|recents_input|pip_input|settings|camera|gallery|edge_panel|monitor|other|pip)(_(launcher|recents|systemui|shade|statusbar|navbar|keyboard|wallpaper|bouncer|recents_input|pip_input|settings|camera|gallery|edge_panel|monitor|other|pip)){0,3}"

    invoke-virtual {p1, v4}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_6d

    aget-object p0, p0, v0

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_180

    :cond_6d
    return v2

    .line 266
    :cond_6e
    const-string p1, "call_phase"

    aget-object v5, p0, v3

    invoke-virtual {p1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_83

    .line 267
    aget-object p0, p0, v4

    const-string p1, "idle|ringing|offhook|unknown"

    invoke-virtual {p0, p1}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_180

    return v2

    .line 268
    :cond_83
    const-string p1, "audio_mode"

    aget-object v5, p0, v3

    invoke-virtual {p1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_98

    .line 269
    aget-object p0, p0, v4

    const-string p1, "normal|ringtone|call|communication|other|unknown"

    invoke-virtual {p0, p1}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_180

    return v2

    .line 270
    :cond_98
    const-string p1, "mic_mute"

    aget-object v5, p0, v3

    invoke-virtual {p1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    const-string v5, "on|off|unknown"

    if-eqz p1, :cond_ad

    .line 271
    aget-object p0, p0, v4

    invoke-virtual {p0, v5}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_180

    return v2

    .line 272
    :cond_ad
    const-string p1, "comm_route"

    aget-object v6, p0, v3

    invoke-virtual {p1, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_c2

    .line 273
    aget-object p0, p0, v4

    const-string p1, "earpiece|speaker|wired|bluetooth|usb|other|none|unknown"

    invoke-virtual {p0, p1}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_180

    return v2

    .line 274
    :cond_c2
    const-string p1, "audio_gap"

    aget-object v6, p0, v3

    invoke-virtual {p1, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_d7

    .line 275
    aget-object p0, p0, v4

    const-string p1, "dropped|unknown"

    invoke-virtual {p0, p1}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_180

    return v2

    .line 276
    :cond_d7
    const-string p1, "owner_foreground"

    aget-object v6, p0, v3

    invoke-virtual {p1, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_177

    const-string p1, "call_window"

    aget-object v6, p0, v3

    invoke-virtual {p1, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_ed

    goto/16 :goto_177

    .line 278
    :cond_ed
    const-string p1, "camera_other"

    aget-object v5, p0, v3

    invoke-virtual {p1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_15a

    const-string p1, "camera"

    aget-object v5, p0, v3

    invoke-virtual {p1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_102

    goto :goto_15a

    .line 281
    :cond_102
    const-string p1, "user_switch"

    aget-object v0, p0, v3

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_117

    .line 282
    aget-object p0, p0, v4

    const-string p1, "changed"

    invoke-virtual {p0, p1}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_180

    return v2

    .line 283
    :cond_117
    aget-object p1, p0, v3

    const-string v0, "drain_s|drain_q0|drain_q1|drain_c0|drain_c1"

    invoke-virtual {p1, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result p1

    const-string v0, "[0-9]{1,10}"

    if-eqz p1, :cond_12a

    .line 284
    aget-object p0, p0, v4

    invoke-virtual {p0, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result p0

    return p0

    .line 285
    :cond_12a
    sget-object p1, Lcom/samsung/android/settings/extended/ui/K4Report;->EVENT_KEY:Ljava/util/regex/Pattern;

    aget-object v1, p0, v3

    invoke-virtual {p1, v1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/regex/Matcher;->matches()Z

    move-result p1

    if-eqz p1, :cond_159

    aget-object p1, p0, v3

    const-string v1, "off_"

    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_14b

    aget-object p0, p0, v4

    .line 286
    invoke-virtual {p0, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_159

    goto :goto_180

    :cond_14b
    sget-object p1, Lcom/samsung/android/settings/extended/ui/K4Report;->EVENT_VALUE:Ljava/util/regex/Pattern;

    aget-object p0, p0, v4

    invoke-virtual {p1, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/regex/Matcher;->matches()Z

    move-result p0

    if-nez p0, :cond_180

    :cond_159
    return v2

    .line 279
    :cond_15a
    :goto_15a
    aget-object p1, p0, v4

    const-string v5, "active|observed_end|unknown|idle"

    invoke-virtual {p1, v5}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_176

    aget-object p1, p0, v4

    .line 280
    const-string v4, "observed_end"

    invoke-virtual {v4, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_180

    aget-object p0, p0, v0

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_180

    :cond_176
    return v2

    .line 277
    :cond_177
    :goto_177
    aget-object p0, p0, v4

    invoke-virtual {p0, v5}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_180

    return v2

    .line 287
    :cond_180
    :goto_180
    return v3

    .line 259
    :cond_181
    :goto_181
    return v2
.end method

.method private static local(Landroid/content/Context;Z[I)Ljava/lang/String;
    .registers 9

    .line 185
    const/4 v0, 0x0

    if-eqz p1, :cond_8

    :try_start_3
    invoke-static {p0}, Lcom/samsung/android/settings/extended/ui/K4Boot;->summary(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    goto :goto_c

    :cond_8
    invoke-static {p0}, Lcom/samsung/android/settings/extended/ui/K4State;->summary(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    .line 186
    :goto_c
    const/16 v2, 0x3000

    if-nez p1, :cond_ae

    if-eqz v1, :cond_ae

    .line 188
    invoke-static {p0}, Lcom/samsung/android/settings/extended/ui/K4Media;->summary(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    .line 189
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v4

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v5

    add-int/2addr v4, v5

    if-gt v4, v2, :cond_32

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 190
    :cond_32
    invoke-static {p0}, Lcom/samsung/android/settings/extended/ui/K4Wake;->summary(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    .line 191
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v4

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v5

    add-int/2addr v4, v5

    if-gt v4, v2, :cond_52

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 192
    :cond_52
    invoke-static {p0}, Lcom/samsung/android/settings/extended/ui/K4Failures;->summary(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    .line 194
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v4

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v5

    add-int/2addr v4, v5

    if-gt v4, v2, :cond_73

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_8e

    .line 195
    :cond_73
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v3

    add-int/lit8 v3, v3, 0x14

    if-gt v3, v2, :cond_8e

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "fail_box=omitted\n"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 196
    :cond_8e
    :goto_8e
    invoke-static {p0}, Lcom/samsung/android/settings/extended/ui/K4Art;->summary(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    .line 197
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v3

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v4

    add-int/2addr v3, v4

    if-gt v3, v2, :cond_ae

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 199
    :cond_ae
    if-eqz v1, :cond_10e

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_10e

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result p0

    if-eqz p1, :cond_bf

    const v2, 0x8000

    :cond_bf
    if-le p0, v2, :cond_c2

    goto :goto_10e

    .line 200
    :cond_c2
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    .line 201
    const-string v2, "\n"

    const/4 v3, -0x1

    invoke-virtual {v1, v2, v3}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v1

    .line 202
    const/4 v2, 0x0

    move v3, v2

    :goto_d0
    array-length v4, v1

    add-int/lit8 v4, v4, -0x1

    if-ge v3, v4, :cond_f2

    .line 203
    aget-object v4, v1, v3

    invoke-static {v4, p1}, Lcom/samsung/android/settings/extended/ui/K4Report;->plain(Ljava/lang/String;Z)Z

    move-result v4

    if-eqz v4, :cond_e9

    aget-object v4, v1, v3

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const/16 v5, 0xa

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_ef

    .line 204
    :cond_e9
    aget v4, p2, v2

    add-int/lit8 v4, v4, 0x1

    aput v4, p2, v2

    .line 202
    :goto_ef
    add-int/lit8 v3, v3, 0x1

    goto :goto_d0

    .line 206
    :cond_f2
    array-length p1, v1

    add-int/lit8 p1, p1, -0x1

    aget-object p1, v1, p1

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_103

    aget p1, p2, v2

    add-int/lit8 p1, p1, 0x1

    aput p1, p2, v2

    .line 207
    :cond_103
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->length()I

    move-result p1

    if-lez p1, :cond_10d

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_10d
    .catch Ljava/lang/RuntimeException; {:try_start_3 .. :try_end_10d} :catch_10f
    .catch Ljava/lang/LinkageError; {:try_start_3 .. :try_end_10d} :catch_10f

    :cond_10d
    return-object v0

    .line 199
    :cond_10e
    :goto_10e
    return-object v0

    .line 208
    :catch_10f
    move-exception p0

    .line 209
    return-object v0
.end method

.method private static plain(Ljava/lang/String;Z)Z
    .registers 2

    .line 214
    if-eqz p1, :cond_19

    const-string p1, "boot_device_"

    invoke-virtual {p0, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_12

    const-string p1, "previous_boot_device_"

    invoke-virtual {p0, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_19

    .line 215
    :cond_12
    const-string p1, "[a-z0-9_]+=[a-zA-Z0-9._,: /-]+"

    invoke-virtual {p0, p1}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result p0

    return p0

    .line 216
    :cond_19
    const-string p1, "[a-z0-9_]+=[a-zA-Z0-9._,:@+=-]+"

    invoke-virtual {p0, p1}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method private static prune(Ljava/io/File;Ljava/io/File;)V
    .registers 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 424
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p0

    .line 425
    if-eqz p0, :cond_ba

    .line 426
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const-wide/32 v2, 0x5265c00

    sub-long/2addr v0, v2

    .line 427
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 428
    array-length v3, p0

    const/4 v4, 0x0

    move v5, v4

    :goto_16
    if-ge v5, v3, :cond_b9

    aget-object v6, p0, v5

    .line 429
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

    .line 430
    :cond_32
    if-nez p1, :cond_54

    .line 431
    invoke-virtual {v6}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v7

    sget-object v8, Ljava/nio/file/LinkOption;->NOFOLLOW_LINKS:Ljava/nio/file/LinkOption;

    filled-new-array {v8}, [Ljava/nio/file/LinkOption;

    move-result-object v8

    invoke-static {v7, v8}, Ljava/nio/file/Files;->isDirectory(Ljava/nio/file/Path;[Ljava/nio/file/LinkOption;)Z

    move-result v7

    if-nez v7, :cond_4c

    .line 433
    invoke-virtual {v6}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v6

    invoke-static {v6}, Ljava/nio/file/Files;->deleteIfExists(Ljava/nio/file/Path;)Z

    .line 434
    goto :goto_b5

    .line 432
    :cond_4c
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Unexpected report directory"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 436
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

    .line 437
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

    .line 440
    :cond_7a
    move v7, v4

    .line 441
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

    .line 442
    :cond_96
    invoke-virtual {v2, v7, v6}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    .line 443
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

    .line 438
    :cond_ae
    :goto_ae
    invoke-virtual {v6}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v6

    invoke-static {v6}, Ljava/nio/file/Files;->deleteIfExists(Ljava/nio/file/Path;)Z

    .line 428
    :cond_b5
    :goto_b5
    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_16

    .line 446
    :cond_b9
    return-void

    .line 425
    :cond_ba
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Report cache cannot be listed"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static radio(Landroid/content/Context;[I)Ljava/lang/String;
    .registers 8

    .line 224
    const/4 v0, 0x0

    :try_start_1
    invoke-static {p0}, Lcom/samsung/android/settings/extended/ui/K4Radio;->summary(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    .line 225
    if-eqz p0, :cond_68

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_68

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/high16 v2, 0x10000

    if-le v1, v2, :cond_16

    goto :goto_68

    .line 226
    :cond_16
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 227
    const-string v2, "\n"

    const/4 v3, -0x1

    invoke-virtual {p0, v2, v3}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object p0

    .line 228
    const/4 v2, 0x0

    move v3, v2

    :goto_24
    array-length v4, p0

    add-int/lit8 v4, v4, -0x1

    if-ge v3, v4, :cond_4c

    .line 229
    sget-object v4, Lcom/samsung/android/settings/extended/ui/K4Report;->RADIO:Ljava/util/regex/Pattern;

    aget-object v5, p0, v3

    invoke-virtual {v4, v5}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v4

    invoke-virtual {v4}, Ljava/util/regex/Matcher;->matches()Z

    move-result v4

    if-eqz v4, :cond_43

    aget-object v4, p0, v3

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const/16 v5, 0xa

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_49

    .line 230
    :cond_43
    aget v4, p1, v2

    add-int/lit8 v4, v4, 0x1

    aput v4, p1, v2

    .line 228
    :goto_49
    add-int/lit8 v3, v3, 0x1

    goto :goto_24

    .line 232
    :cond_4c
    array-length v3, p0

    add-int/lit8 v3, v3, -0x1

    aget-object p0, p0, v3

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_5d

    aget p0, p1, v2

    add-int/lit8 p0, p0, 0x1

    aput p0, p1, v2

    .line 233
    :cond_5d
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result p0

    if-lez p0, :cond_67

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_67
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_67} :catch_69
    .catch Ljava/lang/LinkageError; {:try_start_1 .. :try_end_67} :catch_69

    :cond_67
    return-object v0

    .line 225
    :cond_68
    :goto_68
    return-object v0

    .line 234
    :catch_69
    move-exception p0

    return-object v0
.end method

.method private static read(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .registers 21

    .line 71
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

    .line 119
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    goto/16 :goto_1ff

    .line 99
    :pswitch_a0
    const-string v3, "_helper_"

    invoke-virtual {v1, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    .line 100
    const-string v4, "settings_"

    invoke-virtual {v1, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_b3

    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    goto :goto_b5

    :cond_b3
    const-string v1, "com.android.systemui"

    .line 102
    :goto_b5
    const-class v4, Landroid/app/ActivityManager;

    invoke-virtual {v0, v4}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/ActivityManager;

    .line 103
    invoke-virtual {v0, v1, v10, v10}, Landroid/app/ActivityManager;->getHistoricalProcessExitReasons(Ljava/lang/String;II)Ljava/util/List;

    move-result-object v0

    .line 104
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    .line 105
    nop

    .line 106
    move v6, v10

    move v7, v6

    :goto_c9
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v8

    if-ge v6, v8, :cond_142

    if-ge v7, v5, :cond_142

    .line 107
    invoke-interface {v0, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroid/app/ApplicationExitInfo;

    .line 108
    invoke-static {v8, v1}, Lcom/samsung/android/settings/extended/ui/K4Exits;->helper(Landroid/app/ApplicationExitInfo;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    .line 109
    if-eqz v13, :cond_df

    move v14, v9

    goto :goto_e0

    :cond_df
    move v14, v10

    :goto_e0
    if-eq v14, v3, :cond_e3

    goto :goto_13f

    .line 110
    :cond_e3
    add-int/lit8 v14, v7, 0x1

    if-lez v7, :cond_ec

    const/16 v7, 0x2c

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 111
    :cond_ec
    if-eqz v3, :cond_f7

    invoke-virtual {v4, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const/16 v13, 0x3a

    invoke-virtual {v7, v13}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 112
    :cond_f7
    invoke-virtual {v8}, Landroid/app/ApplicationExitInfo;->getTimestamp()J

    move-result-wide v15

    .line 113
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v17

    sub-long v17, v17, v15

    .line 114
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

    .line 115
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

    .line 114
    :cond_139
    :goto_139
    const-string v8, "unknown"

    :goto_13b
    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move v7, v14

    .line 106
    :goto_13f
    add-int/lit8 v6, v6, 0x1

    goto :goto_c9

    .line 117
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

    .line 90
    :pswitch_150
    new-instance v1, Landroid/app/ActivityManager$MemoryInfo;

    invoke-direct {v1}, Landroid/app/ActivityManager$MemoryInfo;-><init>()V

    .line 91
    const-class v3, Landroid/app/ActivityManager;

    invoke-virtual {v0, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/ActivityManager;

    invoke-virtual {v0, v1}, Landroid/app/ActivityManager;->getMemoryInfo(Landroid/app/ActivityManager$MemoryInfo;)V

    .line 92
    iget-wide v3, v1, Landroid/app/ActivityManager$MemoryInfo;->totalMem:J

    cmp-long v0, v3, v11

    if-lez v0, :cond_19f

    iget-wide v3, v1, Landroid/app/ActivityManager$MemoryInfo;->availMem:J

    cmp-long v0, v3, v11

    if-gez v0, :cond_16d

    goto :goto_19f

    .line 93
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

    .line 92
    :cond_19f
    :goto_19f
    return-object v2

    .line 88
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

    .line 86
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

    .line 84
    :pswitch_1c2
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    const-wide/16 v3, 0x3e8

    div-long/2addr v0, v3

    invoke-static {v0, v1}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 81
    :pswitch_1ce
    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    invoke-static {v0, v7, v8}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    .line 82
    if-gez v0, :cond_1d9

    goto :goto_1dd

    :cond_1d9
    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    :goto_1dd
    return-object v2

    .line 79
    :pswitch_1de
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 76
    :pswitch_1e5
    const-string v0, "ro.build.version.rom_commit"

    invoke-static {v0}, Landroid/os/SemSystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "[a-f0-9]{7,40}(-dirty)?"

    invoke-static {v0, v1}, Lcom/samsung/android/settings/extended/ui/K4Report;->checked(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 73
    :pswitch_1f2
    const-string v0, "ro.build.version.rom_release"

    invoke-static {v0}, Landroid/os/SemSystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "[0-9]{1,4}[.][0-9]{1,4}[.][0-9]{1,6}(-degoogled)?"

    invoke-static {v0, v1}, Lcom/samsung/android/settings/extended/ui/K4Report;->checked(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 119
    :goto_1ff
    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    .line 120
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

    .line 132
    goto :goto_27a

    .line 130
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

    .line 128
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

    .line 125
    :pswitch_257
    iget v1, v0, Landroid/content/res/Configuration;->densityDpi:I

    if-lez v1, :cond_261

    iget v0, v0, Landroid/content/res/Configuration;->densityDpi:I

    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    :cond_261
    return-object v2

    .line 122
    :pswitch_262
    iget v1, v0, Landroid/content/res/Configuration;->fontScale:F

    invoke-static {v1}, Ljava/lang/Float;->isFinite(F)Z

    move-result v1

    if-eqz v1, :cond_278

    iget v1, v0, Landroid/content/res/Configuration;->fontScale:F

    const/4 v3, 0x0

    cmpl-float v1, v1, v3

    if-lez v1, :cond_278

    .line 123
    iget v0, v0, Landroid/content/res/Configuration;->fontScale:F

    invoke-static {v0}, Ljava/lang/Float;->toString(F)Ljava/lang/String;

    move-result-object v2
    :try_end_277
    .catch Ljava/lang/RuntimeException; {:try_start_18 .. :try_end_277} :catch_27b
    .catch Ljava/lang/LinkageError; {:try_start_18 .. :try_end_277} :catch_27b

    goto :goto_279

    :cond_278
    nop

    .line 122
    :goto_279
    return-object v2

    .line 132
    :goto_27a
    return-object v2

    .line 135
    :catch_27b
    move-exception v0

    .line 137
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

    .line 175
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    .line 176
    const-string v0, "content://com.android.systemui.k4diagnostics"

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/content/ContentResolver;->acquireUnstableContentProviderClient(Landroid/net/Uri;)Landroid/content/ContentProviderClient;

    move-result-object p0

    .line 177
    const/4 v0, 0x0

    if-nez p0, :cond_12

    goto :goto_16

    :cond_12
    :try_start_12
    invoke-virtual {p0, p1, v0, v0}, Landroid/content/ContentProviderClient;->call(Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;

    move-result-object v0
    :try_end_16
    .catchall {:try_start_12 .. :try_end_16} :catchall_1c

    .line 178
    :goto_16
    if-eqz p0, :cond_1b

    invoke-virtual {p0}, Landroid/content/ContentProviderClient;->close()V

    .line 177
    :cond_1b
    return-object v0

    .line 175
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

.method private static timeline(Ljava/lang/String;ZLjava/lang/StringBuilder;[I)Ljava/lang/String;
    .registers 9

    .line 244
    if-nez p0, :cond_5

    const-string p0, "unavailable"

    return-object p0

    .line 245
    :cond_5
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_e

    const-string p0, "empty"

    return-object p0

    .line 246
    :cond_e
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/high16 v1, 0x10000

    const-string v2, "invalid"

    if-le v0, v1, :cond_19

    return-object v2

    .line 247
    :cond_19
    const-string v0, "\n"

    const/4 v1, -0x1

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object p0

    .line 248
    const/4 v0, 0x0

    move v1, v0

    :goto_22
    array-length v3, p0

    add-int/lit8 v3, v3, -0x1

    if-ge v1, v3, :cond_44

    .line 249
    aget-object v3, p0, v1

    invoke-static {v3, p1}, Lcom/samsung/android/settings/extended/ui/K4Report;->known(Ljava/lang/String;Z)Z

    move-result v3

    if-eqz v3, :cond_3b

    aget-object v3, p0, v1

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const/16 v4, 0xa

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_41

    .line 250
    :cond_3b
    aget v3, p3, v0

    add-int/lit8 v3, v3, 0x1

    aput v3, p3, v0

    .line 248
    :goto_41
    add-int/lit8 v1, v1, 0x1

    goto :goto_22

    .line 252
    :cond_44
    array-length p1, p0

    add-int/lit8 p1, p1, -0x1

    aget-object p0, p0, p1

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_55

    aget p0, p3, v0

    add-int/lit8 p0, p0, 0x1

    aput p0, p3, v0

    .line 253
    :cond_55
    invoke-virtual {p2}, Ljava/lang/StringBuilder;->length()I

    move-result p0

    if-lez p0, :cond_5d

    const-string v2, "received"

    :cond_5d
    return-object v2
.end method

.method private static validate(Ljava/lang/String;)Ljava/lang/String;
    .registers 12

    .line 144
    if-nez p0, :cond_5

    const-string p0, "missing"

    return-object p0

    .line 145
    :cond_5
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const v1, 0x1e000

    if-le v0, v1, :cond_11

    const-string p0, "oversized"

    return-object p0

    .line 146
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

    .line 147
    :cond_25
    const/4 v2, -0x1

    invoke-virtual {p0, v0, v2}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object p0

    .line 148
    array-length v0, p0

    add-int/lit8 v0, v0, -0x3

    .line 149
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

    .line 150
    :cond_4e
    nop

    .line 151
    move v5, v2

    move v4, v3

    :goto_51
    if-gt v4, v0, :cond_94

    .line 152
    aget-object v6, p0, v4

    const-string v7, " "

    invoke-virtual {v6, v7, v2}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v6

    array-length v7, v6

    const/4 v8, 0x0

    :goto_5d
    if-ge v8, v7, :cond_91

    aget-object v9, v6, v8

    .line 153
    sget-object v10, Lcom/samsung/android/settings/extended/ui/K4Report;->FIELD:Ljava/util/regex/Pattern;

    invoke-virtual {v10, v9}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v10

    invoke-virtual {v10}, Ljava/util/regex/Matcher;->matches()Z

    move-result v10

    if-nez v10, :cond_6e

    return-object v1

    .line 154
    :cond_6e
    if-ne v4, v3, :cond_8e

    const-string v10, "events="

    invoke-virtual {v9, v10}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_8e

    .line 155
    const/4 v10, 0x7

    invoke-virtual {v9, v10}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v9

    .line 156
    if-ne v5, v2, :cond_8d

    const-string v5, "[0-9]{1,9}"

    invoke-virtual {v9, v5}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_88

    goto :goto_8d

    .line 157
    :cond_88
    invoke-static {v9}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    goto :goto_8e

    .line 156
    :cond_8d
    :goto_8d
    return-object v1

    .line 152
    :cond_8e
    :goto_8e
    add-int/lit8 v8, v8, 0x1

    goto :goto_5d

    .line 151
    :cond_91
    add-int/lit8 v4, v4, 0x1

    goto :goto_51

    .line 161
    :cond_94
    if-gez v5, :cond_97

    return-object v1

    .line 162
    :cond_97
    if-nez v5, :cond_9c

    const-string p0, "incomplete_no_events"

    goto :goto_9e

    :cond_9c
    const-string p0, "snapshot_received"

    :goto_9e
    return-object p0

    .line 149
    :cond_9f
    :goto_9f
    return-object v1

    .line 146
    :cond_a0
    :goto_a0
    return-object v1
.end method

.method private static write(Landroid/content/Context;Ljava/nio/file/Path;Ljava/lang/StringBuilder;)V
    .registers 42
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 291
    move-object/from16 v1, p0

    move-object/from16 v2, p2

    const-string v3, "\n"

    .line 292
    nop

    .line 293
    nop

    .line 294
    const-string v4, ""

    .line 297
    const/4 v5, 0x2

    const/4 v8, -0x1

    const/4 v9, 0x0

    :try_start_d
    const-string v0, "snapshot"

    invoke-static {v1, v0}, Lcom/samsung/android/settings/extended/ui/K4Report;->request(Landroid/content/Context;Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v0

    .line 298
    if-eqz v0, :cond_cb

    .line 299
    const-string v10, "trace"

    invoke-virtual {v0, v10}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10
    :try_end_1b
    .catch Landroid/os/RemoteException; {:try_start_d .. :try_end_1b} :catch_e5
    .catch Ljava/lang/RuntimeException; {:try_start_d .. :try_end_1b} :catch_e5
    .catch Ljava/lang/LinkageError; {:try_start_d .. :try_end_1b} :catch_e5

    .line 300
    :try_start_1b
    const-string v11, "incident"

    invoke-virtual {v0, v11}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11
    :try_end_21
    .catch Landroid/os/RemoteException; {:try_start_1b .. :try_end_21} :catch_bf
    .catch Ljava/lang/RuntimeException; {:try_start_1b .. :try_end_21} :catch_bf
    .catch Ljava/lang/LinkageError; {:try_start_1b .. :try_end_21} :catch_bf

    .line 301
    :try_start_21
    const-string v12, "events"

    invoke-virtual {v0, v12}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12
    :try_end_27
    .catch Landroid/os/RemoteException; {:try_start_21 .. :try_end_27} :catch_b4
    .catch Ljava/lang/RuntimeException; {:try_start_21 .. :try_end_27} :catch_b4
    .catch Ljava/lang/LinkageError; {:try_start_21 .. :try_end_27} :catch_b4

    .line 302
    :try_start_27
    const-string v13, "export_wifi_fw"

    const-string v14, "export_wifi_dp"

    filled-new-array {v13, v14}, [Ljava/lang/String;

    move-result-object v13
    :try_end_2f
    .catch Landroid/os/RemoteException; {:try_start_27 .. :try_end_2f} :catch_aa
    .catch Ljava/lang/RuntimeException; {:try_start_27 .. :try_end_2f} :catch_aa
    .catch Ljava/lang/LinkageError; {:try_start_27 .. :try_end_2f} :catch_aa

    move-object v15, v4

    move v14, v9

    :goto_31
    if-ge v14, v5, :cond_6c

    :try_start_33
    aget-object v7, v13, v14
    :try_end_35
    .catch Landroid/os/RemoteException; {:try_start_33 .. :try_end_35} :catch_68
    .catch Ljava/lang/RuntimeException; {:try_start_33 .. :try_end_35} :catch_68
    .catch Ljava/lang/LinkageError; {:try_start_33 .. :try_end_35} :catch_68

    .line 303
    const/16 v17, 0x1

    :try_start_37
    invoke-virtual {v0, v7}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 304
    if-eqz v6, :cond_64

    const-string v5, "[a-z]{1,20}"

    invoke-virtual {v6, v5}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_64

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v7, "="

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v15

    .line 302
    :cond_64
    add-int/lit8 v14, v14, 0x1

    const/4 v5, 0x2

    goto :goto_31

    .line 314
    :catch_68
    move-exception v0

    const/16 v17, 0x1

    goto :goto_ae

    .line 306
    :cond_6c
    const/16 v17, 0x1

    const-string v5, "rules"

    invoke-virtual {v0, v5}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5
    :try_end_74
    .catch Landroid/os/RemoteException; {:try_start_37 .. :try_end_74} :catch_a8
    .catch Ljava/lang/RuntimeException; {:try_start_37 .. :try_end_74} :catch_a8
    .catch Ljava/lang/LinkageError; {:try_start_37 .. :try_end_74} :catch_a8

    .line 307
    :try_start_74
    const-string v6, "events_lost"

    invoke-virtual {v0, v6, v8}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v6
    :try_end_7a
    .catch Landroid/os/RemoteException; {:try_start_74 .. :try_end_7a} :catch_a2
    .catch Ljava/lang/RuntimeException; {:try_start_74 .. :try_end_7a} :catch_a2
    .catch Ljava/lang/LinkageError; {:try_start_74 .. :try_end_7a} :catch_a2

    .line 308
    :try_start_7a
    const-string v7, "rules_lost"

    invoke-virtual {v0, v7, v8}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v8

    .line 309
    const-string v7, "events_unsaved"

    invoke-virtual {v0, v7, v9}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v0
    :try_end_86
    .catch Landroid/os/RemoteException; {:try_start_7a .. :try_end_86} :catch_97
    .catch Ljava/lang/RuntimeException; {:try_start_7a .. :try_end_86} :catch_97
    .catch Ljava/lang/LinkageError; {:try_start_7a .. :try_end_86} :catch_97

    .line 311
    if-eqz v12, :cond_8d

    if-nez v5, :cond_8d

    move/from16 v7, v17

    goto :goto_8e

    :cond_8d
    move v7, v9

    :goto_8e
    move-object v13, v12

    move-object v12, v11

    move-object v11, v10

    move v10, v8

    move v8, v6

    move-object v6, v5

    move v5, v0

    goto/16 :goto_d5

    .line 314
    :catch_97
    move-exception v0

    move v7, v9

    move-object v13, v12

    move-object v12, v11

    move-object v11, v10

    move v10, v8

    move v8, v6

    move-object v6, v5

    move v5, v7

    goto/16 :goto_f0

    :catch_a2
    move-exception v0

    move-object v6, v5

    move v5, v9

    move v7, v5

    move-object v13, v12

    goto :goto_b2

    :catch_a8
    move-exception v0

    goto :goto_ae

    :catch_aa
    move-exception v0

    const/16 v17, 0x1

    move-object v15, v4

    :goto_ae
    move v5, v9

    move v7, v5

    move-object v13, v12

    const/4 v6, 0x0

    :goto_b2
    move-object v12, v11

    goto :goto_bd

    :catch_b4
    move-exception v0

    const/16 v17, 0x1

    move-object v15, v4

    move v5, v9

    move v7, v5

    move-object v12, v11

    const/4 v6, 0x0

    const/4 v13, 0x0

    :goto_bd
    move-object v11, v10

    goto :goto_c9

    :catch_bf
    move-exception v0

    const/16 v17, 0x1

    move-object v15, v4

    move v5, v9

    move v7, v5

    move-object v11, v10

    const/4 v6, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    :goto_c9
    move v10, v8

    goto :goto_f0

    .line 298
    :cond_cb
    const/16 v17, 0x1

    move-object v15, v4

    move v10, v8

    move v5, v9

    move v7, v5

    const/4 v6, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    .line 313
    :goto_d5
    :try_start_d5
    invoke-static {v11}, Lcom/samsung/android/settings/extended/ui/K4Report;->validate(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_d9
    .catch Landroid/os/RemoteException; {:try_start_d5 .. :try_end_d9} :catch_e3
    .catch Ljava/lang/RuntimeException; {:try_start_d5 .. :try_end_d9} :catch_e3
    .catch Ljava/lang/LinkageError; {:try_start_d5 .. :try_end_d9} :catch_e3

    .line 316
    move-object v14, v13

    move-object v13, v12

    move-object v12, v11

    move v11, v10

    move v10, v8

    move v8, v7

    move-object v7, v6

    move v6, v5

    move-object v5, v0

    goto :goto_fb

    .line 314
    :catch_e3
    move-exception v0

    goto :goto_f0

    :catch_e5
    move-exception v0

    const/16 v17, 0x1

    move-object v15, v4

    move v10, v8

    move v5, v9

    move v7, v5

    const/4 v6, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    .line 315
    :goto_f0
    const-string v0, "read_failed"

    move-object v14, v13

    move-object v13, v12

    move-object v12, v11

    move v11, v10

    move v10, v8

    move v8, v7

    move-object v7, v6

    move v6, v5

    move-object v5, v0

    .line 318
    :goto_fb
    :try_start_fb
    const-string v0, "previous"

    invoke-static {v1, v0}, Lcom/samsung/android/settings/extended/ui/K4Report;->request(Landroid/content/Context;Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v0
    :try_end_101
    .catch Landroid/os/RemoteException; {:try_start_fb .. :try_end_101} :catch_125
    .catch Ljava/lang/RuntimeException; {:try_start_fb .. :try_end_101} :catch_125
    .catch Ljava/lang/LinkageError; {:try_start_fb .. :try_end_101} :catch_125

    .line 319
    if-eqz v0, :cond_11d

    .line 320
    move/from16 v19, v9

    :try_start_105
    const-string v9, "events_previous"

    invoke-virtual {v0, v9}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9
    :try_end_10b
    .catch Landroid/os/RemoteException; {:try_start_105 .. :try_end_10b} :catch_119
    .catch Ljava/lang/RuntimeException; {:try_start_105 .. :try_end_10b} :catch_119
    .catch Ljava/lang/LinkageError; {:try_start_105 .. :try_end_10b} :catch_119

    .line 321
    move-object/from16 v20, v4

    :try_start_10d
    const-string v4, "events_previous_start"

    invoke-virtual {v0, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_113
    .catch Landroid/os/RemoteException; {:try_start_10d .. :try_end_113} :catch_117
    .catch Ljava/lang/RuntimeException; {:try_start_10d .. :try_end_113} :catch_117
    .catch Ljava/lang/LinkageError; {:try_start_10d .. :try_end_113} :catch_117

    move-object/from16 v16, v0

    move-object v4, v9

    goto :goto_122

    .line 323
    :catch_117
    move-exception v0

    goto :goto_12a

    :catch_119
    move-exception v0

    move-object/from16 v20, v4

    goto :goto_12a

    .line 319
    :cond_11d
    move/from16 v19, v9

    const/4 v4, 0x0

    const/16 v16, 0x0

    .line 325
    :goto_122
    move-object/from16 v9, v16

    goto :goto_12d

    .line 323
    :catch_125
    move-exception v0

    move-object/from16 v20, v4

    move/from16 v19, v9

    .line 324
    :goto_12a
    move-object/from16 v4, v20

    const/4 v9, 0x0

    .line 327
    :goto_12d
    :try_start_12d
    invoke-static {v1}, Lcom/samsung/android/settings/extended/ui/K4Paths;->export(Landroid/content/Context;)[Ljava/lang/String;

    move-result-object v0
    :try_end_131
    .catch Ljava/lang/RuntimeException; {:try_start_12d .. :try_end_131} :catch_135
    .catch Ljava/lang/LinkageError; {:try_start_12d .. :try_end_131} :catch_135

    .line 330
    move/from16 v16, v6

    move-object v6, v0

    goto :goto_144

    .line 328
    :catch_135
    move-exception v0

    .line 329
    move/from16 v16, v6

    const/4 v6, 0x2

    new-array v0, v6, [Ljava/lang/String;

    const-string v6, "What happened is not known: the action paths could not be read.\n"

    aput-object v6, v0, v19

    const-string v6, "K4PATHS v1\nstatus=unavailable\nEND\n"

    aput-object v6, v0, v17

    move-object v6, v0

    .line 332
    :goto_144
    if-eqz v16, :cond_175

    aget-object v0, v6, v19

    if-gez v16, :cond_14d

    const-string v16, "none of it"

    goto :goto_14f

    :cond_14d
    const-string v16, "not all of it"

    :goto_14f
    move-object/from16 v20, v6

    move-object/from16 v6, v16

    move/from16 v16, v8

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v8, "\nTimeline: disk work failed, "

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v6, " is kept for the time after a restart.\n"

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    aput-object v0, v20, v19

    goto :goto_179

    :cond_175
    move-object/from16 v20, v6

    move/from16 v16, v8

    .line 333
    :goto_179
    new-instance v6, Ljava/lang/StringBuilder;

    const-string v0, "K4REPORT v1\n"

    invoke-direct {v6, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 334
    const-string v0, "systemui="

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v8, 0xa

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 335
    const-string v0, "none"

    if-nez v13, :cond_195

    move-object v8, v0

    goto :goto_19b

    :cond_195
    invoke-static {v13}, Lcom/samsung/android/settings/extended/ui/K4Report;->validate(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v21

    move-object/from16 v8, v21

    .line 336
    :goto_19b
    move/from16 v21, v10

    const-string v10, "snapshot_received"

    invoke-virtual {v10, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v22

    if-eqz v22, :cond_1da

    move/from16 v22, v11

    const-string v11, " rows=0 "

    invoke-virtual {v12, v11}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v11

    if-eqz v11, :cond_1b0

    goto :goto_1dc

    .line 338
    :cond_1b0
    const-string v11, " lost=0 "

    invoke-virtual {v12, v11}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v11

    if-eqz v11, :cond_1d4

    const-string v11, " gaps=0 "

    invoke-virtual {v12, v11}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v11

    if-eqz v11, :cond_1d4

    .line 339
    const-string v11, " sampledOut=0 "

    invoke-virtual {v12, v11}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v11

    if-eqz v11, :cond_1d4

    invoke-virtual {v0, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_1e1

    invoke-virtual {v10, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_1e1

    .line 340
    :cond_1d4
    const-string v11, "Some events were skipped or overwritten. The report is partial."

    invoke-virtual {v2, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1e1

    .line 336
    :cond_1da
    move/from16 v22, v11

    .line 337
    :goto_1dc
    const-string v11, "No usable status bar samples. The ZIP still contains system details."

    invoke-virtual {v2, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 342
    :cond_1e1
    :goto_1e1
    const-string v11, "incident="

    invoke-virtual {v6, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    move-object/from16 v23, v13

    const/16 v13, 0xa

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 344
    const-string v28, "rules"

    const-string v29, "events_previous"

    const-string v24, "boot"

    const-string v25, "state"

    const-string v26, "radio"

    const-string v27, "events"

    filled-new-array/range {v24 .. v29}, [Ljava/lang/String;

    move-result-object v11

    .line 345
    move-object/from16 v24, v0

    const/4 v13, 0x2

    new-array v0, v13, [I

    aput v17, v0, v17

    const/4 v13, 0x6

    aput v13, v0, v19

    sget-object v13, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {v13, v0}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v0

    move-object v13, v0

    check-cast v13, [[I

    .line 346
    aget-object v0, v13, v19

    move-object/from16 v26, v11

    move-object/from16 v27, v13

    move/from16 v11, v17

    invoke-static {v1, v11, v0}, Lcom/samsung/android/settings/extended/ui/K4Report;->local(Landroid/content/Context;Z[I)Ljava/lang/String;

    move-result-object v13

    aget-object v0, v27, v11

    move-object/from16 v28, v8

    move/from16 v11, v19

    invoke-static {v1, v11, v0}, Lcom/samsung/android/settings/extended/ui/K4Report;->local(Landroid/content/Context;Z[I)Ljava/lang/String;

    move-result-object v8

    .line 347
    const/16 v18, 0x2

    aget-object v0, v27, v18

    invoke-static {v1, v0}, Lcom/samsung/android/settings/extended/ui/K4Report;->radio(Landroid/content/Context;[I)Ljava/lang/String;

    move-result-object v11

    move-object/from16 v18, v11

    invoke-static {v1}, Lcom/samsung/android/settings/extended/ui/K4Report;->anr(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v11

    .line 348
    move-object/from16 v29, v11

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v30, v8

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v31, v12

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    .line 349
    const/4 v0, 0x3

    aget-object v0, v27, v0

    move-object/from16 v32, v5

    const/4 v5, 0x0

    invoke-static {v14, v5, v11, v0}, Lcom/samsung/android/settings/extended/ui/K4Report;->timeline(Ljava/lang/String;ZLjava/lang/StringBuilder;[I)Ljava/lang/String;

    move-result-object v14

    const/4 v0, 0x4

    aget-object v0, v27, v0

    move-object/from16 v33, v11

    const/4 v5, 0x1

    invoke-static {v7, v5, v8, v0}, Lcom/samsung/android/settings/extended/ui/K4Report;->timeline(Ljava/lang/String;ZLjava/lang/StringBuilder;[I)Ljava/lang/String;

    move-result-object v11

    .line 351
    if-nez v4, :cond_267

    move-object/from16 v5, v24

    goto :goto_270

    :cond_267
    const/4 v0, 0x5

    aget-object v0, v27, v0

    const/4 v5, 0x0

    invoke-static {v4, v5, v12, v0}, Lcom/samsung/android/settings/extended/ui/K4Report;->timeline(Ljava/lang/String;ZLjava/lang/StringBuilder;[I)Ljava/lang/String;

    move-result-object v0

    move-object v5, v0

    .line 352
    :goto_270
    nop

    .line 353
    const-wide/16 v34, -0x1

    if-eqz v9, :cond_283

    :try_start_275
    const-string v0, "[0-9]{1,12}"

    invoke-virtual {v9, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_283

    invoke-static {v9}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v34
    :try_end_281
    .catch Ljava/lang/NumberFormatException; {:try_start_275 .. :try_end_281} :catch_282

    goto :goto_283

    .line 354
    :catch_282
    move-exception v0

    :cond_283
    :goto_283
    nop

    .line 355
    const-string v0, "boot="

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v9, "unavailable"

    move-object/from16 v24, v4

    const-string v4, "received"

    move-object/from16 v36, v7

    if-nez v13, :cond_296

    move-object v7, v9

    goto :goto_297

    :cond_296
    move-object v7, v4

    :goto_297
    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v7, 0xa

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 356
    const-string v7, "state="

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    if-nez v30, :cond_2ab

    move-object v7, v9

    goto :goto_2ac

    :cond_2ab
    move-object v7, v4

    :goto_2ac
    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v7, 0xa

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 357
    const-string v7, "radio="

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    if-nez v18, :cond_2c0

    move-object v7, v9

    goto :goto_2c1

    :cond_2c0
    move-object v7, v4

    :goto_2c1
    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v7, 0xa

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 358
    const-string v7, "events="

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v7, 0xa

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 359
    const-string v7, "events_lost="

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    if-gez v21, :cond_2e5

    move-object v7, v9

    goto :goto_2e9

    :cond_2e5
    invoke-static/range {v21 .. v21}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v7

    :goto_2e9
    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v7, 0xa

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 360
    const-string v7, "rules_lost="

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v7, "lab_only"

    if-eqz v16, :cond_300

    move-object/from16 v38, v7

    goto :goto_30e

    :cond_300
    if-gez v22, :cond_306

    move-object/from16 v38, v7

    move-object v7, v9

    goto :goto_30e

    :cond_306
    invoke-static/range {v22 .. v22}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v37

    move-object/from16 v38, v7

    move-object/from16 v7, v37

    :goto_30e
    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v7, 0xa

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 361
    const-string v7, "rules="

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    if-eqz v16, :cond_323

    move-object/from16 v7, v38

    goto :goto_324

    :cond_323
    move-object v7, v11

    :goto_324
    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v7, 0xa

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 363
    if-eqz v24, :cond_363

    const-string v0, "events_previous="

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 364
    const-string v7, "events_previous_boot_utc_minute="

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-wide/16 v37, 0x0

    cmp-long v7, v34, v37

    if-gez v7, :cond_34a

    goto :goto_354

    :cond_34a
    const-wide/16 v37, 0x3c

    rem-long v37, v34, v37

    sub-long v34, v34, v37

    invoke-static/range {v34 .. v35}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v9

    :goto_354
    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v7, 0xa

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 365
    const-string v7, "events_previous_scope=last_recorded_boot\n"

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 366
    :cond_363
    nop

    .line 367
    const/4 v0, 0x0

    const/4 v7, 0x0

    :goto_366
    const/4 v9, 0x6

    if-ge v0, v9, :cond_38f

    .line 368
    aget-object v16, v27, v0

    const/16 v19, 0x0

    aget v16, v16, v19

    if-nez v16, :cond_372

    goto :goto_38c

    .line 369
    :cond_372
    aget-object v7, v26, v0

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v9, "_dropped="

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    aget-object v9, v27, v0

    aget v9, v9, v19

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    const/16 v9, 0xa

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 370
    const/4 v7, 0x1

    .line 367
    :goto_38c
    add-int/lit8 v0, v0, 0x1

    goto :goto_366

    .line 372
    :cond_38f
    if-nez v7, :cond_3a9

    if-nez v21, :cond_3a9

    if-eqz v36, :cond_397

    if-nez v22, :cond_3a9

    :cond_397
    if-eqz v13, :cond_3a9

    if-eqz v30, :cond_3a9

    .line 373
    invoke-virtual {v4, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3a9

    const-string v0, "invalid"

    invoke-virtual {v0, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3ae

    .line 374
    :cond_3a9
    const-string v0, " Some diagnostic sections are incomplete. See summary.txt."

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 377
    :cond_3ae
    if-eqz v13, :cond_3e8

    .line 378
    invoke-virtual {v13, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    array-length v3, v0

    const/4 v7, 0x0

    :goto_3b6
    if-ge v7, v3, :cond_3e8

    aget-object v9, v0, v7

    .line 379
    move-object/from16 v16, v0

    const-string v0, "boot_reason="

    invoke-virtual {v9, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v21

    if-eqz v21, :cond_3e3

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {v9, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->unexpected(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3e3

    .line 380
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->length()I

    move-result v0

    if-lez v0, :cond_3dd

    const/16 v0, 0x20

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 381
    :cond_3dd
    const-string v0, "After an unexpected restart, please also save a full Android bug report. It may contain private information. Review it before sharing."

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 382
    goto :goto_3e8

    .line 378
    :cond_3e3
    add-int/lit8 v7, v7, 0x1

    move-object/from16 v0, v16

    goto :goto_3b6

    .line 386
    :cond_3e8
    :goto_3e8
    invoke-virtual {v6, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 387
    sget-object v0, Lcom/samsung/android/settings/extended/ui/K4Report;->KEYS:[Ljava/lang/String;

    array-length v2, v0

    const/4 v3, 0x0

    :goto_3ef
    if-ge v3, v2, :cond_40d

    aget-object v7, v0, v3

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const/16 v15, 0x3d

    invoke-virtual {v9, v15}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-static {v1, v7}, Lcom/samsung/android/settings/extended/ui/K4Report;->read(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const/16 v9, 0xa

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v3, v3, 0x1

    goto :goto_3ef

    .line 388
    :cond_40d
    invoke-static {v1}, Lcom/samsung/android/settings/extended/ui/K4DeviceFacts;->summary(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 389
    const-string v0, "Values describe export time. SystemUI history is bounded and may have gaps or losses.\n"

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 390
    const-string v1, "Missing or empty history cannot rule out failures. This report does not determine cause.\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 391
    const-string v1, "Up to eight exits per host, reason@age at export. History can predate capture. boot.txt includes crash lines from the previous boot (fixed kernel crash and reset patterns only).\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 392
    const-string v1, "The private cache keeps up to four reports and prunes files older than one day on export.\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 393
    new-instance v1, Ljava/util/zip/ZipOutputStream;

    const/4 v2, 0x1

    new-array v0, v2, [Ljava/nio/file/OpenOption;

    sget-object v2, Ljava/nio/file/StandardOpenOption;->WRITE:Ljava/nio/file/StandardOpenOption;

    const/16 v19, 0x0

    aput-object v2, v0, v19

    move-object/from16 v2, p1

    invoke-static {v2, v0}, Ljava/nio/file/Files;->newOutputStream(Ljava/nio/file/Path;[Ljava/nio/file/OpenOption;)Ljava/io/OutputStream;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/util/zip/ZipOutputStream;-><init>(Ljava/io/OutputStream;)V

    .line 395
    :try_start_43f
    const-string v0, "what_happened.txt"

    aget-object v2, v20, v19

    invoke-static {v1, v0, v2}, Lcom/samsung/android/settings/extended/ui/K4Report;->writeEntry(Ljava/util/zip/ZipOutputStream;Ljava/lang/String;Ljava/lang/String;)V

    .line 396
    const-string v0, "summary.txt"

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v0, v2}, Lcom/samsung/android/settings/extended/ui/K4Report;->writeEntry(Ljava/util/zip/ZipOutputStream;Ljava/lang/String;Ljava/lang/String;)V

    .line 397
    move-object/from16 v2, v32

    invoke-virtual {v10, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_45f

    const-string v0, "incomplete_no_events"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_466

    .line 398
    :cond_45f
    const-string v0, "systemui.txt"

    move-object/from16 v2, v31

    invoke-static {v1, v0, v2}, Lcom/samsung/android/settings/extended/ui/K4Report;->writeEntry(Ljava/util/zip/ZipOutputStream;Ljava/lang/String;Ljava/lang/String;)V

    .line 400
    :cond_466
    move-object/from16 v2, v28

    invoke-virtual {v10, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_475

    const-string v0, "incident.txt"

    move-object/from16 v2, v23

    invoke-static {v1, v0, v2}, Lcom/samsung/android/settings/extended/ui/K4Report;->writeEntry(Ljava/util/zip/ZipOutputStream;Ljava/lang/String;Ljava/lang/String;)V

    .line 401
    :cond_475
    if-eqz v13, :cond_47c

    const-string v0, "boot.txt"

    invoke-static {v1, v0, v13}, Lcom/samsung/android/settings/extended/ui/K4Report;->writeEntry(Ljava/util/zip/ZipOutputStream;Ljava/lang/String;Ljava/lang/String;)V

    .line 402
    :cond_47c
    if-eqz v30, :cond_485

    const-string v0, "state.txt"

    move-object/from16 v2, v30

    invoke-static {v1, v0, v2}, Lcom/samsung/android/settings/extended/ui/K4Report;->writeEntry(Ljava/util/zip/ZipOutputStream;Ljava/lang/String;Ljava/lang/String;)V

    .line 403
    :cond_485
    if-eqz v18, :cond_48e

    const-string v0, "radio.txt"

    move-object/from16 v2, v18

    invoke-static {v1, v0, v2}, Lcom/samsung/android/settings/extended/ui/K4Report;->writeEntry(Ljava/util/zip/ZipOutputStream;Ljava/lang/String;Ljava/lang/String;)V

    .line 404
    :cond_48e
    const-string v0, "anr.txt"

    move-object/from16 v2, v29

    invoke-static {v1, v0, v2}, Lcom/samsung/android/settings/extended/ui/K4Report;->writeEntry(Ljava/util/zip/ZipOutputStream;Ljava/lang/String;Ljava/lang/String;)V

    .line 405
    const-string v0, "paths.txt"

    const/16 v17, 0x1

    aget-object v2, v20, v17

    invoke-static {v1, v0, v2}, Lcom/samsung/android/settings/extended/ui/K4Report;->writeEntry(Ljava/util/zip/ZipOutputStream;Ljava/lang/String;Ljava/lang/String;)V

    .line 406
    invoke-virtual {v4, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4ad

    const-string v0, "events.txt"

    invoke-virtual/range {v33 .. v33}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v0, v2}, Lcom/samsung/android/settings/extended/ui/K4Report;->writeEntry(Ljava/util/zip/ZipOutputStream;Ljava/lang/String;Ljava/lang/String;)V

    .line 407
    :cond_4ad
    invoke-virtual {v4, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4bc

    const-string v0, "rules.txt"

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v0, v2}, Lcom/samsung/android/settings/extended/ui/K4Report;->writeEntry(Ljava/util/zip/ZipOutputStream;Ljava/lang/String;Ljava/lang/String;)V

    .line 408
    :cond_4bc
    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4cb

    const-string v0, "events_previous.txt"

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v0, v2}, Lcom/samsung/android/settings/extended/ui/K4Report;->writeEntry(Ljava/util/zip/ZipOutputStream;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_4cb
    .catchall {:try_start_43f .. :try_end_4cb} :catchall_4cf

    .line 409
    :cond_4cb
    invoke-virtual {v1}, Ljava/util/zip/ZipOutputStream;->close()V

    .line 410
    return-void

    .line 393
    :catchall_4cf
    move-exception v0

    move-object v2, v0

    :try_start_4d1
    invoke-virtual {v1}, Ljava/util/zip/ZipOutputStream;->close()V
    :try_end_4d4
    .catchall {:try_start_4d1 .. :try_end_4d4} :catchall_4d5

    goto :goto_4d9

    :catchall_4d5
    move-exception v0

    invoke-virtual {v2, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_4d9
    throw v2
.end method

.method private static writeEntry(Ljava/util/zip/ZipOutputStream;Ljava/lang/String;Ljava/lang/String;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 166
    new-instance v0, Ljava/util/zip/ZipEntry;

    invoke-direct {v0, p1}, Ljava/util/zip/ZipEntry;-><init>(Ljava/lang/String;)V

    .line 167
    const-wide/16 v1, 0x0

    invoke-virtual {v0, v1, v2}, Ljava/util/zip/ZipEntry;->setTime(J)V

    .line 168
    invoke-virtual {p0, v0}, Ljava/util/zip/ZipOutputStream;->putNextEntry(Ljava/util/zip/ZipEntry;)V

    .line 169
    sget-object p1, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-virtual {p2, p1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/util/zip/ZipOutputStream;->write([B)V

    .line 170
    invoke-virtual {p0}, Ljava/util/zip/ZipOutputStream;->closeEntry()V

    .line 171
    return-void
.end method
