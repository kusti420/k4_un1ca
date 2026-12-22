.class final Lcom/samsung/android/settings/extended/kernel/KernelModel;
.super Ljava/lang/Object;
.source "KernelModel.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/samsung/android/settings/extended/kernel/KernelModel$Env;,
        Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;,
        Lcom/samsung/android/settings/extended/kernel/KernelModel$Progress;,
        Lcom/samsung/android/settings/extended/kernel/KernelModel$Plan;,
        Lcom/samsung/android/settings/extended/kernel/KernelModel$Short;,
        Lcom/samsung/android/settings/extended/kernel/KernelModel$Copy;,
        Lcom/samsung/android/settings/extended/kernel/KernelModel$Status;
    }
.end annotation


# static fields
.field static final BACKUP_RESERVE:J = 0x5000000L

.field static final CACHE_DIR:Ljava/lang/String; = "/cache/recovery"

.field static final DATA_RESERVE:J = 0x1000000L

.field private static final DIRNAME:Ljava/util/regex/Pattern;

.field static final DONE:I = 0x1

.field static final ERR_BATTERY:Ljava/lang/String; = "battery"

.field static final ERR_DAMAGED:Ljava/lang/String; = "damaged"

.field static final ERR_IO:Ljava/lang/String; = "io"

.field static final ERR_SPACE:Ljava/lang/String; = "space"

.field static final ERR_TETHERING:Ljava/lang/String; = "tethering"

.field static final ERR_UNKNOWN:Ljava/lang/String; = "unknown"

.field static final FAILED:I = 0x2

.field private static final FILE:Ljava/util/regex/Pattern;

.field private static final ID:Ljava/util/regex/Pattern;

.field private static final KEEP_KEYS:[Ljava/lang/String;

.field private static final LOCK:Ljava/lang/Object;

.field static final MANIFEST:Ljava/lang/String; = "/system/etc/kernels/kernels.conf"

.field private static final MARKER:Ljava/util/regex/Pattern;

.field static final NONE:I = 0x0

.field static final NOT_KEPT:I = 0x4

.field static final ORS:Ljava/lang/String; = "/cache/recovery/openrecoveryscript"

.field static final ORS_NAME:Ljava/lang/String; = "openrecoveryscript"

.field static final ORS_STAGE:Ljava/lang/String; = "k4-kernel-script.stage"

.field static final OTA_DIR:Ljava/lang/String; = "/data/ota_package"

.field private static final PUBLICATION:Ljava/util/concurrent/locks/ReentrantLock;

.field static final REVERTED:I = 0x3

.field static final SCRIPT_RESERVE:J = 0x100000L

.field private static final SHA:Ljava/util/regex/Pattern;

.field static final STATE:Ljava/lang/String; = "kernel-switch.state"

.field static final TETHERING_KNOWN:Ljava/lang/String; = "/system/etc/bpf/a52_netd.known"

.field static final UNATTENDED_WITH_LOCK_PROVEN:Z = true

.field static final WHY_INTERRUPTED:Ljava/lang/String; = "interrupted"

.field static final WHY_UNAVAILABLE:Ljava/lang/String; = "unavailable"


# instance fields
.field private mBlockedVersion:Ljava/lang/String;

.field private final mBootId:Ljava/lang/String;

.field private final mCacheDir:Ljava/io/File;

.field private final mEntries:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;",
            ">;"
        }
    .end annotation
.end field

.field private final mEnv:Lcom/samsung/android/settings/extended/kernel/KernelModel$Env;

.field private final mManifest:Ljava/io/File;

.field private final mOtaDir:Ljava/io/File;

.field private mPlan:Lcom/samsung/android/settings/extended/kernel/KernelModel$Plan;

.field private mPreparedFileKey:Ljava/lang/Object;

.field private mPreparedScript:[B

.field private final mRelease:Ljava/lang/String;

.field private mShort:Lcom/samsung/android/settings/extended/kernel/KernelModel$Short;

.field private final mSystemDir:Ljava/io/File;

.field private mTetheringAccepted:Ljava/lang/String;

.field private final mTetheringKnown:Ljava/io/File;


# direct methods
.method static bridge synthetic -$$Nest$sfgetDIRNAME()Ljava/util/regex/Pattern;
    .registers 1

    sget-object v0, Lcom/samsung/android/settings/extended/kernel/KernelModel;->DIRNAME:Ljava/util/regex/Pattern;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetFILE()Ljava/util/regex/Pattern;
    .registers 1

    sget-object v0, Lcom/samsung/android/settings/extended/kernel/KernelModel;->FILE:Ljava/util/regex/Pattern;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetMARKER()Ljava/util/regex/Pattern;
    .registers 1

    sget-object v0, Lcom/samsung/android/settings/extended/kernel/KernelModel;->MARKER:Ljava/util/regex/Pattern;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetSHA()Ljava/util/regex/Pattern;
    .registers 1

    sget-object v0, Lcom/samsung/android/settings/extended/kernel/KernelModel;->SHA:Ljava/util/regex/Pattern;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 4

    .line 101
    const-string v0, "keepWhy"

    const-string v1, "keepRom"

    const-string v2, "keep"

    const-string v3, "keepResult"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/settings/extended/kernel/KernelModel;->KEEP_KEYS:[Ljava/lang/String;

    .line 105
    new-instance v0, Ljava/util/concurrent/locks/ReentrantLock;

    invoke-direct {v0}, Ljava/util/concurrent/locks/ReentrantLock;-><init>()V

    sput-object v0, Lcom/samsung/android/settings/extended/kernel/KernelModel;->PUBLICATION:Ljava/util/concurrent/locks/ReentrantLock;

    .line 107
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/samsung/android/settings/extended/kernel/KernelModel;->LOCK:Ljava/lang/Object;

    .line 108
    const-string v0, "[A-Za-z0-9._-]+"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/settings/extended/kernel/KernelModel;->ID:Ljava/util/regex/Pattern;

    .line 109
    const-string v0, "[A-Za-z0-9._-]+\\.zip"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/settings/extended/kernel/KernelModel;->FILE:Ljava/util/regex/Pattern;

    .line 110
    const-string v0, "[0-9a-f]{64}"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/settings/extended/kernel/KernelModel;->SHA:Ljava/util/regex/Pattern;

    .line 111
    const-string v0, "ro\\.boot\\.[A-Za-z0-9._]+"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/settings/extended/kernel/KernelModel;->MARKER:Ljava/util/regex/Pattern;

    .line 112
    const-string v0, "[A-Za-z0-9_-][A-Za-z0-9._-]*"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/settings/extended/kernel/KernelModel;->DIRNAME:Ljava/util/regex/Pattern;

    return-void
.end method

.method constructor <init>(Ljava/io/File;Ljava/io/File;Ljava/lang/String;Ljava/lang/String;Lcom/samsung/android/settings/extended/kernel/KernelModel$Env;Ljava/io/File;Ljava/io/File;)V
    .registers 8

    .line 332
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 333
    iput-object p7, p0, Lcom/samsung/android/settings/extended/kernel/KernelModel;->mCacheDir:Ljava/io/File;

    .line 334
    iput-object p5, p0, Lcom/samsung/android/settings/extended/kernel/KernelModel;->mEnv:Lcom/samsung/android/settings/extended/kernel/KernelModel$Env;

    .line 335
    iput-object p6, p0, Lcom/samsung/android/settings/extended/kernel/KernelModel;->mTetheringKnown:Ljava/io/File;

    .line 336
    iput-object p1, p0, Lcom/samsung/android/settings/extended/kernel/KernelModel;->mManifest:Ljava/io/File;

    .line 337
    invoke-virtual {p1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object p6

    iput-object p6, p0, Lcom/samsung/android/settings/extended/kernel/KernelModel;->mSystemDir:Ljava/io/File;

    .line 338
    iput-object p2, p0, Lcom/samsung/android/settings/extended/kernel/KernelModel;->mOtaDir:Ljava/io/File;

    .line 339
    const-string p2, ""

    if-nez p3, :cond_19

    move-object p3, p2

    goto :goto_1d

    :cond_19
    invoke-virtual {p3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p3

    :goto_1d
    iput-object p3, p0, Lcom/samsung/android/settings/extended/kernel/KernelModel;->mRelease:Ljava/lang/String;

    if-nez p4, :cond_22

    goto :goto_26

    .line 340
    :cond_22
    invoke-virtual {p4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    :goto_26
    iput-object p2, p0, Lcom/samsung/android/settings/extended/kernel/KernelModel;->mBootId:Ljava/lang/String;

    if-nez p5, :cond_2c

    const/4 p2, 0x0

    goto :goto_32

    .line 343
    :cond_2c
    const-string p2, "ro.boot.revision"

    invoke-interface {p5, p2}, Lcom/samsung/android/settings/extended/kernel/KernelModel$Env;->prop(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    :goto_32
    if-eqz p2, :cond_3e

    .line 344
    const-string p3, "(?:0[xX])?0*[01]"

    invoke-virtual {p2, p3}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_3e

    const/4 p2, 0x1

    goto :goto_3f

    :cond_3e
    const/4 p2, 0x0

    .line 345
    :goto_3f
    invoke-static {p1}, Lcom/samsung/android/settings/extended/kernel/KernelModel;->readLines(Ljava/io/File;)Ljava/util/List;

    move-result-object p1

    invoke-static {p1, p2}, Lcom/samsung/android/settings/extended/kernel/KernelModel;->parse(Ljava/util/List;Z)Ljava/util/List;

    move-result-object p1

    invoke-static {p1}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lcom/samsung/android/settings/extended/kernel/KernelModel;->mEntries:Ljava/util/List;

    return-void
.end method

.method private anyMatches()Z
    .registers 4

    .line 444
    iget-object v0, p0, Lcom/samsung/android/settings/extended/kernel/KernelModel;->mEntries:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1c

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;

    iget-object v2, p0, Lcom/samsung/android/settings/extended/kernel/KernelModel;->mRelease:Ljava/lang/String;

    invoke-virtual {v1, v2}, Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;->matches(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_6

    const/4 p0, 0x1

    return p0

    :cond_1c
    const/4 p0, 0x0

    return p0
.end method

.method static bootId()Ljava/lang/String;
    .registers 2

    .line 1135
    new-instance v0, Ljava/io/File;

    const-string v1, "/proc/sys/kernel/random/boot_id"

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Lcom/samsung/android/settings/extended/kernel/KernelModel;->readLines(Ljava/io/File;)Ljava/util/List;

    move-result-object v0

    .line 1136
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_14

    const-string v0, ""

    return-object v0

    :cond_14
    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static copy(Ljava/io/File;Ljava/io/File;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1115
    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    :try_start_5
    new-instance p0, Ljava/io/FileOutputStream;

    invoke-direct {p0, p1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_a
    .catchall {:try_start_5 .. :try_end_a} :catchall_31

    const/high16 p1, 0x100000

    .line 1116
    :try_start_c
    new-array p1, p1, [B

    .line 1117
    :goto_e
    invoke-virtual {v0, p1}, Ljava/io/InputStream;->read([B)I

    move-result v1

    if-lez v1, :cond_19

    const/4 v2, 0x0

    invoke-virtual {p0, p1, v2, v1}, Ljava/io/FileOutputStream;->write([BII)V

    goto :goto_e

    .line 1118
    :cond_19
    invoke-virtual {p0}, Ljava/io/FileOutputStream;->getFD()Ljava/io/FileDescriptor;

    move-result-object p1

    invoke-virtual {p1}, Ljava/io/FileDescriptor;->sync()V
    :try_end_20
    .catchall {:try_start_c .. :try_end_20} :catchall_27

    .line 1119
    :try_start_20
    invoke-virtual {p0}, Ljava/io/FileOutputStream;->close()V
    :try_end_23
    .catchall {:try_start_20 .. :try_end_23} :catchall_31

    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    return-void

    :catchall_27
    move-exception p1

    .line 1115
    :try_start_28
    invoke-virtual {p0}, Ljava/io/FileOutputStream;->close()V
    :try_end_2b
    .catchall {:try_start_28 .. :try_end_2b} :catchall_2c

    goto :goto_30

    :catchall_2c
    move-exception p0

    :try_start_2d
    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_30
    throw p1
    :try_end_31
    .catchall {:try_start_2d .. :try_end_31} :catchall_31

    :catchall_31
    move-exception p0

    :try_start_32
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_35
    .catchall {:try_start_32 .. :try_end_35} :catchall_36

    goto :goto_3a

    :catchall_36
    move-exception p1

    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_3a
    throw p0
.end method

.method private static copyVerified(Lcom/samsung/android/settings/extended/kernel/KernelModel$Copy;)Ljava/lang/String;
    .registers 7

    .line 1048
    const-string v0, "io"

    new-instance v1, Ljava/io/File;

    iget-object v2, p0, Lcom/samsung/android/settings/extended/kernel/KernelModel$Copy;->dst:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ".part"

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 1050
    :try_start_1e
    iget-object v2, p0, Lcom/samsung/android/settings/extended/kernel/KernelModel$Copy;->src:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->length()J

    move-result-wide v2

    iget-wide v4, p0, Lcom/samsung/android/settings/extended/kernel/KernelModel$Copy;->size:J

    cmp-long v2, v2, v4

    if-nez v2, :cond_59

    iget-object v2, p0, Lcom/samsung/android/settings/extended/kernel/KernelModel$Copy;->sha256:Ljava/lang/String;

    iget-object v3, p0, Lcom/samsung/android/settings/extended/kernel/KernelModel$Copy;->src:Ljava/io/File;

    const/4 v4, 0x0

    invoke-static {v3, v4}, Lcom/samsung/android/settings/extended/kernel/KernelModel;->sha256(Ljava/io/File;Lcom/samsung/android/settings/extended/kernel/KernelModel$Progress;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_3a

    goto :goto_59

    .line 1051
    :cond_3a
    iget-object v2, p0, Lcom/samsung/android/settings/extended/kernel/KernelModel$Copy;->src:Ljava/io/File;

    invoke-static {v2, v1}, Lcom/samsung/android/settings/extended/kernel/KernelModel;->copy(Ljava/io/File;Ljava/io/File;)V

    .line 1052
    iget-object v2, p0, Lcom/samsung/android/settings/extended/kernel/KernelModel$Copy;->sha256:Ljava/lang/String;

    invoke-static {v1, v4}, Lcom/samsung/android/settings/extended/kernel/KernelModel;->sha256(Ljava/io/File;Lcom/samsung/android/settings/extended/kernel/KernelModel$Progress;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_55

    iget-object p0, p0, Lcom/samsung/android/settings/extended/kernel/KernelModel$Copy;->dst:Ljava/io/File;

    invoke-virtual {v1, p0}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result p0

    if-nez p0, :cond_54

    goto :goto_55

    :cond_54
    return-object v4

    .line 1053
    :cond_55
    :goto_55
    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    return-object v0

    .line 1050
    :cond_59
    :goto_59
    const-string p0, "damaged"
    :try_end_5b
    .catch Ljava/io/IOException; {:try_start_1e .. :try_end_5b} :catch_5c

    return-object p0

    .line 1058
    :catch_5c
    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    return-object v0
.end method

.method static fresh(Ljava/io/File;JLjava/lang/String;)Z
    .registers 8

    .line 660
    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1a

    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v2

    cmp-long p1, v2, p1

    if-eqz p1, :cond_10

    goto :goto_1a

    :cond_10
    const/4 p1, 0x0

    .line 662
    :try_start_11
    invoke-static {p0, p1}, Lcom/samsung/android/settings/extended/kernel/KernelModel;->sha256(Ljava/io/File;Lcom/samsung/android/settings/extended/kernel/KernelModel$Progress;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p3, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0
    :try_end_19
    .catch Ljava/io/IOException; {:try_start_11 .. :try_end_19} :catch_1a

    return p0

    :catch_1a
    :cond_1a
    :goto_1a
    return v1
.end method

.method private housekeepingLocked()Ljava/util/List;
    .registers 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1009
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1010
    invoke-virtual {p0}, Lcom/samsung/android/settings/extended/kernel/KernelModel;->pending()Z

    move-result v1

    if-nez v1, :cond_17b

    invoke-virtual {p0}, Lcom/samsung/android/settings/extended/kernel/KernelModel;->defaultEntry()Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;

    move-result-object v1

    if-eqz v1, :cond_17b

    invoke-direct {p0}, Lcom/samsung/android/settings/extended/kernel/KernelModel;->kernelJobQueued()Z

    move-result v1

    if-eqz v1, :cond_19

    goto/16 :goto_17b

    .line 1011
    :cond_19
    iget-object v1, p0, Lcom/samsung/android/settings/extended/kernel/KernelModel;->mEntries:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1f
    :goto_1f
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const-string v3, ".zip"

    const-string v4, "kernel-"

    const-string v5, "deleted "

    if-eqz v2, :cond_6e

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;

    .line 1012
    iget-boolean v6, v2, Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;->isDefault:Z

    if-eqz v6, :cond_36

    goto :goto_1f

    .line 1013
    :cond_36
    new-instance v6, Ljava/io/File;

    iget-object v7, p0, Lcom/samsung/android/settings/extended/kernel/KernelModel;->mOtaDir:Ljava/io/File;

    iget-object v2, v2, Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;->id:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v6, v7, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1014
    invoke-virtual {v6}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_1f

    invoke-virtual {v6}, Ljava/io/File;->delete()Z

    move-result v2

    if-eqz v2, :cond_1f

    invoke-virtual {v6}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1f

    .line 1016
    :cond_6e
    iget-object v1, p0, Lcom/samsung/android/settings/extended/kernel/KernelModel;->mOtaDir:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->list()[Ljava/lang/String;

    move-result-object v1

    .line 1017
    const-string v2, ".zip.part"

    const/4 v6, 0x0

    if-eqz v1, :cond_aa

    .line 1018
    array-length v7, v1

    move v8, v6

    :goto_7b
    if-ge v8, v7, :cond_aa

    aget-object v9, v1, v8

    .line 1019
    invoke-virtual {v9, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_a7

    invoke-virtual {v9, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_a7

    new-instance v10, Ljava/io/File;

    iget-object v11, p0, Lcom/samsung/android/settings/extended/kernel/KernelModel;->mOtaDir:Ljava/io/File;

    invoke-direct {v10, v11, v9}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v10}, Ljava/io/File;->delete()Z

    move-result v10

    if-eqz v10, :cond_a7

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-interface {v0, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_a7
    add-int/lit8 v8, v8, 0x1

    goto :goto_7b

    .line 1024
    :cond_aa
    iget-object v1, p0, Lcom/samsung/android/settings/extended/kernel/KernelModel;->mCacheDir:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->list()[Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_fc

    .line 1026
    array-length v4, v1

    move v7, v6

    :goto_b4
    if-ge v7, v4, :cond_fc

    aget-object v8, v1, v7

    .line 1027
    const-string v9, "k4-kernel-"

    invoke-virtual {v8, v9}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_ce

    invoke-virtual {v8, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v9

    if-nez v9, :cond_cc

    invoke-virtual {v8, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_ce

    :cond_cc
    const/4 v9, 0x1

    goto :goto_cf

    :cond_ce
    move v9, v6

    .line 1028
    :goto_cf
    new-instance v10, Ljava/io/File;

    iget-object v11, p0, Lcom/samsung/android/settings/extended/kernel/KernelModel;->mCacheDir:Ljava/io/File;

    invoke-direct {v10, v11, v8}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1029
    const-string v11, "k4-kernel-script.stage"

    invoke-virtual {v8, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v9, :cond_e0

    if-eqz v8, :cond_f9

    .line 1030
    :cond_e0
    invoke-virtual {v10}, Ljava/io/File;->delete()Z

    move-result v8

    if-eqz v8, :cond_f9

    invoke-virtual {v10}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v8

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-interface {v0, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_f9
    add-int/lit8 v7, v7, 0x1

    goto :goto_b4

    .line 1033
    :cond_fc
    invoke-virtual {p0}, Lcom/samsung/android/settings/extended/kernel/KernelModel;->defaultEntry()Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;

    move-result-object v1

    .line 1034
    iget-object v2, v1, Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;->id:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/samsung/android/settings/extended/kernel/KernelModel;->runningId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    .line 1035
    invoke-virtual {p0}, Lcom/samsung/android/settings/extended/kernel/KernelModel;->restoreFresh()Z

    move-result v3

    if-nez v3, :cond_17b

    .line 1036
    invoke-virtual {p0}, Lcom/samsung/android/settings/extended/kernel/KernelModel;->restoreZip()Ljava/io/File;

    move-result-object v6

    if-eqz v2, :cond_138

    .line 1038
    invoke-virtual {v6}, Ljava/io/File;->exists()Z

    move-result p0

    if-eqz p0, :cond_17b

    invoke-virtual {v6}, Ljava/io/File;->delete()Z

    move-result p0

    if-eqz p0, :cond_17b

    invoke-virtual {v6}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "deleted stale "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object v0

    .line 1040
    :cond_138
    new-instance v4, Lcom/samsung/android/settings/extended/kernel/KernelModel$Copy;

    invoke-virtual {p0, v1}, Lcom/samsung/android/settings/extended/kernel/KernelModel;->systemPackage(Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;)Ljava/io/File;

    move-result-object v5

    iget-wide v7, v1, Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;->size:J

    iget-object v9, v1, Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;->sha256:Ljava/lang/String;

    invoke-direct/range {v4 .. v9}, Lcom/samsung/android/settings/extended/kernel/KernelModel$Copy;-><init>(Ljava/io/File;Ljava/io/File;JLjava/lang/String;)V

    invoke-static {v4}, Lcom/samsung/android/settings/extended/kernel/KernelModel;->copyVerified(Lcom/samsung/android/settings/extended/kernel/KernelModel$Copy;)Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_15e

    .line 1041
    invoke-virtual {v6}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "renewed "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_178

    :cond_15e
    invoke-virtual {v6}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "could not renew "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ": "

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :goto_178
    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_17b
    :goto_17b
    return-object v0
.end method

.method private kernelJobQueued()Z
    .registers 7

    .line 796
    invoke-direct {p0}, Lcom/samsung/android/settings/extended/kernel/KernelModel;->recoveryQueue()Ljava/util/List;

    move-result-object v0

    const/4 v1, 0x1

    if-nez v0, :cond_8

    return v1

    .line 798
    :cond_8
    new-instance v2, Ljava/io/File;

    iget-object v3, p0, Lcom/samsung/android/settings/extended/kernel/KernelModel;->mCacheDir:Ljava/io/File;

    const-string v4, "k4-kernel-"

    invoke-direct {v2, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "install "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 799
    new-instance v3, Ljava/io/File;

    iget-object p0, p0, Lcom/samsung/android/settings/extended/kernel/KernelModel;->mOtaDir:Ljava/io/File;

    const-string v5, "kernel-"

    invoke-direct {v3, p0, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 800
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_40
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_59

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 801
    invoke-virtual {v3, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_58

    invoke-virtual {v3, p0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_40

    :cond_58
    return v1

    :cond_59
    const/4 p0, 0x0

    return p0
.end method

.method static synthetic lambda$prepareLocked$0(Lcom/samsung/android/settings/extended/kernel/KernelModel$Progress;[JJJJ)V
    .registers 8

    if-eqz p0, :cond_9

    const/4 p6, 0x0

    .line 708
    aget-wide p6, p1, p6

    add-long/2addr p6, p4

    invoke-interface {p0, p6, p7, p2, p3}, Lcom/samsung/android/settings/extended/kernel/KernelModel$Progress;->progress(JJ)V

    :cond_9
    return-void
.end method

.method static lockNotice(Z)Z
    .registers 1

    const/4 p0, 0x0

    return p0
.end method

.method static ors(Ljava/io/File;Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 823
    const-string v0, "a52s-k612-backup"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_b

    .line 824
    const-string p1, "cmd b=/data/media/0; t=$b/a52s-k612-backup; if [ -d \"$t\" ] && [ ! -L \"$t\" ]; then u=$(stat -c %u \"$b/Download\" 2>/dev/null) || u=1023; case \"$u\" in \'\'|0|*[!0-9]*) u=1023;; esac; for d in \"$t\"/*; do [ -d \"$d\" ] && [ ! -L \"$d\" ] && [ -f \"$d/info.txt\" ] && [ -f \"$d/SHA256SUMS\" ] && [ -f \"$d/boot.img\" ] || continue; chown \"$u:1023\" \"$t\" \"$d\" && chmod 2770 \"$t\" \"$d\"; done; fi; true\n"

    goto :goto_d

    .line 828
    :cond_b
    const-string p1, ""

    .line 833
    :goto_d
    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "set tw_screen_timeout_secs 0\nset tw_no_screen_timeout 1\ncmd printf \'\\001\' | dd of=/dev/block/by-name/param bs=1 count=1 conv=notrunc\ninstall "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "\n"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "reboot\n"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static parse(Ljava/util/List;)Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/util/List<",
            "Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 350
    invoke-static {p0, v0}, Lcom/samsung/android/settings/extended/kernel/KernelModel;->parse(Ljava/util/List;Z)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method private static parse(Ljava/util/List;Z)Ljava/util/List;
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;Z)",
            "Ljava/util/List<",
            "Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;",
            ">;"
        }
    .end annotation

    .line 354
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 355
    new-instance v1, Ljava/util/LinkedHashMap;

    invoke-direct {v1}, Ljava/util/LinkedHashMap;-><init>()V

    .line 357
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v2, 0x0

    :cond_f
    :goto_f
    move-object v3, v2

    :cond_10
    :goto_10
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_99

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 358
    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    .line 359
    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_10

    const-string v5, "#"

    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_2f

    goto :goto_10

    .line 360
    :cond_2f
    const-string v5, "["

    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_70

    const-string v5, "]"

    invoke-virtual {v4, v5}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_70

    .line 361
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v3

    const/4 v5, 0x1

    sub-int/2addr v3, v5

    invoke-virtual {v4, v5, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    .line 362
    sget-object v4, Lcom/samsung/android/settings/extended/kernel/KernelModel;->ID:Ljava/util/regex/Pattern;

    invoke-virtual {v4, v3}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v4

    invoke-virtual {v4}, Ljava/util/regex/Matcher;->matches()Z

    move-result v4

    if-eqz v4, :cond_66

    invoke-interface {v1, v3}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_5c

    goto :goto_66

    .line 367
    :cond_5c
    new-instance v4, Ljava/util/LinkedHashMap;

    invoke-direct {v4}, Ljava/util/LinkedHashMap;-><init>()V

    .line 368
    invoke-interface {v1, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object v3, v4

    goto :goto_10

    .line 364
    :cond_66
    :goto_66
    invoke-interface {v1, v3}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_f

    invoke-interface {v1, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_f

    :cond_70
    const/16 v5, 0x3d

    .line 371
    invoke-virtual {v4, v5}, Ljava/lang/String;->indexOf(I)I

    move-result v5

    if-eqz v3, :cond_10

    if-gtz v5, :cond_7b

    goto :goto_10

    :cond_7b
    const/4 v6, 0x0

    .line 373
    invoke-virtual {v4, v6, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    .line 374
    invoke-interface {v3, v6}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_10

    add-int/lit8 v5, v5, 0x1

    invoke-virtual {v4, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v3, v6, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_10

    .line 376
    :cond_99
    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_a1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_101

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 377
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 378
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map;

    if-nez v1, :cond_bc

    goto :goto_a1

    :cond_bc
    if-eqz p1, :cond_f8

    .line 381
    const-string v3, "5.4"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    const-string v4, "0"

    if-eqz v3, :cond_cb

    const-string v3, "1"

    goto :goto_cc

    :cond_cb
    move-object v3, v4

    :goto_cc
    const-string v5, "default"

    invoke-interface {v1, v5, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 383
    const-string v3, "6.12"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_f3

    const-string v3, "6.12-"

    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_f3

    const-string v3, "package"

    const-string v5, ""

    .line 384
    invoke-interface {v1, v3, v5}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    const-string v5, "kernel-6.12"

    invoke-virtual {v3, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_f8

    .line 385
    :cond_f3
    const-string v3, "enabled"

    invoke-interface {v1, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 388
    :cond_f8
    new-instance v3, Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;

    invoke-direct {v3, v2, v1}, Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;-><init>(Ljava/lang/String;Ljava/util/Map;)V

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_a1

    :cond_101
    return-object v0
.end method

.method private prepareLocked(Ljava/lang/String;ZLcom/samsung/android/settings/extended/kernel/KernelModel$Progress;)Ljava/lang/String;
    .registers 16

    .line 690
    const-string v0, "damaged"

    invoke-virtual {p0, p1}, Lcom/samsung/android/settings/extended/kernel/KernelModel;->choice(Ljava/lang/String;)Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;

    move-result-object p1

    if-eqz p1, :cond_13c

    .line 691
    invoke-virtual {p0}, Lcom/samsung/android/settings/extended/kernel/KernelModel;->defaultEntry()Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;

    move-result-object v1

    if-nez v1, :cond_10

    goto/16 :goto_13c

    .line 692
    :cond_10
    invoke-virtual {p0}, Lcom/samsung/android/settings/extended/kernel/KernelModel;->powerOk()Z

    move-result v1

    const-string v2, "battery"

    if-nez v1, :cond_19

    return-object v2

    .line 693
    :cond_19
    invoke-virtual {p0, p1}, Lcom/samsung/android/settings/extended/kernel/KernelModel;->tetheringBlock(Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/samsung/android/settings/extended/kernel/KernelModel;->mBlockedVersion:Ljava/lang/String;

    if-eqz v1, :cond_2c

    .line 694
    iget-object v3, p0, Lcom/samsung/android/settings/extended/kernel/KernelModel;->mTetheringAccepted:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2c

    const-string p0, "tethering"

    return-object p0

    .line 695
    :cond_2c
    invoke-virtual {p0}, Lcom/samsung/android/settings/extended/kernel/KernelModel;->orsFile()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v1

    sget-object v3, Ljava/nio/file/LinkOption;->NOFOLLOW_LINKS:Ljava/nio/file/LinkOption;

    filled-new-array {v3}, [Ljava/nio/file/LinkOption;

    move-result-object v3

    invoke-static {v1, v3}, Ljava/nio/file/Files;->notExists(Ljava/nio/file/Path;[Ljava/nio/file/LinkOption;)Z

    move-result v1

    const-string v3, "io"

    if-eqz v1, :cond_13b

    new-instance v1, Ljava/io/File;

    iget-object v4, p0, Lcom/samsung/android/settings/extended/kernel/KernelModel;->mCacheDir:Ljava/io/File;

    const-string v5, "command"

    invoke-direct {v1, v4, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 696
    invoke-virtual {v1}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v1

    sget-object v4, Ljava/nio/file/LinkOption;->NOFOLLOW_LINKS:Ljava/nio/file/LinkOption;

    filled-new-array {v4}, [Ljava/nio/file/LinkOption;

    move-result-object v4

    invoke-static {v1, v4}, Ljava/nio/file/Files;->notExists(Ljava/nio/file/Path;[Ljava/nio/file/LinkOption;)Z

    move-result v1

    if-nez v1, :cond_5d

    goto/16 :goto_13b

    .line 697
    :cond_5d
    invoke-virtual {p0, p1, p2}, Lcom/samsung/android/settings/extended/kernel/KernelModel;->plan(Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;Z)Lcom/samsung/android/settings/extended/kernel/KernelModel$Plan;

    move-result-object p2

    .line 698
    iget-object v1, p2, Lcom/samsung/android/settings/extended/kernel/KernelModel$Plan;->shortOf:Lcom/samsung/android/settings/extended/kernel/KernelModel$Short;

    if-eqz v1, :cond_6c

    .line 699
    iget-object p1, p2, Lcom/samsung/android/settings/extended/kernel/KernelModel$Plan;->shortOf:Lcom/samsung/android/settings/extended/kernel/KernelModel$Short;

    iput-object p1, p0, Lcom/samsung/android/settings/extended/kernel/KernelModel;->mShort:Lcom/samsung/android/settings/extended/kernel/KernelModel$Short;

    .line 700
    const-string p0, "space"

    return-object p0

    .line 702
    :cond_6c
    iget-object v1, p2, Lcom/samsung/android/settings/extended/kernel/KernelModel$Plan;->copies:Ljava/util/List;

    .line 704
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    const-wide/16 v5, 0x0

    move-wide v7, v5

    :goto_75
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_85

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/samsung/android/settings/extended/kernel/KernelModel$Copy;

    iget-wide v9, v9, Lcom/samsung/android/settings/extended/kernel/KernelModel$Copy;->size:J

    add-long/2addr v7, v9

    goto :goto_75

    :cond_85
    const-wide/16 v9, 0x2

    mul-long/2addr v7, v9

    const/4 v4, 0x1

    .line 706
    new-array v4, v4, [J

    const/4 v9, 0x0

    aput-wide v5, v4, v9

    .line 707
    new-instance v5, Lcom/samsung/android/settings/extended/kernel/KernelModel$$ExternalSyntheticLambda0;

    invoke-direct {v5, p3, v4, v7, v8}, Lcom/samsung/android/settings/extended/kernel/KernelModel$$ExternalSyntheticLambda0;-><init>(Lcom/samsung/android/settings/extended/kernel/KernelModel$Progress;[JJ)V

    .line 710
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p3

    :goto_97
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_10f

    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/samsung/android/settings/extended/kernel/KernelModel$Copy;

    .line 712
    :try_start_a3
    iget-object v6, v1, Lcom/samsung/android/settings/extended/kernel/KernelModel$Copy;->src:Ljava/io/File;

    invoke-virtual {v6}, Ljava/io/File;->length()J

    move-result-wide v6

    iget-wide v10, v1, Lcom/samsung/android/settings/extended/kernel/KernelModel$Copy;->size:J

    cmp-long v6, v6, v10

    if-nez v6, :cond_10e

    iget-object v6, v1, Lcom/samsung/android/settings/extended/kernel/KernelModel$Copy;->sha256:Ljava/lang/String;

    iget-object v7, v1, Lcom/samsung/android/settings/extended/kernel/KernelModel$Copy;->src:Ljava/io/File;

    invoke-static {v7, v5}, Lcom/samsung/android/settings/extended/kernel/KernelModel;->sha256(Ljava/io/File;Lcom/samsung/android/settings/extended/kernel/KernelModel$Progress;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6
    :try_end_bb
    .catch Ljava/io/IOException; {:try_start_a3 .. :try_end_bb} :catch_10e

    if-nez v6, :cond_be

    goto :goto_10e

    .line 716
    :cond_be
    aget-wide v6, v4, v9

    iget-wide v10, v1, Lcom/samsung/android/settings/extended/kernel/KernelModel$Copy;->size:J

    add-long/2addr v6, v10

    aput-wide v6, v4, v9

    .line 717
    new-instance v6, Ljava/io/File;

    iget-object v7, v1, Lcom/samsung/android/settings/extended/kernel/KernelModel$Copy;->dst:Ljava/io/File;

    invoke-virtual {v7}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v7

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, ".part"

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-direct {v6, v7}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 719
    :try_start_e1
    iget-object v7, v1, Lcom/samsung/android/settings/extended/kernel/KernelModel$Copy;->src:Ljava/io/File;

    invoke-static {v7, v6}, Lcom/samsung/android/settings/extended/kernel/KernelModel;->copy(Ljava/io/File;Ljava/io/File;)V

    .line 720
    iget-object v7, v1, Lcom/samsung/android/settings/extended/kernel/KernelModel$Copy;->sha256:Ljava/lang/String;

    invoke-static {v6, v5}, Lcom/samsung/android/settings/extended/kernel/KernelModel;->sha256(Ljava/io/File;Lcom/samsung/android/settings/extended/kernel/KernelModel$Progress;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_f6

    .line 721
    invoke-virtual {v6}, Ljava/io/File;->delete()Z

    return-object v3

    .line 724
    :cond_f6
    iget-object v7, v1, Lcom/samsung/android/settings/extended/kernel/KernelModel$Copy;->dst:Ljava/io/File;

    invoke-virtual {v6, v7}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v7

    if-nez v7, :cond_102

    .line 725
    invoke-virtual {v6}, Ljava/io/File;->delete()Z
    :try_end_101
    .catch Ljava/io/IOException; {:try_start_e1 .. :try_end_101} :catch_10a

    return-object v3

    .line 732
    :cond_102
    aget-wide v6, v4, v9

    iget-wide v10, v1, Lcom/samsung/android/settings/extended/kernel/KernelModel$Copy;->size:J

    add-long/2addr v6, v10

    aput-wide v6, v4, v9

    goto :goto_97

    .line 729
    :catch_10a
    invoke-virtual {v6}, Ljava/io/File;->delete()Z

    return-object v3

    :catch_10e
    :cond_10e
    :goto_10e
    return-object v0

    .line 734
    :cond_10f
    iget-object p3, p2, Lcom/samsung/android/settings/extended/kernel/KernelModel$Plan;->zip:Ljava/io/File;

    invoke-virtual {p3}, Ljava/io/File;->isFile()Z

    move-result p3

    if-nez p3, :cond_11c

    invoke-direct {p0, p2, v3}, Lcom/samsung/android/settings/extended/kernel/KernelModel;->unstage(Lcom/samsung/android/settings/extended/kernel/KernelModel$Plan;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 736
    :cond_11c
    invoke-virtual {p0}, Lcom/samsung/android/settings/extended/kernel/KernelModel;->powerOk()Z

    move-result p3

    if-nez p3, :cond_127

    invoke-direct {p0, p2, v2}, Lcom/samsung/android/settings/extended/kernel/KernelModel;->unstage(Lcom/samsung/android/settings/extended/kernel/KernelModel$Plan;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 737
    :cond_127
    sget-object p3, Lcom/samsung/android/settings/extended/kernel/KernelModel;->PUBLICATION:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p3}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    .line 739
    :try_start_12c
    invoke-direct {p0, p2, p1}, Lcom/samsung/android/settings/extended/kernel/KernelModel;->publish(Lcom/samsung/android/settings/extended/kernel/KernelModel$Plan;Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;)Ljava/lang/String;

    move-result-object p0
    :try_end_130
    .catchall {:try_start_12c .. :try_end_130} :catchall_134

    .line 741
    invoke-virtual {p3}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    return-object p0

    :catchall_134
    move-exception p0

    sget-object p1, Lcom/samsung/android/settings/extended/kernel/KernelModel;->PUBLICATION:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 742
    throw p0

    :cond_13b
    :goto_13b
    return-object v3

    .line 691
    :cond_13c
    :goto_13c
    const-string p0, "unknown"

    return-object p0
.end method

.method private publish(Lcom/samsung/android/settings/extended/kernel/KernelModel$Plan;Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;)Ljava/lang/String;
    .registers 11

    .line 746
    invoke-virtual {p0}, Lcom/samsung/android/settings/extended/kernel/KernelModel;->readState()Ljava/util/Map;

    move-result-object v0

    .line 747
    const-string v1, "pending"

    iget-object v2, p2, Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;->id:Ljava/lang/String;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 748
    const-string v1, "boot"

    iget-object v2, p0, Lcom/samsung/android/settings/extended/kernel/KernelModel;->mBootId:Ljava/lang/String;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 749
    const-string v1, "from"

    iget-object v2, p0, Lcom/samsung/android/settings/extended/kernel/KernelModel;->mRelease:Ljava/lang/String;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 750
    sget-object v1, Lcom/samsung/android/settings/extended/kernel/KernelModel;->KEEP_KEYS:[Ljava/lang/String;

    array-length v2, v1

    const/4 v3, 0x0

    :goto_1d
    if-ge v3, v2, :cond_27

    aget-object v4, v1, v3

    invoke-interface {v0, v4}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v3, v3, 0x1

    goto :goto_1d

    .line 751
    :cond_27
    invoke-virtual {p0, v0}, Lcom/samsung/android/settings/extended/kernel/KernelModel;->writeState(Ljava/util/Map;)Z

    move-result v0

    const-string v1, "io"

    if-nez v0, :cond_34

    invoke-direct {p0, p1, v1}, Lcom/samsung/android/settings/extended/kernel/KernelModel;->unstage(Lcom/samsung/android/settings/extended/kernel/KernelModel$Plan;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 752
    :cond_34
    iget-object v0, p1, Lcom/samsung/android/settings/extended/kernel/KernelModel$Plan;->zip:Ljava/io/File;

    iget-object p2, p2, Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;->backups:Ljava/lang/String;

    invoke-static {v0, p2}, Lcom/samsung/android/settings/extended/kernel/KernelModel;->ors(Ljava/io/File;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 753
    invoke-virtual {p0}, Lcom/samsung/android/settings/extended/kernel/KernelModel;->orsFile()Ljava/io/File;

    move-result-object v0

    invoke-static {v0, p2}, Lcom/samsung/android/settings/extended/kernel/KernelModel;->writeOrs(Ljava/io/File;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_6e

    .line 754
    invoke-virtual {p0}, Lcom/samsung/android/settings/extended/kernel/KernelModel;->cancelPending()V

    .line 756
    iget-object p2, p0, Lcom/samsung/android/settings/extended/kernel/KernelModel;->mCacheDir:Ljava/io/File;

    invoke-direct {p0, p2}, Lcom/samsung/android/settings/extended/kernel/KernelModel;->usable(Ljava/io/File;)J

    move-result-wide v4

    const-wide/32 v2, 0x100000

    cmp-long p2, v4, v2

    if-gez p2, :cond_69

    .line 758
    new-instance v2, Lcom/samsung/android/settings/extended/kernel/KernelModel$Short;

    const-string v3, "/cache"

    const-wide/32 v6, 0x100000

    invoke-direct/range {v2 .. v7}, Lcom/samsung/android/settings/extended/kernel/KernelModel$Short;-><init>(Ljava/lang/String;JJ)V

    iput-object v2, p0, Lcom/samsung/android/settings/extended/kernel/KernelModel;->mShort:Lcom/samsung/android/settings/extended/kernel/KernelModel$Short;

    .line 759
    const-string p2, "space"

    invoke-direct {p0, p1, p2}, Lcom/samsung/android/settings/extended/kernel/KernelModel;->unstage(Lcom/samsung/android/settings/extended/kernel/KernelModel$Plan;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 761
    :cond_69
    invoke-direct {p0, p1, v1}, Lcom/samsung/android/settings/extended/kernel/KernelModel;->unstage(Lcom/samsung/android/settings/extended/kernel/KernelModel$Plan;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 763
    :cond_6e
    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p2, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p2

    iput-object p2, p0, Lcom/samsung/android/settings/extended/kernel/KernelModel;->mPreparedScript:[B

    const/4 p2, 0x0

    .line 765
    :try_start_77
    invoke-virtual {p0}, Lcom/samsung/android/settings/extended/kernel/KernelModel;->orsFile()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v0

    const-class v1, Ljava/nio/file/attribute/BasicFileAttributes;

    sget-object v2, Ljava/nio/file/LinkOption;->NOFOLLOW_LINKS:Ljava/nio/file/LinkOption;

    filled-new-array {v2}, [Ljava/nio/file/LinkOption;

    move-result-object v2

    invoke-static {v0, v1, v2}, Ljava/nio/file/Files;->readAttributes(Ljava/nio/file/Path;Ljava/lang/Class;[Ljava/nio/file/LinkOption;)Ljava/nio/file/attribute/BasicFileAttributes;

    move-result-object v0

    .line 766
    invoke-interface {v0}, Ljava/nio/file/attribute/BasicFileAttributes;->fileKey()Ljava/lang/Object;

    move-result-object v0

    iput-object v0, p0, Lcom/samsung/android/settings/extended/kernel/KernelModel;->mPreparedFileKey:Ljava/lang/Object;
    :try_end_91
    .catch Ljava/io/IOException; {:try_start_77 .. :try_end_91} :catch_92

    goto :goto_94

    .line 767
    :catch_92
    iput-object p2, p0, Lcom/samsung/android/settings/extended/kernel/KernelModel;->mPreparedFileKey:Ljava/lang/Object;

    .line 768
    :goto_94
    iput-object p1, p0, Lcom/samsung/android/settings/extended/kernel/KernelModel;->mPlan:Lcom/samsung/android/settings/extended/kernel/KernelModel$Plan;

    return-object p2
.end method

.method static readLines(Ljava/io/File;)Ljava/util/List;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1123
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1124
    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v1

    if-nez v1, :cond_c

    goto :goto_3d

    .line 1125
    :cond_c
    :try_start_c
    new-instance v1, Ljava/io/BufferedReader;

    new-instance v2, Ljava/io/InputStreamReader;

    new-instance v3, Ljava/io/FileInputStream;

    invoke-direct {v3, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    sget-object p0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v2, v3, p0}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    invoke-direct {v1, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_1d
    .catch Ljava/io/IOException; {:try_start_c .. :try_end_1d} :catch_3d

    .line 1127
    :goto_1d
    :try_start_1d
    invoke-virtual {v1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_2f

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    const/16 v3, 0x400

    if-ge v2, v3, :cond_2f

    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_2e
    .catchall {:try_start_1d .. :try_end_2e} :catchall_33

    goto :goto_1d

    .line 1128
    :cond_2f
    :try_start_2f
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_32
    .catch Ljava/io/IOException; {:try_start_2f .. :try_end_32} :catch_3d

    return-object v0

    :catchall_33
    move-exception p0

    .line 1125
    :try_start_34
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_37
    .catchall {:try_start_34 .. :try_end_37} :catchall_38

    goto :goto_3c

    :catchall_38
    move-exception v1

    :try_start_39
    invoke-virtual {p0, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_3c
    throw p0
    :try_end_3d
    .catch Ljava/io/IOException; {:try_start_39 .. :try_end_3d} :catch_3d

    :catch_3d
    :goto_3d
    return-object v0
.end method

.method private readStatus()Lcom/samsung/android/settings/extended/kernel/KernelModel$Status;
    .registers 15

    .line 920
    invoke-virtual {p0}, Lcom/samsung/android/settings/extended/kernel/KernelModel;->readState()Ljava/util/Map;

    move-result-object v0

    .line 921
    const-string v1, "pending"

    const-string v2, ""

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 922
    invoke-virtual {p0}, Lcom/samsung/android/settings/extended/kernel/KernelModel;->runningId()Ljava/lang/String;

    move-result-object v4

    .line 923
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    const-string v6, "done"

    const-string v7, "resultId"

    const-string v8, "result"

    const/4 v9, 0x0

    const-string v10, "failed"

    const-string v11, "selected"

    if-nez v5, :cond_84

    .line 924
    const-string v5, "boot"

    invoke-interface {v0, v5, v2}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/String;

    .line 926
    iget-object v13, p0, Lcom/samsung/android/settings/extended/kernel/KernelModel;->mBootId:Ljava/lang/String;

    invoke-virtual {v13}, Ljava/lang/String;->isEmpty()Z

    move-result v13

    if-nez v13, :cond_48

    invoke-virtual {v12}, Ljava/lang/String;->isEmpty()Z

    move-result v13

    if-eqz v13, :cond_3a

    goto :goto_48

    .line 928
    :cond_3a
    iget-object v13, p0, Lcom/samsung/android/settings/extended/kernel/KernelModel;->mBootId:Ljava/lang/String;

    invoke-virtual {v13, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_54

    new-instance p0, Lcom/samsung/android/settings/extended/kernel/KernelModel$Status;

    invoke-direct {p0, v9, v2}, Lcom/samsung/android/settings/extended/kernel/KernelModel$Status;-><init>(ILjava/lang/String;)V

    return-object p0

    .line 927
    :cond_48
    :goto_48
    invoke-direct {p0, v3}, Lcom/samsung/android/settings/extended/kernel/KernelModel;->switchQueued(Ljava/lang/String;)Z

    move-result v12

    if-eqz v12, :cond_54

    new-instance p0, Lcom/samsung/android/settings/extended/kernel/KernelModel$Status;

    invoke-direct {p0, v9, v2}, Lcom/samsung/android/settings/extended/kernel/KernelModel$Status;-><init>(ILjava/lang/String;)V

    return-object p0

    .line 929
    :cond_54
    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    .line 930
    invoke-interface {v0, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 931
    invoke-interface {v0, v5}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 932
    const-string v1, "from"

    invoke-interface {v0, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    if-eqz v12, :cond_67

    move-object v1, v6

    goto :goto_68

    :cond_67
    move-object v1, v10

    .line 933
    :goto_68
    invoke-interface {v0, v8, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 934
    invoke-interface {v0, v7, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    if-eqz v12, :cond_74

    .line 936
    invoke-interface {v0, v11, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_81

    .line 937
    :cond_74
    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_7e

    .line 938
    invoke-interface {v0, v11, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_81

    .line 940
    :cond_7e
    invoke-interface {v0, v11}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 942
    :goto_81
    invoke-virtual {p0, v0}, Lcom/samsung/android/settings/extended/kernel/KernelModel;->writeState(Ljava/util/Map;)Z

    .line 944
    :cond_84
    invoke-interface {v0, v8, v2}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 945
    invoke-interface {v0, v7, v2}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 946
    invoke-virtual {v6, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_9d

    new-instance p0, Lcom/samsung/android/settings/extended/kernel/KernelModel$Status;

    const/4 v0, 0x1

    invoke-direct {p0, v0, v3}, Lcom/samsung/android/settings/extended/kernel/KernelModel$Status;-><init>(ILjava/lang/String;)V

    return-object p0

    .line 947
    :cond_9d
    invoke-virtual {v10, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_aa

    new-instance p0, Lcom/samsung/android/settings/extended/kernel/KernelModel$Status;

    const/4 v0, 0x2

    invoke-direct {p0, v0, v3}, Lcom/samsung/android/settings/extended/kernel/KernelModel$Status;-><init>(ILjava/lang/String;)V

    return-object p0

    .line 948
    :cond_aa
    invoke-virtual {p0}, Lcom/samsung/android/settings/extended/kernel/KernelModel;->defaultEntry()Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;

    move-result-object p0

    .line 949
    invoke-interface {v0, v11, v2}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    if-eqz p0, :cond_115

    .line 950
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_115

    iget-object v3, p0, Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;->id:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_115

    iget-object p0, p0, Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;->id:Ljava/lang/String;

    invoke-virtual {p0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_115

    .line 951
    const-string p0, "keepResult"

    invoke-interface {v0, p0, v2}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    .line 952
    const-string v3, "keep"

    invoke-interface {v0, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_10e

    invoke-virtual {v10, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    const-string v4, "running"

    if-nez v3, :cond_ee

    invoke-virtual {v4, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_10e

    .line 953
    :cond_ee
    invoke-virtual {v4, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_f7

    const-string p0, "interrupted"

    goto :goto_ff

    :cond_f7
    const-string p0, "keepWhy"

    invoke-interface {v0, p0, v2}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    .line 954
    :goto_ff
    new-instance v3, Lcom/samsung/android/settings/extended/kernel/KernelModel$Status;

    const-string v4, "keepRom"

    invoke-interface {v0, v4, v2}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const/4 v2, 0x4

    invoke-direct {v3, v2, v1, p0, v0}, Lcom/samsung/android/settings/extended/kernel/KernelModel$Status;-><init>(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object v3

    .line 956
    :cond_10e
    new-instance p0, Lcom/samsung/android/settings/extended/kernel/KernelModel$Status;

    const/4 v0, 0x3

    invoke-direct {p0, v0, v1}, Lcom/samsung/android/settings/extended/kernel/KernelModel$Status;-><init>(ILjava/lang/String;)V

    return-object p0

    .line 958
    :cond_115
    new-instance p0, Lcom/samsung/android/settings/extended/kernel/KernelModel$Status;

    invoke-direct {p0, v9, v2}, Lcom/samsung/android/settings/extended/kernel/KernelModel$Status;-><init>(ILjava/lang/String;)V

    return-object p0
.end method

.method static recoveryArguments(Ljava/io/File;Z)Ljava/lang/String;
    .registers 3

    if-eqz p1, :cond_5

    .line 649
    const-string p1, "--update_package=@/cache/recovery/k4-kernel-switch\n"

    goto :goto_7

    :cond_5
    const-string p1, ""

    .line 650
    :goto_7
    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "--update_pa="

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "\n"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private recoveryQueue()Ljava/util/List;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 774
    invoke-virtual {p0}, Lcom/samsung/android/settings/extended/kernel/KernelModel;->orsFile()Ljava/io/File;

    move-result-object p0

    .line 775
    invoke-virtual {p0}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v0

    sget-object v1, Ljava/nio/file/LinkOption;->NOFOLLOW_LINKS:Ljava/nio/file/LinkOption;

    filled-new-array {v1}, [Ljava/nio/file/LinkOption;

    move-result-object v1

    invoke-static {v0, v1}, Ljava/nio/file/Files;->notExists(Ljava/nio/file/Path;[Ljava/nio/file/LinkOption;)Z

    move-result v0

    if-eqz v0, :cond_17

    sget-object p0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    return-object p0

    .line 776
    :cond_17
    invoke-virtual {p0}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v0

    sget-object v1, Ljava/nio/file/LinkOption;->NOFOLLOW_LINKS:Ljava/nio/file/LinkOption;

    filled-new-array {v1}, [Ljava/nio/file/LinkOption;

    move-result-object v1

    invoke-static {v0, v1}, Ljava/nio/file/Files;->isRegularFile(Ljava/nio/file/Path;[Ljava/nio/file/LinkOption;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_29

    return-object v1

    .line 778
    :cond_29
    :try_start_29
    invoke-virtual {p0}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v0

    invoke-static {v0}, Ljava/nio/file/Files;->size(Ljava/nio/file/Path;)J

    move-result-wide v2

    const-wide/32 v4, 0x100000

    cmp-long v0, v2, v4

    if-lez v0, :cond_39

    return-object v1

    .line 779
    :cond_39
    invoke-virtual {p0}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object p0

    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-static {p0, v0}, Ljava/nio/file/Files;->readAllLines(Ljava/nio/file/Path;Ljava/nio/charset/Charset;)Ljava/util/List;

    move-result-object p0
    :try_end_43
    .catch Ljava/io/IOException; {:try_start_29 .. :try_end_43} :catch_44

    return-object p0

    :catch_44
    return-object v1
.end method

.method static sha256(Ljava/io/File;Lcom/samsung/android/settings/extended/kernel/KernelModel$Progress;)Ljava/lang/String;
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1096
    :try_start_0
    const-string v0, "SHA-256"

    invoke-static {v0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v0
    :try_end_6
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_0 .. :try_end_6} :catch_5b

    .line 1100
    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v1

    .line 1101
    new-instance v3, Ljava/io/FileInputStream;

    invoke-direct {v3, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    const/high16 p0, 0x100000

    .line 1102
    :try_start_11
    new-array p0, p0, [B

    const-wide/16 v4, 0x0

    .line 1103
    :cond_15
    :goto_15
    invoke-virtual {v3, p0}, Ljava/io/InputStream;->read([B)I

    move-result v6

    const/4 v7, 0x0

    if-lez v6, :cond_27

    .line 1104
    invoke-virtual {v0, p0, v7, v6}, Ljava/security/MessageDigest;->update([BII)V

    int-to-long v6, v6

    add-long/2addr v4, v6

    if-eqz p1, :cond_15

    .line 1106
    invoke-interface {p1, v4, v5, v1, v2}, Lcom/samsung/android/settings/extended/kernel/KernelModel$Progress;->progress(JJ)V
    :try_end_26
    .catchall {:try_start_11 .. :try_end_26} :catchall_51

    goto :goto_15

    .line 1108
    :cond_27
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V

    .line 1109
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    .line 1110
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

    .line 1111
    :cond_4c
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :catchall_51
    move-exception p0

    .line 1101
    :try_start_52
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_55
    .catchall {:try_start_52 .. :try_end_55} :catchall_56

    goto :goto_5a

    :catchall_56
    move-exception p1

    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_5a
    throw p0

    :catch_5b
    move-exception p0

    .line 1098
    new-instance p1, Ljava/io/IOException;

    invoke-direct {p1, p0}, Ljava/io/IOException;-><init>(Ljava/lang/Throwable;)V

    throw p1
.end method

.method private switchQueued(Ljava/lang/String;)Z
    .registers 7

    .line 787
    invoke-virtual {p0, p1}, Lcom/samsung/android/settings/extended/kernel/KernelModel;->entry(Ljava/lang/String;)Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;

    move-result-object p1

    const/4 v0, 0x0

    if-nez p1, :cond_8

    return v0

    .line 789
    :cond_8
    invoke-direct {p0}, Lcom/samsung/android/settings/extended/kernel/KernelModel;->recoveryQueue()Ljava/util/List;

    move-result-object v1

    if-eqz v1, :cond_46

    .line 790
    invoke-virtual {p0, p1}, Lcom/samsung/android/settings/extended/kernel/KernelModel;->stagedZip(Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;)Ljava/io/File;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "install "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_46

    .line 791
    invoke-virtual {p0, p1}, Lcom/samsung/android/settings/extended/kernel/KernelModel;->installZip(Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;)Ljava/io/File;

    move-result-object p0

    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-interface {v1, p0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_45

    goto :goto_46

    :cond_45
    return v0

    :cond_46
    :goto_46
    const/4 p0, 0x1

    return p0
.end method

.method static tetheringKnown(JLjava/util/List;)Z
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)Z"
        }
    .end annotation

    .line 536
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Tethering "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0, p1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p0, " ("

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 537
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_17
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_2b

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    invoke-virtual {p2, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_17

    const/4 p0, 0x1

    return p0

    :cond_2b
    const/4 p0, 0x0

    return p0
.end method

.method private tieWinner(Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;)Z
    .registers 3

    .line 456
    iget-boolean v0, p1, Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;->preferred:Z

    if-eqz v0, :cond_12

    iget-boolean v0, p1, Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;->enabled:Z

    if-eqz v0, :cond_12

    iget-object p1, p1, Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;->markerKey:Ljava/lang/String;

    invoke-direct {p0, p1}, Lcom/samsung/android/settings/extended/kernel/KernelModel;->unset(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_12

    const/4 p0, 0x1

    return p0

    :cond_12
    const/4 p0, 0x0

    return p0
.end method

.method private unset(Ljava/lang/String;)Z
    .registers 2

    .line 450
    iget-object p0, p0, Lcom/samsung/android/settings/extended/kernel/KernelModel;->mEnv:Lcom/samsung/android/settings/extended/kernel/KernelModel$Env;

    if-eqz p0, :cond_c

    if-nez p1, :cond_7

    goto :goto_c

    :cond_7
    invoke-interface {p0, p1}, Lcom/samsung/android/settings/extended/kernel/KernelModel$Env;->prop(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto :goto_d

    :cond_c
    :goto_c
    const/4 p0, 0x0

    :goto_d
    if-eqz p0, :cond_18

    .line 451
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_16

    goto :goto_18

    :cond_16
    const/4 p0, 0x0

    return p0

    :cond_18
    :goto_18
    const/4 p0, 0x1

    return p0
.end method

.method private unstage(Lcom/samsung/android/settings/extended/kernel/KernelModel$Plan;Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 808
    iget-boolean p0, p1, Lcom/samsung/android/settings/extended/kernel/KernelModel$Plan;->zipInCache:Z

    if-eqz p0, :cond_2c

    iget-object p0, p1, Lcom/samsung/android/settings/extended/kernel/KernelModel$Plan;->zip:Ljava/io/File;

    if-eqz p0, :cond_2c

    .line 809
    iget-object p0, p1, Lcom/samsung/android/settings/extended/kernel/KernelModel$Plan;->zip:Ljava/io/File;

    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    .line 810
    new-instance p0, Ljava/io/File;

    iget-object p1, p1, Lcom/samsung/android/settings/extended/kernel/KernelModel$Plan;->zip:Ljava/io/File;

    invoke-virtual {p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ".part"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    :cond_2c
    return-object p2
.end method

.method private usable(Ljava/io/File;)J
    .registers 2

    .line 571
    iget-object p0, p0, Lcom/samsung/android/settings/extended/kernel/KernelModel;->mEnv:Lcom/samsung/android/settings/extended/kernel/KernelModel$Env;

    if-nez p0, :cond_9

    invoke-virtual {p1}, Ljava/io/File;->getUsableSpace()J

    move-result-wide p0

    return-wide p0

    :cond_9
    invoke-interface {p0, p1}, Lcom/samsung/android/settings/extended/kernel/KernelModel$Env;->usableSpace(Ljava/io/File;)J

    move-result-wide p0

    return-wide p0
.end method

.method static writeOrs(Ljava/io/File;Ljava/lang/String;)Z
    .registers 8

    .line 843
    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    .line 844
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v1

    const-string v2, "k4-kernel-script.stage"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const/4 v1, 0x0

    .line 846
    :try_start_12
    invoke-virtual {v0}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v2

    sget-object v3, Ljava/nio/file/LinkOption;->NOFOLLOW_LINKS:Ljava/nio/file/LinkOption;

    filled-new-array {v3}, [Ljava/nio/file/LinkOption;

    move-result-object v3

    invoke-static {v2, v3}, Ljava/nio/file/Files;->isRegularFile(Ljava/nio/file/Path;[Ljava/nio/file/LinkOption;)Z

    move-result v2

    if-eqz v2, :cond_29

    invoke-virtual {v0}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v2

    invoke-static {v2}, Ljava/nio/file/Files;->delete(Ljava/nio/file/Path;)V

    .line 847
    :cond_29
    invoke-virtual {v0}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v2

    new-array v3, v1, [Ljava/nio/file/attribute/FileAttribute;

    invoke-static {v2, v3}, Ljava/nio/file/Files;->createFile(Ljava/nio/file/Path;[Ljava/nio/file/attribute/FileAttribute;)Ljava/nio/file/Path;

    .line 848
    new-instance v2, Ljava/io/FileOutputStream;

    invoke-direct {v2, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_37
    .catch Ljava/io/IOException; {:try_start_12 .. :try_end_37} :catch_6c

    .line 849
    :try_start_37
    invoke-virtual {v2, p1}, Ljava/io/FileOutputStream;->write([B)V

    .line 850
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->getFD()Ljava/io/FileDescriptor;

    move-result-object v3

    invoke-virtual {v3}, Ljava/io/FileDescriptor;->sync()V
    :try_end_41
    .catchall {:try_start_37 .. :try_end_41} :catchall_62

    .line 851
    :try_start_41
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V

    .line 852
    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v2

    array-length p1, p1

    int-to-long v4, p1

    cmp-long p1, v2, v4

    if-eqz p1, :cond_52

    .line 853
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    return v1

    .line 856
    :cond_52
    invoke-virtual {p0}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object p0

    invoke-virtual {v0}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object p1

    invoke-static {p0, p1}, Ljava/nio/file/Files;->createLink(Ljava/nio/file/Path;Ljava/nio/file/Path;)Ljava/nio/file/Path;

    .line 857
    invoke-virtual {v0}, Ljava/io/File;->delete()Z
    :try_end_60
    .catch Ljava/io/IOException; {:try_start_41 .. :try_end_60} :catch_6c

    const/4 p0, 0x1

    return p0

    :catchall_62
    move-exception p0

    .line 848
    :try_start_63
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V
    :try_end_66
    .catchall {:try_start_63 .. :try_end_66} :catchall_67

    goto :goto_6b

    :catchall_67
    move-exception p1

    :try_start_68
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_6b
    throw p0
    :try_end_6c
    .catch Ljava/io/IOException; {:try_start_68 .. :try_end_6c} :catch_6c

    .line 860
    :catch_6c
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    return v1
.end method


# virtual methods
.method abortPrepared()V
    .registers 10

    .line 876
    sget-object v0, Lcom/samsung/android/settings/extended/kernel/KernelModel;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 877
    :try_start_3
    iget-object v1, p0, Lcom/samsung/android/settings/extended/kernel/KernelModel;->mPlan:Lcom/samsung/android/settings/extended/kernel/KernelModel$Plan;

    if-nez v1, :cond_9

    monitor-exit v0

    return-void

    .line 878
    :cond_9
    invoke-virtual {p0}, Lcom/samsung/android/settings/extended/kernel/KernelModel;->orsFile()Ljava/io/File;

    move-result-object v1

    .line 879
    sget-object v2, Lcom/samsung/android/settings/extended/kernel/KernelModel;->PUBLICATION:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v2}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V
    :try_end_12
    .catchall {:try_start_3 .. :try_end_12} :catchall_a3

    const/4 v3, 0x0

    .line 881
    :try_start_13
    invoke-virtual {v1}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v4

    sget-object v5, Ljava/nio/file/LinkOption;->NOFOLLOW_LINKS:Ljava/nio/file/LinkOption;

    filled-new-array {v5}, [Ljava/nio/file/LinkOption;

    move-result-object v5

    invoke-static {v4, v5}, Ljava/nio/file/Files;->notExists(Ljava/nio/file/Path;[Ljava/nio/file/LinkOption;)Z

    move-result v4

    if-nez v4, :cond_75

    .line 882
    invoke-virtual {v1}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v4

    const-class v5, Ljava/nio/file/attribute/BasicFileAttributes;

    sget-object v6, Ljava/nio/file/LinkOption;->NOFOLLOW_LINKS:Ljava/nio/file/LinkOption;

    filled-new-array {v6}, [Ljava/nio/file/LinkOption;

    move-result-object v6

    invoke-static {v4, v5, v6}, Ljava/nio/file/Files;->readAttributes(Ljava/nio/file/Path;Ljava/lang/Class;[Ljava/nio/file/LinkOption;)Ljava/nio/file/attribute/BasicFileAttributes;

    move-result-object v4

    .line 884
    invoke-interface {v4}, Ljava/nio/file/attribute/BasicFileAttributes;->isRegularFile()Z

    move-result v5

    if-eqz v5, :cond_6a

    iget-object v5, p0, Lcom/samsung/android/settings/extended/kernel/KernelModel;->mPreparedFileKey:Ljava/lang/Object;

    if-eqz v5, :cond_6a

    invoke-interface {v4}, Ljava/nio/file/attribute/BasicFileAttributes;->fileKey()Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_6a

    .line 885
    invoke-interface {v4}, Ljava/nio/file/attribute/BasicFileAttributes;->size()J

    move-result-wide v4

    iget-object v6, p0, Lcom/samsung/android/settings/extended/kernel/KernelModel;->mPreparedScript:[B

    array-length v7, v6

    int-to-long v7, v7

    cmp-long v4, v4, v7

    if-nez v4, :cond_6a

    .line 886
    invoke-virtual {v1}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v4

    invoke-static {v4}, Ljava/nio/file/Files;->readAllBytes(Ljava/nio/file/Path;)[B

    move-result-object v4

    invoke-static {v6, v4}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v4

    if-nez v4, :cond_62

    goto :goto_6a

    .line 887
    :cond_62
    invoke-virtual {v1}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v1

    invoke-static {v1}, Ljava/nio/file/Files;->delete(Ljava/nio/file/Path;)V
    :try_end_69
    .catch Ljava/io/IOException; {:try_start_13 .. :try_end_69} :catch_96
    .catchall {:try_start_13 .. :try_end_69} :catchall_89

    goto :goto_75

    .line 894
    :cond_6a
    :goto_6a
    :try_start_6a
    iput-object v3, p0, Lcom/samsung/android/settings/extended/kernel/KernelModel;->mPreparedFileKey:Ljava/lang/Object;

    .line 895
    iput-object v3, p0, Lcom/samsung/android/settings/extended/kernel/KernelModel;->mPreparedScript:[B

    .line 896
    iput-object v3, p0, Lcom/samsung/android/settings/extended/kernel/KernelModel;->mPlan:Lcom/samsung/android/settings/extended/kernel/KernelModel$Plan;

    .line 897
    invoke-virtual {v2}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    monitor-exit v0
    :try_end_74
    .catchall {:try_start_6a .. :try_end_74} :catchall_a3

    return-void

    .line 889
    :cond_75
    :goto_75
    :try_start_75
    invoke-virtual {p0}, Lcom/samsung/android/settings/extended/kernel/KernelModel;->cancelPending()V

    .line 890
    iget-object v1, p0, Lcom/samsung/android/settings/extended/kernel/KernelModel;->mPlan:Lcom/samsung/android/settings/extended/kernel/KernelModel$Plan;

    const-string v4, "io"

    invoke-direct {p0, v1, v4}, Lcom/samsung/android/settings/extended/kernel/KernelModel;->unstage(Lcom/samsung/android/settings/extended/kernel/KernelModel$Plan;Ljava/lang/String;)Ljava/lang/String;
    :try_end_7f
    .catch Ljava/io/IOException; {:try_start_75 .. :try_end_7f} :catch_96
    .catchall {:try_start_75 .. :try_end_7f} :catchall_89

    .line 894
    :try_start_7f
    iput-object v3, p0, Lcom/samsung/android/settings/extended/kernel/KernelModel;->mPreparedFileKey:Ljava/lang/Object;

    .line 895
    iput-object v3, p0, Lcom/samsung/android/settings/extended/kernel/KernelModel;->mPreparedScript:[B

    .line 896
    iput-object v3, p0, Lcom/samsung/android/settings/extended/kernel/KernelModel;->mPlan:Lcom/samsung/android/settings/extended/kernel/KernelModel$Plan;

    .line 897
    invoke-virtual {v2}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    goto :goto_a1

    :catchall_89
    move-exception v1

    .line 894
    iput-object v3, p0, Lcom/samsung/android/settings/extended/kernel/KernelModel;->mPreparedFileKey:Ljava/lang/Object;

    .line 895
    iput-object v3, p0, Lcom/samsung/android/settings/extended/kernel/KernelModel;->mPreparedScript:[B

    .line 896
    iput-object v3, p0, Lcom/samsung/android/settings/extended/kernel/KernelModel;->mPlan:Lcom/samsung/android/settings/extended/kernel/KernelModel$Plan;

    .line 897
    sget-object p0, Lcom/samsung/android/settings/extended/kernel/KernelModel;->PUBLICATION:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 898
    throw v1

    .line 894
    :catch_96
    iput-object v3, p0, Lcom/samsung/android/settings/extended/kernel/KernelModel;->mPreparedFileKey:Ljava/lang/Object;

    .line 895
    iput-object v3, p0, Lcom/samsung/android/settings/extended/kernel/KernelModel;->mPreparedScript:[B

    .line 896
    iput-object v3, p0, Lcom/samsung/android/settings/extended/kernel/KernelModel;->mPlan:Lcom/samsung/android/settings/extended/kernel/KernelModel$Plan;

    .line 897
    sget-object p0, Lcom/samsung/android/settings/extended/kernel/KernelModel;->PUBLICATION:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 899
    :goto_a1
    monitor-exit v0

    return-void

    :catchall_a3
    move-exception p0

    monitor-exit v0
    :try_end_a5
    .catchall {:try_start_7f .. :try_end_a5} :catchall_a3

    throw p0
.end method

.method acceptTethering(Ljava/lang/String;)V
    .registers 2

    .line 317
    iput-object p1, p0, Lcom/samsung/android/settings/extended/kernel/KernelModel;->mTetheringAccepted:Ljava/lang/String;

    return-void
.end method

.method acknowledge()V
    .registers 6

    .line 963
    invoke-virtual {p0}, Lcom/samsung/android/settings/extended/kernel/KernelModel;->readState()Ljava/util/Map;

    move-result-object v0

    .line 964
    const-string v1, "result"

    invoke-interface {v0, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 965
    const-string v1, "resultId"

    invoke-interface {v0, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 966
    sget-object v1, Lcom/samsung/android/settings/extended/kernel/KernelModel;->KEEP_KEYS:[Ljava/lang/String;

    array-length v2, v1

    const/4 v3, 0x0

    :goto_12
    if-ge v3, v2, :cond_1c

    aget-object v4, v1, v3

    invoke-interface {v0, v4}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v3, v3, 0x1

    goto :goto_12

    .line 967
    :cond_1c
    invoke-virtual {p0}, Lcom/samsung/android/settings/extended/kernel/KernelModel;->runningId()Ljava/lang/String;

    move-result-object v1

    .line 968
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    const-string v3, "selected"

    if-eqz v2, :cond_2c

    .line 969
    invoke-interface {v0, v3}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_2f

    .line 971
    :cond_2c
    invoke-interface {v0, v3, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 973
    :goto_2f
    invoke-virtual {p0, v0}, Lcom/samsung/android/settings/extended/kernel/KernelModel;->writeState(Ljava/util/Map;)Z

    return-void
.end method

.method all()Ljava/util/List;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;",
            ">;"
        }
    .end annotation

    .line 394
    iget-object p0, p0, Lcom/samsung/android/settings/extended/kernel/KernelModel;->mEntries:Ljava/util/List;

    return-object p0
.end method

.method available()Z
    .registers 1

    .line 409
    invoke-virtual {p0}, Lcom/samsung/android/settings/extended/kernel/KernelModel;->defaultEntry()Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;

    move-result-object p0

    if-eqz p0, :cond_8

    const/4 p0, 0x1

    return p0

    :cond_8
    const/4 p0, 0x0

    return p0
.end method

.method cancelPending()V
    .registers 3

    .line 867
    invoke-virtual {p0}, Lcom/samsung/android/settings/extended/kernel/KernelModel;->readState()Ljava/util/Map;

    move-result-object v0

    .line 868
    const-string v1, "pending"

    invoke-interface {v0, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 869
    const-string v1, "boot"

    invoke-interface {v0, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 870
    const-string v1, "from"

    invoke-interface {v0, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 871
    invoke-virtual {p0, v0}, Lcom/samsung/android/settings/extended/kernel/KernelModel;->writeState(Ljava/util/Map;)Z

    return-void
.end method

.method choice(Ljava/lang/String;)Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;
    .registers 4

    .line 420
    invoke-virtual {p0}, Lcom/samsung/android/settings/extended/kernel/KernelModel;->choices()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_8
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1d

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;

    iget-object v1, v0, Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;->id:Ljava/lang/String;

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_8

    return-object v0

    :cond_1d
    const/4 p0, 0x0

    return-object p0
.end method

.method choices()Ljava/util/List;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;",
            ">;"
        }
    .end annotation

    .line 414
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 415
    iget-object p0, p0, Lcom/samsung/android/settings/extended/kernel/KernelModel;->mEntries:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_b
    :goto_b
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1f

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;

    iget-boolean v2, v1, Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;->enabled:Z

    if-eqz v2, :cond_b

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_b

    :cond_1f
    return-object v0
.end method

.method defaultEntry()Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;
    .registers 3

    .line 403
    iget-object p0, p0, Lcom/samsung/android/settings/extended/kernel/KernelModel;->mEntries:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_6
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1b

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;

    iget-boolean v1, v0, Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;->isDefault:Z

    if-eqz v1, :cond_6

    iget-boolean v1, v0, Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;->enabled:Z

    if-eqz v1, :cond_6

    return-object v0

    :cond_1b
    const/4 p0, 0x0

    return-object p0
.end method

.method entry(Ljava/lang/String;)Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;
    .registers 5

    const/4 v0, 0x0

    if-nez p1, :cond_4

    return-object v0

    .line 427
    :cond_4
    iget-object p0, p0, Lcom/samsung/android/settings/extended/kernel/KernelModel;->mEntries:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_a
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1f

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;

    iget-object v2, v1, Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;->id:Ljava/lang/String;

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_a

    return-object v1

    :cond_1f
    return-object v0
.end method

.method housekeeping()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1003
    sget-object v0, Lcom/samsung/android/settings/extended/kernel/KernelModel;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 1004
    :try_start_3
    invoke-direct {p0}, Lcom/samsung/android/settings/extended/kernel/KernelModel;->housekeepingLocked()Ljava/util/List;

    move-result-object p0

    monitor-exit v0

    return-object p0

    :catchall_9
    move-exception p0

    .line 1005
    monitor-exit v0
    :try_end_b
    .catchall {:try_start_3 .. :try_end_b} :catchall_9

    throw p0
.end method

.method installZip(Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;)Ljava/io/File;
    .registers 5

    .line 558
    iget-boolean v0, p1, Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;->isDefault:Z

    if-eqz v0, :cond_9

    invoke-virtual {p0}, Lcom/samsung/android/settings/extended/kernel/KernelModel;->restoreZip()Ljava/io/File;

    move-result-object p0

    return-object p0

    :cond_9
    new-instance v0, Ljava/io/File;

    iget-object p0, p0, Lcom/samsung/android/settings/extended/kernel/KernelModel;->mOtaDir:Ljava/io/File;

    iget-object p1, p1, Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;->id:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "kernel-"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ".zip"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p0, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method keepStatus()Ljava/lang/String;
    .registers 7

    .line 982
    invoke-virtual {p0}, Lcom/samsung/android/settings/extended/kernel/KernelModel;->readState()Ljava/util/Map;

    move-result-object p0

    .line 983
    const-string v0, "keep"

    const-string v1, ""

    invoke-interface {p0, v0, v1}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 984
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_15

    return-object v1

    .line 985
    :cond_15
    const-string v2, "keepResult"

    const-string v3, "?"

    invoke-interface {p0, v2, v3}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 986
    const-string v4, "keepWhy"

    invoke-interface {p0, v4, v1}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 987
    const-string v5, "running"

    invoke-virtual {v5, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_33

    .line 989
    const-string v2, "failed"

    const-string v4, "interrupted"

    .line 991
    :cond_33
    const-string v5, "keepRom"

    invoke-interface {p0, v5, v3}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    .line 992
    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_42

    goto :goto_55

    :cond_42
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, " ("

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ")"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_55
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "ROM update "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ": "

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " "

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method lastBlockedVersion()Ljava/lang/String;
    .registers 1

    .line 311
    iget-object p0, p0, Lcom/samsung/android/settings/extended/kernel/KernelModel;->mBlockedVersion:Ljava/lang/String;

    return-object p0
.end method

.method lastPlan()Lcom/samsung/android/settings/extended/kernel/KernelModel$Plan;
    .registers 1

    .line 628
    iget-object p0, p0, Lcom/samsung/android/settings/extended/kernel/KernelModel;->mPlan:Lcom/samsung/android/settings/extended/kernel/KernelModel$Plan;

    return-object p0
.end method

.method lastShort()Lcom/samsung/android/settings/extended/kernel/KernelModel$Short;
    .registers 1

    .line 623
    iget-object p0, p0, Lcom/samsung/android/settings/extended/kernel/KernelModel;->mShort:Lcom/samsung/android/settings/extended/kernel/KernelModel$Short;

    return-object p0
.end method

.method orsFile()Ljava/io/File;
    .registers 3

    .line 567
    new-instance v0, Ljava/io/File;

    iget-object p0, p0, Lcom/samsung/android/settings/extended/kernel/KernelModel;->mCacheDir:Ljava/io/File;

    const-string v1, "openrecoveryscript"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method pending()Z
    .registers 3

    .line 977
    invoke-virtual {p0}, Lcom/samsung/android/settings/extended/kernel/KernelModel;->readState()Ljava/util/Map;

    move-result-object p0

    const-string v0, "pending"

    const-string v1, ""

    invoke-interface {p0, v0, v1}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method plan(Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;Z)Lcom/samsung/android/settings/extended/kernel/KernelModel$Plan;
    .registers 32

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 584
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 585
    invoke-virtual {v0}, Lcom/samsung/android/settings/extended/kernel/KernelModel;->defaultEntry()Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;

    move-result-object v2

    if-eqz v2, :cond_118

    if-nez v1, :cond_13

    goto/16 :goto_118

    :cond_13
    const/4 v4, 0x0

    if-eqz p2, :cond_23

    .line 587
    iget-object v5, v1, Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;->backups:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_23

    invoke-virtual {v0}, Lcom/samsung/android/settings/extended/kernel/KernelModel;->running()Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;

    move-result-object v5

    goto :goto_24

    :cond_23
    move-object v5, v4

    :goto_24
    const/4 v6, 0x1

    const/4 v7, 0x0

    if-eqz v5, :cond_4e

    .line 588
    iget-object v8, v0, Lcom/samsung/android/settings/extended/kernel/KernelModel;->mRelease:Ljava/lang/String;

    invoke-virtual {v5, v8}, Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;->matches(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_4e

    iget-object v8, v0, Lcom/samsung/android/settings/extended/kernel/KernelModel;->mEnv:Lcom/samsung/android/settings/extended/kernel/KernelModel$Env;

    invoke-virtual {v5, v8}, Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;->markerSet(Lcom/samsung/android/settings/extended/kernel/KernelModel$Env;)Z

    move-result v8

    if-eqz v8, :cond_4e

    const-string v8, "a52s-k612-backup"

    iget-object v9, v5, Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;->backups:Ljava/lang/String;

    .line 589
    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_4e

    iget-object v5, v5, Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;->backups:Ljava/lang/String;

    iget-object v8, v1, Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;->backups:Ljava/lang/String;

    invoke-virtual {v5, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_4e

    move v5, v6

    goto :goto_4f

    :cond_4e
    move v5, v7

    :goto_4f
    const-wide/16 v8, 0x0

    if-eqz p2, :cond_61

    .line 590
    iget-object v10, v1, Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;->backups:Ljava/lang/String;

    invoke-virtual {v10}, Ljava/lang/String;->isEmpty()Z

    move-result v10

    if-nez v10, :cond_61

    if-nez v5, :cond_61

    const-wide/32 v10, 0x5000000

    goto :goto_62

    :cond_61
    move-wide v10, v8

    :goto_62
    const-wide/32 v12, 0x100000

    add-long/2addr v12, v10

    .line 591
    iget-object v5, v0, Lcom/samsung/android/settings/extended/kernel/KernelModel;->mCacheDir:Ljava/io/File;

    invoke-direct {v0, v5}, Lcom/samsung/android/settings/extended/kernel/KernelModel;->usable(Ljava/io/File;)J

    move-result-wide v16

    .line 592
    iget-wide v10, v1, Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;->size:J

    add-long/2addr v10, v12

    cmp-long v5, v16, v10

    if-ltz v5, :cond_74

    goto :goto_75

    :cond_74
    move v6, v7

    :goto_75
    if-eqz v6, :cond_7a

    .line 593
    iget-wide v10, v1, Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;->size:J

    goto :goto_7b

    :cond_7a
    move-wide v10, v8

    :goto_7b
    add-long v18, v12, v10

    .line 595
    invoke-virtual {v0}, Lcom/samsung/android/settings/extended/kernel/KernelModel;->restoreFresh()Z

    move-result v5

    if-nez v5, :cond_9a

    .line 596
    new-instance v10, Lcom/samsung/android/settings/extended/kernel/KernelModel$Copy;

    invoke-virtual {v0, v2}, Lcom/samsung/android/settings/extended/kernel/KernelModel;->systemPackage(Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;)Ljava/io/File;

    move-result-object v11

    invoke-virtual {v0}, Lcom/samsung/android/settings/extended/kernel/KernelModel;->restoreZip()Ljava/io/File;

    move-result-object v12

    iget-wide v13, v2, Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;->size:J

    iget-object v15, v2, Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;->sha256:Ljava/lang/String;

    invoke-direct/range {v10 .. v15}, Lcom/samsung/android/settings/extended/kernel/KernelModel$Copy;-><init>(Ljava/io/File;Ljava/io/File;JLjava/lang/String;)V

    invoke-interface {v3, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 597
    iget-wide v10, v2, Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;->size:J

    goto :goto_9b

    :cond_9a
    move-wide v10, v8

    :goto_9b
    if-eqz v6, :cond_ba

    .line 601
    invoke-virtual/range {p0 .. p1}, Lcom/samsung/android/settings/extended/kernel/KernelModel;->stagedZip(Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;)Ljava/io/File;

    move-result-object v22

    .line 602
    new-instance v20, Lcom/samsung/android/settings/extended/kernel/KernelModel$Copy;

    invoke-virtual/range {p0 .. p1}, Lcom/samsung/android/settings/extended/kernel/KernelModel;->systemPackage(Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;)Ljava/io/File;

    move-result-object v21

    iget-wide v12, v1, Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;->size:J

    iget-object v1, v1, Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;->sha256:Ljava/lang/String;

    move-object/from16 v25, v1

    move-wide/from16 v23, v12

    invoke-direct/range {v20 .. v25}, Lcom/samsung/android/settings/extended/kernel/KernelModel$Copy;-><init>(Ljava/io/File;Ljava/io/File;JLjava/lang/String;)V

    move-object/from16 v1, v20

    invoke-interface {v3, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move-object/from16 v1, v22

    goto :goto_dd

    .line 604
    :cond_ba
    invoke-virtual/range {p0 .. p1}, Lcom/samsung/android/settings/extended/kernel/KernelModel;->installZip(Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;)Ljava/io/File;

    move-result-object v25

    .line 605
    iget-boolean v2, v1, Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;->isDefault:Z

    if-nez v2, :cond_db

    .line 606
    new-instance v23, Lcom/samsung/android/settings/extended/kernel/KernelModel$Copy;

    invoke-virtual/range {p0 .. p1}, Lcom/samsung/android/settings/extended/kernel/KernelModel;->systemPackage(Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;)Ljava/io/File;

    move-result-object v24

    iget-wide v12, v1, Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;->size:J

    iget-object v2, v1, Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;->sha256:Ljava/lang/String;

    move-object/from16 v28, v2

    move-wide/from16 v26, v12

    invoke-direct/range {v23 .. v28}, Lcom/samsung/android/settings/extended/kernel/KernelModel$Copy;-><init>(Ljava/io/File;Ljava/io/File;JLjava/lang/String;)V

    move-object/from16 v2, v23

    invoke-interface {v3, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 607
    iget-wide v1, v1, Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;->size:J

    add-long/2addr v10, v1

    :cond_db
    move-object/from16 v1, v25

    :goto_dd
    cmp-long v2, v10, v8

    if-lez v2, :cond_e5

    const-wide/32 v12, 0x1000000

    add-long/2addr v10, v12

    :cond_e5
    move-wide/from16 v24, v10

    cmp-long v2, v16, v18

    if-gez v2, :cond_f4

    .line 613
    new-instance v14, Lcom/samsung/android/settings/extended/kernel/KernelModel$Short;

    const-string v15, "/cache"

    invoke-direct/range {v14 .. v19}, Lcom/samsung/android/settings/extended/kernel/KernelModel$Short;-><init>(Ljava/lang/String;JJ)V

    move-object v8, v14

    goto :goto_10d

    :cond_f4
    cmp-long v2, v24, v8

    if-lez v2, :cond_10c

    .line 615
    iget-object v2, v0, Lcom/samsung/android/settings/extended/kernel/KernelModel;->mOtaDir:Ljava/io/File;

    invoke-direct {v0, v2}, Lcom/samsung/android/settings/extended/kernel/KernelModel;->usable(Ljava/io/File;)J

    move-result-wide v22

    cmp-long v0, v22, v24

    if-gez v0, :cond_10c

    .line 616
    new-instance v20, Lcom/samsung/android/settings/extended/kernel/KernelModel$Short;

    const-string v21, "/data"

    invoke-direct/range {v20 .. v25}, Lcom/samsung/android/settings/extended/kernel/KernelModel$Short;-><init>(Ljava/lang/String;JJ)V

    move-object/from16 v8, v20

    goto :goto_10d

    :cond_10c
    move-object v8, v4

    .line 618
    :goto_10d
    new-instance v0, Lcom/samsung/android/settings/extended/kernel/KernelModel$Plan;

    move v2, v6

    move-wide/from16 v4, v18

    move-wide/from16 v6, v24

    invoke-direct/range {v0 .. v8}, Lcom/samsung/android/settings/extended/kernel/KernelModel$Plan;-><init>(Ljava/io/File;ZLjava/util/List;JJLcom/samsung/android/settings/extended/kernel/KernelModel$Short;)V

    return-object v0

    .line 586
    :cond_118
    :goto_118
    new-instance v0, Lcom/samsung/android/settings/extended/kernel/KernelModel$Plan;

    const-wide/16 v6, 0x0

    const/4 v8, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    const-wide/16 v4, 0x0

    invoke-direct/range {v0 .. v8}, Lcom/samsung/android/settings/extended/kernel/KernelModel$Plan;-><init>(Ljava/io/File;ZLjava/util/List;JJLcom/samsung/android/settings/extended/kernel/KernelModel$Short;)V

    return-object v0
.end method

.method powerOk()Z
    .registers 1

    .line 686
    iget-object p0, p0, Lcom/samsung/android/settings/extended/kernel/KernelModel;->mEnv:Lcom/samsung/android/settings/extended/kernel/KernelModel$Env;

    if-eqz p0, :cond_c

    invoke-interface {p0}, Lcom/samsung/android/settings/extended/kernel/KernelModel$Env;->installPowerOk()Z

    move-result p0

    if-eqz p0, :cond_c

    const/4 p0, 0x1

    return p0

    :cond_c
    const/4 p0, 0x0

    return p0
.end method

.method prepare(Ljava/lang/String;ZLcom/samsung/android/settings/extended/kernel/KernelModel$Progress;)Ljava/lang/String;
    .registers 6

    .line 677
    sget-object v0, Lcom/samsung/android/settings/extended/kernel/KernelModel;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    .line 678
    :try_start_4
    iput-object v1, p0, Lcom/samsung/android/settings/extended/kernel/KernelModel;->mShort:Lcom/samsung/android/settings/extended/kernel/KernelModel$Short;

    .line 679
    iput-object v1, p0, Lcom/samsung/android/settings/extended/kernel/KernelModel;->mBlockedVersion:Ljava/lang/String;

    .line 680
    invoke-direct {p0, p1, p2, p3}, Lcom/samsung/android/settings/extended/kernel/KernelModel;->prepareLocked(Ljava/lang/String;ZLcom/samsung/android/settings/extended/kernel/KernelModel$Progress;)Ljava/lang/String;

    move-result-object p0

    monitor-exit v0

    return-object p0

    :catchall_e
    move-exception p0

    .line 681
    monitor-exit v0
    :try_end_10
    .catchall {:try_start_4 .. :try_end_10} :catchall_e

    throw p0
.end method

.method readState()Ljava/util/Map;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1066
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    .line 1067
    new-instance v1, Ljava/io/File;

    iget-object p0, p0, Lcom/samsung/android/settings/extended/kernel/KernelModel;->mOtaDir:Ljava/io/File;

    const-string v2, "kernel-switch.state"

    invoke-direct {v1, p0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v1}, Lcom/samsung/android/settings/extended/kernel/KernelModel;->readLines(Ljava/io/File;)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_16
    :goto_16
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3d

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    const/16 v2, 0x3d

    .line 1068
    invoke-virtual {v1, v2}, Ljava/lang/String;->indexOf(I)I

    move-result v2

    if-lez v2, :cond_16

    const/4 v3, 0x0

    .line 1069
    invoke-virtual {v1, v3, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    add-int/lit8 v2, v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v3, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_16

    :cond_3d
    return-object v0
.end method

.method release()Ljava/lang/String;
    .registers 1

    .line 398
    iget-object p0, p0, Lcom/samsung/android/settings/extended/kernel/KernelModel;->mRelease:Ljava/lang/String;

    return-object p0
.end method

.method restoreFresh()Z
    .registers 4

    .line 655
    invoke-virtual {p0}, Lcom/samsung/android/settings/extended/kernel/KernelModel;->defaultEntry()Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;

    move-result-object v0

    if-eqz v0, :cond_16

    .line 656
    invoke-virtual {p0}, Lcom/samsung/android/settings/extended/kernel/KernelModel;->restoreZip()Ljava/io/File;

    move-result-object p0

    iget-wide v1, v0, Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;->size:J

    iget-object v0, v0, Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;->sha256:Ljava/lang/String;

    invoke-static {p0, v1, v2, v0}, Lcom/samsung/android/settings/extended/kernel/KernelModel;->fresh(Ljava/io/File;JLjava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_16

    const/4 p0, 0x1

    return p0

    :cond_16
    const/4 p0, 0x0

    return p0
.end method

.method restoreZip()Ljava/io/File;
    .registers 5

    .line 552
    invoke-virtual {p0}, Lcom/samsung/android/settings/extended/kernel/KernelModel;->defaultEntry()Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;

    move-result-object v0

    .line 553
    new-instance v1, Ljava/io/File;

    iget-object p0, p0, Lcom/samsung/android/settings/extended/kernel/KernelModel;->mOtaDir:Ljava/io/File;

    if-nez v0, :cond_d

    const-string v0, "default"

    goto :goto_f

    :cond_d
    iget-object v0, v0, Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;->id:Ljava/lang/String;

    :goto_f
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "kernel-"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "-restore.zip"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, p0, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v1
.end method

.method running()Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;
    .registers 10

    .line 461
    iget-object v0, p0, Lcom/samsung/android/settings/extended/kernel/KernelModel;->mEnv:Lcom/samsung/android/settings/extended/kernel/KernelModel$Env;

    if-eqz v0, :cond_14

    const-string v1, "ro.boot.a52sxq.rootfree"

    invoke-interface {v0, v1}, Lcom/samsung/android/settings/extended/kernel/KernelModel$Env;->prop(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "1"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_14

    const/4 v0, 0x1

    goto :goto_15

    :cond_14
    const/4 v0, 0x0

    .line 462
    :goto_15
    iget-object v1, p0, Lcom/samsung/android/settings/extended/kernel/KernelModel;->mEntries:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v2, 0x0

    move-object v3, v2

    move-object v4, v3

    :cond_1e
    :goto_1e
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_ac

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;

    .line 464
    const-string v6, "5.4."

    const-string v7, "5.4-rootfree"

    if-nez v0, :cond_8b

    iget-object v8, v5, Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;->id:Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_39

    goto :goto_8b

    .line 470
    :cond_39
    iget-object v7, p0, Lcom/samsung/android/settings/extended/kernel/KernelModel;->mEnv:Lcom/samsung/android/settings/extended/kernel/KernelModel$Env;

    invoke-virtual {v5, v7}, Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;->ruledOut(Lcom/samsung/android/settings/extended/kernel/KernelModel$Env;)Z

    move-result v7

    if-eqz v7, :cond_42

    goto :goto_1e

    .line 471
    :cond_42
    iget-object v7, p0, Lcom/samsung/android/settings/extended/kernel/KernelModel;->mEnv:Lcom/samsung/android/settings/extended/kernel/KernelModel$Env;

    invoke-virtual {v5, v7}, Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;->markerSet(Lcom/samsung/android/settings/extended/kernel/KernelModel$Env;)Z

    move-result v7

    .line 472
    iget-object v8, p0, Lcom/samsung/android/settings/extended/kernel/KernelModel;->mRelease:Ljava/lang/String;

    invoke-virtual {v5, v8}, Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;->matches(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_73

    if-eqz v7, :cond_53

    goto :goto_ab

    .line 474
    :cond_53
    iget-object v6, v5, Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;->markerKey:Ljava/lang/String;

    if-nez v6, :cond_5b

    if-nez v2, :cond_1e

    move-object v2, v5

    goto :goto_1e

    :cond_5b
    if-eqz v3, :cond_71

    .line 476
    invoke-direct {p0, v3}, Lcom/samsung/android/settings/extended/kernel/KernelModel;->tieWinner(Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;)Z

    move-result v6

    if-nez v6, :cond_1e

    invoke-direct {p0, v5}, Lcom/samsung/android/settings/extended/kernel/KernelModel;->tieWinner(Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;)Z

    move-result v6

    if-nez v6, :cond_71

    iget-object v6, v3, Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;->absentKey:Ljava/lang/String;

    if-nez v6, :cond_1e

    iget-object v6, v5, Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;->absentKey:Ljava/lang/String;

    if-eqz v6, :cond_1e

    :cond_71
    move-object v3, v5

    goto :goto_1e

    :cond_73
    if-eqz v7, :cond_1e

    if-nez v4, :cond_1e

    .line 482
    iget-object v7, v5, Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;->id:Ljava/lang/String;

    const-string v8, "5.4"

    invoke-virtual {v7, v8}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_89

    iget-object v7, p0, Lcom/samsung/android/settings/extended/kernel/KernelModel;->mRelease:Ljava/lang/String;

    invoke-virtual {v7, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_1e

    :cond_89
    move-object v4, v5

    goto :goto_1e

    :cond_8b
    :goto_8b
    if-eqz v0, :cond_1e

    .line 466
    iget-object v8, v5, Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;->id:Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_1e

    iget-object v7, p0, Lcom/samsung/android/settings/extended/kernel/KernelModel;->mRelease:Ljava/lang/String;

    invoke-virtual {v7, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_1e

    iget-object v6, p0, Lcom/samsung/android/settings/extended/kernel/KernelModel;->mRelease:Ljava/lang/String;

    .line 467
    invoke-virtual {v5, v6}, Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;->matches(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_ab

    invoke-direct {p0}, Lcom/samsung/android/settings/extended/kernel/KernelModel;->anyMatches()Z

    move-result v6

    if-nez v6, :cond_1e

    :cond_ab
    :goto_ab
    return-object v5

    :cond_ac
    if-eqz v2, :cond_af

    return-object v2

    :cond_af
    if-eqz v3, :cond_b2

    return-object v3

    :cond_b2
    return-object v4
.end method

.method runningId()Ljava/lang/String;
    .registers 1

    .line 542
    invoke-virtual {p0}, Lcom/samsung/android/settings/extended/kernel/KernelModel;->running()Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;

    move-result-object p0

    if-nez p0, :cond_9

    .line 543
    const-string p0, ""

    return-object p0

    :cond_9
    iget-object p0, p0, Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;->id:Ljava/lang/String;

    return-object p0
.end method

.method stagedZip(Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;)Ljava/io/File;
    .registers 5

    .line 563
    new-instance v0, Ljava/io/File;

    iget-object p0, p0, Lcom/samsung/android/settings/extended/kernel/KernelModel;->mCacheDir:Ljava/io/File;

    iget-object p1, p1, Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;->id:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "k4-kernel-"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ".zip"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p0, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method status()Lcom/samsung/android/settings/extended/kernel/KernelModel$Status;
    .registers 3

    .line 911
    sget-object v0, Lcom/samsung/android/settings/extended/kernel/KernelModel;->PUBLICATION:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->tryLock()Z

    move-result v1

    if-nez v1, :cond_11

    new-instance p0, Lcom/samsung/android/settings/extended/kernel/KernelModel$Status;

    const/4 v0, 0x0

    const-string v1, ""

    invoke-direct {p0, v0, v1}, Lcom/samsung/android/settings/extended/kernel/KernelModel$Status;-><init>(ILjava/lang/String;)V

    return-object p0

    .line 913
    :cond_11
    :try_start_11
    invoke-direct {p0}, Lcom/samsung/android/settings/extended/kernel/KernelModel;->readStatus()Lcom/samsung/android/settings/extended/kernel/KernelModel$Status;

    move-result-object p0
    :try_end_15
    .catchall {:try_start_11 .. :try_end_15} :catchall_19

    .line 915
    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    return-object p0

    :catchall_19
    move-exception p0

    sget-object v0, Lcom/samsung/android/settings/extended/kernel/KernelModel;->PUBLICATION:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 916
    throw p0
.end method

.method systemPackage(Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;)Ljava/io/File;
    .registers 3

    .line 547
    new-instance v0, Ljava/io/File;

    iget-object p0, p0, Lcom/samsung/android/settings/extended/kernel/KernelModel;->mSystemDir:Ljava/io/File;

    iget-object p1, p1, Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;->pkg:Ljava/lang/String;

    invoke-direct {v0, p0, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method tetheringBlock(Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;)Ljava/lang/String;
    .registers 10

    const-string v0, "loader "

    const/4 v1, 0x0

    if-eqz p1, :cond_db

    .line 497
    iget-object v2, p1, Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;->id:Ljava/lang/String;

    const-string v3, "5.4"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const-string v4, "5.4-"

    if-nez v2, :cond_1b

    iget-object p1, p1, Lcom/samsung/android/settings/extended/kernel/KernelModel$Entry;->id:Ljava/lang/String;

    invoke-virtual {p1, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_1b

    goto/16 :goto_db

    .line 499
    :cond_1b
    invoke-virtual {p0}, Lcom/samsung/android/settings/extended/kernel/KernelModel;->runningId()Ljava/lang/String;

    move-result-object p1

    .line 500
    iget-object v2, p0, Lcom/samsung/android/settings/extended/kernel/KernelModel;->mEnv:Lcom/samsung/android/settings/extended/kernel/KernelModel$Env;

    if-eqz v2, :cond_40

    const-string v5, "ro.boot.a52sxq.k612vb"

    invoke-interface {v2, v5}, Lcom/samsung/android/settings/extended/kernel/KernelModel$Env;->prop(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v5, "1"

    invoke-virtual {v5, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_4e

    iget-object v2, p0, Lcom/samsung/android/settings/extended/kernel/KernelModel;->mEnv:Lcom/samsung/android/settings/extended/kernel/KernelModel$Env;

    const-string v6, "ro.boot.a52sxq.susfs"

    .line 501
    invoke-interface {v2, v6}, Lcom/samsung/android/settings/extended/kernel/KernelModel$Env;->prop(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v5, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_40

    goto :goto_4e

    .line 502
    :cond_40
    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_db

    invoke-virtual {p1, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_4e

    goto/16 :goto_db

    .line 503
    :cond_4e
    :goto_4e
    iget-object p1, p0, Lcom/samsung/android/settings/extended/kernel/KernelModel;->mTetheringKnown:Ljava/io/File;

    if-nez p1, :cond_53

    return-object v1

    .line 504
    :cond_53
    invoke-virtual {p1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object p1

    .line 505
    new-instance v2, Ljava/io/File;

    const-string v3, "a52_netd.o"

    invoke-direct {v2, p1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 506
    iget-object v3, p0, Lcom/samsung/android/settings/extended/kernel/KernelModel;->mTetheringKnown:Ljava/io/File;

    invoke-virtual {v3}, Ljava/io/File;->isFile()Z

    move-result v3

    if-nez v3, :cond_6d

    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v3

    if-nez v3, :cond_6d

    return-object v1

    .line 507
    :cond_6d
    iget-object v3, p0, Lcom/samsung/android/settings/extended/kernel/KernelModel;->mEnv:Lcom/samsung/android/settings/extended/kernel/KernelModel$Env;

    if-nez v3, :cond_74

    const-wide/16 v3, -0x1

    goto :goto_78

    :cond_74
    invoke-interface {v3}, Lcom/samsung/android/settings/extended/kernel/KernelModel$Env;->tetheringVersion()J

    move-result-wide v3

    :goto_78
    const-wide/16 v5, 0x0

    cmp-long v5, v3, v5

    if-gtz v5, :cond_81

    .line 508
    const-string p0, "?"

    return-object p0

    .line 509
    :cond_81
    iget-object p0, p0, Lcom/samsung/android/settings/extended/kernel/KernelModel;->mTetheringKnown:Ljava/io/File;

    invoke-static {p0}, Lcom/samsung/android/settings/extended/kernel/KernelModel;->readLines(Ljava/io/File;)Ljava/util/List;

    move-result-object p0

    .line 510
    invoke-static {v3, v4, p0}, Lcom/samsung/android/settings/extended/kernel/KernelModel;->tetheringKnown(JLjava/util/List;)Z

    move-result v5

    if-nez v5, :cond_92

    invoke-static {v3, v4}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 514
    :cond_92
    new-instance v5, Ljava/io/File;

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "a52_netd."

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v7, ".o"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, p1, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 515
    invoke-virtual {v5}, Ljava/io/File;->exists()Z

    move-result p1

    if-eqz p1, :cond_b1

    move-object v2, v5

    .line 517
    :cond_b1
    :try_start_b1
    invoke-virtual {v2}, Ljava/io/File;->isFile()Z

    move-result p1

    if-eqz p1, :cond_d6

    invoke-static {v2, v1}, Lcom/samsung/android/settings/extended/kernel/KernelModel;->sha256(Ljava/io/File;Lcom/samsung/android/settings/extended/kernel/KernelModel$Progress;)Ljava/lang/String;

    move-result-object p1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, " "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p0
    :try_end_d3
    .catch Ljava/io/IOException; {:try_start_b1 .. :try_end_d3} :catch_d6
    .catch Ljava/lang/SecurityException; {:try_start_b1 .. :try_end_d3} :catch_d6

    if-eqz p0, :cond_d6

    return-object v1

    .line 522
    :catch_d6
    :cond_d6
    invoke-static {v3, v4}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_db
    :goto_db
    return-object v1
.end method

.method tetheringStatus()Ljava/lang/String;
    .registers 6

    .line 527
    iget-object v0, p0, Lcom/samsung/android/settings/extended/kernel/KernelModel;->mTetheringKnown:Ljava/io/File;

    if-eqz v0, :cond_50

    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v0

    if-nez v0, :cond_b

    goto :goto_50

    .line 528
    :cond_b
    iget-object v0, p0, Lcom/samsung/android/settings/extended/kernel/KernelModel;->mEnv:Lcom/samsung/android/settings/extended/kernel/KernelModel$Env;

    if-nez v0, :cond_12

    const-wide/16 v0, -0x1

    goto :goto_16

    :cond_12
    invoke-interface {v0}, Lcom/samsung/android/settings/extended/kernel/KernelModel$Env;->tetheringVersion()J

    move-result-wide v0

    :goto_16
    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-gtz v2, :cond_1f

    .line 529
    const-string p0, "active Tethering version unknown (a switch back to the default would be refused)"

    return-object p0

    .line 530
    :cond_1f
    iget-object v2, p0, Lcom/samsung/android/settings/extended/kernel/KernelModel;->mTetheringKnown:Ljava/io/File;

    invoke-static {v2}, Lcom/samsung/android/settings/extended/kernel/KernelModel;->readLines(Ljava/io/File;)Ljava/util/List;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/samsung/android/settings/extended/kernel/KernelModel;->tetheringKnown(JLjava/util/List;)Z

    move-result v2

    if-eqz v2, :cond_2e

    const-string v2, " is"

    goto :goto_30

    :cond_2e
    const-string v2, " is NOT"

    :goto_30
    iget-object p0, p0, Lcom/samsung/android/settings/extended/kernel/KernelModel;->mTetheringKnown:Ljava/io/File;

    .line 531
    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p0

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Tethering "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " in "

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 527
    :cond_50
    :goto_50
    const-string p0, "no /system/etc/bpf/a52_netd.known"

    return-object p0
.end method

.method writeState(Ljava/util/Map;)Z
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)Z"
        }
    .end annotation

    .line 1075
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/samsung/android/settings/extended/kernel/KernelModel;->mOtaDir:Ljava/io/File;

    const-string v2, "kernel-switch.state"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1076
    new-instance v1, Ljava/io/File;

    iget-object p0, p0, Lcom/samsung/android/settings/extended/kernel/KernelModel;->mOtaDir:Ljava/io/File;

    const-string v2, "kernel-switch.state.tmp"

    invoke-direct {v1, p0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1077
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    .line 1078
    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_1f
    :goto_1f
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_5a

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 1079
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    if-eqz v3, :cond_1f

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_1f

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v3, 0x3d

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v2, 0xa

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_1f

    .line 1081
    :cond_5a
    :try_start_5a
    new-instance p1, Ljava/io/FileOutputStream;

    invoke-direct {p1, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_5f
    .catch Ljava/io/IOException; {:try_start_5a .. :try_end_5f} :catch_85

    .line 1082
    :try_start_5f
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p0, v2}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/io/FileOutputStream;->write([B)V

    .line 1083
    invoke-virtual {p1}, Ljava/io/FileOutputStream;->getFD()Ljava/io/FileDescriptor;

    move-result-object p0

    invoke-virtual {p0}, Ljava/io/FileDescriptor;->sync()V
    :try_end_73
    .catchall {:try_start_5f .. :try_end_73} :catchall_7b

    .line 1084
    :try_start_73
    invoke-virtual {p1}, Ljava/io/FileOutputStream;->close()V
    :try_end_76
    .catch Ljava/io/IOException; {:try_start_73 .. :try_end_76} :catch_85

    .line 1088
    invoke-virtual {v1, v0}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result p0

    return p0

    :catchall_7b
    move-exception p0

    .line 1081
    :try_start_7c
    invoke-virtual {p1}, Ljava/io/FileOutputStream;->close()V
    :try_end_7f
    .catchall {:try_start_7c .. :try_end_7f} :catchall_80

    goto :goto_84

    :catchall_80
    move-exception p1

    :try_start_81
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_84
    throw p0
    :try_end_85
    .catch Ljava/io/IOException; {:try_start_81 .. :try_end_85} :catch_85

    .line 1085
    :catch_85
    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    const/4 p0, 0x0

    return p0
.end method
