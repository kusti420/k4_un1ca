.class final Lcom/android/systemupdater/Ota;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/systemupdater/Ota$Meta;,
        Lcom/android/systemupdater/Ota$Transfer;,
        Lcom/android/systemupdater/Ota$ServerFailure;,
        Lcom/android/systemupdater/Ota$ProgressCb;,
        Lcom/android/systemupdater/Ota$LowBatteryException;
    }
.end annotation


# static fields
.field static final BASE_URL:Ljava/lang/String;

.field static final DIR:Ljava/io/File;

.field static final META_URL:Ljava/lang/String;

.field static final ORS:Ljava/io/File;

.field static final PART:Ljava/io/File;

.field static final PREFS:Ljava/lang/String; = "ota"

.field static final ZIP:Ljava/io/File;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    invoke-static {}, Lcom/android/systemupdater/Ota;->baseUrl()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/systemupdater/Ota;->BASE_URL:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "ota.json"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/systemupdater/Ota;->META_URL:Ljava/lang/String;

    new-instance v0, Ljava/io/File;

    const-string v1, "/data/ota_package"

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/android/systemupdater/Ota;->DIR:Ljava/io/File;

    new-instance v1, Ljava/io/File;

    const-string v2, "update.zip"

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    sput-object v1, Lcom/android/systemupdater/Ota;->ZIP:Ljava/io/File;

    new-instance v1, Ljava/io/File;

    const-string v2, "update.zip.part"

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    sput-object v1, Lcom/android/systemupdater/Ota;->PART:Ljava/io/File;

    new-instance v0, Ljava/io/File;

    const-string v1, "/cache/recovery/openrecoveryscript"

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/android/systemupdater/Ota;->ORS:Ljava/io/File;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static baseUrl()Ljava/lang/String;
    .registers 6

    const-string v0, ""

    :try_start_2
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v1

    const-string v2, "getprop"

    const-string v3, "debug.systemupdater.url"

    filled-new-array {v2, v3}, [Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/Runtime;->exec([Ljava/lang/String;)Ljava/lang/Process;

    move-result-object v1

    const/16 v2, 0x200

    new-array v2, v2, [B

    invoke-virtual {v1}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/io/InputStream;->read([B)I

    move-result v1

    if-lez v1, :cond_2c

    new-instance v3, Ljava/lang/String;

    sget-object v4, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    const/4 v5, 0x0

    invoke-direct {v3, v2, v5, v1, v4}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0
    :try_end_2c
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2c} :catch_2c

    :catch_2c
    :cond_2c
    const-string v1, "https?://[^\\s]+/"

    invoke-virtual {v0, v1}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_36

    const-string v0, "https://pub-6767d80b221d428f97378974ab2f32f0.r2.dev/"

    :cond_36
    return-object v0
.end method

.method private static bootCount(Landroid/content/Context;)I
    .registers 4

    const/4 v0, -0x1

    :try_start_1
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string v1, "boot_count"

    invoke-static {p0, v1, v0}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result p0
    :try_end_b
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_b} :catch_c

    return p0

    :catch_c
    move-exception p0

    const-string v1, "SystemUpdater"

    const-string v2, "Boot count unavailable"

    invoke-static {v1, v2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return v0
.end method

.method static cached(Landroid/content/Context;)Lcom/android/systemupdater/Ota$Meta;
    .registers 3

    const/4 v0, 0x0

    :try_start_1
    invoke-static {p0}, Lcom/android/systemupdater/Ota;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v1, "meta"

    invoke-interface {p0, v1, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_e

    return-object v0

    :cond_e
    invoke-static {p0}, Lcom/android/systemupdater/Ota$Meta;->parse(Ljava/lang/String;)Lcom/android/systemupdater/Ota$Meta;

    move-result-object p0
    :try_end_12
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_12} :catch_13

    return-object p0

    :catch_13
    return-object v0
.end method

.method static declared-synchronized cleanup(Landroid/content/Context;)V
    .registers 9

    const-string v0, "ok:"

    const-string v1, "fail:"

    const-class v2, Lcom/android/systemupdater/Ota;

    monitor-enter v2

    const/4 v3, 0x0

    :try_start_8
    invoke-static {v3}, Landroid/os/UserHandle;->getUserHandleForUid(I)Landroid/os/UserHandle;

    move-result-object v3

    invoke-static {}, Landroid/os/Process;->myUserHandle()Landroid/os/UserHandle;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/os/UserHandle;->equals(Ljava/lang/Object;)Z

    move-result v3
    :try_end_14
    .catchall {:try_start_8 .. :try_end_14} :catchall_11f

    if-nez v3, :cond_18

    monitor-exit v2

    return-void

    :cond_18
    :try_start_18
    invoke-static {p0}, Lcom/android/systemupdater/Ota;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v3

    const-string v4, "installing"

    const/4 v5, 0x0

    invoke-interface {v3, v4, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_50

    const-string v5, "install_boot"

    invoke-interface {v3, v5}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_50

    invoke-static {p0}, Lcom/android/systemupdater/Ota;->bootCount(Landroid/content/Context;)I

    move-result v5

    const-string v6, "install_boot"

    const/4 v7, -0x1

    invoke-interface {v3, v6, v7}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v6

    if-ltz v5, :cond_4e

    if-ne v5, v6, :cond_3d

    goto :goto_4e

    :cond_3d
    if-gez v6, :cond_50

    invoke-interface {v3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "install_boot"

    invoke-interface {p0, v0, v5}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_4c
    .catchall {:try_start_18 .. :try_end_4c} :catchall_11f

    monitor-exit v2

    return-void

    :cond_4e
    :goto_4e
    monitor-exit v2

    return-void

    :cond_50
    if-eqz v4, :cond_69

    :try_start_52
    const-string v5, "install_boot"

    invoke-interface {v3, v5}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_69

    invoke-static {}, Lcom/android/systemupdater/Ota;->hasScriptContents()Z

    move-result v5

    if-eqz v5, :cond_69

    sget-object v5, Lcom/android/systemupdater/Ota;->ORS:Ljava/io/File;

    invoke-virtual {v5}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v5

    invoke-static {v5}, Ljava/nio/file/Files;->delete(Ljava/nio/file/Path;)V

    :cond_69
    invoke-static {}, Lcom/android/systemupdater/Ota;->ownsScript()Z

    move-result v5

    if-eqz v5, :cond_78

    sget-object v5, Lcom/android/systemupdater/Ota;->ORS:Ljava/io/File;

    invoke-virtual {v5}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v5

    invoke-static {v5}, Ljava/nio/file/Files;->delete(Ljava/nio/file/Path;)V

    :cond_78
    invoke-static {}, Lcom/android/systemupdater/Ota;->stagedScript()Ljava/io/File;

    move-result-object v5

    invoke-virtual {v5}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v5

    invoke-static {v5}, Ljava/nio/file/Files;->deleteIfExists(Ljava/nio/file/Path;)Z
    :try_end_83
    .catch Ljava/io/IOException; {:try_start_52 .. :try_end_83} :catch_115
    .catchall {:try_start_52 .. :try_end_83} :catchall_11f

    :try_start_83
    invoke-static {p0}, Lcom/android/systemupdater/Ota;->cached(Landroid/content/Context;)Lcom/android/systemupdater/Ota$Meta;

    move-result-object p0

    if-eqz p0, :cond_8c

    iget-object v5, p0, Lcom/android/systemupdater/Ota$Meta;->version:Ljava/lang/String;

    goto :goto_8d

    :cond_8c
    move-object v5, v4

    :goto_8d
    sget-object v6, Lcom/android/systemupdater/Ota;->ZIP:Ljava/io/File;

    const-string v7, "verified"

    invoke-static {v3, v6, v7, p0, v5}, Lcom/android/systemupdater/Ota;->cleanupDownload(Landroid/content/SharedPreferences;Ljava/io/File;Ljava/lang/String;Lcom/android/systemupdater/Ota$Meta;Ljava/lang/String;)V

    sget-object v6, Lcom/android/systemupdater/Ota;->PART:Ljava/io/File;

    const-string v7, "part"

    invoke-static {v3, v6, v7, p0, v5}, Lcom/android/systemupdater/Ota;->cleanupDownload(Landroid/content/SharedPreferences;Ljava/io/File;Ljava/lang/String;Lcom/android/systemupdater/Ota$Meta;Ljava/lang/String;)V

    if-nez p0, :cond_aa

    invoke-interface {v3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v5, "verified_sha"

    invoke-interface {p0, v5}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_aa
    if-nez v4, :cond_d9

    const-string p0, "result"

    const-string v0, ""

    invoke-interface {v3, p0, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "fail:"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_113

    invoke-static {}, Lcom/android/systemupdater/Ota;->currentVersion()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x5

    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/android/systemupdater/Ota;->compare(Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    if-ltz p0, :cond_113

    invoke-interface {v3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "result"

    invoke-interface {p0, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    :goto_d5
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto :goto_113

    :cond_d9
    invoke-interface {v3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v3, "installing"

    invoke-interface {p0, v3}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v3, "install_boot"

    invoke-interface {p0, v3}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v3, "result"

    invoke-static {}, Lcom/android/systemupdater/Ota;->currentVersion()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5, v4}, Lcom/android/systemupdater/Ota;->compare(Ljava/lang/String;Ljava/lang/String;)I

    move-result v5

    if-ltz v5, :cond_102

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_10e

    :cond_102
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_10e
    invoke-interface {p0, v3, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0
    :try_end_112
    .catchall {:try_start_83 .. :try_end_112} :catchall_11f

    goto :goto_d5

    :cond_113
    :goto_113
    monitor-exit v2

    return-void

    :catch_115
    move-exception p0

    :try_start_116
    const-string v0, "SystemUpdater"

    const-string v1, "Could not clean up recovery job"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_11d
    .catchall {:try_start_116 .. :try_end_11d} :catchall_11f

    monitor-exit v2

    return-void

    :catchall_11f
    move-exception p0

    :try_start_120
    monitor-exit v2
    :try_end_121
    .catchall {:try_start_120 .. :try_end_121} :catchall_11f

    throw p0
.end method

.method private static cleanupDownload(Landroid/content/SharedPreferences;Ljava/io/File;Ljava/lang/String;Lcom/android/systemupdater/Ota$Meta;Ljava/lang/String;)V
    .registers 10

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "_sha"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x0

    invoke-interface {p0, v0, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "_version"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {p0, v3, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_3a

    if-eqz p3, :cond_3b

    if-eqz v0, :cond_3b

    iget-object p3, p3, Lcom/android/systemupdater/Ota$Meta;->sha256:Ljava/lang/String;

    invoke-virtual {v0, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_3b

    goto :goto_7b

    :cond_3a
    move-object p4, v2

    :cond_3b
    invoke-static {p4}, Lcom/android/systemupdater/Ota;->validVersion(Ljava/lang/String;)Z

    move-result p3

    if-eqz p3, :cond_7b

    invoke-static {}, Lcom/android/systemupdater/Ota;->currentVersion()Ljava/lang/String;

    move-result-object p3

    invoke-static {p4, p3}, Lcom/android/systemupdater/Ota;->compare(Ljava/lang/String;Ljava/lang/String;)I

    move-result p3

    if-gtz p3, :cond_7b

    invoke-static {p1}, Lcom/android/systemupdater/Ota;->deleteOwnedDownload(Ljava/io/File;)V

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, p1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, p1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_7b
    :goto_7b
    return-void
.end method

.method private static clearScript(Landroid/content/SharedPreferences;)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-static {}, Lcom/android/systemupdater/Ota;->ownsScript()Z

    move-result v0

    if-eqz v0, :cond_f

    sget-object v0, Lcom/android/systemupdater/Ota;->ORS:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v0

    invoke-static {v0}, Ljava/nio/file/Files;->delete(Ljava/nio/file/Path;)V

    :cond_f
    invoke-static {p0}, Lcom/android/systemupdater/Ota;->discardPreparation(Landroid/content/SharedPreferences;)V

    return-void
.end method

.method static compare(Ljava/lang/String;Ljava/lang/String;)I
    .registers 9

    const-string v0, "\\."

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    move v1, v0

    :goto_c
    array-length v2, p0

    array-length v3, p1

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v2

    if-ge v1, v2, :cond_37

    array-length v2, p0

    const-wide/16 v3, 0x0

    if-ge v1, v2, :cond_20

    aget-object v2, p0, v1

    invoke-static {v2}, Lcom/android/systemupdater/Ota;->parse(Ljava/lang/String;)J

    move-result-wide v5

    goto :goto_21

    :cond_20
    move-wide v5, v3

    :goto_21
    array-length v2, p1

    if-ge v1, v2, :cond_2a

    aget-object v2, p1, v1

    invoke-static {v2}, Lcom/android/systemupdater/Ota;->parse(Ljava/lang/String;)J

    move-result-wide v3

    :cond_2a
    cmp-long v2, v5, v3

    if-eqz v2, :cond_34

    if-gez v2, :cond_32

    const/4 p0, -0x1

    return p0

    :cond_32
    const/4 p0, 0x1

    return p0

    :cond_34
    add-int/lit8 v1, v1, 0x1

    goto :goto_c

    :cond_37
    return v0
.end method

.method static currentVersion()Ljava/lang/String;
    .registers 7

    const-string v0, "OneUI(\\d+(?:\\.\\d+)*)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sget-object v1, Landroid/os/Build;->DISPLAY:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/regex/Matcher;->find()Z

    move-result v1

    if-nez v1, :cond_15

    const-string v0, "0"

    return-object v0

    :cond_15
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v0

    const-string v2, "\\."

    invoke-virtual {v0, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    array-length v2, v0

    const/4 v3, 0x0

    :goto_27
    if-ge v3, v2, :cond_45

    aget-object v4, v0, v3

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v5

    const/16 v6, 0x8

    if-lt v5, v6, :cond_34

    goto :goto_45

    :cond_34
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v5

    if-lez v5, :cond_3f

    const/16 v5, 0x2e

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_3f
    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v3, v3, 0x1

    goto :goto_27

    :cond_45
    :goto_45
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static deleteOwnedDownload(Ljava/io/File;)V
    .registers 3

    :try_start_0
    invoke-virtual {p0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/system/Os;->lstat(Ljava/lang/String;)Landroid/system/StructStat;

    move-result-object v0

    iget v0, v0, Landroid/system/StructStat;->st_uid:I

    invoke-static {}, Landroid/os/Process;->myUid()I

    move-result v1

    if-ne v0, v1, :cond_13

    invoke-virtual {p0}, Ljava/io/File;->delete()Z
    :try_end_13
    .catch Landroid/system/ErrnoException; {:try_start_0 .. :try_end_13} :catch_13

    :catch_13
    :cond_13
    return-void
.end method

.method private static discardPreparation(Landroid/content/SharedPreferences;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    :goto_1
    const/4 v1, 0x2

    if-ge v0, v1, :cond_29

    :try_start_4
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "installing"

    invoke-interface {v1, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "install_boot"

    invoke-interface {v1, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    move-result v1
    :try_end_18
    .catchall {:try_start_4 .. :try_end_18} :catchall_31

    if-eqz v1, :cond_26

    invoke-static {}, Lcom/android/systemupdater/Ota;->stagedScript()Ljava/io/File;

    move-result-object p0

    invoke-virtual {p0}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object p0

    invoke-static {p0}, Ljava/nio/file/Files;->deleteIfExists(Ljava/nio/file/Path;)Z

    return-void

    :cond_26
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_29
    :try_start_29
    new-instance p0, Ljava/io/IOException;

    const-string v0, "Could not clear cancelled update state."

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_31
    .catchall {:try_start_29 .. :try_end_31} :catchall_31

    :catchall_31
    move-exception p0

    invoke-static {}, Lcom/android/systemupdater/Ota;->stagedScript()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v0

    invoke-static {v0}, Ljava/nio/file/Files;->deleteIfExists(Ljava/nio/file/Path;)Z

    throw p0
.end method

.method static fetch(Landroid/content/Context;)Lcom/android/systemupdater/Ota$Meta;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    new-instance v0, Lcom/android/systemupdater/Ota$Transfer;

    invoke-direct {v0}, Lcom/android/systemupdater/Ota$Transfer;-><init>()V

    invoke-static {p0, v0}, Lcom/android/systemupdater/Ota;->fetch(Landroid/content/Context;Lcom/android/systemupdater/Ota$Transfer;)Lcom/android/systemupdater/Ota$Meta;

    move-result-object p0

    return-object p0
.end method

.method static fetch(Landroid/content/Context;Lcom/android/systemupdater/Ota$Transfer;)Lcom/android/systemupdater/Ota$Meta;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    invoke-static {p1}, Lcom/android/systemupdater/Ota;->query(Lcom/android/systemupdater/Ota$Transfer;)Lcom/android/systemupdater/Ota$Meta;

    move-result-object v0

    monitor-enter p1

    :try_start_5
    invoke-virtual {p1}, Lcom/android/systemupdater/Ota$Transfer;->check()V

    invoke-virtual {v0, p0}, Lcom/android/systemupdater/Ota$Meta;->publish(Landroid/content/Context;)V

    monitor-exit p1

    return-object v0

    :catchall_d
    move-exception p0

    monitor-exit p1
    :try_end_f
    .catchall {:try_start_5 .. :try_end_f} :catchall_d

    throw p0
.end method

.method private static hasScriptContents()Z
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-static {}, Lcom/android/systemupdater/Ota;->script()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v0, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    sget-object v1, Lcom/android/systemupdater/Ota;->ORS:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v2

    sget-object v3, Ljava/nio/file/LinkOption;->NOFOLLOW_LINKS:Ljava/nio/file/LinkOption;

    filled-new-array {v3}, [Ljava/nio/file/LinkOption;

    move-result-object v3

    invoke-static {v2, v3}, Ljava/nio/file/Files;->isRegularFile(Ljava/nio/file/Path;[Ljava/nio/file/LinkOption;)Z

    move-result v2

    if-eqz v2, :cond_36

    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v2

    array-length v4, v0

    int-to-long v4, v4

    cmp-long v2, v2, v4

    if-nez v2, :cond_36

    invoke-virtual {v1}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v1

    invoke-static {v1}, Ljava/nio/file/Files;->readAllBytes(Ljava/nio/file/Path;)[B

    move-result-object v1

    invoke-static {v1, v0}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v0

    if-eqz v0, :cond_36

    const/4 v0, 0x1

    return v0

    :cond_36
    const/4 v0, 0x0

    return v0
.end method

.method static declared-synchronized installAndReboot(Landroid/content/Context;Lcom/android/systemupdater/Ota$Meta;)V
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const-class v0, Lcom/android/systemupdater/Ota;

    monitor-enter v0

    :try_start_3
    invoke-static {p0, p1}, Lcom/android/systemupdater/Ota;->readyFor(Landroid/content/Context;Lcom/android/systemupdater/Ota$Meta;)Z

    move-result v1

    if-eqz v1, :cond_119

    invoke-static {p0}, Lcom/android/systemupdater/Ota;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-static {}, Lcom/android/systemupdater/Ota;->stagedScript()Ljava/io/File;

    move-result-object v2

    invoke-static {p0}, Lcom/android/systemupdater/Ota;->bootCount(Landroid/content/Context;)I

    move-result v3

    if-ltz v3, :cond_111

    sget-object v4, Lcom/android/systemupdater/Ota;->ORS:Ljava/io/File;

    invoke-virtual {v4}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v5

    sget-object v6, Ljava/nio/file/LinkOption;->NOFOLLOW_LINKS:Ljava/nio/file/LinkOption;

    filled-new-array {v6}, [Ljava/nio/file/LinkOption;

    move-result-object v6

    invoke-static {v5, v6}, Ljava/nio/file/Files;->exists(Ljava/nio/file/Path;[Ljava/nio/file/LinkOption;)Z

    move-result v5

    if-eqz v5, :cond_5f

    invoke-static {}, Lcom/android/systemupdater/Ota;->ownsScript()Z

    move-result v2

    if-eqz v2, :cond_57

    iget-object p1, p1, Lcom/android/systemupdater/Ota$Meta;->version:Ljava/lang/String;

    const-string v2, "installing"

    const/4 v4, 0x0

    invoke-interface {v1, v2, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_57

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v2, "install_boot"

    invoke-interface {p1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    move-result p1

    if-eqz p1, :cond_4f

    goto :goto_bb

    :cond_4f
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Could not save update state."

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_57
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Another recovery operation is already queued."

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_5f
    invoke-static {p0}, Lcom/android/systemupdater/Ota;->installPowerOk(Landroid/content/Context;)Z

    move-result v5

    if-eqz v5, :cond_10b

    invoke-virtual {v2}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v5

    invoke-static {v5}, Ljava/nio/file/Files;->deleteIfExists(Ljava/nio/file/Path;)Z

    invoke-virtual {v2}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v5

    const/4 v6, 0x0

    new-array v6, v6, [Ljava/nio/file/attribute/FileAttribute;

    invoke-static {v5, v6}, Ljava/nio/file/Files;->createFile(Ljava/nio/file/Path;[Ljava/nio/file/attribute/FileAttribute;)Ljava/nio/file/Path;

    new-instance v5, Ljava/io/FileOutputStream;

    invoke-direct {v5, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_7b
    .catchall {:try_start_3 .. :try_end_7b} :catchall_121

    :try_start_7b
    invoke-static {}, Lcom/android/systemupdater/Ota;->script()Ljava/lang/String;

    move-result-object v6

    sget-object v7, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v6, v7}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/io/FileOutputStream;->write([B)V

    invoke-virtual {v5}, Ljava/io/FileOutputStream;->getFD()Ljava/io/FileDescriptor;

    move-result-object v6

    invoke-virtual {v6}, Ljava/io/FileDescriptor;->sync()V
    :try_end_8f
    .catchall {:try_start_7b .. :try_end_8f} :catchall_101

    :try_start_8f
    invoke-virtual {v5}, Ljava/io/FileOutputStream;->close()V

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v5

    const-string v6, "installing"

    iget-object p1, p1, Lcom/android/systemupdater/Ota$Meta;->version:Ljava/lang/String;

    invoke-interface {v5, v6, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v5, "install_boot"

    invoke-interface {p1, v5, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    move-result p1

    if-eqz p1, :cond_f6

    invoke-static {p0}, Lcom/android/systemupdater/Ota;->installPowerOk(Landroid/content/Context;)Z

    move-result p1
    :try_end_ae
    .catchall {:try_start_8f .. :try_end_ae} :catchall_121

    if-eqz p1, :cond_ed

    :try_start_b0
    invoke-virtual {v4}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object p1

    invoke-virtual {v2}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v2

    invoke-static {p1, v2}, Ljava/nio/file/Files;->createLink(Ljava/nio/file/Path;Ljava/nio/file/Path;)Ljava/nio/file/Path;
    :try_end_bb
    .catch Ljava/io/IOException; {:try_start_b0 .. :try_end_bb} :catch_e1
    .catchall {:try_start_b0 .. :try_end_bb} :catchall_121

    :goto_bb
    :try_start_bb
    invoke-static {p0}, Lcom/android/systemupdater/Ota;->installPowerOk(Landroid/content/Context;)Z

    move-result p1

    if-nez p1, :cond_c7

    new-instance p0, Lcom/android/systemupdater/Ota$LowBatteryException;

    invoke-direct {p0}, Lcom/android/systemupdater/Ota$LowBatteryException;-><init>()V

    throw p0

    :cond_c7
    const-class p1, Landroid/os/PowerManager;

    invoke-virtual {p0, p1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/os/PowerManager;

    const-string p1, "recovery"

    invoke-virtual {p0, p1}, Landroid/os/PowerManager;->reboot(Ljava/lang/String;)V

    new-instance p0, Ljava/io/IOException;

    const-string p1, "Recovery reboot did not start."

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_dc
    .catchall {:try_start_bb .. :try_end_dc} :catchall_dc

    :catchall_dc
    move-exception p0

    :try_start_dd
    invoke-static {v1}, Lcom/android/systemupdater/Ota;->clearScript(Landroid/content/SharedPreferences;)V

    throw p0

    :catch_e1
    move-exception p0

    invoke-static {v1}, Lcom/android/systemupdater/Ota;->discardPreparation(Landroid/content/SharedPreferences;)V

    new-instance p1, Ljava/io/IOException;

    const-string v1, "Could not queue update. Check for another recovery operation."

    invoke-direct {p1, v1, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p1

    :cond_ed
    invoke-static {v1}, Lcom/android/systemupdater/Ota;->discardPreparation(Landroid/content/SharedPreferences;)V

    new-instance p0, Lcom/android/systemupdater/Ota$LowBatteryException;

    invoke-direct {p0}, Lcom/android/systemupdater/Ota$LowBatteryException;-><init>()V

    throw p0

    :cond_f6
    invoke-static {v1}, Lcom/android/systemupdater/Ota;->discardPreparation(Landroid/content/SharedPreferences;)V

    new-instance p0, Ljava/io/IOException;

    const-string p1, "Could not save update state."

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_101
    .catchall {:try_start_dd .. :try_end_101} :catchall_121

    :catchall_101
    move-exception p0

    :try_start_102
    invoke-virtual {v5}, Ljava/io/FileOutputStream;->close()V
    :try_end_105
    .catchall {:try_start_102 .. :try_end_105} :catchall_106

    goto :goto_10a

    :catchall_106
    move-exception p1

    :try_start_107
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_10a
    throw p0

    :cond_10b
    new-instance p0, Lcom/android/systemupdater/Ota$LowBatteryException;

    invoke-direct {p0}, Lcom/android/systemupdater/Ota$LowBatteryException;-><init>()V

    throw p0

    :cond_111
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Could not save update state."

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_119
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "update not downloaded and verified"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :catchall_121
    move-exception p0

    monitor-exit v0
    :try_end_123
    .catchall {:try_start_107 .. :try_end_123} :catchall_121

    throw p0
.end method

.method static installPowerOk(Landroid/content/Context;)Z
    .registers 3

    const-class v0, Landroid/os/BatteryManager;

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/os/BatteryManager;

    if-eqz p0, :cond_1b

    const/4 v0, 0x4

    invoke-virtual {p0, v0}, Landroid/os/BatteryManager;->getIntProperty(I)I

    move-result v0

    const/16 v1, 0x1e

    if-ge v0, v1, :cond_19

    invoke-virtual {p0}, Landroid/os/BatteryManager;->isCharging()Z

    move-result p0

    if-eqz p0, :cond_1b

    :cond_19
    const/4 p0, 0x1

    return p0

    :cond_1b
    const/4 p0, 0x0

    return p0
.end method

.method private static ownsScript()Z
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-static {}, Lcom/android/systemupdater/Ota;->stagedScript()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v1

    sget-object v2, Ljava/nio/file/LinkOption;->NOFOLLOW_LINKS:Ljava/nio/file/LinkOption;

    filled-new-array {v2}, [Ljava/nio/file/LinkOption;

    move-result-object v2

    invoke-static {v1, v2}, Ljava/nio/file/Files;->isRegularFile(Ljava/nio/file/Path;[Ljava/nio/file/LinkOption;)Z

    move-result v1

    if-eqz v1, :cond_2c

    invoke-static {}, Lcom/android/systemupdater/Ota;->hasScriptContents()Z

    move-result v1

    if-eqz v1, :cond_2c

    sget-object v1, Lcom/android/systemupdater/Ota;->ORS:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v1

    invoke-virtual {v0}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v0

    invoke-static {v1, v0}, Ljava/nio/file/Files;->isSameFile(Ljava/nio/file/Path;Ljava/nio/file/Path;)Z

    move-result v0

    if-eqz v0, :cond_2c

    const/4 v0, 0x1

    return v0

    :cond_2c
    const/4 v0, 0x0

    return v0
.end method

.method private static parse(Ljava/lang/String;)J
    .registers 3

    :try_start_0
    invoke-static {p0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v0
    :try_end_4
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_4} :catch_5

    return-wide v0

    :catch_5
    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method static prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .registers 3

    const-string v0, "ota"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method

.method static query(Lcom/android/systemupdater/Ota$Transfer;)Lcom/android/systemupdater/Ota$Meta;
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const-string v0, "server answered "

    sget-object v1, Lcom/android/systemupdater/Ota;->META_URL:Ljava/lang/String;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "?t="

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/android/systemupdater/Ota$Transfer;->open(Ljava/lang/String;)Ljava/net/HttpURLConnection;

    move-result-object v1

    const/16 v2, 0x3a98

    invoke-virtual {v1, v2}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    invoke-virtual {v1, v2}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/net/HttpURLConnection;->setUseCaches(Z)V

    :try_start_2c
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v3

    invoke-virtual {p0}, Lcom/android/systemupdater/Ota$Transfer;->check()V

    const/16 v4, 0x1f4

    if-lt v3, v4, :cond_42

    const/16 v4, 0x258

    if-lt v3, v4, :cond_3c

    goto :goto_42

    :cond_3c
    new-instance v0, Lcom/android/systemupdater/Ota$ServerFailure;

    invoke-direct {v0, v3}, Lcom/android/systemupdater/Ota$ServerFailure;-><init>(I)V

    throw v0

    :cond_42
    :goto_42
    const/16 v4, 0xc8

    if-ne v3, v4, :cond_84

    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v0

    invoke-virtual {p0}, Lcom/android/systemupdater/Ota$Transfer;->check()V

    new-instance v3, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v3}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/16 v4, 0x2000

    new-array v4, v4, [B

    :goto_56
    invoke-virtual {v0, v4}, Ljava/io/InputStream;->read([B)I

    move-result v5

    if-lez v5, :cond_73

    invoke-virtual {p0}, Lcom/android/systemupdater/Ota$Transfer;->check()V

    invoke-virtual {v3, v4, v2, v5}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    invoke-virtual {v3}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v5

    const/high16 v6, 0x40000

    if-gt v5, v6, :cond_6b

    goto :goto_56

    :cond_6b
    new-instance v0, Ljava/lang/Exception;

    const-string v2, "ota.json too large"

    invoke-direct {v0, v2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_73
    invoke-virtual {p0}, Lcom/android/systemupdater/Ota$Transfer;->check()V

    const-string v0, "UTF-8"

    invoke-virtual {v3, v0}, Ljava/io/ByteArrayOutputStream;->toString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/systemupdater/Ota$Meta;->parse(Ljava/lang/String;)Lcom/android/systemupdater/Ota$Meta;

    move-result-object v0
    :try_end_80
    .catchall {:try_start_2c .. :try_end_80} :catchall_96

    invoke-virtual {p0, v1}, Lcom/android/systemupdater/Ota$Transfer;->close(Ljava/net/HttpURLConnection;)V

    return-object v0

    :cond_84
    :try_start_84
    new-instance v2, Ljava/lang/Exception;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v2
    :try_end_96
    .catchall {:try_start_84 .. :try_end_96} :catchall_96

    :catchall_96
    move-exception v0

    invoke-virtual {p0, v1}, Lcom/android/systemupdater/Ota$Transfer;->close(Ljava/net/HttpURLConnection;)V

    throw v0
.end method

.method static readyFor(Landroid/content/Context;Lcom/android/systemupdater/Ota$Meta;)Z
    .registers 6

    invoke-static {p0}, Lcom/android/systemupdater/Ota;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    if-eqz p1, :cond_2a

    sget-object v0, Lcom/android/systemupdater/Ota;->ZIP:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v1

    if-eqz v1, :cond_2a

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v0

    iget-wide v2, p1, Lcom/android/systemupdater/Ota$Meta;->size:J

    cmp-long v0, v0, v2

    if-nez v0, :cond_2a

    iget-object p1, p1, Lcom/android/systemupdater/Ota$Meta;->sha256:Ljava/lang/String;

    const-string v0, "verified_sha"

    const-string v1, ""

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2a

    const/4 p0, 0x1

    return p0

    :cond_2a
    const/4 p0, 0x0

    return p0
.end method

.method static reusableBytes(Landroid/content/Context;Lcom/android/systemupdater/Ota$Meta;)J
    .registers 6

    iget-object v0, p1, Lcom/android/systemupdater/Ota$Meta;->sha256:Ljava/lang/String;

    invoke-static {p0}, Lcom/android/systemupdater/Ota;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v1, "part_sha"

    const-string v2, ""

    invoke-interface {p0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    const-wide/16 v0, 0x0

    if-eqz p0, :cond_2a

    sget-object p0, Lcom/android/systemupdater/Ota;->PART:Ljava/io/File;

    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v2

    if-nez v2, :cond_1f

    goto :goto_2a

    :cond_1f
    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v2

    iget-wide p0, p1, Lcom/android/systemupdater/Ota$Meta;->size:J

    cmp-long p0, v2, p0

    if-gtz p0, :cond_2a

    return-wide v2

    :cond_2a
    :goto_2a
    return-wide v0
.end method

.method private static script()Ljava/lang/String;
    .registers 3

    sget-object v0, Lcom/android/systemupdater/Ota;->ZIP:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "set tw_screen_timeout_secs 0\nset tw_no_screen_timeout 1\ncmd printf \'\\001\' | dd of=/dev/block/by-name/param bs=1 count=1 conv=notrunc\ninstall "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\nreboot\n"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static sha256(Ljava/io/File;Lcom/android/systemupdater/Ota$ProgressCb;)Ljava/lang/String;
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const-string v0, "SHA-256"

    invoke-static {v0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v0

    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v1

    new-instance v3, Ljava/io/FileInputStream;

    invoke-direct {v3, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    const/high16 p0, 0x100000

    :try_start_11
    new-array p0, p0, [B

    const-wide/16 v4, 0x0

    :cond_15
    :goto_15
    invoke-virtual {v3, p0}, Ljava/io/FileInputStream;->read([B)I

    move-result v6

    const/4 v7, 0x0

    if-lez v6, :cond_27

    invoke-virtual {v0, p0, v7, v6}, Ljava/security/MessageDigest;->update([BII)V

    int-to-long v6, v6

    add-long/2addr v4, v6

    if-eqz p1, :cond_15

    invoke-interface {p1, v4, v5, v1, v2}, Lcom/android/systemupdater/Ota$ProgressCb;->progress(JJ)V
    :try_end_26
    .catchall {:try_start_11 .. :try_end_26} :catchall_51

    goto :goto_15

    :cond_27
    invoke-virtual {v3}, Ljava/io/FileInputStream;->close()V

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0}, Ljava/security/MessageDigest;->digest()[B

    move-result-object p1

    array-length v0, p1

    :goto_34
    if-ge v7, v0, :cond_4c

    aget-byte v1, p1, v7

    invoke-static {v1}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "%02x"

    invoke-static {v2, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v7, v7, 0x1

    goto :goto_34

    :cond_4c
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :catchall_51
    move-exception p0

    :try_start_52
    invoke-virtual {v3}, Ljava/io/FileInputStream;->close()V
    :try_end_55
    .catchall {:try_start_52 .. :try_end_55} :catchall_56

    goto :goto_5a

    :catchall_56
    move-exception p1

    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_5a
    throw p0
.end method

.method private static stagedScript()Ljava/io/File;
    .registers 3

    new-instance v0, Ljava/io/File;

    sget-object v1, Lcom/android/systemupdater/Ota;->ORS:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v1

    const-string v2, "k4-update-script"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method static validVersion(Ljava/lang/String;)Z
    .registers 2

    if-eqz p0, :cond_c

    const-string v0, "[0-9]{1,7}(?:\\.[0-9]{1,7})*+"

    invoke-virtual {p0, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_c

    const/4 p0, 0x1

    return p0

    :cond_c
    const/4 p0, 0x0

    return p0
.end method
