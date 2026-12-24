.class public final Lcom/samsung/android/settings/extended/ui/K4Media;
.super Ljava/lang/Object;
.source "K4Media.java"


# static fields
.field private static final COLUMNS:[Ljava/lang/String;

.field private static final EXITS:[[Ljava/lang/String;

.field private static final FOLDERS:[[Ljava/lang/String;

.field private static final NA:Ljava/lang/String; = "unavailable"

.field private static final OWNERS:[[Ljava/lang/String;

.field private static final ROWS:I = 0xa

.field private static final UNKNOWN:Ljava/lang/String; = "unknown"

.field static waitMillis:J


# direct methods
.method static constructor <clinit>()V
    .registers 21

    .line 29
    const-wide/16 v0, 0x2710

    sput-wide v0, Lcom/samsung/android/settings/extended/ui/K4Media;->waitMillis:J

    .line 30
    const-string v7, "relative_path"

    const-string v8, "owner_package_name"

    const-string v2, "_id"

    const-string v3, "is_pending"

    const-string v4, "is_trashed"

    const-string v5, "date_added"

    const-string v6, "_size"

    filled-new-array/range {v2 .. v8}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/settings/extended/ui/K4Media;->COLUMNS:[Ljava/lang/String;

    .line 33
    const-string v0, "com.sec.android.app.camera"

    const-string v1, "camera"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v2

    const-string v0, "com.sec.android.gallery3d"

    const-string v3, "gallery"

    filled-new-array {v0, v3}, [Ljava/lang/String;

    move-result-object v4

    const-string v5, "com.google.android.apps.photos"

    filled-new-array {v5, v3}, [Ljava/lang/String;

    move-result-object v3

    const-string v5, "com.samsung.android.app.smartcapture"

    const-string v6, "screen_capture"

    filled-new-array {v5, v6}, [Ljava/lang/String;

    move-result-object v5

    const-string v6, "com.android.systemui"

    const-string v7, "system_ui"

    filled-new-array {v6, v7}, [Ljava/lang/String;

    move-result-object v6

    const-string v7, "com.samsung.android.messaging"

    const-string v8, "messaging"

    filled-new-array {v7, v8}, [Ljava/lang/String;

    move-result-object v7

    const-string v9, "com.google.android.apps.messaging"

    filled-new-array {v9, v8}, [Ljava/lang/String;

    move-result-object v9

    const-string v10, "com.whatsapp"

    filled-new-array {v10, v8}, [Ljava/lang/String;

    move-result-object v10

    const-string v11, "com.whatsapp.w4b"

    filled-new-array {v11, v8}, [Ljava/lang/String;

    move-result-object v11

    const-string v12, "org.telegram.messenger"

    filled-new-array {v12, v8}, [Ljava/lang/String;

    move-result-object v12

    const-string v13, "org.thoughtcrime.securesms"

    filled-new-array {v13, v8}, [Ljava/lang/String;

    move-result-object v13

    const-string v14, "com.facebook.orca"

    filled-new-array {v14, v8}, [Ljava/lang/String;

    move-result-object v14

    const-string v15, "com.viber.voip"

    filled-new-array {v15, v8}, [Ljava/lang/String;

    move-result-object v15

    move-object/from16 v16, v2

    const-string v2, "com.discord"

    filled-new-array {v2, v8}, [Ljava/lang/String;

    move-result-object v2

    const-string v8, "com.sec.android.app.sbrowser"

    move-object/from16 v17, v2

    const-string v2, "browser"

    filled-new-array {v8, v2}, [Ljava/lang/String;

    move-result-object v8

    move-object/from16 v18, v3

    const-string v3, "com.android.chrome"

    filled-new-array {v3, v2}, [Ljava/lang/String;

    move-result-object v3

    move-object/from16 v19, v3

    const-string v3, "org.mozilla.firefox"

    filled-new-array {v3, v2}, [Ljava/lang/String;

    move-result-object v2

    const-string v3, "com.android.providers.downloads"

    move-object/from16 v20, v2

    const-string v2, "downloads"

    filled-new-array {v3, v2}, [Ljava/lang/String;

    move-result-object v2

    move-object/from16 v3, v19

    move-object/from16 v19, v2

    move-object/from16 v2, v16

    move-object/from16 v16, v8

    move-object v8, v9

    move-object v9, v10

    move-object v10, v11

    move-object v11, v12

    move-object v12, v13

    move-object v13, v14

    move-object v14, v15

    move-object/from16 v15, v17

    move-object/from16 v17, v3

    move-object v3, v4

    move-object/from16 v4, v18

    move-object/from16 v18, v20

    filled-new-array/range {v2 .. v19}, [[Ljava/lang/String;

    move-result-object v2

    sput-object v2, Lcom/samsung/android/settings/extended/ui/K4Media;->OWNERS:[[Ljava/lang/String;

    .line 45
    const-string v2, "dcim/camera/"

    filled-new-array {v2, v1}, [Ljava/lang/String;

    move-result-object v3

    const-string v1, "dcim/screenshots/"

    const-string v2, "screenshots"

    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v4

    const-string v1, "pictures/screenshots/"

    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v5

    const-string v1, "download/"

    const-string v2, "download"

    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v6

    const-string v1, "dcim/"

    const-string v2, "dcim"

    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v7

    const-string v1, "pictures/"

    const-string v2, "pictures"

    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v8

    const-string v1, "movies/"

    const-string v2, "movies"

    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v9

    filled-new-array/range {v3 .. v9}, [[Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/samsung/android/settings/extended/ui/K4Media;->FOLDERS:[[Ljava/lang/String;

    .line 49
    const-string v1, "com.google.android.providers.media.module"

    const-string v2, "com.android.providers.media.module"

    const-string v3, "media_exits_provider"

    filled-new-array {v3, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "media_exits_secmedia"

    const-string v3, "com.samsung.android.providers.media"

    filled-new-array {v2, v3}, [Ljava/lang/String;

    move-result-object v2

    const-string v3, "media_exits_gallery"

    filled-new-array {v3, v0}, [Ljava/lang/String;

    move-result-object v0

    filled-new-array {v1, v2, v0}, [[Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/settings/extended/ui/K4Media;->EXITS:[[Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static exits(Landroid/content/Context;Ljava/lang/StringBuilder;[Ljava/lang/String;)V
    .registers 12

    .line 103
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 104
    nop

    .line 106
    const/4 v1, 0x0

    :try_start_7
    const-class v2, Landroid/app/ActivityManager;

    invoke-virtual {p0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/ActivityManager;

    .line 107
    nop

    .line 108
    const/4 v2, 0x1

    move v3, v1

    :goto_12
    array-length v4, p2

    if-ge v2, v4, :cond_6b

    .line 109
    aget-object v4, p2, v2

    invoke-virtual {p0, v4, v1, v1}, Landroid/app/ActivityManager;->getHistoricalProcessExitReasons(Ljava/lang/String;II)Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_1f
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_68

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/app/ApplicationExitInfo;

    .line 111
    invoke-virtual {v5}, Landroid/app/ApplicationExitInfo;->getReason()I

    move-result v6

    packed-switch v6, :pswitch_data_82

    .line 116
    goto :goto_1f

    .line 114
    :pswitch_33
    const-string v6, "anr"

    goto :goto_3e

    .line 113
    :pswitch_36
    const-string v6, "native"

    goto :goto_3e

    .line 112
    :pswitch_39
    const-string v6, "crash"

    goto :goto_3e

    .line 115
    :pswitch_3c
    const-string v6, "low_memory"

    .line 118
    :goto_3e
    add-int/lit8 v7, v3, 0x1

    const/16 v8, 0x8

    if-lt v3, v8, :cond_45

    goto :goto_66

    .line 119
    :cond_45
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v3

    if-lez v3, :cond_50

    const/16 v3, 0x2c

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 120
    :cond_50
    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const/16 v6, 0x40

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v5}, Landroid/app/ApplicationExitInfo;->getTimestamp()J

    move-result-wide v5

    invoke-static {v5, v6}, Lcom/samsung/android/settings/extended/ui/K4State;->time(J)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 121
    nop

    .line 109
    :goto_66
    move v3, v7

    goto :goto_1f

    .line 108
    :cond_68
    add-int/lit8 v2, v2, 0x1

    goto :goto_12

    .line 123
    :cond_6b
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result p0

    if-nez p0, :cond_74

    const-string p0, "none_returned"

    goto :goto_78

    :cond_74
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_78
    .catch Ljava/lang/RuntimeException; {:try_start_7 .. :try_end_78} :catch_79

    .line 124
    :goto_78
    goto :goto_7c

    :catch_79
    move-exception p0

    const-string p0, "unavailable"

    .line 125
    :goto_7c
    aget-object p2, p2, v1

    invoke-static {p1, p2, p0}, Lcom/samsung/android/settings/extended/ui/K4Media;->put(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V

    .line 126
    return-void

    :pswitch_data_82
    .packed-switch 0x3
        :pswitch_3c
        :pswitch_39
        :pswitch_36
        :pswitch_33
    .end packed-switch
.end method

.method private static flag(Landroid/database/Cursor;I)Ljava/lang/String;
    .registers 3

    .line 190
    invoke-interface {p0, p1}, Landroid/database/Cursor;->isNull(I)Z

    move-result v0

    if-eqz v0, :cond_9

    const-string p0, "unknown"

    goto :goto_14

    :cond_9
    invoke-interface {p0, p1}, Landroid/database/Cursor;->getInt(I)I

    move-result p0

    if-nez p0, :cond_12

    const-string p0, "0"

    goto :goto_14

    :cond_12
    const-string p0, "1"

    :goto_14
    return-object p0
.end method

.method private static folder(Ljava/lang/String;)Ljava/lang/String;
    .registers 12

    .line 201
    if-nez p0, :cond_5

    const-string p0, "unknown"

    return-object p0

    .line 202
    :cond_5
    sget-object v0, Lcom/samsung/android/settings/extended/ui/K4Media;->FOLDERS:[[Ljava/lang/String;

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_a
    if-ge v3, v1, :cond_28

    aget-object v4, v0, v3

    .line 203
    aget-object v8, v4, v2

    aget-object v5, v4, v2

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v10

    const/4 v6, 0x1

    const/4 v7, 0x0

    const/4 v9, 0x0

    move-object v5, p0

    invoke-virtual/range {v5 .. v10}, Ljava/lang/String;->regionMatches(ZILjava/lang/String;II)Z

    move-result p0

    if-eqz p0, :cond_24

    const/4 p0, 0x1

    aget-object p0, v4, p0

    return-object p0

    .line 202
    :cond_24
    add-int/lit8 v3, v3, 0x1

    move-object p0, v5

    goto :goto_a

    .line 204
    :cond_28
    const-string p0, "other"

    return-object p0
.end method

.method static synthetic lambda$rows$0(Landroid/content/Context;Landroid/os/CancellationSignal;[Ljava/lang/String;)V
    .registers 3

    .line 132
    invoke-static {p0, p1}, Lcom/samsung/android/settings/extended/ui/K4Media;->query(Landroid/content/Context;Landroid/os/CancellationSignal;)Ljava/lang/String;

    move-result-object p0

    .line 133
    monitor-enter p2

    const/4 p1, 0x0

    :try_start_6
    aput-object p0, p2, p1

    monitor-exit p2

    .line 134
    return-void

    .line 133
    :catchall_a
    move-exception p0

    monitor-exit p2
    :try_end_c
    .catchall {:try_start_6 .. :try_end_c} :catchall_a

    throw p0
.end method

.method private static open(Landroid/content/ContentProviderClient;Landroid/net/Uri;)Ljava/lang/String;
    .registers 7

    .line 209
    const-string v0, "failed"

    :try_start_2
    const-string v1, "r"

    invoke-virtual {p0, p1, v1}, Landroid/content/ContentProviderClient;->openFile(Landroid/net/Uri;Ljava/lang/String;)Landroid/os/ParcelFileDescriptor;

    move-result-object p0

    .line 210
    if-nez p0, :cond_10

    .line 212
    if-eqz p0, :cond_f

    invoke-virtual {p0}, Landroid/os/ParcelFileDescriptor;->close()V
    :try_end_f
    .catch Ljava/io/FileNotFoundException; {:try_start_2 .. :try_end_f} :catch_35
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_f} :catch_31

    .line 210
    :cond_f
    return-object v0

    .line 211
    :cond_10
    :try_start_10
    invoke-virtual {p0}, Landroid/os/ParcelFileDescriptor;->getStatSize()J

    move-result-wide v1

    const-wide/16 v3, 0x0

    cmp-long p1, v1, v3

    if-nez p1, :cond_1d

    const-string p1, "empty"

    goto :goto_1f

    :cond_1d
    const-string p1, "ok"
    :try_end_1f
    .catchall {:try_start_10 .. :try_end_1f} :catchall_25

    .line 212
    :goto_1f
    if-eqz p0, :cond_24

    :try_start_21
    invoke-virtual {p0}, Landroid/os/ParcelFileDescriptor;->close()V
    :try_end_24
    .catch Ljava/io/FileNotFoundException; {:try_start_21 .. :try_end_24} :catch_35
    .catch Ljava/lang/Exception; {:try_start_21 .. :try_end_24} :catch_31

    .line 211
    :cond_24
    return-object p1

    .line 209
    :catchall_25
    move-exception p1

    if-eqz p0, :cond_30

    :try_start_28
    invoke-virtual {p0}, Landroid/os/ParcelFileDescriptor;->close()V
    :try_end_2b
    .catchall {:try_start_28 .. :try_end_2b} :catchall_2c

    goto :goto_30

    :catchall_2c
    move-exception p0

    :try_start_2d
    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_30
    :goto_30
    throw p1
    :try_end_31
    .catch Ljava/io/FileNotFoundException; {:try_start_2d .. :try_end_31} :catch_35
    .catch Ljava/lang/Exception; {:try_start_2d .. :try_end_31} :catch_31

    .line 215
    :catch_31
    move-exception p0

    .line 216
    const-string p0, "unknown"

    return-object p0

    .line 212
    :catch_35
    move-exception p0

    .line 213
    invoke-virtual {p0}, Ljava/io/FileNotFoundException;->getMessage()Ljava/lang/String;

    move-result-object p0

    .line 214
    if-eqz p0, :cond_46

    const-string p1, "ENOENT"

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_46

    const-string v0, "missing"

    :cond_46
    return-object v0
.end method

.method private static owner(Ljava/lang/String;)Ljava/lang/String;
    .registers 7

    .line 195
    if-nez p0, :cond_5

    const-string p0, "unknown"

    return-object p0

    .line 196
    :cond_5
    sget-object v0, Lcom/samsung/android/settings/extended/ui/K4Media;->OWNERS:[[Ljava/lang/String;

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_a
    if-ge v3, v1, :cond_1d

    aget-object v4, v0, v3

    aget-object v5, v4, v2

    invoke-virtual {v5, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1a

    const/4 p0, 0x1

    aget-object p0, v4, p0

    return-object p0

    :cond_1a
    add-int/lit8 v3, v3, 0x1

    goto :goto_a

    .line 197
    :cond_1d
    const-string p0, "other"

    return-object p0
.end method

.method private static put(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    .line 56
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const/16 p1, 0x3d

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const/16 p1, 0xa

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 57
    return-void
.end method

.method private static query(Landroid/content/Context;Landroid/os/CancellationSignal;)Ljava/lang/String;
    .registers 24

    .line 147
    const-string v1, "media_rows"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 150
    const-string v3, "unknown"

    .line 151
    :try_start_9
    invoke-static {}, Landroid/os/Environment;->isExternalStorageManager()Z

    move-result v0

    if-eqz v0, :cond_12

    const-string v0, "all"
    :try_end_11
    .catch Ljava/lang/RuntimeException; {:try_start_9 .. :try_end_11} :catch_14

    goto :goto_13

    :cond_12
    move-object v0, v3

    .line 152
    :goto_13
    goto :goto_16

    :catch_14
    move-exception v0

    move-object v0, v3

    .line 153
    :goto_16
    const-string v4, "media_rows_scope"

    invoke-static {v2, v4, v0}, Lcom/samsung/android/settings/extended/ui/K4Media;->put(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V

    .line 154
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 155
    nop

    .line 156
    const-string v4, "external"

    invoke-static {v4}, Landroid/provider/MediaStore$Files;->getContentUri(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v4

    .line 158
    :try_start_27
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v5

    invoke-virtual {v5, v4}, Landroid/content/ContentResolver;->acquireUnstableContentProviderClient(Landroid/net/Uri;)Landroid/content/ContentProviderClient;

    move-result-object v5
    :try_end_2f
    .catch Ljava/lang/Exception; {:try_start_27 .. :try_end_2f} :catch_191
    .catch Ljava/lang/LinkageError; {:try_start_27 .. :try_end_2f} :catch_191

    .line 159
    :try_start_2f
    new-instance v6, Landroid/os/Bundle;

    invoke-direct {v6}, Landroid/os/Bundle;-><init>()V

    .line 160
    const-string v7, "android:query-arg-match-pending"

    const/4 v8, 0x1

    invoke-virtual {v6, v7, v8}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 161
    const-string v7, "android:query-arg-match-trashed"

    invoke-virtual {v6, v7, v8}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 162
    const-string v7, "android:query-arg-sql-selection"

    const-string v9, "media_type IN (1,3)"

    invoke-virtual {v6, v7, v9}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 163
    const-string v7, "android:query-arg-sql-sort-order"

    const-string v9, "date_added DESC, _id DESC"

    invoke-virtual {v6, v7, v9}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 164
    const-string v7, "android:query-arg-limit"

    const/16 v9, 0xa

    invoke-virtual {v6, v7, v9}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 165
    sget-object v7, Lcom/samsung/android/settings/extended/ui/K4Media;->COLUMNS:[Ljava/lang/String;

    move-object/from16 v10, p1

    invoke-virtual {v5, v4, v7, v6, v10}, Landroid/content/ContentProviderClient;->query(Landroid/net/Uri;[Ljava/lang/String;Landroid/os/Bundle;Landroid/os/CancellationSignal;)Landroid/database/Cursor;

    move-result-object v6
    :try_end_5c
    .catchall {:try_start_2f .. :try_end_5c} :catchall_184

    .line 166
    :try_start_5c
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v10

    const-wide/16 v12, 0x3e8

    div-long/2addr v10, v12

    const/4 v12, 0x0

    .line 167
    :goto_64
    if-ge v12, v9, :cond_15c

    invoke-interface {v6}, Landroid/database/Cursor;->moveToNext()Z

    move-result v13

    if-eqz v13, :cond_15c

    .line 168
    add-int/lit8 v12, v12, 0x1

    .line 169
    nop

    .line 170
    const/4 v13, 0x3

    invoke-interface {v6, v13}, Landroid/database/Cursor;->isNull(I)Z

    move-result v14

    const-wide/16 v15, 0x0

    if-nez v14, :cond_92

    .line 171
    invoke-interface {v6, v13}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v13

    sub-long v13, v10, v13

    const-wide/16 v17, 0x3c

    div-long v13, v13, v17

    .line 172
    cmp-long v17, v13, v15

    if-ltz v17, :cond_92

    const-wide/32 v17, 0x98967f

    cmp-long v17, v13, v17

    if-gtz v17, :cond_92

    invoke-static {v13, v14}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v13

    goto :goto_93

    .line 174
    :cond_92
    move-object v13, v3

    :goto_93
    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "media_row_"

    invoke-virtual {v14, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v6, v8}, Lcom/samsung/android/settings/extended/ui/K4Media;->flag(Landroid/database/Cursor;I)Ljava/lang/String;

    move-result-object v14

    const/4 v8, 0x2

    invoke-static {v6, v8}, Lcom/samsung/android/settings/extended/ui/K4Media;->flag(Landroid/database/Cursor;I)Ljava/lang/String;

    move-result-object v8

    .line 175
    move-wide/from16 v18, v15

    const/4 v15, 0x6

    invoke-interface {v6, v15}, Landroid/database/Cursor;->isNull(I)Z

    move-result v16

    const/16 v20, 0x0

    if-eqz v16, :cond_bd

    move-object/from16 v15, v20

    goto :goto_c1

    :cond_bd
    invoke-interface {v6, v15}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v15

    :goto_c1
    invoke-static {v15}, Lcom/samsung/android/settings/extended/ui/K4Media;->owner(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    .line 176
    const/4 v7, 0x5

    invoke-interface {v6, v7}, Landroid/database/Cursor;->isNull(I)Z

    move-result v16

    if-eqz v16, :cond_cd

    goto :goto_d1

    :cond_cd
    invoke-interface {v6, v7}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v20

    :goto_d1
    invoke-static/range {v20 .. v20}, Lcom/samsung/android/settings/extended/ui/K4Media;->folder(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 177
    move-object/from16 v16, v3

    const/4 v3, 0x4

    invoke-interface {v6, v3}, Landroid/database/Cursor;->isNull(I)Z

    move-result v20

    if-eqz v20, :cond_e1

    move-object/from16 v3, v16

    goto :goto_ee

    :cond_e1
    invoke-interface {v6, v3}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v20

    cmp-long v3, v20, v18

    if-nez v3, :cond_ec

    const-string v3, "1"

    goto :goto_ee

    :cond_ec
    const-string v3, "0"

    .line 178
    :goto_ee
    move-wide/from16 v18, v10

    move/from16 p1, v12

    const/4 v10, 0x0

    invoke-interface {v6, v10}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v11

    invoke-static {v4, v11, v12}, Landroid/content/ContentUris;->withAppendedId(Landroid/net/Uri;J)Landroid/net/Uri;

    move-result-object v11

    invoke-static {v5, v11}, Lcom/samsung/android/settings/extended/ui/K4Media;->open(Landroid/content/ContentProviderClient;Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v11

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "pending:"

    invoke-virtual {v12, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v12, ",trashed:"

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v10, ",age_min:"

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v10, ",owner:"

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v10, ",folder:"

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, ",size0:"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v7, ",file:"

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 174
    invoke-static {v0, v9, v3}, Lcom/samsung/android/settings/extended/ui/K4Media;->put(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_151
    .catchall {:try_start_5c .. :try_end_151} :catchall_177

    .line 179
    move/from16 v12, p1

    move-object/from16 v3, v16

    move-wide/from16 v10, v18

    const/4 v8, 0x1

    const/16 v9, 0xa

    goto/16 :goto_64

    .line 180
    :cond_15c
    if-eqz v6, :cond_161

    :try_start_15e
    invoke-interface {v6}, Landroid/database/Cursor;->close()V
    :try_end_161
    .catchall {:try_start_15e .. :try_end_161} :catchall_184

    .line 181
    :cond_161
    if-eqz v5, :cond_166

    :try_start_163
    invoke-virtual {v5}, Landroid/content/ContentProviderClient;->close()V
    :try_end_166
    .catch Ljava/lang/Exception; {:try_start_163 .. :try_end_166} :catch_191
    .catch Ljava/lang/LinkageError; {:try_start_163 .. :try_end_166} :catch_191

    .line 184
    :cond_166
    nop

    .line 185
    invoke-static {v12}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v1, v3}, Lcom/samsung/android/settings/extended/ui/K4Media;->put(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V

    .line 186
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 165
    :catchall_177
    move-exception v0

    move-object v3, v0

    if-eqz v6, :cond_183

    :try_start_17b
    invoke-interface {v6}, Landroid/database/Cursor;->close()V
    :try_end_17e
    .catchall {:try_start_17b .. :try_end_17e} :catchall_17f

    goto :goto_183

    :catchall_17f
    move-exception v0

    :try_start_180
    invoke-virtual {v3, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_183
    :goto_183
    throw v3
    :try_end_184
    .catchall {:try_start_180 .. :try_end_184} :catchall_184

    .line 158
    :catchall_184
    move-exception v0

    move-object v3, v0

    if-eqz v5, :cond_190

    :try_start_188
    invoke-virtual {v5}, Landroid/content/ContentProviderClient;->close()V
    :try_end_18b
    .catchall {:try_start_188 .. :try_end_18b} :catchall_18c

    goto :goto_190

    :catchall_18c
    move-exception v0

    :try_start_18d
    invoke-virtual {v3, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_190
    :goto_190
    throw v3
    :try_end_191
    .catch Ljava/lang/Exception; {:try_start_18d .. :try_end_191} :catch_191
    .catch Ljava/lang/LinkageError; {:try_start_18d .. :try_end_191} :catch_191

    .line 181
    :catch_191
    move-exception v0

    .line 182
    const-string v0, "unavailable"

    invoke-static {v2, v1, v0}, Lcom/samsung/android/settings/extended/ui/K4Media;->put(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V

    .line 183
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static rows(Landroid/content/Context;)Ljava/lang/String;
    .registers 7

    .line 129
    new-instance v0, Landroid/os/CancellationSignal;

    invoke-direct {v0}, Landroid/os/CancellationSignal;-><init>()V

    .line 130
    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/String;

    .line 131
    new-instance v3, Ljava/lang/Thread;

    new-instance v4, Lcom/samsung/android/settings/extended/ui/K4Media$$ExternalSyntheticLambda0;

    invoke-direct {v4, p0, v0, v2}, Lcom/samsung/android/settings/extended/ui/K4Media$$ExternalSyntheticLambda0;-><init>(Landroid/content/Context;Landroid/os/CancellationSignal;[Ljava/lang/String;)V

    const-string p0, "k4-media"

    invoke-direct {v3, v4, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 135
    invoke-virtual {v3, v1}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 136
    invoke-virtual {v3}, Ljava/lang/Thread;->start()V

    .line 137
    :try_start_1a
    sget-wide v4, Lcom/samsung/android/settings/extended/ui/K4Media;->waitMillis:J

    invoke-virtual {v3, v4, v5}, Ljava/lang/Thread;->join(J)V
    :try_end_1f
    .catch Ljava/lang/InterruptedException; {:try_start_1a .. :try_end_1f} :catch_20

    .line 138
    goto :goto_28

    :catch_20
    move-exception p0

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Thread;->interrupt()V

    .line 139
    :goto_28
    monitor-enter v2

    .line 140
    const/4 p0, 0x0

    :try_start_2a
    aget-object v1, v2, p0

    if-eqz v1, :cond_32

    aget-object p0, v2, p0

    monitor-exit v2

    return-object p0

    .line 141
    :cond_32
    monitor-exit v2
    :try_end_33
    .catchall {:try_start_2a .. :try_end_33} :catchall_39

    .line 142
    invoke-virtual {v0}, Landroid/os/CancellationSignal;->cancel()V

    .line 143
    const-string p0, "media_rows_scope=unknown\nmedia_rows=unavailable\n"

    return-object p0

    .line 141
    :catchall_39
    move-exception p0

    :try_start_3a
    monitor-exit v2
    :try_end_3b
    .catchall {:try_start_3a .. :try_end_3b} :catchall_39

    throw p0
.end method

.method private static storage(Landroid/content/Context;Ljava/lang/StringBuilder;)V
    .registers 9

    .line 68
    const-string v0, "unavailable"

    .line 70
    :try_start_2
    new-instance v1, Landroid/os/StatFs;

    invoke-static {}, Landroid/os/Environment;->getDataDirectory()Ljava/io/File;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/os/StatFs;-><init>(Ljava/lang/String;)V

    .line 71
    invoke-virtual {v1}, Landroid/os/StatFs;->getAvailableBytes()J

    move-result-wide v2

    const/16 v4, 0x14

    shr-long/2addr v2, v4

    invoke-static {v2, v3}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v2
    :try_end_1a
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_1a} :catch_27

    .line 72
    :try_start_1a
    invoke-virtual {v1}, Landroid/os/StatFs;->getTotalBytes()J

    move-result-wide v5

    shr-long v3, v5, v4

    invoke-static {v3, v4}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v1
    :try_end_24
    .catch Ljava/lang/RuntimeException; {:try_start_1a .. :try_end_24} :catch_25

    .line 73
    goto :goto_2a

    :catch_25
    move-exception v1

    goto :goto_29

    :catch_27
    move-exception v1

    move-object v2, v0

    :goto_29
    move-object v1, v0

    .line 74
    :goto_2a
    :try_start_2a
    invoke-static {}, Landroid/os/Environment;->getExternalStorageState()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/samsung/android/settings/extended/ui/K4Media;->volume(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3
    :try_end_32
    .catch Ljava/lang/RuntimeException; {:try_start_2a .. :try_end_32} :catch_33

    .line 75
    goto :goto_35

    :catch_33
    move-exception v3

    move-object v3, v0

    .line 77
    :goto_35
    :try_start_35
    const-string v4, "none"

    .line 78
    const-class v5, Landroid/os/storage/StorageManager;

    invoke-virtual {p0, v5}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/os/storage/StorageManager;

    invoke-virtual {p0}, Landroid/os/storage/StorageManager;->getStorageVolumes()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_47
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_64

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/os/storage/StorageVolume;

    .line 79
    invoke-virtual {v5}, Landroid/os/storage/StorageVolume;->isRemovable()Z

    move-result v6

    if-nez v6, :cond_5a

    goto :goto_47

    .line 80
    :cond_5a
    invoke-virtual {v5}, Landroid/os/storage/StorageVolume;->getState()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/samsung/android/settings/extended/ui/K4Media;->volume(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_62
    .catch Ljava/lang/RuntimeException; {:try_start_35 .. :try_end_62} :catch_66

    .line 81
    move-object v0, p0

    goto :goto_65

    .line 78
    :cond_64
    move-object v0, v4

    .line 83
    :goto_65
    goto :goto_67

    .line 84
    :catch_66
    move-exception p0

    :goto_67
    nop

    .line 85
    const-string p0, "data_free_mib"

    invoke-static {p1, p0, v2}, Lcom/samsung/android/settings/extended/ui/K4Media;->put(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V

    .line 86
    const-string p0, "data_total_mib"

    invoke-static {p1, p0, v1}, Lcom/samsung/android/settings/extended/ui/K4Media;->put(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V

    .line 87
    const-string p0, "volume_primary"

    invoke-static {p1, p0, v3}, Lcom/samsung/android/settings/extended/ui/K4Media;->put(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V

    .line 88
    const-string p0, "volume_removable"

    invoke-static {p1, p0, v0}, Lcom/samsung/android/settings/extended/ui/K4Media;->put(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V

    .line 89
    return-void
.end method

.method public static summary(Landroid/content/Context;)Ljava/lang/String;
    .registers 6

    .line 60
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 61
    invoke-static {p0, v0}, Lcom/samsung/android/settings/extended/ui/K4Media;->storage(Landroid/content/Context;Ljava/lang/StringBuilder;)V

    .line 62
    sget-object v1, Lcom/samsung/android/settings/extended/ui/K4Media;->EXITS:[[Ljava/lang/String;

    array-length v2, v1

    const/4 v3, 0x0

    :goto_c
    if-ge v3, v2, :cond_16

    aget-object v4, v1, v3

    invoke-static {p0, v0, v4}, Lcom/samsung/android/settings/extended/ui/K4Media;->exits(Landroid/content/Context;Ljava/lang/StringBuilder;[Ljava/lang/String;)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_c

    .line 63
    :cond_16
    invoke-static {p0}, Lcom/samsung/android/settings/extended/ui/K4Media;->rows(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 64
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static volume(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 92
    if-nez p0, :cond_5

    const-string p0, "unavailable"

    return-object p0

    .line 93
    :cond_5
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_7c

    :cond_c
    goto/16 :goto_74

    :sswitch_e
    const-string v0, "checking"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c

    const/4 v0, 0x5

    goto :goto_75

    :sswitch_18
    const-string v0, "mounted_ro"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c

    const/4 v0, 0x1

    goto :goto_75

    :sswitch_22
    const-string v0, "mounted"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c

    const/4 v0, 0x0

    goto :goto_75

    :sswitch_2c
    const-string v0, "bad_removal"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c

    const/16 v0, 0x8

    goto :goto_75

    :sswitch_37
    const-string v0, "removed"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c

    const/4 v0, 0x3

    goto :goto_75

    :sswitch_41
    const-string v0, "unmountable"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c

    const/4 v0, 0x7

    goto :goto_75

    :sswitch_4b
    const-string v0, "nofs"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c

    const/4 v0, 0x6

    goto :goto_75

    :sswitch_55
    const-string v0, "shared"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c

    const/16 v0, 0x9

    goto :goto_75

    :sswitch_60
    const-string v0, "unmounted"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c

    const/4 v0, 0x2

    goto :goto_75

    :sswitch_6a
    const-string v0, "ejecting"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c

    const/4 v0, 0x4

    goto :goto_75

    :goto_74
    const/4 v0, -0x1

    :goto_75
    packed-switch v0, :pswitch_data_a6

    .line 97
    const-string p0, "other"

    return-object p0

    .line 96
    :pswitch_7b
    return-object p0

    :sswitch_data_7c
    .sparse-switch
        -0x6ad1e28f -> :sswitch_6a
        -0x4fe25641 -> :sswitch_60
        -0x35db539b -> :sswitch_55
        0x33ae4e -> :sswitch_4b
        0x1f586a7a -> :sswitch_41
        0x41141860 -> :sswitch_37
        0x47bf65b2 -> :sswitch_2c
        0x4a15a678 -> :sswitch_22
        0x4d789964 -> :sswitch_18
        0x5b9b35da -> :sswitch_e
    .end sparse-switch

    :pswitch_data_a6
    .packed-switch 0x0
        :pswitch_7b
        :pswitch_7b
        :pswitch_7b
        :pswitch_7b
        :pswitch_7b
        :pswitch_7b
        :pswitch_7b
        :pswitch_7b
        :pswitch_7b
        :pswitch_7b
    .end packed-switch
.end method
