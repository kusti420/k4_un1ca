.class final Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs;
.super Ljava/lang/Object;
.source "ShoalDialogs.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$Opener;,
        Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;,
        Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$EyeAction;
    }
.end annotation


# static fields
.field static final BLUETOOTH:Ljava/lang/String; = "Bluetooth"

.field private static final DENIED:I = 0x0

.field static final DND:Ljava/lang/String; = "Dnd"

.field static final EXTRA_DIM:Ljava/lang/String; = "ReduceBrightColors"

.field static final EYE_COMFORT:Ljava/lang/String; = "BlueLightFilter"

.field private static final FIELDS:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/reflect/Field;",
            ">;"
        }
    .end annotation
.end field

.field static final MOBILE_DATA:Ljava/lang/String; = "MobileData"

.field private static final NIGHT_AUTO:I = 0x0

.field private static final NIGHT_CUSTOM:I = 0x3

.field private static final NIGHT_NO:I = 0x1

.field private static final NIGHT_YES:I = 0x2

.field private static final READY:I = 0x1

.field static final ROTATION:Ljava/lang/String; = "RotationLock"

.field private static final UNLOCK:I = 0x2

.field static final WIFI:Ljava/lang/String; = "Wifi"

.field private static final sCustomSchedules:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 100
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs;->sCustomSchedules:Ljava/util/HashMap;

    .line 377
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs;->FIELDS:Ljava/util/HashMap;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static canConfigure(Ljava/lang/Object;Ljava/lang/String;)Z
    .registers 6

    .line 349
    const/4 v0, 0x0

    if-nez p0, :cond_4

    return v0

    .line 351
    :cond_4
    :try_start_4
    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    new-array v3, v0, [Ljava/lang/Class;

    invoke-virtual {v2, p1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    new-array v3, v0, [Ljava/lang/Object;

    invoke-virtual {v2, p0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result p0
    :try_end_1a
    .catchall {:try_start_4 .. :try_end_1a} :catchall_1b

    return p0

    .line 352
    :catchall_1b
    move-exception p0

    .line 353
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "internet dialog: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v1, "ShoalQs"

    invoke-static {v1, p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 354
    return v0
.end method

.method static component()Ljava/lang/Object;
    .registers 6

    .line 387
    const/4 v0, 0x0

    :try_start_1
    const-string v1, "com.android.systemui.SystemUIAppComponentFactoryBase"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const-string v2, "systemUIInitializer"

    .line 388
    invoke-virtual {v1, v2}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 389
    if-nez v1, :cond_14

    return-object v0

    .line 391
    :cond_14
    const-string v2, "com.android.systemui.SystemUIInitializer"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    const-string v3, "getSysUIComponent"

    const/4 v4, 0x0

    new-array v5, v4, [Ljava/lang/Class;

    invoke-virtual {v2, v3, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    new-array v3, v4, [Ljava/lang/Object;

    invoke-virtual {v2, v1, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_29
    .catchall {:try_start_1 .. :try_end_29} :catchall_2a

    return-object v0

    .line 392
    :catchall_2a
    move-exception v1

    .line 393
    const-string v2, "ShoalQs"

    const-string v3, "SystemUI component"

    invoke-static {v2, v3, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 394
    return-object v0
.end method

.method static cycleTap(Landroid/view/View;Lcom/android/systemui/plugins/qs/QSTile;)Z
    .registers 13

    .line 110
    const/4 v0, 0x0

    :try_start_1
    invoke-interface {p1}, Lcom/android/systemui/plugins/qs/QSTile;->getTileSpec()Ljava/lang/String;

    move-result-object v1
    :try_end_5
    .catchall {:try_start_1 .. :try_end_5} :catchall_e2

    .line 113
    nop

    .line 115
    :try_start_6
    const-string v2, "BlueLightFilter"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const/4 v3, 0x1

    if-eqz v2, :cond_35

    .line 116
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;->capture(Landroid/content/Context;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;

    move-result-object v2

    .line 117
    if-nez v2, :cond_1a

    return v0

    .line 118
    :cond_1a
    iget-object v4, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;->context:Landroid/content/Context;

    invoke-virtual {v4}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4

    invoke-static {v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->eyeComfortMode(Landroid/content/ContentResolver;)I

    move-result v4

    .line 119
    invoke-virtual {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;->active()Z

    move-result v5

    if-nez v5, :cond_2b

    return v3

    .line 120
    :cond_2b
    if-nez v4, :cond_2f

    move v4, v3

    goto :goto_30

    :cond_2f
    move v4, v0

    :goto_30
    const/4 v5, 0x0

    invoke-static {p0, p1, v4, v2, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->eyeComfortSetMode(Landroid/view/View;Lcom/android/systemui/plugins/qs/QSTile;ILcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;Ljava/lang/Runnable;)V

    .line 121
    return v3

    .line 123
    :cond_35
    const-string v2, "UiModeNight"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_c1

    .line 126
    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs;->nightChangeAllowed(Lcom/android/systemui/plugins/qs/QSTile;)Z

    move-result p1

    if-nez p1, :cond_44

    return v0

    .line 127
    :cond_44
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    const-class v2, Landroid/app/UiModeManager;

    invoke-virtual {p1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/app/UiModeManager;

    .line 128
    if-nez p1, :cond_53

    return v0

    .line 129
    :cond_53
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;->capture(Landroid/content/Context;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;

    move-result-object p0

    .line 130
    if-nez p0, :cond_5e

    return v0

    .line 131
    :cond_5e
    invoke-virtual {p1}, Landroid/app/UiModeManager;->getNightMode()I

    move-result v2

    .line 132
    const/4 v4, 0x3

    const/4 v5, 0x2

    if-eqz v2, :cond_6f

    if-ne v2, v4, :cond_69

    goto :goto_6f

    .line 133
    :cond_69
    if-ne v2, v5, :cond_6d

    move v6, v3

    goto :goto_70

    :cond_6d
    move v6, v0

    goto :goto_70

    .line 132
    :cond_6f
    :goto_6f
    move v6, v5

    .line 134
    :goto_70
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;->active()Z

    move-result v7

    if-nez v7, :cond_77

    return v3

    .line 135
    :cond_77
    if-ne v2, v4, :cond_8a

    sget-object v7, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs;->sCustomSchedules:Ljava/util/HashMap;

    iget v8, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;->id:I

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    iget-wide v9, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;->serial:J

    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    invoke-virtual {v7, v8, v9}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 136
    :cond_8a
    if-nez v2, :cond_97

    sget-object v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs;->sCustomSchedules:Ljava/util/HashMap;

    iget v7, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;->id:I

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v2, v7}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 137
    :cond_97
    invoke-static {v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSteps;->nextNightMode(I)I

    move-result v2

    .line 138
    if-ne v2, v3, :cond_9f

    move v4, v5

    goto :goto_bd

    :cond_9f
    if-nez v2, :cond_a3

    move v4, v3

    goto :goto_bd

    .line 139
    :cond_a3
    iget-wide v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;->serial:J

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    sget-object v5, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs;->sCustomSchedules:Ljava/util/HashMap;

    iget p0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;->id:I

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-virtual {v5, p0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/lang/Long;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_bc

    goto :goto_bd

    :cond_bc
    move v4, v0

    .line 138
    :goto_bd
    invoke-virtual {p1, v4}, Landroid/app/UiModeManager;->setNightMode(I)V
    :try_end_c0
    .catchall {:try_start_6 .. :try_end_c0} :catchall_c2

    .line 140
    return v3

    .line 144
    :cond_c1
    goto :goto_e1

    .line 142
    :catchall_c2
    move-exception p0

    .line 143
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "three-state tap "

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, ": the tile\'s own click instead"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v1, "ShoalQs"

    invoke-static {v1, p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 145
    :goto_e1
    return v0

    .line 111
    :catchall_e2
    move-exception p0

    .line 112
    return v0
.end method

.method static dependency(Ljava/lang/String;)Ljava/lang/Object;
    .registers 5

    .line 422
    const/4 v0, 0x0

    :try_start_1
    sget-object v1, Lcom/android/systemui/Dependency;->sDependency:Lcom/android/systemui/Dependency;

    .line 423
    if-eqz v1, :cond_d

    invoke-static {p0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/android/systemui/Dependency;->getDependencyInner(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_d
    .catchall {:try_start_1 .. :try_end_d} :catchall_e

    :cond_d
    return-object v0

    .line 424
    :catchall_e
    move-exception v1

    .line 425
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Dependency "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v2, "ShoalQs"

    invoke-static {v2, p0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 426
    return-object v0
.end method

.method private static eyeAccess(Landroid/content/Context;Lcom/android/systemui/plugins/qs/QSTile;)I
    .registers 4

    .line 179
    const/4 v0, 0x0

    :try_start_1
    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs;->settingsAllowed(Lcom/android/systemui/plugins/qs/QSTile;)Z

    move-result p1

    if-nez p1, :cond_8

    return v0

    .line 180
    :cond_8
    const-class p1, Landroid/app/KeyguardManager;

    invoke-virtual {p0, p1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/KeyguardManager;

    .line 181
    if-nez p0, :cond_13

    return v0

    .line 182
    :cond_13
    invoke-virtual {p0}, Landroid/app/KeyguardManager;->isKeyguardLocked()Z

    move-result p1

    if-eqz p1, :cond_27

    invoke-virtual {p0}, Landroid/app/KeyguardManager;->isDeviceLocked()Z

    move-result p0

    if-eqz p0, :cond_27

    invoke-static {}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs;->lockFunctions()Z

    move-result p0
    :try_end_23
    .catchall {:try_start_1 .. :try_end_23} :catchall_29

    if-eqz p0, :cond_27

    const/4 p0, 0x2

    goto :goto_28

    :cond_27
    const/4 p0, 0x1

    :goto_28
    return p0

    .line 183
    :catchall_29
    move-exception p0

    .line 184
    const-string p1, "ShoalQs"

    const-string v1, "eye comfort access"

    invoke-static {p1, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 185
    return v0
.end method

.method static eyeReady(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;Lcom/android/systemui/plugins/qs/QSTile;)Z
    .registers 3

    .line 190
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;->active()Z

    move-result v0

    if-eqz v0, :cond_10

    iget-object p0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;->context:Landroid/content/Context;

    invoke-static {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs;->eyeAccess(Landroid/content/Context;Lcom/android/systemui/plugins/qs/QSTile;)I

    move-result p0

    const/4 p1, 0x1

    if-ne p0, p1, :cond_10

    goto :goto_11

    :cond_10
    const/4 p1, 0x0

    :goto_11
    return p1
.end method

.method private static gated(Landroid/view/View;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$Opener;)Z
    .registers 8

    .line 275
    const-string v0, "ShoalQs"

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;->capture(Landroid/content/Context;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;

    move-result-object p0

    .line 276
    const/4 v1, 0x0

    if-nez p0, :cond_e

    return v1

    .line 277
    :cond_e
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;->context:Landroid/content/Context;

    .line 280
    :try_start_10
    const-class v3, Landroid/app/KeyguardManager;

    invoke-virtual {v2, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/app/KeyguardManager;

    .line 281
    if-nez v3, :cond_1b

    return v1

    .line 282
    :cond_1b
    invoke-virtual {v3}, Landroid/app/KeyguardManager;->isKeyguardLocked()Z

    move-result v4

    const/4 v5, 0x1

    if-eqz v4, :cond_30

    invoke-virtual {v3}, Landroid/app/KeyguardManager;->isDeviceLocked()Z

    move-result v3

    if-eqz v3, :cond_30

    invoke-static {}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs;->lockFunctions()Z

    move-result v3
    :try_end_2c
    .catchall {:try_start_10 .. :try_end_2c} :catchall_5a

    if-eqz v3, :cond_30

    move v3, v5

    goto :goto_31

    :cond_30
    move v3, v1

    .line 286
    :goto_31
    nop

    .line 287
    if-nez v3, :cond_42

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;->active()Z

    move-result p0

    if-eqz p0, :cond_41

    invoke-interface {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$Opener;->open()Z

    move-result p0

    if-eqz p0, :cond_41

    move v1, v5

    :cond_41
    return v1

    .line 288
    :cond_42
    const/4 v3, 0x0

    invoke-static {v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileActions;->starter(Lcom/android/systemui/plugins/qs/QSTile;)Lcom/android/systemui/plugins/ActivityStarter;

    move-result-object v3

    .line 289
    if-nez v3, :cond_4a

    return v1

    .line 291
    :cond_4a
    :try_start_4a
    new-instance v4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$$ExternalSyntheticLambda3;

    invoke-direct {v4, p0, v2, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$$ExternalSyntheticLambda3;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;Landroid/content/Context;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$Opener;)V

    invoke-interface {v3, v4}, Lcom/android/systemui/plugins/ActivityStarter;->postQSRunnableDismissingKeyguard(Ljava/lang/Runnable;)V
    :try_end_52
    .catchall {:try_start_4a .. :try_end_52} :catchall_53

    .line 301
    return v5

    .line 302
    :catchall_53
    move-exception p0

    .line 303
    const-string p1, "dialog: unlock first"

    invoke-static {v0, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 304
    return v1

    .line 283
    :catchall_5a
    move-exception p0

    .line 284
    const-string p1, "dialog: keyguard state"

    invoke-static {v0, p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 285
    return v1
.end method

.method static handles(Ljava/lang/String;)Z
    .registers 2

    .line 54
    const-string v0, "Wifi"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_43

    const-string v0, "MobileData"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_43

    const-string v0, "Bluetooth"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_43

    const-string v0, "Dnd"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_43

    .line 55
    const-string v0, "dnd"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_43

    const-string v0, "BlueLightFilter"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_43

    const-string v0, "ReduceBrightColors"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_43

    const-string v0, "RotationLock"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_41

    goto :goto_43

    :cond_41
    const/4 p0, 0x0

    goto :goto_44

    :cond_43
    :goto_43
    const/4 p0, 0x1

    .line 54
    :goto_44
    return p0
.end method

.method private static internet(Landroid/view/View;)Z
    .registers 12

    .line 324
    const-string v0, "internet dialog"

    const-string v1, "ShoalQs"

    const-string v2, "internetDialogManagerProvider"

    invoke-static {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs;->provided(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    .line 325
    const/4 v3, 0x0

    if-nez v2, :cond_e

    return v3

    .line 327
    :cond_e
    const-string v4, "provideAccessPointControllerImplProvider"

    invoke-static {v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs;->provided(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    .line 328
    const-string v5, "canConfigMobileData"

    invoke-static {v4, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs;->canConfigure(Ljava/lang/Object;Ljava/lang/String;)Z

    move-result v5

    .line 329
    const-string v6, "canConfigWifi"

    invoke-static {v4, v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs;->canConfigure(Ljava/lang/Object;Ljava/lang/String;)Z

    move-result v4

    .line 331
    :try_start_20
    const-string v6, "com.android.systemui.qs.tiles.dialog.InternetDialogManager"

    invoke-static {v6}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v6

    const-string v7, "create"

    sget-object v8, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    sget-object v9, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const-class v10, Lcom/android/systemui/animation/Expandable;

    filled-new-array {v8, v9, v10}, [Ljava/lang/Class;

    move-result-object v8

    .line 332
    invoke-virtual {v6, v7, v8}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v6
    :try_end_36
    .catchall {:try_start_20 .. :try_end_36} :catchall_65

    .line 334
    :try_start_36
    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v7

    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v8

    invoke-static {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileActions;->expandable(Landroid/view/View;)Lcom/android/systemui/animation/Expandable;

    move-result-object p0

    filled-new-array {v7, v8, p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v6, v2, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_49
    .catchall {:try_start_36 .. :try_end_49} :catchall_4a

    .line 339
    goto :goto_60

    .line 335
    :catchall_4a
    move-exception p0

    .line 337
    :try_start_4b
    const-string v7, "internet dialog from the tile failed, plain show"

    invoke-static {v1, v7, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 338
    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    const/4 v5, 0x0

    filled-new-array {p0, v4, v5}, [Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v6, v2, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 340
    :goto_60
    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_63
    .catchall {:try_start_4b .. :try_end_63} :catchall_65

    .line 341
    const/4 p0, 0x1

    return p0

    .line 342
    :catchall_65
    move-exception p0

    .line 343
    invoke-static {v1, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 344
    return v3
.end method

.method static synthetic lambda$gated$0(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;Landroid/content/Context;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$Opener;)V
    .registers 3

    .line 293
    :try_start_0
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;->active()Z

    move-result p0

    if-nez p0, :cond_7

    return-void

    .line 294
    :cond_7
    const-class p0, Landroid/app/KeyguardManager;

    invoke-virtual {p1, p0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/KeyguardManager;

    .line 295
    if-eqz p0, :cond_28

    invoke-virtual {p0}, Landroid/app/KeyguardManager;->isKeyguardLocked()Z

    move-result p1

    if-eqz p1, :cond_24

    invoke-virtual {p0}, Landroid/app/KeyguardManager;->isDeviceLocked()Z

    move-result p0

    if-eqz p0, :cond_24

    invoke-static {}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs;->lockFunctions()Z

    move-result p0

    if-eqz p0, :cond_24

    goto :goto_28

    .line 296
    :cond_24
    invoke-interface {p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$Opener;->open()Z
    :try_end_27
    .catchall {:try_start_0 .. :try_end_27} :catchall_29

    .line 299
    goto :goto_31

    .line 295
    :cond_28
    :goto_28
    return-void

    .line 297
    :catchall_29
    move-exception p0

    .line 298
    const-string p1, "ShoalQs"

    const-string p2, "dialog after unlock"

    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 300
    :goto_31
    return-void
.end method

.method static synthetic lambda$longPress$0(Landroid/view/View;)Z
    .registers 1

    .line 71
    invoke-static {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs;->internet(Landroid/view/View;)Z

    move-result p0

    return p0
.end method

.method static synthetic lambda$longPress$1(Landroid/view/View;Lcom/android/systemui/plugins/qs/QSTile;)Z
    .registers 2

    .line 73
    invoke-static {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDetailDialog;->show(Landroid/view/View;Lcom/android/systemui/plugins/qs/QSTile;)Z

    move-result p0

    return p0
.end method

.method static synthetic lambda$requestEyeChange$0(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;Lcom/android/systemui/plugins/qs/QSTile;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$EyeAction;)V
    .registers 3

    .line 261
    :try_start_0
    invoke-static {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs;->eyeReady(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;Lcom/android/systemui/plugins/qs/QSTile;)Z

    move-result p1

    if-eqz p1, :cond_9

    invoke-interface {p2, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$EyeAction;->open(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;)Z
    :try_end_9
    .catchall {:try_start_0 .. :try_end_9} :catchall_a

    .line 264
    :cond_9
    goto :goto_12

    .line 262
    :catchall_a
    move-exception p0

    .line 263
    const-string p1, "ShoalQs"

    const-string p2, "eye comfort after unlock"

    invoke-static {p1, p2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 265
    :goto_12
    return-void
.end method

.method private static lockFunctions()Z
    .registers 6

    .line 311
    const-string v0, "isLockFunctionsEnabled"

    const-string v1, "com.android.systemui.util.SettingsHelper"

    const/4 v2, 0x1

    :try_start_5
    invoke-static {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs;->dependency(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    .line 312
    if-nez v3, :cond_c

    return v2

    .line 313
    :cond_c
    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const/4 v4, 0x0

    new-array v5, v4, [Ljava/lang/Class;

    invoke-virtual {v1, v0, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v5, v4, [Ljava/lang/Object;

    .line 314
    invoke-virtual {v1, v3, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 315
    instance-of v3, v1, Ljava/lang/Boolean;

    if-eqz v3, :cond_2b

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0
    :try_end_27
    .catchall {:try_start_5 .. :try_end_27} :catchall_2c

    if-eqz v0, :cond_2a

    goto :goto_2b

    :cond_2a
    move v2, v4

    :cond_2b
    :goto_2b
    return v2

    .line 316
    :catchall_2c
    move-exception v1

    .line 317
    const-string v3, "ShoalQs"

    invoke-static {v3, v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 318
    return v2
.end method

.method static longPress(Landroid/view/View;Lcom/android/systemui/plugins/qs/QSTile;)Z
    .registers 6

    .line 62
    const/4 v0, 0x0

    :try_start_1
    invoke-interface {p1}, Lcom/android/systemui/plugins/qs/QSTile;->getTileSpec()Ljava/lang/String;

    move-result-object v1
    :try_end_5
    .catchall {:try_start_1 .. :try_end_5} :catchall_c5

    .line 65
    nop

    .line 66
    if-eqz v1, :cond_c4

    invoke-static {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs;->handles(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_10

    goto/16 :goto_c4

    .line 68
    :cond_10
    :try_start_10
    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v2

    sparse-switch v2, :sswitch_data_c8

    :cond_17
    goto :goto_68

    :sswitch_18
    const-string v2, "RotationLock"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_17

    const/4 v2, 0x7

    goto :goto_69

    :sswitch_22
    const-string v2, "BlueLightFilter"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_17

    const/4 v2, 0x5

    goto :goto_69

    :sswitch_2c
    const-string v2, "ReduceBrightColors"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_17

    const/4 v2, 0x6

    goto :goto_69

    :sswitch_36
    const-string v2, "Wifi"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_17

    move v2, v0

    goto :goto_69

    :sswitch_40
    const-string v2, "dnd"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_17

    const/4 v2, 0x4

    goto :goto_69

    :sswitch_4a
    const-string v2, "Dnd"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_17

    const/4 v2, 0x3

    goto :goto_69

    :sswitch_54
    const-string v2, "MobileData"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_17

    const/4 v2, 0x1

    goto :goto_69

    :sswitch_5e
    const-string v2, "Bluetooth"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_17

    const/4 v2, 0x2

    goto :goto_69

    :goto_68
    const/4 v2, -0x1

    :goto_69
    packed-switch v2, :pswitch_data_ea

    .line 86
    return v0

    .line 82
    :pswitch_6d
    new-instance v2, Landroid/content/Intent;

    const-string v3, "android.settings.AUTO_ROTATE_SETTINGS"

    invoke-direct {v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 83
    const/high16 v3, 0x10000000

    invoke-virtual {v2, v3}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object v2

    const-string v3, "auto rotate settings"

    .line 82
    invoke-static {p0, p1, v2, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileActions;->startIntent(Landroid/view/View;Lcom/android/systemui/plugins/qs/QSTile;Landroid/content/Intent;Ljava/lang/String;)Z

    move-result p0

    return p0

    .line 80
    :pswitch_81
    invoke-static {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->extraDim(Landroid/view/View;Lcom/android/systemui/plugins/qs/QSTile;)Z

    move-result p0

    return p0

    .line 78
    :pswitch_86
    invoke-static {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->nightLight(Landroid/view/View;Lcom/android/systemui/plugins/qs/QSTile;)Z

    move-result p0

    return p0

    .line 76
    :pswitch_8b
    invoke-static {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs;->modes(Landroid/view/View;)Z

    move-result p0

    return p0

    .line 73
    :pswitch_90
    new-instance v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$$ExternalSyntheticLambda1;

    invoke-direct {v2, p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$$ExternalSyntheticLambda1;-><init>(Landroid/view/View;Lcom/android/systemui/plugins/qs/QSTile;)V

    invoke-static {p0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs;->gated(Landroid/view/View;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$Opener;)Z

    move-result p0

    return p0

    .line 71
    :pswitch_9a
    new-instance p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$$ExternalSyntheticLambda0;

    invoke-direct {p1, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$$ExternalSyntheticLambda0;-><init>(Landroid/view/View;)V

    invoke-static {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs;->gated(Landroid/view/View;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$Opener;)Z

    move-result p0
    :try_end_a3
    .catchall {:try_start_10 .. :try_end_a3} :catchall_a4

    return p0

    .line 88
    :catchall_a4
    move-exception p0

    .line 89
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "dialog for "

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, " failed"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v1, "ShoalQs"

    invoke-static {v1, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 90
    return v0

    .line 66
    :cond_c4
    :goto_c4
    return v0

    .line 63
    :catchall_c5
    move-exception p0

    .line 64
    return v0

    nop

    :sswitch_data_c8
    .sparse-switch
        -0x13331d72 -> :sswitch_5e
        -0x7a05074 -> :sswitch_54
        0x10cfa -> :sswitch_4a
        0x1851a -> :sswitch_40
        0x292335 -> :sswitch_36
        0x3234d1b0 -> :sswitch_2c
        0x35e29754 -> :sswitch_22
        0x6d58ade9 -> :sswitch_18
    .end sparse-switch

    :pswitch_data_ea
    .packed-switch 0x0
        :pswitch_9a
        :pswitch_9a
        :pswitch_90
        :pswitch_8b
        :pswitch_8b
        :pswitch_86
        :pswitch_81
        :pswitch_6d
    .end packed-switch
.end method

.method private static modes(Landroid/view/View;)Z
    .registers 7

    .line 360
    const-string p0, "modes dialog"

    const-string v0, "ShoalQs"

    const-string v1, "modesDialogDelegateProvider"

    invoke-static {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs;->provided(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    .line 361
    const/4 v2, 0x0

    if-nez v1, :cond_e

    return v2

    .line 363
    :cond_e
    :try_start_e
    const-string v3, "com.android.systemui.statusbar.policy.ui.dialog.ModesDialogDelegate"

    invoke-static {v3}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    const-string v4, "createDialog"

    new-array v5, v2, [Ljava/lang/Class;

    .line 364
    invoke-virtual {v3, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    new-array v4, v2, [Ljava/lang/Object;

    invoke-virtual {v3, v1, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 365
    instance-of v3, v1, Landroid/app/Dialog;

    if-nez v3, :cond_27

    return v2

    .line 366
    :cond_27
    check-cast v1, Landroid/app/Dialog;

    invoke-virtual {v1}, Landroid/app/Dialog;->show()V

    .line 367
    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2f
    .catchall {:try_start_e .. :try_end_2f} :catchall_31

    .line 368
    const/4 p0, 0x1

    return p0

    .line 369
    :catchall_31
    move-exception v1

    .line 370
    invoke-static {v0, p0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 371
    return v2
.end method

.method private static nightChangeAllowed(Lcom/android/systemui/plugins/qs/QSTile;)Z
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/ReflectiveOperationException;
        }
    .end annotation

    .line 166
    invoke-interface {p0}, Lcom/android/systemui/plugins/qs/QSTile;->getClass()Ljava/lang/Class;

    move-result-object v0

    .line 167
    invoke-static {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs;->settingsAllowed(Lcom/android/systemui/plugins/qs/QSTile;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_45

    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    new-array v3, v2, [Ljava/lang/Class;

    .line 168
    const-string v4, "isPowerSavingAndTurnOnDarkModeEnabled"

    invoke-virtual {v0, v4, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    new-array v4, v2, [Ljava/lang/Object;

    invoke-virtual {v3, p0, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_45

    .line 169
    const-string v1, "mIsNeedToBlockOnClick"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/reflect/Field;->getBoolean(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_45

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    new-array v3, v2, [Ljava/lang/Class;

    .line 170
    const-string v4, "canChangeNightMode"

    invoke-virtual {v0, v4, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v3, v2, [Ljava/lang/Object;

    invoke-virtual {v0, p0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_45

    const/4 v2, 0x1

    goto :goto_46

    :cond_45
    nop

    .line 167
    :goto_46
    return v2
.end method

.method static provided(Ljava/lang/String;)Ljava/lang/Object;
    .registers 6

    .line 400
    const/4 v0, 0x0

    :try_start_1
    invoke-static {}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs;->component()Ljava/lang/Object;

    move-result-object v1

    .line 401
    if-nez v1, :cond_8

    return-object v0

    .line 403
    :cond_8
    sget-object v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs;->FIELDS:Ljava/util/HashMap;

    monitor-enter v2
    :try_end_b
    .catchall {:try_start_1 .. :try_end_b} :catchall_35

    .line 404
    :try_start_b
    sget-object v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs;->FIELDS:Ljava/util/HashMap;

    invoke-virtual {v3, p0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/reflect/Field;

    .line 405
    if-nez v3, :cond_22

    .line 406
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3, p0}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    .line 407
    sget-object v4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs;->FIELDS:Ljava/util/HashMap;

    invoke-virtual {v4, p0, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 409
    :cond_22
    monitor-exit v2
    :try_end_23
    .catchall {:try_start_b .. :try_end_23} :catchall_32

    .line 410
    :try_start_23
    invoke-virtual {v3, v1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 412
    instance-of v2, v1, Ljavax/inject/Provider;

    if-eqz v2, :cond_31

    check-cast v1, Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v0
    :try_end_31
    .catchall {:try_start_23 .. :try_end_31} :catchall_35

    :cond_31
    return-object v0

    .line 409
    :catchall_32
    move-exception v1

    :try_start_33
    monitor-exit v2
    :try_end_34
    .catchall {:try_start_33 .. :try_end_34} :catchall_32

    :try_start_34
    throw v1
    :try_end_35
    .catchall {:try_start_34 .. :try_end_35} :catchall_35

    .line 413
    :catchall_35
    move-exception v1

    .line 414
    const-string v2, "ShoalQs"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "SystemUI component: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 415
    return-object v0
.end method

.method static requestEyeChange(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;Lcom/android/systemui/plugins/qs/QSTile;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$EyeAction;)Z
    .registers 7

    .line 252
    const/4 v0, 0x0

    if-nez p0, :cond_4

    return v0

    .line 253
    :cond_4
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;->context:Landroid/content/Context;

    invoke-static {v1, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs;->eyeAccess(Landroid/content/Context;Lcom/android/systemui/plugins/qs/QSTile;)I

    move-result v1

    .line 254
    const/4 v2, 0x1

    if-ne v1, v2, :cond_1b

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;->active()Z

    move-result p1

    if-eqz p1, :cond_1a

    invoke-interface {p2, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$EyeAction;->open(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;)Z

    move-result p0

    if-eqz p0, :cond_1a

    move v0, v2

    :cond_1a
    return v0

    .line 255
    :cond_1b
    const/4 v3, 0x2

    if-eq v1, v3, :cond_1f

    return v0

    .line 257
    :cond_1f
    :try_start_1f
    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileActions;->starter(Lcom/android/systemui/plugins/qs/QSTile;)Lcom/android/systemui/plugins/ActivityStarter;

    move-result-object v1

    .line 258
    if-nez v1, :cond_26

    return v0

    .line 259
    :cond_26
    new-instance v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$$ExternalSyntheticLambda2;

    invoke-direct {v3, p0, p1, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$$ExternalSyntheticLambda2;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;Lcom/android/systemui/plugins/qs/QSTile;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$EyeAction;)V

    invoke-interface {v1, v3}, Lcom/android/systemui/plugins/ActivityStarter;->postQSRunnableDismissingKeyguard(Ljava/lang/Runnable;)V
    :try_end_2e
    .catchall {:try_start_1f .. :try_end_2e} :catchall_2f

    .line 266
    return v2

    .line 267
    :catchall_2f
    move-exception p0

    .line 268
    const-string p1, "ShoalQs"

    const-string p2, "eye comfort unlock"

    invoke-static {p1, p2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 269
    return v0
.end method

.method private static settingsAllowed(Lcom/android/systemui/plugins/qs/QSTile;)Z
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/ReflectiveOperationException;
        }
    .end annotation

    .line 156
    const/4 v0, 0x0

    if-eqz p0, :cond_12

    .line 157
    invoke-interface {p0}, Lcom/android/systemui/plugins/qs/QSTile;->getState()Lcom/android/systemui/plugins/qs/QSTile$State;

    move-result-object p0

    .line 158
    if-eqz p0, :cond_11

    iget v1, p0, Lcom/android/systemui/plugins/qs/QSTile$State;->state:I

    if-eqz v1, :cond_11

    iget-boolean p0, p0, Lcom/android/systemui/plugins/qs/QSTile$State;->disabledByPolicy:Z

    if-eqz p0, :cond_12

    :cond_11
    return v0

    .line 160
    :cond_12
    const-string p0, "com.android.systemui.knox.KnoxStateMonitor"

    invoke-static {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs;->dependency(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 161
    if-eqz p0, :cond_35

    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    new-array v3, v0, [Ljava/lang/Class;

    .line 162
    const-string v4, "isBlockedEdmSettingsChange$1"

    invoke-virtual {v2, v4, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    new-array v3, v0, [Ljava/lang/Object;

    invoke-virtual {v2, p0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 161
    invoke-virtual {v1, p0}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_35

    const/4 v0, 0x1

    :cond_35
    return v0
.end method
