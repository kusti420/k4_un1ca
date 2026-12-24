.class public final Lcom/samsung/android/sm/battery/ui/setting/RestrictListFilter;
.super Ljava/lang/Object;
.source "RestrictListFilter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/samsung/android/sm/battery/ui/setting/RestrictListFilter$Prepared;,
        Lcom/samsung/android/sm/battery/ui/setting/RestrictListFilter$Loads;
    }
.end annotation


# static fields
.field private static final FAS:Landroid/net/Uri;

.field private static final LOADED:Ljava/lang/String; = "k4_mars_loaded"

.field private static final ROLES:[Ljava/lang/String;

.field private static final SOFT:J = 0x100008L

.field private static final TAG:Ljava/lang/String; = "RestrictListFilter"

.field private static final UNRESTRICTED:Ljava/lang/String; = "k4_unrestricted_before_sleep:"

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

    .line 55
    const-string v0, "content://com.sec.android.sdhms.fasprovider/ForcedAppStandby"

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/sm/battery/ui/setting/RestrictListFilter;->FAS:Landroid/net/Uri;

    .line 59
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

    .line 73
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static varargs call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;
    .registers 10

    .line 574
    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    .line 576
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

    .line 577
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

    .line 576
    :cond_29
    add-int/lit8 v3, v3, 0x1

    goto :goto_e

    .line 581
    :cond_2c
    goto :goto_33

    .line 579
    :catchall_2d
    move-exception p0

    .line 580
    const-string p2, "RestrictListFilter"

    invoke-static {p2, p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 582
    :goto_33
    return-object v0
.end method

.method public static canList(Lcom/samsung/android/sdhms/SemAppRestrictionManager;ILjava/lang/String;I)Z
    .registers 7

    .line 139
    const/4 v0, 0x0

    if-nez p2, :cond_4

    return v0

    .line 140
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

    .line 142
    :cond_1b
    if-eqz p1, :cond_20

    if-eq p1, v2, :cond_20

    return v0

    .line 144
    :cond_20
    :try_start_20
    invoke-static {p0}, Lcom/samsung/android/sm/battery/ui/setting/RestrictListFilter;->context(Lcom/samsung/android/sdhms/SemAppRestrictionManager;)Landroid/content/Context;

    move-result-object p0

    .line 145
    if-eqz p0, :cond_37

    invoke-static {p0, p2, p3}, Lcom/samsung/android/sm/battery/ui/setting/RestrictListFilter;->isCandidate(Landroid/content/Context;Ljava/lang/String;I)Z

    move-result v1

    if-nez v1, :cond_2d

    goto :goto_37

    .line 146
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

    .line 145
    :cond_37
    :goto_37
    return v0

    .line 147
    :catchall_38
    move-exception p0

    .line 148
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

    .line 149
    return v0
.end method

.method public static candidates(Landroid/content/Context;)Ljava/util/List;
    .registers 2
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

    .line 426
    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/samsung/android/sm/battery/ui/setting/RestrictListFilter;->candidates(Landroid/content/Context;Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method static candidates(Landroid/content/Context;Ljava/lang/String;)Ljava/util/List;
    .registers 20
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

    .line 434
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 435
    invoke-static {}, Lcom/samsung/android/sm/battery/ui/setting/RestrictListFilter;->deviceIdle()Ljava/lang/Object;

    move-result-object v3

    .line 436
    const/4 v4, 0x0

    new-array v5, v4, [Ljava/lang/Object;

    const-string v6, "getUserPowerWhitelist"

    invoke-static {v3, v6, v5}, Lcom/samsung/android/sm/battery/ui/setting/RestrictListFilter;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [Ljava/lang/String;

    .line 437
    if-eqz v5, :cond_110

    array-length v6, v5

    if-nez v6, :cond_1f

    goto/16 :goto_110

    .line 438
    :cond_1f
    if-eqz v1, :cond_2c

    invoke-static {v5}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v6

    invoke-interface {v6, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_2c

    return-object v2

    .line 439
    :cond_2c
    const-string v6, "getSystemPowerWhitelist"

    new-array v7, v4, [Ljava/lang/Object;

    invoke-static {v3, v6, v7}, Lcom/samsung/android/sm/battery/ui/setting/RestrictListFilter;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [Ljava/lang/String;

    .line 440
    new-instance v6, Ljava/util/HashSet;

    if-nez v3, :cond_40

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    goto :goto_44

    :cond_40
    invoke-static {v3}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    :goto_44
    invoke-direct {v6, v3}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    .line 441
    new-instance v3, Ljava/util/HashSet;

    invoke-static {v5}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v7

    invoke-direct {v3, v7}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    .line 442
    const-string v7, "android.app.role.SMS"

    invoke-static {v0, v7}, Lcom/samsung/android/sm/battery/ui/setting/RestrictListFilter;->roleHolders(Landroid/content/Context;Ljava/lang/String;)Ljava/util/List;

    move-result-object v7

    .line 443
    const-string v8, "android.app.role.DIALER"

    invoke-static {v0, v8}, Lcom/samsung/android/sm/battery/ui/setting/RestrictListFilter;->roleHolders(Landroid/content/Context;Ljava/lang/String;)Ljava/util/List;

    move-result-object v8

    invoke-interface {v7, v8}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 444
    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v8

    .line 447
    :try_start_63
    const-class v9, Landroid/os/UserManager;

    invoke-virtual {v0, v9}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/UserManager;

    .line 448
    const-class v9, Landroid/os/UserManager;

    const-string v10, "getUserHandles"

    sget-object v11, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    filled-new-array {v11}, [Ljava/lang/Class;

    move-result-object v11

    invoke-virtual {v9, v10, v11}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v9

    const/4 v10, 0x1

    invoke-static {v10}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v11

    filled-new-array {v11}, [Ljava/lang/Object;

    move-result-object v11

    invoke-virtual {v9, v0, v11}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v9, v0

    check-cast v9, Ljava/util/List;

    .line 449
    if-eqz v9, :cond_10d

    invoke-static {}, Landroid/os/Process;->myUserHandle()Landroid/os/UserHandle;

    move-result-object v0

    invoke-interface {v9, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0
    :try_end_93
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_63 .. :try_end_93} :catch_10e
    .catch Ljava/lang/RuntimeException; {:try_start_63 .. :try_end_93} :catch_10e

    if-nez v0, :cond_97

    goto/16 :goto_10d

    .line 452
    :cond_97
    nop

    .line 453
    array-length v11, v5

    move v12, v4

    :goto_9a
    if-ge v12, v11, :cond_10c

    aget-object v0, v5, v12

    .line 454
    if-eqz v1, :cond_a7

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-nez v13, :cond_a7

    goto :goto_108

    .line 455
    :cond_a7
    invoke-virtual {v6, v0}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v13

    if-nez v13, :cond_108

    invoke-interface {v7, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_b4

    goto :goto_108

    .line 458
    :cond_b4
    :try_start_b4
    invoke-virtual {v8, v0, v4}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object v13
    :try_end_b8
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_b4 .. :try_end_b8} :catch_106

    .line 461
    nop

    .line 462
    iget v14, v13, Landroid/content/pm/ApplicationInfo;->flags:I

    and-int/lit16 v14, v14, 0x81

    if-eqz v14, :cond_c0

    goto :goto_108

    .line 463
    :cond_c0
    iget-boolean v14, v13, Landroid/content/pm/ApplicationInfo;->enabled:Z

    if-eqz v14, :cond_108

    iget v14, v13, Landroid/content/pm/ApplicationInfo;->uid:I

    const v15, 0x186a0

    rem-int/2addr v14, v15

    const/16 v15, 0x2710

    if-ge v14, v15, :cond_cf

    goto :goto_108

    .line 464
    :cond_cf
    nop

    .line 465
    iget v13, v13, Landroid/content/pm/ApplicationInfo;->uid:I

    invoke-virtual {v8, v13}, Landroid/content/pm/PackageManager;->getPackagesForUid(I)[Ljava/lang/String;

    move-result-object v13

    .line 466
    if-eqz v13, :cond_f8

    array-length v14, v13

    move v15, v4

    move/from16 v16, v15

    :goto_dc
    if-ge v15, v14, :cond_fa

    aget-object v4, v13, v15

    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v17

    if-nez v17, :cond_f4

    invoke-virtual {v3, v4}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v17

    if-nez v17, :cond_f2

    invoke-virtual {v6, v4}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_f4

    :cond_f2
    move/from16 v16, v10

    :cond_f4
    add-int/lit8 v15, v15, 0x1

    const/4 v4, 0x0

    goto :goto_dc

    :cond_f8
    const/16 v16, 0x0

    .line 467
    :cond_fa
    if-nez v16, :cond_108

    invoke-static {v8, v9, v0}, Lcom/samsung/android/sm/battery/ui/setting/RestrictListFilter;->localOnly(Landroid/content/pm/PackageManager;Ljava/util/List;Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_108

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_108

    .line 459
    :catch_106
    move-exception v0

    .line 460
    nop

    .line 453
    :cond_108
    :goto_108
    add-int/lit8 v12, v12, 0x1

    const/4 v4, 0x0

    goto :goto_9a

    .line 469
    :cond_10c
    return-object v2

    .line 449
    :cond_10d
    :goto_10d
    return-object v2

    .line 450
    :catch_10e
    move-exception v0

    .line 451
    return-object v2

    .line 437
    :cond_110
    :goto_110
    return-object v2
.end method

.method private static committed(Lcom/samsung/android/sm/battery/ui/setting/RestrictListFilter$Prepared;Lcom/samsung/android/sdhms/SemAppRestrictionManager;Ljava/lang/String;I)Z
    .registers 9

    .line 349
    const/4 v0, 0x1

    :try_start_1
    iget v1, p0, Lcom/samsung/android/sm/battery/ui/setting/RestrictListFilter$Prepared;->type:I

    invoke-virtual {p1, v1, p2, p3}, Lcom/samsung/android/sdhms/SemAppRestrictionManager;->getRestrictionInfo(ILjava/lang/String;I)Lcom/samsung/android/sdhms/SemAppRestrictionManager$RestrictionInfo;

    move-result-object v1

    .line 350
    if-eqz v1, :cond_50

    invoke-virtual {v1}, Lcom/samsung/android/sdhms/SemAppRestrictionManager$RestrictionInfo;->getState()I

    move-result v2

    if-ne v2, v0, :cond_10

    goto :goto_50

    .line 351
    :cond_10
    invoke-virtual {v1}, Lcom/samsung/android/sdhms/SemAppRestrictionManager$RestrictionInfo;->getState()I

    move-result v2

    const/4 v3, 0x2

    const/4 v4, 0x0

    if-ne v2, v3, :cond_19

    return v4

    .line 352
    :cond_19
    invoke-virtual {v1}, Lcom/samsung/android/sdhms/SemAppRestrictionManager$RestrictionInfo;->getState()I

    move-result v1

    if-eqz v1, :cond_20

    return v0

    .line 353
    :cond_20
    iget v1, p0, Lcom/samsung/android/sm/battery/ui/setting/RestrictListFilter$Prepared;->type:I

    rsub-int/lit8 v1, v1, 0x1

    invoke-virtual {p1, v1, p2, p3}, Lcom/samsung/android/sdhms/SemAppRestrictionManager;->getRestrictionInfo(ILjava/lang/String;I)Lcom/samsung/android/sdhms/SemAppRestrictionManager$RestrictionInfo;

    move-result-object v1

    .line 354
    if-eqz v1, :cond_4f

    invoke-virtual {v1}, Lcom/samsung/android/sdhms/SemAppRestrictionManager$RestrictionInfo;->getState()I

    move-result v1

    if-nez v1, :cond_4f

    invoke-static {p1, p2, p3}, Lcom/samsung/android/sm/battery/ui/setting/RestrictListFilter;->isTracked(Lcom/samsung/android/sdhms/SemAppRestrictionManager;Ljava/lang/String;I)Z

    move-result p1

    if-eqz p1, :cond_4f

    .line 355
    iget-object p0, p0, Lcom/samsung/android/sm/battery/ui/setting/RestrictListFilter$Prepared;->context:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    invoke-virtual {p0, p3}, Landroid/content/pm/PackageManager;->getPackagesForUid(I)[Ljava/lang/String;

    move-result-object p0

    .line 356
    if-eqz p0, :cond_4f

    invoke-static {p0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0, p2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_4f

    invoke-static {p2}, Lcom/samsung/android/sm/battery/ui/setting/RestrictListFilter;->restoreExemption(Ljava/lang/String;)V
    :try_end_4f
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_4f} :catch_51

    .line 358
    :cond_4f
    return v4

    .line 350
    :cond_50
    :goto_50
    return v0

    .line 359
    :catch_51
    move-exception p0

    .line 360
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

    .line 361
    return v0
.end method

.method private static context(Lcom/samsung/android/sdhms/SemAppRestrictionManager;)Landroid/content/Context;
    .registers 5

    .line 550
    :try_start_0
    const-class v0, Lcom/samsung/android/sdhms/SemAppRestrictionManager;

    const-string v1, "mContext"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    .line 551
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 552
    invoke-virtual {v0, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 553
    instance-of v0, p0, Landroid/content/Context;

    if-eqz v0, :cond_17

    check-cast p0, Landroid/content/Context;
    :try_end_16
    .catchall {:try_start_0 .. :try_end_16} :catchall_18

    return-object p0

    .line 555
    :cond_17
    goto :goto_19

    .line 554
    :catchall_18
    move-exception p0

    .line 557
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

    .line 558
    :catchall_32
    move-exception v0

    .line 559
    return-object p0
.end method

.method private static deviceIdle()Ljava/lang/Object;
    .registers 6

    .line 565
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

    .line 566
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

    .line 567
    :catchall_3a
    move-exception v2

    .line 568
    const-string v3, "RestrictListFilter"

    invoke-static {v3, v0, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 569
    return-object v1
.end method

.method public static enter(Led/z;Landroid/content/Context;Ljava/util/List;IZLjava/lang/String;)Ljava/util/List;
    .registers 17

    .line 82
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

    .line 83
    :cond_14
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    .line 84
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v2

    if-eq v2, v0, :cond_23

    invoke-static/range {p1 .. p4}, Lcom/samsung/android/sm/battery/ui/setting/RestrictListFilter;->prepare(Landroid/content/Context;Ljava/util/List;IZ)Ljava/util/List;

    move-result-object p0

    return-object p0

    .line 85
    :cond_23
    sget-boolean v2, Lcom/samsung/android/sm/battery/ui/setting/RestrictListFilter;->sReplay:Z

    if-eqz v2, :cond_28

    return-object p2

    .line 86
    :cond_28
    invoke-static {p2}, Lcom/samsung/android/sm/battery/ui/setting/RestrictListFilter;->hasAllowlisted(Ljava/util/List;)Z

    move-result v2

    if-nez v2, :cond_2f

    return-object p2

    .line 87
    :cond_2f
    new-instance v8, Landroid/os/Handler;

    invoke-direct {v8, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 88
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4, p2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 90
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

    .line 118
    nop

    .line 119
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

    .line 120
    const/4 p0, 0x0

    return-object p0

    .line 115
    :catchall_78
    move-exception v0

    move-object p0, v0

    .line 116
    const-string p1, "background prepare, restricting without it"

    invoke-static {v1, p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 117
    return-object p2

    .line 82
    :cond_80
    :goto_80
    return-object p2
.end method

.method public static finish(Ljava/util/List;Lcom/samsung/android/sdhms/SemAppRestrictionManager;ZLjava/lang/String;)Ljava/util/List;
    .registers 9

    .line 331
    invoke-static {p0, p1}, Lcom/samsung/android/sm/battery/ui/setting/RestrictListFilter;->giveBack(Ljava/util/List;Lcom/samsung/android/sdhms/SemAppRestrictionManager;)V

    .line 333
    if-nez p2, :cond_54

    instance-of p2, p0, Lcom/samsung/android/sm/battery/ui/setting/RestrictListFilter$Prepared;

    if-eqz p2, :cond_54

    const-string p2, "added_from_user_manual"

    invoke-virtual {p2, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_12

    goto :goto_54

    .line 334
    :cond_12
    check-cast p0, Lcom/samsung/android/sm/battery/ui/setting/RestrictListFilter$Prepared;

    .line 335
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    .line 336
    invoke-virtual {p0}, Lcom/samsung/android/sm/battery/ui/setting/RestrictListFilter$Prepared;->iterator()Ljava/util/Iterator;

    move-result-object p3

    :goto_1d
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_53

    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    .line 337
    instance-of v1, v0, Lkc/d;

    if-eqz v1, :cond_4f

    .line 338
    move-object v1, v0

    check-cast v1, Lkc/d;

    .line 339
    iget-object v2, p0, Lcom/samsung/android/sm/battery/ui/setting/RestrictListFilter$Prepared;->converted:Ljava/util/HashMap;

    iget-object v3, v1, Lkc/d;->a:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    .line 340
    if-eqz v2, :cond_4f

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v3

    iget v4, v1, Lkc/d;->c:I

    if-ne v3, v4, :cond_4f

    iget-object v1, v1, Lkc/d;->a:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-static {p0, p1, v1, v2}, Lcom/samsung/android/sm/battery/ui/setting/RestrictListFilter;->committed(Lcom/samsung/android/sm/battery/ui/setting/RestrictListFilter$Prepared;Lcom/samsung/android/sdhms/SemAppRestrictionManager;Ljava/lang/String;I)Z

    move-result v1

    if-nez v1, :cond_4f

    goto :goto_1d

    .line 342
    :cond_4f
    invoke-virtual {p2, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 343
    goto :goto_1d

    .line 344
    :cond_53
    return-object p2

    .line 333
    :cond_54
    :goto_54
    return-object p0
.end method

.method public static getAllList(Lcom/samsung/android/sdhms/SemAppRestrictionManager;)Ljava/util/List;
    .registers 10

    .line 155
    const-string v0, "RestrictListFilter"

    invoke-virtual {p0}, Lcom/samsung/android/sdhms/SemAppRestrictionManager;->getAllList()Ljava/util/List;

    move-result-object v1

    .line 156
    const/4 v2, 0x0

    if-nez v1, :cond_a

    return-object v2

    .line 158
    :cond_a
    :try_start_a
    invoke-static {p0}, Lcom/samsung/android/sm/battery/ui/setting/RestrictListFilter;->context(Lcom/samsung/android/sdhms/SemAppRestrictionManager;)Landroid/content/Context;

    move-result-object p0

    .line 159
    if-nez p0, :cond_11

    return-object v1

    .line 160
    :cond_11
    new-instance v3, Ljava/util/HashSet;

    invoke-direct {v3}, Ljava/util/HashSet;-><init>()V

    .line 161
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

    .line 162
    :cond_2e
    nop

    .line 163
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

    .line 164
    invoke-virtual {v3, v5}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_4a

    goto :goto_37

    .line 165
    :cond_4a
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v6

    const/4 v7, 0x0

    invoke-virtual {v6, v5, v7}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object v6

    iget v6, v6, Landroid/content/pm/ApplicationInfo;->uid:I

    .line 166
    if-nez v2, :cond_5c

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 167
    :cond_5c
    new-instance v7, Lcom/samsung/android/sdhms/SemAppRestrictionManager$AppRestrictionInfo;

    invoke-direct {v7, v5, v6}, Lcom/samsung/android/sdhms/SemAppRestrictionManager$AppRestrictionInfo;-><init>(Ljava/lang/String;I)V

    invoke-virtual {v2, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 168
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

    .line 169
    goto :goto_37

    .line 170
    :cond_85
    if-nez v2, :cond_88

    goto :goto_89

    :cond_88
    move-object v1, v2

    :goto_89
    return-object v1

    .line 171
    :catchall_8a
    move-exception p0

    .line 172
    const-string v2, "getAllList"

    invoke-static {v0, v2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 173
    return-object v1
.end method

.method private static giveBack(Ljava/util/List;Lcom/samsung/android/sdhms/SemAppRestrictionManager;)V
    .registers 10

    .line 386
    invoke-static {p1}, Lcom/samsung/android/sm/battery/ui/setting/RestrictListFilter;->context(Lcom/samsung/android/sdhms/SemAppRestrictionManager;)Landroid/content/Context;

    move-result-object v0

    .line 387
    if-nez v0, :cond_7

    return-void

    .line 388
    :cond_7
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_b
    :goto_b
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_92

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    .line 389
    instance-of v3, v2, Lkc/d;

    if-nez v3, :cond_1a

    goto :goto_b

    .line 390
    :cond_1a
    check-cast v2, Lkc/d;

    .line 392
    instance-of v3, p0, Lcom/samsung/android/sm/battery/ui/setting/RestrictListFilter$Prepared;

    if-eqz v3, :cond_2e

    move-object v3, p0

    check-cast v3, Lcom/samsung/android/sm/battery/ui/setting/RestrictListFilter$Prepared;

    iget-object v3, v3, Lcom/samsung/android/sm/battery/ui/setting/RestrictListFilter$Prepared;->converted:Ljava/util/HashMap;

    iget-object v4, v2, Lkc/d;->a:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2e

    goto :goto_b

    .line 394
    :cond_2e
    :try_start_2e
    iget v3, v2, Lkc/d;->c:I

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4

    iget-object v5, v2, Lkc/d;->a:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "k4_unrestricted_before_sleep:"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/provider/Settings$Global;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_58

    goto :goto_b

    .line 395
    :cond_58
    iget-object v3, v2, Lkc/d;->a:Ljava/lang/String;

    iget v4, v2, Lkc/d;->c:I

    const/4 v5, 0x0

    invoke-static {p1, v5, v3, v4}, Lcom/samsung/android/sm/battery/ui/setting/RestrictListFilter;->mayBeListed(Lcom/samsung/android/sdhms/SemAppRestrictionManager;ILjava/lang/String;I)Z

    move-result v3

    if-nez v3, :cond_b

    iget-object v3, v2, Lkc/d;->a:Ljava/lang/String;

    iget v4, v2, Lkc/d;->c:I

    const/4 v5, 0x1

    invoke-static {p1, v5, v3, v4}, Lcom/samsung/android/sm/battery/ui/setting/RestrictListFilter;->mayBeListed(Lcom/samsung/android/sdhms/SemAppRestrictionManager;ILjava/lang/String;I)Z

    move-result v3

    if-eqz v3, :cond_6f

    goto :goto_b

    .line 396
    :cond_6f
    iget-object v3, v2, Lkc/d;->a:Ljava/lang/String;

    invoke-static {v3}, Lcom/samsung/android/sm/battery/ui/setting/RestrictListFilter;->restoreExemption(Ljava/lang/String;)V
    :try_end_74
    .catch Ljava/lang/RuntimeException; {:try_start_2e .. :try_end_74} :catch_75

    .line 399
    goto :goto_90

    .line 397
    :catch_75
    move-exception v3

    .line 398
    iget-object v2, v2, Lkc/d;->a:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "giving back Unrestricted "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v4, "RestrictListFilter"

    invoke-static {v4, v2, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 400
    :goto_90
    goto/16 :goto_b

    .line 401
    :cond_92
    return-void
.end method

.method private static hasAllowlisted(Ljava/util/List;)Z
    .registers 5

    .line 130
    invoke-static {}, Lcom/samsung/android/sm/battery/ui/setting/RestrictListFilter;->deviceIdle()Ljava/lang/Object;

    move-result-object v0

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Object;

    const-string v3, "getUserPowerWhitelist"

    invoke-static {v0, v3, v2}, Lcom/samsung/android/sm/battery/ui/setting/RestrictListFilter;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    .line 131
    if-eqz v0, :cond_3d

    array-length v2, v0

    if-nez v2, :cond_15

    goto :goto_3d

    .line 132
    :cond_15
    new-instance v2, Ljava/util/HashSet;

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-direct {v2, v0}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    .line 133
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

    .line 134
    :cond_3c
    return v1

    .line 131
    :cond_3d
    :goto_3d
    return v1
.end method

.method public static isCandidate(Landroid/content/Context;Ljava/lang/String;I)Z
    .registers 7

    .line 420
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

    .line 421
    :cond_14
    invoke-static {p0, p1}, Lcom/samsung/android/sm/battery/ui/setting/RestrictListFilter;->candidates(Landroid/content/Context;Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3c

    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {v0, p2}, Landroid/content/pm/PackageManager;->getPackagesForUid(I)[Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_3c

    .line 422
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

    .line 421
    :goto_3d
    return v3

    .line 420
    :cond_3e
    :goto_3e
    return v3
.end method

.method public static isTracked(Lcom/samsung/android/sdhms/SemAppRestrictionManager;Ljava/lang/String;I)Z
    .registers 4

    .line 412
    const/4 v0, 0x1

    :try_start_1
    invoke-virtual {p0, v0, p1, p2}, Lcom/samsung/android/sdhms/SemAppRestrictionManager;->canRestrict(ILjava/lang/String;I)Z

    move-result p0
    :try_end_5
    .catchall {:try_start_1 .. :try_end_5} :catchall_6

    return p0

    .line 413
    :catchall_6
    move-exception p0

    .line 414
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

    .line 477
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_4
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_4e

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    .line 478
    invoke-static {}, Landroid/os/Process;->myUserHandle()Landroid/os/UserHandle;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/os/UserHandle;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_19

    goto :goto_4

    .line 479
    :cond_19
    instance-of v1, v0, Landroid/os/UserHandle;

    const/4 v2, 0x0

    if-nez v1, :cond_1f

    return v2

    .line 481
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

    .line 482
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

    .line 483
    return v2

    .line 486
    :catch_40
    move-exception p0

    .line 487
    return v2

    .line 484
    :catch_42
    move-exception v0

    .line 485
    invoke-virtual {v0}, Ljava/lang/reflect/InvocationTargetException;->getCause()Ljava/lang/Throwable;

    move-result-object v0

    instance-of v0, v0, Landroid/content/pm/PackageManager$NameNotFoundException;

    if-nez v0, :cond_4c

    return v2

    .line 488
    :cond_4c
    nop

    .line 489
    goto :goto_4

    .line 490
    :cond_4e
    const/4 p0, 0x1

    return p0
.end method

.method private static mayBeListed(Lcom/samsung/android/sdhms/SemAppRestrictionManager;ILjava/lang/String;I)Z
    .registers 4

    .line 405
    invoke-virtual {p0, p1, p2, p3}, Lcom/samsung/android/sdhms/SemAppRestrictionManager;->getRestrictionInfo(ILjava/lang/String;I)Lcom/samsung/android/sdhms/SemAppRestrictionManager$RestrictionInfo;

    move-result-object p0

    .line 406
    if-eqz p0, :cond_16

    invoke-virtual {p0}, Lcom/samsung/android/sdhms/SemAppRestrictionManager$RestrictionInfo;->getState()I

    move-result p1

    if-eqz p1, :cond_14

    invoke-virtual {p0}, Lcom/samsung/android/sdhms/SemAppRestrictionManager$RestrictionInfo;->getState()I

    move-result p0

    const/4 p1, 0x2

    if-eq p0, p1, :cond_14

    goto :goto_16

    :cond_14
    const/4 p0, 0x0

    goto :goto_17

    :cond_16
    :goto_16
    const/4 p0, 0x1

    :goto_17
    return p0
.end method

.method public static prepare(Landroid/content/Context;Ljava/util/List;IZ)Ljava/util/List;
    .registers 16

    .line 183
    const-string v0, "RestrictListFilter"

    if-eqz p3, :cond_207

    if-eqz p2, :cond_9

    const/4 p3, 0x1

    if-ne p2, p3, :cond_207

    :cond_9
    if-eqz p0, :cond_207

    if-eqz p1, :cond_207

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p3

    if-eqz p3, :cond_15

    goto/16 :goto_207

    .line 185
    :cond_15
    :try_start_15
    new-instance p3, Lcom/samsung/android/sdhms/SemAppRestrictionManager;

    invoke-direct {p3, p0}, Lcom/samsung/android/sdhms/SemAppRestrictionManager;-><init>(Landroid/content/Context;)V

    .line 186
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 187
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 188
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_28
    :goto_28
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    const/4 v5, 0x0

    if-eqz v4, :cond_132

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    .line 189
    instance-of v6, v4, Lkc/d;

    if-nez v6, :cond_38

    goto :goto_28

    .line 190
    :cond_38
    move-object v6, v4

    check-cast v6, Lkc/d;
    :try_end_3b
    .catchall {:try_start_15 .. :try_end_3b} :catchall_200

    .line 192
    :try_start_3b
    iget-object v7, v6, Lkc/d;->a:Ljava/lang/String;

    if-eqz v7, :cond_28

    iget-object v7, v6, Lkc/d;->a:Ljava/lang/String;

    iget v8, v6, Lkc/d;->c:I

    invoke-static {p3, v7, v8}, Lcom/samsung/android/sm/battery/ui/setting/RestrictListFilter;->isTracked(Lcom/samsung/android/sdhms/SemAppRestrictionManager;Ljava/lang/String;I)Z

    move-result v7

    if-nez v7, :cond_28

    iget-object v7, v6, Lkc/d;->a:Ljava/lang/String;

    iget v8, v6, Lkc/d;->c:I

    invoke-static {p0, v7, v8}, Lcom/samsung/android/sm/battery/ui/setting/RestrictListFilter;->isCandidate(Landroid/content/Context;Ljava/lang/String;I)Z

    move-result v7

    if-nez v7, :cond_54

    goto :goto_28

    .line 193
    :cond_54
    if-nez p2, :cond_5e

    iget-object v5, v6, Lkc/d;->a:Ljava/lang/String;

    iget v7, v6, Lkc/d;->c:I

    invoke-static {p0, v5, v7}, Lcom/samsung/android/sm/battery/ui/setting/RestrictListFilter;->protection(Landroid/content/Context;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v5

    .line 194
    :cond_5e
    if-eqz v5, :cond_86

    .line 195
    iget-object v7, v6, Lkc/d;->a:Ljava/lang/String;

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

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v5}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 196
    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 197
    goto :goto_28

    .line 199
    :cond_86
    invoke-static {}, Lcom/samsung/android/sm/battery/ui/setting/RestrictListFilter;->deviceIdle()Ljava/lang/Object;

    move-result-object v5

    .line 200
    const-string v7, "removePowerSaveWhitelistApp"

    iget-object v8, v6, Lkc/d;->a:Ljava/lang/String;

    filled-new-array {v8}, [Ljava/lang/Object;

    move-result-object v8

    invoke-static {v5, v7, v8}, Lcom/samsung/android/sm/battery/ui/setting/RestrictListFilter;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 201
    const-string v7, "isPowerSaveWhitelistApp"

    iget-object v8, v6, Lkc/d;->a:Ljava/lang/String;

    filled-new-array {v8}, [Ljava/lang/Object;

    move-result-object v8

    invoke-static {v5, v7, v8}, Lcom/samsung/android/sm/battery/ui/setting/RestrictListFilter;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    .line 202
    sget-object v7, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {v7, v5}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_cd

    .line 203
    iget-object v7, v6, Lkc/d;->a:Ljava/lang/String;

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

    .line 204
    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 205
    if-nez v5, :cond_cb

    iget-object v5, v6, Lkc/d;->a:Ljava/lang/String;

    invoke-static {v5}, Lcom/samsung/android/sm/battery/ui/setting/RestrictListFilter;->restoreExemption(Ljava/lang/String;)V

    .line 206
    :cond_cb
    goto/16 :goto_28

    .line 208
    :cond_cd
    iget-object v5, v6, Lkc/d;->a:Ljava/lang/String;

    iget v7, v6, Lkc/d;->c:I

    invoke-static {p0, v5, v7}, Lcom/samsung/android/sm/battery/ui/setting/RestrictListFilter;->remember(Landroid/content/Context;Ljava/lang/String;I)V

    .line 210
    invoke-virtual {v1, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_d7
    .catch Ljava/lang/RuntimeException; {:try_start_3b .. :try_end_d7} :catch_114
    .catchall {:try_start_3b .. :try_end_d7} :catchall_200

    .line 215
    nop

    .line 217
    :try_start_d8
    new-instance v4, Landroid/content/ContentValues;

    invoke-direct {v4}, Landroid/content/ContentValues;-><init>()V

    .line 218
    const-string v5, "package_name"

    iget-object v7, v6, Lkc/d;->a:Ljava/lang/String;

    invoke-virtual {v4, v5, v7}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 219
    const-string v5, "uid"

    iget v7, v6, Lkc/d;->c:I

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v4, v5, v7}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 220
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v5

    sget-object v7, Lcom/samsung/android/sm/battery/ui/setting/RestrictListFilter;->FAS:Landroid/net/Uri;

    invoke-virtual {v5, v7, v4}, Landroid/content/ContentResolver;->insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;
    :try_end_f8
    .catchall {:try_start_d8 .. :try_end_f8} :catchall_f9

    .line 223
    goto :goto_112

    .line 221
    :catchall_f9
    move-exception v4

    .line 222
    :try_start_fa
    iget-object v5, v6, Lkc/d;->a:Ljava/lang/String;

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

    .line 224
    :goto_112
    goto/16 :goto_28

    .line 211
    :catch_114
    move-exception v5

    .line 212
    iget-object v6, v6, Lkc/d;->a:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "candidate lookup "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v0, v6, v5}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 213
    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 214
    goto/16 :goto_28

    .line 225
    :cond_132
    new-instance v3, Lcom/samsung/android/sm/battery/ui/setting/RestrictListFilter$Prepared;

    invoke-direct {v3, p0, p2, p1}, Lcom/samsung/android/sm/battery/ui/setting/RestrictListFilter$Prepared;-><init>(Landroid/content/Context;ILjava/util/List;)V

    .line 226
    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_13e

    :goto_13d
    goto :goto_144

    :cond_13e
    new-instance v5, Lcom/samsung/android/sm/battery/ui/setting/RestrictListFilter$Loads;

    invoke-direct {v5, p0}, Lcom/samsung/android/sm/battery/ui/setting/RestrictListFilter$Loads;-><init>(Landroid/content/Context;)V

    goto :goto_13d

    .line 227
    :goto_144
    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_148
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1e8

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lkc/d;
    :try_end_154
    .catchall {:try_start_fa .. :try_end_154} :catchall_200

    .line 229
    :try_start_154
    invoke-virtual {v5, p3, v1}, Lcom/samsung/android/sm/battery/ui/setting/RestrictListFilter$Loads;->track(Lcom/samsung/android/sdhms/SemAppRestrictionManager;Lkc/d;)Z

    move-result v4

    if-eqz v4, :cond_1ac

    .line 230
    const-wide/16 v6, 0x0

    if-nez p2, :cond_16c

    iget-object v4, v1, Lkc/d;->a:Ljava/lang/String;

    iget v8, v1, Lkc/d;->c:I

    const/4 v9, 0x0

    invoke-virtual {p3, v9, v4, v8}, Lcom/samsung/android/sdhms/SemAppRestrictionManager;->canRestrictWithReason(ILjava/lang/String;I)J

    move-result-wide v8

    const-wide/32 v10, -0x100009

    and-long/2addr v8, v10

    goto :goto_16d

    :cond_16c
    move-wide v8, v6

    .line 231
    :goto_16d
    cmp-long v4, v8, v6

    if-nez v4, :cond_17f

    .line 232
    iget-object v4, v3, Lcom/samsung/android/sm/battery/ui/setting/RestrictListFilter$Prepared;->converted:Ljava/util/HashMap;

    iget-object v6, v1, Lkc/d;->a:Ljava/lang/String;

    iget v7, v1, Lkc/d;->c:I

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v4, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 233
    goto :goto_148

    .line 235
    :cond_17f
    iget-object v4, v1, Lkc/d;->a:Ljava/lang/String;

    invoke-static {v8, v9}, Ljava/lang/Long;->toHexString(J)Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "MARs protects "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v7, " (0x"

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, ")"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 236
    goto :goto_1c4

    .line 237
    :cond_1ac
    iget-object v4, v1, Lkc/d;->a:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "MARs timeout for "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1c4
    .catch Ljava/lang/RuntimeException; {:try_start_154 .. :try_end_1c4} :catch_1c5
    .catchall {:try_start_154 .. :try_end_1c4} :catchall_200

    .line 241
    :goto_1c4
    goto :goto_1de

    .line 239
    :catch_1c5
    move-exception v4

    .line 240
    :try_start_1c6
    iget-object v6, v1, Lkc/d;->a:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "MARs check "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v0, v6, v4}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 242
    :goto_1de
    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 243
    iget-object v1, v1, Lkc/d;->a:Ljava/lang/String;

    invoke-static {v1}, Lcom/samsung/android/sm/battery/ui/setting/RestrictListFilter;->restoreExemption(Ljava/lang/String;)V

    .line 244
    goto/16 :goto_148

    .line 245
    :cond_1e8
    if-eqz v5, :cond_1ed

    invoke-virtual {v5}, Lcom/samsung/android/sm/battery/ui/setting/RestrictListFilter$Loads;->close()V

    .line 246
    :cond_1ed
    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_1fc

    iget-object p0, v3, Lcom/samsung/android/sm/battery/ui/setting/RestrictListFilter$Prepared;->converted:Ljava/util/HashMap;

    invoke-virtual {p0}, Ljava/util/HashMap;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_1fc

    return-object p1

    .line 247
    :cond_1fc
    invoke-virtual {v3, v2}, Lcom/samsung/android/sm/battery/ui/setting/RestrictListFilter$Prepared;->removeAll(Ljava/util/Collection;)Z
    :try_end_1ff
    .catchall {:try_start_1c6 .. :try_end_1ff} :catchall_200

    .line 248
    return-object v3

    .line 249
    :catchall_200
    move-exception p0

    .line 250
    const-string p2, "prepare"

    invoke-static {v0, p2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 251
    return-object p1

    .line 183
    :cond_207
    :goto_207
    return-object p1
.end method

.method public static protection(Landroid/content/Context;Ljava/lang/String;I)Ljava/lang/String;
    .registers 14

    .line 495
    const v1, 0x186a0

    rem-int v0, p2, v1

    const/16 v2, 0x3e8

    if-ne v0, v2, :cond_c

    const-string p0, "system uid"

    return-object p0

    .line 497
    :cond_c
    new-instance v0, Lcom/samsung/android/sdhms/SemAppRestrictionManager;

    invoke-direct {v0, p0}, Lcom/samsung/android/sdhms/SemAppRestrictionManager;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x0

    invoke-virtual {v0, v2, p1, p2}, Lcom/samsung/android/sdhms/SemAppRestrictionManager;->canRestrictWithReason(ILjava/lang/String;I)J

    move-result-wide v3

    const-wide/32 v5, -0x100009

    and-long/2addr v3, v5

    const-wide/16 v5, 0x0

    cmp-long v0, v3, v5

    if-eqz v0, :cond_23

    const-string p0, "MARs protects it"

    return-object p0

    .line 499
    :cond_23
    const/4 v3, 0x0

    :try_start_24
    const-class v0, Landroid/app/admin/DevicePolicyManager;

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/admin/DevicePolicyManager;

    .line 500
    if-nez v0, :cond_30

    move-object v0, v3

    goto :goto_34

    :cond_30
    invoke-virtual {v0}, Landroid/app/admin/DevicePolicyManager;->getActiveAdmins()Ljava/util/List;

    move-result-object v0

    .line 501
    :goto_34
    if-eqz v0, :cond_53

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_3a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_53

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/content/ComponentName;

    invoke-virtual {v4}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3a

    const-string p0, "device admin"
    :try_end_52
    .catchall {:try_start_24 .. :try_end_52} :catchall_54

    return-object p0

    .line 503
    :cond_53
    goto :goto_55

    .line 502
    :catchall_54
    move-exception v0

    .line 504
    :goto_55
    sget-object v0, Lcom/samsung/android/sm/battery/ui/setting/RestrictListFilter;->ROLES:[Ljava/lang/String;

    array-length v4, v0

    move v5, v2

    :goto_59
    if-ge v5, v4, :cond_6b

    aget-object v6, v0, v5

    invoke-static {p0, v6}, Lcom/samsung/android/sm/battery/ui/setting/RestrictListFilter;->roleHolders(Landroid/content/Context;Ljava/lang/String;)Ljava/util/List;

    move-result-object v7

    invoke-interface {v7, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_68

    return-object v6

    :cond_68
    add-int/lit8 v5, v5, 0x1

    goto :goto_59

    .line 506
    :cond_6b
    :try_start_6b
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v4, "default_input_method"

    invoke-static {v0, v4}, Landroid/provider/Settings$Secure;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 507
    if-nez v0, :cond_79

    move-object v0, v3

    goto :goto_7d

    :cond_79
    invoke-static {v0}, Landroid/content/ComponentName;->unflattenFromString(Ljava/lang/String;)Landroid/content/ComponentName;

    move-result-object v0

    .line 508
    :goto_7d
    if-eqz v0, :cond_8c

    invoke-virtual {v0}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8c

    const-string p0, "keyboard"
    :try_end_8b
    .catchall {:try_start_6b .. :try_end_8b} :catchall_8d

    return-object p0

    .line 510
    :cond_8c
    goto :goto_8e

    .line 509
    :catchall_8d
    move-exception v0

    .line 512
    :goto_8e
    :try_start_8e
    invoke-static {p0}, Landroid/app/WallpaperManager;->getInstance(Landroid/content/Context;)Landroid/app/WallpaperManager;

    move-result-object v0

    .line 513
    const/4 v4, 0x2

    const/4 v5, 0x1

    filled-new-array {v5, v4}, [I

    move-result-object v5

    move v6, v2

    :goto_99
    if-ge v6, v4, :cond_b3

    aget v7, v5, v6

    .line 514
    invoke-virtual {v0, v7}, Landroid/app/WallpaperManager;->getWallpaperInfo(I)Landroid/app/WallpaperInfo;

    move-result-object v7

    .line 515
    if-eqz v7, :cond_b0

    invoke-virtual {v7}, Landroid/app/WallpaperInfo;->getPackageName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {p1, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_b0

    const-string p0, "wallpaper"
    :try_end_af
    .catchall {:try_start_8e .. :try_end_af} :catchall_b4

    return-object p0

    .line 513
    :cond_b0
    add-int/lit8 v6, v6, 0x1

    goto :goto_99

    .line 518
    :cond_b3
    goto :goto_b5

    .line 517
    :catchall_b4
    move-exception v0

    .line 520
    :goto_b5
    :try_start_b5
    const-class v0, Landroid/content/pm/PackageManager;

    const-string v4, "isPackageStateProtected"

    const-class v5, Ljava/lang/String;

    sget-object v6, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v5, v6}, [Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {v0, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 521
    sget-object v4, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v5

    div-int/2addr p2, v1

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    filled-new-array {p1, p2}, [Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {v0, v5, p2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {v4, p2}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_e1

    const-string p0, "protected package"
    :try_end_e0
    .catchall {:try_start_b5 .. :try_end_e0} :catchall_e2

    return-object p0

    .line 523
    :cond_e1
    goto :goto_e3

    .line 522
    :catchall_e2
    move-exception v0

    .line 525
    :goto_e3
    :try_start_e3
    invoke-static {p0}, Landroid/accounts/AccountManager;->get(Landroid/content/Context;)Landroid/accounts/AccountManager;

    move-result-object p2

    invoke-virtual {p2}, Landroid/accounts/AccountManager;->getAuthenticatorTypes()[Landroid/accounts/AuthenticatorDescription;

    move-result-object p2

    array-length v0, p2

    :goto_ec
    if-ge v2, v0, :cond_163

    aget-object v1, p2, v2

    .line 526
    iget-object v4, v1, Landroid/accounts/AuthenticatorDescription;->packageName:Ljava/lang/String;

    invoke-virtual {p1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_160

    iget-object v4, v1, Landroid/accounts/AuthenticatorDescription;->type:Ljava/lang/String;

    if-nez v4, :cond_fd

    goto :goto_160

    .line 527
    :cond_fd
    const-string v4, "content://com.android.contacts/raw_contacts"

    invoke-static {v4}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v4

    invoke-virtual {v4}, Landroid/net/Uri;->buildUpon()Landroid/net/Uri$Builder;

    move-result-object v4

    const-string v5, "limit"

    const-string v6, "1"

    invoke-virtual {v4, v5, v6}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v4

    invoke-virtual {v4}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    move-result-object v6

    .line 528
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v5

    const-string v4, "_id"

    filled-new-array {v4}, [Ljava/lang/String;

    move-result-object v7

    const-string v8, "account_type = ? "

    iget-object v4, v1, Landroid/accounts/AuthenticatorDescription;->type:Ljava/lang/String;

    filled-new-array {v4}, [Ljava/lang/String;

    move-result-object v9

    const/4 v10, 0x0

    invoke-virtual/range {v5 .. v10}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v4
    :try_end_12a
    .catchall {:try_start_e3 .. :try_end_12a} :catchall_164

    .line 529
    if-eqz v4, :cond_15b

    :try_start_12c
    invoke-interface {v4}, Landroid/database/Cursor;->getCount()I

    move-result v5

    if-lez v5, :cond_15b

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
    :try_end_147
    .catchall {:try_start_12c .. :try_end_147} :catchall_14d

    .line 530
    if-eqz v4, :cond_14c

    :try_start_149
    invoke-interface {v4}, Landroid/database/Cursor;->close()V
    :try_end_14c
    .catchall {:try_start_149 .. :try_end_14c} :catchall_164

    .line 529
    :cond_14c
    return-object p0

    .line 528
    :catchall_14d
    move-exception v0

    move-object p0, v0

    if-eqz v4, :cond_15a

    :try_start_151
    invoke-interface {v4}, Landroid/database/Cursor;->close()V
    :try_end_154
    .catchall {:try_start_151 .. :try_end_154} :catchall_155

    goto :goto_15a

    :catchall_155
    move-exception v0

    move-object p1, v0

    :try_start_157
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_15a
    :goto_15a
    throw p0

    .line 530
    :cond_15b
    if-eqz v4, :cond_160

    invoke-interface {v4}, Landroid/database/Cursor;->close()V
    :try_end_160
    .catchall {:try_start_157 .. :try_end_160} :catchall_164

    .line 525
    :cond_160
    :goto_160
    add-int/lit8 v2, v2, 0x1

    goto :goto_ec

    .line 533
    :cond_163
    goto :goto_165

    .line 532
    :catchall_164
    move-exception v0

    .line 534
    :goto_165
    return-object v3
.end method

.method private static remember(Landroid/content/Context;Ljava/lang/String;I)V
    .registers 5

    .line 378
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "k4_unrestricted_before_sleep:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p2

    invoke-static {p0, v0, p2}, Landroid/provider/Settings$Global;->putString(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Z
    :try_end_1e
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_1e} :catch_1f

    .line 381
    goto :goto_38

    .line 379
    :catch_1f
    move-exception p0

    .line 380
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "remembering Unrestricted "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "RestrictListFilter"

    invoke-static {p2, p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 382
    :goto_38
    return-void
.end method

.method private static restoreExemption(Ljava/lang/String;)V
    .registers 6

    .line 366
    const/4 v0, 0x0

    move v1, v0

    :goto_2
    const/4 v2, 0x3

    if-ge v1, v2, :cond_30

    .line 367
    invoke-static {}, Lcom/samsung/android/sm/battery/ui/setting/RestrictListFilter;->deviceIdle()Ljava/lang/Object;

    move-result-object v2

    .line 368
    const-string v3, "getUserPowerWhitelist"

    new-array v4, v0, [Ljava/lang/Object;

    invoke-static {v2, v3, v4}, Lcom/samsung/android/sm/battery/ui/setting/RestrictListFilter;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [Ljava/lang/String;

    .line 369
    if-nez v3, :cond_16

    goto :goto_2d

    .line 370
    :cond_16
    invoke-static {v3}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    invoke-interface {v3, p0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_21

    return-void

    .line 371
    :cond_21
    const/4 v3, 0x2

    if-ge v1, v3, :cond_2d

    const-string v3, "addPowerSaveWhitelistApp"

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object v4

    invoke-static {v2, v3, v4}, Lcom/samsung/android/sm/battery/ui/setting/RestrictListFilter;->call(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 366
    :cond_2d
    :goto_2d
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 373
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

    .line 374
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

    .line 540
    :try_start_0
    const-string v0, "role"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 541
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "getRoleHolders"

    const-class v2, Ljava/lang/String;

    filled-new-array {v2}, [Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 542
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

    .line 543
    :catchall_26
    move-exception p0

    .line 544
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    return-object p0
.end method

.method private static declared-synchronized worker()Ljava/util/concurrent/ExecutorService;
    .registers 2

    const-class v0, Lcom/samsung/android/sm/battery/ui/setting/RestrictListFilter;

    monitor-enter v0

    .line 124
    :try_start_3
    sget-object v1, Lcom/samsung/android/sm/battery/ui/setting/RestrictListFilter;->sWorker:Ljava/util/concurrent/ExecutorService;

    if-nez v1, :cond_d

    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v1

    sput-object v1, Lcom/samsung/android/sm/battery/ui/setting/RestrictListFilter;->sWorker:Ljava/util/concurrent/ExecutorService;

    .line 125
    :cond_d
    sget-object v1, Lcom/samsung/android/sm/battery/ui/setting/RestrictListFilter;->sWorker:Ljava/util/concurrent/ExecutorService;
    :try_end_f
    .catchall {:try_start_3 .. :try_end_f} :catchall_11

    monitor-exit v0

    return-object v1

    .line 123
    :catchall_11
    move-exception v1

    :try_start_12
    monitor-exit v0
    :try_end_13
    .catchall {:try_start_12 .. :try_end_13} :catchall_11

    throw v1
.end method
