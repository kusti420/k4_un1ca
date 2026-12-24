.class final Lcom/android/systemupdater/Ota;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/systemupdater/Ota$Meta;,
        Lcom/android/systemupdater/Ota$Failure;,
        Lcom/android/systemupdater/Ota$Reason;,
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

.field static final VARIANT:Ljava/lang/String;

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

    invoke-static {}, Lcom/android/systemupdater/Ota;->runningVariant()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/systemupdater/Ota;->VARIANT:Ljava/lang/String;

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

.method static declared-synchronized cleanup(Landroid/content/Context;)Z
    .registers 7

    const-class v0, Lcom/android/systemupdater/Ota;

    monitor-enter v0

    :try_start_3
    invoke-static {}, Lcom/android/systemupdater/Ota;->systemUser()Z

    move-result v1
    :try_end_7
    .catchall {:try_start_3 .. :try_end_7} :catchall_3e

    const/4 v2, 0x0

    if-nez v1, :cond_c

    monitor-exit v0

    return v2

    :cond_c
    :try_start_c
    invoke-static {p0}, Lcom/android/systemupdater/Ota;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-static {p0}, Lcom/android/systemupdater/Ota;->bootCount(Landroid/content/Context;)I

    move-result v3

    if-ltz v3, :cond_21

    const-string v4, "cleanup_boot"

    const/4 v5, -0x1

    invoke-interface {v1, v4, v5}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v4
    :try_end_1d
    .catchall {:try_start_c .. :try_end_1d} :catchall_3e

    if-ne v4, v3, :cond_21

    monitor-exit v0

    return v2

    :cond_21
    :try_start_21
    invoke-static {p0, v1}, Lcom/android/systemupdater/Ota;->finishLastBoot(Landroid/content/Context;Landroid/content/SharedPreferences;)Ljava/lang/Boolean;

    move-result-object p0
    :try_end_25
    .catchall {:try_start_21 .. :try_end_25} :catchall_3e

    if-nez p0, :cond_29

    monitor-exit v0

    return v2

    :cond_29
    if-ltz v3, :cond_38

    :try_start_2b
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "cleanup_boot"

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_38
    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0
    :try_end_3c
    .catchall {:try_start_2b .. :try_end_3c} :catchall_3e

    monitor-exit v0

    return p0

    :catchall_3e
    move-exception p0

    :try_start_3f
    monitor-exit v0
    :try_end_40
    .catchall {:try_start_3f .. :try_end_40} :catchall_3e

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

.method static cleanupMissed(Landroid/content/Context;)Z
    .registers 2

    invoke-static {p0}, Lcom/android/systemupdater/Ota;->bootCount(Landroid/content/Context;)I

    move-result v0

    if-ltz v0, :cond_e

    invoke-static {p0}, Lcom/android/systemupdater/Ota;->cleanup(Landroid/content/Context;)Z

    move-result p0

    if-eqz p0, :cond_e

    const/4 p0, 0x1

    return p0

    :cond_e
    const/4 p0, 0x0

    return p0
.end method

.method private static clearScript(Landroid/content/SharedPreferences;)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-string v0, "installing"

    invoke-interface {p0, v0}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_b

    invoke-static {p0}, Lcom/android/systemupdater/Ota;->withdraw(Landroid/content/SharedPreferences;)V

    :cond_b
    invoke-static {}, Lcom/android/systemupdater/Ota;->ownsCommand()Z

    move-result v0

    if-eqz v0, :cond_1c

    invoke-static {}, Lcom/android/systemupdater/Ota;->commandFile()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v0

    invoke-static {v0}, Ljava/nio/file/Files;->delete(Ljava/nio/file/Path;)V

    :cond_1c
    invoke-static {}, Lcom/android/systemupdater/Ota;->ownsScript()Z

    move-result v0

    if-eqz v0, :cond_2b

    sget-object v0, Lcom/android/systemupdater/Ota;->ORS:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v0

    invoke-static {v0}, Ljava/nio/file/Files;->delete(Ljava/nio/file/Path;)V

    :cond_2b
    invoke-static {}, Lcom/android/systemupdater/Ota;->syncJobFolder()V

    invoke-static {p0}, Lcom/android/systemupdater/Ota;->discardPreparation(Landroid/content/SharedPreferences;)V

    return-void
.end method

.method private static command()Ljava/lang/String;
    .registers 3

    sget-object v0, Lcom/android/systemupdater/Ota;->ZIP:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "--update_package="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\n"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static commandFile()Ljava/io/File;
    .registers 3

    new-instance v0, Ljava/io/File;

    sget-object v1, Lcom/android/systemupdater/Ota;->ORS:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v1

    const-string v2, "command"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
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

    if-ge v0, v1, :cond_3a

    :try_start_4
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "installing"

    invoke-interface {v1, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "install_boot"

    invoke-interface {v1, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "install_state"

    invoke-interface {v1, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    move-result v1
    :try_end_1e
    .catchall {:try_start_4 .. :try_end_1e} :catchall_42

    if-eqz v1, :cond_37

    invoke-static {}, Lcom/android/systemupdater/Ota;->stagedScript()Ljava/io/File;

    move-result-object p0

    invoke-virtual {p0}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object p0

    invoke-static {p0}, Ljava/nio/file/Files;->deleteIfExists(Ljava/nio/file/Path;)Z

    invoke-static {}, Lcom/android/systemupdater/Ota;->stagedCommand()Ljava/io/File;

    move-result-object p0

    invoke-virtual {p0}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object p0

    invoke-static {p0}, Ljava/nio/file/Files;->deleteIfExists(Ljava/nio/file/Path;)Z

    return-void

    :cond_37
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_3a
    :try_start_3a
    new-instance p0, Ljava/io/IOException;

    const-string v0, "Could not clear cancelled update state."

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_42
    .catchall {:try_start_3a .. :try_end_42} :catchall_42

    :catchall_42
    move-exception p0

    invoke-static {}, Lcom/android/systemupdater/Ota;->stagedScript()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v0

    invoke-static {v0}, Ljava/nio/file/Files;->deleteIfExists(Ljava/nio/file/Path;)Z

    invoke-static {}, Lcom/android/systemupdater/Ota;->stagedCommand()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v0

    invoke-static {v0}, Ljava/nio/file/Files;->deleteIfExists(Ljava/nio/file/Path;)Z

    throw p0
.end method

.method private static exists(Ljava/io/File;)Z
    .registers 2

    invoke-virtual {p0}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object p0

    sget-object v0, Ljava/nio/file/LinkOption;->NOFOLLOW_LINKS:Ljava/nio/file/LinkOption;

    filled-new-array {v0}, [Ljava/nio/file/LinkOption;

    move-result-object v0

    invoke-static {p0, v0}, Ljava/nio/file/Files;->exists(Ljava/nio/file/Path;[Ljava/nio/file/LinkOption;)Z

    move-result p0

    return p0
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

.method private static finishLastBoot(Landroid/content/Context;Landroid/content/SharedPreferences;)Ljava/lang/Boolean;
    .registers 26

    move-object/from16 v0, p1

    const-string v1, "installing"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/4 v4, -0x1

    const/4 v5, 0x0

    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v6

    const-string v7, "install_boot"

    if-eqz v3, :cond_34

    invoke-interface {v0, v7}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_34

    invoke-static/range {p0 .. p0}, Lcom/android/systemupdater/Ota;->bootCount(Landroid/content/Context;)I

    move-result v8

    invoke-interface {v0, v7, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v9

    if-ltz v8, :cond_33

    if-ne v8, v9, :cond_26

    goto :goto_33

    :cond_26
    if-gez v9, :cond_34

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0, v7, v8}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_33
    :goto_33
    return-object v6

    :cond_34
    invoke-static {v0}, Lcom/android/systemupdater/Ota;->published(Landroid/content/SharedPreferences;)Z

    move-result v8

    :try_start_38
    invoke-static {}, Lcom/android/systemupdater/Ota;->commandFile()Ljava/io/File;

    move-result-object v9

    invoke-static {}, Lcom/android/systemupdater/Ota;->command()Ljava/lang/String;

    move-result-object v10

    invoke-static {v9, v10}, Lcom/android/systemupdater/Ota;->has(Ljava/io/File;Ljava/lang/String;)Z

    move-result v9

    if-eqz v3, :cond_5f

    invoke-interface {v0, v7}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v10

    if-nez v10, :cond_5f

    sget-object v10, Lcom/android/systemupdater/Ota;->ORS:Ljava/io/File;

    invoke-static {}, Lcom/android/systemupdater/Ota;->script()Ljava/lang/String;

    move-result-object v11

    invoke-static {v10, v11}, Lcom/android/systemupdater/Ota;->has(Ljava/io/File;Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_5f

    invoke-virtual {v10}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v10

    invoke-static {v10}, Ljava/nio/file/Files;->delete(Ljava/nio/file/Path;)V

    :cond_5f
    if-eqz v9, :cond_66

    if-eqz v3, :cond_66

    invoke-static {v0}, Lcom/android/systemupdater/Ota;->withdraw(Landroid/content/SharedPreferences;)V

    :cond_66
    invoke-static {}, Lcom/android/systemupdater/Ota;->commandFile()Ljava/io/File;

    move-result-object v10

    invoke-static {}, Lcom/android/systemupdater/Ota;->command()Ljava/lang/String;

    move-result-object v11

    invoke-static {v10, v11}, Lcom/android/systemupdater/Ota;->has(Ljava/io/File;Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_7f

    invoke-static {}, Lcom/android/systemupdater/Ota;->commandFile()Ljava/io/File;

    move-result-object v10

    invoke-virtual {v10}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v10

    invoke-static {v10}, Ljava/nio/file/Files;->delete(Ljava/nio/file/Path;)V

    :cond_7f
    invoke-static {}, Lcom/android/systemupdater/Ota;->ownsScript()Z

    move-result v10

    if-eqz v10, :cond_8e

    sget-object v10, Lcom/android/systemupdater/Ota;->ORS:Ljava/io/File;

    invoke-virtual {v10}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v10

    invoke-static {v10}, Ljava/nio/file/Files;->delete(Ljava/nio/file/Path;)V

    :cond_8e
    invoke-static {}, Lcom/android/systemupdater/Ota;->stagedScript()Ljava/io/File;

    move-result-object v10

    invoke-virtual {v10}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v10

    invoke-static {v10}, Ljava/nio/file/Files;->deleteIfExists(Ljava/nio/file/Path;)Z

    invoke-static {}, Lcom/android/systemupdater/Ota;->stagedCommand()Ljava/io/File;

    move-result-object v10

    invoke-virtual {v10}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v10

    invoke-static {v10}, Ljava/nio/file/Files;->deleteIfExists(Ljava/nio/file/Path;)Z

    invoke-static {}, Lcom/android/systemupdater/Ota;->syncJobFolder()V
    :try_end_a7
    .catch Ljava/io/IOException; {:try_start_38 .. :try_end_a7} :catch_219

    invoke-static/range {p0 .. p0}, Lcom/android/systemupdater/Ota;->cached(Landroid/content/Context;)Lcom/android/systemupdater/Ota$Meta;

    move-result-object v10

    if-eqz v10, :cond_b0

    iget-object v11, v10, Lcom/android/systemupdater/Ota$Meta;->version:Ljava/lang/String;

    goto :goto_b1

    :cond_b0
    move-object v11, v3

    :goto_b1
    sget-object v12, Lcom/android/systemupdater/Ota;->ZIP:Ljava/io/File;

    const-string v13, "verified"

    invoke-static {v0, v12, v13, v10, v11}, Lcom/android/systemupdater/Ota;->cleanupDownload(Landroid/content/SharedPreferences;Ljava/io/File;Ljava/lang/String;Lcom/android/systemupdater/Ota$Meta;Ljava/lang/String;)V

    sget-object v12, Lcom/android/systemupdater/Ota;->PART:Ljava/io/File;

    const-string v13, "part"

    invoke-static {v0, v12, v13, v10, v11}, Lcom/android/systemupdater/Ota;->cleanupDownload(Landroid/content/SharedPreferences;Ljava/io/File;Ljava/lang/String;Lcom/android/systemupdater/Ota$Meta;Ljava/lang/String;)V

    if-nez v10, :cond_ce

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v10

    const-string v11, "verified_sha"

    invoke-interface {v10, v11}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v10

    invoke-interface {v10}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_ce
    const-string v10, "fail:"

    const-string v11, "result_build"

    const-string v12, "result"

    if-nez v3, :cond_10b

    const-string v1, ""

    invoke-interface {v0, v12, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v11, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v10}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_10a

    invoke-static {}, Lcom/android/systemupdater/Ota;->currentVersion()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x5

    invoke-virtual {v1, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, v1}, Lcom/android/systemupdater/Ota;->compare(Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    if-gez v1, :cond_ff

    if-eqz v2, :cond_10a

    sget-object v1, Landroid/os/Build;->DISPLAY:Ljava/lang/String;

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_10a

    :cond_ff
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0, v12}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_10a
    return-object v6

    :cond_10b
    invoke-interface {v0, v7}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v6

    invoke-interface {v0, v7, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v4

    const-string v13, "install_build"

    invoke-interface {v0, v13, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    const-string v15, "install_sha"

    invoke-interface {v0, v15, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v2, "install_log"

    move/from16 v17, v8

    move/from16 v18, v9

    const-wide/16 v8, 0x0

    move/from16 p0, v4

    move-object/from16 v19, v5

    invoke-interface {v0, v2, v8, v9}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v4

    const-string v8, "install_state"

    move/from16 v20, v6

    const/4 v9, 0x0

    invoke-interface {v0, v8, v9}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v9

    move-object/from16 v21, v6

    invoke-static {}, Lcom/android/systemupdater/Ota;->currentVersion()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6, v3}, Lcom/android/systemupdater/Ota;->compare(Ljava/lang/String;Ljava/lang/String;)I

    move-result v6

    if-ltz v6, :cond_15b

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v10, "ok:"

    invoke-direct {v6, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    move-wide/from16 v22, v4

    move-object v5, v6

    const/4 v10, 0x0

    goto :goto_1ad

    :cond_15b
    if-nez v18, :cond_1a9

    sget-object v6, Landroid/os/Build;->DISPLAY:Ljava/lang/String;

    move-wide/from16 v22, v4

    const/4 v4, 0x0

    invoke-interface {v0, v13, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1ab

    const-wide/16 v4, 0x0

    invoke-interface {v0, v2, v4, v5}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v4

    invoke-static {v4, v5}, Lcom/android/systemupdater/Ota;->recoveryReason(J)Ljava/lang/String;

    move-result-object v4

    if-nez v17, :cond_17a

    if-eqz v4, :cond_1ab

    :cond_17a
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const-string v6, "result_why"

    if-eqz v4, :cond_195

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v10

    if-eqz v10, :cond_191

    goto :goto_195

    :cond_191
    invoke-interface {v9, v6, v4}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    goto :goto_198

    :cond_195
    :goto_195
    invoke-interface {v9, v6}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    :goto_198
    sget-object v4, Landroid/os/Build;->DISPLAY:Ljava/lang/String;

    invoke-interface {v9, v11, v4}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    const-string v6, "result_sha"

    const/4 v10, 0x0

    invoke-interface {v0, v15, v10}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-interface {v4, v6, v11}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    goto :goto_1ad

    :cond_1a9
    move-wide/from16 v22, v4

    :cond_1ab
    const/4 v10, 0x0

    move-object v5, v10

    :goto_1ad
    if-eqz v5, :cond_1b3

    invoke-interface {v9, v12, v5}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    goto :goto_1c4

    :cond_1b3
    if-nez v17, :cond_1c1

    sget-object v4, Landroid/os/Build;->DISPLAY:Ljava/lang/String;

    invoke-interface {v0, v13, v10}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1c4

    :cond_1c1
    invoke-interface {v9, v12}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    :cond_1c4
    :goto_1c4
    invoke-interface {v9, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    invoke-interface {v4, v7}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    invoke-interface {v4, v13}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    invoke-interface {v4, v15}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    invoke-interface {v4, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    invoke-interface {v4, v8}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    invoke-interface {v4}, Landroid/content/SharedPreferences$Editor;->commit()Z

    move-result v4

    if-eqz v4, :cond_1ec

    if-eqz v5, :cond_1e6

    const/4 v5, 0x1

    goto :goto_1e7

    :cond_1e6
    const/4 v5, 0x0

    :goto_1e7
    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0

    :cond_1ec
    if-eqz v3, :cond_216

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0, v1, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0, v13, v14}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    move-object/from16 v1, v19

    invoke-interface {v0, v15, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    move-wide/from16 v3, v22

    invoke-interface {v0, v2, v3, v4}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    move-object/from16 v1, v21

    invoke-interface {v0, v8, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    if-eqz v20, :cond_213

    move/from16 v1, p0

    invoke-interface {v0, v7, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    :cond_213
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_216
    const/16 v16, 0x0

    return-object v16

    :catch_219
    move-exception v0

    const-string v1, "SystemUpdater"

    const-string v2, "Could not clean up recovery job"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/16 v16, 0x0

    return-object v16
.end method

.method private static has(Ljava/io/File;Ljava/lang/String;)Z
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    invoke-virtual {p0}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v0

    sget-object v1, Ljava/nio/file/LinkOption;->NOFOLLOW_LINKS:Ljava/nio/file/LinkOption;

    filled-new-array {v1}, [Ljava/nio/file/LinkOption;

    move-result-object v1

    invoke-static {v0, v1}, Ljava/nio/file/Files;->isRegularFile(Ljava/nio/file/Path;[Ljava/nio/file/LinkOption;)Z

    move-result v0

    if-eqz v0, :cond_30

    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v0

    array-length v2, p1

    int-to-long v2, v2

    cmp-long v0, v0, v2

    if-nez v0, :cond_30

    invoke-virtual {p0}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object p0

    invoke-static {p0}, Ljava/nio/file/Files;->readAllBytes(Ljava/nio/file/Path;)[B

    move-result-object p0

    invoke-static {p0, p1}, Ljava/util/Arrays;->equals([B[B)Z

    move-result p0

    if-eqz p0, :cond_30

    const/4 p0, 0x1

    return p0

    :cond_30
    const/4 p0, 0x0

    return p0
.end method

.method static declared-synchronized installAndReboot(Landroid/content/Context;Lcom/android/systemupdater/Ota$Meta;)V
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const-class v0, Lcom/android/systemupdater/Ota;

    monitor-enter v0

    :try_start_3
    invoke-static {}, Lcom/android/systemupdater/Ota;->systemUser()Z

    move-result v1

    if-eqz v1, :cond_179

    invoke-static {p0, p1}, Lcom/android/systemupdater/Ota;->readyFor(Landroid/content/Context;Lcom/android/systemupdater/Ota$Meta;)Z

    move-result v1

    if-eqz v1, :cond_171

    invoke-static {p0}, Lcom/android/systemupdater/Ota;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-static {}, Lcom/android/systemupdater/Ota;->stagedScript()Ljava/io/File;

    move-result-object v2

    invoke-static {p0}, Lcom/android/systemupdater/Ota;->bootCount(Landroid/content/Context;)I

    move-result v3

    if-ltz v3, :cond_169

    invoke-static {}, Lcom/android/systemupdater/Ota;->commandFile()Ljava/io/File;

    move-result-object v4

    sget-object v5, Lcom/android/systemupdater/Ota;->ORS:Ljava/io/File;

    invoke-static {v5}, Lcom/android/systemupdater/Ota;->exists(Ljava/io/File;)Z

    move-result v6

    if-nez v6, :cond_be

    invoke-static {v4}, Lcom/android/systemupdater/Ota;->exists(Ljava/io/File;)Z

    move-result v6

    if-eqz v6, :cond_31

    goto/16 :goto_be

    :cond_31
    invoke-static {p0}, Lcom/android/systemupdater/Ota;->installPowerOk(Landroid/content/Context;)Z

    move-result v6

    if-eqz v6, :cond_b8

    invoke-static {}, Lcom/android/systemupdater/Ota;->script()Ljava/lang/String;

    move-result-object v6

    invoke-static {v2, v6}, Lcom/android/systemupdater/Ota;->stage(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {}, Lcom/android/systemupdater/Ota;->stagedCommand()Ljava/io/File;

    move-result-object v6

    invoke-static {}, Lcom/android/systemupdater/Ota;->command()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Lcom/android/systemupdater/Ota;->stage(Ljava/io/File;Ljava/lang/String;)V

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v6

    const-string v7, "installing"

    iget-object v8, p1, Lcom/android/systemupdater/Ota$Meta;->version:Ljava/lang/String;

    invoke-interface {v6, v7, v8}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v6

    const-string v7, "install_boot"

    invoke-interface {v6, v7, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    const-string v6, "install_build"

    sget-object v7, Landroid/os/Build;->DISPLAY:Ljava/lang/String;

    invoke-interface {v3, v6, v7}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    const-string v6, "install_sha"

    iget-object p1, p1, Lcom/android/systemupdater/Ota$Meta;->sha256:Ljava/lang/String;

    invoke-interface {v3, v6, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v3, "install_log"

    invoke-static {}, Lcom/android/systemupdater/Ota;->recoveryLog()Ljava/io/File;

    move-result-object v6

    invoke-virtual {v6}, Ljava/io/File;->lastModified()J

    move-result-wide v6

    invoke-interface {p1, v3, v6, v7}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v3, "install_state"

    const-string v6, "prepared"

    invoke-interface {p1, v3, v6}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    move-result p1

    if-eqz p1, :cond_ad

    invoke-static {p0}, Lcom/android/systemupdater/Ota;->installPowerOk(Landroid/content/Context;)Z

    move-result p1
    :try_end_8b
    .catchall {:try_start_3 .. :try_end_8b} :catchall_181

    if-eqz p1, :cond_a4

    :try_start_8d
    invoke-static {v5, v2}, Lcom/android/systemupdater/Ota;->link(Ljava/io/File;Ljava/io/File;)V

    invoke-static {}, Lcom/android/systemupdater/Ota;->stagedCommand()Ljava/io/File;

    move-result-object p1

    invoke-static {v4, p1}, Lcom/android/systemupdater/Ota;->link(Ljava/io/File;Ljava/io/File;)V

    invoke-static {}, Lcom/android/systemupdater/Ota;->syncJobFolder()V
    :try_end_9a
    .catch Ljava/io/IOException; {:try_start_8d .. :try_end_9a} :catch_9b
    .catchall {:try_start_8d .. :try_end_9a} :catchall_181

    goto :goto_10e

    :catch_9b
    move-exception p0

    :try_start_9c
    invoke-static {v1}, Lcom/android/systemupdater/Ota;->clearScript(Landroid/content/SharedPreferences;)V

    invoke-static {p0}, Lcom/android/systemupdater/Ota;->queueFailure(Ljava/io/IOException;)Lcom/android/systemupdater/Ota$Failure;

    move-result-object p0

    throw p0

    :cond_a4
    invoke-static {v1}, Lcom/android/systemupdater/Ota;->discardPreparation(Landroid/content/SharedPreferences;)V

    new-instance p0, Lcom/android/systemupdater/Ota$LowBatteryException;

    invoke-direct {p0}, Lcom/android/systemupdater/Ota$LowBatteryException;-><init>()V

    throw p0

    :cond_ad
    invoke-static {v1}, Lcom/android/systemupdater/Ota;->discardPreparation(Landroid/content/SharedPreferences;)V

    new-instance p0, Ljava/io/IOException;

    const-string p1, "Could not save update state."

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_b8
    new-instance p0, Lcom/android/systemupdater/Ota$LowBatteryException;

    invoke-direct {p0}, Lcom/android/systemupdater/Ota$LowBatteryException;-><init>()V

    throw p0

    :cond_be
    :goto_be
    invoke-static {v5}, Lcom/android/systemupdater/Ota;->exists(Ljava/io/File;)Z

    move-result v6

    if-eqz v6, :cond_ca

    invoke-static {}, Lcom/android/systemupdater/Ota;->ownsScript()Z

    move-result v6

    if-eqz v6, :cond_15f

    :cond_ca
    invoke-static {v4}, Lcom/android/systemupdater/Ota;->exists(Ljava/io/File;)Z

    move-result v6

    if-eqz v6, :cond_d6

    invoke-static {}, Lcom/android/systemupdater/Ota;->ownsCommand()Z

    move-result v6

    if-eqz v6, :cond_15f

    :cond_d6
    iget-object p1, p1, Lcom/android/systemupdater/Ota$Meta;->version:Ljava/lang/String;

    const-string v6, "installing"

    const/4 v7, 0x0

    invoke-interface {v1, v6, v7}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p1, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_15f

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v6, "install_boot"

    invoke-interface {p1, v6, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    move-result p1
    :try_end_f3
    .catchall {:try_start_9c .. :try_end_f3} :catchall_181

    if-eqz p1, :cond_157

    :try_start_f5
    invoke-static {v5}, Lcom/android/systemupdater/Ota;->exists(Ljava/io/File;)Z

    move-result p1

    if-nez p1, :cond_fe

    invoke-static {v5, v2}, Lcom/android/systemupdater/Ota;->link(Ljava/io/File;Ljava/io/File;)V

    :cond_fe
    invoke-static {v4}, Lcom/android/systemupdater/Ota;->exists(Ljava/io/File;)Z

    move-result p1

    if-nez p1, :cond_10b

    invoke-static {}, Lcom/android/systemupdater/Ota;->stagedCommand()Ljava/io/File;

    move-result-object p1

    invoke-static {v4, p1}, Lcom/android/systemupdater/Ota;->link(Ljava/io/File;Ljava/io/File;)V

    :cond_10b
    invoke-static {}, Lcom/android/systemupdater/Ota;->syncJobFolder()V
    :try_end_10e
    .catch Ljava/io/IOException; {:try_start_f5 .. :try_end_10e} :catch_14e
    .catchall {:try_start_f5 .. :try_end_10e} :catchall_181

    :goto_10e
    :try_start_10e
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v2, "install_state"

    const-string v3, "queued"

    invoke-interface {p1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    move-result p1

    if-eqz p1, :cond_141

    invoke-static {p0}, Lcom/android/systemupdater/Ota;->installPowerOk(Landroid/content/Context;)Z

    move-result p1

    if-nez p1, :cond_12c

    new-instance p0, Lcom/android/systemupdater/Ota$LowBatteryException;

    invoke-direct {p0}, Lcom/android/systemupdater/Ota$LowBatteryException;-><init>()V

    throw p0

    :cond_12c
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

    :cond_141
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Could not save update state."

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_149
    .catchall {:try_start_10e .. :try_end_149} :catchall_149

    :catchall_149
    move-exception p0

    :try_start_14a
    invoke-static {v1}, Lcom/android/systemupdater/Ota;->clearScript(Landroid/content/SharedPreferences;)V

    throw p0

    :catch_14e
    move-exception p0

    invoke-static {v1}, Lcom/android/systemupdater/Ota;->clearScript(Landroid/content/SharedPreferences;)V

    invoke-static {p0}, Lcom/android/systemupdater/Ota;->queueFailure(Ljava/io/IOException;)Lcom/android/systemupdater/Ota$Failure;

    move-result-object p0

    throw p0

    :cond_157
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Could not save update state."

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_15f
    new-instance p0, Lcom/android/systemupdater/Ota$Failure;

    const-string p1, "Another recovery operation is already queued."

    sget-object v1, Lcom/android/systemupdater/Ota$Reason;->QUEUED:Lcom/android/systemupdater/Ota$Reason;

    invoke-direct {p0, p1, v1}, Lcom/android/systemupdater/Ota$Failure;-><init>(Ljava/lang/String;Lcom/android/systemupdater/Ota$Reason;)V

    throw p0

    :cond_169
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Could not save update state."

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_171
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "update not downloaded and verified"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_179
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "not the system user"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :catchall_181
    move-exception p0

    monitor-exit v0
    :try_end_183
    .catchall {:try_start_14a .. :try_end_183} :catchall_181

    throw p0
.end method

.method static installFailure(Ljava/lang/Exception;)Lcom/android/systemupdater/Ota$Reason;
    .registers 3

    const-string v0, "SystemUpdater"

    const-string v1, "Could not start the install"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    instance-of v0, p0, Lcom/android/systemupdater/Ota$Failure;

    if-eqz v0, :cond_10

    check-cast p0, Lcom/android/systemupdater/Ota$Failure;

    iget-object p0, p0, Lcom/android/systemupdater/Ota$Failure;->reason:Lcom/android/systemupdater/Ota$Reason;

    return-object p0

    :cond_10
    sget-object p0, Lcom/android/systemupdater/Ota$Reason;->OTHER:Lcom/android/systemupdater/Ota$Reason;

    return-object p0
.end method

.method static installPowerOk(Landroid/content/Context;)Z
    .registers 1

    invoke-static {p0}, Lcom/android/systemupdater/InstallPower;->ok(Landroid/content/Context;)Z

    move-result p0

    return p0
.end method

.method private static link(Ljava/io/File;Ljava/io/File;)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object p0

    invoke-virtual {p1}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object p1

    invoke-static {p0, p1}, Ljava/nio/file/Files;->createLink(Ljava/nio/file/Path;Ljava/nio/file/Path;)Ljava/nio/file/Path;

    return-void
.end method

.method private static owns(Ljava/io/File;Ljava/io/File;Ljava/lang/String;)Z
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p1}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v0

    sget-object v1, Ljava/nio/file/LinkOption;->NOFOLLOW_LINKS:Ljava/nio/file/LinkOption;

    filled-new-array {v1}, [Ljava/nio/file/LinkOption;

    move-result-object v1

    invoke-static {v0, v1}, Ljava/nio/file/Files;->isRegularFile(Ljava/nio/file/Path;[Ljava/nio/file/LinkOption;)Z

    move-result v0

    if-eqz v0, :cond_26

    invoke-static {p0, p2}, Lcom/android/systemupdater/Ota;->has(Ljava/io/File;Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_26

    invoke-virtual {p0}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object p0

    invoke-virtual {p1}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object p1

    invoke-static {p0, p1}, Ljava/nio/file/Files;->isSameFile(Ljava/nio/file/Path;Ljava/nio/file/Path;)Z

    move-result p0

    if-eqz p0, :cond_26

    const/4 p0, 0x1

    return p0

    :cond_26
    const/4 p0, 0x0

    return p0
.end method

.method private static ownsCommand()Z
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-static {}, Lcom/android/systemupdater/Ota;->commandFile()Ljava/io/File;

    move-result-object v0

    invoke-static {}, Lcom/android/systemupdater/Ota;->stagedCommand()Ljava/io/File;

    move-result-object v1

    invoke-static {}, Lcom/android/systemupdater/Ota;->command()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/android/systemupdater/Ota;->owns(Ljava/io/File;Ljava/io/File;Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method private static ownsScript()Z
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    sget-object v0, Lcom/android/systemupdater/Ota;->ORS:Ljava/io/File;

    invoke-static {}, Lcom/android/systemupdater/Ota;->stagedScript()Ljava/io/File;

    move-result-object v1

    invoke-static {}, Lcom/android/systemupdater/Ota;->script()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/android/systemupdater/Ota;->owns(Ljava/io/File;Ljava/io/File;Ljava/lang/String;)Z

    move-result v0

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

.method private static published(Landroid/content/SharedPreferences;)Z
    .registers 3

    const-string v0, "install_state"

    const-string v1, "queued"

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method static query(Lcom/android/systemupdater/Ota$Transfer;)Lcom/android/systemupdater/Ota$Meta;
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const-string v0, "server answered "

    invoke-static {}, Lcom/android/systemupdater/Ota;->systemUser()Z

    move-result v1

    if-eqz v1, :cond_a3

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

    :try_start_32
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v3

    invoke-virtual {p0}, Lcom/android/systemupdater/Ota$Transfer;->check()V

    const/16 v4, 0x1f4

    if-lt v3, v4, :cond_48

    const/16 v4, 0x258

    if-lt v3, v4, :cond_42

    goto :goto_48

    :cond_42
    new-instance v0, Lcom/android/systemupdater/Ota$ServerFailure;

    invoke-direct {v0, v3}, Lcom/android/systemupdater/Ota$ServerFailure;-><init>(I)V

    throw v0

    :cond_48
    :goto_48
    const/16 v4, 0xc8

    if-ne v3, v4, :cond_8a

    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v0

    invoke-virtual {p0}, Lcom/android/systemupdater/Ota$Transfer;->check()V

    new-instance v3, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v3}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/16 v4, 0x2000

    new-array v4, v4, [B

    :goto_5c
    invoke-virtual {v0, v4}, Ljava/io/InputStream;->read([B)I

    move-result v5

    if-lez v5, :cond_79

    invoke-virtual {p0}, Lcom/android/systemupdater/Ota$Transfer;->check()V

    invoke-virtual {v3, v4, v2, v5}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    invoke-virtual {v3}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v5

    const/high16 v6, 0x40000

    if-gt v5, v6, :cond_71

    goto :goto_5c

    :cond_71
    new-instance v0, Ljava/lang/Exception;

    const-string v2, "ota.json too large"

    invoke-direct {v0, v2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_79
    invoke-virtual {p0}, Lcom/android/systemupdater/Ota$Transfer;->check()V

    const-string v0, "UTF-8"

    invoke-virtual {v3, v0}, Ljava/io/ByteArrayOutputStream;->toString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/systemupdater/Ota$Meta;->parse(Ljava/lang/String;)Lcom/android/systemupdater/Ota$Meta;

    move-result-object v0
    :try_end_86
    .catchall {:try_start_32 .. :try_end_86} :catchall_9e

    invoke-virtual {p0, v1}, Lcom/android/systemupdater/Ota$Transfer;->close(Ljava/net/HttpURLConnection;)V

    return-object v0

    :cond_8a
    :try_start_8a
    new-instance v2, Lcom/android/systemupdater/Ota$Failure;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sget-object v3, Lcom/android/systemupdater/Ota$Reason;->NETWORK:Lcom/android/systemupdater/Ota$Reason;

    invoke-direct {v2, v0, v3}, Lcom/android/systemupdater/Ota$Failure;-><init>(Ljava/lang/String;Lcom/android/systemupdater/Ota$Reason;)V

    throw v2
    :try_end_9e
    .catchall {:try_start_8a .. :try_end_9e} :catchall_9e

    :catchall_9e
    move-exception v0

    invoke-virtual {p0, v1}, Lcom/android/systemupdater/Ota$Transfer;->close(Ljava/net/HttpURLConnection;)V

    throw v0

    :cond_a3
    new-instance p0, Ljava/io/IOException;

    const-string v0, "Not the system user."

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static queueFailure(Ljava/io/IOException;)Lcom/android/systemupdater/Ota$Failure;
    .registers 4

    new-instance v0, Lcom/android/systemupdater/Ota$Failure;

    instance-of v1, p0, Ljava/nio/file/FileAlreadyExistsException;

    if-eqz v1, :cond_9

    sget-object v1, Lcom/android/systemupdater/Ota$Reason;->QUEUED:Lcom/android/systemupdater/Ota$Reason;

    goto :goto_b

    :cond_9
    sget-object v1, Lcom/android/systemupdater/Ota$Reason;->OTHER:Lcom/android/systemupdater/Ota$Reason;

    :goto_b
    const-string v2, "Could not queue update."

    invoke-direct {v0, v2, v1}, Lcom/android/systemupdater/Ota$Failure;-><init>(Ljava/lang/String;Lcom/android/systemupdater/Ota$Reason;)V

    invoke-virtual {v0, p0}, Lcom/android/systemupdater/Ota$Failure;->initCause(Ljava/lang/Throwable;)Ljava/lang/Throwable;

    return-object v0
.end method

.method static readyFor(Landroid/content/Context;Lcom/android/systemupdater/Ota$Meta;)Z
    .registers 6

    invoke-static {p0}, Lcom/android/systemupdater/Ota;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    if-eqz p1, :cond_36

    invoke-virtual {p1}, Lcom/android/systemupdater/Ota$Meta;->offerable()Z

    move-result v0

    if-eqz v0, :cond_36

    sget-object v0, Lcom/android/systemupdater/Ota;->ZIP:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v1

    if-eqz v1, :cond_36

    invoke-virtual {v0}, Ljava/io/File;->canRead()Z

    move-result v1

    if-eqz v1, :cond_36

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v0

    iget-wide v2, p1, Lcom/android/systemupdater/Ota$Meta;->size:J

    cmp-long v0, v0, v2

    if-nez v0, :cond_36

    iget-object p1, p1, Lcom/android/systemupdater/Ota$Meta;->sha256:Ljava/lang/String;

    const-string v0, "verified_sha"

    const-string v1, ""

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_36

    const/4 p0, 0x1

    return p0

    :cond_36
    const/4 p0, 0x0

    return p0
.end method

.method private static recoveryLog()Ljava/io/File;
    .registers 3

    new-instance v0, Ljava/io/File;

    sget-object v1, Lcom/android/systemupdater/Ota;->ORS:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v1

    const-string v2, "last_install"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method static recoveryPending(Landroid/content/SharedPreferences;)Z
    .registers 2

    sget-object v0, Lcom/android/systemupdater/Ota;->ORS:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_23

    const-string v0, "installing"

    invoke-interface {p0, v0}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_21

    invoke-static {p0}, Lcom/android/systemupdater/Ota;->published(Landroid/content/SharedPreferences;)Z

    move-result p0

    if-nez p0, :cond_23

    invoke-static {}, Lcom/android/systemupdater/Ota;->commandFile()Ljava/io/File;

    move-result-object p0

    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result p0

    if-eqz p0, :cond_21

    goto :goto_23

    :cond_21
    const/4 p0, 0x0

    return p0

    :cond_23
    :goto_23
    const/4 p0, 0x1

    return p0
.end method

.method private static recoveryReason(J)Ljava/lang/String;
    .registers 9

    const/4 v0, 0x0

    :try_start_1
    invoke-static {}, Lcom/android/systemupdater/Ota;->recoveryLog()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->lastModified()J

    move-result-wide v2

    cmp-long p0, v2, p0

    if-nez p0, :cond_e

    return-object v0

    :cond_e
    new-instance p0, Ljava/lang/String;

    invoke-virtual {v1}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object p1

    invoke-static {p1}, Ljava/nio/file/Files;->readAllBytes(Ljava/nio/file/Path;)[B

    move-result-object p1

    sget-object v1, Ljava/nio/charset/StandardCharsets;->ISO_8859_1:Ljava/nio/charset/Charset;

    invoke-direct {p0, p1, v1}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    const-string p1, "\n"

    invoke-virtual {p0, p1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    array-length p1, p0

    const/4 v1, 0x3

    if-lt p1, v1, :cond_b4

    const/4 p1, 0x0

    aget-object v2, p0, p1

    sget-object v3, Lcom/android/systemupdater/Ota;->ZIP:Ljava/io/File;

    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_b4

    const/4 v2, 0x1

    aget-object v3, p0, v2

    const-string v4, "0"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_43

    goto/16 :goto_b4

    :cond_43
    array-length v3, p0

    move v4, p1

    :goto_45
    if-ge v4, v3, :cond_b1

    aget-object v5, p0, v4

    invoke-virtual {v5}, Ljava/lang/String;->hashCode()I

    move-result v6

    packed-switch v6, :pswitch_data_be

    :pswitch_50
    goto :goto_a1

    :pswitch_51
    const-string v6, "error: 28"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_a1

    const/4 v5, 0x7

    goto :goto_a2

    :pswitch_5b
    const-string v6, "error: 27"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_a1

    const/4 v5, 0x6

    goto :goto_a2

    :pswitch_65
    const-string v6, "error: 26"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_a1

    move v5, v1

    goto :goto_a2

    :pswitch_6f
    const-string v6, "error: 25"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_a1

    const/4 v5, 0x5

    goto :goto_a2

    :pswitch_79
    const-string v6, "error: 24"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_a1

    const/4 v5, 0x4

    goto :goto_a2

    :pswitch_83
    const-string v6, "error: 22"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_a1

    const/4 v5, 0x2

    goto :goto_a2

    :pswitch_8d
    const-string v6, "error: 21"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_a1

    move v5, v2

    goto :goto_a2

    :pswitch_97
    const-string v6, "error: 20"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_a1

    move v5, p1

    goto :goto_a2

    :cond_a1
    :goto_a1
    const/4 v5, -0x1

    :goto_a2
    packed-switch v5, :pswitch_data_d4

    add-int/lit8 v4, v4, 0x1

    goto :goto_45

    :pswitch_a8
    const-string p0, "ota_result_installer"

    return-object p0

    :pswitch_ab
    const-string p0, "ota_result_file"

    return-object p0

    :pswitch_ae
    const-string p0, "ota_result_battery"

    return-object p0

    :cond_b1
    const-string p0, ""
    :try_end_b3
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_b3} :catch_b5

    return-object p0

    :cond_b4
    :goto_b4
    return-object v0

    :catch_b5
    move-exception p0

    const-string p1, "SystemUpdater"

    const-string v1, "Could not read the recovery\'s install log"

    invoke-static {p1, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-object v0

    :pswitch_data_be
    .packed-switch 0x139769ec
        :pswitch_97
        :pswitch_8d
        :pswitch_83
        :pswitch_50
        :pswitch_79
        :pswitch_6f
        :pswitch_65
        :pswitch_5b
        :pswitch_51
    .end packed-switch

    :pswitch_data_d4
    .packed-switch 0x0
        :pswitch_ae
        :pswitch_ab
        :pswitch_ab
        :pswitch_ab
        :pswitch_a8
        :pswitch_a8
        :pswitch_a8
        :pswitch_a8
    .end packed-switch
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

    if-eqz p0, :cond_36

    sget-object p0, Lcom/android/systemupdater/Ota;->PART:Ljava/io/File;

    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v2

    if-eqz v2, :cond_36

    invoke-virtual {p0}, Ljava/io/File;->canRead()Z

    move-result v2

    if-eqz v2, :cond_36

    invoke-virtual {p0}, Ljava/io/File;->canWrite()Z

    move-result v2

    if-nez v2, :cond_2b

    goto :goto_36

    :cond_2b
    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v2

    iget-wide p0, p1, Lcom/android/systemupdater/Ota$Meta;->size:J

    cmp-long p0, v2, p0

    if-gtz p0, :cond_36

    return-wide v2

    :cond_36
    :goto_36
    return-wide v0
.end method

.method private static runningVariant()Ljava/lang/String;
    .registers 5

    :try_start_0
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v0

    const-string v1, "getprop"

    const-string v2, "ro.build.version.rom_variant"

    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Runtime;->exec([Ljava/lang/String;)Ljava/lang/Process;

    move-result-object v0

    const/16 v1, 0x80

    new-array v1, v1, [B

    invoke-virtual {v0}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/io/InputStream;->read([B)I

    move-result v0

    if-lez v0, :cond_2b

    new-instance v2, Ljava/lang/String;

    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    const/4 v4, 0x0

    invoke-direct {v2, v1, v4, v0, v3}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0
    :try_end_2a
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_2a} :catch_2b

    return-object v0

    :catch_2b
    :cond_2b
    const/4 v0, 0x0

    return-object v0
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

.method private static stage(Ljava/io/File;Ljava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v0

    invoke-static {v0}, Ljava/nio/file/Files;->deleteIfExists(Ljava/nio/file/Path;)Z

    invoke-virtual {p0}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v0

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/nio/file/attribute/FileAttribute;

    invoke-static {v0, v1}, Ljava/nio/file/Files;->createFile(Ljava/nio/file/Path;[Ljava/nio/file/attribute/FileAttribute;)Ljava/nio/file/Path;

    new-instance v0, Ljava/io/FileOutputStream;

    invoke-direct {v0, p0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    :try_start_16
    sget-object p0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p1, p0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/io/FileOutputStream;->write([B)V

    invoke-virtual {v0}, Ljava/io/FileOutputStream;->getFD()Ljava/io/FileDescriptor;

    move-result-object p0

    invoke-virtual {p0}, Ljava/io/FileDescriptor;->sync()V
    :try_end_26
    .catchall {:try_start_16 .. :try_end_26} :catchall_2a

    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V

    return-void

    :catchall_2a
    move-exception p0

    :try_start_2b
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V
    :try_end_2e
    .catchall {:try_start_2b .. :try_end_2e} :catchall_2f

    goto :goto_33

    :catchall_2f
    move-exception p1

    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_33
    throw p0
.end method

.method private static stagedCommand()Ljava/io/File;
    .registers 3

    new-instance v0, Ljava/io/File;

    sget-object v1, Lcom/android/systemupdater/Ota;->ORS:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v1

    const-string v2, "k4-update-command"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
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

.method private static syncJobFolder()V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    sget-object v0, Lcom/android/systemupdater/Ota;->ORS:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getAbsoluteFile()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    :try_start_a
    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    sget v1, Landroid/system/OsConstants;->O_RDONLY:I

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/system/Os;->open(Ljava/lang/String;II)Ljava/io/FileDescriptor;

    move-result-object v0
    :try_end_15
    .catch Landroid/system/ErrnoException; {:try_start_a .. :try_end_15} :catch_21

    :try_start_15
    invoke-static {v0}, Landroid/system/Os;->fsync(Ljava/io/FileDescriptor;)V
    :try_end_18
    .catchall {:try_start_15 .. :try_end_18} :catchall_1c

    :try_start_18
    invoke-static {v0}, Landroid/system/Os;->close(Ljava/io/FileDescriptor;)V

    return-void

    :catchall_1c
    move-exception v1

    invoke-static {v0}, Landroid/system/Os;->close(Ljava/io/FileDescriptor;)V

    throw v1
    :try_end_21
    .catch Landroid/system/ErrnoException; {:try_start_18 .. :try_end_21} :catch_21

    :catch_21
    move-exception v0

    new-instance v1, Ljava/io/IOException;

    const-string v2, "Could not save the recovery job."

    invoke-direct {v1, v2, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method

.method static systemUser()Z
    .registers 2

    const/4 v0, 0x0

    invoke-static {v0}, Landroid/os/UserHandle;->getUserHandleForUid(I)Landroid/os/UserHandle;

    move-result-object v0

    invoke-static {}, Landroid/os/Process;->myUserHandle()Landroid/os/UserHandle;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/UserHandle;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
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

.method private static withdraw(Landroid/content/SharedPreferences;)V
    .registers 3

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "install_state"

    const-string v1, "withdrawn"

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    move-result p0

    if-nez p0, :cond_1a

    const-string p0, "Could not record the withdrawn job"

    const/4 v0, 0x0

    const-string v1, "SystemUpdater"

    invoke-static {v1, p0, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_1a
    return-void
.end method
