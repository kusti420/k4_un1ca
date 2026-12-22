.class final Lcom/android/systemui/recents/slim/SlimTasks;
.super Ljava/lang/Object;
.source "SlimTasks.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/systemui/recents/slim/SlimTasks$Running;,
        Lcom/android/systemui/recents/slim/SlimTasks$Result;,
        Lcom/android/systemui/recents/slim/SlimTasks$Request;,
        Lcom/android/systemui/recents/slim/SlimTasks$Item;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "SlimRecents"

.field static final labels:Lcom/android/systemui/recents/slim/SlimLabelCache;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/systemui/recents/slim/SlimLabelCache<",
            "[",
            "Ljava/lang/Object;",
            "Lcom/android/systemui/recents/slim/SlimIcons;",
            ">;"
        }
    .end annotation
.end field

.field private static sActivityType:Ljava/lang/reflect/Method;

.field private static sAtm:Ljava/lang/Object;

.field private static sAtmGetRecent:Ljava/lang/reflect/Method;

.field private static sCurrentUser:Ljava/lang/reflect/Method;

.field private static sDisplayId:Ljava/lang/reflect/Field;

.field private static sIsVisible:Ljava/lang/reflect/Field;

.field private static sLooked:Z

.field private static sRemoveTask:Ljava/lang/reflect/Method;

.field private static sStartFromRecents:Ljava/lang/reflect/Method;

.field private static sSupportsMultiWindow:Ljava/lang/reflect/Field;

.field private static sTaskId:Ljava/lang/reflect/Field;

.field private static sUserId:Ljava/lang/reflect/Field;

.field private static sWindowingMode:Ljava/lang/reflect/Method;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 172
    new-instance v0, Lcom/android/systemui/recents/slim/SlimLabelCache;

    invoke-direct {v0}, Lcom/android/systemui/recents/slim/SlimLabelCache;-><init>()V

    sput-object v0, Lcom/android/systemui/recents/slim/SlimTasks;->labels:Lcom/android/systemui/recents/slim/SlimLabelCache;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static currentUser()I
    .registers 3

    .line 139
    invoke-static {}, Lcom/android/systemui/recents/slim/SlimTasks;->lookUp()V

    .line 141
    :try_start_3
    sget-object v0, Lcom/android/systemui/recents/slim/SlimTasks;->sCurrentUser:Ljava/lang/reflect/Method;

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0
    :try_end_13
    .catchall {:try_start_3 .. :try_end_13} :catchall_14

    return v0

    .line 142
    :catchall_14
    move-exception v0

    .line 143
    const/4 v0, -0x1

    return v0
.end method

.method private static dockable(Landroid/app/ActivityManager$RecentTaskInfo;)Z
    .registers 5

    .line 267
    :try_start_0
    sget-object v0, Lcom/android/systemui/recents/slim/SlimTasks;->sSupportsMultiWindow:Ljava/lang/reflect/Field;

    invoke-virtual {v0, p0}, Ljava/lang/reflect/Field;->getBoolean(Ljava/lang/Object;)Z

    move-result v0

    .line 268
    sget-object v1, Lcom/android/systemui/recents/slim/SlimTasks;->sWindowingMode:Ljava/lang/reflect/Method;

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Object;

    invoke-virtual {v1, p0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 269
    sget-object v3, Lcom/android/systemui/recents/slim/SlimTasks;->sActivityType:Ljava/lang/reflect/Method;

    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {v3, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    .line 270
    sget-object v3, Lcom/android/systemui/recents/slim/SlimTasks;->sDisplayId:Ljava/lang/reflect/Field;

    invoke-virtual {v3, p0}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v3

    .line 271
    invoke-static {v0, v1, v2, v3}, Lcom/android/systemui/recents/slim/SlimLogic;->dockable(ZIII)Z

    move-result p0
    :try_end_2d
    .catchall {:try_start_0 .. :try_end_2d} :catchall_2e

    return p0

    .line 272
    :catchall_2e
    move-exception v0

    .line 273
    iget p0, p0, Landroid/app/ActivityManager$RecentTaskInfo;->persistentId:I

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "dockable test for task "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, ", offering split"

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v1, "SlimRecents"

    invoke-static {v1, p0, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 274
    const/4 p0, 0x1

    return p0
.end method

.method private static field(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/String;",
            ")",
            "Ljava/lang/reflect/Field;"
        }
    .end annotation

    .line 127
    :try_start_0
    invoke-virtual {p0, p1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p0
    :try_end_4
    .catchall {:try_start_0 .. :try_end_4} :catchall_5

    return-object p0

    .line 128
    :catchall_5
    move-exception p0

    .line 129
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "TaskInfo."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "SlimRecents"

    invoke-static {v0, p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 130
    const/4 p0, 0x0

    return-object p0
.end method

.method static forUser(Landroid/content/Context;I)Landroid/content/Context;
    .registers 7

    .line 175
    const/4 v0, 0x0

    if-gez p1, :cond_4

    return-object v0

    .line 176
    :cond_4
    invoke-static {}, Landroid/os/Process;->myUid()I

    move-result v1

    const v2, 0x186a0

    div-int/2addr v1, v2

    if-ne p1, v1, :cond_f

    return-object p0

    .line 178
    :cond_f
    mul-int/2addr p1, v2

    :try_start_10
    invoke-static {p1}, Landroid/os/UserHandle;->getUserHandleForUid(I)Landroid/os/UserHandle;

    move-result-object p1

    .line 179
    const-class v1, Landroid/content/Context;

    const-string v2, "createContextAsUser"

    const-class v3, Landroid/os/UserHandle;

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v3, v4}, [Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {p1, v2}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v1, p0, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/content/Context;
    :try_end_33
    .catchall {:try_start_10 .. :try_end_33} :catchall_34

    return-object p0

    .line 180
    :catchall_34
    move-exception p0

    .line 181
    return-object v0
.end method

.method private static identifier(Landroid/content/ComponentName;Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 512
    if-eqz p0, :cond_7

    invoke-virtual {p0}, Landroid/content/ComponentName;->flattenToString()Ljava/lang/String;

    move-result-object p0

    goto :goto_8

    :cond_7
    const/4 p0, 0x0

    :goto_8
    invoke-static {p0, p1}, Lcom/android/systemui/recents/slim/SlimLogic;->identifier(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static intCall(Ljava/lang/Object;Ljava/lang/reflect/Method;)I
    .registers 3

    .line 203
    const/4 v0, 0x0

    :try_start_1
    new-array v0, v0, [Ljava/lang/Object;

    invoke-virtual {p1, p0, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0
    :try_end_d
    .catchall {:try_start_1 .. :try_end_d} :catchall_e

    return p0

    .line 204
    :catchall_e
    move-exception p0

    .line 205
    const/high16 p0, -0x80000000

    return p0
.end method

.method private static intField(Ljava/lang/Object;Ljava/lang/reflect/Field;)I
    .registers 2

    .line 195
    :try_start_0
    invoke-virtual {p1, p0}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result p0
    :try_end_4
    .catchall {:try_start_0 .. :try_end_4} :catchall_5

    return p0

    .line 196
    :catchall_5
    move-exception p0

    .line 197
    const/high16 p0, -0x80000000

    return p0
.end method

.method private static launchIntent(Landroid/app/ActivityManager$RecentTaskInfo;)Landroid/content/Intent;
    .registers 3

    .line 516
    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Landroid/app/ActivityManager$RecentTaskInfo;->baseIntent:Landroid/content/Intent;

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Intent;)V

    .line 517
    iget-object v1, p0, Landroid/app/ActivityManager$RecentTaskInfo;->origActivity:Landroid/content/ComponentName;

    if-eqz v1, :cond_10

    iget-object p0, p0, Landroid/app/ActivityManager$RecentTaskInfo;->origActivity:Landroid/content/ComponentName;

    invoke-virtual {v0, p0}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    .line 518
    :cond_10
    invoke-virtual {v0}, Landroid/content/Intent;->getFlags()I

    move-result p0

    const v1, -0x200001

    and-int/2addr p0, v1

    const/high16 v1, 0x10000000

    or-int/2addr p0, v1

    invoke-virtual {v0, p0}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 519
    return-object v0
.end method

.method static launchOptions(Landroid/content/Context;)Landroid/os/Bundle;
    .registers 5

    .line 569
    const-string v0, "SlimRecents"

    const-string v1, "anim"

    :try_start_4
    const-string v2, "slim_recents_app_enter"

    invoke-static {p0, v2, v1}, Lcom/android/systemui/recents/slim/SlimRes;->id(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    const-string v3, "slim_recents_app_exit"

    invoke-static {p0, v3, v1}, Lcom/android/systemui/recents/slim/SlimRes;->id(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    .line 570
    if-eqz v2, :cond_1d

    if-eqz v1, :cond_1d

    invoke-static {p0, v2, v1}, Landroid/app/ActivityOptions;->makeCustomAnimation(Landroid/content/Context;II)Landroid/app/ActivityOptions;

    move-result-object p0

    invoke-virtual {p0}, Landroid/app/ActivityOptions;->toBundle()Landroid/os/Bundle;

    move-result-object p0

    return-object p0

    .line 571
    :cond_1d
    const-string p0, "launch animations missing"

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_22
    .catchall {:try_start_4 .. :try_end_22} :catchall_23

    .line 574
    goto :goto_29

    .line 572
    :catchall_23
    move-exception p0

    .line 573
    const-string v1, "launch animation"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 575
    :goto_29
    invoke-static {}, Landroid/app/ActivityOptions;->makeBasic()Landroid/app/ActivityOptions;

    move-result-object p0

    invoke-virtual {p0}, Landroid/app/ActivityOptions;->toBundle()Landroid/os/Bundle;

    move-result-object p0

    return-object p0
.end method

.method static load(Landroid/content/Context;Lcom/android/systemui/recents/slim/SlimTasks$Request;)Lcom/android/systemui/recents/slim/SlimTasks$Result;
    .registers 39

    .line 283
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    new-instance v3, Lcom/android/systemui/recents/slim/SlimTasks$Result;

    invoke-direct {v3}, Lcom/android/systemui/recents/slim/SlimTasks$Result;-><init>()V

    .line 284
    iget-object v4, v3, Lcom/android/systemui/recents/slim/SlimTasks$Result;->items:Ljava/util/List;

    .line 285
    const-class v0, Landroid/app/ActivityManager;

    invoke-virtual {v1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/ActivityManager;

    .line 286
    iget v5, v2, Lcom/android/systemui/recents/slim/SlimTasks$Request;->owner:I

    .line 287
    if-ltz v5, :cond_58d

    invoke-static {}, Lcom/android/systemui/recents/slim/SlimTasks;->currentUser()I

    move-result v6

    if-eq v6, v5, :cond_21

    move-object/from16 v24, v3

    goto/16 :goto_58f

    .line 288
    :cond_21
    iget v6, v2, Lcom/android/systemui/recents/slim/SlimTasks$Request;->max:I

    invoke-static {v6}, Lcom/android/systemui/recents/slim/SlimLogic;->requestCount(I)I

    move-result v6

    invoke-static {v0, v5, v6}, Lcom/android/systemui/recents/slim/SlimTasks;->recent(Landroid/app/ActivityManager;II)Ljava/util/List;

    move-result-object v6

    .line 289
    if-eqz v6, :cond_58a

    invoke-interface {v6}, Ljava/util/List;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_37

    move-object/from16 v24, v3

    goto/16 :goto_58c

    .line 291
    :cond_37
    invoke-static {v0}, Lcom/android/systemui/recents/slim/SlimTasks;->onScreen(Landroid/app/ActivityManager;)Lcom/android/systemui/recents/slim/SlimTasks$Running;

    move-result-object v0

    .line 293
    invoke-static {v6}, Lcom/android/systemui/recents/slim/SlimTasks;->packages(Ljava/util/List;)[Ljava/lang/String;

    move-result-object v7

    .line 295
    iget-boolean v8, v0, Lcom/android/systemui/recents/slim/SlimTasks$Running;->known:Z

    const/4 v9, 0x3

    const/4 v10, 0x2

    const/4 v11, 0x0

    const/4 v12, 0x0

    if-eqz v8, :cond_6d

    iget v8, v0, Lcom/android/systemui/recents/slim/SlimTasks$Running;->id:I

    if-ltz v8, :cond_6d

    iget v8, v0, Lcom/android/systemui/recents/slim/SlimTasks$Running;->type:I

    if-eq v8, v10, :cond_53

    iget v8, v0, Lcom/android/systemui/recents/slim/SlimTasks$Running;->type:I

    if-ne v8, v9, :cond_6d

    .line 297
    :cond_53
    move v8, v12

    :goto_54
    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v13

    if-ge v8, v13, :cond_6d

    .line 298
    invoke-interface {v6, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Landroid/app/ActivityManager$RecentTaskInfo;

    .line 299
    if-eqz v13, :cond_6a

    iget v13, v13, Landroid/app/ActivityManager$RecentTaskInfo;->persistentId:I

    iget v14, v0, Lcom/android/systemui/recents/slim/SlimTasks$Running;->id:I

    if-ne v13, v14, :cond_6a

    aput-object v11, v7, v8

    .line 297
    :cond_6a
    add-int/lit8 v8, v8, 0x1

    goto :goto_54

    .line 302
    :cond_6d
    nop

    .line 304
    iget-boolean v8, v0, Lcom/android/systemui/recents/slim/SlimTasks$Running;->known:Z

    if-eqz v8, :cond_bd

    iget v8, v0, Lcom/android/systemui/recents/slim/SlimTasks$Running;->id:I

    if-ltz v8, :cond_bd

    iget v8, v0, Lcom/android/systemui/recents/slim/SlimTasks$Running;->type:I

    if-eq v8, v10, :cond_bd

    iget v8, v0, Lcom/android/systemui/recents/slim/SlimTasks$Running;->type:I

    if-eq v8, v9, :cond_bd

    .line 306
    move v8, v12

    move v9, v8

    :goto_80
    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v14

    if-ge v8, v14, :cond_bb

    .line 307
    invoke-interface {v6, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Landroid/app/ActivityManager$RecentTaskInfo;

    .line 308
    if-eqz v14, :cond_b8

    iget v14, v14, Landroid/app/ActivityManager$RecentTaskInfo;->persistentId:I

    iget v15, v0, Lcom/android/systemui/recents/slim/SlimTasks$Running;->id:I

    if-eq v14, v15, :cond_95

    goto :goto_b8

    .line 309
    :cond_95
    aget-object v9, v7, v8

    if-nez v9, :cond_9c

    .line 310
    nop

    .line 311
    const/4 v9, 0x1

    goto :goto_b8

    .line 313
    :cond_9c
    nop

    .line 314
    if-lez v8, :cond_b5

    .line 315
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7, v6}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 316
    invoke-interface {v7, v8}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/app/ActivityManager$RecentTaskInfo;

    invoke-interface {v7, v12, v6}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 317
    invoke-static {v7}, Lcom/android/systemui/recents/slim/SlimTasks;->packages(Ljava/util/List;)[Ljava/lang/String;

    move-result-object v6

    move-object v14, v6

    move-object v6, v7

    move v9, v12

    goto :goto_bf

    .line 314
    :cond_b5
    move-object v14, v7

    move v9, v12

    goto :goto_bf

    .line 306
    :cond_b8
    :goto_b8
    add-int/lit8 v8, v8, 0x1

    goto :goto_80

    :cond_bb
    move-object v14, v7

    goto :goto_bf

    .line 322
    :cond_bd
    move-object v14, v7

    move v9, v12

    :goto_bf
    if-nez v9, :cond_f2

    iget-boolean v15, v0, Lcom/android/systemui/recents/slim/SlimTasks$Running;->known:Z

    iget v8, v0, Lcom/android/systemui/recents/slim/SlimTasks$Running;->id:I

    iget-object v9, v0, Lcom/android/systemui/recents/slim/SlimTasks$Running;->pkg:Ljava/lang/String;

    iget v0, v0, Lcom/android/systemui/recents/slim/SlimTasks$Running;->type:I

    .line 323
    invoke-interface {v6, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v16

    if-eqz v16, :cond_de

    invoke-interface {v6, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v16

    const/16 v21, -0x1

    move-object/from16 v7, v16

    check-cast v7, Landroid/app/ActivityManager$RecentTaskInfo;

    iget v7, v7, Landroid/app/ActivityManager$RecentTaskInfo;->persistentId:I

    move/from16 v19, v7

    goto :goto_e2

    :cond_de
    const/16 v21, -0x1

    move/from16 v19, v21

    :goto_e2
    aget-object v20, v14, v12

    .line 322
    move/from16 v18, v0

    move/from16 v16, v8

    move-object/from16 v17, v9

    invoke-static/range {v15 .. v20}, Lcom/android/systemui/recents/slim/SlimLogic;->isTopTask(ZILjava/lang/String;IILjava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_f4

    const/4 v15, 0x1

    goto :goto_f5

    :cond_f2
    const/16 v21, -0x1

    :cond_f4
    move v15, v12

    .line 324
    :goto_f5
    array-length v0, v14

    new-array v7, v0, [I

    .line 325
    move v8, v12

    :goto_f9
    if-ge v8, v0, :cond_111

    invoke-interface {v6, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    if-eqz v9, :cond_10a

    invoke-interface {v6, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Landroid/app/ActivityManager$RecentTaskInfo;

    iget v9, v9, Landroid/app/ActivityManager$RecentTaskInfo;->persistentId:I

    goto :goto_10c

    :cond_10a
    move/from16 v9, v21

    :goto_10c
    aput v9, v7, v8

    add-int/lit8 v8, v8, 0x1

    goto :goto_f9

    .line 327
    :cond_111
    invoke-virtual {v7}, [I->clone()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, [I

    .line 328
    move v9, v12

    :goto_118
    if-ge v9, v0, :cond_123

    aget-object v16, v14, v9

    if-nez v16, :cond_120

    aput v21, v8, v9

    :cond_120
    add-int/lit8 v9, v9, 0x1

    goto :goto_118

    .line 329
    :cond_123
    invoke-static {v8}, Lcom/android/systemui/recents/slim/SlimLogic;->firstOccurrences([I)[Z

    move-result-object v0

    .line 330
    move v8, v12

    :goto_128
    array-length v9, v0

    move-object/from16 v21, v11

    const-string v11, "task "

    const/16 v22, 0x1

    const-string v13, "SlimRecents"

    if-ge v8, v9, :cond_16c

    .line 331
    aget-object v9, v14, v8

    if-eqz v9, :cond_165

    aget-boolean v9, v0, v8

    if-nez v9, :cond_165

    .line 332
    aget v9, v7, v8

    aget-object v10, v14, v8

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v11, " ("

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, ") is in the system\'s list twice, second entry dropped"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v13, v9}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 333
    aput-object v21, v14, v8

    .line 330
    :cond_165
    add-int/lit8 v8, v8, 0x1

    move-object/from16 v11, v21

    const/4 v10, 0x2

    const/4 v12, 0x0

    goto :goto_128

    .line 336
    :cond_16c
    invoke-static {v1}, Lcom/android/systemui/recents/slim/SlimMedia;->playing(Landroid/content/Context;)Lcom/android/systemui/recents/slim/SlimMedia;

    move-result-object v8

    .line 338
    invoke-static {}, Landroid/os/Process;->myUid()I

    move-result v0

    const v9, 0x186a0

    div-int/2addr v0, v9

    .line 339
    iget-object v9, v2, Lcom/android/systemui/recents/slim/SlimTasks$Request;->favorites:Ljava/util/Set;

    if-eqz v9, :cond_189

    iget-object v9, v2, Lcom/android/systemui/recents/slim/SlimTasks$Request;->favorites:Ljava/util/Set;

    invoke-interface {v9}, Ljava/util/Set;->isEmpty()Z

    move-result v9

    if-eqz v9, :cond_185

    goto :goto_189

    :cond_185
    array-length v9, v14

    new-array v9, v9, [Ljava/lang/String;

    goto :goto_18b

    :cond_189
    :goto_189
    move-object/from16 v9, v21

    .line 340
    :goto_18b
    array-length v10, v14

    new-array v10, v10, [Z

    array-length v12, v14

    new-array v12, v12, [Z

    .line 341
    move-object/from16 v24, v3

    const/4 v3, 0x0

    :goto_194
    move-object/from16 v25, v7

    array-length v7, v14

    if-ge v3, v7, :cond_1f5

    .line 342
    aget-object v7, v14, v3

    if-nez v7, :cond_1a0

    move-object/from16 v26, v9

    goto :goto_1ee

    .line 343
    :cond_1a0
    if-eqz v9, :cond_1ca

    .line 344
    invoke-interface {v6, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/app/ActivityManager$RecentTaskInfo;

    .line 345
    move-object/from16 v26, v9

    iget-object v9, v7, Landroid/app/ActivityManager$RecentTaskInfo;->origActivity:Landroid/content/ComponentName;

    if-eqz v9, :cond_1b1

    iget-object v7, v7, Landroid/app/ActivityManager$RecentTaskInfo;->origActivity:Landroid/content/ComponentName;

    goto :goto_1b7

    :cond_1b1
    iget-object v7, v7, Landroid/app/ActivityManager$RecentTaskInfo;->baseIntent:Landroid/content/Intent;

    invoke-virtual {v7}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object v7

    .line 346
    :goto_1b7
    aget-object v9, v14, v3

    invoke-static {v7, v9}, Lcom/android/systemui/recents/slim/SlimTasks;->identifier(Landroid/content/ComponentName;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    aput-object v7, v26, v3

    .line 347
    iget-object v7, v2, Lcom/android/systemui/recents/slim/SlimTasks$Request;->favorites:Ljava/util/Set;

    aget-object v9, v26, v3

    invoke-interface {v7, v9}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v7

    aput-boolean v7, v10, v3

    goto :goto_1cc

    .line 343
    :cond_1ca
    move-object/from16 v26, v9

    .line 349
    :goto_1cc
    if-eqz v8, :cond_1eb

    iget-object v7, v8, Lcom/android/systemui/recents/slim/SlimMedia;->pkg:Ljava/lang/String;

    if-eqz v7, :cond_1eb

    iget-object v7, v8, Lcom/android/systemui/recents/slim/SlimMedia;->pkg:Ljava/lang/String;

    aget-object v9, v14, v3

    invoke-virtual {v7, v9}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_1eb

    .line 350
    invoke-interface {v6, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/app/ActivityManager$RecentTaskInfo;

    invoke-static {v7}, Lcom/android/systemui/recents/slim/SlimTasks;->userOf(Landroid/app/ActivityManager$RecentTaskInfo;)I

    move-result v7

    if-ne v7, v0, :cond_1eb

    move/from16 v7, v22

    goto :goto_1ec

    :cond_1eb
    const/4 v7, 0x0

    :goto_1ec
    aput-boolean v7, v12, v3

    .line 341
    :goto_1ee
    add-int/lit8 v3, v3, 0x1

    move-object/from16 v7, v25

    move-object/from16 v9, v26

    goto :goto_194

    .line 352
    :cond_1f5
    move-object/from16 v26, v9

    iget-object v0, v2, Lcom/android/systemui/recents/slim/SlimTasks$Request;->blacklist:Ljava/util/Set;

    invoke-static {v14, v15, v0}, Lcom/android/systemui/recents/slim/SlimLogic;->recencyRanks([Ljava/lang/String;ZLjava/util/Set;)[I

    move-result-object v3

    .line 354
    iget-object v0, v2, Lcom/android/systemui/recents/slim/SlimTasks$Request;->settingsContext:Landroid/content/Context;

    if-nez v0, :cond_206

    move-object/from16 v17, v10

    move-object/from16 v7, v21

    goto :goto_213

    .line 355
    :cond_206
    iget-object v0, v2, Lcom/android/systemui/recents/slim/SlimTasks$Request;->settingsContext:Landroid/content/Context;

    iget-object v7, v2, Lcom/android/systemui/recents/slim/SlimTasks$Request;->iconPack:Ljava/lang/String;

    move-object/from16 v17, v10

    iget-wide v9, v2, Lcom/android/systemui/recents/slim/SlimTasks$Request;->labelVersion:J

    invoke-static {v0, v7, v9, v10}, Lcom/android/systemui/recents/slim/SlimIcons;->load(Landroid/content/Context;Ljava/lang/String;J)Lcom/android/systemui/recents/slim/SlimIcons;

    move-result-object v0

    move-object v7, v0

    .line 356
    :goto_213
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    .line 357
    iget-object v0, v2, Lcom/android/systemui/recents/slim/SlimTasks$Request;->blacklist:Ljava/util/Set;

    move-object/from16 v16, v0

    iget v0, v2, Lcom/android/systemui/recents/slim/SlimTasks$Request;->firstExpanded:I

    move/from16 v19, v0

    iget v0, v2, Lcom/android/systemui/recents/slim/SlimTasks$Request;->max:I

    move/from16 v20, v0

    move-object/from16 v18, v12

    invoke-static/range {v14 .. v20}, Lcom/android/systemui/recents/slim/SlimLogic;->order([Ljava/lang/String;ZLjava/util/Set;[Z[ZII)[I

    move-result-object v0

    .line 358
    move-object/from16 v27, v3

    array-length v3, v0

    move-object/from16 v16, v0

    const/4 v0, 0x0

    :goto_235
    if-ge v0, v3, :cond_261

    aget v18, v16, v0

    .line 359
    aget-boolean v18, v12, v18

    if-nez v18, :cond_240

    .line 358
    add-int/lit8 v0, v0, 0x1

    goto :goto_235

    .line 360
    :cond_240
    invoke-virtual {v8}, Lcom/android/systemui/recents/slim/SlimMedia;->readMetadata()Z

    move-result v0

    if-nez v0, :cond_25e

    .line 362
    const/4 v3, 0x0

    invoke-static {v12, v3}, Ljava/util/Arrays;->fill([ZZ)V

    .line 363
    iget-object v0, v2, Lcom/android/systemui/recents/slim/SlimTasks$Request;->blacklist:Ljava/util/Set;

    iget v3, v2, Lcom/android/systemui/recents/slim/SlimTasks$Request;->firstExpanded:I

    move-object/from16 v16, v0

    iget v0, v2, Lcom/android/systemui/recents/slim/SlimTasks$Request;->max:I

    move/from16 v20, v0

    move/from16 v19, v3

    move-object/from16 v18, v12

    invoke-static/range {v14 .. v20}, Lcom/android/systemui/recents/slim/SlimLogic;->order([Ljava/lang/String;ZLjava/util/Set;[Z[ZII)[I

    move-result-object v0

    move-object v3, v0

    goto :goto_265

    .line 360
    :cond_25e
    move-object/from16 v18, v12

    goto :goto_263

    .line 358
    :cond_261
    move-object/from16 v18, v12

    .line 367
    :goto_263
    move-object/from16 v3, v16

    :goto_265
    array-length v12, v3

    move-object/from16 v16, v3

    const/4 v3, 0x0

    :goto_269
    if-ge v3, v12, :cond_4d6

    move/from16 v19, v3

    aget v3, v16, v19

    .line 368
    invoke-interface {v6, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    move/from16 v20, v3

    move-object v3, v0

    check-cast v3, Landroid/app/ActivityManager$RecentTaskInfo;

    .line 370
    move-object/from16 v28, v6

    :try_start_27a
    new-instance v6, Lcom/android/systemui/recents/slim/SlimTasks$Item;

    invoke-direct {v6}, Lcom/android/systemui/recents/slim/SlimTasks$Item;-><init>()V

    .line 371
    iget v0, v3, Landroid/app/ActivityManager$RecentTaskInfo;->persistentId:I

    iput v0, v6, Lcom/android/systemui/recents/slim/SlimTasks$Item;->persistentId:I

    .line 372
    iput v5, v6, Lcom/android/systemui/recents/slim/SlimTasks$Item;->owner:I

    .line 373
    invoke-static {v3}, Lcom/android/systemui/recents/slim/SlimTasks;->userOf(Landroid/app/ActivityManager$RecentTaskInfo;)I

    move-result v0

    iput v0, v6, Lcom/android/systemui/recents/slim/SlimTasks$Item;->userId:I

    .line 374
    aget-object v0, v14, v20

    iput-object v0, v6, Lcom/android/systemui/recents/slim/SlimTasks$Item;->pkg:Ljava/lang/String;

    .line 375
    invoke-static {v3}, Lcom/android/systemui/recents/slim/SlimTasks;->launchIntent(Landroid/app/ActivityManager$RecentTaskInfo;)Landroid/content/Intent;

    move-result-object v0

    .line 376
    iput-object v0, v6, Lcom/android/systemui/recents/slim/SlimTasks$Item;->intent:Landroid/content/Intent;
    :try_end_295
    .catchall {:try_start_27a .. :try_end_295} :catchall_4a2

    .line 377
    move/from16 v29, v12

    :try_start_297
    invoke-virtual {v0}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object v12

    .line 378
    if-eqz v26, :cond_2a6

    aget-object v30, v26, v20
    :try_end_29f
    .catchall {:try_start_297 .. :try_end_29f} :catchall_49b

    move-object/from16 v36, v30

    move-object/from16 v30, v14

    move-object/from16 v14, v36

    goto :goto_2ae

    :cond_2a6
    move-object/from16 v30, v14

    :try_start_2a8
    iget-object v14, v6, Lcom/android/systemui/recents/slim/SlimTasks$Item;->pkg:Ljava/lang/String;

    invoke-static {v12, v14}, Lcom/android/systemui/recents/slim/SlimTasks;->identifier(Landroid/content/ComponentName;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    :goto_2ae
    iput-object v14, v6, Lcom/android/systemui/recents/slim/SlimTasks$Item;->identifier:Ljava/lang/String;

    .line 379
    aget-boolean v14, v17, v20

    iput-boolean v14, v6, Lcom/android/systemui/recents/slim/SlimTasks$Item;->favorite:Z

    .line 380
    aget-boolean v14, v18, v20

    iput-boolean v14, v6, Lcom/android/systemui/recents/slim/SlimTasks$Item;->media:Z

    .line 381
    invoke-static {v3}, Lcom/android/systemui/recents/slim/SlimTasks;->dockable(Landroid/app/ActivityManager$RecentTaskInfo;)Z

    move-result v14

    iput-boolean v14, v6, Lcom/android/systemui/recents/slim/SlimTasks$Item;->dockable:Z

    .line 383
    if-eqz v12, :cond_2c5

    invoke-virtual {v12}, Landroid/content/ComponentName;->flattenToShortString()Ljava/lang/String;

    move-result-object v14
    :try_end_2c4
    .catchall {:try_start_2a8 .. :try_end_2c4} :catchall_494

    goto :goto_2c7

    :cond_2c5
    move-object/from16 v14, v21

    .line 384
    :goto_2c7
    move/from16 v31, v15

    :try_start_2c9
    iget v15, v6, Lcom/android/systemui/recents/slim/SlimTasks$Item;->userId:I
    :try_end_2cb
    .catchall {:try_start_2c9 .. :try_end_2cb} :catchall_48d

    move/from16 v32, v5

    :try_start_2cd
    iget-object v5, v6, Lcom/android/systemui/recents/slim/SlimTasks$Item;->pkg:Ljava/lang/String;
    :try_end_2cf
    .catchall {:try_start_2cd .. :try_end_2cf} :catchall_48b

    move-object/from16 v33, v11

    :try_start_2d1
    iget-object v11, v2, Lcom/android/systemui/recents/slim/SlimTasks$Request;->iconPack:Ljava/lang/String;

    invoke-static {v15, v14, v5, v11}, Lcom/android/systemui/recents/slim/SlimLogic;->labelKey(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 385
    sget-object v11, Lcom/android/systemui/recents/slim/SlimTasks;->labels:Lcom/android/systemui/recents/slim/SlimLabelCache;

    move-object/from16 v34, v14

    iget-wide v14, v2, Lcom/android/systemui/recents/slim/SlimTasks$Request;->labelVersion:J

    invoke-virtual {v11, v14, v15, v5}, Lcom/android/systemui/recents/slim/SlimLabelCache;->get(JLjava/lang/String;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, [Ljava/lang/Object;
    :try_end_2e3
    .catchall {:try_start_2d1 .. :try_end_2e3} :catchall_488

    .line 386
    if-nez v11, :cond_369

    .line 387
    :try_start_2e5
    iget v11, v6, Lcom/android/systemui/recents/slim/SlimTasks$Item;->userId:I

    invoke-static {v1, v11}, Lcom/android/systemui/recents/slim/SlimTasks;->forUser(Landroid/content/Context;I)Landroid/content/Context;

    move-result-object v11
    :try_end_2eb
    .catchall {:try_start_2e5 .. :try_end_2eb} :catchall_364

    .line 388
    if-nez v11, :cond_302

    .line 390
    const/4 v14, 0x2

    :try_start_2ee
    new-array v11, v14, [Ljava/lang/Object;

    const/16 v23, 0x0

    aput-object v21, v11, v23

    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/pm/PackageManager;->getDefaultActivityIcon()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    aput-object v0, v11, v22
    :try_end_2fe
    .catchall {:try_start_2ee .. :try_end_2fe} :catchall_488

    move-object/from16 v35, v10

    goto/16 :goto_36b

    .line 392
    :cond_302
    const/4 v14, 0x2

    :try_start_303
    invoke-virtual {v11}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v11
    :try_end_307
    .catchall {:try_start_303 .. :try_end_307} :catchall_364

    .line 393
    nop

    .line 395
    const/4 v15, 0x0

    :try_start_309
    invoke-virtual {v11, v0, v15}, Landroid/content/pm/PackageManager;->resolveActivity(Landroid/content/Intent;I)Landroid/content/pm/ResolveInfo;

    move-result-object v0

    .line 396
    if-eqz v0, :cond_312

    iget-object v0, v0, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;
    :try_end_311
    .catchall {:try_start_309 .. :try_end_311} :catchall_317

    goto :goto_314

    :cond_312
    move-object/from16 v0, v21

    .line 399
    :goto_314
    move-object/from16 v35, v10

    goto :goto_334

    .line 397
    :catchall_317
    move-exception v0

    .line 398
    :try_start_318
    iget-object v15, v6, Lcom/android/systemui/recents/slim/SlimTasks$Item;->pkg:Ljava/lang/String;

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V
    :try_end_31f
    .catchall {:try_start_318 .. :try_end_31f} :catchall_364

    move-object/from16 v35, v10

    :try_start_321
    const-string v10, "resolveActivity "

    invoke-virtual {v14, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v13, v10, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    move-object/from16 v0, v21

    .line 400
    :goto_334
    if-eqz v0, :cond_33b

    invoke-virtual {v0, v11}, Landroid/content/pm/ActivityInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;

    move-result-object v10
    :try_end_33a
    .catchall {:try_start_321 .. :try_end_33a} :catchall_484

    goto :goto_33d

    :cond_33b
    move-object/from16 v10, v21

    .line 403
    :goto_33d
    if-eqz v0, :cond_344

    :try_start_33f
    invoke-virtual {v0, v11}, Landroid/content/pm/ActivityInfo;->loadIcon(Landroid/content/pm/PackageManager;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    goto :goto_34a

    :cond_344
    iget-object v0, v6, Lcom/android/systemui/recents/slim/SlimTasks$Item;->pkg:Ljava/lang/String;

    invoke-virtual {v11, v0}, Landroid/content/pm/PackageManager;->getApplicationIcon(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v0
    :try_end_34a
    .catchall {:try_start_33f .. :try_end_34a} :catchall_34b

    .line 406
    :goto_34a
    goto :goto_350

    .line 404
    :catchall_34b
    move-exception v0

    .line 405
    :try_start_34c
    invoke-virtual {v11}, Landroid/content/pm/PackageManager;->getDefaultActivityIcon()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 407
    :goto_350
    if-eqz v7, :cond_358

    if-eqz v12, :cond_358

    invoke-virtual {v7, v1, v12, v0}, Lcom/android/systemui/recents/slim/SlimIcons;->icon(Landroid/content/Context;Landroid/content/ComponentName;Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 408
    :cond_358
    filled-new-array {v10, v0}, [Ljava/lang/Object;

    move-result-object v11

    .line 409
    sget-object v0, Lcom/android/systemui/recents/slim/SlimTasks;->labels:Lcom/android/systemui/recents/slim/SlimLabelCache;

    iget-wide v14, v2, Lcom/android/systemui/recents/slim/SlimTasks$Request;->labelVersion:J

    invoke-virtual {v0, v14, v15, v5, v11}, Lcom/android/systemui/recents/slim/SlimLabelCache;->put(JLjava/lang/String;Ljava/lang/Object;)V

    goto :goto_36b

    .line 437
    :catchall_364
    move-exception v0

    move-object/from16 v35, v10

    goto/16 :goto_485

    .line 386
    :cond_369
    move-object/from16 v35, v10

    .line 412
    :goto_36b
    iget-object v0, v3, Landroid/app/ActivityManager$RecentTaskInfo;->taskDescription:Landroid/app/ActivityManager$TaskDescription;

    if-eqz v0, :cond_376

    iget-object v0, v3, Landroid/app/ActivityManager$RecentTaskInfo;->taskDescription:Landroid/app/ActivityManager$TaskDescription;

    invoke-virtual {v0}, Landroid/app/ActivityManager$TaskDescription;->getLabel()Ljava/lang/String;

    move-result-object v0

    goto :goto_378

    :cond_376
    move-object/from16 v0, v21

    .line 413
    :goto_378
    if-eqz v0, :cond_380

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v5

    if-nez v5, :cond_386

    :cond_380
    const/16 v23, 0x0

    aget-object v0, v11, v23

    check-cast v0, Ljava/lang/CharSequence;

    .line 414
    :cond_386
    if-eqz v0, :cond_38e

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v5

    if-nez v5, :cond_390

    :cond_38e
    iget-object v0, v6, Lcom/android/systemui/recents/slim/SlimTasks$Item;->pkg:Ljava/lang/String;

    .line 415
    :cond_390
    iput-object v0, v6, Lcom/android/systemui/recents/slim/SlimTasks$Item;->label:Ljava/lang/CharSequence;

    .line 416
    iget-object v0, v3, Landroid/app/ActivityManager$RecentTaskInfo;->taskDescription:Landroid/app/ActivityManager$TaskDescription;

    if-eqz v0, :cond_39e

    iget-object v0, v3, Landroid/app/ActivityManager$RecentTaskInfo;->taskDescription:Landroid/app/ActivityManager$TaskDescription;

    invoke-virtual {v0}, Landroid/app/ActivityManager$TaskDescription;->getPrimaryColor()I

    move-result v0

    iput v0, v6, Lcom/android/systemui/recents/slim/SlimTasks$Item;->color:I

    .line 418
    :cond_39e
    aget-object v0, v11, v22

    check-cast v0, Landroid/graphics/drawable/Drawable;

    .line 419
    if-eqz v0, :cond_3a9

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getConstantState()Landroid/graphics/drawable/Drawable$ConstantState;

    move-result-object v3

    goto :goto_3ab

    :cond_3a9
    move-object/from16 v3, v21

    .line 420
    :goto_3ab
    if-eqz v3, :cond_3b5

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v3, v0}, Landroid/graphics/drawable/Drawable$ConstantState;->newDrawable(Landroid/content/res/Resources;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    :cond_3b5
    iput-object v0, v6, Lcom/android/systemui/recents/slim/SlimTasks$Item;->icon:Landroid/graphics/drawable/Drawable;

    .line 421
    iget-boolean v0, v6, Lcom/android/systemui/recents/slim/SlimTasks$Item;->media:Z

    if-eqz v0, :cond_3dc

    .line 423
    iget-object v0, v8, Lcom/android/systemui/recents/slim/SlimMedia;->track:Ljava/lang/String;

    if-eqz v0, :cond_3c3

    iget-object v0, v8, Lcom/android/systemui/recents/slim/SlimMedia;->track:Ljava/lang/String;

    iput-object v0, v6, Lcom/android/systemui/recents/slim/SlimTasks$Item;->label:Ljava/lang/CharSequence;

    .line 424
    :cond_3c3
    iget-object v0, v8, Lcom/android/systemui/recents/slim/SlimMedia;->art:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_3d4

    new-instance v0, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    iget-object v5, v8, Lcom/android/systemui/recents/slim/SlimMedia;->art:Landroid/graphics/Bitmap;

    invoke-direct {v0, v3, v5}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    iput-object v0, v6, Lcom/android/systemui/recents/slim/SlimTasks$Item;->icon:Landroid/graphics/drawable/Drawable;

    .line 425
    :cond_3d4
    iget v0, v8, Lcom/android/systemui/recents/slim/SlimMedia;->color:I

    if-eqz v0, :cond_3dc

    iget v0, v8, Lcom/android/systemui/recents/slim/SlimMedia;->color:I

    iput v0, v6, Lcom/android/systemui/recents/slim/SlimTasks$Item;->color:I

    .line 427
    :cond_3dc
    if-nez v20, :cond_3e3

    if-eqz v31, :cond_3e3

    move/from16 v3, v22

    goto :goto_3e4

    :cond_3e3
    const/4 v3, 0x0

    :goto_3e4
    iput-boolean v3, v6, Lcom/android/systemui/recents/slim/SlimTasks$Item;->top:Z

    .line 428
    iget-object v0, v2, Lcom/android/systemui/recents/slim/SlimTasks$Request;->states:Ljava/util/Map;

    iget-object v3, v6, Lcom/android/systemui/recents/slim/SlimTasks$Item;->identifier:Ljava/lang/String;

    invoke-interface {v0, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    .line 429
    if-nez v0, :cond_3f4

    const/4 v3, 0x0

    goto :goto_3f8

    :cond_3f4
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v3

    :goto_3f8
    iget-boolean v0, v6, Lcom/android/systemui/recents/slim/SlimTasks$Item;->top:Z

    .line 430
    iget-boolean v5, v6, Lcom/android/systemui/recents/slim/SlimTasks$Item;->top:Z

    if-eqz v5, :cond_400

    const/4 v5, 0x0

    goto :goto_402

    :cond_400
    aget v5, v27, v20

    :goto_402
    iget v10, v2, Lcom/android/systemui/recents/slim/SlimTasks$Request;->mode:I

    iget v11, v2, Lcom/android/systemui/recents/slim/SlimTasks$Request;->firstExpanded:I

    .line 429
    invoke-static {v3, v0, v5, v10, v11}, Lcom/android/systemui/recents/slim/SlimLogic;->systemState(IZIII)I

    move-result v0

    iput v0, v6, Lcom/android/systemui/recents/slim/SlimTasks$Item;->state:I

    .line 431
    invoke-interface {v4, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 432
    invoke-virtual {v9}, Ljava/lang/StringBuilder;->length()I

    move-result v0
    :try_end_413
    .catchall {:try_start_34c .. :try_end_413} :catchall_484

    const-string v3, ", "

    const-string v5, ""

    if-lez v0, :cond_41b

    move-object v0, v3

    goto :goto_41c

    :cond_41b
    move-object v0, v5

    :goto_41c
    :try_start_41c
    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v10, v6, Lcom/android/systemui/recents/slim/SlimTasks$Item;->persistentId:I

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v10, 0x20

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 433
    if-eqz v34, :cond_431

    move-object/from16 v14, v34

    goto :goto_433

    :cond_431
    iget-object v14, v6, Lcom/android/systemui/recents/slim/SlimTasks$Item;->pkg:Ljava/lang/String;

    :goto_433
    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v11, v6, Lcom/android/systemui/recents/slim/SlimTasks$Item;->top:Z

    if-eqz v11, :cond_43e

    const-string v11, " (top)"

    goto :goto_43f

    :cond_43e
    move-object v11, v5

    :goto_43f
    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 434
    iget-boolean v11, v6, Lcom/android/systemui/recents/slim/SlimTasks$Item;->favorite:Z

    if-eqz v11, :cond_44a

    const-string v11, " (favourite)"

    goto :goto_44b

    :cond_44a
    move-object v11, v5

    :goto_44b
    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v11, v6, Lcom/android/systemui/recents/slim/SlimTasks$Item;->media:Z

    if-eqz v11, :cond_456

    const-string v11, " (playing)"

    goto :goto_457

    :cond_456
    move-object v11, v5

    :goto_457
    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 435
    invoke-virtual/range {v35 .. v35}, Ljava/lang/StringBuilder;->length()I

    move-result v0
    :try_end_45e
    .catchall {:try_start_41c .. :try_end_45e} :catchall_484

    if-lez v0, :cond_461

    goto :goto_462

    :cond_461
    move-object v3, v5

    :goto_462
    move-object/from16 v5, v35

    :try_start_464
    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v3, v6, Lcom/android/systemui/recents/slim/SlimTasks$Item;->persistentId:I

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v3, v6, Lcom/android/systemui/recents/slim/SlimTasks$Item;->state:I

    iget v6, v2, Lcom/android/systemui/recents/slim/SlimTasks$Request;->mode:I

    iget v10, v2, Lcom/android/systemui/recents/slim/SlimTasks$Request;->firstExpanded:I

    .line 436
    invoke-static {v3, v6, v10}, Lcom/android/systemui/recents/slim/SlimLogic;->expandReason(III)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_47f
    .catchall {:try_start_464 .. :try_end_47f} :catchall_482

    .line 439
    move-object/from16 v10, v33

    goto :goto_4c6

    .line 437
    :catchall_482
    move-exception v0

    goto :goto_4ae

    :catchall_484
    move-exception v0

    :goto_485
    move-object/from16 v5, v35

    goto :goto_4ae

    :catchall_488
    move-exception v0

    move-object v5, v10

    goto :goto_4ae

    :catchall_48b
    move-exception v0

    goto :goto_490

    :catchall_48d
    move-exception v0

    move/from16 v32, v5

    :goto_490
    move-object v5, v10

    move-object/from16 v33, v11

    goto :goto_4ae

    :catchall_494
    move-exception v0

    move/from16 v32, v5

    move-object v5, v10

    move-object/from16 v33, v11

    goto :goto_4ac

    :catchall_49b
    move-exception v0

    move/from16 v32, v5

    move-object v5, v10

    move-object/from16 v33, v11

    goto :goto_4aa

    :catchall_4a2
    move-exception v0

    move/from16 v32, v5

    move-object v5, v10

    move-object/from16 v33, v11

    move/from16 v29, v12

    :goto_4aa
    move-object/from16 v30, v14

    :goto_4ac
    move/from16 v31, v15

    .line 438
    :goto_4ae
    aget-object v3, v30, v20

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v10, v33

    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v13, v3, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 367
    :goto_4c6
    add-int/lit8 v3, v19, 0x1

    move-object v11, v10

    move-object/from16 v6, v28

    move/from16 v12, v29

    move-object/from16 v14, v30

    move/from16 v15, v31

    move-object v10, v5

    move/from16 v5, v32

    goto/16 :goto_269

    .line 442
    :cond_4d6
    move/from16 v32, v5

    move-object/from16 v28, v6

    move-object v5, v10

    move/from16 v31, v15

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v0

    invoke-interface/range {v28 .. v28}, Ljava/util/List;->size()I

    move-result v1

    invoke-static {v9}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "cards ("

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, " of "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " tasks, user "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move/from16 v1, v32

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "): "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v13, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 443
    iget v0, v2, Lcom/android/systemui/recents/slim/SlimTasks$Request;->mode:I

    iget v1, v2, Lcom/android/systemui/recents/slim/SlimTasks$Request;->firstExpanded:I

    .line 444
    if-eqz v31, :cond_52e

    const/16 v23, 0x0

    aget v2, v25, v23

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    goto :goto_54b

    :cond_52e
    const/16 v23, 0x0

    aget v2, v25, v23

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "none (newest task "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " is not on screen)"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    :goto_54b
    invoke-static {v5}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "expand: mode "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, ", newest "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", top task "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "; "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " (a preview shows once its snapshot is there)"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 443
    invoke-static {v13, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 446
    return-object v24

    .line 289
    :cond_58a
    move-object/from16 v24, v3

    :goto_58c
    return-object v24

    .line 287
    :cond_58d
    move-object/from16 v24, v3

    :goto_58f
    return-object v24
.end method

.method private static declared-synchronized lookUp()V
    .registers 7

    const-class v0, Lcom/android/systemui/recents/slim/SlimTasks;

    monitor-enter v0

    .line 90
    :try_start_3
    sget-boolean v1, Lcom/android/systemui/recents/slim/SlimTasks;->sLooked:Z
    :try_end_5
    .catchall {:try_start_3 .. :try_end_5} :catchall_ce

    if-eqz v1, :cond_9

    monitor-exit v0

    return-void

    .line 91
    :cond_9
    const/4 v1, 0x1

    :try_start_a
    sput-boolean v1, Lcom/android/systemui/recents/slim/SlimTasks;->sLooked:Z
    :try_end_c
    .catchall {:try_start_a .. :try_end_c} :catchall_ce

    .line 93
    const/4 v1, 0x0

    :try_start_d
    const-class v2, Landroid/app/ActivityManager;

    const-string v3, "getCurrentUser"

    new-array v4, v1, [Ljava/lang/Class;

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    sput-object v2, Lcom/android/systemui/recents/slim/SlimTasks;->sCurrentUser:Ljava/lang/reflect/Method;
    :try_end_19
    .catchall {:try_start_d .. :try_end_19} :catchall_1a

    .line 96
    goto :goto_22

    .line 94
    :catchall_1a
    move-exception v2

    .line 95
    :try_start_1b
    const-string v3, "SlimRecents"

    const-string v4, "ActivityManager.getCurrentUser"

    invoke-static {v3, v4, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_22
    .catchall {:try_start_1b .. :try_end_22} :catchall_ce

    .line 98
    :goto_22
    :try_start_22
    const-string v2, "android.app.ActivityTaskManager"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    .line 99
    const-string v3, "getInstance"

    new-array v4, v1, [Ljava/lang/Class;

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    new-array v4, v1, [Ljava/lang/Object;

    const/4 v5, 0x0

    invoke-virtual {v3, v5, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    sput-object v3, Lcom/android/systemui/recents/slim/SlimTasks;->sAtm:Ljava/lang/Object;

    .line 100
    const-string v3, "getRecentTasks"

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    sget-object v5, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    sget-object v6, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v4, v5, v6}, [Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    sput-object v2, Lcom/android/systemui/recents/slim/SlimTasks;->sAtmGetRecent:Ljava/lang/reflect/Method;
    :try_end_4b
    .catchall {:try_start_22 .. :try_end_4b} :catchall_4c

    .line 103
    goto :goto_54

    .line 101
    :catchall_4c
    move-exception v2

    .line 102
    :try_start_4d
    const-string v3, "SlimRecents"

    const-string v4, "ActivityTaskManager.getRecentTasks"

    invoke-static {v3, v4, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_54
    .catchall {:try_start_4d .. :try_end_54} :catchall_ce

    .line 105
    :goto_54
    :try_start_54
    const-string v2, "android.app.TaskInfo"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    .line 106
    const-string v3, "userId"

    invoke-static {v2, v3}, Lcom/android/systemui/recents/slim/SlimTasks;->field(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    sput-object v3, Lcom/android/systemui/recents/slim/SlimTasks;->sUserId:Ljava/lang/reflect/Field;

    .line 107
    const-string v3, "displayId"

    invoke-static {v2, v3}, Lcom/android/systemui/recents/slim/SlimTasks;->field(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    sput-object v3, Lcom/android/systemui/recents/slim/SlimTasks;->sDisplayId:Ljava/lang/reflect/Field;

    .line 108
    const-string v3, "taskId"

    invoke-static {v2, v3}, Lcom/android/systemui/recents/slim/SlimTasks;->field(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    sput-object v3, Lcom/android/systemui/recents/slim/SlimTasks;->sTaskId:Ljava/lang/reflect/Field;

    .line 109
    const-string v3, "isVisible"

    invoke-static {v2, v3}, Lcom/android/systemui/recents/slim/SlimTasks;->field(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    sput-object v3, Lcom/android/systemui/recents/slim/SlimTasks;->sIsVisible:Ljava/lang/reflect/Field;

    .line 110
    const-string v3, "supportsMultiWindow"

    invoke-static {v2, v3}, Lcom/android/systemui/recents/slim/SlimTasks;->field(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    sput-object v3, Lcom/android/systemui/recents/slim/SlimTasks;->sSupportsMultiWindow:Ljava/lang/reflect/Field;

    .line 111
    const-string v3, "getWindowingMode"

    new-array v4, v1, [Ljava/lang/Class;

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    sput-object v3, Lcom/android/systemui/recents/slim/SlimTasks;->sWindowingMode:Ljava/lang/reflect/Method;

    .line 112
    const-string v3, "getActivityType"

    new-array v1, v1, [Ljava/lang/Class;

    invoke-virtual {v2, v3, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    sput-object v1, Lcom/android/systemui/recents/slim/SlimTasks;->sActivityType:Ljava/lang/reflect/Method;
    :try_end_96
    .catchall {:try_start_54 .. :try_end_96} :catchall_97

    .line 115
    goto :goto_9f

    .line 113
    :catchall_97
    move-exception v1

    .line 114
    :try_start_98
    const-string v2, "SlimRecents"

    const-string v3, "TaskInfo"

    invoke-static {v2, v3, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_9f
    .catchall {:try_start_98 .. :try_end_9f} :catchall_ce

    .line 117
    :goto_9f
    :try_start_9f
    const-string v1, "android.app.IActivityTaskManager"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 118
    const-string v2, "startActivityFromRecents"

    sget-object v3, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const-class v4, Landroid/os/Bundle;

    filled-new-array {v3, v4}, [Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    sput-object v2, Lcom/android/systemui/recents/slim/SlimTasks;->sStartFromRecents:Ljava/lang/reflect/Method;

    .line 119
    const-string v2, "removeTask"

    sget-object v3, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v3}, [Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    sput-object v1, Lcom/android/systemui/recents/slim/SlimTasks;->sRemoveTask:Ljava/lang/reflect/Method;
    :try_end_c3
    .catchall {:try_start_9f .. :try_end_c3} :catchall_c4

    .line 122
    goto :goto_cc

    .line 120
    :catchall_c4
    move-exception v1

    .line 121
    :try_start_c5
    const-string v2, "SlimRecents"

    const-string v3, "IActivityTaskManager"

    invoke-static {v2, v3, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_cc
    .catchall {:try_start_c5 .. :try_end_cc} :catchall_ce

    .line 123
    :goto_cc
    monitor-exit v0

    return-void

    .line 89
    :catchall_ce
    move-exception v1

    :try_start_cf
    monitor-exit v0
    :try_end_d0
    .catchall {:try_start_cf .. :try_end_d0} :catchall_ce

    throw v1
.end method

.method static onScreen(Landroid/app/ActivityManager;)Lcom/android/systemui/recents/slim/SlimTasks$Running;
    .registers 17

    .line 219
    const-string v1, "SlimRecents"

    invoke-static {}, Lcom/android/systemui/recents/slim/SlimTasks;->lookUp()V

    .line 220
    new-instance v2, Lcom/android/systemui/recents/slim/SlimTasks$Running;

    invoke-direct {v2}, Lcom/android/systemui/recents/slim/SlimTasks$Running;-><init>()V

    .line 222
    const/16 v0, 0xa

    move-object/from16 v3, p0

    :try_start_e
    invoke-virtual {v3, v0}, Landroid/app/ActivityManager;->getRunningTasks(I)Ljava/util/List;

    move-result-object v0

    .line 223
    if-eqz v0, :cond_134

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_1c

    goto/16 :goto_134

    .line 227
    :cond_1c
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    .line 228
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    .line 229
    nop

    .line 231
    const/4 v6, -0x1

    const/4 v7, 0x0

    :goto_28
    if-ge v7, v3, :cond_c6

    const/4 v8, 0x5

    if-lt v7, v8, :cond_2f

    if-gez v6, :cond_c6

    .line 232
    :cond_2f
    invoke-interface {v0, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Landroid/app/ActivityManager$RunningTaskInfo;

    .line 233
    sget-object v10, Lcom/android/systemui/recents/slim/SlimTasks;->sDisplayId:Ljava/lang/reflect/Field;

    invoke-static {v9, v10}, Lcom/android/systemui/recents/slim/SlimTasks;->intField(Ljava/lang/Object;Ljava/lang/reflect/Field;)I

    move-result v10

    .line 234
    sget-object v11, Lcom/android/systemui/recents/slim/SlimTasks;->sWindowingMode:Ljava/lang/reflect/Method;

    invoke-static {v9, v11}, Lcom/android/systemui/recents/slim/SlimTasks;->intCall(Ljava/lang/Object;Ljava/lang/reflect/Method;)I

    move-result v11

    .line 235
    invoke-static {v9}, Lcom/android/systemui/recents/slim/SlimTasks;->visible(Ljava/lang/Object;)I

    move-result v12

    .line 236
    if-gez v6, :cond_4f

    invoke-static {v10, v11, v12}, Lcom/android/systemui/recents/slim/SlimLogic;->isScreenTask(III)Z

    move-result v14

    if-eqz v14, :cond_4f

    const/4 v14, 0x1

    goto :goto_50

    :cond_4f
    const/4 v14, 0x0

    .line 237
    :goto_50
    if-lt v7, v8, :cond_55

    if-nez v14, :cond_55

    goto :goto_c2

    .line 238
    :cond_55
    sget-object v15, Lcom/android/systemui/recents/slim/SlimTasks;->sTaskId:Ljava/lang/reflect/Field;

    invoke-static {v9, v15}, Lcom/android/systemui/recents/slim/SlimTasks;->intField(Ljava/lang/Object;Ljava/lang/reflect/Field;)I

    move-result v15

    .line 239
    sget-object v5, Lcom/android/systemui/recents/slim/SlimTasks;->sActivityType:Ljava/lang/reflect/Method;

    invoke-static {v9, v5}, Lcom/android/systemui/recents/slim/SlimTasks;->intCall(Ljava/lang/Object;Ljava/lang/reflect/Method;)I

    move-result v5

    .line 240
    iget-object v13, v9, Landroid/app/ActivityManager$RunningTaskInfo;->baseActivity:Landroid/content/ComponentName;

    if-eqz v13, :cond_6c

    iget-object v9, v9, Landroid/app/ActivityManager$RunningTaskInfo;->baseActivity:Landroid/content/ComponentName;

    invoke-virtual {v9}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v9

    goto :goto_6d

    :cond_6c
    const/4 v9, 0x0

    .line 241
    :goto_6d
    if-ge v7, v8, :cond_b5

    .line 242
    if-lez v7, :cond_74

    const-string v8, ", "

    goto :goto_76

    :cond_74
    const-string v8, ""

    :goto_76
    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    const/16 v13, 0x20

    invoke-virtual {v8, v13}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v13, " (display "

    .line 243
    invoke-virtual {v8, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v10, ", mode "

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v10, ", type "

    .line 244
    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v10, ", visible "

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    const/16 v10, 0x29

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 246
    :cond_b5
    if-eqz v14, :cond_c2

    .line 247
    nop

    .line 248
    const/4 v6, 0x1

    iput-boolean v6, v2, Lcom/android/systemui/recents/slim/SlimTasks$Running;->known:Z

    .line 249
    iput v15, v2, Lcom/android/systemui/recents/slim/SlimTasks$Running;->id:I

    .line 250
    iput-object v9, v2, Lcom/android/systemui/recents/slim/SlimTasks$Running;->pkg:Ljava/lang/String;

    .line 251
    iput v5, v2, Lcom/android/systemui/recents/slim/SlimTasks$Running;->type:I

    move v6, v7

    .line 231
    :cond_c2
    :goto_c2
    add-int/lit8 v7, v7, 0x1

    goto/16 :goto_28

    .line 254
    :cond_c6
    if-gez v6, :cond_ed

    .line 255
    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "running tasks: none on screen of "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ": "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 256
    return-object v2

    .line 258
    :cond_ed
    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    iget v4, v2, Lcom/android/systemui/recents/slim/SlimTasks$Running;->id:I

    iget-object v5, v2, Lcom/android/systemui/recents/slim/SlimTasks$Running;->pkg:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "running tasks ("

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v7, "): "

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "; on screen: #"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " task "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 261
    goto :goto_140

    .line 224
    :cond_134
    :goto_134
    const-string v0, "running tasks: none"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_139
    .catchall {:try_start_e .. :try_end_139} :catchall_13a

    .line 225
    return-object v2

    .line 259
    :catchall_13a
    move-exception v0

    .line 260
    const-string v3, "getRunningTasks"

    invoke-static {v1, v3, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 262
    :goto_140
    return-object v2
.end method

.method private static packages(Ljava/util/List;)[Ljava/lang/String;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/app/ActivityManager$RecentTaskInfo;",
            ">;)[",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 500
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    new-array v1, v0, [Ljava/lang/String;

    .line 501
    const/4 v2, 0x0

    :goto_7
    if-ge v2, v0, :cond_3c

    .line 502
    invoke-interface {p0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/app/ActivityManager$RecentTaskInfo;

    .line 503
    if-eqz v3, :cond_39

    iget v4, v3, Landroid/app/ActivityManager$RecentTaskInfo;->persistentId:I

    if-gez v4, :cond_16

    goto :goto_39

    .line 504
    :cond_16
    iget-object v4, v3, Landroid/app/ActivityManager$RecentTaskInfo;->baseIntent:Landroid/content/Intent;

    const/4 v5, 0x0

    if-nez v4, :cond_1d

    move-object v4, v5

    goto :goto_23

    :cond_1d
    iget-object v4, v3, Landroid/app/ActivityManager$RecentTaskInfo;->baseIntent:Landroid/content/Intent;

    invoke-virtual {v4}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object v4

    .line 505
    :goto_23
    if-eqz v4, :cond_2a

    invoke-virtual {v4}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v5

    goto :goto_37

    :cond_2a
    if-eqz v3, :cond_37

    iget-object v4, v3, Landroid/app/ActivityManager$RecentTaskInfo;->baseIntent:Landroid/content/Intent;

    if-nez v4, :cond_31

    goto :goto_37

    .line 506
    :cond_31
    iget-object v3, v3, Landroid/app/ActivityManager$RecentTaskInfo;->baseIntent:Landroid/content/Intent;

    invoke-virtual {v3}, Landroid/content/Intent;->getPackage()Ljava/lang/String;

    move-result-object v5

    :cond_37
    :goto_37
    aput-object v5, v1, v2

    .line 501
    :cond_39
    :goto_39
    add-int/lit8 v2, v2, 0x1

    goto :goto_7

    .line 508
    :cond_3c
    return-object v1
.end method

.method static previous(Landroid/content/Context;Ljava/util/Set;I)Lcom/android/systemui/recents/slim/SlimTasks$Item;
    .registers 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;I)",
            "Lcom/android/systemui/recents/slim/SlimTasks$Item;"
        }
    .end annotation

    .line 454
    const-class v0, Landroid/app/ActivityManager;

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/ActivityManager;

    .line 455
    const/16 v0, 0xf

    invoke-static {v0}, Lcom/android/systemui/recents/slim/SlimLogic;->requestCount(I)I

    move-result v0

    invoke-static {p0, p2, v0}, Lcom/android/systemui/recents/slim/SlimTasks;->recent(Landroid/app/ActivityManager;II)Ljava/util/List;

    move-result-object p2

    .line 456
    const-string v0, "SlimRecents"

    const/4 v1, 0x0

    if-eqz p2, :cond_12e

    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_1f

    goto/16 :goto_12e

    .line 460
    :cond_1f
    invoke-static {p0}, Lcom/android/systemui/recents/slim/SlimTasks;->onScreen(Landroid/app/ActivityManager;)Lcom/android/systemui/recents/slim/SlimTasks$Running;

    move-result-object p0

    .line 461
    invoke-static {p2}, Lcom/android/systemui/recents/slim/SlimTasks;->packages(Ljava/util/List;)[Ljava/lang/String;

    move-result-object v2

    .line 462
    iget-boolean v3, p0, Lcom/android/systemui/recents/slim/SlimTasks$Running;->known:Z

    iget v4, p0, Lcom/android/systemui/recents/slim/SlimTasks$Running;->id:I

    iget-object v5, p0, Lcom/android/systemui/recents/slim/SlimTasks$Running;->pkg:Ljava/lang/String;

    iget v6, p0, Lcom/android/systemui/recents/slim/SlimTasks$Running;->type:I

    .line 463
    const/4 v9, 0x0

    invoke-interface {p2, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    if-eqz v7, :cond_3f

    invoke-interface {p2, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/app/ActivityManager$RecentTaskInfo;

    iget v7, v7, Landroid/app/ActivityManager$RecentTaskInfo;->persistentId:I

    goto :goto_40

    :cond_3f
    const/4 v7, -0x1

    :goto_40
    aget-object v8, v2, v9

    .line 462
    invoke-static/range {v3 .. v8}, Lcom/android/systemui/recents/slim/SlimLogic;->isTopTask(ZILjava/lang/String;IILjava/lang/String;)Z

    move-result v3

    .line 465
    new-instance v4, Ljava/util/HashSet;

    invoke-direct {v4}, Ljava/util/HashSet;-><init>()V

    .line 466
    move v5, v9

    :goto_4c
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v6

    if-ge v5, v6, :cond_6d

    .line 467
    aget-object v6, v2, v5

    if-eqz v6, :cond_6a

    invoke-interface {p2, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/app/ActivityManager$RecentTaskInfo;

    iget v6, v6, Landroid/app/ActivityManager$RecentTaskInfo;->persistentId:I

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_6a

    aput-object v1, v2, v5

    .line 466
    :cond_6a
    add-int/lit8 v5, v5, 0x1

    goto :goto_4c

    .line 471
    :cond_6d
    nop

    .line 472
    iget-boolean v4, p0, Lcom/android/systemui/recents/slim/SlimTasks$Running;->known:Z

    if-eqz v4, :cond_9a

    iget v4, p0, Lcom/android/systemui/recents/slim/SlimTasks$Running;->id:I

    if-ltz v4, :cond_9a

    .line 473
    move v4, v3

    move v5, v9

    :goto_78
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v6

    if-ge v5, v6, :cond_97

    .line 474
    invoke-interface {p2, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/app/ActivityManager$RecentTaskInfo;

    .line 475
    if-eqz v6, :cond_94

    iget v6, v6, Landroid/app/ActivityManager$RecentTaskInfo;->persistentId:I

    iget v7, p0, Lcom/android/systemui/recents/slim/SlimTasks$Running;->id:I

    if-ne v6, v7, :cond_94

    .line 476
    aput-object v1, v2, v5

    .line 477
    if-nez v5, :cond_92

    const/4 v3, 0x1

    goto :goto_93

    :cond_92
    move v3, v9

    .line 478
    :goto_93
    move v4, v9

    .line 473
    :cond_94
    add-int/lit8 v5, v5, 0x1

    goto :goto_78

    :cond_97
    move p0, v3

    move v3, v4

    goto :goto_9b

    .line 482
    :cond_9a
    move p0, v3

    :goto_9b
    invoke-static {v2, v3, p1}, Lcom/android/systemui/recents/slim/SlimLogic;->previousIndex([Ljava/lang/String;ZLjava/util/Set;)I

    move-result p1

    .line 483
    if-gez p1, :cond_d3

    .line 484
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p1

    aget-object p2, v2, v9

    .line 485
    if-eqz p0, :cond_ac

    const-string p0, " on screen)"

    goto :goto_ae

    :cond_ac
    const-string p0, ")"

    :goto_ae
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "previous app: none ("

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v2, " tasks, newest "

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 484
    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 486
    return-object v1

    .line 488
    :cond_d3
    invoke-interface {p2, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/app/ActivityManager$RecentTaskInfo;

    .line 489
    new-instance v1, Lcom/android/systemui/recents/slim/SlimTasks$Item;

    invoke-direct {v1}, Lcom/android/systemui/recents/slim/SlimTasks$Item;-><init>()V

    .line 490
    iget v3, p2, Landroid/app/ActivityManager$RecentTaskInfo;->persistentId:I

    iput v3, v1, Lcom/android/systemui/recents/slim/SlimTasks$Item;->persistentId:I

    .line 491
    invoke-static {p2}, Lcom/android/systemui/recents/slim/SlimTasks;->userOf(Landroid/app/ActivityManager$RecentTaskInfo;)I

    move-result v3

    iput v3, v1, Lcom/android/systemui/recents/slim/SlimTasks$Item;->userId:I

    .line 492
    aget-object p1, v2, p1

    iput-object p1, v1, Lcom/android/systemui/recents/slim/SlimTasks$Item;->pkg:Ljava/lang/String;

    .line 493
    invoke-static {p2}, Lcom/android/systemui/recents/slim/SlimTasks;->launchIntent(Landroid/app/ActivityManager$RecentTaskInfo;)Landroid/content/Intent;

    move-result-object p1

    iput-object p1, v1, Lcom/android/systemui/recents/slim/SlimTasks$Item;->intent:Landroid/content/Intent;

    .line 494
    iget p1, v1, Lcom/android/systemui/recents/slim/SlimTasks$Item;->persistentId:I

    iget-object p2, v1, Lcom/android/systemui/recents/slim/SlimTasks$Item;->pkg:Ljava/lang/String;

    aget-object v2, v2, v9

    .line 495
    if-eqz p0, :cond_fd

    const-string p0, " is on screen)"

    goto :goto_ff

    :cond_fd
    const-string p0, " is not on screen)"

    :goto_ff
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "previous app: task "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v3, " "

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " (newest "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 494
    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 496
    return-object v1

    .line 457
    :cond_12e
    :goto_12e
    const-string p0, "previous app: no recent tasks"

    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 458
    return-object v1
.end method

.method private static recent(Landroid/app/ActivityManager;II)Ljava/util/List;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/ActivityManager;",
            "II)",
            "Ljava/util/List<",
            "Landroid/app/ActivityManager$RecentTaskInfo;",
            ">;"
        }
    .end annotation

    .line 149
    if-gez p1, :cond_4

    const/4 p0, 0x0

    return-object p0

    .line 150
    :cond_4
    invoke-static {}, Lcom/android/systemui/recents/slim/SlimTasks;->lookUp()V

    .line 152
    const/4 v0, 0x2

    :try_start_8
    sget-object v1, Lcom/android/systemui/recents/slim/SlimTasks;->sAtmGetRecent:Ljava/lang/reflect/Method;

    sget-object v2, Lcom/android/systemui/recents/slim/SlimTasks;->sAtm:Ljava/lang/Object;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {v3, v4, p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v1, v2, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 153
    instance-of v1, p1, Ljava/util/List;

    if-eqz v1, :cond_27

    check-cast p1, Ljava/util/List;
    :try_end_26
    .catchall {:try_start_8 .. :try_end_26} :catchall_28

    return-object p1

    .line 156
    :cond_27
    goto :goto_30

    .line 154
    :catchall_28
    move-exception p1

    .line 155
    const-string v1, "SlimRecents"

    const-string v2, "ActivityTaskManager.getRecentTasks"

    invoke-static {v1, v2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 157
    :goto_30
    invoke-virtual {p0, p2, v0}, Landroid/app/ActivityManager;->getRecentTasks(II)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method static remove(ILjava/lang/String;I)Z
    .registers 5

    .line 528
    const/4 v0, 0x0

    const/4 v1, 0x0

    invoke-static {p0, p1, p2, v0, v1}, Lcom/android/systemui/recents/slim/SlimTasks;->remove(ILjava/lang/String;ILjava/util/function/IntPredicate;Z)Z

    move-result p0

    return p0
.end method

.method static remove(ILjava/lang/String;ILjava/util/function/IntPredicate;)Z
    .registers 5

    .line 533
    const/4 v0, 0x1

    invoke-static {p0, p1, p2, p3, v0}, Lcom/android/systemui/recents/slim/SlimTasks;->remove(ILjava/lang/String;ILjava/util/function/IntPredicate;Z)Z

    move-result p0

    return p0
.end method

.method private static remove(ILjava/lang/String;ILjava/util/function/IntPredicate;Z)Z
    .registers 12

    .line 539
    const-string v0, "removeTask "

    const-string v1, " ("

    const-string v2, "SlimRecents"

    const/4 v3, 0x0

    if-ltz p2, :cond_ca

    invoke-static {}, Lcom/android/systemui/recents/slim/SlimTasks;->currentUser()I

    move-result v4

    if-eq v4, p2, :cond_11

    goto/16 :goto_ca

    .line 540
    :cond_11
    invoke-static {}, Lcom/android/systemui/recents/slim/SlimTasks;->lookUp()V

    .line 542
    :try_start_14
    sget-object v4, Lcom/android/systemui/recents/slim/SlimTasks;->sRemoveTask:Ljava/lang/reflect/Method;

    invoke-static {}, Lcom/android/systemui/recents/slim/SlimTasks;->taskService()Ljava/lang/Object;

    move-result-object v5

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    filled-new-array {v6}, [Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v4, v5, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    .line 543
    sget-object v5, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v5, v4}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v4

    .line 544
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ") = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v2, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_52
    .catchall {:try_start_14 .. :try_end_52} :catchall_53

    .line 545
    return v4

    .line 546
    :catchall_53
    move-exception v4

    .line 547
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "IActivityTaskManager.removeTask "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "), using ActivityManagerWrapper"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v2, v5, v4}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 549
    if-eqz p3, :cond_87

    invoke-static {}, Lcom/android/systemui/recents/slim/SlimTasks;->currentUser()I

    move-result v4

    if-ne v4, p2, :cond_86

    invoke-interface {p3, p0}, Ljava/util/function/IntPredicate;->test(I)Z

    move-result p3

    if-nez p3, :cond_87

    :cond_86
    return v3

    .line 551
    :cond_87
    :try_start_87
    invoke-static {}, Lcom/android/systemui/recents/slim/SlimTasks;->currentUser()I

    move-result p3

    if-eq p3, p2, :cond_8e

    return v3

    .line 552
    :cond_8e
    invoke-static {p0}, Lcom/android/systemui/shared/system/ActivityManagerWrapper;->removeTask(I)V

    .line 553
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, ") through ActivityManagerWrapper"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_b3
    .catchall {:try_start_87 .. :try_end_b3} :catchall_b4

    .line 554
    return p4

    .line 555
    :catchall_b4
    move-exception p1

    .line 556
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 557
    return v3

    .line 539
    :cond_ca
    :goto_ca
    return v3
.end method

.method static start(Landroid/content/Context;Lcom/android/systemui/recents/slim/SlimTasks$Item;I)V
    .registers 4

    .line 592
    const/4 v0, 0x0

    invoke-static {p0, p1, p2, v0}, Lcom/android/systemui/recents/slim/SlimTasks;->start(Landroid/content/Context;Lcom/android/systemui/recents/slim/SlimTasks$Item;ILjava/util/function/BooleanSupplier;)V

    .line 593
    return-void
.end method

.method static start(Landroid/content/Context;Lcom/android/systemui/recents/slim/SlimTasks$Item;ILjava/util/function/BooleanSupplier;)V
    .registers 10

    .line 596
    const-string v0, "SlimRecents"

    invoke-static {p0}, Lcom/android/systemui/recents/slim/SlimTasks;->launchOptions(Landroid/content/Context;)Landroid/os/Bundle;

    move-result-object v1

    .line 597
    invoke-static {}, Lcom/android/systemui/recents/slim/SlimTasks;->lookUp()V

    .line 599
    if-ltz p2, :cond_be

    :try_start_b
    invoke-static {}, Lcom/android/systemui/recents/slim/SlimTasks;->currentUser()I

    move-result v2

    if-eq v2, p2, :cond_13

    goto/16 :goto_be

    .line 600
    :cond_13
    if-eqz p3, :cond_1c

    invoke-interface {p3}, Ljava/util/function/BooleanSupplier;->getAsBoolean()Z

    move-result v2

    if-nez v2, :cond_1c

    return-void

    .line 601
    :cond_1c
    sget-object v2, Lcom/android/systemui/recents/slim/SlimTasks;->sStartFromRecents:Ljava/lang/reflect/Method;

    invoke-static {}, Lcom/android/systemui/recents/slim/SlimTasks;->taskService()Ljava/lang/Object;

    move-result-object v3

    iget v4, p1, Lcom/android/systemui/recents/slim/SlimTasks$Item;->persistentId:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    filled-new-array {v4, v1}, [Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 602
    instance-of v3, v2, Ljava/lang/Integer;

    if-eqz v3, :cond_42

    move-object v3, v2

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-static {v3}, Lcom/android/systemui/recents/slim/SlimLogic;->startSucceeded(I)Z

    move-result v3

    if-eqz v3, :cond_42

    return-void

    .line 603
    :cond_42
    iget v3, p1, Lcom/android/systemui/recents/slim/SlimTasks$Item;->persistentId:I

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "startActivityFromRecents("

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ") = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_68
    .catchall {:try_start_b .. :try_end_68} :catchall_69

    .line 606
    goto :goto_82

    .line 604
    :catchall_69
    move-exception v2

    .line 605
    iget v3, p1, Lcom/android/systemui/recents/slim/SlimTasks$Item;->persistentId:I

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "startActivityFromRecents "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 608
    :goto_82
    :try_start_82
    new-instance v2, Landroid/content/Intent;

    iget-object v3, p1, Lcom/android/systemui/recents/slim/SlimTasks$Item;->intent:Landroid/content/Intent;

    invoke-direct {v2, v3}, Landroid/content/Intent;-><init>(Landroid/content/Intent;)V

    .line 609
    const/high16 v3, 0x10100000

    invoke-virtual {v2, v3}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 610
    invoke-static {}, Lcom/android/systemui/recents/slim/SlimTasks;->currentUser()I

    move-result v3

    if-eq v3, p2, :cond_95

    return-void

    .line 611
    :cond_95
    if-eqz p3, :cond_9e

    invoke-interface {p3}, Ljava/util/function/BooleanSupplier;->getAsBoolean()Z

    move-result p2

    if-nez p2, :cond_9e

    return-void

    .line 612
    :cond_9e
    iget p2, p1, Lcom/android/systemui/recents/slim/SlimTasks$Item;->userId:I

    invoke-static {p0, p2, v2, v1}, Lcom/android/systemui/recents/slim/SlimTasks;->startForUser(Landroid/content/Context;ILandroid/content/Intent;Landroid/os/Bundle;)V
    :try_end_a3
    .catchall {:try_start_82 .. :try_end_a3} :catchall_a4

    .line 615
    goto :goto_bd

    .line 613
    :catchall_a4
    move-exception p0

    .line 614
    iget-object p1, p1, Lcom/android/systemui/recents/slim/SlimTasks$Item;->pkg:Ljava/lang/String;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "could not start "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 616
    :goto_bd
    return-void

    .line 599
    :cond_be
    :goto_be
    return-void
.end method

.method static startForUser(Landroid/content/Context;ILandroid/content/Intent;Landroid/os/Bundle;)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/ReflectiveOperationException;
        }
    .end annotation

    .line 580
    if-ltz p1, :cond_2f

    .line 581
    invoke-static {}, Landroid/os/Process;->myUid()I

    move-result v0

    const v1, 0x186a0

    div-int/2addr v0, v1

    if-ne p1, v0, :cond_10

    .line 582
    invoke-virtual {p0, p2, p3}, Landroid/content/Context;->startActivity(Landroid/content/Intent;Landroid/os/Bundle;)V

    goto :goto_2e

    .line 584
    :cond_10
    mul-int/2addr p1, v1

    invoke-static {p1}, Landroid/os/UserHandle;->getUserHandleForUid(I)Landroid/os/UserHandle;

    move-result-object p1

    .line 585
    const-class v0, Landroid/content/Context;

    const-class v1, Landroid/content/Intent;

    const-class v2, Landroid/os/Bundle;

    const-class v3, Landroid/os/UserHandle;

    filled-new-array {v1, v2, v3}, [Ljava/lang/Class;

    move-result-object v1

    const-string v2, "startActivityAsUser"

    invoke-virtual {v0, v2, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    filled-new-array {p2, p3, p1}, [Ljava/lang/Object;

    move-result-object p1

    .line 586
    invoke-virtual {v0, p0, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 588
    :goto_2e
    return-void

    .line 580
    :cond_2f
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Unknown task user"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method static taskService()Ljava/lang/Object;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 135
    const-string v0, "android.app.ActivityTaskManager"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Class;

    const-string v3, "getService"

    invoke-virtual {v0, v3, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    const/4 v2, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {v0, v2, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method private static userOf(Landroid/app/ActivityManager$RecentTaskInfo;)I
    .registers 2

    .line 162
    :try_start_0
    sget-object v0, Lcom/android/systemui/recents/slim/SlimTasks;->sUserId:Ljava/lang/reflect/Field;

    invoke-virtual {v0, p0}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result p0
    :try_end_6
    .catchall {:try_start_0 .. :try_end_6} :catchall_7

    return p0

    .line 163
    :catchall_7
    move-exception p0

    .line 164
    const/4 p0, -0x1

    return p0
.end method

.method private static visible(Ljava/lang/Object;)I
    .registers 2

    .line 211
    :try_start_0
    sget-object v0, Lcom/android/systemui/recents/slim/SlimTasks;->sIsVisible:Ljava/lang/reflect/Field;

    invoke-virtual {v0, p0}, Ljava/lang/reflect/Field;->getBoolean(Ljava/lang/Object;)Z

    move-result p0
    :try_end_6
    .catchall {:try_start_0 .. :try_end_6} :catchall_7

    return p0

    .line 212
    :catchall_7
    move-exception p0

    .line 213
    const/4 p0, -0x1

    return p0
.end method
