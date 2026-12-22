.class final Lcom/android/systemui/volume/oneui/Hidden;
.super Ljava/lang/Object;
.source "Hidden.java"


# static fields
.field private static final DISABLE_BLUR_PROPERTY:Ljava/lang/String; = "persist.sysui.disableBlur"

.field static final TOUCHABLE_INSETS_REGION:I = 0x3

.field static final TYPE_VOLUME_OVERLAY:I = 0x7e4


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static addTrustedOverlayFlag(Landroid/view/Window;)V
    .registers 5

    .line 43
    :try_start_0
    const-class v0, Landroid/view/WindowManager$LayoutParams;

    const-string v1, "PRIVATE_FLAG_TRUSTED_OVERLAY"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v0

    .line 44
    const-class v1, Landroid/view/Window;

    const-string v2, "addPrivateFlags"

    sget-object v3, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v3}, [Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v1, p0, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_26
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_0 .. :try_end_26} :catch_27
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_26} :catch_27

    .line 47
    goto :goto_2d

    .line 45
    :catch_27
    move-exception p0

    .line 46
    const-string v0, "trusted overlay"

    invoke-static {v0, p0}, Lcom/android/systemui/volume/oneui/OneUiVolume;->logError(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 48
    :goto_2d
    return-void
.end method

.method static createBackgroundBlurDrawable(Landroid/view/View;FI)Landroid/graphics/drawable/Drawable;
    .registers 8

    .line 158
    const/4 v0, 0x0

    :try_start_1
    const-class v1, Landroid/view/View;

    const-string v2, "getViewRootImpl"

    const/4 v3, 0x0

    new-array v4, v3, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v2, v3, [Ljava/lang/Object;

    invoke-virtual {v1, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 159
    if-nez p0, :cond_15

    return-object v0

    .line 160
    :cond_15
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "createBackgroundBlurDrawable"

    new-array v4, v3, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v2, v3, [Ljava/lang/Object;

    invoke-virtual {v1, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 161
    instance-of v1, p0, Landroid/graphics/drawable/Drawable;

    if-nez v1, :cond_2c

    return-object v0

    .line 162
    :cond_2c
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "setCornerRadius"

    sget-object v3, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    filled-new-array {v3}, [Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v1, p0, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 163
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    const-string v1, "setBlurRadius"

    sget-object v2, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v2}, [Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {p1, p0, p2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 164
    check-cast p0, Landroid/graphics/drawable/Drawable;
    :try_end_64
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_1 .. :try_end_64} :catch_65
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_64} :catch_65

    return-object p0

    .line 165
    :catch_65
    move-exception p0

    .line 166
    return-object v0
.end method

.method static getBoundsInWindow(Landroid/view/View;Landroid/graphics/Rect;)V
    .registers 8

    .line 105
    const/4 v0, 0x0

    :try_start_1
    const-class v1, Landroid/view/View;

    const-string v2, "getBoundsInWindow"

    const-class v3, Landroid/graphics/Rect;

    sget-object v4, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    filled-new-array {v3, v4}, [Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    filled-new-array {p1, v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v1, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1c
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_1 .. :try_end_1c} :catch_1d
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1c} :catch_1d

    .line 110
    goto :goto_3a

    .line 106
    :catch_1d
    move-exception v1

    .line 107
    const/4 v1, 0x2

    new-array v1, v1, [I

    .line 108
    invoke-virtual {p0, v1}, Landroid/view/View;->getLocationInWindow([I)V

    .line 109
    aget v2, v1, v0

    const/4 v3, 0x1

    aget v4, v1, v3

    aget v0, v1, v0

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v5

    add-int/2addr v0, v5

    aget v1, v1, v3

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result p0

    add-int/2addr v1, p0

    invoke-virtual {p1, v2, v4, v0, v1}, Landroid/graphics/Rect;->set(IIII)V

    .line 111
    :goto_3a
    return-void
.end method

.method private static isBlurAllowed()Z
    .registers 4

    .line 129
    const/4 v0, 0x0

    :try_start_1
    const-class v1, Landroid/app/ActivityManager;

    const-string v2, "isHighEndGfx"

    new-array v3, v0, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v2, v0, [Ljava/lang/Object;

    const/4 v3, 0x0

    invoke-virtual {v1, v3, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1
    :try_end_18
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_1 .. :try_end_18} :catch_19
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_18} :catch_19

    .line 132
    goto :goto_1b

    .line 130
    :catch_19
    move-exception v1

    .line 131
    move v1, v0

    .line 133
    :goto_1b
    if-eqz v1, :cond_26

    const-string v1, "persist.sysui.disableBlur"

    invoke-static {v1, v0}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-nez v1, :cond_26

    const/4 v0, 0x1

    :cond_26
    return v0
.end method

.method static isBlurCurrentlySupported(Landroid/content/Context;)Z
    .registers 3

    .line 119
    const/4 v0, 0x0

    :try_start_1
    const-class v1, Landroid/view/WindowManager;

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/view/WindowManager;

    .line 120
    invoke-static {}, Lcom/android/systemui/volume/oneui/Hidden;->isBlurAllowed()Z

    move-result v1

    if-eqz v1, :cond_18

    if-eqz p0, :cond_18

    invoke-interface {p0}, Landroid/view/WindowManager;->isCrossWindowBlurEnabled()Z

    move-result p0
    :try_end_15
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_15} :catch_19

    if-eqz p0, :cond_18

    const/4 v0, 0x1

    :cond_18
    return v0

    .line 121
    :catch_19
    move-exception p0

    .line 122
    return v0
.end method

.method static synthetic lambda$listenToComputeInternalInsets$0(Ljava/util/function/Consumer;Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 56
    invoke-virtual {p2}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    sparse-switch v0, :sswitch_data_5c

    :cond_d
    goto :goto_36

    :sswitch_e
    const-string v0, "hashCode"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_d

    const/4 p2, 0x2

    goto :goto_37

    :sswitch_18
    const-string v0, "equals"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_d

    move p2, v1

    goto :goto_37

    :sswitch_22
    const-string v0, "onComputeInternalInsets"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_d

    move p2, v2

    goto :goto_37

    :sswitch_2c
    const-string v0, "toString"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_d

    const/4 p2, 0x3

    goto :goto_37

    :goto_36
    const/4 p2, -0x1

    :goto_37
    const/4 v0, 0x0

    packed-switch p2, :pswitch_data_6e

    .line 67
    return-object v0

    .line 65
    :pswitch_3c
    const-string p0, "VolumeDialogInsets"

    return-object p0

    .line 63
    :pswitch_3f
    invoke-static {p1}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 61
    :pswitch_48
    aget-object p0, p3, v2

    if-ne p1, p0, :cond_4d

    goto :goto_4e

    :cond_4d
    move v1, v2

    :goto_4e
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0

    .line 58
    :pswitch_53
    new-instance p1, Lcom/android/systemui/volume/oneui/Hidden$$ExternalSyntheticLambda2;

    invoke-direct {p1, p0, p3}, Lcom/android/systemui/volume/oneui/Hidden$$ExternalSyntheticLambda2;-><init>(Ljava/util/function/Consumer;[Ljava/lang/Object;)V

    invoke-static {p1}, Lcom/android/systemui/volume/oneui/OneUiVolume;->safe(Ljava/lang/Runnable;)V

    .line 59
    return-object v0

    :sswitch_data_5c
    .sparse-switch
        -0x69e9ad94 -> :sswitch_2c
        -0x65803075 -> :sswitch_22
        -0x4d378041 -> :sswitch_18
        0x8cdac1b -> :sswitch_e
    .end sparse-switch

    :pswitch_data_6e
    .packed-switch 0x0
        :pswitch_53
        :pswitch_48
        :pswitch_3f
        :pswitch_3c
    .end packed-switch
.end method

.method static synthetic lambda$listenToComputeInternalInsets$1(Ljava/util/function/Consumer;[Ljava/lang/Object;)V
    .registers 3

    .line 58
    const/4 v0, 0x0

    aget-object p1, p1, v0

    invoke-interface {p0, p1}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic lambda$listenToComputeInternalInsets$2(Landroid/view/ViewTreeObserver;Ljava/lang/reflect/Method;Ljava/lang/Object;)V
    .registers 4

    .line 75
    :try_start_0
    invoke-virtual {p0}, Landroid/view/ViewTreeObserver;->isAlive()Z

    move-result v0

    if-eqz v0, :cond_d

    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {p1, p0, p2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_d
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_0 .. :try_end_d} :catch_e
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_d} :catch_e

    .line 77
    :cond_d
    goto :goto_f

    .line 76
    :catch_e
    move-exception p0

    .line 78
    :goto_f
    return-void
.end method

.method static synthetic lambda$observeBlurSupported$0(Ljava/util/function/Consumer;Ljava/lang/Boolean;)V
    .registers 3

    .line 141
    invoke-static {}, Lcom/android/systemui/volume/oneui/Hidden;->isBlurAllowed()Z

    move-result v0

    if-eqz v0, :cond_e

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_e

    const/4 p1, 0x1

    goto :goto_f

    :cond_e
    const/4 p1, 0x0

    :goto_f
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic lambda$observeBlurSupported$1(Landroid/view/WindowManager;Ljava/util/function/Consumer;)V
    .registers 2

    .line 145
    :try_start_0
    invoke-interface {p0, p1}, Landroid/view/WindowManager;->removeCrossWindowBlurEnabledListener(Ljava/util/function/Consumer;)V
    :try_end_3
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_3} :catch_4

    .line 147
    goto :goto_5

    .line 146
    :catch_4
    move-exception p0

    .line 148
    :goto_5
    return-void
.end method

.method static listenToComputeInternalInsets(Landroid/view/ViewTreeObserver;Ljava/util/function/Consumer;)Ljava/lang/Runnable;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/ViewTreeObserver;",
            "Ljava/util/function/Consumer<",
            "Ljava/lang/Object;",
            ">;)",
            "Ljava/lang/Runnable;"
        }
    .end annotation

    .line 53
    :try_start_0
    const-string v0, "android.view.ViewTreeObserver$OnComputeInternalInsetsListener"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 54
    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v1

    filled-new-array {v0}, [Ljava/lang/Class;

    move-result-object v2

    new-instance v3, Lcom/android/systemui/volume/oneui/Hidden$$ExternalSyntheticLambda3;

    invoke-direct {v3, p1}, Lcom/android/systemui/volume/oneui/Hidden$$ExternalSyntheticLambda3;-><init>(Ljava/util/function/Consumer;)V

    invoke-static {v1, v2, v3}, Ljava/lang/reflect/Proxy;->newProxyInstance(Ljava/lang/ClassLoader;[Ljava/lang/Class;Ljava/lang/reflect/InvocationHandler;)Ljava/lang/Object;

    move-result-object p1

    .line 70
    const-class v1, Landroid/view/ViewTreeObserver;

    const-string v2, "addOnComputeInternalInsetsListener"

    filled-new-array {v0}, [Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 71
    const-class v2, Landroid/view/ViewTreeObserver;

    const-string v3, "removeOnComputeInternalInsetsListener"

    filled-new-array {v0}, [Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v2, v3, v0}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 72
    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v1, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 73
    new-instance v1, Lcom/android/systemui/volume/oneui/Hidden$$ExternalSyntheticLambda4;

    invoke-direct {v1, p0, v0, p1}, Lcom/android/systemui/volume/oneui/Hidden$$ExternalSyntheticLambda4;-><init>(Landroid/view/ViewTreeObserver;Ljava/lang/reflect/Method;Ljava/lang/Object;)V
    :try_end_3b
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_0 .. :try_end_3b} :catch_3c
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_3b} :catch_3c

    return-object v1

    .line 79
    :catch_3c
    move-exception p0

    .line 80
    const-string p1, "insets listener"

    invoke-static {p1, p0}, Lcom/android/systemui/volume/oneui/OneUiVolume;->logError(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 81
    const/4 p0, 0x0

    return-object p0
.end method

.method static observeBlurSupported(Landroid/content/Context;Ljava/util/function/Consumer;)Ljava/lang/Runnable;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/function/Consumer<",
            "Ljava/lang/Boolean;",
            ">;)",
            "Ljava/lang/Runnable;"
        }
    .end annotation

    .line 139
    const/4 v0, 0x0

    :try_start_1
    const-class v1, Landroid/view/WindowManager;

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/WindowManager;

    .line 140
    if-nez v1, :cond_c

    return-object v0

    .line 141
    :cond_c
    new-instance v2, Lcom/android/systemui/volume/oneui/Hidden$$ExternalSyntheticLambda0;

    invoke-direct {v2, p1}, Lcom/android/systemui/volume/oneui/Hidden$$ExternalSyntheticLambda0;-><init>(Ljava/util/function/Consumer;)V

    .line 142
    invoke-virtual {p0}, Landroid/content/Context;->getMainExecutor()Ljava/util/concurrent/Executor;

    move-result-object p0

    invoke-interface {v1, p0, v2}, Landroid/view/WindowManager;->addCrossWindowBlurEnabledListener(Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;)V

    .line 143
    new-instance p0, Lcom/android/systemui/volume/oneui/Hidden$$ExternalSyntheticLambda1;

    invoke-direct {p0, v1, v2}, Lcom/android/systemui/volume/oneui/Hidden$$ExternalSyntheticLambda1;-><init>(Landroid/view/WindowManager;Ljava/util/function/Consumer;)V
    :try_end_1d
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1d} :catch_1e

    return-object p0

    .line 149
    :catch_1e
    move-exception p0

    .line 150
    const-string p1, "blur listener"

    invoke-static {p1, p0}, Lcom/android/systemui/volume/oneui/OneUiVolume;->logError(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 151
    return-object v0
.end method

.method static samsungRealtimeBlurAvailable()Z
    .registers 3

    .line 173
    const/4 v0, 0x0

    :try_start_1
    sget-boolean v1, Lcom/android/systemui/BasicRune;->VOLUME_PARTIAL_BLUR:Z

    if-nez v1, :cond_6

    return v0

    .line 174
    :cond_6
    sget-object v1, Lcom/android/systemui/Dependency;->sDependency:Lcom/android/systemui/Dependency;

    .line 175
    if-nez v1, :cond_c

    const/4 v1, 0x0

    goto :goto_12

    :cond_c
    const-class v2, Lcom/android/systemui/util/SettingsHelper;

    invoke-virtual {v1, v2}, Lcom/android/systemui/Dependency;->getDependencyInner(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 176
    :goto_12
    instance-of v2, v1, Lcom/android/systemui/util/SettingsHelper;

    if-eqz v2, :cond_1e

    check-cast v1, Lcom/android/systemui/util/SettingsHelper;

    invoke-virtual {v1}, Lcom/android/systemui/util/SettingsHelper;->isReduceTransparencyEnabled()Z

    move-result v1
    :try_end_1c
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1c} :catch_20
    .catch Ljava/lang/LinkageError; {:try_start_1 .. :try_end_1c} :catch_20

    if-nez v1, :cond_1f

    :cond_1e
    const/4 v0, 0x1

    :cond_1f
    return v0

    .line 177
    :catch_20
    move-exception v1

    .line 178
    return v0
.end method

.method static setSamsungRealtimeBlur(Landroid/view/View;ZIF)V
    .registers 7

    .line 185
    :try_start_0
    const-class v0, Landroid/view/View;

    const-string v1, "semSetBlurInfo"

    const-class v2, Landroid/view/SemBlurInfo;

    filled-new-array {v2}, [Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 186
    if-eqz p1, :cond_27

    .line 187
    new-instance v1, Landroid/view/SemBlurInfo$Builder;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Landroid/view/SemBlurInfo$Builder;-><init>(I)V

    .line 186
    invoke-virtual {v1, p2}, Landroid/view/SemBlurInfo$Builder;->setRadius(I)Landroid/view/SemBlurInfo$Builder;

    move-result-object p2

    invoke-virtual {p2, v2}, Landroid/view/SemBlurInfo$Builder;->setBackgroundColor(I)Landroid/view/SemBlurInfo$Builder;

    move-result-object p2

    .line 187
    invoke-virtual {p2, p3}, Landroid/view/SemBlurInfo$Builder;->setBackgroundCornerRadius(F)Landroid/view/SemBlurInfo$Builder;

    move-result-object p2

    invoke-virtual {p2}, Landroid/view/SemBlurInfo$Builder;->build()Landroid/view/SemBlurInfo;

    move-result-object p2

    goto :goto_28

    :cond_27
    const/4 p2, 0x0

    .line 188
    :goto_28
    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {v0, p0, p2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_2f
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_0 .. :try_end_2f} :catch_30
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_2f} :catch_30
    .catch Ljava/lang/LinkageError; {:try_start_0 .. :try_end_2f} :catch_30

    .line 191
    goto :goto_38

    .line 189
    :catch_30
    move-exception p0

    .line 190
    if-eqz p1, :cond_38

    const-string p1, "realtime blur"

    invoke-static {p1, p0}, Lcom/android/systemui/volume/oneui/OneUiVolume;->logError(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 192
    :cond_38
    :goto_38
    return-void
.end method

.method static setTouchableInsetsRegion(Ljava/lang/Object;)V
    .registers 4

    .line 87
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "setTouchableInsets"

    sget-object v2, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v2}, [Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    const/4 v1, 0x3

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1c
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_0 .. :try_end_1c} :catch_1d
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_1c} :catch_1d

    .line 90
    goto :goto_23

    .line 88
    :catch_1d
    move-exception p0

    .line 89
    const-string v0, "touchable insets"

    invoke-static {v0, p0}, Lcom/android/systemui/volume/oneui/OneUiVolume;->logError(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 91
    :goto_23
    return-void
.end method

.method static touchableRegion(Ljava/lang/Object;)Landroid/graphics/Region;
    .registers 3

    .line 95
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "touchableRegion"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    .line 96
    invoke-virtual {v0, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/graphics/Region;
    :try_end_10
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_0 .. :try_end_10} :catch_11
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_10} :catch_11

    return-object p0

    .line 97
    :catch_11
    move-exception p0

    .line 98
    const/4 p0, 0x0

    return-object p0
.end method
