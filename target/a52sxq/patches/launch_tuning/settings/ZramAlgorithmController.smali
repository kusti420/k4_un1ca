# K4_UN1CA Settings controller for the zstd zram switch (generated from src/ by build.sh, do not edit).

.class public Lcom/samsung/android/settings/extended/ui/ZramAlgorithmController;
.super Lcom/android/settings/core/TogglePreferenceController;
.source "ZramAlgorithmController.java"


# static fields
.field static final IN_USE:Ljava/lang/String; = " In use now: "

.field static final NODE:Ljava/lang/String; = "/sys/block/zram0/comp_algorithm"

.field static final NO_ZSTD:Ljava/lang/String; = "The current kernel has no zstd RAM compression."

.field static final OFF:Ljava/lang/String; = "lz4"

.field static final PROP:Ljava/lang/String; = "persist.sys.zram_algorithm"

.field static final SUMMARY:Ljava/lang/String; = "Fits more apps in memory but uses more CPU. Takes effect after a restart."

.field static final ZSTD:Ljava/lang/String; = "zstd"


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;)V
    .registers 3

    .line 34
    invoke-direct {p0, p1, p2}, Lcom/android/settings/core/TogglePreferenceController;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 35
    return-void
.end method

.method static active(Ljava/lang/String;)Ljava/lang/String;
    .registers 7

    .line 81
    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    .line 82
    :cond_4
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    const-string v1, "\\s+"

    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    array-length v1, p0

    const/4 v2, 0x0

    :goto_10
    if-ge v2, v1, :cond_33

    aget-object v3, p0, v2

    .line 83
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    const/4 v5, 0x2

    if-le v4, v5, :cond_30

    const-string v4, "["

    invoke-virtual {v3, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_30

    const-string v4, "]"

    invoke-virtual {v3, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_30

    invoke-static {v3}, Lcom/samsung/android/settings/extended/ui/ZramAlgorithmController;->strip(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 82
    :cond_30
    add-int/lit8 v2, v2, 0x1

    goto :goto_10

    .line 85
    :cond_33
    return-object v0
.end method

.method static checked(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 3

    .line 89
    const-string v0, "zstd"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_10

    invoke-static {p1}, Lcom/samsung/android/settings/extended/ui/ZramAlgorithmController;->supported(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_10

    const/4 p0, 0x1

    goto :goto_11

    :cond_10
    const/4 p0, 0x0

    :goto_11
    return p0
.end method

.method static readNode()Ljava/lang/String;
    .registers 3

    .line 63
    :try_start_0
    new-instance v0, Ljava/io/BufferedReader;

    new-instance v1, Ljava/io/FileReader;

    const-string v2, "/sys/block/zram0/comp_algorithm"

    invoke-direct {v1, v2}, Ljava/io/FileReader;-><init>(Ljava/lang/String;)V

    invoke-direct {v0, v1}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_c
    .catchall {:try_start_0 .. :try_end_c} :catchall_1e

    .line 64
    :try_start_c
    invoke-virtual {v0}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v1
    :try_end_10
    .catchall {:try_start_c .. :try_end_10} :catchall_14

    .line 65
    :try_start_10
    invoke-virtual {v0}, Ljava/io/BufferedReader;->close()V
    :try_end_13
    .catchall {:try_start_10 .. :try_end_13} :catchall_1e

    .line 64
    return-object v1

    .line 63
    :catchall_14
    move-exception v1

    :try_start_15
    invoke-virtual {v0}, Ljava/io/BufferedReader;->close()V
    :try_end_18
    .catchall {:try_start_15 .. :try_end_18} :catchall_19

    goto :goto_1d

    :catchall_19
    move-exception v0

    :try_start_1a
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1d
    throw v1
    :try_end_1e
    .catchall {:try_start_1a .. :try_end_1e} :catchall_1e

    .line 65
    :catchall_1e
    move-exception v0

    .line 66
    const/4 v0, 0x0

    return-object v0
.end method

.method private static strip(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 98
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x2

    if-lt v0, v1, :cond_21

    const-string v0, "["

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_21

    const-string v0, "]"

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

.method static summary(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 93
    invoke-static {p0}, Lcom/samsung/android/settings/extended/ui/ZramAlgorithmController;->active(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 94
    invoke-static {p0}, Lcom/samsung/android/settings/extended/ui/ZramAlgorithmController;->supported(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_d

    const-string p0, "Fits more apps in memory but uses more CPU. Takes effect after a restart."

    goto :goto_f

    :cond_d
    const-string p0, "The current kernel has no zstd RAM compression."

    :goto_f
    if-nez v0, :cond_14

    const-string v0, ""

    goto :goto_27

    :cond_14
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " In use now: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_27
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static supported(Ljava/lang/String;)Z
    .registers 7

    .line 72
    const/4 v0, 0x1

    if-eqz p0, :cond_30

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_e

    goto :goto_30

    .line 73
    :cond_e
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    const-string v1, "\\s+"

    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    array-length v1, p0

    const/4 v2, 0x0

    move v3, v2

    :goto_1b
    if-ge v3, v1, :cond_2f

    aget-object v4, p0, v3

    .line 74
    const-string v5, "zstd"

    invoke-static {v4}, Lcom/samsung/android/settings/extended/ui/ZramAlgorithmController;->strip(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2c

    return v0

    .line 73
    :cond_2c
    add-int/lit8 v3, v3, 0x1

    goto :goto_1b

    .line 76
    :cond_2f
    return v2

    .line 72
    :cond_30
    :goto_30
    return v0
.end method


# virtual methods
.method public getAvailabilityStatus()I
    .registers 2

    .line 39
    iget-object v0, p0, Lcom/samsung/android/settings/extended/ui/ZramAlgorithmController;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/samsung/android/settings/extended/OwnerOnly;->isOwner(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_a

    const/4 v0, 0x4

    return v0

    .line 40
    :cond_a
    invoke-static {}, Lcom/samsung/android/settings/extended/ui/ZramAlgorithmController;->readNode()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/samsung/android/settings/extended/ui/ZramAlgorithmController;->supported(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_16

    const/4 v0, 0x0

    goto :goto_17

    :cond_16
    const/4 v0, 0x5

    :goto_17
    return v0
.end method

.method public getSummary()Ljava/lang/CharSequence;
    .registers 2

    .line 58
    invoke-static {}, Lcom/samsung/android/settings/extended/ui/ZramAlgorithmController;->readNode()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/samsung/android/settings/extended/ui/ZramAlgorithmController;->summary(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public isChecked()Z
    .registers 3

    .line 45
    const-string v0, "persist.sys.zram_algorithm"

    invoke-static {v0}, Landroid/os/SemSystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {}, Lcom/samsung/android/settings/extended/ui/ZramAlgorithmController;->readNode()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/samsung/android/settings/extended/ui/ZramAlgorithmController;->checked(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method public setChecked(Z)Z
    .registers 4

    .line 50
    iget-object v0, p0, Lcom/samsung/android/settings/extended/ui/ZramAlgorithmController;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/samsung/android/settings/extended/OwnerOnly;->isOwner(Landroid/content/Context;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_a

    return v1

    .line 51
    :cond_a
    if-eqz p1, :cond_17

    invoke-static {}, Lcom/samsung/android/settings/extended/ui/ZramAlgorithmController;->readNode()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/samsung/android/settings/extended/ui/ZramAlgorithmController;->supported(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_17

    return v1

    .line 52
    :cond_17
    if-eqz p1, :cond_1c

    const-string p1, "zstd"

    goto :goto_1e

    :cond_1c
    const-string p1, "lz4"

    :goto_1e
    const-string v0, "persist.sys.zram_algorithm"

    invoke-static {v0, p1}, Landroid/os/SemSystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 53
    const/4 p1, 0x1

    return p1
.end method
