.class final Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;
.super Ljava/lang/Object;
.source "GpuDriverModel.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel$Props;,
        Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel$Entry;
    }
.end annotation


# static fields
.field static final ADDED:I = 0x2

.field static final BUILTIN:I = 0x0

.field static final MODULE:I = 0x1

.field static final NONE:Ljava/lang/String; = "none"

.field static final PROP_ACTIVE:Ljava/lang/String; = "sys.gpudrv.active"

.field static final PROP_DEFAULT:Ljava/lang/String; = "ro.gpudrv.default"

.field static final PROP_DRIVERS:Ljava/lang/String; = "ro.gpudrv.drivers"

.field static final PROP_EXTERNAL:Ljava/lang/String; = "sys.gpudrv.external"

.field static final PROP_FAILED:Ljava/lang/String; = "persist.sys.gpudrv.failed"

.field static final PROP_INTERRUPTED_TRIAL:Ljava/lang/String; = "sys.gpudrv.interrupted_trial"

.field static final PROP_MISSING:Ljava/lang/String; = "sys.gpudrv.missing"

.field static final PROP_PREV:Ljava/lang/String; = "persist.sys.gpudrv.prev"

.field static final PROP_REJECTED:Ljava/lang/String; = "sys.gpudrv.rejected"

.field static final PROP_ROOT:Ljava/lang/String; = "sys.gpudrv.root"

.field static final PROP_SCAN:Ljava/lang/String; = "sys.gpudrv.scan"

.field static final PROP_SELECTED:Ljava/lang/String; = "persist.sys.gpudrv.driver"

.field static final PROP_TRIAL:Ljava/lang/String; = "persist.sys.gpudrv.trial"

.field static final PROP_VENDOR:Ljava/lang/String; = "sys.gpudrv.vendor"

.field static final STAGED:I = 0x3


# instance fields
.field private final mBase:Ljava/io/File;

.field private mEntries:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel$Entry;",
            ">;"
        }
    .end annotation
.end field

.field private final mIncoming:Ljava/io/File;

.field private final mProps:Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel$Props;


# direct methods
.method constructor <init>(Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel$Props;Ljava/io/File;)V
    .registers 4

    .line 77
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 78
    iput-object p1, p0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;->mProps:Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel$Props;

    .line 79
    iput-object p2, p0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;->mBase:Ljava/io/File;

    .line 80
    new-instance p1, Ljava/io/File;

    const-string v0, "incoming"

    invoke-direct {p1, p2, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;->mIncoming:Ljava/io/File;

    return-void
.end method

.method static addedLabel(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 305
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " (added: "

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ")"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private clearFailed()V
    .registers 4

    .line 266
    const-string v0, "persist.sys.gpudrv.failed"

    invoke-direct {p0, v0}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;->prop(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 267
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_19

    const-string v2, "none"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_19

    iget-object p0, p0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;->mProps:Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel$Props;

    invoke-interface {p0, v0, v2}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel$Props;->set(Ljava/lang/String;Ljava/lang/String;)V

    :cond_19
    return-void
.end method

.method static deleteTree(Ljava/io/File;)Z
    .registers 6

    .line 376
    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-eqz v0, :cond_b

    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    goto :goto_c

    :cond_b
    const/4 v0, 0x0

    :goto_c
    const/4 v1, 0x0

    if-eqz v0, :cond_1b

    .line 377
    array-length v2, v0

    move v3, v1

    :goto_11
    if-ge v3, v2, :cond_1b

    aget-object v4, v0, v3

    invoke-static {v4}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;->deleteTree(Ljava/io/File;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_11

    .line 378
    :cond_1b
    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    move-result v0

    if-nez v0, :cond_29

    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result p0

    if-nez p0, :cond_28

    goto :goto_29

    :cond_28
    return v1

    :cond_29
    :goto_29
    const/4 p0, 0x1

    return p0
.end method

.method private static find(Ljava/util/List;Ljava/lang/String;)Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel$Entry;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel$Entry;",
            ">;",
            "Ljava/lang/String;",
            ")",
            "Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel$Entry;"
        }
    .end annotation

    const/4 v0, 0x0

    if-eqz p1, :cond_23

    .line 343
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_a

    goto :goto_23

    .line 344
    :cond_a
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_e
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_23

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel$Entry;

    iget-object v2, v1, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel$Entry;->id:Ljava/lang/String;

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_e

    return-object v1

    :cond_23
    :goto_23
    return-object v0
.end method

.method static info(Ljava/io/File;Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    .line 349
    invoke-static {p0}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;->readLines(Ljava/io/File;)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_8
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_36

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 350
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_8

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p0

    add-int/lit8 p0, p0, 0x1

    invoke-virtual {v0, p0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 352
    :cond_36
    const-string p0, ""

    return-object p0
.end method

.method static isSlot(Ljava/lang/String;)Z
    .registers 3

    .line 320
    const-string v0, "m_"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_10

    const-string v0, "u_"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_21

    :cond_10
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x2

    if-le v0, v1, :cond_21

    const-string v0, "[A-Za-z0-9._+-]+"

    invoke-virtual {p0, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_21

    const/4 p0, 0x1

    return p0

    :cond_21
    const/4 p0, 0x0

    return p0
.end method

.method static labelParts(ILjava/lang/String;)[Ljava/lang/String;
    .registers 6

    const/4 v0, 0x2

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eq p0, v0, :cond_10

    const/4 v0, 0x3

    if-ne p0, v0, :cond_9

    goto :goto_10

    :cond_9
    if-ne p0, v2, :cond_e

    .line 313
    const-string p0, " (module "

    goto :goto_12

    :cond_e
    move-object p0, v1

    goto :goto_12

    :cond_10
    :goto_10
    const-string p0, " (added: "

    :goto_12
    if-eqz p0, :cond_1c

    if-nez p1, :cond_17

    goto :goto_1c

    .line 314
    :cond_17
    invoke-virtual {p1, p0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    goto :goto_1d

    :cond_1c
    :goto_1c
    const/4 v0, -0x1

    :goto_1d
    if-ltz v0, :cond_40

    .line 315
    const-string v3, ")"

    invoke-virtual {p1, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_28

    goto :goto_40

    :cond_28
    const/4 v1, 0x0

    .line 316
    invoke-virtual {p1, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    add-int/2addr v0, p0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p0

    sub-int/2addr p0, v2

    invoke-virtual {p1, v0, p0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    filled-new-array {v1, p0}, [Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_40
    :goto_40
    return-object v1
.end method

.method private listed()Ljava/util/List;
    .registers 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel$Entry;",
            ">;"
        }
    .end annotation

    .line 149
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 150
    const-string v1, "sys.gpudrv.scan"

    invoke-direct {p0, v1}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;->prop(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "1"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_15

    goto/16 :goto_81

    .line 151
    :cond_15
    new-instance v1, Ljava/io/File;

    iget-object p0, p0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;->mBase:Ljava/io/File;

    const-string v2, "drivers"

    invoke-direct {v1, p0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v1}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;->readLines(Ljava/io/File;)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_26
    :goto_26
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_81

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 152
    const-string v2, "\t"

    const/4 v3, 0x5

    invoke-virtual {v1, v2, v3}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v1

    .line 153
    array-length v2, v1

    const/4 v3, 0x4

    if-lt v2, v3, :cond_26

    const/4 v2, 0x0

    aget-object v4, v1, v2

    invoke-static {v4}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;->isSlot(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_26

    aget-object v4, v1, v2

    invoke-static {v0, v4}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;->find(Ljava/util/List;Ljava/lang/String;)Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel$Entry;

    move-result-object v4

    if-eqz v4, :cond_4f

    goto :goto_26

    .line 154
    :cond_4f
    new-instance v5, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel$Entry;

    aget-object v6, v1, v2

    const-string v2, "module"

    const/4 v4, 0x1

    aget-object v7, v1, v4

    invoke-virtual {v2, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const/4 v7, 0x2

    if-eqz v2, :cond_60

    goto :goto_61

    :cond_60
    move v4, v7

    :goto_61
    const/4 v2, 0x3

    aget-object v8, v1, v2

    const-string v2, "external"

    aget-object v7, v1, v7

    invoke-virtual {v2, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    .line 155
    array-length v2, v1

    if-le v2, v3, :cond_76

    aget-object v1, v1, v3

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    goto :goto_78

    :cond_76
    const-string v1, ""

    :goto_78
    move-object v10, v1

    move v7, v4

    invoke-direct/range {v5 .. v10}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel$Entry;-><init>(Ljava/lang/String;ILjava/lang/String;ZLjava/lang/String;)V

    .line 154
    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_26

    :cond_81
    :goto_81
    return-object v0
.end method

.method private marker(Ljava/lang/String;Ljava/lang/String;)Ljava/io/File;
    .registers 5

    .line 334
    new-instance v0, Ljava/io/File;

    iget-object p0, p0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;->mIncoming:Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p0, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method static moduleId(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 328
    const-string v0, "m_"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_9

    return-object p0

    :cond_9
    const/4 v0, 0x2

    .line 329
    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    .line 330
    const-string v0, ".+_[0-9a-f]{8}"

    invoke-virtual {p0, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_21

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    add-int/lit8 v0, v0, -0x9

    const/4 v1, 0x0

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    :cond_21
    return-object p0
.end method

.method private prop(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 338
    iget-object p0, p0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;->mProps:Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel$Props;

    invoke-interface {p0, p1}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel$Props;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_b

    .line 339
    const-string p0, ""

    return-object p0

    :cond_b
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    return-object p0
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

    .line 356
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 357
    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v1

    if-nez v1, :cond_c

    goto :goto_3d

    .line 358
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

    .line 360
    :goto_1d
    :try_start_1d
    invoke-virtual {v1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_2f

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    const/16 v3, 0x100

    if-ge v2, v3, :cond_2f

    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_2e
    .catchall {:try_start_1d .. :try_end_2e} :catchall_33

    goto :goto_1d

    .line 361
    :cond_2f
    :try_start_2f
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_32
    .catch Ljava/io/IOException; {:try_start_2f .. :try_end_32} :catch_3d

    return-object v0

    :catchall_33
    move-exception p0

    .line 358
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

.method static touch(Ljava/io/File;)Z
    .registers 2

    .line 368
    :try_start_0
    new-instance v0, Ljava/io/FileOutputStream;

    invoke-direct {v0, p0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V
    :try_end_8
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_8} :catch_a

    const/4 p0, 0x1

    return p0

    :catch_a
    const/4 p0, 0x0

    return p0
.end method


# virtual methods
.method acknowledgeFailed()V
    .registers 4

    .line 260
    invoke-direct {p0}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;->clearFailed()V

    .line 261
    const-string v0, "persist.sys.gpudrv.trial"

    invoke-direct {p0, v0}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;->prop(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "failed"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_18

    iget-object p0, p0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;->mProps:Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel$Props;

    const-string v1, "ok"

    invoke-interface {p0, v0, v1}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel$Props;->set(Ljava/lang/String;Ljava/lang/String;)V

    :cond_18
    return-void
.end method

.method active()Ljava/lang/String;
    .registers 3

    .line 187
    const-string v0, "sys.gpudrv.active"

    invoke-direct {p0, v0}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;->prop(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 188
    invoke-virtual {p0, v0}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;->isKnown(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_18

    invoke-static {v0}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;->isSlot(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_13

    goto :goto_18

    :cond_13
    invoke-virtual {p0}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;->stockDriver()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_18
    :goto_18
    return-object v0
.end method

.method anyEntry(Ljava/lang/String;)Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel$Entry;
    .registers 3

    .line 163
    invoke-virtual {p0, p1}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;->entry(Ljava/lang/String;)Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel$Entry;

    move-result-object v0

    if-eqz v0, :cond_7

    return-object v0

    .line 164
    :cond_7
    invoke-direct {p0}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;->listed()Ljava/util/List;

    move-result-object p0

    invoke-static {p0, p1}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;->find(Ljava/util/List;Ljava/lang/String;)Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel$Entry;

    move-result-object p0

    return-object p0
.end method

.method available()Z
    .registers 2

    .line 101
    invoke-virtual {p0}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;->builtins()[Ljava/lang/String;

    move-result-object p0

    array-length p0, p0

    const/4 v0, 0x1

    if-le p0, v0, :cond_9

    return v0

    :cond_9
    const/4 p0, 0x0

    return p0
.end method

.method builtins()[Ljava/lang/String;
    .registers 2

    .line 92
    const-string v0, "ro.gpudrv.drivers"

    invoke-direct {p0, v0}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;->prop(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 93
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_14

    const/4 p0, 0x0

    new-array p0, p0, [Ljava/lang/String;

    return-object p0

    :cond_14
    const-string v0, "\\s+"

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method defaultDriver()Ljava/lang/String;
    .registers 6

    .line 112
    const-string v0, "ro.gpudrv.default"

    invoke-direct {p0, v0}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;->prop(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 113
    invoke-virtual {p0}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;->builtins()[Ljava/lang/String;

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x0

    :goto_c
    if-ge v3, v2, :cond_1a

    aget-object v4, v1, v3

    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_17

    return-object v0

    :cond_17
    add-int/lit8 v3, v3, 0x1

    goto :goto_c

    .line 114
    :cond_1a
    invoke-virtual {p0}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;->stockDriver()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method duplicateOf(Ljava/lang/String;Ljava/lang/String;)Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel$Entry;
    .registers 5

    .line 296
    invoke-static {p1, p2}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;->addedLabel(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 297
    invoke-virtual {p0}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;->entries()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_c
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_2b

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel$Entry;

    .line 298
    iget v0, p2, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel$Entry;->kind:I

    const/4 v1, 0x2

    if-eq v0, v1, :cond_22

    iget v0, p2, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel$Entry;->kind:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_c

    :cond_22
    iget-object v0, p2, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel$Entry;->label:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c

    return-object p2

    :cond_2b
    const/4 p0, 0x0

    return-object p0
.end method

.method entries()Ljava/util/List;
    .registers 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel$Entry;",
            ">;"
        }
    .end annotation

    .line 119
    iget-object v0, p0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;->mEntries:Ljava/util/List;

    if-eqz v0, :cond_5

    return-object v0

    .line 120
    :cond_5
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 121
    invoke-virtual {p0}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;->builtins()[Ljava/lang/String;

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x0

    move v4, v3

    :goto_11
    if-ge v4, v2, :cond_24

    aget-object v6, v1, v4

    new-instance v5, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel$Entry;

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-direct/range {v5 .. v10}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel$Entry;-><init>(Ljava/lang/String;ILjava/lang/String;ZLjava/lang/String;)V

    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v4, v4, 0x1

    goto :goto_11

    .line 122
    :cond_24
    invoke-direct {p0}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;->listed()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_2c
    :goto_2c
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_66

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel$Entry;

    .line 123
    iget-object v4, v2, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel$Entry;->id:Ljava/lang/String;

    invoke-static {v0, v4}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;->find(Ljava/util/List;Ljava/lang/String;)Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel$Entry;

    move-result-object v4

    if-eqz v4, :cond_41

    goto :goto_2c

    .line 124
    :cond_41
    iget-boolean v4, v2, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel$Entry;->external:Z

    if-nez v4, :cond_62

    iget-object v4, v2, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel$Entry;->id:Ljava/lang/String;

    const-string v5, ".remove"

    invoke-direct {p0, v4, v5}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;->marker(Ljava/lang/String;Ljava/lang/String;)Ljava/io/File;

    move-result-object v4

    invoke-virtual {v4}, Ljava/io/File;->exists()Z

    move-result v4

    if-nez v4, :cond_2c

    iget-object v4, v2, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel$Entry;->id:Ljava/lang/String;

    const-string v5, ".hide"

    invoke-direct {p0, v4, v5}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;->marker(Ljava/lang/String;Ljava/lang/String;)Ljava/io/File;

    move-result-object v4

    invoke-virtual {v4}, Ljava/io/File;->exists()Z

    move-result v4

    if-eqz v4, :cond_62

    goto :goto_2c

    .line 125
    :cond_62
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_2c

    .line 127
    :cond_66
    iget-object v1, p0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;->mIncoming:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->list()[Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_c4

    .line 129
    invoke-static {v1}, Ljava/util/Arrays;->sort([Ljava/lang/Object;)V

    .line 130
    array-length v2, v1

    :goto_72
    if-ge v3, v2, :cond_c4

    aget-object v5, v1, v3

    .line 131
    new-instance v4, Ljava/io/File;

    iget-object v6, p0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;->mIncoming:Ljava/io/File;

    invoke-direct {v4, v6, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 132
    const-string v6, "u_"

    invoke-virtual {v5, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_c1

    new-instance v6, Ljava/io/File;

    const-string v7, "ready"

    invoke-direct {v6, v4, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v6}, Ljava/io/File;->isFile()Z

    move-result v6

    if-eqz v6, :cond_c1

    invoke-static {v0, v5}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;->find(Ljava/util/List;Ljava/lang/String;)Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel$Entry;

    move-result-object v6

    if-eqz v6, :cond_99

    goto :goto_c1

    .line 133
    :cond_99
    new-instance v6, Ljava/io/File;

    const-string v7, "info"

    invoke-direct {v6, v4, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const-string v8, "version"

    invoke-static {v6, v8}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;->info(Ljava/io/File;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 134
    new-instance v8, Ljava/io/File;

    invoke-direct {v8, v4, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const-string v4, "name"

    invoke-static {v8, v4}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;->info(Ljava/io/File;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    move-object v7, v4

    .line 135
    new-instance v4, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel$Entry;

    invoke-static {v6, v7}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;->addedLabel(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v6, 0x3

    invoke-direct/range {v4 .. v9}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel$Entry;-><init>(Ljava/lang/String;ILjava/lang/String;ZLjava/lang/String;)V

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_c1
    :goto_c1
    add-int/lit8 v3, v3, 0x1

    goto :goto_72

    .line 138
    :cond_c4
    iput-object v0, p0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;->mEntries:Ljava/util/List;

    return-object v0
.end method

.method entry(Ljava/lang/String;)Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel$Entry;
    .registers 2

    .line 143
    invoke-virtual {p0}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;->entries()Ljava/util/List;

    move-result-object p0

    invoke-static {p0, p1}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;->find(Ljava/util/List;Ljava/lang/String;)Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel$Entry;

    move-result-object p0

    return-object p0
.end method

.method external()Ljava/lang/String;
    .registers 2

    .line 208
    const-string v0, "sys.gpudrv.external"

    invoke-direct {p0, v0}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;->prop(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 209
    invoke-virtual {p0, v0}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;->entry(Ljava/lang/String;)Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel$Entry;

    move-result-object p0

    if-eqz p0, :cond_11

    .line 210
    iget-boolean p0, p0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel$Entry;->external:Z

    if-eqz p0, :cond_11

    return-object v0

    :cond_11
    const-string p0, ""

    return-object p0
.end method

.method failed()Ljava/lang/String;
    .registers 2

    .line 194
    const-string v0, "persist.sys.gpudrv.failed"

    invoke-direct {p0, v0}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;->prop(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 195
    invoke-virtual {p0, v0}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;->isKnown(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_16

    invoke-static {v0}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;->isSlot(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_13

    goto :goto_16

    :cond_13
    const-string p0, ""

    return-object p0

    :cond_16
    :goto_16
    return-object v0
.end method

.method hasUserEntries()Z
    .registers 2

    .line 224
    invoke-virtual {p0}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;->entries()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_8
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1a

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel$Entry;

    iget v0, v0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel$Entry;->kind:I

    if-eqz v0, :cond_8

    const/4 p0, 0x1

    return p0

    :cond_1a
    const/4 p0, 0x0

    return p0
.end method

.method incoming()Ljava/io/File;
    .registers 1

    .line 84
    iget-object p0, p0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;->mIncoming:Ljava/io/File;

    return-object p0
.end method

.method isKnown(Ljava/lang/String;)Z
    .registers 2

    .line 174
    invoke-virtual {p0, p1}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;->entry(Ljava/lang/String;)Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel$Entry;

    move-result-object p0

    if-eqz p0, :cond_8

    const/4 p0, 0x1

    return p0

    :cond_8
    const/4 p0, 0x0

    return p0
.end method

.method missing()Ljava/lang/String;
    .registers 2

    .line 199
    const-string v0, "sys.gpudrv.missing"

    invoke-direct {p0, v0}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;->prop(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method moduleOf(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 169
    invoke-virtual {p0, p1}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;->anyEntry(Ljava/lang/String;)Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel$Entry;

    move-result-object p0

    if-eqz p0, :cond_11

    .line 170
    iget-object v0, p0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel$Entry;->module:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_11

    iget-object p0, p0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel$Entry;->module:Ljava/lang/String;

    return-object p0

    :cond_11
    invoke-static {p1}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;->moduleId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method rejected()Ljava/lang/String;
    .registers 2

    .line 203
    const-string v0, "sys.gpudrv.rejected"

    invoke-direct {p0, v0}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;->prop(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method reload()V
    .registers 2

    const/4 v0, 0x0

    .line 88
    iput-object v0, p0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;->mEntries:Ljava/util/List;

    return-void
.end method

.method remove(Ljava/lang/String;)Z
    .registers 7

    .line 276
    invoke-virtual {p0, p1}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;->entry(Ljava/lang/String;)Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel$Entry;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_60

    .line 277
    iget v2, v0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel$Entry;->kind:I

    if-eqz v2, :cond_60

    iget-boolean v2, v0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel$Entry;->external:Z

    if-eqz v2, :cond_10

    goto :goto_60

    .line 279
    :cond_10
    iget v2, v0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel$Entry;->kind:I

    const/4 v3, 0x3

    const/4 v4, 0x1

    if-ne v2, v3, :cond_22

    .line 280
    new-instance v0, Ljava/io/File;

    iget-object v2, p0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;->mIncoming:Ljava/io/File;

    invoke-direct {v0, v2, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v0}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;->deleteTree(Ljava/io/File;)Z

    move-result v0

    goto :goto_33

    .line 282
    :cond_22
    iget v0, v0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel$Entry;->kind:I

    if-ne v0, v4, :cond_29

    const-string v0, ".hide"

    goto :goto_2b

    :cond_29
    const-string v0, ".remove"

    :goto_2b
    invoke-direct {p0, p1, v0}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;->marker(Ljava/lang/String;Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    invoke-static {v0}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;->touch(Ljava/io/File;)Z

    move-result v0

    :goto_33
    if-nez v0, :cond_36

    return v1

    .line 285
    :cond_36
    const-string v0, "persist.sys.gpudrv.driver"

    invoke-direct {p0, v0}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;->prop(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    .line 286
    iput-object v1, p0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;->mEntries:Ljava/util/List;

    if-eqz v0, :cond_5f

    .line 288
    const-string v0, "persist.sys.gpudrv.prev"

    invoke-direct {p0, v0}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;->prop(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 289
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_58

    invoke-virtual {p0, v0}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;->isKnown(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_58

    goto :goto_5c

    :cond_58
    invoke-virtual {p0}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;->defaultDriver()Ljava/lang/String;

    move-result-object v0

    :goto_5c
    invoke-virtual {p0, v0}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;->select(Ljava/lang/String;)Z

    :cond_5f
    return v4

    :cond_60
    :goto_60
    return v1
.end method

.method root()Ljava/lang/String;
    .registers 2

    .line 214
    const-string v0, "sys.gpudrv.root"

    invoke-direct {p0, v0}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;->prop(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 215
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_16

    const-string v0, "none"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_15

    goto :goto_16

    :cond_15
    return-object p0

    :cond_16
    :goto_16
    const-string p0, ""

    return-object p0
.end method

.method rootFree()Z
    .registers 2

    .line 97
    const-string v0, "ro.boot.a52sxq.rootfree"

    invoke-direct {p0, v0}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;->prop(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "1"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method select(Ljava/lang/String;)Z
    .registers 12

    .line 234
    invoke-virtual {p0}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;->rootFree()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_a3

    invoke-virtual {p0, p1}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;->isKnown(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_f

    goto/16 :goto_a3

    .line 235
    :cond_f
    invoke-virtual {p0}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;->external()Ljava/lang/String;

    move-result-object v0

    .line 236
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_20

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_20

    return v1

    .line 237
    :cond_20
    invoke-virtual {p0}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;->active()Ljava/lang/String;

    move-result-object v0

    .line 238
    const-string v2, "sys.gpudrv.interrupted_trial"

    invoke-direct {p0, v2}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;->prop(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    .line 239
    invoke-virtual {p0}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;->stockDriver()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    const-string v5, "persist.sys.gpudrv.trial"

    const-string v6, "testing"

    const-string v7, "persist.sys.gpudrv.driver"

    const/4 v8, 0x1

    if-nez v4, :cond_54

    invoke-direct {p0, v7}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;->prop(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_54

    .line 240
    invoke-direct {p0, v5}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;->prop(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v6, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_54

    move v1, v8

    .line 241
    :cond_54
    const-string v4, ""

    if-eqz v1, :cond_66

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_66

    if-eqz v3, :cond_65

    .line 243
    iget-object p0, p0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;->mProps:Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel$Props;

    invoke-interface {p0, v2, v4}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel$Props;->set(Ljava/lang/String;Ljava/lang/String;)V

    :cond_65
    return v8

    :cond_66
    if-eqz v1, :cond_6d

    .line 247
    iget-object v1, p0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;->mProps:Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel$Props;

    invoke-interface {v1, v2, v0}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel$Props;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 249
    :cond_6d
    invoke-virtual {p0}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;->stockDriver()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const-string v9, "ok"

    if-eqz v1, :cond_7a

    goto :goto_88

    .line 250
    :cond_7a
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_86

    if-eqz v3, :cond_83

    goto :goto_84

    :cond_83
    move-object v6, v9

    :goto_84
    move-object v9, v6

    goto :goto_88

    :cond_86
    const-string v9, "pending"

    .line 251
    :goto_88
    iget-object v1, p0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;->mProps:Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel$Props;

    invoke-interface {v1, v7, p1}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel$Props;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 252
    iget-object v1, p0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;->mProps:Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel$Props;

    invoke-interface {v1, v5, v9}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel$Props;->set(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz v3, :cond_9f

    .line 253
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_9f

    iget-object p1, p0, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;->mProps:Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel$Props;

    invoke-interface {p1, v2, v4}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel$Props;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 254
    :cond_9f
    invoke-direct {p0}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;->clearFailed()V

    return v8

    :cond_a3
    :goto_a3
    return v1
.end method

.method selected()Ljava/lang/String;
    .registers 3

    .line 180
    const-string v0, "persist.sys.gpudrv.driver"

    invoke-direct {p0, v0}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;->prop(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 181
    invoke-virtual {p0, v0}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;->isKnown(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_d

    return-object v0

    :cond_d
    invoke-virtual {p0}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;->stockDriver()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method stockDriver()Ljava/lang/String;
    .registers 2

    .line 106
    invoke-virtual {p0}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;->builtins()[Ljava/lang/String;

    move-result-object p0

    .line 107
    array-length v0, p0

    if-lez v0, :cond_b

    const/4 v0, 0x0

    aget-object p0, p0, v0

    return-object p0

    :cond_b
    const-string p0, ""

    return-object p0
.end method

.method vendorVersion()Ljava/lang/String;
    .registers 2

    .line 220
    const-string v0, "sys.gpudrv.vendor"

    invoke-direct {p0, v0}, Lcom/samsung/android/settings/display/gpudriver/GpuDriverModel;->prop(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
