# SystemUI helper for the a52sxq AOD brightness choice (generated from src/ by build.sh, do not edit).

.class public final Lcom/android/systemui/doze/AODBrightnessSlider;
.super Ljava/lang/Object;
.source "AODBrightnessSlider.java"


# static fields
.field private static final DEFAULT_LEVEL:I = 0xc

.field private static final LOCKSTAR:Landroid/net/Uri;

.field private static final TAG:Ljava/lang/String; = "K4AodBrightness"

.field private static lastReal:I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 34
    nop

    .line 35
    const-string v0, "content://com.samsung.systemui.lockstar.data.provider.LockEditorDataProvider"

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    sput-object v0, Lcom/android/systemui/doze/AODBrightnessSlider;->LOCKSTAR:Landroid/net/Uri;

    .line 38
    const/4 v0, -0x1

    sput v0, Lcom/android/systemui/doze/AODBrightnessSlider;->lastReal:I

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static apply(I)I
    .registers 6

    .line 43
    const-string v0, "persist.sys.aod_brightness"

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v0

    .line 44
    const/4 v2, 0x1

    if-lt v0, v2, :cond_10

    const/4 v3, 0x4

    if-gt v0, v3, :cond_10

    invoke-static {}, Lcom/android/systemui/doze/AODBrightnessSlider;->reset()V

    .line 45
    :cond_10
    const/16 v3, 0xc

    packed-switch v0, :pswitch_data_78

    .line 52
    const/4 v4, 0x5

    if-ne v0, v4, :cond_22

    move v1, v2

    goto :goto_22

    .line 49
    :pswitch_1a
    const/16 p0, 0x37

    return p0

    .line 48
    :pswitch_1d
    const/16 p0, 0x20

    return p0

    .line 47
    :pswitch_20
    return v3

    .line 46
    :pswitch_21
    return v1

    .line 53
    :cond_22
    :goto_22
    if-ltz p0, :cond_2d

    .line 54
    sput p0, Lcom/android/systemui/doze/AODBrightnessSlider;->lastReal:I

    .line 55
    if-eqz v1, :cond_2c

    invoke-static {p0}, Lcom/android/systemui/doze/AODBrightnessSlider;->brighter(I)I

    move-result p0

    :cond_2c
    return p0

    .line 57
    :cond_2d
    invoke-static {}, Lcom/android/systemui/doze/AODBrightnessSlider;->lockStarManualLevel()I

    move-result p0

    .line 59
    if-ltz p0, :cond_38

    .line 60
    invoke-static {}, Lcom/android/systemui/doze/AODBrightnessSlider;->reset()V

    .line 61
    move v0, p0

    goto :goto_4c

    .line 62
    :cond_38
    sget v0, Lcom/android/systemui/doze/AODBrightnessSlider;->lastReal:I

    if-ltz v0, :cond_45

    .line 63
    sget v0, Lcom/android/systemui/doze/AODBrightnessSlider;->lastReal:I

    if-eqz v1, :cond_4c

    invoke-static {v0}, Lcom/android/systemui/doze/AODBrightnessSlider;->brighter(I)I

    move-result v0

    goto :goto_4c

    .line 65
    :cond_45
    if-eqz v1, :cond_4b

    invoke-static {v3}, Lcom/android/systemui/doze/AODBrightnessSlider;->brighter(I)I

    move-result v3

    :cond_4b
    move v0, v3

    .line 67
    :cond_4c
    :goto_4c
    if-ltz p0, :cond_51

    const-string p0, " (LockStar manual)"

    goto :goto_5a

    :cond_51
    sget p0, Lcom/android/systemui/doze/AODBrightnessSlider;->lastReal:I

    if-ltz p0, :cond_58

    const-string p0, " (last)"

    goto :goto_5a

    :cond_58
    const-string p0, " (default)"

    :goto_5a
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "no value from AODService: level "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v1, "K4AodBrightness"

    invoke-static {v1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 68
    return v0

    nop

    :pswitch_data_78
    .packed-switch 0x1
        :pswitch_21
        :pswitch_20
        :pswitch_1d
        :pswitch_1a
    .end packed-switch
.end method

.method private static brighter(I)I
    .registers 2

    .line 72
    const/16 v0, 0xc

    if-ge p0, v0, :cond_5

    return v0

    .line 73
    :cond_5
    const/16 v0, 0x20

    if-ge p0, v0, :cond_a

    return v0

    .line 74
    :cond_a
    const/16 v0, 0x37

    if-ge p0, v0, :cond_f

    return v0

    .line 75
    :cond_f
    return p0
.end method

.method private static get(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    .line 101
    sget-object v0, Lcom/android/systemui/doze/AODBrightnessSlider;->LOCKSTAR:Landroid/net/Uri;

    const-string v1, "simple_get"

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, p1, v2}, Landroid/content/ContentResolver;->call(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;

    move-result-object p0

    .line 102
    if-nez p0, :cond_c

    return-object v2

    .line 103
    :cond_c
    const-string p1, "simple_result"

    invoke-virtual {p0, p1}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 104
    if-nez p0, :cond_15

    goto :goto_19

    :cond_15
    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    :goto_19
    return-object v2
.end method

.method private static lockStarManualLevel()I
    .registers 5

    .line 86
    const/4 v0, -0x1

    :try_start_1
    const-string v1, "android.app.ActivityThread"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const-string v2, "currentApplication"

    const/4 v3, 0x0

    new-array v4, v3, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v2, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    invoke-virtual {v1, v4, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 87
    instance-of v2, v1, Landroid/content/Context;

    if-nez v2, :cond_1c

    return v0

    .line 88
    :cond_1c
    check-cast v1, Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    .line 89
    const-string v2, "aod_auto_brightness_enabled_main"

    invoke-static {v1, v2}, Lcom/android/systemui/doze/AODBrightnessSlider;->get(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 90
    if-eqz v2, :cond_52

    const-string v4, "false"

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_37

    goto :goto_52

    .line 91
    :cond_37
    const-string v2, "aod_brightness_level_main"

    invoke-static {v1, v2}, Lcom/android/systemui/doze/AODBrightnessSlider;->get(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 92
    if-nez v1, :cond_40

    return v0

    .line 93
    :cond_40
    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    .line 94
    if-gez v1, :cond_4b

    goto :goto_51

    :cond_4b
    const/16 v2, 0x64

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v3
    :try_end_51
    .catchall {:try_start_1 .. :try_end_51} :catchall_53

    :goto_51
    return v3

    .line 90
    :cond_52
    :goto_52
    return v0

    .line 95
    :catchall_53
    move-exception v1

    .line 96
    return v0
.end method

.method public static reset()V
    .registers 1

    .line 80
    const/4 v0, -0x1

    sput v0, Lcom/android/systemui/doze/AODBrightnessSlider;->lastReal:I

    .line 81
    return-void
.end method
