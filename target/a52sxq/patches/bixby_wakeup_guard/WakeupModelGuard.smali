.class public final Lcom/samsung/android/server/soundtrigger/WakeupModelGuard;
.super Ljava/lang/Object;
.source "WakeupModelGuard.java"


# static fields
.field private static final APP:Ljava/lang/String; = "com.samsung.android.bixby.wakeup"

.field private static final ASSETS:Ljava/lang/String; = "assets/kwdModel/"

.field private static final CACHE_LIMIT:I = 0x100

.field private static final MODEL_DIR:Ljava/lang/String; = "/system/etc/bixby_wakeup/"

.field private static final SAMSUNG_UUID:Ljava/lang/String; = "a1757552-af10-11e7-985a-a3754010baa2"

.field private static final TAG:Ljava/lang/String; = "WakeupModelGuard"

.field private static sApkVersion:Ljava/lang/String;

.field private static sApks:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation
.end field

.field private static final sNames:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 38
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/samsung/android/server/soundtrigger/WakeupModelGuard;->sNames:Ljava/util/HashMap;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static a52sModel(Ljava/lang/String;)[B
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 92
    const-string v0, "/"

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 93
    array-length v1, p0

    const/4 v2, 0x3

    const/4 v3, 0x0

    if-ne v1, v2, :cond_f3

    const/4 v1, 0x2

    aget-object v2, p0, v1

    const-string v4, "hibixby_"

    invoke-virtual {v2, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_f3

    const/4 v2, 0x1

    aget-object v4, p0, v2

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    const/4 v5, 0x4

    if-eq v4, v5, :cond_22

    goto/16 :goto_f3

    .line 94
    :cond_22
    aget-object v4, p0, v2

    const/4 v5, 0x0

    invoke-virtual {v4, v5, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    sget-object v5, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v4, v5}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v4

    aget-object p0, p0, v2

    .line 95
    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 96
    const-string v1, "persist.sys.wakeup_dsp_bits"

    const-string v2, "32bit"

    invoke-static {v1, v2}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 97
    new-instance v2, Ljava/io/File;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "/system/etc/bixby_wakeup/"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, "/hibixby_dsp_net_"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, ".bin"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v2, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 98
    new-instance v4, Ljava/io/File;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/hibixby_dsp_grammar_"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v4, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 99
    invoke-virtual {v2}, Ljava/io/File;->isFile()Z

    move-result p0

    if-eqz p0, :cond_f2

    invoke-virtual {v4}, Ljava/io/File;->isFile()Z

    move-result p0

    if-nez p0, :cond_c3

    goto :goto_f2

    .line 100
    :cond_c3
    invoke-static {v2}, Lcom/samsung/android/server/soundtrigger/WakeupModelGuard;->readFile(Ljava/io/File;)[B

    move-result-object p0

    invoke-static {v4}, Lcom/samsung/android/server/soundtrigger/WakeupModelGuard;->readFile(Ljava/io/File;)[B

    move-result-object v0

    .line 101
    array-length v1, p0

    add-int/lit8 v1, v1, 0x8

    array-length v2, v0

    add-int/2addr v1, v2

    invoke-static {v1}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v1

    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v1

    .line 102
    array-length v2, p0

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    move-result-object v2

    invoke-virtual {v2, p0}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    move-result-object p0

    array-length v2, v0

    invoke-virtual {p0, v2}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 103
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object p0

    return-object p0

    .line 99
    :cond_f2
    :goto_f2
    return-object v3

    .line 93
    :cond_f3
    :goto_f3
    return-object v3
.end method

.method private static apkVersion(Ljava/util/List;)Ljava/lang/String;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 118
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 119
    new-instance v1, Ljava/io/File;

    const-string v2, "/data/app"

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->lastModified()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 120
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_17
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4b

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/io/File;

    .line 121
    const/16 v2, 0x3b

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const/16 v3, 0x3a

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v1}, Ljava/io/File;->lastModified()J

    move-result-wide v4

    invoke-virtual {v2, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 122
    goto :goto_17

    .line 123
    :cond_4b
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static appApks()Ljava/util/List;
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation

    .line 180
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 181
    new-instance v1, Ljava/io/File;

    const-string v2, "/data/app"

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v1

    .line 182
    if-eqz v1, :cond_42

    .line 183
    array-length v2, v1

    const/4 v3, 0x0

    move v4, v3

    :goto_15
    if-ge v4, v2, :cond_42

    aget-object v5, v1, v4

    .line 184
    invoke-virtual {v5}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v5

    .line 185
    if-nez v5, :cond_20

    goto :goto_3f

    .line 186
    :cond_20
    array-length v6, v5

    move v7, v3

    :goto_22
    if-ge v7, v6, :cond_3f

    aget-object v8, v5, v7

    .line 187
    invoke-virtual {v8}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v9

    const-string v10, "com.samsung.android.bixby.wakeup-"

    invoke-virtual {v9, v10}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_3c

    new-instance v9, Ljava/io/File;

    const-string v10, "base.apk"

    invoke-direct {v9, v8, v10}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 186
    :cond_3c
    add-int/lit8 v7, v7, 0x1

    goto :goto_22

    .line 183
    :cond_3f
    :goto_3f
    add-int/lit8 v4, v4, 0x1

    goto :goto_15

    .line 191
    :cond_42
    new-instance v1, Ljava/io/File;

    const-string v2, "/system/app/BixbyWakeup/BixbyWakeup.apk"

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 192
    return-object v0
.end method

.method public static check(Landroid/media/soundtrigger/PhraseSoundModel;)V
    .registers 8

    .line 47
    if-eqz p0, :cond_da

    iget-object v0, p0, Landroid/media/soundtrigger/PhraseSoundModel;->common:Landroid/media/soundtrigger/SoundModel;

    if-nez v0, :cond_8

    goto/16 :goto_da

    .line 48
    :cond_8
    iget-object v0, p0, Landroid/media/soundtrigger/PhraseSoundModel;->common:Landroid/media/soundtrigger/SoundModel;

    .line 49
    const-string v1, "a1757552-af10-11e7-985a-a3754010baa2"

    iget-object v2, v0, Landroid/media/soundtrigger/SoundModel;->vendorUuid:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_15

    return-void

    .line 50
    :cond_15
    const-string v1, "persist.sys.samsung_wakeup"

    const/4 v2, 0x0

    invoke-static {v1, v2}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v1

    .line 51
    const/4 v2, 0x1

    const-string v3, "WakeupModelGuard"

    if-ne v1, v2, :cond_27

    .line 52
    const-string p0, "passing a Samsung voice wake-up model through unchanged (persist.sys.samsung_wakeup=1)"

    invoke-static {v3, p0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 53
    return-void

    .line 55
    :cond_27
    const/4 v2, 0x2

    if-eq v1, v2, :cond_cd

    .line 59
    nop

    .line 60
    nop

    .line 62
    const/4 v1, 0x0

    :try_start_2d
    iget-object v4, v0, Landroid/media/soundtrigger/SoundModel;->data:Landroid/os/ParcelFileDescriptor;

    invoke-virtual {v4}, Landroid/os/ParcelFileDescriptor;->dup()Landroid/os/ParcelFileDescriptor;

    move-result-object v4

    iget v5, v0, Landroid/media/soundtrigger/SoundModel;->dataSize:I

    invoke-static {v4, v5}, Landroid/hardware/soundtrigger/ConversionUtil;->sharedMemoryToByteArray(Landroid/os/ParcelFileDescriptor;I)[B

    move-result-object v4

    .line 63
    invoke-static {v4}, Lcom/samsung/android/server/soundtrigger/WakeupModelGuard;->sha256([B)Ljava/lang/String;

    move-result-object v5
    :try_end_3d
    .catchall {:try_start_2d .. :try_end_3d} :catchall_53

    .line 64
    :try_start_3d
    array-length v4, v4

    invoke-static {p0}, Lcom/samsung/android/server/soundtrigger/WakeupModelGuard;->phraseLocale(Landroid/media/soundtrigger/PhraseSoundModel;)Ljava/lang/String;

    move-result-object p0

    invoke-static {v5, v4, p0}, Lcom/samsung/android/server/soundtrigger/WakeupModelGuard;->modelName(Ljava/lang/String;ILjava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_46
    .catchall {:try_start_3d .. :try_end_46} :catchall_50

    .line 65
    if-eqz p0, :cond_4f

    :try_start_48
    invoke-static {p0}, Lcom/samsung/android/server/soundtrigger/WakeupModelGuard;->a52sModel(Ljava/lang/String;)[B

    move-result-object v1
    :try_end_4c
    .catchall {:try_start_48 .. :try_end_4c} :catchall_4d

    goto :goto_4f

    .line 66
    :catchall_4d
    move-exception v4

    goto :goto_56

    .line 68
    :cond_4f
    :goto_4f
    goto :goto_5b

    .line 66
    :catchall_50
    move-exception v4

    move-object p0, v1

    goto :goto_56

    :catchall_53
    move-exception v4

    move-object p0, v1

    move-object v5, p0

    .line 67
    :goto_56
    const-string v6, "cannot read the Samsung voice wake-up model"

    invoke-static {v3, v6, v4}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 69
    :goto_5b
    if-nez v1, :cond_91

    .line 70
    if-eqz p0, :cond_60

    goto :goto_61

    :cond_60
    move-object p0, v5

    :goto_61
    iget v0, v0, Landroid/media/soundtrigger/SoundModel;->dataSize:I

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "refusing Samsung voice wake-up model "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, " ("

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " bytes): no A52s counterpart, the ADSP firmware may crash on it"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v3, p0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 72
    new-instance p0, Lcom/android/server/soundtrigger_middleware/RecoverableException;

    const-string v0, "This Samsung voice wake-up model is not supported on this device"

    invoke-direct {p0, v2, v0}, Lcom/android/server/soundtrigger_middleware/RecoverableException;-><init>(ILjava/lang/String;)V

    throw p0

    .line 75
    :cond_91
    iget-object v2, v0, Landroid/media/soundtrigger/SoundModel;->data:Landroid/os/ParcelFileDescriptor;

    .line 76
    invoke-static {v1, v3}, Landroid/hardware/soundtrigger/ConversionUtil;->byteArrayToSharedMemory([BLjava/lang/String;)Landroid/os/ParcelFileDescriptor;

    move-result-object v4

    iput-object v4, v0, Landroid/media/soundtrigger/SoundModel;->data:Landroid/os/ParcelFileDescriptor;

    .line 77
    array-length v4, v1

    iput v4, v0, Landroid/media/soundtrigger/SoundModel;->dataSize:I

    .line 79
    if-eqz v2, :cond_a4

    :try_start_9e
    invoke-virtual {v2}, Landroid/os/ParcelFileDescriptor;->close()V
    :try_end_a1
    .catchall {:try_start_9e .. :try_end_a1} :catchall_a2

    goto :goto_a4

    .line 80
    :catchall_a2
    move-exception v0

    goto :goto_a5

    .line 81
    :cond_a4
    :goto_a4
    nop

    .line 82
    :goto_a5
    array-length v0, v1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Samsung voice wake-up model "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, " -> A52s model ("

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " bytes)"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v3, p0}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 83
    return-void

    .line 56
    :cond_cd
    const-string p0, "refusing every Samsung voice wake-up model (persist.sys.samsung_wakeup=2)"

    invoke-static {v3, p0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 57
    new-instance p0, Lcom/android/server/soundtrigger_middleware/RecoverableException;

    const-string v0, "Samsung voice wake-up is turned off"

    invoke-direct {p0, v2, v0}, Lcom/android/server/soundtrigger_middleware/RecoverableException;-><init>(ILjava/lang/String;)V

    throw p0

    .line 47
    :cond_da
    :goto_da
    return-void
.end method

.method private static declared-synchronized modelName(Ljava/lang/String;ILjava/lang/String;)Ljava/lang/String;
    .registers 23
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    move-object/from16 v1, p0

    move-object/from16 v5, p2

    const-class v8, Lcom/samsung/android/server/soundtrigger/WakeupModelGuard;

    monitor-enter v8

    .line 128
    :try_start_7
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    .line 129
    sget-object v0, Lcom/samsung/android/server/soundtrigger/WakeupModelGuard;->sNames:Ljava/util/HashMap;

    invoke-virtual {v0, v9}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_38

    sget-object v0, Lcom/samsung/android/server/soundtrigger/WakeupModelGuard;->sApks:Ljava/util/List;

    invoke-static {v0}, Lcom/samsung/android/server/soundtrigger/WakeupModelGuard;->apkVersion(Ljava/util/List;)Ljava/lang/String;

    move-result-object v0

    sget-object v2, Lcom/samsung/android/server/soundtrigger/WakeupModelGuard;->sApkVersion:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_38

    sget-object v0, Lcom/samsung/android/server/soundtrigger/WakeupModelGuard;->sNames:Ljava/util/HashMap;

    invoke-virtual {v0, v9}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;
    :try_end_36
    .catchall {:try_start_7 .. :try_end_36} :catchall_209

    monitor-exit v8

    return-object v0

    .line 130
    :cond_38
    :try_start_38
    invoke-static {}, Lcom/samsung/android/server/soundtrigger/WakeupModelGuard;->appApks()Ljava/util/List;

    move-result-object v0

    .line 131
    invoke-static {v0}, Lcom/samsung/android/server/soundtrigger/WakeupModelGuard;->apkVersion(Ljava/util/List;)Ljava/lang/String;

    move-result-object v2

    .line 132
    sget-object v3, Lcom/samsung/android/server/soundtrigger/WakeupModelGuard;->sApkVersion:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_51

    .line 133
    sget-object v3, Lcom/samsung/android/server/soundtrigger/WakeupModelGuard;->sNames:Ljava/util/HashMap;

    invoke-virtual {v3}, Ljava/util/HashMap;->clear()V

    .line 134
    sput-object v2, Lcom/samsung/android/server/soundtrigger/WakeupModelGuard;->sApkVersion:Ljava/lang/String;

    .line 135
    sput-object v0, Lcom/samsung/android/server/soundtrigger/WakeupModelGuard;->sApks:Ljava/util/List;

    .line 137
    :cond_51
    nop

    .line 138
    nop

    .line 139
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v10

    const/4 v0, 0x0

    move-object v2, v0

    const/4 v0, 0x1

    :goto_5a
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1ef

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    move-object v12, v3

    check-cast v12, Ljava/io/File;
    :try_end_67
    .catchall {:try_start_38 .. :try_end_67} :catchall_209

    .line 140
    :try_start_67
    new-instance v14, Ljava/util/zip/ZipFile;

    invoke-direct {v14, v12}, Ljava/util/zip/ZipFile;-><init>(Ljava/io/File;)V
    :try_end_6c
    .catchall {:try_start_67 .. :try_end_6c} :catchall_1b7

    .line 141
    :try_start_6c
    invoke-virtual {v14}, Ljava/util/zip/ZipFile;->entries()Ljava/util/Enumeration;

    move-result-object v15
    :try_end_70
    .catchall {:try_start_6c .. :try_end_70} :catchall_1a1

    .line 142
    :goto_70
    :try_start_70
    invoke-interface {v15}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v3

    if-eqz v3, :cond_185

    .line 143
    invoke-interface {v15}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/zip/ZipEntry;

    .line 144
    invoke-virtual {v3}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v4

    .line 145
    const-string v6, "assets/kwdModel/"

    invoke-virtual {v4, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_175

    const-string v6, ".bin"

    invoke-virtual {v4, v6}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_175

    invoke-virtual {v3}, Ljava/util/zip/ZipEntry;->getSize()J

    move-result-wide v6
    :try_end_94
    .catchall {:try_start_70 .. :try_end_94} :catchall_197

    move/from16 v11, p1

    move-object/from16 v18, v14

    const/16 v16, 0x1

    const/16 v17, 0x0

    int-to-long v13, v11

    cmp-long v6, v6, v13

    if-eqz v6, :cond_a8

    move/from16 v19, v0

    move-object v13, v2

    move-object/from16 v3, v18

    goto/16 :goto_17f

    .line 146
    :cond_a8
    :try_start_a8
    const-string v6, "assets/kwdModel/"

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v6

    invoke-virtual {v4, v6}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4
    :try_end_b2
    .catchall {:try_start_a8 .. :try_end_b2} :catchall_170

    .line 147
    if-eqz v2, :cond_d9

    const/16 v6, 0x2f

    :try_start_b6
    invoke-virtual {v2, v6}, Ljava/lang/String;->indexOf(I)I

    move-result v6
    :try_end_ba
    .catchall {:try_start_b6 .. :try_end_ba} :catchall_d2

    add-int/lit8 v6, v6, 0x1

    move-object v7, v2

    move-object v2, v4

    move v4, v6

    const/4 v6, 0x0

    move-object v13, v7

    const/4 v7, 0x4

    move-object v14, v3

    const/4 v3, 0x1

    :try_start_c4
    invoke-virtual/range {v2 .. v7}, Ljava/lang/String;->regionMatches(ZILjava/lang/String;II)Z

    move-result v3
    :try_end_c8
    .catchall {:try_start_c4 .. :try_end_c8} :catchall_d0

    if-nez v3, :cond_dc

    move/from16 v19, v0

    move-object/from16 v3, v18

    goto/16 :goto_17f

    .line 140
    :catchall_d0
    move-exception v0

    goto :goto_d4

    :catchall_d2
    move-exception v0

    move-object v13, v2

    :goto_d4
    move-object v2, v0

    move-object/from16 v3, v18

    goto/16 :goto_1ab

    .line 147
    :cond_d9
    move-object v13, v2

    move-object v14, v3

    move-object v2, v4

    .line 148
    :cond_dc
    move-object/from16 v3, v18

    :try_start_de
    invoke-virtual {v3, v14}, Ljava/util/zip/ZipFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object v4
    :try_end_e2
    .catchall {:try_start_de .. :try_end_e2} :catchall_16e

    .line 149
    :try_start_e2
    invoke-virtual {v4}, Ljava/io/InputStream;->readAllBytes()[B

    move-result-object v6

    invoke-static {v6}, Lcom/samsung/android/server/soundtrigger/WakeupModelGuard;->sha256([B)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v1, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6
    :try_end_ee
    .catchall {:try_start_e2 .. :try_end_ee} :catchall_161

    if-nez v6, :cond_f9

    .line 161
    if-eqz v4, :cond_f5

    :try_start_f2
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V
    :try_end_f5
    .catchall {:try_start_f2 .. :try_end_f5} :catchall_16e

    :cond_f5
    move/from16 v19, v0

    goto/16 :goto_17f

    .line 150
    :cond_f9
    if-nez v13, :cond_fc

    move-object v13, v2

    .line 153
    :cond_fc
    :try_start_fc
    const-string v6, "/"

    invoke-virtual {v13, v6}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v6

    .line 154
    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_158

    array-length v7, v6

    const/4 v14, 0x3

    if-ne v7, v14, :cond_158

    const/16 v18, 0x2

    aget-object v7, v6, v18

    const-string v14, "hibixby_"

    invoke-virtual {v7, v14}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_11b

    move/from16 v19, v0

    goto :goto_15a

    .line 155
    :cond_11b
    const-string v7, "/"

    invoke-virtual {v2, v7}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v7

    .line 156
    array-length v14, v7

    move/from16 v19, v0

    const/4 v0, 0x3

    if-ne v14, v0, :cond_14d

    aget-object v0, v7, v17

    aget-object v6, v6, v17

    invoke-virtual {v0, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_14d

    aget-object v0, v7, v18

    const-string v6, "hibixby_"

    invoke-virtual {v0, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_14d

    aget-object v0, v7, v16

    .line 157
    invoke-virtual {v5, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0
    :try_end_141
    .catchall {:try_start_fc .. :try_end_141} :catchall_161

    if-eqz v0, :cond_14d

    .line 158
    nop

    .line 161
    if-eqz v4, :cond_18f

    :try_start_146
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V
    :try_end_149
    .catchall {:try_start_146 .. :try_end_149} :catchall_14a

    goto :goto_18f

    .line 140
    :catchall_14a
    move-exception v0

    goto/16 :goto_1a9

    .line 161
    :cond_14d
    if-eqz v4, :cond_152

    :try_start_14f
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V

    .line 162
    :cond_152
    move-object v14, v3

    move-object v2, v13

    move/from16 v0, v19

    goto/16 :goto_70

    .line 154
    :cond_158
    move/from16 v19, v0

    .line 161
    :goto_15a
    if-eqz v4, :cond_15f

    invoke-virtual {v4}, Ljava/io/InputStream;->close()V
    :try_end_15f
    .catchall {:try_start_14f .. :try_end_15f} :catchall_16e

    .line 163
    :cond_15f
    move-object v2, v13

    goto :goto_18f

    .line 148
    :catchall_161
    move-exception v0

    move-object v2, v0

    if-eqz v4, :cond_16d

    :try_start_165
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V
    :try_end_168
    .catchall {:try_start_165 .. :try_end_168} :catchall_169

    goto :goto_16d

    :catchall_169
    move-exception v0

    :try_start_16a
    invoke-virtual {v2, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_16d
    :goto_16d
    throw v2
    :try_end_16e
    .catchall {:try_start_16a .. :try_end_16e} :catchall_16e

    .line 140
    :catchall_16e
    move-exception v0

    goto :goto_1aa

    :catchall_170
    move-exception v0

    move-object v13, v2

    move-object/from16 v3, v18

    goto :goto_1aa

    .line 145
    :cond_175
    move/from16 v11, p1

    move/from16 v19, v0

    move-object v13, v2

    move-object v3, v14

    const/16 v16, 0x1

    const/16 v17, 0x0

    .line 142
    :goto_17f
    move-object v14, v3

    move-object v2, v13

    move/from16 v0, v19

    goto/16 :goto_70

    :cond_185
    move/from16 v11, p1

    move/from16 v19, v0

    move-object v13, v2

    move-object v3, v14

    const/16 v16, 0x1

    const/16 v17, 0x0

    .line 163
    :cond_18f
    :goto_18f
    :try_start_18f
    invoke-virtual {v3}, Ljava/util/zip/ZipFile;->close()V
    :try_end_192
    .catchall {:try_start_18f .. :try_end_192} :catchall_195

    .line 166
    move/from16 v0, v19

    goto :goto_1ea

    .line 163
    :catchall_195
    move-exception v0

    goto :goto_1be

    .line 140
    :catchall_197
    move-exception v0

    move/from16 v11, p1

    move-object v13, v2

    move-object v3, v14

    const/16 v16, 0x1

    const/16 v17, 0x0

    goto :goto_1aa

    :catchall_1a1
    move-exception v0

    move/from16 v11, p1

    move-object v3, v14

    const/16 v16, 0x1

    const/16 v17, 0x0

    :goto_1a9
    move-object v13, v2

    :goto_1aa
    move-object v2, v0

    :goto_1ab
    :try_start_1ab
    invoke-virtual {v3}, Ljava/util/zip/ZipFile;->close()V
    :try_end_1ae
    .catchall {:try_start_1ab .. :try_end_1ae} :catchall_1af

    goto :goto_1b3

    :catchall_1af
    move-exception v0

    :try_start_1b0
    invoke-virtual {v2, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1b3
    throw v2
    :try_end_1b4
    .catchall {:try_start_1b0 .. :try_end_1b4} :catchall_1b4

    .line 163
    :catchall_1b4
    move-exception v0

    move-object v2, v13

    goto :goto_1be

    :catchall_1b7
    move-exception v0

    move/from16 v11, p1

    const/16 v16, 0x1

    const/16 v17, 0x0

    .line 164
    :goto_1be
    :try_start_1be
    const-string v3, "WakeupModelGuard"

    invoke-static {v12}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "cannot read "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, ": "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 165
    move/from16 v0, v17

    .line 167
    :goto_1ea
    if-eqz v2, :cond_1ed

    goto :goto_1f1

    .line 168
    :cond_1ed
    goto/16 :goto_5a

    .line 139
    :cond_1ef
    move/from16 v19, v0

    .line 171
    :goto_1f1
    if-eqz v0, :cond_207

    .line 172
    sget-object v0, Lcom/samsung/android/server/soundtrigger/WakeupModelGuard;->sNames:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->size()I

    move-result v0

    const/16 v1, 0x100

    if-lt v0, v1, :cond_202

    sget-object v0, Lcom/samsung/android/server/soundtrigger/WakeupModelGuard;->sNames:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V

    .line 173
    :cond_202
    sget-object v0, Lcom/samsung/android/server/soundtrigger/WakeupModelGuard;->sNames:Ljava/util/HashMap;

    invoke-virtual {v0, v9, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_207
    .catchall {:try_start_1be .. :try_end_207} :catchall_209

    .line 175
    :cond_207
    monitor-exit v8

    return-object v2

    .line 127
    :catchall_209
    move-exception v0

    :try_start_20a
    monitor-exit v8
    :try_end_20b
    .catchall {:try_start_20a .. :try_end_20b} :catchall_209

    throw v0
.end method

.method private static phraseLocale(Landroid/media/soundtrigger/PhraseSoundModel;)Ljava/lang/String;
    .registers 4

    .line 109
    iget-object v0, p0, Landroid/media/soundtrigger/PhraseSoundModel;->phrases:[Landroid/media/soundtrigger/Phrase;

    const-string v1, ""

    if-eqz v0, :cond_39

    iget-object v0, p0, Landroid/media/soundtrigger/PhraseSoundModel;->phrases:[Landroid/media/soundtrigger/Phrase;

    array-length v0, v0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_39

    iget-object v0, p0, Landroid/media/soundtrigger/PhraseSoundModel;->phrases:[Landroid/media/soundtrigger/Phrase;

    const/4 v2, 0x0

    aget-object v0, v0, v2

    if-nez v0, :cond_14

    goto :goto_39

    .line 110
    :cond_14
    iget-object p0, p0, Landroid/media/soundtrigger/PhraseSoundModel;->phrases:[Landroid/media/soundtrigger/Phrase;

    aget-object p0, p0, v2

    iget-object p0, p0, Landroid/media/soundtrigger/Phrase;->locale:Ljava/lang/String;

    .line 111
    if-eqz p0, :cond_38

    const-string v0, "[a-zA-Z]{2}[-_]?[a-zA-Z]{2}"

    invoke-virtual {p0, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_25

    goto :goto_38

    .line 112
    :cond_25
    const-string v0, "-"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "_"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 111
    :cond_38
    :goto_38
    return-object v1

    .line 109
    :cond_39
    :goto_39
    return-object v1
.end method

.method private static readFile(Ljava/io/File;)[B
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 196
    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v0

    long-to-int v0, v0

    new-array v1, v0, [B

    .line 197
    new-instance v2, Ljava/io/FileInputStream;

    invoke-direct {v2, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 198
    const/4 v3, 0x0

    .line 199
    :goto_d
    if-ge v3, v0, :cond_2d

    .line 200
    sub-int v4, v0, v3

    :try_start_11
    invoke-virtual {v2, v1, v3, v4}, Ljava/io/FileInputStream;->read([BII)I

    move-result v4

    .line 201
    if-ltz v4, :cond_19

    .line 202
    add-int/2addr v3, v4

    .line 203
    goto :goto_d

    .line 201
    :cond_19
    new-instance v0, Ljava/io/EOFException;

    invoke-virtual {p0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/io/EOFException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_23
    .catchall {:try_start_11 .. :try_end_23} :catchall_23

    .line 197
    :catchall_23
    move-exception p0

    :try_start_24
    invoke-virtual {v2}, Ljava/io/FileInputStream;->close()V
    :try_end_27
    .catchall {:try_start_24 .. :try_end_27} :catchall_28

    goto :goto_2c

    :catchall_28
    move-exception v0

    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_2c
    throw p0

    .line 204
    :cond_2d
    invoke-virtual {v2}, Ljava/io/FileInputStream;->close()V

    .line 205
    return-object v1
.end method

.method private static sha256([B)Ljava/lang/String;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 209
    const-string v0, "SHA-256"

    invoke-static {v0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object p0

    .line 210
    new-instance v0, Ljava/lang/StringBuilder;

    const/16 v1, 0x40

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 211
    array-length v1, p0

    const/4 v2, 0x0

    :goto_13
    if-ge v2, v1, :cond_31

    aget-byte v3, p0, v2

    shr-int/lit8 v4, v3, 0x4

    and-int/lit8 v4, v4, 0xf

    const/16 v5, 0x10

    invoke-static {v4, v5}, Ljava/lang/Character;->forDigit(II)C

    move-result v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v4

    and-int/lit8 v3, v3, 0xf

    invoke-static {v3, v5}, Ljava/lang/Character;->forDigit(II)C

    move-result v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_13

    .line 212
    :cond_31
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
