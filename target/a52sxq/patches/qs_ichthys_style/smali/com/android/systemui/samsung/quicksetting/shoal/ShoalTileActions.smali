.class final Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileActions;
.super Ljava/lang/Object;
.source "ShoalTileActions.java"


# static fields
.field private static final CUJ_QS_TILE:I = 0x20

.field private static final SEP_HAPTIC_LONG_PRESS:I = 0x21

.field private static sDcMotor:I

.field private static sVibrationIndex:Ljava/lang/reflect/Method;

.field private static sVibrationIndexLooked:Z


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 44
    const/4 v0, -0x1

    sput v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileActions;->sDcMotor:I

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static adapterIntent(Lcom/android/systemui/plugins/qs/QSTile;)Landroid/content/Intent;
    .registers 4

    .line 186
    const/4 v0, 0x0

    :try_start_1
    invoke-interface {p0}, Lcom/android/systemui/plugins/qs/QSTile;->getDetailAdapter()Lcom/android/systemui/plugins/qs/DetailAdapter;

    move-result-object p0

    .line 187
    if-eqz p0, :cond_b

    invoke-interface {p0}, Lcom/android/systemui/plugins/qs/DetailAdapter;->getSettingsIntent()Landroid/content/Intent;

    move-result-object v0
    :try_end_b
    .catchall {:try_start_1 .. :try_end_b} :catchall_c

    :cond_b
    return-object v0

    .line 188
    :catchall_c
    move-exception p0

    .line 189
    const-string v1, "ShoalQs"

    const-string v2, "detail settings intent"

    invoke-static {v1, v2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 190
    return-object v0
.end method

.method static click(Landroid/view/View;Lcom/android/systemui/plugins/qs/QSTile;)V
    .registers 6

    .line 82
    const-string v0, "ShoalQs"

    :try_start_2
    invoke-interface {p1}, Lcom/android/systemui/plugins/qs/QSTile;->getTileSpec()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "click "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 83
    invoke-static {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileActions;->expandable(Landroid/view/View;)Lcom/android/systemui/animation/Expandable;

    move-result-object p0

    invoke-interface {p1, p0}, Lcom/android/systemui/plugins/qs/QSTile;->click(Lcom/android/systemui/animation/Expandable;)V
    :try_end_23
    .catchall {:try_start_2 .. :try_end_23} :catchall_24

    .line 86
    goto :goto_2a

    .line 84
    :catchall_24
    move-exception p0

    .line 85
    const-string p1, "click failed"

    invoke-static {v0, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 87
    :goto_2a
    return-void
.end method

.method static declared-synchronized dcMotor(Landroid/content/Context;)Z
    .registers 7

    const-class v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileActions;

    monitor-enter v0

    .line 298
    :try_start_3
    sget v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileActions;->sDcMotor:I

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-gez v1, :cond_3c

    .line 299
    sput v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileActions;->sDcMotor:I
    :try_end_b
    .catchall {:try_start_3 .. :try_end_b} :catchall_44

    .line 301
    :try_start_b
    const-string v1, "vibrator"

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 302
    instance-of v1, p0, Landroid/os/Vibrator;

    if-eqz v1, :cond_33

    .line 303
    const-class v1, Landroid/os/Vibrator;

    const-string v4, "semGetSupportedVibrationType"

    new-array v5, v3, [Ljava/lang/Class;

    invoke-virtual {v1, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v4, v3, [Ljava/lang/Object;

    invoke-virtual {v1, p0, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 304
    instance-of v1, p0, Ljava/lang/Integer;

    if-eqz v1, :cond_33

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    if-ne p0, v2, :cond_33

    sput v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileActions;->sDcMotor:I
    :try_end_33
    .catchall {:try_start_b .. :try_end_33} :catchall_34

    .line 308
    :cond_33
    goto :goto_3c

    .line 306
    :catchall_34
    move-exception p0

    .line 307
    :try_start_35
    const-string v1, "ShoalQs"

    const-string v4, "semGetSupportedVibrationType"

    invoke-static {v1, v4, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 310
    :cond_3c
    :goto_3c
    sget p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileActions;->sDcMotor:I
    :try_end_3e
    .catchall {:try_start_35 .. :try_end_3e} :catchall_44

    if-ne p0, v2, :cond_41

    goto :goto_42

    :cond_41
    move v2, v3

    :goto_42
    monitor-exit v0

    return v2

    .line 297
    :catchall_44
    move-exception p0

    :try_start_45
    monitor-exit v0
    :try_end_46
    .catchall {:try_start_45 .. :try_end_46} :catchall_44

    throw p0
.end method

.method static expandable(Landroid/view/View;)Lcom/android/systemui/animation/Expandable;
    .registers 3

    .line 247
    :try_start_0
    invoke-static {p0}, Lcom/android/systemui/animation/Expandable$Companion;->fromView(Landroid/view/View;)Lcom/android/systemui/animation/Expandable;

    move-result-object p0
    :try_end_4
    .catchall {:try_start_0 .. :try_end_4} :catchall_5

    return-object p0

    .line 248
    :catchall_5
    move-exception p0

    .line 249
    const-string v0, "ShoalQs"

    const-string v1, "Expandable.fromView"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 250
    const/4 p0, 0x0

    return-object p0
.end method

.method static hasDetails(Lcom/android/systemui/plugins/qs/QSTile;)Z
    .registers 6

    .line 53
    const-string v0, "ShoalQs"

    const/4 v1, 0x1

    :try_start_3
    invoke-interface {p0}, Lcom/android/systemui/plugins/qs/QSTile;->getDetailAdapter()Lcom/android/systemui/plugins/qs/DetailAdapter;

    move-result-object v2
    :try_end_7
    .catchall {:try_start_3 .. :try_end_7} :catchall_b

    if-eqz v2, :cond_a

    return v1

    .line 56
    :cond_a
    goto :goto_11

    .line 54
    :catchall_b
    move-exception v2

    .line 55
    const-string v3, "getDetailAdapter"

    invoke-static {v0, v3, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 60
    :goto_11
    const/4 v2, 0x0

    :try_start_12
    invoke-interface {p0}, Lcom/android/systemui/plugins/qs/QSTile;->getTileSpec()Ljava/lang/String;

    move-result-object p0
    :try_end_16
    .catchall {:try_start_12 .. :try_end_16} :catchall_57

    .line 64
    nop

    .line 65
    if-nez p0, :cond_1a

    return v2

    .line 67
    :cond_1a
    :try_start_1a
    sget-object v3, Lcom/android/systemui/samsung/quicksetting/ui/details/DetailComposeRune;->tilesList:Ljava/util/List;

    .line 68
    if-eqz v3, :cond_23

    invoke-interface {v3, p0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p0
    :try_end_22
    .catchall {:try_start_1a .. :try_end_22} :catchall_24

    return p0

    .line 71
    :cond_23
    goto :goto_2a

    .line 69
    :catchall_24
    move-exception v3

    .line 70
    const-string v4, "DetailComposeRune"

    invoke-static {v0, v4, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 73
    :goto_2a
    const-string v0, "Wifi"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_55

    const-string v0, "Bluetooth"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_55

    const-string v0, "Flashlight"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_55

    .line 74
    const-string v0, "RotationLock"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_55

    const-string v0, "ScreenPrivacy"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_53

    goto :goto_55

    :cond_53
    move v1, v2

    goto :goto_56

    :cond_55
    :goto_55
    nop

    .line 73
    :goto_56
    return v1

    .line 61
    :catchall_57
    move-exception p0

    .line 62
    const-string v1, "detail spec unavailable"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 63
    return v2
.end method

.method private static knownSettings(Ljava/lang/String;)Landroid/content/Intent;
    .registers 3

    .line 144
    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    .line 146
    :cond_4
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v1

    sparse-switch v1, :sswitch_data_36

    :cond_b
    goto :goto_20

    :sswitch_c
    const-string v1, "Wifi"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_b

    const/4 p0, 0x0

    goto :goto_21

    :sswitch_16
    const-string v1, "Bluetooth"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_b

    const/4 p0, 0x1

    goto :goto_21

    :goto_20
    const/4 p0, -0x1

    :goto_21
    packed-switch p0, :pswitch_data_40

    .line 149
    return-object v0

    .line 148
    :pswitch_25
    const-string p0, "android.settings.BLUETOOTH_SETTINGS"

    goto :goto_2a

    .line 147
    :pswitch_28
    const-string p0, "android.settings.WIFI_SETTINGS"

    .line 151
    :goto_2a
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0, p0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const/high16 p0, 0x10000000

    invoke-virtual {v0, p0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object p0

    return-object p0

    :sswitch_data_36
    .sparse-switch
        -0x13331d72 -> :sswitch_16
        0x292335 -> :sswitch_c
    .end sparse-switch

    :pswitch_data_40
    .packed-switch 0x0
        :pswitch_28
        :pswitch_25
    .end packed-switch
.end method

.method private static longClickFallback(Landroid/view/View;Lcom/android/systemui/plugins/qs/QSTile;)Z
    .registers 7

    .line 159
    invoke-interface {p1}, Lcom/android/systemui/plugins/qs/QSTile;->getTileSpec()Ljava/lang/String;

    move-result-object v0

    .line 160
    instance-of v1, p1, Lcom/android/systemui/qs/tileimpl/QSTileImpl;

    const/4 v2, 0x0

    const-string v3, "ShoalQs"

    if-eqz v1, :cond_2e

    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileActions;->hasDetails(Lcom/android/systemui/plugins/qs/QSTile;)Z

    move-result v1

    if-eqz v1, :cond_2e

    .line 161
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p1, "long click: "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " has neither a settings intent nor a usable detail"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v3, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 162
    return v2

    .line 165
    :cond_2e
    :try_start_2e
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "long click "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 166
    invoke-static {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileActions;->expandable(Landroid/view/View;)Lcom/android/systemui/animation/Expandable;

    move-result-object p0

    invoke-interface {p1, p0}, Lcom/android/systemui/plugins/qs/QSTile;->longClick(Lcom/android/systemui/animation/Expandable;)V
    :try_end_4b
    .catchall {:try_start_2e .. :try_end_4b} :catchall_4d

    .line 167
    const/4 p0, 0x1

    return p0

    .line 168
    :catchall_4d
    move-exception p0

    .line 169
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "long click failed: "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v3, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 170
    return v2
.end method

.method private static longClickIntent(Lcom/android/systemui/plugins/qs/QSTile;)Landroid/content/Intent;
    .registers 4

    .line 175
    instance-of v0, p0, Lcom/android/systemui/qs/tileimpl/QSTileImpl;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return-object v1

    .line 177
    :cond_6
    :try_start_6
    check-cast p0, Lcom/android/systemui/qs/tileimpl/QSTileImpl;

    invoke-virtual {p0}, Lcom/android/systemui/qs/tileimpl/QSTileImpl;->getLongClickIntent()Landroid/content/Intent;

    move-result-object p0
    :try_end_c
    .catchall {:try_start_6 .. :try_end_c} :catchall_d

    return-object p0

    .line 178
    :catchall_d
    move-exception p0

    .line 179
    const-string v0, "ShoalQs"

    const-string v2, "getLongClickIntent"

    invoke-static {v0, v2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 180
    return-object v1
.end method

.method static longPressHaptic(Landroid/view/View;)V
    .registers 5

    .line 262
    nop

    .line 263
    const/4 v0, 0x0

    :try_start_2
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileActions;->dcMotor(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_28

    .line 264
    invoke-static {}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileActions;->vibrationIndex()Ljava/lang/reflect/Method;

    move-result-object v1

    .line 265
    if-eqz v1, :cond_28

    const/16 v2, 0x21

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v1, v3, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    goto :goto_29

    .line 267
    :cond_28
    move v1, v0

    :goto_29
    invoke-virtual {p0, v1}, Landroid/view/View;->performHapticFeedback(I)Z
    :try_end_2c
    .catchall {:try_start_2 .. :try_end_2c} :catchall_2d

    .line 273
    goto :goto_33

    .line 268
    :catchall_2d
    move-exception v1

    .line 270
    :try_start_2e
    invoke-virtual {p0, v0}, Landroid/view/View;->performHapticFeedback(I)Z
    :try_end_31
    .catchall {:try_start_2e .. :try_end_31} :catchall_32

    .line 272
    goto :goto_33

    .line 271
    :catchall_32
    move-exception p0

    .line 274
    :goto_33
    return-void
.end method

.method static openDetails(Landroid/view/View;Lcom/android/systemui/plugins/qs/QSTile;Z)Z
    .registers 10

    .line 107
    const-string v0, "ShoalQs"

    invoke-interface {p1}, Lcom/android/systemui/plugins/qs/QSTile;->getTileSpec()Ljava/lang/String;

    move-result-object v1

    .line 109
    const/4 v2, 0x0

    const/4 v3, 0x1

    :try_start_8
    invoke-interface {p1}, Lcom/android/systemui/plugins/qs/QSTile;->isDetailAvailable()Z

    move-result v4

    if-nez v4, :cond_28

    .line 110
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "details unavailable "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 111
    invoke-interface {p1}, Lcom/android/systemui/plugins/qs/QSTile;->doDetailUnavailableAction()V
    :try_end_27
    .catchall {:try_start_8 .. :try_end_27} :catchall_29

    .line 112
    return v3

    .line 117
    :cond_28
    goto :goto_43

    .line 114
    :catchall_29
    move-exception v4

    .line 115
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "isDetailAvailable: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v5, v4}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 116
    if-eqz p2, :cond_43

    return v2

    .line 119
    :cond_43
    :goto_43
    invoke-static {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs;->longPress(Landroid/view/View;Lcom/android/systemui/plugins/qs/QSTile;)Z

    move-result v0

    if-eqz v0, :cond_4a

    return v3

    .line 120
    :cond_4a
    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileActions;->adapterIntent(Lcom/android/systemui/plugins/qs/QSTile;)Landroid/content/Intent;

    move-result-object v0

    .line 121
    if-nez v0, :cond_54

    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileActions;->longClickIntent(Lcom/android/systemui/plugins/qs/QSTile;)Landroid/content/Intent;

    move-result-object v0

    .line 122
    :cond_54
    if-nez v0, :cond_5a

    invoke-static {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileActions;->knownSettings(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    .line 123
    :cond_5a
    if-eqz v0, :cond_65

    const-string v1, "details"

    invoke-static {p0, p1, v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileActions;->start(Landroid/view/View;Lcom/android/systemui/plugins/qs/QSTile;Landroid/content/Intent;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_65

    return v3

    .line 124
    :cond_65
    if-nez p2, :cond_6e

    invoke-static {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileActions;->longClickFallback(Landroid/view/View;Lcom/android/systemui/plugins/qs/QSTile;)Z

    move-result p0

    if-eqz p0, :cond_6e

    move v2, v3

    :cond_6e
    return v2
.end method

.method static openSettings(Landroid/view/View;Lcom/android/systemui/plugins/qs/QSTile;)Z
    .registers 5

    .line 130
    invoke-static {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs;->longPress(Landroid/view/View;Lcom/android/systemui/plugins/qs/QSTile;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_8

    return v1

    .line 131
    :cond_8
    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileActions;->longClickIntent(Lcom/android/systemui/plugins/qs/QSTile;)Landroid/content/Intent;

    move-result-object v0

    .line 132
    if-nez v0, :cond_12

    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileActions;->adapterIntent(Lcom/android/systemui/plugins/qs/QSTile;)Landroid/content/Intent;

    move-result-object v0

    .line 133
    :cond_12
    if-nez v0, :cond_1c

    invoke-interface {p1}, Lcom/android/systemui/plugins/qs/QSTile;->getTileSpec()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileActions;->knownSettings(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    .line 134
    :cond_1c
    if-eqz v0, :cond_27

    const-string v2, "settings"

    invoke-static {p0, p1, v0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileActions;->start(Landroid/view/View;Lcom/android/systemui/plugins/qs/QSTile;Landroid/content/Intent;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_27

    return v1

    .line 135
    :cond_27
    invoke-static {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileActions;->longClickFallback(Landroid/view/View;Lcom/android/systemui/plugins/qs/QSTile;)Z

    move-result p0

    return p0
.end method

.method static secondaryClick(Landroid/view/View;Lcom/android/systemui/plugins/qs/QSTile;)V
    .registers 6

    .line 92
    const-string v0, "ShoalQs"

    :try_start_2
    invoke-interface {p1}, Lcom/android/systemui/plugins/qs/QSTile;->getTileSpec()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "secondary click "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 93
    invoke-static {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileActions;->expandable(Landroid/view/View;)Lcom/android/systemui/animation/Expandable;

    move-result-object p0

    invoke-interface {p1, p0}, Lcom/android/systemui/plugins/qs/QSTile;->secondaryClick(Lcom/android/systemui/animation/Expandable;)V
    :try_end_23
    .catchall {:try_start_2 .. :try_end_23} :catchall_24

    .line 96
    goto :goto_2a

    .line 94
    :catchall_24
    move-exception p0

    .line 95
    const-string p1, "secondary click failed"

    invoke-static {v0, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 97
    :goto_2a
    return-void
.end method

.method private static start(Landroid/view/View;Lcom/android/systemui/plugins/qs/QSTile;Landroid/content/Intent;Ljava/lang/String;)Z
    .registers 9

    .line 221
    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileActions;->starter(Lcom/android/systemui/plugins/qs/QSTile;)Lcom/android/systemui/plugins/ActivityStarter;

    move-result-object p1

    .line 222
    const/4 v0, 0x0

    const-string v1, "ShoalQs"

    if-nez p1, :cond_20

    .line 223
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, ": no ActivityStarter"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 224
    return v0

    .line 226
    :cond_20
    nop

    .line 228
    const/4 v2, 0x0

    :try_start_22
    invoke-static {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileActions;->expandable(Landroid/view/View;)Lcom/android/systemui/animation/Expandable;

    move-result-object p0

    .line 229
    if-eqz p0, :cond_32

    const/16 v3, 0x20

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {p0, v3}, Lcom/android/systemui/animation/Expandable;->activityTransitionController(Ljava/lang/Integer;)Lcom/android/systemui/animation/ActivityTransitionAnimator$Controller;

    move-result-object v2
    :try_end_32
    .catchall {:try_start_22 .. :try_end_32} :catchall_33

    .line 232
    :cond_32
    goto :goto_4a

    .line 230
    :catchall_33
    move-exception p0

    .line 231
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "launch animation unavailable: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 234
    :goto_4a
    :try_start_4a
    invoke-static {p2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " -> "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 235
    invoke-interface {p1, p2, v0, v2}, Lcom/android/systemui/plugins/ActivityStarter;->postStartActivityDismissingKeyguard(Landroid/content/Intent;ILcom/android/systemui/animation/ActivityTransitionAnimator$Controller;)V
    :try_end_6b
    .catchall {:try_start_4a .. :try_end_6b} :catchall_6d

    .line 236
    const/4 p0, 0x1

    return p0

    .line 237
    :catchall_6d
    move-exception p0

    .line 238
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " start failed"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 239
    return v0
.end method

.method static startIntent(Landroid/view/View;Lcom/android/systemui/plugins/qs/QSTile;Landroid/content/Intent;Ljava/lang/String;)Z
    .registers 4

    .line 216
    invoke-static {p0, p1, p2, p3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileActions;->start(Landroid/view/View;Lcom/android/systemui/plugins/qs/QSTile;Landroid/content/Intent;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method static starter(Lcom/android/systemui/plugins/qs/QSTile;)Lcom/android/systemui/plugins/ActivityStarter;
    .registers 4

    .line 196
    const-string v0, "ShoalQs"

    .line 198
    const/4 v1, 0x0

    :try_start_3
    instance-of v2, p0, Lcom/android/systemui/qs/tileimpl/QSTileImpl;

    if-eqz v2, :cond_c

    check-cast p0, Lcom/android/systemui/qs/tileimpl/QSTileImpl;

    iget-object p0, p0, Lcom/android/systemui/qs/tileimpl/QSTileImpl;->mActivityStarter:Lcom/android/systemui/plugins/ActivityStarter;
    :try_end_b
    .catchall {:try_start_3 .. :try_end_b} :catchall_e

    goto :goto_d

    :cond_c
    move-object p0, v1

    .line 201
    :goto_d
    goto :goto_15

    .line 199
    :catchall_e
    move-exception p0

    .line 200
    const-string v2, "tile activity starter"

    invoke-static {v0, v2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    move-object p0, v1

    .line 202
    :goto_15
    if-nez p0, :cond_2f

    .line 204
    :try_start_17
    sget-object v2, Lcom/android/systemui/Dependency;->sDependency:Lcom/android/systemui/Dependency;

    .line 205
    if-eqz v2, :cond_21

    const-class v1, Lcom/android/systemui/plugins/ActivityStarter;

    invoke-virtual {v2, v1}, Lcom/android/systemui/Dependency;->getDependencyInner(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 206
    :cond_21
    instance-of v2, v1, Lcom/android/systemui/plugins/ActivityStarter;

    if-eqz v2, :cond_28

    check-cast v1, Lcom/android/systemui/plugins/ActivityStarter;
    :try_end_27
    .catchall {:try_start_17 .. :try_end_27} :catchall_29

    move-object p0, v1

    .line 209
    :cond_28
    goto :goto_2f

    .line 207
    :catchall_29
    move-exception v1

    .line 208
    const-string v2, "Dependency ActivityStarter"

    invoke-static {v0, v2, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 211
    :cond_2f
    :goto_2f
    return-object p0
.end method

.method static stateText(Landroid/content/Context;Lcom/android/systemui/plugins/qs/QSTile;Lcom/android/systemui/plugins/qs/QSTile$State;)Ljava/lang/CharSequence;
    .registers 8

    .line 320
    const/4 v0, 0x0

    if-nez p2, :cond_4

    return-object v0

    .line 322
    :cond_4
    :try_start_4
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    .line 323
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    .line 324
    nop

    .line 325
    invoke-interface {p1}, Lcom/android/systemui/plugins/qs/QSTile;->getTileSpec()Ljava/lang/String;

    move-result-object p1
    :try_end_11
    .catchall {:try_start_4 .. :try_end_11} :catchall_4e

    .line 326
    const-string v2, "array"

    if-eqz p1, :cond_3d

    const/16 v3, 0x28

    :try_start_17
    invoke-virtual {p1, v3}, Ljava/lang/String;->indexOf(I)I

    move-result v3

    if-gez v3, :cond_3d

    const/16 v3, 0x2f

    invoke-virtual {p1, v3}, Ljava/lang/String;->indexOf(I)I

    move-result v3

    if-gez v3, :cond_3d

    .line 327
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "tile_states_"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1, v2, p0}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    goto :goto_3e

    .line 329
    :cond_3d
    const/4 p1, 0x0

    :goto_3e
    if-nez p1, :cond_46

    const-string p1, "tile_states_default"

    invoke-virtual {v1, p1, v2, p0}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 330
    :cond_46
    if-nez p1, :cond_49

    return-object v0

    .line 331
    :cond_49
    invoke-virtual {p2, p1, v1}, Lcom/android/systemui/plugins/qs/QSTile$State;->getStateText(ILandroid/content/res/Resources;)Ljava/lang/CharSequence;

    move-result-object p0
    :try_end_4d
    .catchall {:try_start_17 .. :try_end_4d} :catchall_4e

    return-object p0

    .line 332
    :catchall_4e
    move-exception p0

    .line 333
    return-object v0
.end method

.method static tick(Landroid/view/View;I)V
    .registers 3

    .line 282
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileActions;->dcMotor(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_b

    const/4 p1, 0x0

    :cond_b
    invoke-virtual {p0, p1}, Landroid/view/View;->performHapticFeedback(I)Z

    .line 283
    return-void
.end method

.method private static declared-synchronized vibrationIndex()Ljava/lang/reflect/Method;
    .registers 4

    const-class v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileActions;

    monitor-enter v0

    .line 286
    :try_start_3
    sget-boolean v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileActions;->sVibrationIndexLooked:Z

    if-nez v1, :cond_23

    .line 287
    const/4 v1, 0x1

    sput-boolean v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileActions;->sVibrationIndexLooked:Z
    :try_end_a
    .catchall {:try_start_3 .. :try_end_a} :catchall_27

    .line 289
    :try_start_a
    const-class v1, Landroid/view/HapticFeedbackConstants;

    const-string v2, "semGetVibrationIndex"

    sget-object v3, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v3}, [Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    sput-object v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileActions;->sVibrationIndex:Ljava/lang/reflect/Method;
    :try_end_1a
    .catchall {:try_start_a .. :try_end_1a} :catchall_1b

    .line 292
    goto :goto_23

    .line 290
    :catchall_1b
    move-exception v1

    .line 291
    :try_start_1c
    const-string v2, "ShoalQs"

    const-string v3, "no semGetVibrationIndex"

    invoke-static {v2, v3, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 294
    :cond_23
    :goto_23
    sget-object v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileActions;->sVibrationIndex:Ljava/lang/reflect/Method;
    :try_end_25
    .catchall {:try_start_1c .. :try_end_25} :catchall_27

    monitor-exit v0

    return-object v1

    .line 285
    :catchall_27
    move-exception v1

    :try_start_28
    monitor-exit v0
    :try_end_29
    .catchall {:try_start_28 .. :try_end_29} :catchall_27

    throw v1
.end method
