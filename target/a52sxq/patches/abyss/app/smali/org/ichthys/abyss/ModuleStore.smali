.class final Lorg/ichthys/abyss/ModuleStore;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/ichthys/abyss/ModuleStore$Installed;
    }
.end annotation


# static fields
.field private static final ID:Ljava/util/regex/Pattern;

.field static final ROOT:Ljava/lang/String; = "/data/misc/abyss"

.field private static final WRITER:Ljava/util/concurrent/locks/ReentrantLock;


# instance fields
.field private final mRoot:Ljava/io/File;


# direct methods
.method static bridge synthetic -$$Nest$smlistFiles(Ljava/io/File;Ljava/lang/String;Ljava/util/List;)V
    .registers 3

    invoke-static {p0, p1, p2}, Lorg/ichthys/abyss/ModuleStore;->listFiles(Ljava/io/File;Ljava/lang/String;Ljava/util/List;)V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 1

    sget-object v0, Lorg/ichthys/abyss/ModuleSpec;->ID:Ljava/util/regex/Pattern;

    sput-object v0, Lorg/ichthys/abyss/ModuleStore;->ID:Ljava/util/regex/Pattern;

    new-instance v0, Ljava/util/concurrent/locks/ReentrantLock;

    invoke-direct {v0}, Ljava/util/concurrent/locks/ReentrantLock;-><init>()V

    sput-object v0, Lorg/ichthys/abyss/ModuleStore;->WRITER:Ljava/util/concurrent/locks/ReentrantLock;

    return-void
.end method

.method constructor <init>(Ljava/io/File;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/ichthys/abyss/ModuleStore;->mRoot:Ljava/io/File;

    return-void
.end method

.method private active(Ljava/lang/String;Z)Ljava/io/File;
    .registers 4

    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Lorg/ichthys/abyss/ModuleStore;->storeDir()Ljava/io/File;

    move-result-object p0

    invoke-direct {v0, p0, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    if-eqz p2, :cond_13

    new-instance p0, Ljava/io/File;

    const-string p1, "install.json"

    invoke-direct {p0, v0, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object p0

    :cond_13
    return-object v0
.end method

.method private static approval(Lorg/ichthys/abyss/ModuleSpec;Ljava/util/Map;Ljava/lang/String;J)Ljava/util/Map;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/ichthys/abyss/ModuleSpec;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;",
            "Ljava/lang/String;",
            "J)",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    const-string v1, "by"

    invoke-interface {v0, v1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string p2, "at"

    invoke-static {p3, p4}, Lorg/ichthys/abyss/ModuleStore;->iso(J)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, p2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string p2, "at_ms"

    invoke-static {p3, p4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p3

    invoke-interface {v0, p2, p3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance p2, Ljava/util/ArrayList;

    invoke-virtual {p0, p1}, Lorg/ichthys/abyss/ModuleSpec;->caps(Ljava/util/Map;)Ljava/util/List;

    move-result-object p3

    invoke-direct {p2, p3}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    const-string p3, "caps"

    invoke-interface {v0, p3, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance p2, Ljava/util/ArrayList;

    invoke-virtual {p0, p1}, Lorg/ichthys/abyss/ModuleSpec;->netOrigins(Ljava/util/Map;)Ljava/util/Set;

    move-result-object p0

    invoke-direct {p2, p0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    const-string p0, "net"

    invoke-interface {v0, p0, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0
.end method

.method private approveNet(Lorg/ichthys/abyss/ModuleStore$Installed;Lorg/ichthys/abyss/ModuleSpec;Ljava/util/Map;J)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/ichthys/abyss/ModuleStore$Installed;",
            "Lorg/ichthys/abyss/ModuleSpec;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;J)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance v0, Ljava/util/LinkedHashMap;

    iget-object v1, p1, Lorg/ichthys/abyss/ModuleStore$Installed;->install:Ljava/util/Map;

    invoke-direct {v0, v1}, Ljava/util/LinkedHashMap;-><init>(Ljava/util/Map;)V

    const-string v1, "touch"

    invoke-static {p2, p3, v1, p4, p5}, Lorg/ichthys/abyss/ModuleStore;->approval(Lorg/ichthys/abyss/ModuleSpec;Ljava/util/Map;Ljava/lang/String;J)Ljava/util/Map;

    move-result-object p4

    const-string p5, "approved"

    invoke-interface {v0, p5, p4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance p4, Ljava/io/File;

    iget-object p1, p1, Lorg/ichthys/abyss/ModuleStore$Installed;->dir:Ljava/io/File;

    const-string p5, "install.json.tmp"

    invoke-direct {p4, p1, p5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    :try_start_1b
    invoke-static {v0}, Lorg/ichthys/abyss/ModJson;->write(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lorg/ichthys/abyss/ModuleStore;->utf8(Ljava/lang/String;)[B

    move-result-object p1

    const-string p5, "rw-r-----"

    invoke-static {p4, p1, p5}, Lorg/ichthys/abyss/ModuleStore;->writeFile(Ljava/io/File;[BLjava/lang/String;)V

    const/4 p1, 0x1

    invoke-direct {p0, p2, p3, p4, p1}, Lorg/ichthys/abyss/ModuleStore;->publish(Lorg/ichthys/abyss/ModuleSpec;Ljava/util/Map;Ljava/io/File;Z)V
    :try_end_2c
    .catchall {:try_start_1b .. :try_end_2c} :catchall_30

    invoke-virtual {p4}, Ljava/io/File;->delete()Z

    return-void

    :catchall_30
    move-exception p0

    invoke-virtual {p4}, Ljava/io/File;->delete()Z

    throw p0
.end method

.method private static chmod(Ljava/io/File;Ljava/lang/String;)V
    .registers 2

    :try_start_0
    invoke-virtual {p0}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object p0

    invoke-static {p1}, Ljava/nio/file/attribute/PosixFilePermissions;->fromString(Ljava/lang/String;)Ljava/util/Set;

    move-result-object p1

    invoke-static {p0, p1}, Ljava/nio/file/Files;->setPosixFilePermissions(Ljava/nio/file/Path;Ljava/util/Set;)Ljava/nio/file/Path;
    :try_end_b
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_b} :catch_b
    .catch Ljava/lang/UnsupportedOperationException; {:try_start_0 .. :try_end_b} :catch_b

    :catch_b
    return-void
.end method

.method static deleteTree(Ljava/io/File;)V
    .registers 5

    if-eqz p0, :cond_38

    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_13

    invoke-virtual {p0}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v0

    invoke-static {v0}, Ljava/nio/file/Files;->isSymbolicLink(Ljava/nio/file/Path;)Z

    move-result v0

    if-nez v0, :cond_13

    goto :goto_38

    :cond_13
    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-eqz v0, :cond_35

    invoke-virtual {p0}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v0

    invoke-static {v0}, Ljava/nio/file/Files;->isSymbolicLink(Ljava/nio/file/Path;)Z

    move-result v0

    if-nez v0, :cond_35

    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_35

    array-length v1, v0

    const/4 v2, 0x0

    :goto_2b
    if-ge v2, v1, :cond_35

    aget-object v3, v0, v2

    invoke-static {v3}, Lorg/ichthys/abyss/ModuleStore;->deleteTree(Ljava/io/File;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_2b

    :cond_35
    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    :cond_38
    :goto_38
    return-void
.end method

.method static envQuote(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    const-string v0, "[A-Za-z0-9._:/@%+,=-]*"

    invoke-virtual {p0, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_9

    return-object p0

    :cond_9
    const-string v0, "\\"

    const-string v1, "\\\\"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "\\\""

    const-string v1, "\""

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "\n"

    const-string v2, "\\n"

    invoke-virtual {p0, v0, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "$"

    const-string v2, "\\$"

    invoke-virtual {p0, v0, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static envUnquote(Ljava/lang/String;)Ljava/lang/String;
    .registers 7

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x2

    if-lt v0, v1, :cond_54

    const-string v0, "\""

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_54

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_16

    goto :goto_54

    :cond_16
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x1

    sub-int/2addr v1, v2

    invoke-virtual {p0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    const/4 v1, 0x0

    :goto_26
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    if-ge v1, v3, :cond_50

    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v3

    const/16 v4, 0x5c

    if-ne v3, v4, :cond_4b

    add-int/lit8 v4, v1, 0x1

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v5

    if-ge v4, v5, :cond_4b

    invoke-virtual {p0, v4}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const/16 v3, 0x6e

    if-ne v1, v3, :cond_46

    const/16 v1, 0xa

    :cond_46
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move v1, v4

    goto :goto_4e

    :cond_4b
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :goto_4e
    add-int/2addr v1, v2

    goto :goto_26

    :cond_50
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :cond_54
    :goto_54
    return-object p0
.end method

.method private finishRemoval(Ljava/lang/String;Ljava/io/File;)Z
    .registers 6

    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Lorg/ichthys/abyss/ModuleStore;->storeDir()Ljava/io/File;

    move-result-object v1

    invoke-direct {v0, v1, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result v1

    if-nez v1, :cond_53

    invoke-virtual {v0}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v0

    sget-object v1, Ljava/nio/file/LinkOption;->NOFOLLOW_LINKS:Ljava/nio/file/LinkOption;

    filled-new-array {v1}, [Ljava/nio/file/LinkOption;

    move-result-object v1

    invoke-static {v0, v1}, Ljava/nio/file/Files;->notExists(Ljava/nio/file/Path;[Ljava/nio/file/LinkOption;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_21

    return v1

    :cond_21
    invoke-virtual {p0, p1}, Lorg/ichthys/abyss/ModuleStore;->settingsFile(Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    invoke-virtual {p1}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v0

    sget-object v2, Ljava/nio/file/LinkOption;->NOFOLLOW_LINKS:Ljava/nio/file/LinkOption;

    filled-new-array {v2}, [Ljava/nio/file/LinkOption;

    move-result-object v2

    invoke-static {v0, v2}, Ljava/nio/file/Files;->notExists(Ljava/nio/file/Path;[Ljava/nio/file/LinkOption;)Z

    move-result v0

    if-nez v0, :cond_4c

    invoke-virtual {p1}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v0

    sget-object v2, Ljava/nio/file/LinkOption;->NOFOLLOW_LINKS:Ljava/nio/file/LinkOption;

    filled-new-array {v2}, [Ljava/nio/file/LinkOption;

    move-result-object v2

    invoke-static {v0, v2}, Ljava/nio/file/Files;->isRegularFile(Ljava/nio/file/Path;[Ljava/nio/file/LinkOption;)Z

    move-result v0

    if-eqz v0, :cond_4b

    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    move-result v0

    if-nez v0, :cond_4c

    :cond_4b
    return v1

    :cond_4c
    invoke-virtual {p1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object p1

    invoke-static {p1}, Lorg/ichthys/abyss/ModuleStore;->fsyncDir(Ljava/io/File;)V

    :cond_53
    invoke-static {p2}, Lorg/ichthys/abyss/ModuleStore;->deleteTree(Ljava/io/File;)V

    invoke-virtual {p0}, Lorg/ichthys/abyss/ModuleStore;->storeDir()Ljava/io/File;

    move-result-object p0

    invoke-static {p0}, Lorg/ichthys/abyss/ModuleStore;->fsyncDir(Ljava/io/File;)V

    invoke-virtual {p2}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object p0

    sget-object p1, Ljava/nio/file/LinkOption;->NOFOLLOW_LINKS:Ljava/nio/file/LinkOption;

    filled-new-array {p1}, [Ljava/nio/file/LinkOption;

    move-result-object p1

    invoke-static {p0, p1}, Ljava/nio/file/Files;->notExists(Ljava/nio/file/Path;[Ljava/nio/file/LinkOption;)Z

    move-result p0

    return p0
.end method

.method private static fsyncDir(Ljava/io/File;)V
    .registers 5

    :try_start_0
    invoke-virtual {p0}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object p0

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/nio/file/OpenOption;

    sget-object v2, Ljava/nio/file/StandardOpenOption;->READ:Ljava/nio/file/StandardOpenOption;

    const/4 v3, 0x0

    aput-object v2, v1, v3

    invoke-static {p0, v1}, Ljava/nio/channels/FileChannel;->open(Ljava/nio/file/Path;[Ljava/nio/file/OpenOption;)Ljava/nio/channels/FileChannel;

    move-result-object p0
    :try_end_10
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_10} :catch_25
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_10} :catch_25

    :try_start_10
    invoke-virtual {p0, v0}, Ljava/nio/channels/FileChannel;->force(Z)V
    :try_end_13
    .catchall {:try_start_10 .. :try_end_13} :catchall_19

    if-eqz p0, :cond_25

    :try_start_15
    invoke-virtual {p0}, Ljava/nio/channels/FileChannel;->close()V
    :try_end_18
    .catch Ljava/io/IOException; {:try_start_15 .. :try_end_18} :catch_25
    .catch Ljava/lang/RuntimeException; {:try_start_15 .. :try_end_18} :catch_25

    return-void

    :catchall_19
    move-exception v0

    if-eqz p0, :cond_24

    :try_start_1c
    invoke-virtual {p0}, Ljava/nio/channels/FileChannel;->close()V
    :try_end_1f
    .catchall {:try_start_1c .. :try_end_1f} :catchall_20

    goto :goto_24

    :catchall_20
    move-exception p0

    :try_start_21
    invoke-virtual {v0, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_24
    :goto_24
    throw v0
    :try_end_25
    .catch Ljava/io/IOException; {:try_start_21 .. :try_end_25} :catch_25
    .catch Ljava/lang/RuntimeException; {:try_start_21 .. :try_end_25} :catch_25

    :catch_25
    :cond_25
    return-void
.end method

.method private static fsyncTree(Ljava/io/File;)V
    .registers 6

    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_18

    array-length v1, v0

    const/4 v2, 0x0

    :goto_8
    if-ge v2, v1, :cond_18

    aget-object v3, v0, v2

    invoke-virtual {v3}, Ljava/io/File;->isDirectory()Z

    move-result v4

    if-eqz v4, :cond_15

    invoke-static {v3}, Lorg/ichthys/abyss/ModuleStore;->fsyncTree(Ljava/io/File;)V

    :cond_15
    add-int/lit8 v2, v2, 0x1

    goto :goto_8

    :cond_18
    invoke-static {p0}, Lorg/ichthys/abyss/ModuleStore;->fsyncDir(Ljava/io/File;)V

    return-void
.end method

.method private installLocked(Lorg/ichthys/abyss/ModulePackage;Lorg/ichthys/abyss/ModuleSpec;Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;J)V
    .registers 15
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/ichthys/abyss/ModulePackage;",
            "Lorg/ichthys/abyss/ModuleSpec;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "J)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lorg/ichthys/abyss/ModuleStore;->storeDir()Ljava/io/File;

    move-result-object v0

    invoke-static {v0}, Lorg/ichthys/abyss/ModuleStore;->mkdirs(Ljava/io/File;)V

    const/16 v1, 0x24

    invoke-static {p6, p7, v1}, Ljava/lang/Long;->toString(JI)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/io/File;

    iget-object v3, p2, Lorg/ichthys/abyss/ModuleSpec;->id:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, ".staging-"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "-"

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, v0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v2}, Lorg/ichthys/abyss/ModuleStore;->deleteTree(Ljava/io/File;)V

    invoke-static {v2}, Lorg/ichthys/abyss/ModuleStore;->mkdir(Ljava/io/File;)V

    :try_start_30
    new-instance v0, Ljava/io/File;

    const-string v1, "tree"

    invoke-direct {v0, v2, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v0}, Lorg/ichthys/abyss/ModuleStore;->mkdir(Ljava/io/File;)V

    iget-object v1, p1, Lorg/ichthys/abyss/ModulePackage;->files:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_44
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3
    :try_end_48
    .catchall {:try_start_30 .. :try_end_48} :catchall_c1

    const-string v4, "rw-r-----"

    if-eqz v3, :cond_6c

    :try_start_4c
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/ichthys/abyss/ModulePackage$Entry;

    new-instance v5, Ljava/io/File;

    iget-object v6, v3, Lorg/ichthys/abyss/ModulePackage$Entry;->path:Ljava/lang/String;

    invoke-direct {v5, v0, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v5}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v6

    invoke-static {v6}, Lorg/ichthys/abyss/ModuleStore;->mkdirs(Ljava/io/File;)V

    iget-object v6, v3, Lorg/ichthys/abyss/ModulePackage$Entry;->data:[B

    iget-boolean v3, v3, Lorg/ichthys/abyss/ModulePackage$Entry;->executable:Z

    if-eqz v3, :cond_68

    const-string v4, "rwxr-x---"

    :cond_68
    invoke-static {v5, v6, v4}, Lorg/ichthys/abyss/ModuleStore;->writeFile(Ljava/io/File;[BLjava/lang/String;)V

    goto :goto_44

    :cond_6c
    new-instance v0, Ljava/io/File;

    const-string v1, "SIGNATURE"

    invoke-direct {v0, v2, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iget-object v1, p1, Lorg/ichthys/abyss/ModulePackage;->signatureFile:[B

    invoke-static {v0, v1, v4}, Lorg/ichthys/abyss/ModuleStore;->writeFile(Ljava/io/File;[BLjava/lang/String;)V

    new-instance v0, Ljava/io/File;

    const-string v1, "manifest.json"

    invoke-direct {v0, v2, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iget-object v1, p2, Lorg/ichthys/abyss/ModuleSpec;->manifest:Ljava/util/Map;

    invoke-static {v1}, Lorg/ichthys/abyss/ModJson;->write(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lorg/ichthys/abyss/ModuleStore;->utf8(Ljava/lang/String;)[B

    move-result-object v1

    invoke-static {v0, v1, v4}, Lorg/ichthys/abyss/ModuleStore;->writeFile(Ljava/io/File;[BLjava/lang/String;)V

    new-instance v0, Ljava/io/File;

    const-string v1, "menu.json"

    invoke-direct {v0, v2, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iget-object v1, p2, Lorg/ichthys/abyss/ModuleSpec;->menu:Ljava/util/Map;

    invoke-static {v1}, Lorg/ichthys/abyss/ModJson;->write(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lorg/ichthys/abyss/ModuleStore;->utf8(Ljava/lang/String;)[B

    move-result-object v1

    invoke-static {v0, v1, v4}, Lorg/ichthys/abyss/ModuleStore;->writeFile(Ljava/io/File;[BLjava/lang/String;)V

    new-instance v0, Ljava/io/File;

    const-string v1, "install.json"

    invoke-direct {v0, v2, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static/range {p1 .. p7}, Lorg/ichthys/abyss/ModuleStore;->record(Lorg/ichthys/abyss/ModulePackage;Lorg/ichthys/abyss/ModuleSpec;Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;J)Ljava/util/Map;

    move-result-object p1

    invoke-static {p1}, Lorg/ichthys/abyss/ModJson;->write(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lorg/ichthys/abyss/ModuleStore;->utf8(Ljava/lang/String;)[B

    move-result-object p1

    invoke-static {v0, p1, v4}, Lorg/ichthys/abyss/ModuleStore;->writeFile(Ljava/io/File;[BLjava/lang/String;)V

    invoke-static {v2}, Lorg/ichthys/abyss/ModuleStore;->fsyncTree(Ljava/io/File;)V

    const/4 p1, 0x0

    invoke-direct {p0, p2, p3, v2, p1}, Lorg/ichthys/abyss/ModuleStore;->publish(Lorg/ichthys/abyss/ModuleSpec;Ljava/util/Map;Ljava/io/File;Z)V
    :try_end_bd
    .catchall {:try_start_4c .. :try_end_bd} :catchall_c1

    invoke-static {v2}, Lorg/ichthys/abyss/ModuleStore;->deleteTree(Ljava/io/File;)V

    return-void

    :catchall_c1
    move-exception v0

    move-object p0, v0

    invoke-static {v2}, Lorg/ichthys/abyss/ModuleStore;->deleteTree(Ljava/io/File;)V

    throw p0
.end method

.method private interrupted(Ljava/lang/String;)Z
    .registers 5

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lorg/ichthys/abyss/ModuleStore;->pending(Ljava/lang/String;Z)Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v1

    new-array v2, v0, [Ljava/nio/file/LinkOption;

    invoke-static {v1, v2}, Ljava/nio/file/Files;->notExists(Ljava/nio/file/Path;[Ljava/nio/file/LinkOption;)Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_24

    invoke-direct {p0, p1, v2}, Lorg/ichthys/abyss/ModuleStore;->pending(Ljava/lang/String;Z)Ljava/io/File;

    move-result-object p0

    invoke-virtual {p0}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object p0

    new-array p1, v0, [Ljava/nio/file/LinkOption;

    invoke-static {p0, p1}, Ljava/nio/file/Files;->notExists(Ljava/nio/file/Path;[Ljava/nio/file/LinkOption;)Z

    move-result p0

    if-nez p0, :cond_23

    goto :goto_24

    :cond_23
    return v0

    :cond_24
    :goto_24
    return v2
.end method

.method static iso(J)Ljava/lang/String;
    .registers 5

    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "yyyy-MM-dd\'T\'HH:mm:ss\'Z\'"

    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-direct {v0, v1, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    const-string v1, "UTC"

    invoke-static {v1}, Ljava/util/TimeZone;->getTimeZone(Ljava/lang/String;)Ljava/util/TimeZone;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/text/SimpleDateFormat;->setTimeZone(Ljava/util/TimeZone;)V

    new-instance v1, Ljava/util/Date;

    invoke-direct {v1, p0, p1}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v0, v1}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$list$0(Lorg/ichthys/abyss/ModuleStore$Installed;Lorg/ichthys/abyss/ModuleStore$Installed;)I
    .registers 2

    invoke-virtual {p0}, Lorg/ichthys/abyss/ModuleStore$Installed;->name()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1}, Lorg/ichthys/abyss/ModuleStore$Installed;->name()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method private static listFiles(Ljava/io/File;Ljava/lang/String;Ljava/util/List;)V
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    invoke-virtual {p0}, Ljava/io/File;->list()[Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_7

    goto :goto_45

    :cond_7
    array-length v1, v0

    const/4 v2, 0x0

    :goto_9
    if-ge v2, v1, :cond_45

    aget-object v3, v0, v2

    new-instance v4, Ljava/io/File;

    invoke-direct {v4, p0, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/io/File;->isDirectory()Z

    move-result v5

    if-eqz v5, :cond_30

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "/"

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v4, v3, p2}, Lorg/ichthys/abyss/ModuleStore;->listFiles(Ljava/io/File;Ljava/lang/String;Ljava/util/List;)V

    goto :goto_42

    :cond_30
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {p2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_42
    add-int/lit8 v2, v2, 0x1

    goto :goto_9

    :cond_45
    :goto_45
    return-void
.end method

.method private static mkdir(Ljava/io/File;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Ljava/io/File;->mkdir()Z

    move-result v0

    if-nez v0, :cond_25

    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-eqz v0, :cond_d

    goto :goto_25

    :cond_d
    new-instance v0, Ljava/io/IOException;

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "can\'t create "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_25
    :goto_25
    const-string v0, "rwxr-x---"

    invoke-static {p0, v0}, Lorg/ichthys/abyss/ModuleStore;->chmod(Ljava/io/File;Ljava/lang/String;)V

    return-void
.end method

.method private static mkdirs(Ljava/io/File;)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    :cond_7
    invoke-virtual {p0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    invoke-static {v0}, Lorg/ichthys/abyss/ModuleStore;->mkdirs(Ljava/io/File;)V

    invoke-static {p0}, Lorg/ichthys/abyss/ModuleStore;->mkdir(Ljava/io/File;)V

    return-void
.end method

.method private pending(Ljava/lang/String;Z)Ljava/io/File;
    .registers 5

    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Lorg/ichthys/abyss/ModuleStore;->storeDir()Ljava/io/File;

    move-result-object p0

    if-eqz p2, :cond_b

    const-string p2, ".approve-"

    goto :goto_d

    :cond_b
    const-string p2, ".update-"

    :goto_d
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p0, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method private publish(Lorg/ichthys/abyss/ModuleSpec;Ljava/util/Map;Ljava/io/File;Z)V
    .registers 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/ichthys/abyss/ModuleSpec;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;",
            "Ljava/io/File;",
            "Z)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p1, Lorg/ichthys/abyss/ModuleSpec;->id:Ljava/lang/String;

    invoke-direct {p0, v0, p4}, Lorg/ichthys/abyss/ModuleStore;->active(Ljava/lang/String;Z)Ljava/io/File;

    move-result-object v1

    invoke-direct {p0, v0, p4}, Lorg/ichthys/abyss/ModuleStore;->pending(Ljava/lang/String;Z)Ljava/io/File;

    move-result-object v2

    if-eqz p4, :cond_14

    new-instance v3, Ljava/io/File;

    const-string v4, "install.json"

    invoke-direct {v3, v2, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    goto :goto_15

    :cond_14
    move-object v3, v2

    :goto_15
    invoke-virtual {p0, v0}, Lorg/ichthys/abyss/ModuleStore;->settingsFile(Ljava/lang/String;)Ljava/io/File;

    move-result-object v4

    const/4 v5, 0x0

    if-nez p4, :cond_2a

    invoke-virtual {v1}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v6

    new-array v7, v5, [Ljava/nio/file/LinkOption;

    invoke-static {v6, v7}, Ljava/nio/file/Files;->notExists(Ljava/nio/file/Path;[Ljava/nio/file/LinkOption;)Z

    move-result v6

    if-eqz v6, :cond_2a

    const/4 v6, 0x1

    goto :goto_2b

    :cond_2a
    move v6, v5

    :goto_2b
    if-nez p4, :cond_2f

    if-eqz v6, :cond_32

    :cond_2f
    invoke-static {v2}, Lorg/ichthys/abyss/ModuleStore;->mkdir(Ljava/io/File;)V

    :cond_32
    if-nez v6, :cond_43

    :try_start_34
    invoke-virtual {v1, v3}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v3

    if-eqz v3, :cond_3b

    goto :goto_43

    :cond_3b
    new-instance p1, Ljava/io/IOException;

    const-string p2, "can\'t set aside the installed version"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_43
    :goto_43
    invoke-static {v2}, Lorg/ichthys/abyss/ModuleStore;->fsyncDir(Ljava/io/File;)V

    invoke-virtual {p0}, Lorg/ichthys/abyss/ModuleStore;->storeDir()Ljava/io/File;

    move-result-object v3

    invoke-static {v3}, Lorg/ichthys/abyss/ModuleStore;->fsyncDir(Ljava/io/File;)V

    if-eqz p4, :cond_56

    invoke-virtual {v1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v3

    invoke-static {v3}, Lorg/ichthys/abyss/ModuleStore;->fsyncDir(Ljava/io/File;)V

    :cond_56
    invoke-virtual {v4}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v3

    new-array v6, v5, [Ljava/nio/file/LinkOption;

    invoke-static {v3, v6}, Ljava/nio/file/Files;->notExists(Ljava/nio/file/Path;[Ljava/nio/file/LinkOption;)Z

    move-result v3

    if-eqz v3, :cond_71

    new-instance v3, Ljava/io/File;

    const-string v6, ".absent"

    invoke-direct {v3, v2, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-array v5, v5, [B

    const-string v6, "rw-r-----"

    invoke-static {v3, v5, v6}, Lorg/ichthys/abyss/ModuleStore;->writeFile(Ljava/io/File;[BLjava/lang/String;)V

    goto :goto_84

    :cond_71
    invoke-virtual {v4}, Ljava/io/File;->isFile()Z

    move-result v3

    if-eqz v3, :cond_aa

    new-instance v3, Ljava/io/File;

    const-string v5, ".settings"

    invoke-direct {v3, v2, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v3

    if-eqz v3, :cond_aa

    :goto_84
    invoke-static {v2}, Lorg/ichthys/abyss/ModuleStore;->fsyncDir(Ljava/io/File;)V

    invoke-virtual {v4}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v2

    invoke-static {v2}, Lorg/ichthys/abyss/ModuleStore;->fsyncDir(Ljava/io/File;)V

    invoke-direct {p0, p1, p2}, Lorg/ichthys/abyss/ModuleStore;->writeSettings(Lorg/ichthys/abyss/ModuleSpec;Ljava/util/Map;)V

    invoke-virtual {p3, v1}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result p1

    if-eqz p1, :cond_a2

    invoke-virtual {v1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object p1

    invoke-static {p1}, Lorg/ichthys/abyss/ModuleStore;->fsyncDir(Ljava/io/File;)V
    :try_end_9e
    .catchall {:try_start_34 .. :try_end_9e} :catchall_b2

    invoke-direct {p0, v0, p4}, Lorg/ichthys/abyss/ModuleStore;->recover(Ljava/lang/String;Z)V

    return-void

    :cond_a2
    :try_start_a2
    new-instance p1, Ljava/io/IOException;

    const-string p2, "can\'t publish the new version"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_aa
    new-instance p1, Ljava/io/IOException;

    const-string p2, "can\'t set aside the current settings"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_b2
    .catchall {:try_start_a2 .. :try_end_b2} :catchall_b2

    :catchall_b2
    move-exception p1

    invoke-direct {p0, v0, p4}, Lorg/ichthys/abyss/ModuleStore;->recover(Ljava/lang/String;Z)V

    throw p1
.end method

.method static read(Ljava/io/File;)Ljava/lang/String;
    .registers 5

    :try_start_0
    new-instance v0, Ljava/lang/String;

    invoke-virtual {p0}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v1

    invoke-static {v1}, Ljava/nio/file/Files;->readAllBytes(Ljava/nio/file/Path;)[B

    move-result-object v1

    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v0, v1, v2}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V
    :try_end_f
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_f} :catch_10

    return-object v0

    :catch_10
    move-exception v0

    new-instance v1, Ljava/lang/IllegalStateException;

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ": "

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v1, p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method

.method private readSettingsLocked(Lorg/ichthys/abyss/ModuleSpec;)Ljava/util/Map;
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/ichthys/abyss/ModuleSpec;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iget-object v1, p1, Lorg/ichthys/abyss/ModuleSpec;->id:Ljava/lang/String;

    invoke-virtual {p0, v1}, Lorg/ichthys/abyss/ModuleStore;->settingsFile(Ljava/lang/String;)Ljava/io/File;

    move-result-object p0

    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_28

    invoke-virtual {p0}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object p0

    new-array p1, v2, [Ljava/nio/file/LinkOption;

    invoke-static {p0, p1}, Ljava/nio/file/Files;->notExists(Ljava/nio/file/Path;[Ljava/nio/file/LinkOption;)Z

    move-result p0

    if-eqz p0, :cond_20

    goto/16 :goto_f8

    :cond_20
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "cannot read module settings"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_28
    invoke-static {p0}, Lorg/ichthys/abyss/ModuleStore;->read(Ljava/io/File;)Ljava/lang/String;

    move-result-object p0

    new-instance v1, Ljava/util/LinkedHashMap;

    invoke-direct {v1}, Ljava/util/LinkedHashMap;-><init>()V

    const-string v3, "\n"

    invoke-virtual {p0, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    array-length v3, p0

    move v4, v2

    :goto_39
    const/4 v5, 0x1

    if-ge v4, v3, :cond_6b

    aget-object v6, p0, v4

    const/16 v7, 0x3d

    invoke-virtual {v6, v7}, Ljava/lang/String;->indexOf(I)I

    move-result v7

    if-lt v7, v5, :cond_68

    const-string v5, "#"

    invoke-virtual {v6, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_4f

    goto :goto_68

    :cond_4f
    invoke-virtual {v6, v2, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->strip()Ljava/lang/String;

    move-result-object v5

    add-int/lit8 v7, v7, 0x1

    invoke-virtual {v6, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->strip()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lorg/ichthys/abyss/ModuleStore;->envUnquote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-interface {v1, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_68
    :goto_68
    add-int/lit8 v4, v4, 0x1

    goto :goto_39

    :cond_6b
    iget-object p0, p1, Lorg/ichthys/abyss/ModuleSpec;->settings:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_71
    :goto_71
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_f8

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/ichthys/abyss/ModuleSpec$Setting;

    iget-object v3, p1, Lorg/ichthys/abyss/ModuleSpec$Setting;->env:Ljava/lang/String;

    invoke-interface {v1, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    if-eqz v3, :cond_71

    invoke-virtual {p1}, Lorg/ichthys/abyss/ModuleSpec$Setting;->isSecret()Z

    move-result v4

    if-eqz v4, :cond_8e

    goto :goto_71

    :cond_8e
    iget-object v4, p1, Lorg/ichthys/abyss/ModuleSpec$Setting;->type:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v4}, Ljava/lang/String;->hashCode()I

    move-result v6

    const/4 v7, -0x1

    sparse-switch v6, :sswitch_data_fa

    goto :goto_bc

    :sswitch_9c
    const-string v6, "bool"

    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_a5

    goto :goto_bc

    :cond_a5
    const/4 v7, 0x2

    goto :goto_bc

    :sswitch_a7
    const-string v6, "set"

    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_b0

    goto :goto_bc

    :cond_b0
    move v7, v5

    goto :goto_bc

    :sswitch_b2
    const-string v6, "number"

    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_bb

    goto :goto_bc

    :cond_bb
    move v7, v2

    :goto_bc
    packed-switch v7, :pswitch_data_108

    goto :goto_eb

    :pswitch_c0
    invoke-virtual {v3}, Ljava/lang/String;->strip()Ljava/lang/String;

    move-result-object v3

    const-string v4, "true"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_d5

    const-string v6, "false"

    invoke-virtual {v6, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_d5

    goto :goto_71

    :cond_d5
    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    goto :goto_eb

    :pswitch_de
    invoke-static {v3}, Lorg/ichthys/abyss/ModuleSpec$Setting;->setValues(Ljava/lang/String;)Ljava/util/List;

    move-result-object v3

    invoke-virtual {p1, v3}, Lorg/ichthys/abyss/ModuleSpec$Setting;->knownValues(Ljava/util/List;)Ljava/util/List;

    move-result-object v3

    goto :goto_eb

    :pswitch_e7
    invoke-virtual {p1, v3}, Lorg/ichthys/abyss/ModuleSpec$Setting;->parse(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    :goto_eb
    invoke-virtual {p1, v3}, Lorg/ichthys/abyss/ModuleSpec$Setting;->check(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    if-nez v4, :cond_71

    iget-object p1, p1, Lorg/ichthys/abyss/ModuleSpec$Setting;->key:Ljava/lang/String;

    invoke-interface {v0, p1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_71

    :cond_f8
    :goto_f8
    return-object v0

    nop

    :sswitch_data_fa
    .sparse-switch
        -0x3da724b7 -> :sswitch_b2
        0x1bc62 -> :sswitch_a7
        0x2e3aea -> :sswitch_9c
    .end sparse-switch

    :pswitch_data_108
    .packed-switch 0x0
        :pswitch_e7
        :pswitch_de
        :pswitch_c0
    .end packed-switch
.end method

.method private static record(Lorg/ichthys/abyss/ModulePackage;Lorg/ichthys/abyss/ModuleSpec;Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;J)Ljava/util/Map;
    .registers 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/ichthys/abyss/ModulePackage;",
            "Lorg/ichthys/abyss/ModuleSpec;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "J)",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    const-wide/16 v1, 0x1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const-string v2, "v"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "id"

    iget-object v2, p1, Lorg/ichthys/abyss/ModuleSpec;->id:Ljava/lang/String;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v1, p1, Lorg/ichthys/abyss/ModuleSpec;->name:Ljava/lang/String;

    const-string v2, "name"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "version"

    iget-object v3, p1, Lorg/ichthys/abyss/ModuleSpec;->version:Ljava/lang/String;

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "runtime"

    iget-object v3, p1, Lorg/ichthys/abyss/ModuleSpec;->runtime:Ljava/lang/String;

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "status"

    const-string v3, "ready"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Ljava/util/LinkedHashMap;

    invoke-direct {v1}, Ljava/util/LinkedHashMap;-><init>()V

    const-string v3, "kind"

    const-string v4, "file"

    invoke-interface {v1, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    if-eqz p4, :cond_44

    invoke-interface {v1, v2, p4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_44
    const-string p4, "source"

    invoke-interface {v0, p4, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string p4, "tree_sha256"

    iget-object v1, p0, Lorg/ichthys/abyss/ModulePackage;->treeSha256:Ljava/lang/String;

    invoke-interface {v0, p4, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance p4, Ljava/util/LinkedHashMap;

    invoke-direct {p4}, Ljava/util/LinkedHashMap;-><init>()V

    iget-object v1, p0, Lorg/ichthys/abyss/ModulePackage;->signer:Lorg/ichthys/abyss/SshSig$Signer;

    iget-object v1, v1, Lorg/ichthys/abyss/SshSig$Signer;->keyType:Ljava/lang/String;

    const-string v2, "key_type"

    invoke-interface {p4, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v1, p0, Lorg/ichthys/abyss/ModulePackage;->signer:Lorg/ichthys/abyss/SshSig$Signer;

    iget-object v1, v1, Lorg/ichthys/abyss/SshSig$Signer;->fingerprint:Ljava/lang/String;

    const-string v2, "fingerprint"

    invoke-interface {p4, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object p0, p0, Lorg/ichthys/abyss/ModulePackage;->signer:Lorg/ichthys/abyss/SshSig$Signer;

    iget-object p0, p0, Lorg/ichthys/abyss/SshSig$Signer;->publicKey:Ljava/lang/String;

    const-string v1, "public_key"

    invoke-interface {p4, v1, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string p0, "signer"

    invoke-interface {v0, p0, p4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string p0, "installed_at"

    invoke-static {p5, p6}, Lorg/ichthys/abyss/ModuleStore;->iso(J)Ljava/lang/String;

    move-result-object p4

    invoke-interface {v0, p0, p4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string p0, "installed_at_ms"

    invoke-static {p5, p6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p4

    invoke-interface {v0, p0, p4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string p0, "approved"

    invoke-static {p1, p2, p3, p5, p6}, Lorg/ichthys/abyss/ModuleStore;->approval(Lorg/ichthys/abyss/ModuleSpec;Ljava/util/Map;Ljava/lang/String;J)Ljava/util/Map;

    move-result-object p2

    invoke-interface {v0, p0, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object p0, p1, Lorg/ichthys/abyss/ModuleSpec;->manifest:Ljava/util/Map;

    const-string p2, "requires"

    invoke-interface {p0, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lorg/ichthys/abyss/ModJson;->map(Ljava/lang/Object;)Ljava/util/Map;

    move-result-object p0

    if-nez p0, :cond_a0

    const/4 p0, 0x0

    goto :goto_b0

    :cond_a0
    iget-object p0, p1, Lorg/ichthys/abyss/ModuleSpec;->manifest:Ljava/util/Map;

    invoke-interface {p0, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lorg/ichthys/abyss/ModJson;->map(Ljava/lang/Object;)Ljava/util/Map;

    move-result-object p0

    const-string p1, "features"

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    :goto_b0
    invoke-static {p0}, Lorg/ichthys/abyss/ModJson;->list(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    if-nez p0, :cond_bb

    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    :cond_bb
    const-string p1, "requires_features"

    invoke-interface {v0, p1, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0
.end method

.method private recover(Ljava/lang/String;Z)V
    .registers 10

    invoke-direct {p0, p1, p2}, Lorg/ichthys/abyss/ModuleStore;->pending(Ljava/lang/String;Z)Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result v1

    if-nez v1, :cond_c

    goto/16 :goto_a3

    :cond_c
    invoke-direct {p0, p1, p2}, Lorg/ichthys/abyss/ModuleStore;->active(Ljava/lang/String;Z)Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_ab

    invoke-virtual {v1}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v2

    const/4 v3, 0x0

    new-array v4, v3, [Ljava/nio/file/LinkOption;

    invoke-static {v2, v4}, Ljava/nio/file/Files;->notExists(Ljava/nio/file/Path;[Ljava/nio/file/LinkOption;)Z

    move-result v2

    if-nez v2, :cond_25

    goto/16 :goto_a3

    :cond_25
    invoke-virtual {p0, p1}, Lorg/ichthys/abyss/ModuleStore;->settingsFile(Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    new-instance v2, Ljava/io/File;

    const-string v4, ".settings"

    invoke-direct {v2, v0, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance v4, Ljava/io/File;

    const-string v5, ".absent"

    invoke-direct {v4, v0, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v5

    new-array v6, v3, [Ljava/nio/file/LinkOption;

    invoke-static {v5, v6}, Ljava/nio/file/Files;->notExists(Ljava/nio/file/Path;[Ljava/nio/file/LinkOption;)Z

    move-result v5

    if-nez v5, :cond_50

    invoke-virtual {v2}, Ljava/io/File;->isFile()Z

    move-result v4

    if-eqz v4, :cond_a3

    invoke-virtual {v2, p1}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v2

    if-nez v2, :cond_7c

    goto :goto_a3

    :cond_50
    invoke-virtual {v4}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v2

    new-array v5, v3, [Ljava/nio/file/LinkOption;

    invoke-static {v2, v5}, Ljava/nio/file/Files;->notExists(Ljava/nio/file/Path;[Ljava/nio/file/LinkOption;)Z

    move-result v2

    if-nez v2, :cond_7c

    invoke-virtual {p1}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v2

    new-array v5, v3, [Ljava/nio/file/LinkOption;

    invoke-static {v2, v5}, Ljava/nio/file/Files;->notExists(Ljava/nio/file/Path;[Ljava/nio/file/LinkOption;)Z

    move-result v2

    if-nez v2, :cond_75

    invoke-virtual {p1}, Ljava/io/File;->isFile()Z

    move-result v2

    if-eqz v2, :cond_a3

    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    move-result v2

    if-nez v2, :cond_75

    goto :goto_a3

    :cond_75
    invoke-virtual {v4}, Ljava/io/File;->delete()Z

    move-result v2

    if-nez v2, :cond_7c

    goto :goto_a3

    :cond_7c
    invoke-virtual {p1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object p1

    invoke-static {p1}, Lorg/ichthys/abyss/ModuleStore;->fsyncDir(Ljava/io/File;)V

    invoke-static {v0}, Lorg/ichthys/abyss/ModuleStore;->fsyncDir(Ljava/io/File;)V

    new-instance p1, Ljava/io/File;

    const-string v2, "install.json"

    invoke-direct {p1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v2

    new-array v3, v3, [Ljava/nio/file/LinkOption;

    invoke-static {v2, v3}, Ljava/nio/file/Files;->notExists(Ljava/nio/file/Path;[Ljava/nio/file/LinkOption;)Z

    move-result v2

    if-nez v2, :cond_ab

    if-eqz p2, :cond_9c

    goto :goto_9d

    :cond_9c
    move-object p1, v0

    :goto_9d
    invoke-virtual {p1, v1}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result p1

    if-nez p1, :cond_a4

    :cond_a3
    :goto_a3
    return-void

    :cond_a4
    invoke-virtual {v1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object p1

    invoke-static {p1}, Lorg/ichthys/abyss/ModuleStore;->fsyncDir(Ljava/io/File;)V

    :cond_ab
    invoke-static {v0}, Lorg/ichthys/abyss/ModuleStore;->deleteTree(Ljava/io/File;)V

    invoke-virtual {p0}, Lorg/ichthys/abyss/ModuleStore;->storeDir()Ljava/io/File;

    move-result-object p0

    invoke-static {p0}, Lorg/ichthys/abyss/ModuleStore;->fsyncDir(Ljava/io/File;)V

    return-void
.end method

.method private repair(Ljava/io/File;)V
    .registers 16

    invoke-virtual {p1}, Ljava/io/File;->list()[Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_8

    goto/16 :goto_fe

    :cond_8
    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_b
    if-ge v3, v1, :cond_fe

    aget-object v4, v0, v3

    new-instance v5, Ljava/io/File;

    invoke-direct {v5, p1, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const-string v6, ".staging-"

    invoke-virtual {v4, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_21

    :cond_1c
    invoke-static {v5}, Lorg/ichthys/abyss/ModuleStore;->deleteTree(Ljava/io/File;)V

    goto/16 :goto_fa

    :cond_21
    const-string v6, ".trash-"

    invoke-virtual {v4, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    const-string v7, ".old-"

    const/4 v8, 0x5

    const/16 v9, 0x2d

    if-eqz v6, :cond_9f

    invoke-virtual {v4, v9}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v6

    const/4 v10, 0x7

    if-le v6, v10, :cond_fa

    add-int/lit8 v11, v6, 0x1

    invoke-virtual {v4, v11}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v11

    const-string v12, "[0-9a-z]+"

    invoke-virtual {v11, v12}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v11

    if-nez v11, :cond_45

    goto/16 :goto_fa

    :cond_45
    invoke-virtual {v4, v10, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    sget-object v6, Lorg/ichthys/abyss/ModuleStore;->ID:Ljava/util/regex/Pattern;

    invoke-virtual {v6, v4}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v6

    invoke-virtual {v6}, Ljava/util/regex/Matcher;->matches()Z

    move-result v6

    if-eqz v6, :cond_fa

    invoke-virtual {v5}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v6

    sget-object v10, Ljava/nio/file/LinkOption;->NOFOLLOW_LINKS:Ljava/nio/file/LinkOption;

    filled-new-array {v10}, [Ljava/nio/file/LinkOption;

    move-result-object v10

    invoke-static {v6, v10}, Ljava/nio/file/Files;->isDirectory(Ljava/nio/file/Path;[Ljava/nio/file/LinkOption;)Z

    move-result v6

    if-nez v6, :cond_67

    goto/16 :goto_fa

    :cond_67
    invoke-direct {p0, v4}, Lorg/ichthys/abyss/ModuleStore;->interrupted(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_6f

    goto/16 :goto_fa

    :cond_6f
    array-length v6, v0

    move v10, v2

    :goto_71
    if-ge v10, v6, :cond_9b

    aget-object v11, v0, v10

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v12, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v13, "-"

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v12

    if-eqz v12, :cond_98

    invoke-virtual {v11, v9}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v11

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v12

    add-int/2addr v12, v8

    if-ne v11, v12, :cond_98

    goto :goto_fa

    :cond_98
    add-int/lit8 v10, v10, 0x1

    goto :goto_71

    :cond_9b
    invoke-direct {p0, v4, v5}, Lorg/ichthys/abyss/ModuleStore;->finishRemoval(Ljava/lang/String;Ljava/io/File;)Z

    goto :goto_fa

    :cond_9f
    const-string v6, ".update-"

    invoke-virtual {v4, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    const-string v10, ".approve-"

    if-nez v6, :cond_dd

    invoke-virtual {v4, v10}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_b0

    goto :goto_dd

    :cond_b0
    invoke-virtual {v4, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_fa

    invoke-virtual {v4, v9}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v6

    invoke-static {v8, v6}, Ljava/lang/Math;->max(II)I

    move-result v6

    invoke-virtual {v4, v8, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    new-instance v6, Ljava/io/File;

    invoke-direct {v6, p1, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    sget-object v7, Lorg/ichthys/abyss/ModuleStore;->ID:Ljava/util/regex/Pattern;

    invoke-virtual {v7, v4}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v4

    invoke-virtual {v4}, Ljava/util/regex/Matcher;->matches()Z

    move-result v4

    if-eqz v4, :cond_1c

    invoke-virtual {v6}, Ljava/io/File;->exists()Z

    move-result v4

    if-nez v4, :cond_1c

    invoke-virtual {v5, v6}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    goto :goto_fa

    :cond_dd
    :goto_dd
    invoke-virtual {v4, v9}, Ljava/lang/String;->indexOf(I)I

    move-result v5

    add-int/lit8 v5, v5, 0x1

    invoke-virtual {v4, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v5

    sget-object v6, Lorg/ichthys/abyss/ModuleStore;->ID:Ljava/util/regex/Pattern;

    invoke-virtual {v6, v5}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v6

    invoke-virtual {v6}, Ljava/util/regex/Matcher;->matches()Z

    move-result v6

    if-eqz v6, :cond_fa

    invoke-virtual {v4, v10}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    invoke-direct {p0, v5, v4}, Lorg/ichthys/abyss/ModuleStore;->recover(Ljava/lang/String;Z)V

    :cond_fa
    :goto_fa
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_b

    :cond_fe
    :goto_fe
    return-void
.end method

.method private requireCurrent(Ljava/lang/String;Lorg/ichthys/abyss/ModuleStore$Installed;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lorg/ichthys/abyss/ModuleStore;->storeDir()Ljava/io/File;

    move-result-object v0

    invoke-direct {p0, v0}, Lorg/ichthys/abyss/ModuleStore;->repair(Ljava/io/File;)V

    invoke-direct {p0, p1}, Lorg/ichthys/abyss/ModuleStore;->interrupted(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_3f

    invoke-virtual {p0, p1}, Lorg/ichthys/abyss/ModuleStore;->get(Ljava/lang/String;)Lorg/ichthys/abyss/ModuleStore$Installed;

    move-result-object v0

    if-nez p2, :cond_2a

    new-instance p2, Ljava/io/File;

    invoke-virtual {p0}, Lorg/ichthys/abyss/ModuleStore;->storeDir()Ljava/io/File;

    move-result-object p0

    invoke-direct {p2, p0, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {p2}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object p0

    const/4 p1, 0x0

    new-array p1, p1, [Ljava/nio/file/LinkOption;

    invoke-static {p0, p1}, Ljava/nio/file/Files;->notExists(Ljava/nio/file/Path;[Ljava/nio/file/LinkOption;)Z

    move-result p0

    if-eqz p0, :cond_37

    goto :goto_36

    :cond_2a
    if-eqz v0, :cond_37

    iget-object p0, p2, Lorg/ichthys/abyss/ModuleStore$Installed;->install:Ljava/util/Map;

    iget-object p1, v0, Lorg/ichthys/abyss/ModuleStore$Installed;->install:Ljava/util/Map;

    invoke-interface {p0, p1}, Ljava/util/Map;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_37

    :goto_36
    return-void

    :cond_37
    new-instance p0, Ljava/io/IOException;

    const-string p1, "module changed since it was opened"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_3f
    new-instance p0, Ljava/io/IOException;

    const-string p1, "module recovery incomplete"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private uninstallLocked(Ljava/lang/String;)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    sget-object v0, Lorg/ichthys/abyss/ModuleStore;->ID:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/regex/Matcher;->matches()Z

    move-result v0

    if-eqz v0, :cond_7a

    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Lorg/ichthys/abyss/ModuleStore;->storeDir()Ljava/io/File;

    move-result-object v1

    invoke-direct {v0, v1, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance v1, Ljava/io/File;

    invoke-virtual {p0}, Lorg/ichthys/abyss/ModuleStore;->storeDir()Ljava/io/File;

    move-result-object v2

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    const/16 v5, 0x24

    invoke-static {v3, v4, v5}, Ljava/lang/Long;->toString(JI)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, ".trash-"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "-"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v0

    if-eqz v0, :cond_66

    invoke-virtual {p0}, Lorg/ichthys/abyss/ModuleStore;->storeDir()Ljava/io/File;

    move-result-object v0

    invoke-static {v0}, Lorg/ichthys/abyss/ModuleStore;->fsyncDir(Ljava/io/File;)V

    invoke-direct {p0, p1, v1}, Lorg/ichthys/abyss/ModuleStore;->finishRemoval(Ljava/lang/String;Ljava/io/File;)Z

    move-result p0

    if-eqz p0, :cond_52

    return-void

    :cond_52
    new-instance p0, Ljava/io/IOException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "can\'t finish removing "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_66
    new-instance p0, Ljava/io/IOException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "can\'t remove "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_7a
    new-instance p0, Ljava/io/IOException;

    const-string p1, "bad id"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static utf8(Ljava/lang/String;)[B
    .registers 2

    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p0, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p0

    return-object p0
.end method

.method static writeAtomic(Ljava/io/File;[B)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v1

    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ".tmp"

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const-string v1, "rw-r-----"

    invoke-static {v0, p1, v1}, Lorg/ichthys/abyss/ModuleStore;->writeFile(Ljava/io/File;[BLjava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result p1

    if-eqz p1, :cond_31

    invoke-virtual {p0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object p0

    invoke-static {p0}, Lorg/ichthys/abyss/ModuleStore;->fsyncDir(Ljava/io/File;)V

    return-void

    :cond_31
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    new-instance p1, Ljava/io/IOException;

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "can\'t replace "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private static writeFile(Ljava/io/File;[BLjava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance v0, Ljava/io/FileOutputStream;

    invoke-direct {v0, p0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    :try_start_5
    invoke-virtual {v0, p1}, Ljava/io/FileOutputStream;->write([B)V

    invoke-virtual {v0}, Ljava/io/FileOutputStream;->getFD()Ljava/io/FileDescriptor;

    move-result-object p1

    invoke-virtual {p1}, Ljava/io/FileDescriptor;->sync()V
    :try_end_f
    .catchall {:try_start_5 .. :try_end_f} :catchall_16

    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V

    invoke-static {p0, p2}, Lorg/ichthys/abyss/ModuleStore;->chmod(Ljava/io/File;Ljava/lang/String;)V

    return-void

    :catchall_16
    move-exception p0

    :try_start_17
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V
    :try_end_1a
    .catchall {:try_start_17 .. :try_end_1a} :catchall_1b

    goto :goto_1f

    :catchall_1b
    move-exception p1

    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1f
    throw p0
.end method

.method private writeSettings(Lorg/ichthys/abyss/ModuleSpec;Ljava/util/Map;)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/ichthys/abyss/ModuleSpec;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "#abyss-settings v1\n# owner app-"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p1, Lorg/ichthys/abyss/ModuleSpec;->id:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", schema sha256 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p1, Lorg/ichthys/abyss/ModuleSpec;->manifest:Ljava/util/Map;

    const-string v2, "settings"

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_21

    new-instance v1, Ljava/util/LinkedHashMap;

    invoke-direct {v1}, Ljava/util/LinkedHashMap;-><init>()V

    goto :goto_27

    :cond_21
    iget-object v1, p1, Lorg/ichthys/abyss/ModuleSpec;->manifest:Ljava/util/Map;

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    :goto_27
    invoke-static {v1}, Lorg/ichthys/abyss/ModJson;->write(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lorg/ichthys/abyss/ModuleStore;->utf8(Ljava/lang/String;)[B

    move-result-object v1

    invoke-static {v1}, Lorg/ichthys/abyss/ModulePackage;->sha256([B)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    const/16 v3, 0x10

    invoke-virtual {v1, v2, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\n# written by Settings \u203a Abyss \u203a Modules; change it there\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p1, Lorg/ichthys/abyss/ModuleSpec;->settings:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_48
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_87

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/ichthys/abyss/ModuleSpec$Setting;

    invoke-virtual {v2}, Lorg/ichthys/abyss/ModuleSpec$Setting;->isSecret()Z

    move-result v3

    if-eqz v3, :cond_5b

    goto :goto_48

    :cond_5b
    if-nez p2, :cond_5f

    const/4 v3, 0x0

    goto :goto_65

    :cond_5f
    iget-object v3, v2, Lorg/ichthys/abyss/ModuleSpec$Setting;->key:Ljava/lang/String;

    invoke-interface {p2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    :goto_65
    if-nez v3, :cond_69

    iget-object v3, v2, Lorg/ichthys/abyss/ModuleSpec$Setting;->def:Ljava/lang/Object;

    :cond_69
    if-nez v3, :cond_6c

    goto :goto_48

    :cond_6c
    iget-object v4, v2, Lorg/ichthys/abyss/ModuleSpec$Setting;->env:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v4, 0x3d

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Lorg/ichthys/abyss/ModuleSpec$Setting;->envValue(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lorg/ichthys/abyss/ModuleStore;->envQuote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v2, 0xa

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_48

    :cond_87
    iget-object p1, p1, Lorg/ichthys/abyss/ModuleSpec;->id:Ljava/lang/String;

    invoke-virtual {p0, p1}, Lorg/ichthys/abyss/ModuleStore;->settingsFile(Ljava/lang/String;)Ljava/io/File;

    move-result-object p0

    invoke-virtual {p0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object p1

    invoke-static {p1}, Lorg/ichthys/abyss/ModuleStore;->mkdirs(Ljava/io/File;)V

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lorg/ichthys/abyss/ModuleStore;->utf8(Ljava/lang/String;)[B

    move-result-object p1

    invoke-static {p0, p1}, Lorg/ichthys/abyss/ModuleStore;->writeAtomic(Ljava/io/File;[B)V

    return-void
.end method

.method private writerChannel()Ljava/nio/channels/FileChannel;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lorg/ichthys/abyss/ModuleStore;->storeDir()Ljava/io/File;

    move-result-object v0

    invoke-static {v0}, Lorg/ichthys/abyss/ModuleStore;->mkdirs(Ljava/io/File;)V

    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Lorg/ichthys/abyss/ModuleStore;->storeDir()Ljava/io/File;

    move-result-object p0

    const-string v1, ".writer"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->createNewFile()Z

    move-result p0

    if-eqz p0, :cond_1d

    const-string p0, "rw-rw----"

    invoke-static {v0, p0}, Lorg/ichthys/abyss/ModuleStore;->chmod(Ljava/io/File;Ljava/lang/String;)V

    :cond_1d
    invoke-virtual {v0}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object p0

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/nio/file/OpenOption;

    const/4 v1, 0x0

    sget-object v2, Ljava/nio/file/StandardOpenOption;->WRITE:Ljava/nio/file/StandardOpenOption;

    aput-object v2, v0, v1

    const/4 v1, 0x1

    sget-object v2, Ljava/nio/file/LinkOption;->NOFOLLOW_LINKS:Ljava/nio/file/LinkOption;

    aput-object v2, v0, v1

    invoke-static {p0, v0}, Ljava/nio/channels/FileChannel;->open(Ljava/nio/file/Path;[Ljava/nio/file/OpenOption;)Ljava/nio/channels/FileChannel;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method get(Ljava/lang/String;)Lorg/ichthys/abyss/ModuleStore$Installed;
    .registers 8

    sget-object v0, Lorg/ichthys/abyss/ModuleStore;->ID:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/regex/Matcher;->matches()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_e

    return-object v1

    :cond_e
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Lorg/ichthys/abyss/ModuleStore;->storeDir()Ljava/io/File;

    move-result-object p0

    invoke-direct {v0, p0, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    :try_start_17
    new-instance p0, Ljava/io/File;

    const-string v2, "install.json"

    invoke-direct {p0, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {p0}, Lorg/ichthys/abyss/ModuleStore;->read(Ljava/io/File;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lorg/ichthys/abyss/ModJson;->parse(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3}, Lorg/ichthys/abyss/ModJson;->map(Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v3

    new-instance v4, Ljava/io/File;

    const-string v5, "manifest.json"

    invoke-direct {v4, v0, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v4}, Lorg/ichthys/abyss/ModuleStore;->read(Ljava/io/File;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lorg/ichthys/abyss/ModJson;->parse(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    invoke-static {v4}, Lorg/ichthys/abyss/ModJson;->map(Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v4

    if-eqz v3, :cond_5e

    if-eqz v4, :cond_5e

    const-string v5, "id"

    invoke-static {v3, v5}, Lorg/ichthys/abyss/ModJson;->str(Ljava/util/Map;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_5e

    invoke-static {p0}, Lorg/ichthys/abyss/ModuleStore;->read(Ljava/io/File;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_58

    goto :goto_5e

    :cond_58
    new-instance p0, Lorg/ichthys/abyss/ModuleStore$Installed;

    invoke-direct {p0, p1, v0, v4, v3}, Lorg/ichthys/abyss/ModuleStore$Installed;-><init>(Ljava/lang/String;Ljava/io/File;Ljava/util/Map;Ljava/util/Map;)V
    :try_end_5d
    .catch Ljava/lang/RuntimeException; {:try_start_17 .. :try_end_5d} :catch_5e

    return-object p0

    :catch_5e
    :cond_5e
    :goto_5e
    return-object v1
.end method

.method install(Lorg/ichthys/abyss/ModulePackage;Lorg/ichthys/abyss/ModuleSpec;Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;JLorg/ichthys/abyss/ModuleStore$Installed;)V
    .registers 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/ichthys/abyss/ModulePackage;",
            "Lorg/ichthys/abyss/ModuleSpec;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "J",
            "Lorg/ichthys/abyss/ModuleStore$Installed;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    sget-object v0, Lorg/ichthys/abyss/ModuleStore;->WRITER:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    :try_start_5
    invoke-direct {p0}, Lorg/ichthys/abyss/ModuleStore;->writerChannel()Ljava/nio/channels/FileChannel;

    move-result-object v1
    :try_end_9
    .catchall {:try_start_5 .. :try_end_9} :catchall_2b

    :try_start_9
    invoke-virtual {v1}, Ljava/nio/channels/FileChannel;->lock()Ljava/nio/channels/FileLock;

    iget-object v2, p2, Lorg/ichthys/abyss/ModuleSpec;->id:Ljava/lang/String;

    invoke-direct {p0, v2, p8}, Lorg/ichthys/abyss/ModuleStore;->requireCurrent(Ljava/lang/String;Lorg/ichthys/abyss/ModuleStore$Installed;)V

    invoke-direct/range {p0 .. p7}, Lorg/ichthys/abyss/ModuleStore;->installLocked(Lorg/ichthys/abyss/ModulePackage;Lorg/ichthys/abyss/ModuleSpec;Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;J)V
    :try_end_14
    .catchall {:try_start_9 .. :try_end_14} :catchall_1d

    if-eqz v1, :cond_19

    :try_start_16
    invoke-virtual {v1}, Ljava/nio/channels/FileChannel;->close()V
    :try_end_19
    .catchall {:try_start_16 .. :try_end_19} :catchall_2b

    :cond_19
    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    return-void

    :catchall_1d
    move-exception v0

    move-object p0, v0

    if-eqz v1, :cond_2a

    :try_start_21
    invoke-virtual {v1}, Ljava/nio/channels/FileChannel;->close()V
    :try_end_24
    .catchall {:try_start_21 .. :try_end_24} :catchall_25

    goto :goto_2a

    :catchall_25
    move-exception v0

    move-object p1, v0

    :try_start_27
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_2a
    :goto_2a
    throw p0
    :try_end_2b
    .catchall {:try_start_27 .. :try_end_2b} :catchall_2b

    :catchall_2b
    move-exception v0

    move-object p0, v0

    sget-object p1, Lorg/ichthys/abyss/ModuleStore;->WRITER:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    throw p0
.end method

.method list()Ljava/util/List;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/ichthys/abyss/ModuleStore$Installed;",
            ">;"
        }
    .end annotation

    invoke-virtual {p0}, Lorg/ichthys/abyss/ModuleStore;->storeDir()Ljava/io/File;

    move-result-object v0

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result v2

    if-eqz v2, :cond_48

    sget-object v2, Lorg/ichthys/abyss/ModuleStore;->WRITER:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v2}, Ljava/util/concurrent/locks/ReentrantLock;->isHeldByCurrentThread()Z

    move-result v3

    if-nez v3, :cond_48

    invoke-virtual {v2}, Ljava/util/concurrent/locks/ReentrantLock;->tryLock()Z

    move-result v3

    if-eqz v3, :cond_48

    :try_start_1d
    invoke-direct {p0}, Lorg/ichthys/abyss/ModuleStore;->writerChannel()Ljava/nio/channels/FileChannel;

    move-result-object v3
    :try_end_21
    .catch Ljava/io/IOException; {:try_start_1d .. :try_end_21} :catch_43
    .catchall {:try_start_1d .. :try_end_21} :catchall_3c

    :try_start_21
    invoke-virtual {v3}, Ljava/nio/channels/FileChannel;->tryLock()Ljava/nio/channels/FileLock;

    move-result-object v4

    if-eqz v4, :cond_2a

    invoke-direct {p0, v0}, Lorg/ichthys/abyss/ModuleStore;->repair(Ljava/io/File;)V
    :try_end_2a
    .catchall {:try_start_21 .. :try_end_2a} :catchall_30

    :cond_2a
    if-eqz v3, :cond_45

    :try_start_2c
    invoke-virtual {v3}, Ljava/nio/channels/FileChannel;->close()V
    :try_end_2f
    .catch Ljava/io/IOException; {:try_start_2c .. :try_end_2f} :catch_43
    .catchall {:try_start_2c .. :try_end_2f} :catchall_3c

    goto :goto_45

    :catchall_30
    move-exception v2

    if-eqz v3, :cond_3b

    :try_start_33
    invoke-virtual {v3}, Ljava/nio/channels/FileChannel;->close()V
    :try_end_36
    .catchall {:try_start_33 .. :try_end_36} :catchall_37

    goto :goto_3b

    :catchall_37
    move-exception v3

    :try_start_38
    invoke-virtual {v2, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_3b
    :goto_3b
    throw v2
    :try_end_3c
    .catch Ljava/io/IOException; {:try_start_38 .. :try_end_3c} :catch_43
    .catchall {:try_start_38 .. :try_end_3c} :catchall_3c

    :catchall_3c
    move-exception p0

    sget-object v0, Lorg/ichthys/abyss/ModuleStore;->WRITER:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    throw p0

    :catch_43
    sget-object v2, Lorg/ichthys/abyss/ModuleStore;->WRITER:Ljava/util/concurrent/locks/ReentrantLock;

    :cond_45
    :goto_45
    invoke-virtual {v2}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    :cond_48
    invoke-virtual {v0}, Ljava/io/File;->list()[Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_4f

    return-object v1

    :cond_4f
    array-length v2, v0

    const/4 v3, 0x0

    :goto_51
    if-ge v3, v2, :cond_76

    aget-object v4, v0, v3

    const-string v5, "."

    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_73

    sget-object v5, Lorg/ichthys/abyss/ModuleStore;->ID:Ljava/util/regex/Pattern;

    invoke-virtual {v5, v4}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v5

    invoke-virtual {v5}, Ljava/util/regex/Matcher;->matches()Z

    move-result v5

    if-nez v5, :cond_6a

    goto :goto_73

    :cond_6a
    invoke-virtual {p0, v4}, Lorg/ichthys/abyss/ModuleStore;->get(Ljava/lang/String;)Lorg/ichthys/abyss/ModuleStore$Installed;

    move-result-object v4

    if-eqz v4, :cond_73

    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_73
    :goto_73
    add-int/lit8 v3, v3, 0x1

    goto :goto_51

    :cond_76
    new-instance p0, Lorg/ichthys/abyss/ModuleStore$$ExternalSyntheticLambda0;

    invoke-direct {p0}, Lorg/ichthys/abyss/ModuleStore$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {v1, p0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    return-object v1
.end method

.method readSettings(Lorg/ichthys/abyss/ModuleSpec;)Ljava/util/Map;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/ichthys/abyss/ModuleSpec;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    sget-object v0, Lorg/ichthys/abyss/ModuleStore;->WRITER:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->isHeldByCurrentThread()Z

    move-result v1

    const-string v2, "module update in progress"

    if-nez v1, :cond_57

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->tryLock()Z

    move-result v1

    if-eqz v1, :cond_57

    :try_start_10
    invoke-direct {p0}, Lorg/ichthys/abyss/ModuleStore;->writerChannel()Ljava/nio/channels/FileChannel;

    move-result-object v1
    :try_end_14
    .catch Ljava/io/IOException; {:try_start_10 .. :try_end_14} :catch_47
    .catchall {:try_start_10 .. :try_end_14} :catchall_50

    :try_start_14
    invoke-virtual {v1}, Ljava/nio/channels/FileChannel;->tryLock()Ljava/nio/channels/FileLock;

    move-result-object v3

    if-eqz v3, :cond_35

    iget-object v3, p1, Lorg/ichthys/abyss/ModuleSpec;->id:Ljava/lang/String;

    invoke-direct {p0, v3}, Lorg/ichthys/abyss/ModuleStore;->interrupted(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_2f

    invoke-direct {p0, p1}, Lorg/ichthys/abyss/ModuleStore;->readSettingsLocked(Lorg/ichthys/abyss/ModuleSpec;)Ljava/util/Map;

    move-result-object p0
    :try_end_26
    .catchall {:try_start_14 .. :try_end_26} :catchall_3b

    if-eqz v1, :cond_2b

    :try_start_28
    invoke-virtual {v1}, Ljava/nio/channels/FileChannel;->close()V
    :try_end_2b
    .catch Ljava/io/IOException; {:try_start_28 .. :try_end_2b} :catch_47
    .catchall {:try_start_28 .. :try_end_2b} :catchall_50

    :cond_2b
    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    return-object p0

    :cond_2f
    :try_start_2f
    new-instance p0, Ljava/lang/IllegalStateException;

    invoke-direct {p0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_35
    new-instance p0, Ljava/lang/IllegalStateException;

    invoke-direct {p0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_3b
    .catchall {:try_start_2f .. :try_end_3b} :catchall_3b

    :catchall_3b
    move-exception p0

    if-eqz v1, :cond_46

    :try_start_3e
    invoke-virtual {v1}, Ljava/nio/channels/FileChannel;->close()V
    :try_end_41
    .catchall {:try_start_3e .. :try_end_41} :catchall_42

    goto :goto_46

    :catchall_42
    move-exception p1

    :try_start_43
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_46
    :goto_46
    throw p0
    :try_end_47
    .catch Ljava/io/IOException; {:try_start_43 .. :try_end_47} :catch_47
    .catchall {:try_start_43 .. :try_end_47} :catchall_50

    :catch_47
    move-exception p0

    :try_start_48
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "cannot read module settings"

    invoke-direct {p1, v0, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p1
    :try_end_50
    .catchall {:try_start_48 .. :try_end_50} :catchall_50

    :catchall_50
    move-exception p0

    sget-object p1, Lorg/ichthys/abyss/ModuleStore;->WRITER:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    throw p0

    :cond_57
    new-instance p0, Ljava/lang/IllegalStateException;

    invoke-direct {p0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method save(Lorg/ichthys/abyss/ModuleStore$Installed;Lorg/ichthys/abyss/ModuleSpec;Ljava/util/Map;Ljava/util/Map;ZJ)V
    .registers 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/ichthys/abyss/ModuleStore$Installed;",
            "Lorg/ichthys/abyss/ModuleSpec;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;ZJ)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    sget-object v0, Lorg/ichthys/abyss/ModuleStore;->WRITER:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    :try_start_5
    invoke-direct {p0}, Lorg/ichthys/abyss/ModuleStore;->writerChannel()Ljava/nio/channels/FileChannel;

    move-result-object v1
    :try_end_9
    .catchall {:try_start_5 .. :try_end_9} :catchall_4a

    :try_start_9
    invoke-virtual {v1}, Ljava/nio/channels/FileChannel;->lock()Ljava/nio/channels/FileLock;

    iget-object v2, p2, Lorg/ichthys/abyss/ModuleSpec;->id:Ljava/lang/String;

    invoke-direct {p0, v2, p1}, Lorg/ichthys/abyss/ModuleStore;->requireCurrent(Ljava/lang/String;Lorg/ichthys/abyss/ModuleStore$Installed;)V

    invoke-direct {p0, p2}, Lorg/ichthys/abyss/ModuleStore;->readSettingsLocked(Lorg/ichthys/abyss/ModuleSpec;)Ljava/util/Map;

    move-result-object v2

    invoke-interface {v2, p3}, Ljava/util/Map;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_34

    move-object v2, p0

    if-eqz p5, :cond_26

    move-object v3, p1

    move-object v4, p2

    move-object v5, p4

    move-wide v6, p6

    invoke-direct/range {v2 .. v7}, Lorg/ichthys/abyss/ModuleStore;->approveNet(Lorg/ichthys/abyss/ModuleStore$Installed;Lorg/ichthys/abyss/ModuleSpec;Ljava/util/Map;J)V

    goto :goto_2b

    :cond_26
    move-object v4, p2

    move-object v5, p4

    invoke-direct {v2, v4, v5}, Lorg/ichthys/abyss/ModuleStore;->writeSettings(Lorg/ichthys/abyss/ModuleSpec;Ljava/util/Map;)V
    :try_end_2b
    .catchall {:try_start_9 .. :try_end_2b} :catchall_3c

    :goto_2b
    if-eqz v1, :cond_30

    :try_start_2d
    invoke-virtual {v1}, Ljava/nio/channels/FileChannel;->close()V
    :try_end_30
    .catchall {:try_start_2d .. :try_end_30} :catchall_4a

    :cond_30
    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    return-void

    :cond_34
    :try_start_34
    new-instance p0, Ljava/io/IOException;

    const-string p1, "settings changed since the form was opened"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_3c
    .catchall {:try_start_34 .. :try_end_3c} :catchall_3c

    :catchall_3c
    move-exception v0

    move-object p0, v0

    if-eqz v1, :cond_49

    :try_start_40
    invoke-virtual {v1}, Ljava/nio/channels/FileChannel;->close()V
    :try_end_43
    .catchall {:try_start_40 .. :try_end_43} :catchall_44

    goto :goto_49

    :catchall_44
    move-exception v0

    move-object p1, v0

    :try_start_46
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_49
    :goto_49
    throw p0
    :try_end_4a
    .catchall {:try_start_46 .. :try_end_4a} :catchall_4a

    :catchall_4a
    move-exception v0

    move-object p0, v0

    sget-object p1, Lorg/ichthys/abyss/ModuleStore;->WRITER:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    throw p0
.end method

.method settingsFile(Ljava/lang/String;)Ljava/io/File;
    .registers 5

    new-instance v0, Ljava/io/File;

    iget-object p0, p0, Lorg/ichthys/abyss/ModuleStore;->mRoot:Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "conf/settings/app-"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ".env"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p0, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method storeDir()Ljava/io/File;
    .registers 3

    new-instance v0, Ljava/io/File;

    iget-object p0, p0, Lorg/ichthys/abyss/ModuleStore;->mRoot:Ljava/io/File;

    const-string v1, "store"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method uninstall(Lorg/ichthys/abyss/ModuleStore$Installed;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    sget-object v0, Lorg/ichthys/abyss/ModuleStore;->WRITER:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    :try_start_5
    invoke-direct {p0}, Lorg/ichthys/abyss/ModuleStore;->writerChannel()Ljava/nio/channels/FileChannel;

    move-result-object v1
    :try_end_9
    .catchall {:try_start_5 .. :try_end_9} :catchall_2b

    :try_start_9
    invoke-virtual {v1}, Ljava/nio/channels/FileChannel;->lock()Ljava/nio/channels/FileLock;

    iget-object v2, p1, Lorg/ichthys/abyss/ModuleStore$Installed;->id:Ljava/lang/String;

    invoke-direct {p0, v2, p1}, Lorg/ichthys/abyss/ModuleStore;->requireCurrent(Ljava/lang/String;Lorg/ichthys/abyss/ModuleStore$Installed;)V

    iget-object p1, p1, Lorg/ichthys/abyss/ModuleStore$Installed;->id:Ljava/lang/String;

    invoke-direct {p0, p1}, Lorg/ichthys/abyss/ModuleStore;->uninstallLocked(Ljava/lang/String;)V
    :try_end_16
    .catchall {:try_start_9 .. :try_end_16} :catchall_1f

    if-eqz v1, :cond_1b

    :try_start_18
    invoke-virtual {v1}, Ljava/nio/channels/FileChannel;->close()V
    :try_end_1b
    .catchall {:try_start_18 .. :try_end_1b} :catchall_2b

    :cond_1b
    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    return-void

    :catchall_1f
    move-exception p0

    if-eqz v1, :cond_2a

    :try_start_22
    invoke-virtual {v1}, Ljava/nio/channels/FileChannel;->close()V
    :try_end_25
    .catchall {:try_start_22 .. :try_end_25} :catchall_26

    goto :goto_2a

    :catchall_26
    move-exception p1

    :try_start_27
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_2a
    :goto_2a
    throw p0
    :try_end_2b
    .catchall {:try_start_27 .. :try_end_2b} :catchall_2b

    :catchall_2b
    move-exception p0

    sget-object p1, Lorg/ichthys/abyss/ModuleStore;->WRITER:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    throw p0
.end method
