.class final Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore;
.super Ljava/lang/Object;
.source "ShoalNotesStore.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;,
        Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Listener;,
        Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Done;,
        Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Transform;,
        Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Update;
    }
.end annotation


# static fields
.field private static sInstance:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore;


# instance fields
.field private final bg:Landroid/os/Handler;

.field private cachedReady:Z

.field private cachedUser:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;

.field private final context:Landroid/content/Context;

.field private final listeners:Ljava/util/concurrent/CopyOnWriteArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/CopyOnWriteArrayList<",
            "Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Listener;",
            ">;"
        }
    .end annotation
.end field

.field private final main:Landroid/os/Handler;

.field private notes:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;",
            ">;"
        }
    .end annotation
.end field

.field private ready:Z

.field private started:Z


# direct methods
.method private constructor <init>(Landroid/content/Context;)V
    .registers 4

    .line 88
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 79
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore;->main:Landroid/os/Handler;

    .line 80
    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore;->listeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 82
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore;->notes:Ljava/util/List;

    .line 83
    sget-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;->NONE:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore;->cachedUser:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;

    .line 89
    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore;->context:Landroid/content/Context;

    .line 90
    new-instance p1, Landroid/os/HandlerThread;

    const-string v0, "ShoalNotes"

    invoke-direct {p1, v0}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    .line 91
    invoke-virtual {p1}, Landroid/os/HandlerThread;->start()V

    .line 92
    new-instance v0, Landroid/os/Handler;

    invoke-virtual {p1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object p1

    invoke-direct {v0, p1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore;->bg:Landroid/os/Handler;

    .line 93
    return-void
.end method

.method static currentUser(Landroid/content/Context;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;
    .registers 9

    .line 219
    :try_start_0
    const-class v0, Landroid/app/ActivityManager;

    const-string v1, "getCurrentUser"

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Class;

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v1, v2, [Ljava/lang/Object;

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v2

    .line 220
    if-gez v2, :cond_1d

    sget-object p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;->NONE:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;

    return-object p0

    .line 221
    :cond_1d
    const-class v0, Landroid/os/UserManager;

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/os/UserManager;

    .line 222
    invoke-static {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore;->handle(I)Landroid/os/UserHandle;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/os/UserManager;->getSerialNumberForUser(Landroid/os/UserHandle;)J

    move-result-wide v3

    .line 223
    const-wide/16 v0, 0x0

    cmp-long v5, v3, v0

    if-gez v5, :cond_36

    sget-object p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;->NONE:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;

    return-object p0

    .line 224
    :cond_36
    nop

    .line 225
    if-eqz v2, :cond_96

    int-to-long v5, v2

    cmp-long v5, v5, v3

    if-nez v5, :cond_96

    .line 227
    const-class v5, Landroid/os/UserManager;

    const-string v6, "getUserInfo"

    sget-object v7, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v7}, [Ljava/lang/Class;

    move-result-object v7

    invoke-virtual {v5, v6, v7}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v5

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    filled-new-array {v6}, [Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v5, p0, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 228
    if-eqz p0, :cond_93

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v5

    const-string v6, "id"

    invoke-virtual {v5, v6}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v5

    invoke-virtual {v5, p0}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v5

    if-ne v5, v2, :cond_93

    .line 229
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v5

    const-string v6, "serialNumber"

    invoke-virtual {v5, v6}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v5

    invoke-virtual {v5, p0}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v5

    int-to-long v5, v5

    cmp-long v5, v5, v3

    if-eqz v5, :cond_7e

    goto :goto_93

    .line 230
    :cond_7e
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v5

    const-string v6, "creationTime"

    invoke-virtual {v5, v6}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v5

    invoke-virtual {v5, p0}, Ljava/lang/reflect/Field;->getLong(Ljava/lang/Object;)J

    move-result-wide v5

    .line 231
    cmp-long p0, v5, v0

    if-gtz p0, :cond_97

    sget-object p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;->NONE:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;

    return-object p0

    .line 229
    :cond_93
    :goto_93
    sget-object p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;->NONE:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;

    return-object p0

    .line 233
    :cond_96
    move-wide v5, v0

    :cond_97
    new-instance v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;

    invoke-direct/range {v1 .. v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;-><init>(IJJ)V
    :try_end_9c
    .catchall {:try_start_0 .. :try_end_9c} :catchall_9d

    return-object v1

    .line 234
    :catchall_9d
    move-exception v0

    move-object p0, v0

    .line 235
    const-string v0, "ShoalQs"

    const-string v1, "notes: user identity unavailable"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 236
    sget-object p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;->NONE:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;

    return-object p0
.end method

.method static decode(Ljava/lang/String;)Ljava/util/List;
    .registers 21
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 341
    move-object/from16 v0, p0

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 342
    if-eqz v0, :cond_10b

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_10b

    .line 343
    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    .line 344
    new-instance v3, Lorg/json/JSONArray;

    invoke-direct {v3, v0}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 345
    const/4 v0, 0x0

    move v4, v0

    :goto_1f
    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v5

    if-ge v4, v5, :cond_106

    .line 346
    invoke-virtual {v3, v4}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v5

    .line 348
    if-eqz v5, :cond_ed

    const-string v6, "t"

    invoke-virtual {v5, v6}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v7

    instance-of v7, v7, Ljava/lang/String;

    if-eqz v7, :cond_ed

    .line 349
    invoke-virtual {v5, v6}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    move-object v10, v6

    check-cast v10, Ljava/lang/String;

    .line 350
    invoke-virtual {v10}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_d4

    .line 351
    const-string v6, "ts"

    const-wide/16 v7, 0x0

    invoke-virtual {v5, v6, v7, v8}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v14

    .line 352
    const-string v6, "id"

    invoke-virtual {v5, v6}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v9

    .line 353
    if-eqz v9, :cond_78

    instance-of v11, v9, Ljava/lang/Long;

    if-nez v11, :cond_78

    instance-of v9, v9, Ljava/lang/Integer;

    if-eqz v9, :cond_5f

    goto :goto_78

    .line 354
    :cond_5f
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "invalid id "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 355
    :cond_78
    :goto_78
    cmp-long v9, v14, v7

    if-eqz v9, :cond_7e

    move-wide v11, v14

    goto :goto_7f

    :cond_7e
    int-to-long v11, v4

    :goto_7f
    invoke-virtual {v5, v6, v11, v12}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v11

    .line 356
    cmp-long v6, v11, v7

    if-ltz v6, :cond_bb

    invoke-static {v11, v12}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    invoke-virtual {v2, v6}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_bb

    .line 357
    new-instance v7, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;

    const-string v6, "p"

    invoke-virtual {v5, v6, v0}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v6

    .line 358
    const-string v8, "c"

    invoke-virtual {v5, v8, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v8

    const-string v9, "l"

    invoke-virtual {v5, v9, v0}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v13

    const-string v9, "u"

    invoke-virtual {v5, v9, v14, v15}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v16

    move-wide/from16 v18, v11

    move v12, v8

    move-wide/from16 v8, v18

    move v11, v6

    invoke-direct/range {v7 .. v17}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;-><init>(JLjava/lang/String;ZIZJJ)V

    .line 357
    invoke-virtual {v1, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 345
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_1f

    .line 356
    :cond_bb
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "invalid or duplicate id "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 350
    :cond_d4
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "empty note "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 348
    :cond_ed
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "invalid note "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 360
    :cond_106
    invoke-static {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes;->sorted(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    return-object v0

    .line 342
    :cond_10b
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "empty file"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method static encode(Ljava/util/List;)Ljava/lang/String;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 364
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    .line 365
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_9
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_56

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;

    .line 366
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    const-string v3, "id"

    iget-wide v4, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->id:J

    invoke-virtual {v2, v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    move-result-object v2

    const-string v3, "t"

    iget-object v4, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->text:Ljava/lang/String;

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v2

    const-string v3, "p"

    iget-boolean v4, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->pinned:Z

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object v2

    const-string v3, "c"

    iget v4, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->tint:I

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v2

    iget-boolean v3, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->onLock:Z

    .line 367
    const-string v4, "l"

    invoke-virtual {v2, v4, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object v2

    const-string v3, "ts"

    iget-wide v4, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->createdAt:J

    invoke-virtual {v2, v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    move-result-object v2

    const-string v3, "u"

    iget-wide v4, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->updatedAt:J

    invoke-virtual {v2, v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    move-result-object v1

    .line 366
    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 368
    goto :goto_9

    .line 369
    :cond_56
    invoke-virtual {v0}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private file(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;)Ljava/io/File;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 271
    const-class v0, Landroid/content/Context;

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Class;

    const-string v3, "createCredentialProtectedStorageContext"

    invoke-virtual {v0, v3, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore;->context:Landroid/content/Context;

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {v0, v2, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/Context;

    .line 272
    invoke-virtual {v0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v0

    .line 273
    iget v1, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;->id:I

    invoke-static {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore;->handle(I)Landroid/os/UserHandle;

    move-result-object v1

    invoke-static {}, Landroid/os/Process;->myUserHandle()Landroid/os/UserHandle;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/os/UserHandle;->equals(Ljava/lang/Object;)Z

    move-result v1

    .line 274
    new-instance v2, Ljava/io/File;

    invoke-virtual {p1, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;->fileName(Z)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v0, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 275
    if-nez v1, :cond_8b

    iget v1, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;->id:I

    if-eqz v1, :cond_8b

    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_8b

    .line 278
    new-instance v1, Ljava/io/File;

    iget p1, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;->id:I

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "shoal_notes_"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v3, ".json"

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, v0, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 279
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result p1

    if-nez p1, :cond_84

    new-instance p1, Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ".bak"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result p1

    if-eqz p1, :cond_8b

    .line 280
    :cond_84
    const-string p1, "ShoalQs"

    const-string v0, "notes: preserved unbound legacy file, cannot verify previous owner"

    invoke-static {p1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 282
    :cond_8b
    return-object v2
.end method

.method static declared-synchronized get(Landroid/content/Context;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore;
    .registers 4

    const-class v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore;

    monitor-enter v0

    .line 41
    :try_start_3
    sget-object v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore;->sInstance:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore;

    if-nez v1, :cond_18

    new-instance v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore;

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    if-eqz v2, :cond_13

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    :cond_13
    invoke-direct {v1, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore;->sInstance:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore;

    .line 42
    :cond_18
    sget-object p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore;->sInstance:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore;
    :try_end_1a
    .catchall {:try_start_3 .. :try_end_1a} :catchall_1c

    monitor-exit v0

    return-object p0

    .line 40
    :catchall_1c
    move-exception p0

    :try_start_1d
    monitor-exit v0
    :try_end_1e
    .catchall {:try_start_1d .. :try_end_1e} :catchall_1c

    throw p0
.end method

.method private static handle(I)Landroid/os/UserHandle;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 214
    const-class v0, Landroid/os/UserHandle;

    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v1}, [Ljava/lang/Class;

    move-result-object v1

    const-string v2, "of"

    invoke-virtual {v0, v2, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/os/UserHandle;

    return-object p0
.end method

.method static isCurrent(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;)Z
    .registers 2

    .line 241
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;->id:I

    if-ltz v0, :cond_18

    sget-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore;->sInstance:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore;

    if-eqz v0, :cond_18

    sget-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore;->sInstance:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore;

    iget-object v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore;->context:Landroid/content/Context;

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore;->currentUser(Landroid/content/Context;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_18

    const/4 p0, 0x1

    goto :goto_19

    :cond_18
    const/4 p0, 0x0

    :goto_19
    return p0
.end method

.method static synthetic lambda$insert$0(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;Ljava/util/List;)Ljava/util/List;
    .registers 2

    .line 180
    invoke-static {p1, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes;->insert(Ljava/util/List;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$publish$1(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Listener;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;Ljava/util/List;Z)V
    .registers 4

    .line 207
    invoke-interface {p0, p1, p2, p3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Listener;->onNotes(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;Ljava/util/List;Z)V

    return-void
.end method

.method static synthetic lambda$remove$0(JLjava/util/List;)Ljava/util/List;
    .registers 3

    .line 184
    invoke-static {p2, p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes;->remove(Ljava/util/List;J)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$submit$1(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Done;Z)V
    .registers 3

    .line 175
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$$ExternalSyntheticLambda4;

    invoke-direct {v0, p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$$ExternalSyntheticLambda4;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Done;Z)V

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->guarded(Ljava/lang/Runnable;)V

    return-void
.end method

.method static synthetic lambda$submit$2(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Done;Z)V
    .registers 2

    .line 175
    invoke-interface {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Done;->done(Z)V

    return-void
.end method

.method static synthetic lambda$update$0(JLcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Update;Ljava/util/List;)Ljava/util/List;
    .registers 8

    .line 193
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 194
    invoke-interface {p3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p3

    :goto_9
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_23

    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;

    iget-wide v2, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->id:J

    cmp-long v2, v2, p0

    if-nez v2, :cond_1f

    invoke-interface {p2, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Update;->apply(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;

    move-result-object v1

    :cond_1f
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_9

    .line 195
    :cond_23
    return-object v0
.end method

.method private publish(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;Ljava/util/List;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;",
            "Ljava/util/List<",
            "Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;",
            ">;)V"
        }
    .end annotation

    .line 200
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, p2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object p2

    .line 201
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore;->ready:Z

    .line 202
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore;->main:Landroid/os/Handler;

    new-instance v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$$ExternalSyntheticLambda8;

    invoke-direct {v2, p0, p1, p2, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$$ExternalSyntheticLambda8;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;Ljava/util/List;Z)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 209
    return-void
.end method

.method private read(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;)Ljava/util/List;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;",
            ")",
            "Ljava/util/List<",
            "Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;",
            ">;"
        }
    .end annotation

    .line 288
    const/4 v0, 0x1

    const/4 v1, 0x0

    :try_start_2
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore;->context:Landroid/content/Context;

    const-class v3, Landroid/os/UserManager;

    invoke-virtual {v2, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/UserManager;

    .line 289
    iget v3, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;->id:I

    if-ltz v3, :cond_20

    if-eqz v2, :cond_20

    iget v3, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;->id:I

    invoke-static {v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore;->handle(I)Landroid/os/UserHandle;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/os/UserManager;->isUserUnlocked(Landroid/os/UserHandle;)Z

    move-result v2
    :try_end_1c
    .catchall {:try_start_2 .. :try_end_1c} :catchall_22

    if-eqz v2, :cond_20

    move v2, v0

    goto :goto_21

    :cond_20
    move v2, v1

    .line 292
    :goto_21
    goto :goto_24

    .line 290
    :catchall_22
    move-exception v2

    .line 291
    move v2, v1

    .line 293
    :goto_24
    if-nez v2, :cond_2d

    .line 294
    iput-boolean v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore;->ready:Z

    .line 295
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object p1

    return-object p1

    .line 297
    :cond_2d
    iput-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore;->ready:Z

    .line 299
    :try_start_2f
    invoke-direct {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore;->file(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;)Ljava/io/File;

    move-result-object p1

    .line 300
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_60

    new-instance v0, Ljava/io/File;

    invoke-virtual {p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ".bak"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_60

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object p1

    return-object p1

    .line 301
    :cond_60
    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v0}, Ljava/nio/charset/Charset;->newDecoder()Ljava/nio/charset/CharsetDecoder;

    move-result-object v0

    new-instance v2, Landroid/util/AtomicFile;

    invoke-direct {v2, p1}, Landroid/util/AtomicFile;-><init>(Ljava/io/File;)V

    .line 302
    invoke-virtual {v2}, Landroid/util/AtomicFile;->readFully()[B

    move-result-object p1

    invoke-static {p1}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object p1

    .line 301
    invoke-virtual {v0, p1}, Ljava/nio/charset/CharsetDecoder;->decode(Ljava/nio/ByteBuffer;)Ljava/nio/CharBuffer;

    move-result-object p1

    .line 302
    invoke-virtual {p1}, Ljava/nio/CharBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    .line 301
    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore;->decode(Ljava/lang/String;)Ljava/util/List;

    move-result-object p1
    :try_end_7f
    .catchall {:try_start_2f .. :try_end_7f} :catchall_80

    return-object p1

    .line 303
    :catchall_80
    move-exception p1

    .line 305
    iput-boolean v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore;->ready:Z

    .line 306
    const-string v0, "ShoalQs"

    const-string v1, "notes: unreadable store, showing none"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 307
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method static sharesStorage(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;)Z
    .registers 3

    .line 246
    const/4 v0, 0x0

    :try_start_1
    iget v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;->id:I

    if-lez v1, :cond_16

    iget p0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;->id:I

    invoke-static {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore;->handle(I)Landroid/os/UserHandle;

    move-result-object p0

    invoke-static {}, Landroid/os/Process;->myUserHandle()Landroid/os/UserHandle;

    move-result-object v1

    invoke-virtual {p0, v1}, Landroid/os/UserHandle;->equals(Ljava/lang/Object;)Z

    move-result p0
    :try_end_13
    .catchall {:try_start_1 .. :try_end_13} :catchall_17

    if-nez p0, :cond_16

    const/4 v0, 0x1

    :cond_16
    return v0

    .line 247
    :catchall_17
    move-exception p0

    .line 248
    return v0
.end method

.method static userContext(Landroid/content/Context;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;)Landroid/content/Context;
    .registers 7

    .line 253
    iget v0, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;->id:I

    const/4 v1, 0x0

    if-gez v0, :cond_6

    return-object v1

    .line 255
    :cond_6
    :try_start_6
    iget p1, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;->id:I

    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore;->handle(I)Landroid/os/UserHandle;

    move-result-object p1

    .line 256
    invoke-static {}, Landroid/os/Process;->myUserHandle()Landroid/os/UserHandle;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/UserHandle;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_17

    return-object p0

    .line 257
    :cond_17
    const-class v0, Landroid/content/Context;

    const-string v2, "createContextAsUser"

    const-class v3, Landroid/os/UserHandle;

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v3, v4}, [Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 258
    const/4 v2, 0x0

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {p1, v2}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v0, p0, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/content/Context;
    :try_end_36
    .catchall {:try_start_6 .. :try_end_36} :catchall_37

    .line 257
    return-object p0

    .line 259
    :catchall_37
    move-exception p0

    .line 260
    return-object v1
.end method

.method private write(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;Ljava/util/List;)Z
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;",
            "Ljava/util/List<",
            "Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;",
            ">;)Z"
        }
    .end annotation

    .line 314
    const-string v0, "ShoalQs"

    const/4 v1, 0x0

    :try_start_3
    invoke-direct {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore;->file(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;)Ljava/io/File;

    move-result-object p1

    .line 315
    invoke-virtual {p1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v2

    .line 316
    if-eqz v2, :cond_10

    invoke-virtual {v2}, Ljava/io/File;->mkdirs()Z

    .line 317
    :cond_10
    new-instance v2, Landroid/util/AtomicFile;

    invoke-direct {v2, p1}, Landroid/util/AtomicFile;-><init>(Ljava/io/File;)V
    :try_end_15
    .catchall {:try_start_3 .. :try_end_15} :catchall_57

    .line 321
    nop

    .line 322
    nop

    .line 324
    const/4 p1, 0x0

    :try_start_18
    invoke-static {p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore;->encode(Ljava/util/List;)Ljava/lang/String;

    move-result-object p2

    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p2, v3}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p2

    .line 325
    invoke-virtual {v2}, Landroid/util/AtomicFile;->startWrite()Ljava/io/FileOutputStream;

    move-result-object v3
    :try_end_26
    .catchall {:try_start_18 .. :try_end_26} :catchall_4b

    .line 326
    :try_start_26
    invoke-virtual {v3, p2}, Ljava/io/FileOutputStream;->write([B)V

    .line 327
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->getFD()Ljava/io/FileDescriptor;

    move-result-object v4

    invoke-virtual {v4}, Ljava/io/FileDescriptor;->sync()V

    .line 328
    invoke-virtual {v2, v3}, Landroid/util/AtomicFile;->finishWrite(Ljava/io/FileOutputStream;)V
    :try_end_33
    .catchall {:try_start_26 .. :try_end_33} :catchall_48

    .line 329
    nop

    .line 331
    :try_start_34
    invoke-virtual {v2}, Landroid/util/AtomicFile;->readFully()[B

    move-result-object v3

    invoke-static {p2, v3}, Ljava/util/Arrays;->equals([B[B)Z

    move-result p2

    if-eqz p2, :cond_40

    .line 332
    const/4 p1, 0x1

    return p1

    .line 331
    :cond_40
    new-instance p2, Ljava/io/IOException;

    const-string v3, "notes readback"

    invoke-direct {p2, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p2
    :try_end_48
    .catchall {:try_start_34 .. :try_end_48} :catchall_4b

    .line 333
    :catchall_48
    move-exception p2

    move-object p1, v3

    goto :goto_4c

    :catchall_4b
    move-exception p2

    .line 334
    :goto_4c
    const-string v3, "notes: could not write the store"

    invoke-static {v0, v3, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 335
    if-eqz p1, :cond_56

    invoke-virtual {v2, p1}, Landroid/util/AtomicFile;->failWrite(Ljava/io/FileOutputStream;)V

    .line 336
    :cond_56
    return v1

    .line 318
    :catchall_57
    move-exception p1

    .line 319
    const-string p2, "notes: no credential-encrypted storage"

    invoke-static {v0, p2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 320
    return v1
.end method


# virtual methods
.method addListener(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Listener;)V
    .registers 7

    .line 96
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore;->listeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->addIfAbsent(Ljava/lang/Object;)Z

    .line 97
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore;->context:Landroid/content/Context;

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore;->currentUser(Landroid/content/Context;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;

    move-result-object v0

    .line 98
    iget v1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;->id:I

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-ltz v1, :cond_1b

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore;->cachedUser:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;

    invoke-virtual {v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1b

    move v1, v2

    goto :goto_1c

    :cond_1b
    move v1, v3

    .line 99
    :goto_1c
    if-eqz v1, :cond_21

    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore;->notes:Ljava/util/List;

    goto :goto_25

    :cond_21
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v4

    :goto_25
    if-eqz v1, :cond_2c

    iget-boolean v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore;->cachedReady:Z

    if-eqz v1, :cond_2c

    goto :goto_2d

    :cond_2c
    move v2, v3

    :goto_2d
    invoke-interface {p1, v0, v4, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Listener;->onNotes(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;Ljava/util/List;Z)V

    .line 100
    return-void
.end method

.method edit(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Transform;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Done;)V
    .registers 5

    .line 146
    if-nez p3, :cond_4

    const/4 p3, 0x0

    goto :goto_a

    :cond_4
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0, p1, p3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$$ExternalSyntheticLambda3;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Done;)V

    move-object p3, v0

    :goto_a
    invoke-virtual {p0, p1, p2, p3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore;->submit(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Transform;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Done;)V

    .line 149
    return-void
.end method

.method insert(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Done;)V
    .registers 5

    .line 180
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$$ExternalSyntheticLambda0;

    invoke-direct {v0, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$$ExternalSyntheticLambda0;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;)V

    invoke-virtual {p0, p1, v0, p3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore;->edit(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Transform;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Done;)V

    .line 181
    return-void
.end method

.method synthetic lambda$edit$0$com-android-systemui-samsung-quicksetting-shoal-ShoalNotesStore(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Done;Z)V
    .registers 5

    .line 147
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore;->context:Landroid/content/Context;

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore;->currentUser(Landroid/content/Context;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_f

    invoke-interface {p2, p3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Done;->done(Z)V

    .line 148
    :cond_f
    return-void
.end method

.method synthetic lambda$publish$0$com-android-systemui-samsung-quicksetting-shoal-ShoalNotesStore(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;Ljava/util/List;Z)V
    .registers 7

    .line 203
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore;->context:Landroid/content/Context;

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore;->currentUser(Landroid/content/Context;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_d

    return-void

    .line 204
    :cond_d
    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore;->cachedUser:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;

    .line 205
    iput-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore;->notes:Ljava/util/List;

    .line 206
    iput-boolean p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore;->cachedReady:Z

    .line 207
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore;->listeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_19
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2e

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Listener;

    new-instance v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$$ExternalSyntheticLambda1;

    invoke-direct {v2, v1, p1, p2, p3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$$ExternalSyntheticLambda1;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Listener;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;Ljava/util/List;Z)V

    invoke-static {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->guarded(Ljava/lang/Runnable;)V

    goto :goto_19

    .line 208
    :cond_2e
    return-void
.end method

.method synthetic lambda$reload$0$com-android-systemui-samsung-quicksetting-shoal-ShoalNotesStore()V
    .registers 3

    .line 130
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore;->context:Landroid/content/Context;

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore;->currentUser(Landroid/content/Context;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;

    move-result-object v0

    .line 131
    invoke-direct {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore;->read(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;)Ljava/util/List;

    move-result-object v1

    invoke-direct {p0, v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore;->publish(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;Ljava/util/List;)V

    .line 132
    return-void
.end method

.method synthetic lambda$submit$0$com-android-systemui-samsung-quicksetting-shoal-ShoalNotesStore(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Transform;Ljava/lang/Runnable;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Done;)V
    .registers 8

    .line 159
    nop

    .line 161
    const/4 v0, 0x0

    :try_start_2
    iget v1, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;->id:I

    if-ltz v1, :cond_37

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore;->context:Landroid/content/Context;

    invoke-static {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore;->currentUser(Landroid/content/Context;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;

    move-result-object v1

    invoke-virtual {p1, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_37

    .line 162
    invoke-direct {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore;->read(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;)Ljava/util/List;

    move-result-object v1

    .line 163
    iget-boolean v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore;->ready:Z

    if-eqz v2, :cond_1f

    invoke-interface {p2, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Transform;->apply(Ljava/util/List;)Ljava/util/List;

    move-result-object p2

    goto :goto_20

    :cond_1f
    const/4 p2, 0x0

    .line 164
    :goto_20
    if-eqz p2, :cond_37

    .line 165
    invoke-static {p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes;->sorted(Ljava/util/List;)Ljava/util/List;

    move-result-object p2

    .line 166
    invoke-direct {p0, p1, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore;->write(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;Ljava/util/List;)Z

    move-result v0

    .line 167
    if-eqz v0, :cond_31

    if-eqz p3, :cond_31

    invoke-interface {p3}, Ljava/lang/Runnable;->run()V

    .line 168
    :cond_31
    if-eqz v0, :cond_34

    move-object v1, p2

    :cond_34
    invoke-direct {p0, p1, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore;->publish(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;Ljava/util/List;)V
    :try_end_37
    .catchall {:try_start_2 .. :try_end_37} :catchall_38

    .line 173
    :cond_37
    goto :goto_40

    .line 171
    :catchall_38
    move-exception p1

    .line 172
    const-string p2, "ShoalQs"

    const-string p3, "notes: edit"

    invoke-static {p2, p3, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 174
    :goto_40
    nop

    .line 175
    if-eqz p4, :cond_4d

    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore;->main:Landroid/os/Handler;

    new-instance p2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$$ExternalSyntheticLambda7;

    invoke-direct {p2, p4, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$$ExternalSyntheticLambda7;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Done;Z)V

    invoke-virtual {p1, p2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 176
    :cond_4d
    return-void
.end method

.method reload()V
    .registers 3

    .line 129
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore;->bg:Landroid/os/Handler;

    new-instance v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$$ExternalSyntheticLambda9;

    invoke-direct {v1, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$$ExternalSyntheticLambda9;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 133
    return-void
.end method

.method remove(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;JLcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Done;)V
    .registers 6

    .line 184
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$$ExternalSyntheticLambda2;

    invoke-direct {v0, p2, p3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$$ExternalSyntheticLambda2;-><init>(J)V

    invoke-virtual {p0, p1, v0, p4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore;->edit(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Transform;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Done;)V

    .line 185
    return-void
.end method

.method removeListener(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Listener;)V
    .registers 3

    .line 103
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore;->listeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->remove(Ljava/lang/Object;)Z

    .line 104
    return-void
.end method

.method start()V
    .registers 8

    .line 108
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore;->started:Z

    if-eqz v0, :cond_8

    .line 109
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore;->reload()V

    .line 110
    return-void

    .line 112
    :cond_8
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore;->started:Z

    .line 114
    :try_start_b
    new-instance v3, Landroid/content/IntentFilter;

    const-string v0, "android.intent.action.USER_UNLOCKED"

    invoke-direct {v3, v0}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 115
    const-string v0, "android.intent.action.USER_SWITCHED"

    invoke-virtual {v3, v0}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 116
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore;->context:Landroid/content/Context;

    new-instance v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$1;

    invoke-direct {v2, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$1;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore;)V

    iget-object v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore;->bg:Landroid/os/Handler;

    const/4 v6, 0x4

    const/4 v4, 0x0

    invoke-virtual/range {v1 .. v6}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;I)Landroid/content/Intent;
    :try_end_25
    .catchall {:try_start_b .. :try_end_25} :catchall_26

    .line 124
    goto :goto_2e

    .line 122
    :catchall_26
    move-exception v0

    .line 123
    const-string v1, "ShoalQs"

    const-string v2, "notes: user receiver"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 125
    :goto_2e
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore;->reload()V

    .line 126
    return-void
.end method

.method submit(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Transform;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Done;)V
    .registers 5

    .line 153
    const/4 v0, 0x0

    invoke-virtual {p0, p1, p2, p3, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore;->submit(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Transform;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Done;Ljava/lang/Runnable;)V

    .line 154
    return-void
.end method

.method submit(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Transform;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Done;Ljava/lang/Runnable;)V
    .registers 12

    .line 158
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore;->bg:Landroid/os/Handler;

    new-instance v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$$ExternalSyntheticLambda6;

    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    move-object v6, p3

    move-object v5, p4

    invoke-direct/range {v1 .. v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$$ExternalSyntheticLambda6;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Transform;Ljava/lang/Runnable;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Done;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 177
    return-void
.end method

.method update(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;JLcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Update;)V
    .registers 6

    .line 192
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$$ExternalSyntheticLambda5;

    invoke-direct {v0, p2, p3, p4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$$ExternalSyntheticLambda5;-><init>(JLcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Update;)V

    const/4 p2, 0x0

    invoke-virtual {p0, p1, v0, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore;->edit(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Owner;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Transform;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesStore$Done;)V

    .line 197
    return-void
.end method
