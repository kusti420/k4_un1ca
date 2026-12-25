.class public final Lcom/samsung/android/settings/applications/cachedb/K4AppLabels;
.super Ljava/lang/Object;
.source "K4AppLabels.java"


# static fields
.field private static final FILE:Ljava/lang/String; = "k4_app_labels"

.field private static final MAX:I = 0x4e20

.field private static final TAG:Ljava/lang/String; = "K4AppLabels"

.field private static final VERSION:I = 0x1

.field private static sRun:Lcom/samsung/android/settings/applications/cachedb/K4AppLabels;


# instance fields
.field private final mFile:Ljava/io/File;

.field private final mHead:Ljava/lang/String;

.field private final mNew:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final mOld:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private mReused:I


# direct methods
.method private constructor <init>(Landroid/content/Context;)V
    .registers 5

    .line 49
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 43
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/samsung/android/settings/applications/cachedb/K4AppLabels;->mOld:Ljava/util/Map;

    .line 44
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/samsung/android/settings/applications/cachedb/K4AppLabels;->mNew:Ljava/util/Map;

    .line 50
    new-instance v0, Ljava/io/File;

    invoke-virtual {p1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p1

    const-string v1, "k4_app_labels"

    invoke-direct {v0, p1, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/samsung/android/settings/applications/cachedb/K4AppLabels;->mFile:Ljava/io/File;

    .line 51
    const-string p1, "sys.knox.app_name_change"

    const/4 v0, 0x0

    invoke-static {p1, v0}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_29

    const/4 p1, 0x0

    goto :goto_54

    .line 52
    :cond_29
    sget-object p1, Landroid/os/Build;->DISPLAY:Ljava/lang/String;

    sget-object v0, Landroid/os/Build$VERSION;->INCREMENTAL:Ljava/lang/String;

    invoke-static {}, Landroid/os/LocaleList;->getDefault()Landroid/os/LocaleList;

    move-result-object v1

    invoke-virtual {v1}, Landroid/os/LocaleList;->toLanguageTags()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v2, "|"

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_54
    iput-object p1, p0, Lcom/samsung/android/settings/applications/cachedb/K4AppLabels;->mHead:Ljava/lang/String;

    .line 53
    iget-object p1, p0, Lcom/samsung/android/settings/applications/cachedb/K4AppLabels;->mHead:Ljava/lang/String;

    if-eqz p1, :cond_5d

    invoke-direct {p0}, Lcom/samsung/android/settings/applications/cachedb/K4AppLabels;->read()V

    .line 54
    :cond_5d
    return-void
.end method

.method public static begin(Landroid/content/Context;)V
    .registers 3

    .line 58
    const/4 v0, 0x0

    sput-object v0, Lcom/samsung/android/settings/applications/cachedb/K4AppLabels;->sRun:Lcom/samsung/android/settings/applications/cachedb/K4AppLabels;

    .line 60
    :try_start_3
    new-instance v0, Lcom/samsung/android/settings/applications/cachedb/K4AppLabels;

    invoke-direct {v0, p0}, Lcom/samsung/android/settings/applications/cachedb/K4AppLabels;-><init>(Landroid/content/Context;)V

    sput-object v0, Lcom/samsung/android/settings/applications/cachedb/K4AppLabels;->sRun:Lcom/samsung/android/settings/applications/cachedb/K4AppLabels;
    :try_end_a
    .catch Ljava/lang/RuntimeException; {:try_start_3 .. :try_end_a} :catch_b

    .line 63
    goto :goto_28

    .line 61
    :catch_b
    move-exception p0

    .line 62
    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "off for this run: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "K4AppLabels"

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 64
    :goto_28
    return-void
.end method

.method public static end()V
    .registers 4

    .line 87
    sget-object v0, Lcom/samsung/android/settings/applications/cachedb/K4AppLabels;->sRun:Lcom/samsung/android/settings/applications/cachedb/K4AppLabels;

    .line 88
    const/4 v1, 0x0

    sput-object v1, Lcom/samsung/android/settings/applications/cachedb/K4AppLabels;->sRun:Lcom/samsung/android/settings/applications/cachedb/K4AppLabels;

    .line 89
    if-eqz v0, :cond_55

    iget-object v1, v0, Lcom/samsung/android/settings/applications/cachedb/K4AppLabels;->mHead:Ljava/lang/String;

    if-nez v1, :cond_c

    goto :goto_55

    .line 90
    :cond_c
    iget v1, v0, Lcom/samsung/android/settings/applications/cachedb/K4AppLabels;->mReused:I

    iget-object v2, v0, Lcom/samsung/android/settings/applications/cachedb/K4AppLabels;->mNew:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->size()I

    move-result v2

    iget v3, v0, Lcom/samsung/android/settings/applications/cachedb/K4AppLabels;->mReused:I

    sub-int/2addr v2, v3

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " names kept, "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " read"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "K4AppLabels"

    invoke-static {v2, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 91
    iget v1, v0, Lcom/samsung/android/settings/applications/cachedb/K4AppLabels;->mReused:I

    iget-object v2, v0, Lcom/samsung/android/settings/applications/cachedb/K4AppLabels;->mNew:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->size()I

    move-result v2

    if-ne v1, v2, :cond_51

    iget-object v1, v0, Lcom/samsung/android/settings/applications/cachedb/K4AppLabels;->mNew:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->size()I

    move-result v1

    iget-object v2, v0, Lcom/samsung/android/settings/applications/cachedb/K4AppLabels;->mOld:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->size()I

    move-result v2

    if-eq v1, v2, :cond_54

    :cond_51
    invoke-direct {v0}, Lcom/samsung/android/settings/applications/cachedb/K4AppLabels;->write()V

    .line 92
    :cond_54
    return-void

    .line 89
    :cond_55
    :goto_55
    return-void
.end method

.method private static file(Ljava/lang/StringBuilder;Ljava/lang/String;)Z
    .registers 7

    .line 108
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 109
    invoke-virtual {v0}, Ljava/io/File;->lastModified()J

    move-result-wide v1

    .line 110
    const-wide/16 v3, 0x0

    cmp-long v3, v1, v3

    if-nez v3, :cond_11

    const/4 p0, 0x0

    return p0

    .line 111
    :cond_11
    const/16 v3, 0x7c

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const/16 p1, 0x2c

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 112
    const/4 p0, 0x1

    return p0
.end method

.method private static key(Landroid/content/pm/ApplicationInfo;)Ljava/lang/String;
    .registers 8

    .line 96
    iget-object v0, p0, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    const/4 v1, 0x0

    if-eqz v0, :cond_6a

    iget-object v0, p0, Landroid/content/pm/ApplicationInfo;->sourceDir:Ljava/lang/String;

    if-eqz v0, :cond_6a

    iget v0, p0, Landroid/content/pm/ApplicationInfo;->labelRes:I

    if-eqz v0, :cond_6a

    iget-object v0, p0, Landroid/content/pm/ApplicationInfo;->nonLocalizedLabel:Ljava/lang/CharSequence;

    if-eqz v0, :cond_12

    goto :goto_6a

    .line 97
    :cond_12
    new-instance v0, Ljava/lang/StringBuilder;

    const/16 v2, 0xa0

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 98
    iget v2, p0, Landroid/content/pm/ApplicationInfo;->labelRes:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const/16 v3, 0x7c

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-wide v4, p0, Landroid/content/pm/ApplicationInfo;->longVersionCode:J

    invoke-virtual {v2, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 99
    iget-object v2, p0, Landroid/content/pm/ApplicationInfo;->sourceDir:Ljava/lang/String;

    invoke-static {v0, v2}, Lcom/samsung/android/settings/applications/cachedb/K4AppLabels;->file(Ljava/lang/StringBuilder;Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_33

    return-object v1

    .line 100
    :cond_33
    iget-object v2, p0, Landroid/content/pm/ApplicationInfo;->splitSourceDirs:[Ljava/lang/String;

    if-eqz v2, :cond_49

    .line 101
    iget-object v2, p0, Landroid/content/pm/ApplicationInfo;->splitSourceDirs:[Ljava/lang/String;

    array-length v4, v2

    const/4 v5, 0x0

    :goto_3b
    if-ge v5, v4, :cond_49

    aget-object v6, v2, v5

    invoke-static {v0, v6}, Lcom/samsung/android/settings/applications/cachedb/K4AppLabels;->file(Ljava/lang/StringBuilder;Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_46

    return-object v1

    :cond_46
    add-int/lit8 v5, v5, 0x1

    goto :goto_3b

    .line 103
    :cond_49
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroid/content/pm/ApplicationInfo;->resourceDirs:[Ljava/lang/String;

    invoke-static {v1}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object p0, p0, Landroid/content/pm/ApplicationInfo;->overlayPaths:[Ljava/lang/String;

    .line 104
    invoke-static {p0}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 103
    return-object p0

    .line 96
    :cond_6a
    :goto_6a
    return-object v1
.end method

.method public static label(Landroid/content/pm/ApplicationInfo;Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;
    .registers 6

    .line 68
    sget-object v0, Lcom/samsung/android/settings/applications/cachedb/K4AppLabels;->sRun:Lcom/samsung/android/settings/applications/cachedb/K4AppLabels;

    .line 69
    if-eqz v0, :cond_d

    iget-object v1, v0, Lcom/samsung/android/settings/applications/cachedb/K4AppLabels;->mHead:Ljava/lang/String;

    if-eqz v1, :cond_d

    invoke-static {p0}, Lcom/samsung/android/settings/applications/cachedb/K4AppLabels;->key(Landroid/content/pm/ApplicationInfo;)Ljava/lang/String;

    move-result-object v1

    goto :goto_e

    :cond_d
    const/4 v1, 0x0

    .line 70
    :goto_e
    if-nez v1, :cond_15

    invoke-virtual {p0, p1}, Landroid/content/pm/ApplicationInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;

    move-result-object p0

    return-object p0

    .line 71
    :cond_15
    iget-object v2, v0, Lcom/samsung/android/settings/applications/cachedb/K4AppLabels;->mOld:Ljava/util/Map;

    iget-object v3, p0, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Ljava/lang/String;

    .line 72
    if-eqz v2, :cond_3a

    const/4 v3, 0x0

    aget-object v3, v2, v3

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3a

    .line 73
    iget p1, v0, Lcom/samsung/android/settings/applications/cachedb/K4AppLabels;->mReused:I

    const/4 v1, 0x1

    add-int/2addr p1, v1

    iput p1, v0, Lcom/samsung/android/settings/applications/cachedb/K4AppLabels;->mReused:I

    .line 74
    iget-object p1, v0, Lcom/samsung/android/settings/applications/cachedb/K4AppLabels;->mNew:Ljava/util/Map;

    iget-object p0, p0, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    invoke-interface {p1, p0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 75
    aget-object p0, v2, v1

    return-object p0

    .line 77
    :cond_3a
    invoke-virtual {p0, p1}, Landroid/content/pm/ApplicationInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;

    move-result-object p1

    .line 79
    if-eqz p1, :cond_5b

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_5b

    .line 80
    iget-object v0, v0, Lcom/samsung/android/settings/applications/cachedb/K4AppLabels;->mNew:Ljava/util/Map;

    iget-object p0, p0, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v2

    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, p0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 82
    :cond_5b
    return-object p1
.end method

.method private read()V
    .registers 8

    .line 116
    iget-object v0, p0, Lcom/samsung/android/settings/applications/cachedb/K4AppLabels;->mFile:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_9

    return-void

    .line 117
    :cond_9
    :try_start_9
    new-instance v0, Ljava/io/DataInputStream;

    new-instance v1, Ljava/io/BufferedInputStream;

    new-instance v2, Ljava/io/FileInputStream;

    iget-object v3, p0, Lcom/samsung/android/settings/applications/cachedb/K4AppLabels;->mFile:Ljava/io/File;

    invoke-direct {v2, v3}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    const v3, 0x8000

    invoke-direct {v1, v2, v3}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;I)V

    invoke-direct {v0, v1}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V
    :try_end_1d
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_1d} :catch_79

    .line 118
    :try_start_1d
    invoke-virtual {v0}, Ljava/io/DataInputStream;->readInt()I

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_6b

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readUTF()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/samsung/android/settings/applications/cachedb/K4AppLabels;->mHead:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_31

    goto :goto_6b

    .line 119
    :cond_31
    invoke-virtual {v0}, Ljava/io/DataInputStream;->readInt()I

    move-result v1

    .line 120
    if-ltz v1, :cond_67

    const/16 v2, 0x4e20

    if-le v1, v2, :cond_3c

    goto :goto_67

    .line 121
    :cond_3c
    const/4 v2, 0x0

    :goto_3d
    if-ge v2, v1, :cond_57

    iget-object v3, p0, Lcom/samsung/android/settings/applications/cachedb/K4AppLabels;->mOld:Ljava/util/Map;

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readUTF()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readUTF()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readUTF()Ljava/lang/String;

    move-result-object v6

    filled-new-array {v5, v6}, [Ljava/lang/String;

    move-result-object v5

    invoke-interface {v3, v4, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v2, v2, 0x1

    goto :goto_3d

    .line 122
    :cond_57
    invoke-virtual {v0}, Ljava/io/DataInputStream;->readInt()I

    move-result v2

    not-int v1, v1

    if-eq v2, v1, :cond_63

    iget-object v1, p0, Lcom/samsung/android/settings/applications/cachedb/K4AppLabels;->mOld:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->clear()V
    :try_end_63
    .catchall {:try_start_1d .. :try_end_63} :catchall_6f

    .line 123
    :cond_63
    :try_start_63
    invoke-virtual {v0}, Ljava/io/DataInputStream;->close()V

    .line 126
    goto :goto_9b

    .line 123
    :cond_67
    :goto_67
    invoke-virtual {v0}, Ljava/io/DataInputStream;->close()V

    .line 120
    return-void

    .line 123
    :cond_6b
    :goto_6b
    invoke-virtual {v0}, Ljava/io/DataInputStream;->close()V
    :try_end_6e
    .catch Ljava/lang/Exception; {:try_start_63 .. :try_end_6e} :catch_79

    .line 118
    return-void

    .line 117
    :catchall_6f
    move-exception v1

    :try_start_70
    invoke-virtual {v0}, Ljava/io/DataInputStream;->close()V
    :try_end_73
    .catchall {:try_start_70 .. :try_end_73} :catchall_74

    goto :goto_78

    :catchall_74
    move-exception v0

    :try_start_75
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_78
    throw v1
    :try_end_79
    .catch Ljava/lang/Exception; {:try_start_75 .. :try_end_79} :catch_79

    .line 123
    :catch_79
    move-exception v0

    .line 124
    iget-object v1, p0, Lcom/samsung/android/settings/applications/cachedb/K4AppLabels;->mOld:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->clear()V

    .line 125
    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "names not read: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "K4AppLabels"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 127
    :goto_9b
    return-void
.end method

.method private write()V
    .registers 9

    .line 130
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/samsung/android/settings/applications/cachedb/K4AppLabels;->mFile:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "."

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 132
    :try_start_26
    new-instance v1, Ljava/io/FileOutputStream;

    invoke-direct {v1, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_2b
    .catch Ljava/lang/Exception; {:try_start_26 .. :try_end_2b} :catch_c0

    .line 133
    :try_start_2b
    new-instance v2, Ljava/io/DataOutputStream;

    new-instance v3, Ljava/io/BufferedOutputStream;

    const v4, 0x8000

    invoke-direct {v3, v1, v4}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;I)V

    invoke-direct {v2, v3}, Ljava/io/DataOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_38
    .catchall {:try_start_2b .. :try_end_38} :catchall_b6

    .line 134
    const/4 v3, 0x1

    :try_start_39
    invoke-virtual {v2, v3}, Ljava/io/DataOutputStream;->writeInt(I)V

    .line 135
    iget-object v4, p0, Lcom/samsung/android/settings/applications/cachedb/K4AppLabels;->mHead:Ljava/lang/String;

    invoke-virtual {v2, v4}, Ljava/io/DataOutputStream;->writeUTF(Ljava/lang/String;)V

    .line 136
    iget-object v4, p0, Lcom/samsung/android/settings/applications/cachedb/K4AppLabels;->mNew:Ljava/util/Map;

    invoke-interface {v4}, Ljava/util/Map;->size()I

    move-result v4

    invoke-virtual {v2, v4}, Ljava/io/DataOutputStream;->writeInt(I)V

    .line 137
    iget-object v4, p0, Lcom/samsung/android/settings/applications/cachedb/K4AppLabels;->mNew:Ljava/util/Map;

    invoke-interface {v4}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_54
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_81

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/Map$Entry;

    .line 138
    invoke-interface {v5}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-virtual {v2, v6}, Ljava/io/DataOutputStream;->writeUTF(Ljava/lang/String;)V

    .line 139
    invoke-interface {v5}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [Ljava/lang/String;

    const/4 v7, 0x0

    aget-object v6, v6, v7

    invoke-virtual {v2, v6}, Ljava/io/DataOutputStream;->writeUTF(Ljava/lang/String;)V

    .line 140
    invoke-interface {v5}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [Ljava/lang/String;

    aget-object v5, v5, v3

    invoke-virtual {v2, v5}, Ljava/io/DataOutputStream;->writeUTF(Ljava/lang/String;)V

    .line 141
    goto :goto_54

    .line 142
    :cond_81
    iget-object v3, p0, Lcom/samsung/android/settings/applications/cachedb/K4AppLabels;->mNew:Ljava/util/Map;

    invoke-interface {v3}, Ljava/util/Map;->size()I

    move-result v3

    not-int v3, v3

    invoke-virtual {v2, v3}, Ljava/io/DataOutputStream;->writeInt(I)V

    .line 143
    invoke-virtual {v2}, Ljava/io/DataOutputStream;->flush()V

    .line 144
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->getFD()Ljava/io/FileDescriptor;

    move-result-object v3

    invoke-virtual {v3}, Ljava/io/FileDescriptor;->sync()V
    :try_end_95
    .catchall {:try_start_39 .. :try_end_95} :catchall_ac

    .line 145
    :try_start_95
    invoke-virtual {v2}, Ljava/io/DataOutputStream;->close()V
    :try_end_98
    .catchall {:try_start_95 .. :try_end_98} :catchall_b6

    :try_start_98
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V

    .line 146
    iget-object v1, p0, Lcom/samsung/android/settings/applications/cachedb/K4AppLabels;->mFile:Ljava/io/File;

    invoke-virtual {v0, v1}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v1

    if-eqz v1, :cond_a4

    .line 150
    goto :goto_e0

    .line 146
    :cond_a4
    new-instance v1, Ljava/io/IOException;

    const-string v2, "rename"

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1
    :try_end_ac
    .catch Ljava/lang/Exception; {:try_start_98 .. :try_end_ac} :catch_c0

    .line 132
    :catchall_ac
    move-exception v3

    :try_start_ad
    invoke-virtual {v2}, Ljava/io/DataOutputStream;->close()V
    :try_end_b0
    .catchall {:try_start_ad .. :try_end_b0} :catchall_b1

    goto :goto_b5

    :catchall_b1
    move-exception v2

    :try_start_b2
    invoke-virtual {v3, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_b5
    throw v3
    :try_end_b6
    .catchall {:try_start_b2 .. :try_end_b6} :catchall_b6

    :catchall_b6
    move-exception v2

    :try_start_b7
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V
    :try_end_ba
    .catchall {:try_start_b7 .. :try_end_ba} :catchall_bb

    goto :goto_bf

    :catchall_bb
    move-exception v1

    :try_start_bc
    invoke-virtual {v2, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_bf
    throw v2
    :try_end_c0
    .catch Ljava/lang/Exception; {:try_start_bc .. :try_end_c0} :catch_c0

    .line 147
    :catch_c0
    move-exception v1

    .line 148
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 149
    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "names not kept: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "K4AppLabels"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 151
    :goto_e0
    return-void
.end method
