.class public final Lcom/samsung/android/sm/battery/ui/setting/RestrictListFilter;
.super Ljava/lang/Object;
.source "RestrictListFilter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/samsung/android/sm/battery/ui/setting/RestrictListFilter$Prepared;
    }
.end annotation


# static fields
.field private static final FAS:Landroid/net/Uri;

.field private static final ROLES:[Ljava/lang/String;

.field private static final SOFT:J = 0x100008L

.field private static final TAG:Ljava/lang/String; = "RestrictListFilter"

.field private static final WAIT_MS:J = 0xfa0L

.field private static sReplay:Z

.field private static sWorker:Ljava/util/concurrent/ExecutorService;


# direct methods
.method static bridge synthetic -$$Nest$sfputsReplay(Z)V
    .registers 1

    sput-boolean p0, Lcom/samsung/android/sm/battery/ui/setting/RestrictListFilter;->sReplay:Z

    return-void
.end method

.method static constructor <clinit>()V
    .registers 7

    .line 54
    const-string v0, "content://com.sec.android.sdhms.fasprovider/ForcedAppStandby"

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/sm/battery/ui/setting/RestrictListFilter;->FAS:Landroid/net/Uri;

    .line 56
    const-string v5, "android.app.role.WALLET"

    const-string v6, "android.app.role.SYSTEM_GALLERY"

    const-string v1, "android.app.role.DIALER"

    const-string v2, "android.app.role.SMS"

    const-string v3, "android.app.role.HOME"

    const-string v4, "android.app.role.ASSISTANT"

    filled-new-array/range {v1 .. v6}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/sm/battery/ui/setting/RestrictListFilter;->ROLES:[Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 63
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static varargs call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;
    .registers 10

    .line 459
    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    .line 461
    :cond_4
    :try_start_4
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getMethods()[Ljava/lang/reflect/Method;

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x0

    :goto_e
    if-ge v3, v2, :cond_2c

    aget-object v4, v1, v3

    .line 462
    invoke-virtual {v4}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_29

    invoke-virtual {v4}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v5

    array-length v5, v5

    array-length v6, p2

    if-ne v5, v6, :cond_29

    invoke-virtual {v4, p0, p2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_28
    .catchall {:try_start_4 .. :try_end_28} :catchall_2d

    return-object p0

    .line 461
    :cond_29
    add-int/lit8 v3, v3, 0x1

    goto :goto_e

    .line 466
    :cond_2c
    goto :goto_33

    .line 464
    :catchall_2d
    move-exception p0

    .line 465
    const-string p2, "RestrictListFilter"

    invoke-static {p2, p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 467
    :goto_33
    return-object v0
.end method

.method public static canList(Lcom/samsung/android/sdhms/SemAppRestrictionManager;ILjava/lang/String;I)Z
    .registers 7

    .line 129
    const/4 v0, 0x0

    if-nez p2, :cond_4

    return v0

    .line 130
    :cond_4
    invoke-static {p0, p2, p3}, Lcom/samsung/android/sm/battery/ui/setting/RestrictListFilter;->isTracked(Lcom/samsung/android/sdhms/SemAppRestrictionManager;Ljava/lang/String;I)Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_1b

    invoke-virtual {p0, p1, p2, p3}, Lcom/samsung/android/sdhms/SemAppRestrictionManager;->canRestrictWithReason(ILjava/lang/String;I)J

    move-result-wide p0

    const-wide/32 p2, -0x100009

    and-long/2addr p0, p2

    const-wide/16 p2, 0x0

    cmp-long p0, p0, p2

    if-nez p0, :cond_1a

    move v0, v2

    :cond_1a
    return v0

    .line 132
    :cond_1b
    if-eqz p1, :cond_20

    if-eq p1, v2, :cond_20

    return v0

    .line 134
    :cond_20
    :try_start_20
    invoke-static {p0}, Lcom/samsung/android/sm/battery/ui/setting/RestrictListFilter;->context(Lcom/samsung/android/sdhms/SemAppRestrictionManager;)Landroid/content/Context;

    move-result-object p0

    .line 135
    if-eqz p0, :cond_37

    invoke-static {p0, p2, p3}, Lcom/samsung/android/sm/battery/ui/setting/RestrictListFilter;->isCandidate(Landroid/content/Context;Ljava/lang/String;I)Z

    move-result v1

    if-nez v1, :cond_2d

    goto :goto_37

    .line 136
    :cond_2d
    if-eq p1, v2, :cond_35

    invoke-static {p0, p2, p3}, Lcom/samsung/android/sm/battery/ui/setting/RestrictListFilter;->protection(Landroid/content/Context;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p0
    :try_end_33
    .catchall {:try_start_20 .. :try_end_33} :catchall_38

    if-nez p0, :cond_36

    :cond_35
    move v0, v2

    :cond_36
    return v0

    .line 135
    :cond_37
    :goto_37
    return v0

    .line 137
    :catchall_38
    move-exception p0

    .line 138
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "canList "

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "RestrictListFilter"

    invoke-static {p2, p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 139
    return v0
.end method

.method public static candidates(Landroid/content/Context;)Ljava/util/List;
    .registers 18
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 323
    move-object/from16 v0, p0

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 324
    invoke-static {}, Lcom/samsung/android/sm/battery/ui/setting/RestrictListFilter;->deviceIdle()Ljava/lang/Object;

    move-result-object v2

    .line 325
    const/4 v3, 0x0

    new-array v4, v3, [Ljava/lang/Object;

    const-string v5, "getUserPowerWhitelist"

    invoke-static {v2, v5, v4}, Lcom/samsung/android/sm/battery/ui/setting/RestrictListFilter;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [Ljava/lang/String;

    .line 326
    if-eqz v4, :cond_f5

    array-length v5, v4

    if-nez v5, :cond_1d

    goto/16 :goto_f5

    .line 327
    :cond_1d
    const-string v5, "getSystemPowerWhitelist"

    new-array v6, v3, [Ljava/lang/Object;

    invoke-static {v2, v5, v6}, Lcom/samsung/android/sm/battery/ui/setting/RestrictListFilter;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Ljava/lang/String;

    .line 328
    new-instance v5, Ljava/util/HashSet;

    if-nez v2, :cond_31

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    goto :goto_35

    :cond_31
    invoke-static {v2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    :goto_35
    invoke-direct {v5, v2}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    .line 329
    new-instance v2, Ljava/util/HashSet;

    invoke-static {v4}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v6

    invoke-direct {v2, v6}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    .line 330
    const-string v6, "android.app.role.SMS"

    invoke-static {v0, v6}, Lcom/samsung/android/sm/battery/ui/setting/RestrictListFilter;->roleHolders(Landroid/content/Context;Ljava/lang/String;)Ljava/util/List;

    move-result-object v6

    .line 331
    const-string v7, "android.app.role.DIALER"

    invoke-static {v0, v7}, Lcom/samsung/android/sm/battery/ui/setting/RestrictListFilter;->roleHolders(Landroid/content/Context;Ljava/lang/String;)Ljava/util/List;

    move-result-object v7

    invoke-interface {v6, v7}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 332
    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v7

    .line 335
    :try_start_54
    const-class v8, Landroid/os/UserManager;

    invoke-virtual {v0, v8}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/UserManager;

    .line 336
    const-class v8, Landroid/os/UserManager;

    const-string v9, "getUserHandles"

    sget-object v10, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    filled-new-array {v10}, [Ljava/lang/Class;

    move-result-object v10

    invoke-virtual {v8, v9, v10}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v8

    const/4 v9, 0x1

    invoke-static {v9}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v10

    filled-new-array {v10}, [Ljava/lang/Object;

    move-result-object v10

    invoke-virtual {v8, v0, v10}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v8, v0

    check-cast v8, Ljava/util/List;

    .line 337
    if-eqz v8, :cond_f2

    invoke-static {}, Landroid/os/Process;->myUserHandle()Landroid/os/UserHandle;

    move-result-object v0

    invoke-interface {v8, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0
    :try_end_84
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_54 .. :try_end_84} :catch_f3
    .catch Ljava/lang/RuntimeException; {:try_start_54 .. :try_end_84} :catch_f3

    if-nez v0, :cond_88

    goto/16 :goto_f2

    .line 340
    :cond_88
    nop

    .line 341
    array-length v10, v4

    move v11, v3

    :goto_8b
    if-ge v11, v10, :cond_f1

    aget-object v0, v4, v11

    .line 342
    invoke-virtual {v5, v0}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_ed

    invoke-interface {v6, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_9c

    goto :goto_ed

    .line 345
    :cond_9c
    :try_start_9c
    invoke-virtual {v7, v0, v3}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object v12
    :try_end_a0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_9c .. :try_end_a0} :catch_eb

    .line 348
    nop

    .line 349
    iget v13, v12, Landroid/content/pm/ApplicationInfo;->flags:I

    and-int/lit16 v13, v13, 0x81

    if-eqz v13, :cond_a8

    goto :goto_ed

    .line 350
    :cond_a8
    iget-boolean v13, v12, Landroid/content/pm/ApplicationInfo;->enabled:Z

    if-eqz v13, :cond_ed

    iget v13, v12, Landroid/content/pm/ApplicationInfo;->uid:I

    const v14, 0x186a0

    rem-int/2addr v13, v14

    const/16 v14, 0x2710

    if-ge v13, v14, :cond_b7

    goto :goto_ed

    .line 351
    :cond_b7
    nop

    .line 352
    iget v12, v12, Landroid/content/pm/ApplicationInfo;->uid:I

    invoke-virtual {v7, v12}, Landroid/content/pm/PackageManager;->getPackagesForUid(I)[Ljava/lang/String;

    move-result-object v12

    .line 353
    if-eqz v12, :cond_de

    array-length v13, v12

    move v14, v3

    move v15, v14

    :goto_c3
    if-ge v14, v13, :cond_df

    aget-object v3, v12, v14

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v16

    if-nez v16, :cond_da

    invoke-virtual {v2, v3}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v16

    if-nez v16, :cond_d9

    invoke-virtual {v5, v3}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_da

    :cond_d9
    move v15, v9

    :cond_da
    add-int/lit8 v14, v14, 0x1

    const/4 v3, 0x0

    goto :goto_c3

    :cond_de
    const/4 v15, 0x0

    .line 354
    :cond_df
    if-nez v15, :cond_ed

    invoke-static {v7, v8, v0}, Lcom/samsung/android/sm/battery/ui/setting/RestrictListFilter;->localOnly(Landroid/content/pm/PackageManager;Ljava/util/List;Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_ed

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_ed

    .line 346
    :catch_eb
    move-exception v0

    .line 347
    nop

    .line 341
    :cond_ed
    :goto_ed
    add-int/lit8 v11, v11, 0x1

    const/4 v3, 0x0

    goto :goto_8b

    .line 356
    :cond_f1
    return-object v1

    .line 337
    :cond_f2
    :goto_f2
    return-object v1

    .line 338
    :catch_f3
    move-exception v0

    .line 339
    return-object v1

    .line 326
    :cond_f5
    :goto_f5
    return-object v1
.end method

.method private static committed(Lcom/samsung/android/sm/battery/ui/setting/RestrictListFilter$Prepared;Lcom/samsung/android/sdhms/SemAppRestrictionManager;Ljava/lang/String;I)Z
    .registers 9

    .line 279
    const/4 v0, 0x1

    :try_start_1
    iget v1, p0, Lcom/samsung/android/sm/battery/ui/setting/RestrictListFilter$Prepared;->type:I

    invoke-virtual {p1, v1, p2, p3}, Lcom/samsung/android/sdhms/SemAppRestrictionManager;->getRestrictionInfo(ILjava/lang/String;I)Lcom/samsung/android/sdhms/SemAppRestrictionManager$RestrictionInfo;

    move-result-object v1

    .line 280
    if-eqz v1, :cond_50

    invoke-virtual {v1}, Lcom/samsung/android/sdhms/SemAppRestrictionManager$RestrictionInfo;->getState()I

    move-result v2

    if-ne v2, v0, :cond_10

    goto :goto_50

    .line 281
    :cond_10
    invoke-virtual {v1}, Lcom/samsung/android/sdhms/SemAppRestrictionManager$RestrictionInfo;->getState()I

    move-result v2

    const/4 v3, 0x2

    const/4 v4, 0x0

    if-ne v2, v3, :cond_19

    return v4

    .line 282
    :cond_19
    invoke-virtual {v1}, Lcom/samsung/android/sdhms/SemAppRestrictionManager$RestrictionInfo;->getState()I

    move-result v1

    if-eqz v1, :cond_20

    return v0

    .line 283
    :cond_20
    iget v1, p0, Lcom/samsung/android/sm/battery/ui/setting/RestrictListFilter$Prepared;->type:I

    rsub-int/lit8 v1, v1, 0x1

    invoke-virtual {p1, v1, p2, p3}, Lcom/samsung/android/sdhms/SemAppRestrictionManager;->getRestrictionInfo(ILjava/lang/String;I)Lcom/samsung/android/sdhms/SemAppRestrictionManager$RestrictionInfo;

    move-result-object v1

    .line 284
    if-eqz v1, :cond_4f

    invoke-virtual {v1}, Lcom/samsung/android/sdhms/SemAppRestrictionManager$RestrictionInfo;->getState()I

    move-result v1

    if-nez v1, :cond_4f

    invoke-static {p1, p2, p3}, Lcom/samsung/android/sm/battery/ui/setting/RestrictListFilter;->isTracked(Lcom/samsung/android/sdhms/SemAppRestrictionManager;Ljava/lang/String;I)Z

    move-result p1

    if-eqz p1, :cond_4f

    .line 285
    iget-object p0, p0, Lcom/samsung/android/sm/battery/ui/setting/RestrictListFilter$Prepared;->context:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    invoke-virtual {p0, p3}, Landroid/content/pm/PackageManager;->getPackagesForUid(I)[Ljava/lang/String;

    move-result-object p0

    .line 286
    if-eqz p0, :cond_4f

    invoke-static {p0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0, p2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_4f

    invoke-static {p2}, Lcom/samsung/android/sm/battery/ui/setting/RestrictListFilter;->restoreExemption(Ljava/lang/String;)V
    :try_end_4f
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_4f} :catch_51

    .line 288
    :cond_4f
    return v4

    .line 280
    :cond_50
    :goto_50
    return v0

    .line 289
    :catch_51
    move-exception p0

    .line 290
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "checking failed restriction for "

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "RestrictListFilter"

    invoke-static {p2, p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 291
    return v0
.end method

.method private static context(Lcom/samsung/android/sdhms/SemAppRestrictionManager;)Landroid/content/Context;
    .registers 5

    .line 435
    :try_start_0
    const-class v0, Lcom/samsung/android/sdhms/SemAppRestrictionManager;

    const-string v1, "mContext"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    .line 436
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 437
    invoke-virtual {v0, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 438
    instance-of v0, p0, Landroid/content/Context;

    if-eqz v0, :cond_17

    check-cast p0, Landroid/content/Context;
    :try_end_16
    .catchall {:try_start_0 .. :try_end_16} :catchall_18

    return-object p0

    .line 440
    :cond_17
    goto :goto_19

    .line 439
    :catchall_18
    move-exception p0

    .line 442
    :goto_19
    const/4 p0, 0x0

    :try_start_1a
    const-string v0, "android.app.ActivityThread"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v1, "currentApplication"

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Class;

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v1, v2, [Ljava/lang/Object;

    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/Context;
    :try_end_31
    .catchall {:try_start_1a .. :try_end_31} :catchall_32

    return-object v0

    .line 443
    :catchall_32
    move-exception v0

    .line 444
    return-object p0
.end method

.method private static deviceIdle()Ljava/lang/Object;
    .registers 6

    .line 450
    const-string v0, "deviceidle"

    const/4 v1, 0x0

    :try_start_3
    const-string v2, "android.os.ServiceManager"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    const-string v3, "getService"

    const-class v4, Ljava/lang/String;

    filled-new-array {v4}, [Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v2, v1, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/IBinder;

    .line 451
    const-string v3, "android.os.IDeviceIdleController$Stub"

    invoke-static {v3}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    const-string v4, "asInterface"

    const-class v5, Landroid/os/IBinder;

    filled-new-array {v5}, [Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v3, v1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_39
    .catchall {:try_start_3 .. :try_end_39} :catchall_3a

    return-object v0

    .line 452
    :catchall_3a
    move-exception v2

    .line 453
    const-string v3, "RestrictListFilter"

    invoke-static {v3, v0, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 454
    return-object v1
.end method

.method public static enter(Led/z;Landroid/content/Context;Ljava/util/List;IZLjava/lang/String;)Ljava/util/List;
    .registers 17

    .line 72
    const-string v1, "RestrictListFilter"

    if-eqz p4, :cond_80

    if-eqz p3, :cond_9

    const/4 v0, 0x1

    if-ne p3, v0, :cond_80

    :cond_9
    if-eqz p1, :cond_80

    if-eqz p2, :cond_80

    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_14

    goto :goto_80

    .line 73
    :cond_14
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    .line 74
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v2

    if-eq v2, v0, :cond_23

    invoke-static/range {p1 .. p4}, Lcom/samsung/android/sm/battery/ui/setting/RestrictListFilter;->prepare(Landroid/content/Context;Ljava/util/List;IZ)Ljava/util/List;

    move-result-object p0

    return-object p0

    .line 75
    :cond_23
    sget-boolean v2, Lcom/samsung/android/sm/battery/ui/setting/RestrictListFilter;->sReplay:Z

    if-eqz v2, :cond_28

    return-object p2

    .line 76
    :cond_28
    invoke-static {p2}, Lcom/samsung/android/sm/battery/ui/setting/RestrictListFilter;->hasAllowlisted(Ljava/util/List;)Z

    move-result v2

    if-nez v2, :cond_2f

    return-object p2

    .line 77
    :cond_2f
    new-instance v8, Landroid/os/Handler;

    invoke-direct {v8, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 78
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4, p2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 80
    :try_start_39
    invoke-static {}, Lcom/samsung/android/sm/battery/ui/setting/RestrictListFilter;->worker()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    new-instance v3, Lcom/samsung/android/sm/battery/ui/setting/RestrictListFilter$1;

    move-object v9, p0

    move-object v5, p1

    move v6, p3

    move v7, p4

    move-object/from16 v10, p5

    invoke-direct/range {v3 .. v10}, Lcom/samsung/android/sm/battery/ui/setting/RestrictListFilter$1;-><init>(Ljava/util/List;Landroid/content/Context;IZLandroid/os/Handler;Led/z;Ljava/lang/String;)V

    invoke-interface {v0, v3}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V
    :try_end_4b
    .catchall {:try_start_39 .. :try_end_4b} :catchall_78

    .line 108
    nop

    .line 109
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result p0

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "preparing "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " app(s) for type "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " in the background"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 110
    const/4 p0, 0x0

    return-object p0

    .line 105
    :catchall_78
    move-exception v0

    move-object p0, v0

    .line 106
    const-string p1, "background prepare, restricting without it"

    invoke-static {v1, p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 107
    return-object p2

    .line 72
    :cond_80
    :goto_80
    return-object p2
.end method

.method public static finish(Ljava/util/List;Lcom/samsung/android/sdhms/SemAppRestrictionManager;ZLjava/lang/String;)Ljava/util/List;
    .registers 9

    .line 263
    if-nez p2, :cond_51

    instance-of p2, p0, Lcom/samsung/android/sm/battery/ui/setting/RestrictListFilter$Prepared;

    if-eqz p2, :cond_51

    const-string p2, "added_from_user_manual"

    invoke-virtual {p2, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_f

    goto :goto_51

    .line 264
    :cond_f
    check-cast p0, Lcom/samsung/android/sm/battery/ui/setting/RestrictListFilter$Prepared;

    .line 265
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    .line 266
    invoke-virtual {p0}, Lcom/samsung/android/sm/battery/ui/setting/RestrictListFilter$Prepared;->iterator()Ljava/util/Iterator;

    move-result-object p3

    :goto_1a
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_50

    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    .line 267
    instance-of v1, v0, Lkc/d;

    if-eqz v1, :cond_4c

    .line 268
    move-object v1, v0

    check-cast v1, Lkc/d;

    .line 269
    iget-object v2, p0, Lcom/samsung/android/sm/battery/ui/setting/RestrictListFilter$Prepared;->converted:Ljava/util/HashMap;

    iget-object v3, v1, Lkc/d;->a:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    .line 270
    if-eqz v2, :cond_4c

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v3

    iget v4, v1, Lkc/d;->c:I

    if-ne v3, v4, :cond_4c

    iget-object v1, v1, Lkc/d;->a:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-static {p0, p1, v1, v2}, Lcom/samsung/android/sm/battery/ui/setting/RestrictListFilter;->committed(Lcom/samsung/android/sm/battery/ui/setting/RestrictListFilter$Prepared;Lcom/samsung/android/sdhms/SemAppRestrictionManager;Ljava/lang/String;I)Z

    move-result v1

    if-nez v1, :cond_4c

    goto :goto_1a

    .line 272
    :cond_4c
    invoke-virtual {p2, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 273
    goto :goto_1a

    .line 274
    :cond_50
    return-object p2

    .line 263
    :cond_51
    :goto_51
    return-object p0
.end method

.method public static getAllList(Lcom/samsung/android/sdhms/SemAppRestrictionManager;)Ljava/util/List;
    .registers 10

    .line 145
    const-string v0, "RestrictListFilter"

    invoke-virtual {p0}, Lcom/samsung/android/sdhms/SemAppRestrictionManager;->getAllList()Ljava/util/List;

    move-result-object v1

    .line 146
    const/4 v2, 0x0

    if-nez v1, :cond_a

    return-object v2

    .line 148
    :cond_a
    :try_start_a
    invoke-static {p0}, Lcom/samsung/android/sm/battery/ui/setting/RestrictListFilter;->context(Lcom/samsung/android/sdhms/SemAppRestrictionManager;)Landroid/content/Context;

    move-result-object p0

    .line 149
    if-nez p0, :cond_11

    return-object v1

    .line 150
    :cond_11
    new-instance v3, Ljava/util/HashSet;

    invoke-direct {v3}, Ljava/util/HashSet;-><init>()V

    .line 151
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_1a
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_2e

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/samsung/android/sdhms/SemAppRestrictionManager$AppRestrictionInfo;

    invoke-virtual {v5}, Lcom/samsung/android/sdhms/SemAppRestrictionManager$AppRestrictionInfo;->getPackageName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    goto :goto_1a

    .line 152
    :cond_2e
    nop

    .line 153
    invoke-static {p0}, Lcom/samsung/android/sm/battery/ui/setting/RestrictListFilter;->candidates(Landroid/content/Context;)Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_37
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_85

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 154
    invoke-virtual {v3, v5}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_4a

    goto :goto_37

    .line 155
    :cond_4a
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v6

    const/4 v7, 0x0

    invoke-virtual {v6, v5, v7}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object v6

    iget v6, v6, Landroid/content/pm/ApplicationInfo;->uid:I

    .line 156
    if-nez v2, :cond_5c

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 157
    :cond_5c
    new-instance v7, Lcom/samsung/android/sdhms/SemAppRestrictionManager$AppRestrictionInfo;

    invoke-direct {v7, v5, v6}, Lcom/samsung/android/sdhms/SemAppRestrictionManager$AppRestrictionInfo;-><init>(Ljava/lang/String;I)V

    invoke-virtual {v2, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 158
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "offering allowlisted app "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v7, "/"

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_84
    .catchall {:try_start_a .. :try_end_84} :catchall_8a

    .line 159
    goto :goto_37

    .line 160
    :cond_85
    if-nez v2, :cond_88

    goto :goto_89

    :cond_88
    move-object v1, v2

    :goto_89
    return-object v1

    .line 161
    :catchall_8a
    move-exception p0

    .line 162
    const-string v2, "getAllList"

    invoke-static {v0, v2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 163
    return-object v1
.end method

.method private static hasAllowlisted(Ljava/util/List;)Z
    .registers 5

    .line 120
    invoke-static {}, Lcom/samsung/android/sm/battery/ui/setting/RestrictListFilter;->deviceIdle()Ljava/lang/Object;

    move-result-object v0

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Object;

    const-string v3, "getUserPowerWhitelist"

    invoke-static {v0, v3, v2}, Lcom/samsung/android/sm/battery/ui/setting/RestrictListFilter;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    .line 121
    if-eqz v0, :cond_3d

    array-length v2, v0

    if-nez v2, :cond_15

    goto :goto_3d

    .line 122
    :cond_15
    new-instance v2, Ljava/util/HashSet;

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-direct {v2, v0}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    .line 123
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_22
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3c

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    instance-of v3, v0, Lkc/d;

    if-eqz v3, :cond_22

    check-cast v0, Lkc/d;

    iget-object v0, v0, Lkc/d;->a:Ljava/lang/String;

    invoke-virtual {v2, v0}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_22

    const/4 p0, 0x1

    return p0

    .line 124
    :cond_3c
    return v1

    .line 121
    :cond_3d
    :goto_3d
    return v1
.end method

.method public static isCandidate(Landroid/content/Context;Ljava/lang/String;I)Z
    .registers 7

    .line 317
    const v0, 0x186a0

    div-int v1, p2, v0

    invoke-static {}, Landroid/os/Process;->myUid()I

    move-result v2

    div-int/2addr v2, v0

    const/4 v3, 0x0

    if-ne v1, v2, :cond_3e

    rem-int v0, p2, v0

    const/16 v1, 0x2710

    if-ge v0, v1, :cond_14

    goto :goto_3e

    .line 318
    :cond_14
    invoke-static {p0}, Lcom/samsung/android/sm/battery/ui/setting/RestrictListFilter;->candidates(Landroid/content/Context;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3c

    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {v0, p2}, Landroid/content/pm/PackageManager;->getPackagesForUid(I)[Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_3c

    .line 319
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    invoke-virtual {p0, p2}, Landroid/content/pm/PackageManager;->getPackagesForUid(I)[Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3c

    const/4 v3, 0x1

    goto :goto_3d

    :cond_3c
    nop

    .line 318
    :goto_3d
    return v3

    .line 317
    :cond_3e
    :goto_3e
    return v3
.end method

.method public static isTracked(Lcom/samsung/android/sdhms/SemAppRestrictionManager;Ljava/lang/String;I)Z
    .registers 4

    .line 309
    const/4 v0, 0x1

    :try_start_1
    invoke-virtual {p0, v0, p1, p2}, Lcom/samsung/android/sdhms/SemAppRestrictionManager;->canRestrict(ILjava/lang/String;I)Z

    move-result p0
    :try_end_5
    .catchall {:try_start_1 .. :try_end_5} :catchall_6

    return p0

    .line 310
    :catchall_6
    move-exception p0

    .line 311
    const/4 p0, 0x0

    return p0
.end method

.method private static localOnly(Landroid/content/pm/PackageManager;Ljava/util/List;Ljava/lang/String;)Z
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/pm/PackageManager;",
            "Ljava/util/List<",
            "*>;",
            "Ljava/lang/String;",
            ")Z"
        }
    .end annotation

    .line 364
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_4
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_4e

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    .line 365
    invoke-static {}, Landroid/os/Process;->myUserHandle()Landroid/os/UserHandle;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/os/UserHandle;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_19

    goto :goto_4

    .line 366
    :cond_19
    instance-of v1, v0, Landroid/os/UserHandle;

    const/4 v2, 0x0

    if-nez v1, :cond_1f

    return v2

    .line 368
    :cond_1f
    :try_start_1f
    const-class v1, Landroid/content/pm/PackageManager;

    const-string v3, "getApplicationInfoAsUser"

    const-class v4, Ljava/lang/String;

    sget-object v5, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const-class v6, Landroid/os/UserHandle;

    filled-new-array {v4, v5, v6}, [Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v1, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 369
    const v3, 0xc0200

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {p2, v3, v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v1, p0, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_3f
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_1f .. :try_end_3f} :catch_42
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_1f .. :try_end_3f} :catch_40
    .catch Ljava/lang/RuntimeException; {:try_start_1f .. :try_end_3f} :catch_40

    .line 370
    return v2

    .line 373
    :catch_40
    move-exception p0

    .line 374
    return v2

    .line 371
    :catch_42
    move-exception v0

    .line 372
    invoke-virtual {v0}, Ljava/lang/reflect/InvocationTargetException;->getCause()Ljava/lang/Throwable;

    move-result-object v0

    instance-of v0, v0, Landroid/content/pm/PackageManager$NameNotFoundException;

    if-nez v0, :cond_4c

    return v2

    .line 375
    :cond_4c
    nop

    .line 376
    goto :goto_4

    .line 377
    :cond_4e
    const/4 p0, 0x1

    return p0
.end method

.method public static prepare(Landroid/content/Context;Ljava/util/List;IZ)Ljava/util/List;
    .registers 16

    .line 173
    const-string v0, "RestrictListFilter"

    if-eqz p3, :cond_212

    if-eqz p2, :cond_9

    const/4 p3, 0x1

    if-ne p2, p3, :cond_212

    :cond_9
    if-eqz p0, :cond_212

    if-eqz p1, :cond_212

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p3

    if-eqz p3, :cond_15

    goto/16 :goto_212

    .line 175
    :cond_15
    :try_start_15
    new-instance p3, Lcom/samsung/android/sdhms/SemAppRestrictionManager;

    invoke-direct {p3, p0}, Lcom/samsung/android/sdhms/SemAppRestrictionManager;-><init>(Landroid/content/Context;)V

    .line 176
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 177
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 178
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_28
    :goto_28
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_12c

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    .line 179
    instance-of v5, v4, Lkc/d;

    if-nez v5, :cond_37

    goto :goto_28

    .line 180
    :cond_37
    move-object v5, v4

    check-cast v5, Lkc/d;
    :try_end_3a
    .catchall {:try_start_15 .. :try_end_3a} :catchall_20b

    .line 182
    :try_start_3a
    iget-object v6, v5, Lkc/d;->a:Ljava/lang/String;

    if-eqz v6, :cond_28

    iget-object v6, v5, Lkc/d;->a:Ljava/lang/String;

    iget v7, v5, Lkc/d;->c:I

    invoke-static {p3, v6, v7}, Lcom/samsung/android/sm/battery/ui/setting/RestrictListFilter;->isTracked(Lcom/samsung/android/sdhms/SemAppRestrictionManager;Ljava/lang/String;I)Z

    move-result v6

    if-nez v6, :cond_28

    iget-object v6, v5, Lkc/d;->a:Ljava/lang/String;

    iget v7, v5, Lkc/d;->c:I

    invoke-static {p0, v6, v7}, Lcom/samsung/android/sm/battery/ui/setting/RestrictListFilter;->isCandidate(Landroid/content/Context;Ljava/lang/String;I)Z

    move-result v6

    if-nez v6, :cond_53

    goto :goto_28

    .line 183
    :cond_53
    if-nez p2, :cond_5e

    iget-object v6, v5, Lkc/d;->a:Ljava/lang/String;

    iget v7, v5, Lkc/d;->c:I

    invoke-static {p0, v6, v7}, Lcom/samsung/android/sm/battery/ui/setting/RestrictListFilter;->protection(Landroid/content/Context;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v6

    goto :goto_5f

    :cond_5e
    const/4 v6, 0x0

    .line 184
    :goto_5f
    if-eqz v6, :cond_87

    .line 185
    iget-object v7, v5, Lkc/d;->a:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "not deep sleeping "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, ": "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v0, v6}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 186
    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 187
    goto :goto_28

    .line 189
    :cond_87
    invoke-static {}, Lcom/samsung/android/sm/battery/ui/setting/RestrictListFilter;->deviceIdle()Ljava/lang/Object;

    move-result-object v6

    .line 190
    const-string v7, "removePowerSaveWhitelistApp"

    iget-object v8, v5, Lkc/d;->a:Ljava/lang/String;

    filled-new-array {v8}, [Ljava/lang/Object;

    move-result-object v8

    invoke-static {v6, v7, v8}, Lcom/samsung/android/sm/battery/ui/setting/RestrictListFilter;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 191
    const-string v7, "isPowerSaveWhitelistApp"

    iget-object v8, v5, Lkc/d;->a:Ljava/lang/String;

    filled-new-array {v8}, [Ljava/lang/Object;

    move-result-object v8

    invoke-static {v6, v7, v8}, Lcom/samsung/android/sm/battery/ui/setting/RestrictListFilter;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    .line 192
    sget-object v7, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {v7, v6}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_ce

    .line 193
    iget-object v7, v5, Lkc/d;->a:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "removal unconfirmed for "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v0, v7}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 194
    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 195
    if-nez v6, :cond_cc

    iget-object v6, v5, Lkc/d;->a:Ljava/lang/String;

    invoke-static {v6}, Lcom/samsung/android/sm/battery/ui/setting/RestrictListFilter;->restoreExemption(Ljava/lang/String;)V

    .line 196
    :cond_cc
    goto/16 :goto_28

    .line 199
    :cond_ce
    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_d1
    .catch Ljava/lang/RuntimeException; {:try_start_3a .. :try_end_d1} :catch_10e
    .catchall {:try_start_3a .. :try_end_d1} :catchall_20b

    .line 204
    nop

    .line 206
    :try_start_d2
    new-instance v4, Landroid/content/ContentValues;

    invoke-direct {v4}, Landroid/content/ContentValues;-><init>()V

    .line 207
    const-string v6, "package_name"

    iget-object v7, v5, Lkc/d;->a:Ljava/lang/String;

    invoke-virtual {v4, v6, v7}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 208
    const-string v6, "uid"

    iget v7, v5, Lkc/d;->c:I

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v4, v6, v7}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 209
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v6

    sget-object v7, Lcom/samsung/android/sm/battery/ui/setting/RestrictListFilter;->FAS:Landroid/net/Uri;

    invoke-virtual {v6, v7, v4}, Landroid/content/ContentResolver;->insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;
    :try_end_f2
    .catchall {:try_start_d2 .. :try_end_f2} :catchall_f3

    .line 212
    goto :goto_10c

    .line 210
    :catchall_f3
    move-exception v4

    .line 211
    :try_start_f4
    iget-object v5, v5, Lkc/d;->a:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "FAS insert "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v5, v4}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 213
    :goto_10c
    goto/16 :goto_28

    .line 200
    :catch_10e
    move-exception v6

    .line 201
    iget-object v5, v5, Lkc/d;->a:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "candidate lookup "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v5, v6}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 202
    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 203
    goto/16 :goto_28

    .line 214
    :cond_12c
    new-instance v3, Lcom/samsung/android/sm/battery/ui/setting/RestrictListFilter$Prepared;

    invoke-direct {v3, p0, p2, p1}, Lcom/samsung/android/sm/battery/ui/setting/RestrictListFilter$Prepared;-><init>(Landroid/content/Context;ILjava/util/List;)V

    .line 215
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    const-wide/16 v6, 0xfa0

    add-long/2addr v4, v6

    .line 216
    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_13c
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1f8

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lkc/d;
    :try_end_148
    .catchall {:try_start_f4 .. :try_end_148} :catchall_20b

    .line 218
    :goto_148
    :try_start_148
    iget-object v6, v1, Lkc/d;->a:Ljava/lang/String;

    iget v7, v1, Lkc/d;->c:I

    invoke-static {p3, v6, v7}, Lcom/samsung/android/sm/battery/ui/setting/RestrictListFilter;->isTracked(Lcom/samsung/android/sdhms/SemAppRestrictionManager;Ljava/lang/String;I)Z

    move-result v6

    if-nez v6, :cond_160

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v6

    cmp-long v6, v6, v4

    if-gez v6, :cond_160

    const-wide/16 v6, 0x64

    invoke-static {v6, v7}, Landroid/os/SystemClock;->sleep(J)V

    goto :goto_148

    .line 219
    :cond_160
    iget-object v6, v1, Lkc/d;->a:Ljava/lang/String;

    iget v7, v1, Lkc/d;->c:I

    invoke-static {p3, v6, v7}, Lcom/samsung/android/sm/battery/ui/setting/RestrictListFilter;->isTracked(Lcom/samsung/android/sdhms/SemAppRestrictionManager;Ljava/lang/String;I)Z

    move-result v6

    if-eqz v6, :cond_1bc

    .line 220
    const-wide/16 v6, 0x0

    if-nez p2, :cond_17c

    iget-object v8, v1, Lkc/d;->a:Ljava/lang/String;

    iget v9, v1, Lkc/d;->c:I

    const/4 v10, 0x0

    invoke-virtual {p3, v10, v8, v9}, Lcom/samsung/android/sdhms/SemAppRestrictionManager;->canRestrictWithReason(ILjava/lang/String;I)J

    move-result-wide v8

    const-wide/32 v10, -0x100009

    and-long/2addr v8, v10

    goto :goto_17d

    :cond_17c
    move-wide v8, v6

    .line 221
    :goto_17d
    cmp-long v6, v8, v6

    if-nez v6, :cond_18f

    .line 222
    iget-object v6, v3, Lcom/samsung/android/sm/battery/ui/setting/RestrictListFilter$Prepared;->converted:Ljava/util/HashMap;

    iget-object v7, v1, Lkc/d;->a:Ljava/lang/String;

    iget v8, v1, Lkc/d;->c:I

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {v6, v7, v8}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 223
    goto :goto_13c

    .line 225
    :cond_18f
    iget-object v6, v1, Lkc/d;->a:Ljava/lang/String;

    invoke-static {v8, v9}, Ljava/lang/Long;->toHexString(J)Ljava/lang/String;

    move-result-object v7

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "MARs protects "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v8, " (0x"

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, ")"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v0, v6}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 226
    goto :goto_1d4

    .line 227
    :cond_1bc
    iget-object v6, v1, Lkc/d;->a:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "MARs timeout for "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v0, v6}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1d4
    .catch Ljava/lang/RuntimeException; {:try_start_148 .. :try_end_1d4} :catch_1d5
    .catchall {:try_start_148 .. :try_end_1d4} :catchall_20b

    .line 231
    :goto_1d4
    goto :goto_1ee

    .line 229
    :catch_1d5
    move-exception v6

    .line 230
    :try_start_1d6
    iget-object v7, v1, Lkc/d;->a:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "MARs check "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v0, v7, v6}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 232
    :goto_1ee
    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 233
    iget-object v1, v1, Lkc/d;->a:Ljava/lang/String;

    invoke-static {v1}, Lcom/samsung/android/sm/battery/ui/setting/RestrictListFilter;->restoreExemption(Ljava/lang/String;)V

    .line 234
    goto/16 :goto_13c

    .line 235
    :cond_1f8
    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_207

    iget-object p0, v3, Lcom/samsung/android/sm/battery/ui/setting/RestrictListFilter$Prepared;->converted:Ljava/util/HashMap;

    invoke-virtual {p0}, Ljava/util/HashMap;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_207

    return-object p1

    .line 236
    :cond_207
    invoke-virtual {v3, v2}, Lcom/samsung/android/sm/battery/ui/setting/RestrictListFilter$Prepared;->removeAll(Ljava/util/Collection;)Z
    :try_end_20a
    .catchall {:try_start_1d6 .. :try_end_20a} :catchall_20b

    .line 237
    return-object v3

    .line 238
    :catchall_20b
    move-exception p0

    .line 239
    const-string p2, "prepare"

    invoke-static {v0, p2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 240
    return-object p1

    .line 173
    :cond_212
    :goto_212
    return-object p1
.end method

.method public static protection(Landroid/content/Context;Ljava/lang/String;I)Ljava/lang/String;
    .registers 14

    .line 382
    const v1, 0x186a0

    rem-int v0, p2, v1

    const/16 v2, 0x3e8

    if-ne v0, v2, :cond_c

    const-string p0, "system uid"

    return-object p0

    .line 384
    :cond_c
    const/4 v2, 0x0

    :try_start_d
    const-class v0, Landroid/app/admin/DevicePolicyManager;

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/admin/DevicePolicyManager;

    .line 385
    if-nez v0, :cond_19

    move-object v0, v2

    goto :goto_1d

    :cond_19
    invoke-virtual {v0}, Landroid/app/admin/DevicePolicyManager;->getActiveAdmins()Ljava/util/List;

    move-result-object v0

    .line 386
    :goto_1d
    if-eqz v0, :cond_3c

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_23
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3c

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/content/ComponentName;

    invoke-virtual {v3}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_23

    const-string p0, "device admin"
    :try_end_3b
    .catchall {:try_start_d .. :try_end_3b} :catchall_3d

    return-object p0

    .line 388
    :cond_3c
    goto :goto_3e

    .line 387
    :catchall_3d
    move-exception v0

    .line 389
    :goto_3e
    sget-object v0, Lcom/samsung/android/sm/battery/ui/setting/RestrictListFilter;->ROLES:[Ljava/lang/String;

    array-length v3, v0

    const/4 v4, 0x0

    move v5, v4

    :goto_43
    if-ge v5, v3, :cond_55

    aget-object v6, v0, v5

    invoke-static {p0, v6}, Lcom/samsung/android/sm/battery/ui/setting/RestrictListFilter;->roleHolders(Landroid/content/Context;Ljava/lang/String;)Ljava/util/List;

    move-result-object v7

    invoke-interface {v7, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_52

    return-object v6

    :cond_52
    add-int/lit8 v5, v5, 0x1

    goto :goto_43

    .line 391
    :cond_55
    :try_start_55
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v3, "default_input_method"

    invoke-static {v0, v3}, Landroid/provider/Settings$Secure;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 392
    if-nez v0, :cond_63

    move-object v0, v2

    goto :goto_67

    :cond_63
    invoke-static {v0}, Landroid/content/ComponentName;->unflattenFromString(Ljava/lang/String;)Landroid/content/ComponentName;

    move-result-object v0

    .line 393
    :goto_67
    if-eqz v0, :cond_76

    invoke-virtual {v0}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_76

    const-string p0, "keyboard"
    :try_end_75
    .catchall {:try_start_55 .. :try_end_75} :catchall_77

    return-object p0

    .line 395
    :cond_76
    goto :goto_78

    .line 394
    :catchall_77
    move-exception v0

    .line 397
    :goto_78
    :try_start_78
    invoke-static {p0}, Landroid/app/WallpaperManager;->getInstance(Landroid/content/Context;)Landroid/app/WallpaperManager;

    move-result-object v0

    .line 398
    const/4 v3, 0x2

    const/4 v5, 0x1

    filled-new-array {v5, v3}, [I

    move-result-object v5

    move v6, v4

    :goto_83
    if-ge v6, v3, :cond_9d

    aget v7, v5, v6

    .line 399
    invoke-virtual {v0, v7}, Landroid/app/WallpaperManager;->getWallpaperInfo(I)Landroid/app/WallpaperInfo;

    move-result-object v7

    .line 400
    if-eqz v7, :cond_9a

    invoke-virtual {v7}, Landroid/app/WallpaperInfo;->getPackageName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {p1, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_9a

    const-string p0, "wallpaper"
    :try_end_99
    .catchall {:try_start_78 .. :try_end_99} :catchall_9e

    return-object p0

    .line 398
    :cond_9a
    add-int/lit8 v6, v6, 0x1

    goto :goto_83

    .line 403
    :cond_9d
    goto :goto_9f

    .line 402
    :catchall_9e
    move-exception v0

    .line 405
    :goto_9f
    :try_start_9f
    const-class v0, Landroid/content/pm/PackageManager;

    const-string v3, "isPackageStateProtected"

    const-class v5, Ljava/lang/String;

    sget-object v6, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v5, v6}, [Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {v0, v3, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 406
    sget-object v3, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v5

    div-int/2addr p2, v1

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    filled-new-array {p1, p2}, [Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {v0, v5, p2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {v3, p2}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_cb

    const-string p0, "protected package"
    :try_end_ca
    .catchall {:try_start_9f .. :try_end_ca} :catchall_cc

    return-object p0

    .line 408
    :cond_cb
    goto :goto_cd

    .line 407
    :catchall_cc
    move-exception v0

    .line 410
    :goto_cd
    :try_start_cd
    invoke-static {p0}, Landroid/accounts/AccountManager;->get(Landroid/content/Context;)Landroid/accounts/AccountManager;

    move-result-object p2

    invoke-virtual {p2}, Landroid/accounts/AccountManager;->getAuthenticatorTypes()[Landroid/accounts/AuthenticatorDescription;

    move-result-object p2

    array-length v0, p2

    :goto_d6
    if-ge v4, v0, :cond_14d

    aget-object v1, p2, v4

    .line 411
    iget-object v3, v1, Landroid/accounts/AuthenticatorDescription;->packageName:Ljava/lang/String;

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_14a

    iget-object v3, v1, Landroid/accounts/AuthenticatorDescription;->type:Ljava/lang/String;

    if-nez v3, :cond_e7

    goto :goto_14a

    .line 412
    :cond_e7
    const-string v3, "content://com.android.contacts/raw_contacts"

    invoke-static {v3}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v3

    invoke-virtual {v3}, Landroid/net/Uri;->buildUpon()Landroid/net/Uri$Builder;

    move-result-object v3

    const-string v5, "limit"

    const-string v6, "1"

    invoke-virtual {v3, v5, v6}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v3

    invoke-virtual {v3}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    move-result-object v6

    .line 413
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v5

    const-string v3, "_id"

    filled-new-array {v3}, [Ljava/lang/String;

    move-result-object v7

    const-string v8, "account_type = ? "

    iget-object v3, v1, Landroid/accounts/AuthenticatorDescription;->type:Ljava/lang/String;

    filled-new-array {v3}, [Ljava/lang/String;

    move-result-object v9

    const/4 v10, 0x0

    invoke-virtual/range {v5 .. v10}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v3
    :try_end_114
    .catchall {:try_start_cd .. :try_end_114} :catchall_14e

    .line 414
    if-eqz v3, :cond_145

    :try_start_116
    invoke-interface {v3}, Landroid/database/Cursor;->getCount()I

    move-result v5

    if-lez v5, :cond_145

    iget-object p0, v1, Landroid/accounts/AuthenticatorDescription;->type:Ljava/lang/String;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "contacts account "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_131
    .catchall {:try_start_116 .. :try_end_131} :catchall_137

    .line 415
    if-eqz v3, :cond_136

    :try_start_133
    invoke-interface {v3}, Landroid/database/Cursor;->close()V
    :try_end_136
    .catchall {:try_start_133 .. :try_end_136} :catchall_14e

    .line 414
    :cond_136
    return-object p0

    .line 413
    :catchall_137
    move-exception v0

    move-object p0, v0

    if-eqz v3, :cond_144

    :try_start_13b
    invoke-interface {v3}, Landroid/database/Cursor;->close()V
    :try_end_13e
    .catchall {:try_start_13b .. :try_end_13e} :catchall_13f

    goto :goto_144

    :catchall_13f
    move-exception v0

    move-object p1, v0

    :try_start_141
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_144
    :goto_144
    throw p0

    .line 415
    :cond_145
    if-eqz v3, :cond_14a

    invoke-interface {v3}, Landroid/database/Cursor;->close()V
    :try_end_14a
    .catchall {:try_start_141 .. :try_end_14a} :catchall_14e

    .line 410
    :cond_14a
    :goto_14a
    add-int/lit8 v4, v4, 0x1

    goto :goto_d6

    .line 418
    :cond_14d
    goto :goto_14f

    .line 417
    :catchall_14e
    move-exception v0

    .line 419
    :goto_14f
    return-object v2
.end method

.method private static restoreExemption(Ljava/lang/String;)V
    .registers 6

    .line 296
    const/4 v0, 0x0

    move v1, v0

    :goto_2
    const/4 v2, 0x3

    if-ge v1, v2, :cond_30

    .line 297
    invoke-static {}, Lcom/samsung/android/sm/battery/ui/setting/RestrictListFilter;->deviceIdle()Ljava/lang/Object;

    move-result-object v2

    .line 298
    const-string v3, "getUserPowerWhitelist"

    new-array v4, v0, [Ljava/lang/Object;

    invoke-static {v2, v3, v4}, Lcom/samsung/android/sm/battery/ui/setting/RestrictListFilter;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [Ljava/lang/String;

    .line 299
    if-nez v3, :cond_16

    goto :goto_2d

    .line 300
    :cond_16
    invoke-static {v3}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    invoke-interface {v3, p0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_21

    return-void

    .line 301
    :cond_21
    const/4 v3, 0x2

    if-ge v1, v3, :cond_2d

    const-string v3, "addPowerSaveWhitelistApp"

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object v4

    invoke-static {v2, v3, v4}, Lcom/samsung/android/sm/battery/ui/setting/RestrictListFilter;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 296
    :cond_2d
    :goto_2d
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 303
    :cond_30
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "could not confirm restored Doze exemption for "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "RestrictListFilter"

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 304
    return-void
.end method

.method private static roleHolders(Landroid/content/Context;Ljava/lang/String;)Ljava/util/List;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 425
    :try_start_0
    const-string v0, "role"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 426
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "getRoleHolders"

    const-class v2, Ljava/lang/String;

    filled-new-array {v2}, [Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 427
    new-instance v1, Ljava/util/ArrayList;

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v0, p0, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    invoke-direct {v1, p0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V
    :try_end_25
    .catchall {:try_start_0 .. :try_end_25} :catchall_26

    return-object v1

    .line 428
    :catchall_26
    move-exception p0

    .line 429
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    return-object p0
.end method

.method private static declared-synchronized worker()Ljava/util/concurrent/ExecutorService;
    .registers 2

    const-class v0, Lcom/samsung/android/sm/battery/ui/setting/RestrictListFilter;

    monitor-enter v0

    .line 114
    :try_start_3
    sget-object v1, Lcom/samsung/android/sm/battery/ui/setting/RestrictListFilter;->sWorker:Ljava/util/concurrent/ExecutorService;

    if-nez v1, :cond_d

    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v1

    sput-object v1, Lcom/samsung/android/sm/battery/ui/setting/RestrictListFilter;->sWorker:Ljava/util/concurrent/ExecutorService;

    .line 115
    :cond_d
    sget-object v1, Lcom/samsung/android/sm/battery/ui/setting/RestrictListFilter;->sWorker:Ljava/util/concurrent/ExecutorService;
    :try_end_f
    .catchall {:try_start_3 .. :try_end_f} :catchall_11

    monitor-exit v0

    return-object v1

    .line 113
    :catchall_11
    move-exception v1

    :try_start_12
    monitor-exit v0
    :try_end_13
    .catchall {:try_start_12 .. :try_end_13} :catchall_11

    throw v1
.end method
