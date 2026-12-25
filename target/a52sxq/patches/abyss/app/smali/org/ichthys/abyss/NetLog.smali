.class final Lorg/ichthys/abyss/NetLog;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/ichthys/abyss/NetLog$Unmaskable;
    }
.end annotation


# static fields
.field private static final EMAIL:Ljava/util/regex/Pattern;

.field private static final EXPORT_LOCK:Ljava/lang/Object;

.field private static final IPV4:Ljava/util/regex/Pattern;

.field private static final IPV6:Ljava/util/regex/Pattern;

.field private static final KEY_ON:Ljava/lang/String; = "on"

.field private static final LONG_NUMBER:Ljava/util/regex/Pattern;

.field private static final MAC:Ljava/util/regex/Pattern;

.field static final MAIN_FILES:I = 0x6

.field static final MAIN_KB:I = 0x2000

.field private static final PLACE:Ljava/util/regex/Pattern;

.field private static final PREFS:Ljava/lang/String; = "netlog"

.field static final RADIO_FILES:I = 0x4

.field static final RADIO_KB:I = 0x2000

.field private static final SSID:Ljava/util/regex/Pattern;

.field static final TAG:Ljava/lang/String; = "K4NetLog"

.field static final TEXT_CAP:J = 0x600000L

.field private static recording:Ljava/io/File;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const-string v0, "\\b([0-9A-Fa-f]{2}:[0-9A-Fa-f]{2}:[0-9A-Fa-f]{2}):[0-9A-Fa-f]{2}:[0-9A-Fa-f]{2}:[0-9A-Fa-f]{2}\\b"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lorg/ichthys/abyss/NetLog;->MAC:Ljava/util/regex/Pattern;

    const-string v0, "(?<![0-9.]|xb=|xp=)(\\+?[0-9]{5})[0-9]{6,}(?![0-9.])"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lorg/ichthys/abyss/NetLog;->LONG_NUMBER:Ljava/util/regex/Pattern;

    const-string v0, "(?i)(ssid[\"\']?\\s*[=:]\\s*)(\"[^\"]*\"|[^\\s,;\"]+)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lorg/ichthys/abyss/NetLog;->SSID:Ljava/util/regex/Pattern;

    const-string v0, "\\b([0-9]{1,3})\\.([0-9]{1,3})\\.([0-9]{1,3})\\.([0-9]{1,3})\\b"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lorg/ichthys/abyss/NetLog;->IPV4:Ljava/util/regex/Pattern;

    const-string v0, "(?i)(?<![0-9a-z])(?:[0-9a-f]{1,4}:|::)(?:[0-9a-f:.]*[0-9a-f:])?(?![0-9a-z:])"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lorg/ichthys/abyss/NetLog;->IPV6:Ljava/util/regex/Pattern;

    const-string v0, "(?i)\\b(latitude|longitude|lat|lng|lon)(\"?\\s*[=:]\\s*)-?[0-9]{1,3}\\.[0-9]+"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lorg/ichthys/abyss/NetLog;->PLACE:Ljava/util/regex/Pattern;

    const-string v0, "[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,}"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lorg/ichthys/abyss/NetLog;->EMAIL:Ljava/util/regex/Pattern;

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lorg/ichthys/abyss/NetLog;->EXPORT_LOCK:Ljava/lang/Object;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static add(Ljava/util/Set;Ljava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    if-nez p1, :cond_3

    goto :goto_19

    :cond_3
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x3

    if-lt v0, v1, :cond_19

    const-string v0, "unknown"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_19

    invoke-interface {p0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_19
    :goto_19
    return-void
.end method

.method private static add(Ljava/util/zip/ZipOutputStream;Ljava/io/File;Ljava/lang/String;Ljava/util/regex/Pattern;)V
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p1

    if-nez p1, :cond_8

    goto/16 :goto_b2

    :cond_8
    invoke-static {p1}, Ljava/util/Arrays;->sort([Ljava/lang/Object;)V

    array-length v0, p1

    const/4 v1, 0x0

    :goto_d
    if-ge v1, v0, :cond_b2

    aget-object v2, p1, v1

    invoke-virtual {v2}, Ljava/io/File;->isDirectory()Z

    move-result v3

    if-eqz v3, :cond_34

    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "/"

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {p0, v2, v3, p3}, Lorg/ichthys/abyss/NetLog;->add(Ljava/util/zip/ZipOutputStream;Ljava/io/File;Ljava/lang/String;Ljava/util/regex/Pattern;)V

    goto/16 :goto_ae

    :cond_34
    new-instance v3, Ljava/util/zip/ZipEntry;

    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/util/zip/ZipEntry;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v3}, Ljava/util/zip/ZipOutputStream;->putNextEntry(Ljava/util/zip/ZipEntry;)V

    new-instance v3, Ljava/io/BufferedWriter;

    new-instance v4, Ljava/io/OutputStreamWriter;

    sget-object v5, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v4, p0, v5}, Ljava/io/OutputStreamWriter;-><init>(Ljava/io/OutputStream;Ljava/nio/charset/Charset;)V

    invoke-direct {v3, v4}, Ljava/io/BufferedWriter;-><init>(Ljava/io/Writer;)V

    :try_start_5b
    new-instance v4, Ljava/io/BufferedReader;

    new-instance v5, Ljava/io/InputStreamReader;

    new-instance v6, Ljava/io/FileInputStream;

    invoke-direct {v6, v2}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v5, v6, v2}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    invoke-direct {v4, v5}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_6c
    .catch Ljava/io/IOException; {:try_start_5b .. :try_end_6c} :catch_8d

    :goto_6c
    :try_start_6c
    invoke-virtual {v4}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_7f

    invoke-static {v2, p3}, Lorg/ichthys/abyss/NetLog;->scrub(Ljava/lang/String;Ljava/util/regex/Pattern;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/io/BufferedWriter;->write(Ljava/lang/String;)V

    const/16 v2, 0xa

    invoke-virtual {v3, v2}, Ljava/io/BufferedWriter;->write(I)V
    :try_end_7e
    .catchall {:try_start_6c .. :try_end_7e} :catchall_83

    goto :goto_6c

    :cond_7f
    :try_start_7f
    invoke-virtual {v4}, Ljava/io/BufferedReader;->close()V
    :try_end_82
    .catch Ljava/io/IOException; {:try_start_7f .. :try_end_82} :catch_8d

    goto :goto_a8

    :catchall_83
    move-exception v2

    :try_start_84
    invoke-virtual {v4}, Ljava/io/BufferedReader;->close()V
    :try_end_87
    .catchall {:try_start_84 .. :try_end_87} :catchall_88

    goto :goto_8c

    :catchall_88
    move-exception v4

    :try_start_89
    invoke-virtual {v2, v4}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_8c
    throw v2
    :try_end_8d
    .catch Ljava/io/IOException; {:try_start_89 .. :try_end_8d} :catch_8d

    :catch_8d
    move-exception v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "<read error: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ">\n"

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/io/BufferedWriter;->write(Ljava/lang/String;)V

    :goto_a8
    invoke-virtual {v3}, Ljava/io/BufferedWriter;->flush()V

    invoke-virtual {p0}, Ljava/util/zip/ZipOutputStream;->closeEntry()V

    :goto_ae
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_d

    :cond_b2
    :goto_b2
    return-void
.end method

.method static declared-synchronized append(Ljava/io/File;Ljava/io/File;Ljava/lang/String;)Z
    .registers 6

    const-class v0, Lorg/ichthys/abyss/NetLog;

    monitor-enter v0

    const/4 v1, 0x0

    if-eqz p0, :cond_3f

    :try_start_6
    sget-object v2, Lorg/ichthys/abyss/NetLog;->recording:Ljava/io/File;
    :try_end_8
    .catchall {:try_start_6 .. :try_end_8} :catchall_3c

    if-eq p0, v2, :cond_b

    goto :goto_3f

    :cond_b
    :try_start_b
    new-instance p0, Ljava/io/FileOutputStream;

    const/4 v2, 0x1

    invoke-direct {p0, p1, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V
    :try_end_11
    .catch Ljava/io/IOException; {:try_start_b .. :try_end_11} :catch_3a
    .catch Ljava/lang/SecurityException; {:try_start_b .. :try_end_11} :catch_3a
    .catchall {:try_start_b .. :try_end_11} :catchall_3c

    :try_start_11
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "\n"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    sget-object p2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p1, p2}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/io/FileOutputStream;->write([B)V
    :try_end_2b
    .catchall {:try_start_11 .. :try_end_2b} :catchall_30

    :try_start_2b
    invoke-virtual {p0}, Ljava/io/FileOutputStream;->close()V
    :try_end_2e
    .catch Ljava/io/IOException; {:try_start_2b .. :try_end_2e} :catch_3a
    .catch Ljava/lang/SecurityException; {:try_start_2b .. :try_end_2e} :catch_3a
    .catchall {:try_start_2b .. :try_end_2e} :catchall_3c

    monitor-exit v0

    return v2

    :catchall_30
    move-exception p1

    :try_start_31
    invoke-virtual {p0}, Ljava/io/FileOutputStream;->close()V
    :try_end_34
    .catchall {:try_start_31 .. :try_end_34} :catchall_35

    goto :goto_39

    :catchall_35
    move-exception p0

    :try_start_36
    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_39
    throw p1
    :try_end_3a
    .catch Ljava/io/IOException; {:try_start_36 .. :try_end_3a} :catch_3a
    .catch Ljava/lang/SecurityException; {:try_start_36 .. :try_end_3a} :catch_3a
    .catchall {:try_start_36 .. :try_end_3a} :catchall_3c

    :catch_3a
    monitor-exit v0

    return v1

    :catchall_3c
    move-exception p0

    :try_start_3d
    monitor-exit v0
    :try_end_3e
    .catchall {:try_start_3d .. :try_end_3e} :catchall_3c

    throw p0

    :cond_3f
    :goto_3f
    monitor-exit v0

    return v1
.end method

.method static declared-synchronized begin(Landroid/content/Context;)Ljava/io/File;
    .registers 5

    const-class v0, Lorg/ichthys/abyss/NetLog;

    monitor-enter v0

    :try_start_3
    invoke-static {p0}, Lorg/ichthys/abyss/NetLog;->dir(Landroid/content/Context;)Ljava/io/File;

    move-result-object p0

    sput-object p0, Lorg/ichthys/abyss/NetLog;->recording:Ljava/io/File;

    new-instance v1, Ljava/io/File;

    sget-object v2, Lorg/ichthys/abyss/NetLog;->recording:Ljava/io/File;

    const-string v3, "net1hz.log"

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {p0, v1}, Lorg/ichthys/abyss/NetLog;->cap(Ljava/io/File;Ljava/io/File;)V

    sget-object p0, Lorg/ichthys/abyss/NetLog;->recording:Ljava/io/File;

    new-instance v1, Ljava/io/File;

    sget-object v2, Lorg/ichthys/abyss/NetLog;->recording:Ljava/io/File;

    const-string v3, "stalls.log"

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {p0, v1}, Lorg/ichthys/abyss/NetLog;->cap(Ljava/io/File;Ljava/io/File;)V

    sget-object p0, Lorg/ichthys/abyss/NetLog;->recording:Ljava/io/File;

    new-instance v1, Ljava/io/File;

    sget-object v2, Lorg/ichthys/abyss/NetLog;->recording:Ljava/io/File;

    const-string v3, "probe.log"

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {p0, v1}, Lorg/ichthys/abyss/NetLog;->cap(Ljava/io/File;Ljava/io/File;)V

    sget-object p0, Lorg/ichthys/abyss/NetLog;->recording:Ljava/io/File;
    :try_end_33
    .catchall {:try_start_3 .. :try_end_33} :catchall_35

    monitor-exit v0

    return-object p0

    :catchall_35
    move-exception p0

    :try_start_36
    monitor-exit v0
    :try_end_37
    .catchall {:try_start_36 .. :try_end_37} :catchall_35

    throw p0
.end method

.method static declared-synchronized cap(Ljava/io/File;Ljava/io/File;)V
    .registers 7

    const-class v0, Lorg/ichthys/abyss/NetLog;

    monitor-enter v0

    if-eqz p0, :cond_37

    :try_start_5
    sget-object v1, Lorg/ichthys/abyss/NetLog;->recording:Ljava/io/File;
    :try_end_7
    .catchall {:try_start_5 .. :try_end_7} :catchall_34

    if-eq p0, v1, :cond_a

    goto :goto_37

    :cond_a
    :try_start_a
    invoke-virtual {p1}, Ljava/io/File;->length()J

    move-result-wide v1

    const-wide/32 v3, 0x600000

    cmp-long p0, v1, v3

    if-lez p0, :cond_32

    new-instance p0, Ljava/io/File;

    invoke-virtual {p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ".1"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/io/File;->renameTo(Ljava/io/File;)Z
    :try_end_32
    .catch Ljava/lang/SecurityException; {:try_start_a .. :try_end_32} :catch_32
    .catchall {:try_start_a .. :try_end_32} :catchall_34

    :catch_32
    :cond_32
    monitor-exit v0

    return-void

    :catchall_34
    move-exception p0

    :try_start_35
    monitor-exit v0
    :try_end_36
    .catchall {:try_start_35 .. :try_end_36} :catchall_34

    throw p0

    :cond_37
    :goto_37
    monitor-exit v0

    return-void
.end method

.method static declared-synchronized clear(Landroid/content/Context;)V
    .registers 4

    const-class v0, Lorg/ichthys/abyss/NetLog;

    monitor-enter v0

    const/4 v1, 0x0

    :try_start_4
    sput-object v1, Lorg/ichthys/abyss/NetLog;->recording:Ljava/io/File;

    invoke-static {p0}, Lorg/ichthys/abyss/NetLog;->dir(Landroid/content/Context;)Ljava/io/File;

    move-result-object v1

    invoke-static {v1}, Lorg/ichthys/abyss/NetLog;->delete(Ljava/io/File;)V

    new-instance v1, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object p0

    const-string v2, "netlog-export"

    invoke-direct {v1, p0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v1}, Lorg/ichthys/abyss/NetLog;->delete(Ljava/io/File;)V
    :try_end_1b
    .catchall {:try_start_4 .. :try_end_1b} :catchall_1d

    monitor-exit v0

    return-void

    :catchall_1d
    move-exception p0

    :try_start_1e
    monitor-exit v0
    :try_end_1f
    .catchall {:try_start_1e .. :try_end_1f} :catchall_1d

    throw p0
.end method

.method private static delete(Ljava/io/File;)V
    .registers 5

    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_12

    array-length v1, v0

    const/4 v2, 0x0

    :goto_8
    if-ge v2, v1, :cond_12

    aget-object v3, v0, v2

    invoke-static {v3}, Lorg/ichthys/abyss/NetLog;->delete(Ljava/io/File;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_8

    :cond_12
    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    return-void
.end method

.method static dir(Landroid/content/Context;)Ljava/io/File;
    .registers 3

    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p0

    const-string v1, "netlog"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    return-object v0
.end method

.method static displaySize(J)Ljava/lang/String;
    .registers 5

    const-wide/16 v0, 0x400

    cmp-long v0, p0, v0

    if-gez v0, :cond_18

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0, p1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p0, " B"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_18
    const-wide/32 v0, 0x100000

    cmp-long v0, p0, v0

    if-gez v0, :cond_36

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    long-to-double p0, p0

    const-wide/high16 v1, 0x4090000000000000L    # 1024.0

    div-double/2addr p0, v1

    invoke-static {p0, p1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "%.1f KiB"

    invoke-static {v0, p1, p0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_36
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    long-to-double p0, p0

    const-wide/high16 v1, 0x4130000000000000L    # 1048576.0

    div-double/2addr p0, v1

    invoke-static {p0, p1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "%.1f MiB"

    invoke-static {v0, p1, p0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static export(Landroid/content/Context;Ljava/lang/String;)Ljava/io/File;
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    sget-object v0, Lorg/ichthys/abyss/NetLog;->EXPORT_LOCK:Ljava/lang/Object;

    monitor-enter v0

    :try_start_3
    new-instance v1, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v2

    const-string v3, "netlog-export"

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const-class v2, Lorg/ichthys/abyss/NetLog;

    monitor-enter v2
    :try_end_11
    .catchall {:try_start_3 .. :try_end_11} :catchall_f7

    :try_start_11
    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    new-instance v3, Lorg/ichthys/abyss/NetLog$$ExternalSyntheticLambda1;

    invoke-direct {v3}, Lorg/ichthys/abyss/NetLog$$ExternalSyntheticLambda1;-><init>()V

    invoke-virtual {v1, v3}, Ljava/io/File;->listFiles(Ljava/io/FilenameFilter;)[Ljava/io/File;

    move-result-object v3

    const/4 v4, 0x0

    if-eqz v3, :cond_2c

    array-length v5, v3

    move v6, v4

    :goto_22
    if-ge v6, v5, :cond_2c

    aget-object v7, v3, v6

    invoke-virtual {v7}, Ljava/io/File;->delete()Z

    add-int/lit8 v6, v6, 0x1

    goto :goto_22

    :cond_2c
    invoke-static {}, Lorg/ichthys/abyss/NetLog;->stamp()Ljava/lang/String;

    move-result-object v3

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "netlog-"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "-"

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v5, ".tmp"

    invoke-static {v3, v5, v1}, Ljava/io/File;->createTempFile(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;)Ljava/io/File;

    move-result-object v3

    monitor-exit v2
    :try_end_4d
    .catchall {:try_start_11 .. :try_end_4d} :catchall_f4

    :try_start_4d
    new-instance v2, Ljava/util/zip/ZipOutputStream;

    new-instance v5, Ljava/io/FileOutputStream;

    invoke-direct {v5, v3}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v2, v5}, Ljava/util/zip/ZipOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_57
    .catchall {:try_start_4d .. :try_end_57} :catchall_ef

    :try_start_57
    new-instance v5, Ljava/util/zip/ZipEntry;

    const-string v6, "info.txt"

    invoke-direct {v5, v6}, Ljava/util/zip/ZipEntry;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v5}, Ljava/util/zip/ZipOutputStream;->putNextEntry(Ljava/util/zip/ZipEntry;)V

    invoke-static {p0}, Lorg/ichthys/abyss/NetLog;->known(Landroid/content/Context;)Ljava/util/regex/Pattern;

    move-result-object v5

    invoke-static {p1, v5}, Lorg/ichthys/abyss/NetLog;->scrub(Ljava/lang/String;Ljava/util/regex/Pattern;)Ljava/lang/String;

    move-result-object p1

    sget-object v6, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p1, v6}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/util/zip/ZipOutputStream;->write([B)V

    invoke-virtual {v2}, Ljava/util/zip/ZipOutputStream;->closeEntry()V

    invoke-static {p0}, Lorg/ichthys/abyss/NetLog;->dir(Landroid/content/Context;)Ljava/io/File;

    move-result-object p0

    const-string p1, ""

    invoke-static {v2, p0, p1, v5}, Lorg/ichthys/abyss/NetLog;->add(Ljava/util/zip/ZipOutputStream;Ljava/io/File;Ljava/lang/String;Ljava/util/regex/Pattern;)V
    :try_end_7e
    .catchall {:try_start_57 .. :try_end_7e} :catchall_e5

    :try_start_7e
    invoke-virtual {v2}, Ljava/util/zip/ZipOutputStream;->close()V

    const-class p0, Lorg/ichthys/abyss/NetLog;

    monitor-enter p0
    :try_end_84
    .catchall {:try_start_7e .. :try_end_84} :catchall_ef

    :try_start_84
    new-instance p1, Ljava/io/File;

    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    const-string v5, ".tmp"

    const-string v6, ".zip"

    invoke-virtual {v2, v5, v6}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {p1, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance v2, Lorg/ichthys/abyss/NetLog$$ExternalSyntheticLambda2;

    invoke-direct {v2}, Lorg/ichthys/abyss/NetLog$$ExternalSyntheticLambda2;-><init>()V

    invoke-virtual {v1, v2}, Ljava/io/File;->listFiles(Ljava/io/FilenameFilter;)[Ljava/io/File;

    move-result-object v1

    if-eqz v1, :cond_da

    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_da

    invoke-virtual {v3, p1}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v2

    if-eqz v2, :cond_da

    new-instance v2, Lorg/ichthys/abyss/NetLog$$ExternalSyntheticLambda3;

    invoke-direct {v2}, Lorg/ichthys/abyss/NetLog$$ExternalSyntheticLambda3;-><init>()V

    invoke-static {v1, v2}, Ljava/util/Arrays;->sort([Ljava/lang/Object;Ljava/util/Comparator;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    const-wide/32 v7, 0x5265c00

    sub-long/2addr v5, v7

    :goto_bc
    array-length v2, v1

    if-ge v4, v2, :cond_d4

    const/4 v2, 0x2

    if-ge v4, v2, :cond_cc

    aget-object v2, v1, v4

    invoke-virtual {v2}, Ljava/io/File;->lastModified()J

    move-result-wide v7

    cmp-long v2, v7, v5

    if-gez v2, :cond_d1

    :cond_cc
    aget-object v2, v1, v4

    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    :cond_d1
    add-int/lit8 v4, v4, 0x1

    goto :goto_bc

    :cond_d4
    monitor-exit p0
    :try_end_d5
    .catchall {:try_start_84 .. :try_end_d5} :catchall_e2

    :try_start_d5
    invoke-virtual {v3}, Ljava/io/File;->delete()Z

    monitor-exit v0
    :try_end_d9
    .catchall {:try_start_d5 .. :try_end_d9} :catchall_f7

    return-object p1

    :cond_da
    :try_start_da
    new-instance p1, Ljava/io/IOException;

    const-string v1, "Export canceled"

    invoke-direct {p1, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :catchall_e2
    move-exception p1

    monitor-exit p0
    :try_end_e4
    .catchall {:try_start_da .. :try_end_e4} :catchall_e2

    :try_start_e4
    throw p1
    :try_end_e5
    .catchall {:try_start_e4 .. :try_end_e5} :catchall_ef

    :catchall_e5
    move-exception p0

    :try_start_e6
    invoke-virtual {v2}, Ljava/util/zip/ZipOutputStream;->close()V
    :try_end_e9
    .catchall {:try_start_e6 .. :try_end_e9} :catchall_ea

    goto :goto_ee

    :catchall_ea
    move-exception p1

    :try_start_eb
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_ee
    throw p0
    :try_end_ef
    .catchall {:try_start_eb .. :try_end_ef} :catchall_ef

    :catchall_ef
    move-exception p0

    :try_start_f0
    invoke-virtual {v3}, Ljava/io/File;->delete()Z

    throw p0
    :try_end_f4
    .catchall {:try_start_f0 .. :try_end_f4} :catchall_f7

    :catchall_f4
    move-exception p0

    :try_start_f5
    monitor-exit v2
    :try_end_f6
    .catchall {:try_start_f5 .. :try_end_f6} :catchall_f4

    :try_start_f6
    throw p0

    :catchall_f7
    move-exception p0

    monitor-exit v0
    :try_end_f9
    .catchall {:try_start_f6 .. :try_end_f9} :catchall_f7

    throw p0
.end method

.method static declared-synchronized finish(Ljava/io/File;)V
    .registers 6

    const-string v0, "=== STOP "

    const-class v1, Lorg/ichthys/abyss/NetLog;

    monitor-enter v1

    if-eqz p0, :cond_2e

    :try_start_7
    sget-object v2, Lorg/ichthys/abyss/NetLog;->recording:Ljava/io/File;

    if-eq p0, v2, :cond_c

    goto :goto_2e

    :cond_c
    new-instance v2, Ljava/io/File;

    const-string v3, "stalls.log"

    invoke-direct {v2, p0, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {}, Lorg/ichthys/abyss/NetLog;->now()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v2, v0}, Lorg/ichthys/abyss/NetLog;->append(Ljava/io/File;Ljava/io/File;Ljava/lang/String;)Z

    const/4 p0, 0x0

    sput-object p0, Lorg/ichthys/abyss/NetLog;->recording:Ljava/io/File;
    :try_end_29
    .catchall {:try_start_7 .. :try_end_29} :catchall_2b

    monitor-exit v1

    return-void

    :catchall_2b
    move-exception p0

    :try_start_2c
    monitor-exit v1
    :try_end_2d
    .catchall {:try_start_2c .. :try_end_2d} :catchall_2b

    throw p0

    :cond_2e
    :goto_2e
    monitor-exit v1

    return-void
.end method

.method static isOn(Landroid/content/Context;)Z
    .registers 3

    invoke-static {p0}, Lorg/ichthys/abyss/NetLog;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "on"

    const/4 v1, 0x0

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method static known(Landroid/content/Context;)Ljava/util/regex/Pattern;
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/ichthys/abyss/NetLog$Unmaskable;
        }
    .end annotation

    const-string v0, "device_name"

    new-instance v1, Ljava/util/TreeSet;

    new-instance v2, Lorg/ichthys/abyss/NetLog$$ExternalSyntheticLambda0;

    invoke-direct {v2}, Lorg/ichthys/abyss/NetLog$$ExternalSyntheticLambda0;-><init>()V

    invoke-direct {v1, v2}, Ljava/util/TreeSet;-><init>(Ljava/util/Comparator;)V

    :try_start_c
    const-class v2, Landroid/net/wifi/WifiManager;

    invoke-virtual {p0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/wifi/WifiManager;

    invoke-virtual {v2}, Landroid/net/wifi/WifiManager;->getConfiguredNetworks()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_1c
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_32

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/net/wifi/WifiConfiguration;

    iget-object v4, v4, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    invoke-static {v4}, Lorg/ichthys/abyss/NetLog;->unquote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v4}, Lorg/ichthys/abyss/NetLog;->add(Ljava/util/Set;Ljava/lang/String;)V

    goto :goto_1c

    :cond_32
    invoke-virtual {v2}, Landroid/net/wifi/WifiManager;->getConnectionInfo()Landroid/net/wifi/WifiInfo;

    move-result-object v2

    if-eqz v2, :cond_4f

    const-string v3, "<unknown ssid>"

    invoke-virtual {v2}, Landroid/net/wifi/WifiInfo;->getSSID()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_4f

    invoke-virtual {v2}, Landroid/net/wifi/WifiInfo;->getSSID()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lorg/ichthys/abyss/NetLog;->unquote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lorg/ichthys/abyss/NetLog;->add(Ljava/util/Set;Ljava/lang/String;)V
    :try_end_4f
    .catch Ljava/lang/RuntimeException; {:try_start_c .. :try_end_4f} :catch_18b

    :cond_4f
    :try_start_4f
    const-class v2, Landroid/net/wifi/WifiManager;

    invoke-virtual {p0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    const-string v4, "getSoftApConfiguration"

    const/4 v5, 0x0

    invoke-virtual {v3, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    invoke-virtual {v3, v2, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    const-string v4, "getSsid"

    invoke-virtual {v3, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    invoke-virtual {v3, v2, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-static {v2}, Lorg/ichthys/abyss/NetLog;->unquote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lorg/ichthys/abyss/NetLog;->add(Ljava/util/Set;Ljava/lang/String;)V
    :try_end_7b
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_4f .. :try_end_7b} :catch_182
    .catch Ljava/lang/RuntimeException; {:try_start_4f .. :try_end_7b} :catch_182

    :try_start_7b
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    invoke-static {v2, v0}, Landroid/provider/Settings$Global;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lorg/ichthys/abyss/NetLog;->add(Ljava/util/Set;Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    const-string v3, "bluetooth_name"

    invoke-static {v2, v3}, Landroid/provider/Settings$Secure;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lorg/ichthys/abyss/NetLog;->add(Ljava/util/Set;Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    invoke-static {v2, v0}, Landroid/provider/Settings$System;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lorg/ichthys/abyss/NetLog;->add(Ljava/util/Set;Ljava/lang/String;)V
    :try_end_9e
    .catch Ljava/lang/RuntimeException; {:try_start_7b .. :try_end_9e} :catch_17b

    :try_start_9e
    const-class v0, Landroid/telephony/TelephonyManager;

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/TelephonyManager;

    const/4 v2, 0x0

    move v3, v2

    :goto_a8
    const/4 v4, 0x2

    if-ge v3, v4, :cond_b5

    invoke-virtual {v0, v3}, Landroid/telephony/TelephonyManager;->getImei(I)Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v4}, Lorg/ichthys/abyss/NetLog;->add(Ljava/util/Set;Ljava/lang/String;)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_a8

    :cond_b5
    const-class v3, Landroid/telephony/SubscriptionManager;

    invoke-virtual {p0, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/telephony/SubscriptionManager;

    invoke-virtual {v3}, Landroid/telephony/SubscriptionManager;->getActiveSubscriptionInfoList()Ljava/util/List;

    move-result-object v3

    if-eqz v3, :cond_f8

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_c7
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_f8

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/telephony/SubscriptionInfo;

    invoke-virtual {v4}, Landroid/telephony/SubscriptionInfo;->getSubscriptionId()I

    move-result v6

    invoke-virtual {v0, v6}, Landroid/telephony/TelephonyManager;->createForSubscriptionId(I)Landroid/telephony/TelephonyManager;

    move-result-object v6

    invoke-virtual {v4}, Landroid/telephony/SubscriptionInfo;->getIccId()Ljava/lang/String;

    move-result-object v7

    invoke-static {v1, v7}, Lorg/ichthys/abyss/NetLog;->add(Ljava/util/Set;Ljava/lang/String;)V

    invoke-virtual {v4}, Landroid/telephony/SubscriptionInfo;->getNumber()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v4}, Lorg/ichthys/abyss/NetLog;->add(Ljava/util/Set;Ljava/lang/String;)V

    invoke-virtual {v6}, Landroid/telephony/TelephonyManager;->getSubscriberId()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v4}, Lorg/ichthys/abyss/NetLog;->add(Ljava/util/Set;Ljava/lang/String;)V

    invoke-virtual {v6}, Landroid/telephony/TelephonyManager;->getLine1Number()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v4}, Lorg/ichthys/abyss/NetLog;->add(Ljava/util/Set;Ljava/lang/String;)V
    :try_end_f7
    .catch Ljava/lang/RuntimeException; {:try_start_9e .. :try_end_f7} :catch_172

    goto :goto_c7

    :cond_f8
    :try_start_f8
    invoke-static {}, Landroid/os/Build;->getSerial()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lorg/ichthys/abyss/NetLog;->add(Ljava/util/Set;Ljava/lang/String;)V
    :try_end_ff
    .catch Ljava/lang/RuntimeException; {:try_start_f8 .. :try_end_ff} :catch_169

    :try_start_ff
    invoke-static {p0}, Landroid/accounts/AccountManager;->get(Landroid/content/Context;)Landroid/accounts/AccountManager;

    move-result-object p0

    invoke-virtual {p0}, Landroid/accounts/AccountManager;->getAccounts()[Landroid/accounts/Account;

    move-result-object p0

    array-length v0, p0

    :goto_108
    if-ge v2, v0, :cond_114

    aget-object v3, p0, v2

    iget-object v3, v3, Landroid/accounts/Account;->name:Ljava/lang/String;

    invoke-static {v1, v3}, Lorg/ichthys/abyss/NetLog;->add(Ljava/util/Set;Ljava/lang/String;)V
    :try_end_111
    .catch Ljava/lang/RuntimeException; {:try_start_ff .. :try_end_111} :catch_160

    add-int/lit8 v2, v2, 0x1

    goto :goto_108

    :cond_114
    invoke-virtual {v1}, Ljava/util/TreeSet;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_11b

    return-object v5

    :cond_11b
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1}, Ljava/util/TreeSet;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_124
    :goto_124
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_157

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->length()I

    move-result v2

    const/16 v3, 0x7c

    if-lez v2, :cond_13b

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_13b
    invoke-static {v1}, Ljava/util/regex/Pattern;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v1}, Landroid/net/Uri;->encode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_124

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-static {v2}, Ljava/util/regex/Pattern;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_124

    :cond_157
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object p0

    return-object p0

    :catch_160
    move-exception p0

    new-instance v0, Lorg/ichthys/abyss/NetLog$Unmaskable;

    const-string v1, "accounts"

    invoke-direct {v0, v1, p0}, Lorg/ichthys/abyss/NetLog$Unmaskable;-><init>(Ljava/lang/String;Ljava/lang/Exception;)V

    throw v0

    :catch_169
    move-exception p0

    new-instance v0, Lorg/ichthys/abyss/NetLog$Unmaskable;

    const-string v1, "serial"

    invoke-direct {v0, v1, p0}, Lorg/ichthys/abyss/NetLog$Unmaskable;-><init>(Ljava/lang/String;Ljava/lang/Exception;)V

    throw v0

    :catch_172
    move-exception p0

    new-instance v0, Lorg/ichthys/abyss/NetLog$Unmaskable;

    const-string v1, "sim_values"

    invoke-direct {v0, v1, p0}, Lorg/ichthys/abyss/NetLog$Unmaskable;-><init>(Ljava/lang/String;Ljava/lang/Exception;)V

    throw v0

    :catch_17b
    move-exception p0

    new-instance v1, Lorg/ichthys/abyss/NetLog$Unmaskable;

    invoke-direct {v1, v0, p0}, Lorg/ichthys/abyss/NetLog$Unmaskable;-><init>(Ljava/lang/String;Ljava/lang/Exception;)V

    throw v1

    :catch_182
    move-exception p0

    new-instance v0, Lorg/ichthys/abyss/NetLog$Unmaskable;

    const-string v1, "hotspot_name"

    invoke-direct {v0, v1, p0}, Lorg/ichthys/abyss/NetLog$Unmaskable;-><init>(Ljava/lang/String;Ljava/lang/Exception;)V

    throw v0

    :catch_18b
    move-exception p0

    new-instance v0, Lorg/ichthys/abyss/NetLog$Unmaskable;

    const-string v1, "wifi_names"

    invoke-direct {v0, v1, p0}, Lorg/ichthys/abyss/NetLog$Unmaskable;-><init>(Ljava/lang/String;Ljava/lang/Exception;)V

    throw v0
.end method

.method static synthetic lambda$export$0(Ljava/io/File;Ljava/lang/String;)Z
    .registers 2

    const-string p0, ".tmp"

    invoke-virtual {p1, p0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method static synthetic lambda$export$1(Ljava/io/File;Ljava/lang/String;)Z
    .registers 2

    const-string p0, ".zip"

    invoke-virtual {p1, p0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method static synthetic lambda$export$2(Ljava/io/File;Ljava/io/File;)I
    .registers 4

    invoke-virtual {p1}, Ljava/io/File;->lastModified()J

    move-result-wide v0

    invoke-virtual {p0}, Ljava/io/File;->lastModified()J

    move-result-wide p0

    invoke-static {v0, v1, p0, p1}, Ljava/lang/Long;->compare(JJ)I

    move-result p0

    return p0
.end method

.method static synthetic lambda$known$0(Ljava/lang/String;Ljava/lang/String;)I
    .registers 4

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    if-eq v0, v1, :cond_14

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    sub-int/2addr p1, p0

    return p1

    :cond_14
    invoke-virtual {p0, p1}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method static lines(Ljava/io/File;Ljava/lang/String;)I
    .registers 6

    const/4 v0, 0x0

    :try_start_1
    new-instance v1, Ljava/io/BufferedReader;

    new-instance v2, Ljava/io/InputStreamReader;

    new-instance v3, Ljava/io/FileInputStream;

    invoke-direct {v3, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    sget-object p0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v2, v3, p0}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    invoke-direct {v1, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_12
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_12} :catch_2f

    :cond_12
    :goto_12
    :try_start_12
    invoke-virtual {v1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_21

    invoke-virtual {p0, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0
    :try_end_1c
    .catchall {:try_start_12 .. :try_end_1c} :catchall_25

    if-eqz p0, :cond_12

    add-int/lit8 v0, v0, 0x1

    goto :goto_12

    :cond_21
    :try_start_21
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_24
    .catch Ljava/io/IOException; {:try_start_21 .. :try_end_24} :catch_2f

    return v0

    :catchall_25
    move-exception p0

    :try_start_26
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_29
    .catchall {:try_start_26 .. :try_end_29} :catchall_2a

    goto :goto_2e

    :catchall_2a
    move-exception p1

    :try_start_2b
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_2e
    throw p0
    :try_end_2f
    .catch Ljava/io/IOException; {:try_start_2b .. :try_end_2f} :catch_2f

    :catch_2f
    return v0
.end method

.method static now()Ljava/lang/String;
    .registers 3

    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "MM-dd HH:mm:ss"

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v0, v1, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v1, Ljava/util/Date;

    invoke-direct {v1}, Ljava/util/Date;-><init>()V

    invoke-virtual {v0, v1}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static num(Ljava/lang/String;)I
    .registers 1

    :try_start_0
    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0
    :try_end_4
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_4} :catch_5

    return p0

    :catch_5
    const/16 p0, 0x3e7

    return p0
.end method

.method private static prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .registers 3

    const-string v0, "netlog"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method

.method static scrub(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    const/4 v0, 0x0

    invoke-static {p0, v0}, Lorg/ichthys/abyss/NetLog;->scrub(Ljava/lang/String;Ljava/util/regex/Pattern;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static scrub(Ljava/lang/String;Ljava/util/regex/Pattern;)Ljava/lang/String;
    .registers 8

    if-eqz p1, :cond_c

    invoke-virtual {p1, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    const-string p1, "<hidden>"

    invoke-virtual {p0, p1}, Ljava/util/regex/Matcher;->replaceAll(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    :cond_c
    sget-object p1, Lorg/ichthys/abyss/NetLog;->EMAIL:Ljava/util/regex/Pattern;

    invoke-virtual {p1, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    const-string p1, "<email>"

    invoke-virtual {p0, p1}, Ljava/util/regex/Matcher;->replaceAll(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    sget-object p1, Lorg/ichthys/abyss/NetLog;->PLACE:Ljava/util/regex/Pattern;

    invoke-virtual {p1, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    const-string p1, "$1$2<hidden>"

    invoke-virtual {p0, p1}, Ljava/util/regex/Matcher;->replaceAll(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    sget-object p1, Lorg/ichthys/abyss/NetLog;->SSID:Ljava/util/regex/Pattern;

    invoke-virtual {p1, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    const-string p1, "$1<ssid>"

    invoke-virtual {p0, p1}, Ljava/util/regex/Matcher;->replaceAll(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lorg/ichthys/abyss/NetLog;->scrubIpv6(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    sget-object p1, Lorg/ichthys/abyss/NetLog;->MAC:Ljava/util/regex/Pattern;

    invoke-virtual {p1, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    const-string p1, "$1:xx:xx:xx"

    invoke-virtual {p0, p1}, Ljava/util/regex/Matcher;->replaceAll(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    sget-object p1, Lorg/ichthys/abyss/NetLog;->IPV4:Ljava/util/regex/Pattern;

    invoke-virtual {p1, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p1

    const/4 v0, 0x0

    :goto_47
    invoke-virtual {p1}, Ljava/util/regex/Matcher;->find()Z

    move-result v1

    if-eqz v1, :cond_ca

    const/4 v1, 0x1

    invoke-virtual {p1, v1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lorg/ichthys/abyss/NetLog;->num(Ljava/lang/String;)I

    move-result v2

    const/4 v3, 0x2

    invoke-virtual {p1, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lorg/ichthys/abyss/NetLog;->num(Ljava/lang/String;)I

    move-result v3

    const/16 v4, 0xff

    if-gt v2, v4, :cond_b1

    if-gt v3, v4, :cond_b1

    const/4 v5, 0x3

    invoke-virtual {p1, v5}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lorg/ichthys/abyss/NetLog;->num(Ljava/lang/String;)I

    move-result v5

    if-gt v5, v4, :cond_b1

    const/4 v5, 0x4

    invoke-virtual {p1, v5}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lorg/ichthys/abyss/NetLog;->num(Ljava/lang/String;)I

    move-result v5

    if-gt v5, v4, :cond_b1

    const/16 v4, 0xa

    if-eq v2, v4, :cond_b1

    const/16 v4, 0x7f

    if-eq v2, v4, :cond_b1

    if-eqz v2, :cond_b1

    const/16 v5, 0xe0

    if-ge v2, v5, :cond_b1

    const/16 v5, 0xc0

    if-ne v2, v5, :cond_91

    const/16 v5, 0xa8

    if-eq v3, v5, :cond_b1

    :cond_91
    const/16 v5, 0xac

    if-ne v2, v5, :cond_9d

    const/16 v5, 0x10

    if-lt v3, v5, :cond_9d

    const/16 v5, 0x1f

    if-le v3, v5, :cond_b1

    :cond_9d
    const/16 v5, 0xa9

    if-ne v2, v5, :cond_a5

    const/16 v5, 0xfe

    if-eq v3, v5, :cond_b1

    :cond_a5
    const/16 v5, 0x64

    if-ne v2, v5, :cond_b0

    const/16 v2, 0x40

    if-lt v3, v2, :cond_b0

    if-gt v3, v4, :cond_b0

    goto :goto_b1

    :cond_b0
    const/4 v1, 0x0

    :cond_b1
    :goto_b1
    if-nez v0, :cond_b8

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    :cond_b8
    if-eqz v1, :cond_c3

    invoke-virtual {p1}, Ljava/util/regex/Matcher;->group()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/util/regex/Matcher;->quoteReplacement(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_c5

    :cond_c3
    const-string v1, "$1.$2.x.x"

    :goto_c5
    invoke-virtual {p1, v0, v1}, Ljava/util/regex/Matcher;->appendReplacement(Ljava/lang/StringBuilder;Ljava/lang/String;)Ljava/util/regex/Matcher;

    goto/16 :goto_47

    :cond_ca
    if-eqz v0, :cond_d3

    invoke-virtual {p1, v0}, Ljava/util/regex/Matcher;->appendTail(Ljava/lang/StringBuilder;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :cond_d3
    sget-object p1, Lorg/ichthys/abyss/NetLog;->LONG_NUMBER:Ljava/util/regex/Pattern;

    invoke-virtual {p1, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    const-string p1, "$1<digits>"

    invoke-virtual {p0, p1}, Ljava/util/regex/Matcher;->replaceAll(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static scrubIpv6(Ljava/lang/String;)Ljava/lang/String;
    .registers 7

    sget-object v0, Lorg/ichthys/abyss/NetLog;->IPV6:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    const/4 v1, 0x0

    :cond_7
    :goto_7
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->find()Z

    move-result v2

    if-eqz v2, :cond_62

    invoke-virtual {v0}, Ljava/util/regex/Matcher;->group()Ljava/lang/String;

    move-result-object v2

    const-string v3, "::"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_7

    const-string v4, "::1"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_22

    goto :goto_7

    :cond_22
    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    const-string v4, ":"

    if-nez v3, :cond_34

    const/4 v3, -0x1

    invoke-virtual {v2, v4, v3}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v3

    array-length v3, v3

    const/4 v5, 0x7

    if-ge v3, v5, :cond_34

    goto :goto_7

    :cond_34
    invoke-static {v2}, Landroid/net/InetAddresses;->isNumericAddress(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_55

    invoke-virtual {v2, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_7

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    add-int/lit8 v3, v3, -0x1

    const/4 v4, 0x0

    invoke-virtual {v2, v4, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/net/InetAddresses;->isNumericAddress(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_52

    goto :goto_7

    :cond_52
    const-string v2, "<ipv6>:"

    goto :goto_57

    :cond_55
    const-string v2, "<ipv6>"

    :goto_57
    if-nez v1, :cond_5e

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    :cond_5e
    invoke-virtual {v0, v1, v2}, Ljava/util/regex/Matcher;->appendReplacement(Ljava/lang/StringBuilder;Ljava/lang/String;)Ljava/util/regex/Matcher;

    goto :goto_7

    :cond_62
    if-nez v1, :cond_65

    return-object p0

    :cond_65
    invoke-virtual {v0, v1}, Ljava/util/regex/Matcher;->appendTail(Ljava/lang/StringBuilder;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static setOn(Landroid/content/Context;Z)V
    .registers 4

    invoke-static {p0}, Lorg/ichthys/abyss/NetLog;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "on"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    new-instance v0, Landroid/content/Intent;

    const-class v1, Lorg/ichthys/abyss/NetLogService;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    if-eqz p1, :cond_1e

    invoke-virtual {p0, v0}, Landroid/content/Context;->startForegroundService(Landroid/content/Intent;)Landroid/content/ComponentName;

    return-void

    :cond_1e
    const-class p1, Lorg/ichthys/abyss/NetLog;

    monitor-enter p1

    :try_start_21
    sget-object v1, Lorg/ichthys/abyss/NetLog;->recording:Ljava/io/File;

    invoke-static {v1}, Lorg/ichthys/abyss/NetLog;->finish(Ljava/io/File;)V

    monitor-exit p1
    :try_end_27
    .catchall {:try_start_21 .. :try_end_27} :catchall_2b

    invoke-virtual {p0, v0}, Landroid/content/Context;->stopService(Landroid/content/Intent;)Z

    return-void

    :catchall_2b
    move-exception p0

    :try_start_2c
    monitor-exit p1
    :try_end_2d
    .catchall {:try_start_2c .. :try_end_2d} :catchall_2b

    throw p0
.end method

.method static size(Ljava/io/File;)J
    .registers 7

    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p0

    const-wide/16 v0, 0x0

    if-nez p0, :cond_9

    return-wide v0

    :cond_9
    array-length v2, p0

    const/4 v3, 0x0

    :goto_b
    if-ge v3, v2, :cond_22

    aget-object v4, p0, v3

    invoke-virtual {v4}, Ljava/io/File;->isDirectory()Z

    move-result v5

    if-eqz v5, :cond_1a

    invoke-static {v4}, Lorg/ichthys/abyss/NetLog;->size(Ljava/io/File;)J

    move-result-wide v4

    goto :goto_1e

    :cond_1a
    invoke-virtual {v4}, Ljava/io/File;->length()J

    move-result-wide v4

    :goto_1e
    add-long/2addr v0, v4

    add-int/lit8 v3, v3, 0x1

    goto :goto_b

    :cond_22
    return-wide v0
.end method

.method static declared-synchronized snapshotFile(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;
    .registers 7

    const-class v0, Lorg/ichthys/abyss/NetLog;

    monitor-enter v0

    const/4 v1, 0x0

    if-eqz p0, :cond_4c

    :try_start_6
    sget-object v2, Lorg/ichthys/abyss/NetLog;->recording:Ljava/io/File;
    :try_end_8
    .catchall {:try_start_6 .. :try_end_8} :catchall_49

    if-eq p0, v2, :cond_b

    goto :goto_4c

    :cond_b
    :try_start_b
    new-instance v2, Ljava/io/File;

    const-string v3, "marks"

    invoke-direct {v2, p0, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->mkdirs()Z

    invoke-virtual {v2}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p0

    if-eqz p0, :cond_45

    array-length p0, p0

    const/16 v3, 0xc8

    if-le p0, v3, :cond_21

    goto :goto_45

    :cond_21
    new-instance p0, Ljava/io/File;

    invoke-static {}, Lorg/ichthys/abyss/NetLog;->stamp()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "-"

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ".txt"

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, v2, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    :try_end_43
    .catch Ljava/lang/SecurityException; {:try_start_b .. :try_end_43} :catch_47
    .catchall {:try_start_b .. :try_end_43} :catchall_49

    monitor-exit v0

    return-object p0

    :cond_45
    :goto_45
    monitor-exit v0

    return-object v1

    :catch_47
    monitor-exit v0

    return-object v1

    :catchall_49
    move-exception p0

    :try_start_4a
    monitor-exit v0
    :try_end_4b
    .catchall {:try_start_4a .. :try_end_4b} :catchall_49

    throw p0

    :cond_4c
    :goto_4c
    monitor-exit v0

    return-object v1
.end method

.method static stamp()Ljava/lang/String;
    .registers 3

    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "MMdd-HHmmss"

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v0, v1, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v1, Ljava/util/Date;

    invoke-direct {v1}, Ljava/util/Date;-><init>()V

    invoke-virtual {v0, v1}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static unquote(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    if-eqz p0, :cond_21

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x2

    if-lt v0, v1, :cond_21

    const-string v0, "\""

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_21

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_21

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    :cond_21
    return-object p0
.end method
