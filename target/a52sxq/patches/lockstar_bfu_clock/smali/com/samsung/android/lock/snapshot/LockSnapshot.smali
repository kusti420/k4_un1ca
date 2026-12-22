.class public final Lcom/samsung/android/lock/snapshot/LockSnapshot;
.super Ljava/lang/Object;
.source "LockSnapshot.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/samsung/android/lock/snapshot/LockSnapshot$Reads;,
        Lcom/samsung/android/lock/snapshot/LockSnapshot$Writer;
    }
.end annotation


# static fields
.field private static final blacklist AUTHORITY:Ljava/lang/String; = "com.samsung.systemui.lockstar.provider.LockScreenDataContent"

.field private static final blacklist FILE_NAME:Ljava/lang/String; = "lockstar_snapshot.json"

.field private static final blacklist FORMAT:I = 0x1

.field private static final blacklist MAX_ENTRIES:I = 0x100

.field private static final blacklist PROP:Ljava/lang/String; = "persist.sys.lock_bfu_snapshot"

.field static final blacklist TAG:Ljava/lang/String; = "LockSnapshot"

.field private static final blacklist WRITE_DELAY_MS:J = 0x3e8L

.field private static blacklist sDeferred:Ljava/util/LinkedHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedHashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static blacklist sEntries:Ljava/util/LinkedHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedHashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static blacklist sGeneration:J

.field private static blacklist sHandler:Landroid/os/Handler;

.field private static final blacklist sInCall:Ljava/lang/ThreadLocal;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ThreadLocal<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private static final blacklist sLock:Ljava/lang/Object;

.field private static volatile blacklist sProcess:I

.field private static blacklist sRetried:Z

.field private static blacklist sSaved:J

.field private static blacklist sWritePending:Z


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 56
    new-instance v0, Ljava/lang/ThreadLocal;

    invoke-direct {v0}, Ljava/lang/ThreadLocal;-><init>()V

    sput-object v0, Lcom/samsung/android/lock/snapshot/LockSnapshot;->sInCall:Ljava/lang/ThreadLocal;

    .line 60
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/samsung/android/lock/snapshot/LockSnapshot;->sLock:Ljava/lang/Object;

    return-void
.end method

.method private constructor blacklist <init>()V
    .registers 1

    .line 80
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 81
    return-void
.end method

.method public static blacklist call(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;
    .registers 14

    .line 105
    invoke-static {}, Lcom/samsung/android/lock/snapshot/LockSnapshot;->mode()I

    move-result v0

    invoke-static {v0, p2, p3, p4}, Lcom/samsung/android/lock/snapshot/LockSnapshot;->key(ILjava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Ljava/lang/String;

    move-result-object v2

    .line 106
    if-nez v2, :cond_f

    .line 107
    invoke-static {p0, p1, p2, p3, p4}, Lcom/samsung/android/lock/snapshot/LockSnapshot;->real(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;

    move-result-object p0

    return-object p0

    .line 109
    :cond_f
    invoke-static {}, Landroid/app/ActivityThread;->currentApplication()Landroid/app/Application;

    move-result-object v1

    .line 110
    if-nez v1, :cond_1a

    .line 111
    invoke-static {p0, p1, p2, p3, p4}, Lcom/samsung/android/lock/snapshot/LockSnapshot;->real(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;

    move-result-object p0

    return-object p0

    .line 113
    :cond_1a
    invoke-static {v1}, Lcom/samsung/android/lock/snapshot/LockSnapshot;->unlocked(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_68

    .line 114
    invoke-static {v1, v2}, Lcom/samsung/android/lock/snapshot/LockSnapshot;->lookup(Landroid/content/Context;Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v0

    .line 115
    const/16 v1, 0x20

    const/16 v3, 0xa

    if-eqz v0, :cond_47

    .line 116
    const-string p0, "LockSnapshot"

    invoke-virtual {v2, v3, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "locked: stored answer for "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 117
    return-object v0

    .line 119
    :cond_47
    const-string v0, "LockSnapshot"

    invoke-virtual {v2, v3, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "locked: nothing stored for "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 120
    invoke-static {p0, p1, p2, p3, p4}, Lcom/samsung/android/lock/snapshot/LockSnapshot;->real(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;

    move-result-object p0

    return-object p0

    .line 124
    :cond_68
    sget-object v3, Lcom/samsung/android/lock/snapshot/LockSnapshot;->sLock:Ljava/lang/Object;

    monitor-enter v3

    .line 125
    :try_start_6b
    sget-object v0, Lcom/samsung/android/lock/snapshot/LockSnapshot$Reads;->BY_KEY:Ljava/util/Map;

    invoke-interface {v0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/samsung/android/lock/snapshot/LockSnapshot$Reads;

    .line 126
    if-nez v0, :cond_81

    .line 127
    new-instance v0, Lcom/samsung/android/lock/snapshot/LockSnapshot$Reads;

    invoke-direct {v0}, Lcom/samsung/android/lock/snapshot/LockSnapshot$Reads;-><init>()V

    .line 128
    sget-object v4, Lcom/samsung/android/lock/snapshot/LockSnapshot$Reads;->BY_KEY:Ljava/util/Map;

    invoke-interface {v4, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object v4, v0

    goto :goto_82

    .line 126
    :cond_81
    move-object v4, v0

    .line 130
    :goto_82
    iget v0, v4, Lcom/samsung/android/lock/snapshot/LockSnapshot$Reads;->active:I

    add-int/lit8 v0, v0, 0x1

    iput v0, v4, Lcom/samsung/android/lock/snapshot/LockSnapshot$Reads;->active:I

    .line 131
    iget-wide v5, v4, Lcom/samsung/android/lock/snapshot/LockSnapshot$Reads;->issued:J

    const-wide/16 v7, 0x1

    add-long/2addr v5, v7

    iput-wide v5, v4, Lcom/samsung/android/lock/snapshot/LockSnapshot$Reads;->issued:J

    .line 132
    monitor-exit v3
    :try_end_90
    .catchall {:try_start_6b .. :try_end_90} :catchall_d0

    .line 136
    :try_start_90
    invoke-static {p0, p1, p2, p3, p4}, Lcom/samsung/android/lock/snapshot/LockSnapshot;->real(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;

    move-result-object v3
    :try_end_94
    .catchall {:try_start_90 .. :try_end_94} :catchall_b8

    .line 138
    :try_start_94
    invoke-static/range {v1 .. v6}, Lcom/samsung/android/lock/snapshot/LockSnapshot;->record(Landroid/content/Context;Ljava/lang/String;Landroid/os/Bundle;Lcom/samsung/android/lock/snapshot/LockSnapshot$Reads;J)V
    :try_end_97
    .catchall {:try_start_94 .. :try_end_97} :catchall_98

    .line 141
    goto :goto_a1

    .line 139
    :catchall_98
    move-exception v0

    move-object p0, v0

    .line 140
    :try_start_9a
    const-string p1, "LockSnapshot"

    const-string p2, "record failed"

    invoke-static {p1, p2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_a1
    .catchall {:try_start_9a .. :try_end_a1} :catchall_b8

    .line 142
    :goto_a1
    nop

    .line 144
    sget-object p0, Lcom/samsung/android/lock/snapshot/LockSnapshot;->sLock:Ljava/lang/Object;

    monitor-enter p0

    .line 145
    :try_start_a5
    iget p1, v4, Lcom/samsung/android/lock/snapshot/LockSnapshot$Reads;->active:I

    add-int/lit8 p1, p1, -0x1

    iput p1, v4, Lcom/samsung/android/lock/snapshot/LockSnapshot$Reads;->active:I

    if-nez p1, :cond_b2

    sget-object p1, Lcom/samsung/android/lock/snapshot/LockSnapshot$Reads;->BY_KEY:Ljava/util/Map;

    invoke-interface {p1, v2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 146
    :cond_b2
    monitor-exit p0

    .line 142
    return-object v3

    .line 146
    :catchall_b4
    move-exception v0

    move-object p1, v0

    monitor-exit p0
    :try_end_b7
    .catchall {:try_start_a5 .. :try_end_b7} :catchall_b4

    throw p1

    .line 144
    :catchall_b8
    move-exception v0

    move-object p0, v0

    sget-object p1, Lcom/samsung/android/lock/snapshot/LockSnapshot;->sLock:Ljava/lang/Object;

    monitor-enter p1

    .line 145
    :try_start_bd
    iget p2, v4, Lcom/samsung/android/lock/snapshot/LockSnapshot$Reads;->active:I

    add-int/lit8 p2, p2, -0x1

    iput p2, v4, Lcom/samsung/android/lock/snapshot/LockSnapshot$Reads;->active:I

    if-nez p2, :cond_ca

    sget-object p2, Lcom/samsung/android/lock/snapshot/LockSnapshot$Reads;->BY_KEY:Ljava/util/Map;

    invoke-interface {p2, v2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 146
    :cond_ca
    monitor-exit p1
    :try_end_cb
    .catchall {:try_start_bd .. :try_end_cb} :catchall_cc

    .line 147
    throw p0

    .line 146
    :catchall_cc
    move-exception v0

    move-object p0, v0

    :try_start_ce
    monitor-exit p1
    :try_end_cf
    .catchall {:try_start_ce .. :try_end_cf} :catchall_cc

    throw p0

    .line 132
    :catchall_d0
    move-exception v0

    move-object p0, v0

    :try_start_d2
    monitor-exit v3
    :try_end_d3
    .catchall {:try_start_d2 .. :try_end_d3} :catchall_d0

    throw p0
.end method

.method private static blacklist complete(Landroid/content/Context;JZ)V
    .registers 6

    .line 431
    const/4 v0, 0x0

    sput-boolean v0, Lcom/samsung/android/lock/snapshot/LockSnapshot;->sWritePending:Z

    .line 432
    if-eqz p3, :cond_7

    sput-wide p1, Lcom/samsung/android/lock/snapshot/LockSnapshot;->sSaved:J

    .line 433
    :cond_7
    sget-wide v0, Lcom/samsung/android/lock/snapshot/LockSnapshot;->sGeneration:J

    cmp-long p1, v0, p1

    if-eqz p1, :cond_11

    .line 434
    invoke-static {p0}, Lcom/samsung/android/lock/snapshot/LockSnapshot;->scheduleWrite(Landroid/content/Context;)V

    goto :goto_1d

    .line 435
    :cond_11
    if-nez p3, :cond_1d

    sget-boolean p1, Lcom/samsung/android/lock/snapshot/LockSnapshot;->sRetried:Z

    if-nez p1, :cond_1d

    .line 436
    const/4 p1, 0x1

    sput-boolean p1, Lcom/samsung/android/lock/snapshot/LockSnapshot;->sRetried:Z

    .line 437
    invoke-static {p0}, Lcom/samsung/android/lock/snapshot/LockSnapshot;->scheduleWrite(Landroid/content/Context;)V

    .line 439
    :cond_1d
    :goto_1d
    return-void
.end method

.method private static blacklist file(Landroid/content/Context;)Ljava/io/File;
    .registers 3

    .line 268
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->createDeviceProtectedStorageContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p0

    const-string v1, "lockstar_snapshot.json"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method public static blacklist handles(Ljava/lang/String;)Z
    .registers 4

    .line 85
    const-string v0, "com.samsung.systemui.lockstar.provider.LockScreenDataContent"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    const/4 v0, 0x0

    if-nez p0, :cond_a

    .line 86
    return v0

    .line 88
    :cond_a
    sget-object p0, Lcom/samsung/android/lock/snapshot/LockSnapshot;->sInCall:Ljava/lang/ThreadLocal;

    invoke-virtual {p0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object p0

    if-eqz p0, :cond_13

    .line 89
    return v0

    .line 91
    :cond_13
    sget p0, Lcom/samsung/android/lock/snapshot/LockSnapshot;->sProcess:I

    .line 92
    const/4 v1, 0x1

    if-nez p0, :cond_30

    .line 93
    invoke-static {}, Landroid/app/ActivityThread;->currentApplication()Landroid/app/Application;

    move-result-object p0

    .line 94
    if-nez p0, :cond_1f

    .line 95
    return v0

    .line 97
    :cond_1f
    const-string v2, "com.android.systemui"

    invoke-virtual {p0}, Landroid/app/Application;->getPackageName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2d

    move p0, v1

    goto :goto_2e

    :cond_2d
    const/4 p0, -0x1

    .line 98
    :goto_2e
    sput p0, Lcom/samsung/android/lock/snapshot/LockSnapshot;->sProcess:I

    .line 100
    :cond_30
    if-ne p0, v1, :cond_39

    invoke-static {}, Lcom/samsung/android/lock/snapshot/LockSnapshot;->mode()I

    move-result p0

    if-eqz p0, :cond_39

    move v0, v1

    :cond_39
    return v0
.end method

.method static blacklist key(ILjava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Ljava/lang/String;
    .registers 8

    .line 178
    const/4 v0, 0x0

    if-nez p2, :cond_4

    .line 179
    return-object v0

    .line 181
    :cond_4
    const-string v1, "get"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2d

    .line 182
    const-string p0, "item"

    invoke-virtual {p0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_42

    const-string p0, "items"

    invoke-virtual {p0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_42

    const-string p0, "lock_data_bundle"

    invoke-virtual {p0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_42

    .line 183
    const-string p0, "all_item_keys"

    invoke-virtual {p0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_42

    .line 184
    return-object v0

    .line 186
    :cond_2d
    const-string v1, "lock-star-get"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_bf

    .line 187
    const/4 v1, 0x2

    if-lt p0, v1, :cond_be

    const-string p0, "lock_star_enabled"

    invoke-virtual {p0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_42

    goto/16 :goto_be

    .line 193
    :cond_42
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/16 p1, 0xa

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    .line 194
    if-eqz p3, :cond_b9

    .line 195
    new-instance p2, Ljava/util/ArrayList;

    invoke-virtual {p3}, Landroid/os/Bundle;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-direct {p2, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 196
    invoke-static {p2}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    .line 197
    invoke-virtual {p2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_63
    :goto_63
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_b9

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 200
    const-string v2, "primary_result"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_63

    const-string v2, "request_from"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_80

    .line 201
    goto :goto_63

    .line 203
    :cond_80
    invoke-virtual {p3, v1}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    .line 205
    if-eqz v2, :cond_a3

    instance-of v3, v2, Ljava/lang/String;

    if-nez v3, :cond_a3

    instance-of v3, v2, Ljava/lang/Boolean;

    if-nez v3, :cond_a3

    instance-of v3, v2, Ljava/lang/Integer;

    if-nez v3, :cond_a3

    instance-of v3, v2, Ljava/lang/Long;

    if-eqz v3, :cond_97

    goto :goto_a3

    .line 208
    :cond_97
    instance-of v3, v2, [Ljava/lang/String;

    if-eqz v3, :cond_a2

    .line 209
    check-cast v2, [Ljava/lang/String;

    invoke-static {v2}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    goto :goto_a7

    .line 211
    :cond_a2
    return-object v0

    .line 207
    :cond_a3
    :goto_a3
    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    .line 213
    :goto_a7
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const/16 v3, 0x3d

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 214
    goto :goto_63

    .line 216
    :cond_b9
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 188
    :cond_be
    :goto_be
    return-object v0

    .line 191
    :cond_bf
    return-object v0
.end method

.method private static blacklist load(Landroid/content/Context;)Z
    .registers 10

    .line 319
    const-string v0, "format"

    const-string v1, "LockSnapshot"

    sget-object v2, Lcom/samsung/android/lock/snapshot/LockSnapshot;->sEntries:Ljava/util/LinkedHashMap;

    const/4 v3, 0x1

    if-eqz v2, :cond_a

    return v3

    .line 320
    :cond_a
    nop

    .line 322
    const/4 v2, 0x0

    :try_start_c
    invoke-static {p0}, Lcom/samsung/android/lock/snapshot/LockSnapshot;->file(Landroid/content/Context;)Ljava/io/File;

    move-result-object p0

    .line 323
    invoke-static {p0}, Lcom/samsung/android/lock/snapshot/LockSnapshot;->migrateLegacy(Ljava/io/File;)V

    .line 325
    invoke-virtual {p0}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v4

    new-array v5, v2, [Ljava/nio/file/LinkOption;

    invoke-static {v4, v5}, Ljava/nio/file/Files;->notExists(Ljava/nio/file/Path;[Ljava/nio/file/LinkOption;)Z

    move-result v4

    const/4 v5, 0x0

    if-eqz v4, :cond_4b

    new-instance v4, Ljava/io/File;

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, ".bak"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v4, v6}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 326
    invoke-virtual {v4}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v4

    new-array v6, v2, [Ljava/nio/file/LinkOption;

    invoke-static {v4, v6}, Ljava/nio/file/Files;->notExists(Ljava/nio/file/Path;[Ljava/nio/file/LinkOption;)Z

    move-result v4

    if-nez v4, :cond_49

    goto :goto_4b

    :cond_49
    move-object p0, v5

    goto :goto_54

    .line 327
    :cond_4b
    :goto_4b
    new-instance v4, Landroid/util/AtomicFile;

    invoke-direct {v4, p0}, Landroid/util/AtomicFile;-><init>(Ljava/io/File;)V

    invoke-virtual {v4}, Landroid/util/AtomicFile;->readFully()[B

    move-result-object p0
    :try_end_54
    .catchall {:try_start_c .. :try_end_54} :catchall_104

    .line 332
    :goto_54
    nop

    .line 333
    new-instance v4, Ljava/util/LinkedHashMap;

    invoke-direct {v4}, Ljava/util/LinkedHashMap;-><init>()V

    .line 334
    if-eqz p0, :cond_d5

    .line 336
    :try_start_5c
    new-instance v6, Lorg/json/JSONObject;

    new-instance v7, Ljava/lang/String;

    sget-object v8, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v7, p0, v8}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-direct {v6, v7}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 337
    invoke-virtual {v6, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result p0

    if-eq p0, v3, :cond_89

    .line 338
    invoke-virtual {v6, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "ignoring snapshot with format "

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_cb

    .line 340
    :cond_89
    const-string p0, "entries"

    invoke-virtual {v6, p0}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    .line 341
    invoke-virtual {p0}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v0

    .line 342
    :goto_93
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_ab

    .line 343
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    .line 344
    invoke-virtual {p0, v6}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v7

    invoke-virtual {v7}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4, v6, v7}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 345
    goto :goto_93

    .line 346
    :cond_ab
    invoke-virtual {v4}, Ljava/util/LinkedHashMap;->size()I

    move-result p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "loaded "

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " stored answers"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_cb
    .catch Ljava/lang/Exception; {:try_start_5c .. :try_end_cb} :catch_cc

    .line 351
    :goto_cb
    goto :goto_d5

    .line 348
    :catch_cc
    move-exception p0

    .line 349
    const-string v0, "invalid snapshot, starting empty"

    invoke-static {v1, v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 350
    invoke-virtual {v4}, Ljava/util/LinkedHashMap;->clear()V

    .line 353
    :cond_d5
    :goto_d5
    sget-object p0, Lcom/samsung/android/lock/snapshot/LockSnapshot;->sDeferred:Ljava/util/LinkedHashMap;

    if-eqz p0, :cond_101

    .line 354
    sget-object p0, Lcom/samsung/android/lock/snapshot/LockSnapshot;->sDeferred:Ljava/util/LinkedHashMap;

    invoke-virtual {p0}, Ljava/util/LinkedHashMap;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_e3
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_ff

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 355
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v4, v1, v0, v2}, Lcom/samsung/android/lock/snapshot/LockSnapshot;->update(Ljava/util/LinkedHashMap;Ljava/lang/String;Ljava/lang/String;Z)V

    .line 356
    goto :goto_e3

    .line 357
    :cond_ff
    sput-object v5, Lcom/samsung/android/lock/snapshot/LockSnapshot;->sDeferred:Ljava/util/LinkedHashMap;

    .line 359
    :cond_101
    sput-object v4, Lcom/samsung/android/lock/snapshot/LockSnapshot;->sEntries:Ljava/util/LinkedHashMap;

    .line 360
    return v3

    .line 329
    :catchall_104
    move-exception p0

    .line 330
    const-string v0, "snapshot read failed, deferring updates"

    invoke-static {v1, v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 331
    return v2
.end method

.method private static blacklist lookup(Landroid/content/Context;Ljava/lang/String;)Landroid/os/Bundle;
    .registers 5

    .line 221
    sget-object v0, Lcom/samsung/android/lock/snapshot/LockSnapshot;->sLock:Ljava/lang/Object;

    monitor-enter v0

    .line 222
    :try_start_3
    invoke-static {p0}, Lcom/samsung/android/lock/snapshot/LockSnapshot;->load(Landroid/content/Context;)Z

    move-result p0

    const/4 v1, 0x0

    if-nez p0, :cond_c

    monitor-exit v0

    return-object v1

    .line 223
    :cond_c
    sget-object p0, Lcom/samsung/android/lock/snapshot/LockSnapshot;->sEntries:Ljava/util/LinkedHashMap;

    invoke-virtual {p0, p1}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    .line 224
    monitor-exit v0
    :try_end_15
    .catchall {:try_start_3 .. :try_end_15} :catchall_40

    .line 225
    if-nez p0, :cond_18

    .line 226
    return-object v1

    .line 229
    :cond_18
    :try_start_18
    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Lcom/samsung/android/lock/snapshot/LockSnapshot;->toBundle(Lorg/json/JSONObject;)Landroid/os/Bundle;

    move-result-object p0
    :try_end_21
    .catchall {:try_start_18 .. :try_end_21} :catchall_22

    return-object p0

    .line 230
    :catchall_22
    move-exception p0

    .line 231
    const-string p1, "LockSnapshot"

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "stored answer unreadable: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 232
    return-object v1

    .line 224
    :catchall_40
    move-exception p0

    :try_start_41
    monitor-exit v0
    :try_end_42
    .catchall {:try_start_41 .. :try_end_42} :catchall_40

    throw p0
.end method

.method private static blacklist migrateLegacy(Ljava/io/File;)V
    .registers 15
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 276
    new-instance v0, Ljava/lang/String;

    const/4 v1, 0x3

    new-array v2, v1, [C

    fill-array-data v2, :array_106

    invoke-direct {v0, v2}, Ljava/lang/String;-><init>([C)V

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "lockstar_snapshot.json"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 280
    invoke-static {p0}, Lcom/samsung/android/lock/snapshot/LockSnapshot;->present(Ljava/io/File;)Z

    move-result v2

    const/4 v3, 0x0

    const-string v4, ".bak"

    const/4 v5, 0x1

    if-nez v2, :cond_4b

    new-instance v2, Ljava/io/File;

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v2, v6}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v2}, Lcom/samsung/android/lock/snapshot/LockSnapshot;->present(Ljava/io/File;)Z

    move-result v2

    if-eqz v2, :cond_49

    goto :goto_4b

    :cond_49
    move v2, v3

    goto :goto_4c

    :cond_4b
    :goto_4b
    move v2, v5

    .line 281
    :goto_4c
    const-string v6, ""

    const-string v7, ".new"

    filled-new-array {v4, v6, v7}, [Ljava/lang/String;

    move-result-object v4

    :goto_54
    if-ge v3, v1, :cond_105

    aget-object v6, v4, v3

    .line 282
    new-instance v8, Ljava/io/File;

    invoke-virtual {p0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v9

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-direct {v8, v9, v10}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 283
    const-string v9, "obsolete snapshot not removed: "

    const-string v10, "LockSnapshot"

    if-eqz v2, :cond_99

    .line 284
    invoke-virtual {v8}, Ljava/io/File;->isFile()Z

    move-result v11

    if-eqz v11, :cond_e8

    invoke-virtual {v8}, Ljava/io/File;->delete()Z

    move-result v8

    if-nez v8, :cond_e8

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v10, v6}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_e8

    .line 287
    :cond_99
    invoke-static {v8}, Lcom/samsung/android/lock/snapshot/LockSnapshot;->present(Ljava/io/File;)Z

    move-result v11

    if-nez v11, :cond_a0

    goto :goto_e8

    .line 288
    :cond_a0
    new-instance v11, Ljava/io/File;

    invoke-virtual {p0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v12

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v13, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-direct {v11, v12}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 289
    invoke-static {v11}, Lcom/samsung/android/lock/snapshot/LockSnapshot;->present(Ljava/io/File;)Z

    move-result v12

    if-eqz v12, :cond_db

    .line 290
    invoke-virtual {v8}, Ljava/io/File;->delete()Z

    move-result v8

    if-nez v8, :cond_e8

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v10, v6}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_e8

    .line 291
    :cond_db
    invoke-virtual {v8, v11}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v8

    if-eqz v8, :cond_ec

    .line 294
    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_e8

    .line 295
    move v2, v5

    .line 281
    :cond_e8
    :goto_e8
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_54

    .line 293
    :cond_ec
    new-instance p0, Ljava/io/IOException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "earlier snapshot not moved: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 298
    :cond_105
    return-void

    :array_106
    .array-data 2
        0x6bs
        0x34s
        0x5fs
    .end array-data
.end method

.method private static blacklist mode()I
    .registers 2

    .line 152
    const/4 v0, 0x1

    :try_start_1
    const-string v1, "persist.sys.lock_bfu_snapshot"

    invoke-static {v1, v0}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v0
    :try_end_7
    .catchall {:try_start_1 .. :try_end_7} :catchall_8

    return v0

    .line 153
    :catchall_8
    move-exception v1

    .line 154
    return v0
.end method

.method private static blacklist present(Ljava/io/File;)Z
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 301
    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v0

    if-eqz v0, :cond_8

    const/4 p0, 0x1

    return p0

    .line 302
    :cond_8
    invoke-virtual {p0}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object p0

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/nio/file/LinkOption;

    invoke-static {p0, v1}, Ljava/nio/file/Files;->notExists(Ljava/nio/file/Path;[Ljava/nio/file/LinkOption;)Z

    move-result p0

    if-eqz p0, :cond_16

    return v0

    .line 303
    :cond_16
    new-instance p0, Ljava/io/IOException;

    const-string v0, "snapshot path unavailable"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static blacklist real(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;
    .registers 7

    .line 159
    sget-object v0, Lcom/samsung/android/lock/snapshot/LockSnapshot;->sInCall:Ljava/lang/ThreadLocal;

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v0, v1}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    .line 161
    :try_start_7
    invoke-virtual {p0, p1, p2, p3, p4}, Landroid/content/ContentResolver;->call(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;

    move-result-object p0
    :try_end_b
    .catchall {:try_start_7 .. :try_end_b} :catchall_11

    .line 163
    sget-object p1, Lcom/samsung/android/lock/snapshot/LockSnapshot;->sInCall:Ljava/lang/ThreadLocal;

    invoke-virtual {p1}, Ljava/lang/ThreadLocal;->remove()V

    .line 161
    return-object p0

    .line 163
    :catchall_11
    move-exception p0

    sget-object p1, Lcom/samsung/android/lock/snapshot/LockSnapshot;->sInCall:Ljava/lang/ThreadLocal;

    invoke-virtual {p1}, Ljava/lang/ThreadLocal;->remove()V

    .line 164
    throw p0
.end method

.method private static blacklist record(Landroid/content/Context;Ljava/lang/String;Landroid/os/Bundle;Lcom/samsung/android/lock/snapshot/LockSnapshot$Reads;J)V
    .registers 10

    .line 237
    nop

    .line 238
    const/4 v0, 0x0

    if-eqz p2, :cond_10

    .line 239
    invoke-static {p2}, Lcom/samsung/android/lock/snapshot/LockSnapshot;->toJson(Landroid/os/Bundle;)Lorg/json/JSONObject;

    move-result-object p2

    .line 240
    if-nez p2, :cond_b

    goto :goto_10

    :cond_b
    invoke-virtual {p2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p2

    move-object v0, p2

    .line 242
    :cond_10
    :goto_10
    sget-object p2, Lcom/samsung/android/lock/snapshot/LockSnapshot;->sLock:Ljava/lang/Object;

    monitor-enter p2

    .line 243
    :try_start_13
    iget-wide v1, p3, Lcom/samsung/android/lock/snapshot/LockSnapshot$Reads;->accepted:J

    cmp-long v1, p4, v1

    if-gez v1, :cond_1b

    monitor-exit p2

    return-void

    .line 245
    :cond_1b
    iput-wide p4, p3, Lcom/samsung/android/lock/snapshot/LockSnapshot$Reads;->accepted:J

    .line 246
    sget-object p3, Lcom/samsung/android/lock/snapshot/LockSnapshot;->sDeferred:Ljava/util/LinkedHashMap;

    const/4 p4, 0x0

    if-nez p3, :cond_4f

    invoke-static {p0}, Lcom/samsung/android/lock/snapshot/LockSnapshot;->load(Landroid/content/Context;)Z

    move-result p3

    if-nez p3, :cond_29

    goto :goto_4f

    .line 251
    :cond_29
    sget-object p3, Lcom/samsung/android/lock/snapshot/LockSnapshot;->sEntries:Ljava/util/LinkedHashMap;

    invoke-virtual {p3, p1}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/String;

    .line 252
    if-nez v0, :cond_36

    if-nez p3, :cond_49

    goto :goto_3c

    :cond_36
    invoke-virtual {v0, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_49

    .line 253
    :goto_3c
    sget-wide p3, Lcom/samsung/android/lock/snapshot/LockSnapshot;->sSaved:J

    sget-wide v0, Lcom/samsung/android/lock/snapshot/LockSnapshot;->sGeneration:J

    cmp-long p1, p3, v0

    if-eqz p1, :cond_47

    invoke-static {p0}, Lcom/samsung/android/lock/snapshot/LockSnapshot;->scheduleWrite(Landroid/content/Context;)V

    .line 254
    :cond_47
    monitor-exit p2

    return-void

    .line 256
    :cond_49
    sget-object p3, Lcom/samsung/android/lock/snapshot/LockSnapshot;->sEntries:Ljava/util/LinkedHashMap;

    invoke-static {p3, p1, v0, p4}, Lcom/samsung/android/lock/snapshot/LockSnapshot;->update(Ljava/util/LinkedHashMap;Ljava/lang/String;Ljava/lang/String;Z)V

    goto :goto_60

    .line 248
    :cond_4f
    :goto_4f
    sget-object p3, Lcom/samsung/android/lock/snapshot/LockSnapshot;->sDeferred:Ljava/util/LinkedHashMap;

    if-nez p3, :cond_5a

    new-instance p3, Ljava/util/LinkedHashMap;

    invoke-direct {p3}, Ljava/util/LinkedHashMap;-><init>()V

    sput-object p3, Lcom/samsung/android/lock/snapshot/LockSnapshot;->sDeferred:Ljava/util/LinkedHashMap;

    .line 249
    :cond_5a
    sget-object p3, Lcom/samsung/android/lock/snapshot/LockSnapshot;->sDeferred:Ljava/util/LinkedHashMap;

    const/4 p5, 0x1

    invoke-static {p3, p1, v0, p5}, Lcom/samsung/android/lock/snapshot/LockSnapshot;->update(Ljava/util/LinkedHashMap;Ljava/lang/String;Ljava/lang/String;Z)V

    .line 258
    :goto_60
    const-string p3, "LockSnapshot"

    if-nez v0, :cond_67

    const-string p5, "dropped "

    goto :goto_69

    :cond_67
    const-string p5, "stored "

    :goto_69
    const/16 v0, 0xa

    const/16 v1, 0x20

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p5

    invoke-virtual {p5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p3, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 259
    sget-wide v0, Lcom/samsung/android/lock/snapshot/LockSnapshot;->sGeneration:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    sput-wide v0, Lcom/samsung/android/lock/snapshot/LockSnapshot;->sGeneration:J

    .line 260
    sput-boolean p4, Lcom/samsung/android/lock/snapshot/LockSnapshot;->sRetried:Z

    .line 261
    invoke-static {p0}, Lcom/samsung/android/lock/snapshot/LockSnapshot;->scheduleWrite(Landroid/content/Context;)V

    .line 262
    monitor-exit p2

    .line 263
    return-void

    .line 262
    :catchall_93
    move-exception p0

    monitor-exit p2
    :try_end_95
    .catchall {:try_start_13 .. :try_end_95} :catchall_93

    throw p0
.end method

.method private static blacklist scheduleWrite(Landroid/content/Context;)V
    .registers 6

    .line 365
    const-string v0, "LockSnapshot"

    sget-boolean v1, Lcom/samsung/android/lock/snapshot/LockSnapshot;->sWritePending:Z

    if-eqz v1, :cond_7

    .line 366
    return-void

    .line 369
    :cond_7
    :try_start_7
    sget-object v1, Lcom/samsung/android/lock/snapshot/LockSnapshot;->sHandler:Landroid/os/Handler;

    if-nez v1, :cond_20

    .line 370
    new-instance v1, Landroid/os/HandlerThread;

    const/16 v2, 0xa

    invoke-direct {v1, v0, v2}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;I)V

    .line 371
    invoke-virtual {v1}, Landroid/os/HandlerThread;->start()V

    .line 372
    new-instance v2, Landroid/os/Handler;

    invoke-virtual {v1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v2, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v2, Lcom/samsung/android/lock/snapshot/LockSnapshot;->sHandler:Landroid/os/Handler;

    .line 374
    :cond_20
    sget-object v1, Lcom/samsung/android/lock/snapshot/LockSnapshot;->sHandler:Landroid/os/Handler;

    new-instance v2, Lcom/samsung/android/lock/snapshot/LockSnapshot$Writer;

    invoke-direct {v2, p0}, Lcom/samsung/android/lock/snapshot/LockSnapshot$Writer;-><init>(Landroid/content/Context;)V

    const-wide/16 v3, 0x3e8

    invoke-virtual {v1, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    move-result p0

    sput-boolean p0, Lcom/samsung/android/lock/snapshot/LockSnapshot;->sWritePending:Z

    .line 375
    sget-boolean p0, Lcom/samsung/android/lock/snapshot/LockSnapshot;->sWritePending:Z

    if-nez p0, :cond_36

    const/4 p0, 0x0

    sput-object p0, Lcom/samsung/android/lock/snapshot/LockSnapshot;->sHandler:Landroid/os/Handler;
    :try_end_36
    .catchall {:try_start_7 .. :try_end_36} :catchall_37

    .line 378
    :cond_36
    goto :goto_3d

    .line 376
    :catchall_37
    move-exception p0

    .line 377
    const-string v1, "snapshot scheduling failed"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 379
    :goto_3d
    return-void
.end method

.method static blacklist toBundle(Lorg/json/JSONObject;)Landroid/os/Bundle;
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 503
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 504
    invoke-virtual {p0}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v1

    .line 505
    :goto_9
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_113

    .line 506
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 507
    invoke-virtual {p0, v2}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    .line 508
    const-string v4, "t"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 509
    invoke-virtual {v4}, Ljava/lang/String;->hashCode()I

    move-result v5

    const/4 v6, 0x0

    sparse-switch v5, :sswitch_data_114

    :cond_27
    goto :goto_83

    :sswitch_28
    const-string v5, "z"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_27

    const/4 v5, 0x2

    goto :goto_84

    :sswitch_32
    const-string v5, "s"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_27

    const/4 v5, 0x1

    goto :goto_84

    :sswitch_3c
    const-string v5, "n"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_27

    move v5, v6

    goto :goto_84

    :sswitch_46
    const-string v5, "l"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_27

    const/4 v5, 0x4

    goto :goto_84

    :sswitch_50
    const-string v5, "i"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_27

    const/4 v5, 0x3

    goto :goto_84

    :sswitch_5a
    const-string v5, "f"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_27

    const/4 v5, 0x5

    goto :goto_84

    :sswitch_64
    const-string v5, "d"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_27

    const/4 v5, 0x6

    goto :goto_84

    :sswitch_6e
    const-string v5, "S"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_27

    const/4 v5, 0x7

    goto :goto_84

    :sswitch_78
    const-string v5, "B"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_27

    const/16 v5, 0x8

    goto :goto_84

    :goto_83
    const/4 v5, -0x1

    :goto_84
    const/4 v7, 0x0

    const-string v8, "v"

    packed-switch v5, :pswitch_data_13a

    .line 544
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "type "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 541
    :pswitch_a3
    invoke-virtual {v3, v8}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    invoke-static {v3}, Lcom/samsung/android/lock/snapshot/LockSnapshot;->toBundle(Lorg/json/JSONObject;)Landroid/os/Bundle;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    .line 542
    goto :goto_111

    .line 532
    :pswitch_af
    invoke-virtual {v3, v8}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v3

    .line 533
    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v4

    new-array v5, v4, [Ljava/lang/String;

    .line 534
    nop

    :goto_ba
    if-ge v6, v4, :cond_cd

    .line 535
    invoke-virtual {v3, v6}, Lorg/json/JSONArray;->isNull(I)Z

    move-result v8

    if-eqz v8, :cond_c4

    move-object v8, v7

    goto :goto_c8

    :cond_c4
    invoke-virtual {v3, v6}, Lorg/json/JSONArray;->getString(I)Ljava/lang/String;

    move-result-object v8

    :goto_c8
    aput-object v8, v5, v6

    .line 534
    add-int/lit8 v6, v6, 0x1

    goto :goto_ba

    .line 537
    :cond_cd
    invoke-virtual {v0, v2, v5}, Landroid/os/Bundle;->putStringArray(Ljava/lang/String;[Ljava/lang/String;)V

    .line 538
    goto :goto_111

    .line 529
    :pswitch_d1
    invoke-virtual {v3, v8}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v3

    invoke-virtual {v0, v2, v3, v4}, Landroid/os/Bundle;->putDouble(Ljava/lang/String;D)V

    .line 530
    goto :goto_111

    .line 526
    :pswitch_dd
    invoke-virtual {v3, v8}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v3

    invoke-virtual {v0, v2, v3}, Landroid/os/Bundle;->putFloat(Ljava/lang/String;F)V

    .line 527
    goto :goto_111

    .line 523
    :pswitch_e9
    invoke-virtual {v3, v8}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v3

    invoke-virtual {v0, v2, v3, v4}, Landroid/os/Bundle;->putLong(Ljava/lang/String;J)V

    .line 524
    goto :goto_111

    .line 520
    :pswitch_f5
    invoke-virtual {v3, v8}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v0, v2, v3}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 521
    goto :goto_111

    .line 517
    :pswitch_fd
    invoke-virtual {v3, v8}, Lorg/json/JSONObject;->getBoolean(Ljava/lang/String;)Z

    move-result v3

    invoke-virtual {v0, v2, v3}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 518
    goto :goto_111

    .line 514
    :pswitch_105
    invoke-virtual {v3, v8}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 515
    goto :goto_111

    .line 511
    :pswitch_10d
    invoke-virtual {v0, v2, v7}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 512
    nop

    .line 546
    :goto_111
    goto/16 :goto_9

    .line 547
    :cond_113
    return-object v0

    :sswitch_data_114
    .sparse-switch
        0x42 -> :sswitch_78
        0x53 -> :sswitch_6e
        0x64 -> :sswitch_64
        0x66 -> :sswitch_5a
        0x69 -> :sswitch_50
        0x6c -> :sswitch_46
        0x6e -> :sswitch_3c
        0x73 -> :sswitch_32
        0x7a -> :sswitch_28
    .end sparse-switch

    :pswitch_data_13a
    .packed-switch 0x0
        :pswitch_10d
        :pswitch_105
        :pswitch_fd
        :pswitch_f5
        :pswitch_e9
        :pswitch_dd
        :pswitch_d1
        :pswitch_af
        :pswitch_a3
    .end packed-switch
.end method

.method static blacklist toJson(Landroid/os/Bundle;)Lorg/json/JSONObject;
    .registers 14

    .line 459
    const-string v0, "LockSnapshot"

    const/4 v1, 0x0

    :try_start_3
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    .line 460
    invoke-virtual {p0}, Landroid/os/Bundle;->keySet()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_10
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_ff

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 461
    invoke-virtual {p0, v4}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    .line 462
    new-instance v6, Lorg/json/JSONObject;

    invoke-direct {v6}, Lorg/json/JSONObject;-><init>()V
    :try_end_25
    .catchall {:try_start_3 .. :try_end_25} :catchall_100

    .line 463
    const-string v7, "t"

    if-nez v5, :cond_30

    .line 464
    :try_start_29
    const-string v5, "n"

    invoke-virtual {v6, v7, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto/16 :goto_d1

    .line 465
    :cond_30
    instance-of v8, v5, Ljava/lang/String;
    :try_end_32
    .catchall {:try_start_29 .. :try_end_32} :catchall_100

    const-string v9, "v"

    if-eqz v8, :cond_41

    .line 466
    :try_start_36
    const-string v8, "s"

    invoke-virtual {v6, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v7

    invoke-virtual {v7, v9, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto/16 :goto_d1

    .line 467
    :cond_41
    instance-of v8, v5, Ljava/lang/Boolean;

    if-eqz v8, :cond_50

    .line 468
    const-string v8, "z"

    invoke-virtual {v6, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v7

    invoke-virtual {v7, v9, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto/16 :goto_d1

    .line 469
    :cond_50
    instance-of v8, v5, Ljava/lang/Integer;

    if-eqz v8, :cond_5f

    .line 470
    const-string v8, "i"

    invoke-virtual {v6, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v7

    invoke-virtual {v7, v9, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto/16 :goto_d1

    .line 471
    :cond_5f
    instance-of v8, v5, Ljava/lang/Long;

    if-eqz v8, :cond_71

    .line 472
    const-string v8, "l"

    invoke-virtual {v6, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v7

    invoke-static {v5}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v7, v9, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_d1

    .line 473
    :cond_71
    instance-of v8, v5, Ljava/lang/Float;

    if-eqz v8, :cond_83

    .line 474
    const-string v8, "f"

    invoke-virtual {v6, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v7

    invoke-static {v5}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v7, v9, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_d1

    .line 475
    :cond_83
    instance-of v8, v5, Ljava/lang/Double;

    if-eqz v8, :cond_95

    .line 476
    const-string v8, "d"

    invoke-virtual {v6, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v7

    invoke-static {v5}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v7, v9, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_d1

    .line 477
    :cond_95
    instance-of v8, v5, [Ljava/lang/String;

    if-eqz v8, :cond_ba

    .line 478
    new-instance v8, Lorg/json/JSONArray;

    invoke-direct {v8}, Lorg/json/JSONArray;-><init>()V

    .line 479
    check-cast v5, [Ljava/lang/String;

    array-length v10, v5

    const/4 v11, 0x0

    :goto_a2
    if-ge v11, v10, :cond_b0

    aget-object v12, v5, v11

    .line 480
    if-nez v12, :cond_aa

    sget-object v12, Lorg/json/JSONObject;->NULL:Ljava/lang/Object;

    :cond_aa
    invoke-virtual {v8, v12}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 479
    add-int/lit8 v11, v11, 0x1

    goto :goto_a2

    .line 482
    :cond_b0
    const-string v5, "S"

    invoke-virtual {v6, v7, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v5

    invoke-virtual {v5, v9, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 483
    goto :goto_d1

    :cond_ba
    instance-of v8, v5, Landroid/os/Bundle;

    if-eqz v8, :cond_d6

    .line 484
    check-cast v5, Landroid/os/Bundle;

    invoke-static {v5}, Lcom/samsung/android/lock/snapshot/LockSnapshot;->toJson(Landroid/os/Bundle;)Lorg/json/JSONObject;

    move-result-object v5

    .line 485
    if-nez v5, :cond_c7

    .line 486
    return-object v1

    .line 488
    :cond_c7
    const-string v8, "B"

    invoke-virtual {v6, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v7

    invoke-virtual {v7, v9, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 489
    nop

    .line 493
    :goto_d1
    invoke-virtual {v2, v4, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 494
    goto/16 :goto_10

    .line 490
    :cond_d6
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "not storable: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " is "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_fe
    .catchall {:try_start_36 .. :try_end_fe} :catchall_100

    .line 491
    return-object v1

    .line 495
    :cond_ff
    return-object v2

    .line 496
    :catchall_100
    move-exception p0

    .line 497
    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "toJson failed: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 498
    return-object v1
.end method

.method private static blacklist unlocked(Landroid/content/Context;)Z
    .registers 3

    .line 169
    const/4 v0, 0x1

    :try_start_1
    const-class v1, Landroid/os/UserManager;

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/os/UserManager;

    .line 170
    if-eqz p0, :cond_13

    invoke-virtual {p0}, Landroid/os/UserManager;->isUserUnlocked()Z

    move-result p0
    :try_end_f
    .catchall {:try_start_1 .. :try_end_f} :catchall_14

    if-eqz p0, :cond_12

    goto :goto_13

    :cond_12
    const/4 v0, 0x0

    :cond_13
    :goto_13
    return v0

    .line 171
    :catchall_14
    move-exception p0

    .line 172
    return v0
.end method

.method private static blacklist update(Ljava/util/LinkedHashMap;Ljava/lang/String;Ljava/lang/String;Z)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/LinkedHashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Z)V"
        }
    .end annotation

    .line 308
    invoke-virtual {p0, p1}, Ljava/util/LinkedHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 309
    if-nez p2, :cond_7

    if-eqz p3, :cond_a

    :cond_7
    invoke-virtual {p0, p1, p2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 310
    :cond_a
    :goto_a
    invoke-virtual {p0}, Ljava/util/LinkedHashMap;->size()I

    move-result p1

    const/16 p2, 0x100

    if-le p1, p2, :cond_21

    .line 311
    invoke-virtual {p0}, Ljava/util/LinkedHashMap;->keySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    .line 312
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 313
    invoke-interface {p1}, Ljava/util/Iterator;->remove()V

    .line 314
    goto :goto_a

    .line 315
    :cond_21
    return-void
.end method

.method static blacklist write(Landroid/content/Context;)V
    .registers 10

    .line 384
    sget-object v0, Lcom/samsung/android/lock/snapshot/LockSnapshot;->sLock:Ljava/lang/Object;

    monitor-enter v0

    .line 385
    :try_start_3
    sget-wide v1, Lcom/samsung/android/lock/snapshot/LockSnapshot;->sGeneration:J
    :try_end_5
    .catchall {:try_start_3 .. :try_end_5} :catchall_a9

    .line 387
    const/4 v3, 0x0

    :try_start_6
    invoke-static {p0}, Lcom/samsung/android/lock/snapshot/LockSnapshot;->load(Landroid/content/Context;)Z

    move-result v4

    if-nez v4, :cond_11

    .line 388
    invoke-static {p0, v1, v2, v3}, Lcom/samsung/android/lock/snapshot/LockSnapshot;->complete(Landroid/content/Context;JZ)V
    :try_end_f
    .catchall {:try_start_6 .. :try_end_f} :catchall_9c

    .line 389
    :try_start_f
    monitor-exit v0
    :try_end_10
    .catchall {:try_start_f .. :try_end_10} :catchall_a9

    return-void

    .line 391
    :cond_11
    :try_start_11
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4}, Lorg/json/JSONObject;-><init>()V

    .line 392
    sget-object v5, Lcom/samsung/android/lock/snapshot/LockSnapshot;->sEntries:Ljava/util/LinkedHashMap;

    invoke-virtual {v5}, Ljava/util/LinkedHashMap;->entrySet()Ljava/util/Set;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_20
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_41

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/Map$Entry;

    .line 393
    invoke-interface {v6}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    new-instance v8, Lorg/json/JSONObject;

    invoke-interface {v6}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-direct {v8, v6}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 394
    goto :goto_20

    .line 395
    :cond_41
    new-instance v5, Lorg/json/JSONObject;

    invoke-direct {v5}, Lorg/json/JSONObject;-><init>()V

    .line 396
    const-string v6, "format"

    const/4 v7, 0x1

    invoke-virtual {v5, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 397
    const-string v6, "entries"

    invoke-virtual {v5, v6, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 398
    invoke-virtual {v5}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v4
    :try_end_55
    .catchall {:try_start_11 .. :try_end_55} :catchall_9c

    .line 403
    nop

    .line 404
    :try_start_56
    monitor-exit v0
    :try_end_57
    .catchall {:try_start_56 .. :try_end_57} :catchall_a9

    .line 405
    nop

    .line 407
    :try_start_58
    new-instance v0, Landroid/util/AtomicFile;

    invoke-static {p0}, Lcom/samsung/android/lock/snapshot/LockSnapshot;->file(Landroid/content/Context;)Ljava/io/File;

    move-result-object v5

    invoke-direct {v0, v5}, Landroid/util/AtomicFile;-><init>(Ljava/io/File;)V

    .line 408
    sget-object v5, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v4, v5}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v4

    .line 409
    invoke-virtual {v0}, Landroid/util/AtomicFile;->startWrite()Ljava/io/FileOutputStream;

    move-result-object v5
    :try_end_6b
    .catchall {:try_start_58 .. :try_end_6b} :catchall_89

    .line 411
    :try_start_6b
    invoke-virtual {v5, v4}, Ljava/io/FileOutputStream;->write([B)V

    .line 412
    invoke-virtual {v0, v5}, Landroid/util/AtomicFile;->finishWrite(Ljava/io/FileOutputStream;)V
    :try_end_71
    .catchall {:try_start_6b .. :try_end_71} :catchall_84

    .line 416
    nop

    .line 419
    :try_start_72
    invoke-virtual {v0}, Landroid/util/AtomicFile;->readFully()[B

    move-result-object v0

    invoke-static {v4, v0}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v3

    .line 420
    if-nez v3, :cond_83

    const-string v0, "LockSnapshot"

    const-string v4, "snapshot write did not replace previous data"

    invoke-static {v0, v4}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 423
    :cond_83
    goto :goto_91

    .line 413
    :catchall_84
    move-exception v4

    .line 414
    invoke-virtual {v0, v5}, Landroid/util/AtomicFile;->failWrite(Ljava/io/FileOutputStream;)V

    .line 415
    throw v4
    :try_end_89
    .catchall {:try_start_72 .. :try_end_89} :catchall_89

    .line 421
    :catchall_89
    move-exception v0

    .line 422
    const-string v4, "LockSnapshot"

    const-string v5, "snapshot write failed"

    invoke-static {v4, v5, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 424
    :goto_91
    sget-object v4, Lcom/samsung/android/lock/snapshot/LockSnapshot;->sLock:Ljava/lang/Object;

    monitor-enter v4

    .line 425
    :try_start_94
    invoke-static {p0, v1, v2, v3}, Lcom/samsung/android/lock/snapshot/LockSnapshot;->complete(Landroid/content/Context;JZ)V

    .line 426
    monitor-exit v4

    .line 427
    return-void

    .line 426
    :catchall_99
    move-exception p0

    monitor-exit v4
    :try_end_9b
    .catchall {:try_start_94 .. :try_end_9b} :catchall_99

    throw p0

    .line 399
    :catchall_9c
    move-exception v4

    .line 400
    :try_start_9d
    const-string v5, "LockSnapshot"

    const-string v6, "snapshot serialize failed"

    invoke-static {v5, v6, v4}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 401
    invoke-static {p0, v1, v2, v3}, Lcom/samsung/android/lock/snapshot/LockSnapshot;->complete(Landroid/content/Context;JZ)V

    .line 402
    monitor-exit v0

    return-void

    .line 404
    :catchall_a9
    move-exception p0

    monitor-exit v0
    :try_end_ab
    .catchall {:try_start_9d .. :try_end_ab} :catchall_a9

    throw p0
.end method
