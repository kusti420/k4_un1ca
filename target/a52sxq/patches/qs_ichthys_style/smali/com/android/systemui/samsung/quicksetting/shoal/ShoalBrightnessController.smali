.class final Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;
.super Ljava/lang/Object;
.source "ShoalBrightnessController.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController$Listener;,
        Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController$Gesture;
    }
.end annotation


# static fields
.field private static final EVENT_TYPE_DISPLAY_BRIGHTNESS:J = 0x20L

.field private static final GAMMA_MAX:I = 0xffff

.field private static final SETTINGS:[Ljava/lang/String;

.field private static sThread:Landroid/os/HandlerThread;


# instance fields
.field final available:Z

.field private final bg:Landroid/os/Handler;

.field private volatile binding:I

.field private final displayId:I

.field private displayListener:Landroid/hardware/display/DisplayManager$DisplayListener;

.field private final dm:Landroid/hardware/display/DisplayManager;

.field private final fBrightness:Ljava/lang/reflect/Field;

.field private final fMaximum:Ljava/lang/reflect/Field;

.field private final fMinimum:Ljava/lang/reflect/Field;

.field private final fOverride:Ljava/lang/reflect/Field;

.field private gesture:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController$Gesture;

.field private final getBrightnessInfo:Ljava/lang/reflect/Method;

.field private volatile haveRange:Z

.field private volatile listener:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController$Listener;

.field private volatile listening:Z

.field private final main:Landroid/os/Handler;

.field private volatile maxLinear:F

.field private volatile minLinear:F

.field private pendingRead:Ljava/lang/Runnable;

.field private final setBrightness:Ljava/lang/reflect/Method;

.field private final setTemporaryBrightness:Ljava/lang/reflect/Method;

.field private final settings:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalUser$Watch;


# direct methods
.method public static synthetic $r8$lambda$C1drDCYaEsyDW0mHCoeD6pA7GNA(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;)V
    .registers 1

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->register()V

    return-void
.end method

.method public static synthetic $r8$lambda$QwUfB1CEE3XrJGwtQ981XkrnNdA(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;)V
    .registers 1

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->refreshWhileListening()V

    return-void
.end method

.method public static synthetic $r8$lambda$vH0cHraaXGGCXb5C4IKf9WW7GmU(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;)V
    .registers 1

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->unregister()V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetbg(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;)Landroid/os/Handler;
    .registers 1

    iget-object p0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->bg:Landroid/os/Handler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetbinding(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;)I
    .registers 1

    iget p0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->binding:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetdisplayId(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;)I
    .registers 1

    iget p0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->displayId:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetdisplayListener(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;)Landroid/hardware/display/DisplayManager$DisplayListener;
    .registers 1

    iget-object p0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->displayListener:Landroid/hardware/display/DisplayManager$DisplayListener;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetdm(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;)Landroid/hardware/display/DisplayManager;
    .registers 1

    iget-object p0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->dm:Landroid/hardware/display/DisplayManager;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetlistening(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->listening:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetpendingRead(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;)Ljava/lang/Runnable;
    .registers 1

    iget-object p0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->pendingRead:Ljava/lang/Runnable;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetsetBrightness(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;)Ljava/lang/reflect/Method;
    .registers 1

    iget-object p0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->setBrightness:Ljava/lang/reflect/Method;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetsetTemporaryBrightness(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;)Ljava/lang/reflect/Method;
    .registers 1

    iget-object p0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->setTemporaryBrightness:Ljava/lang/reflect/Method;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mqueueRead(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;I)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->queueRead(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mreadInfo(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;ZI)Z
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->readInfo(ZI)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mrefreshWhileListening(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;)V
    .registers 1

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->refreshWhileListening()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mtoLinear(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;F)F
    .registers 2

    invoke-direct {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->toLinear(F)F

    move-result p0

    return p0
.end method

.method static constructor <clinit>()V
    .registers 3

    .line 51
    const-string v0, "screen_brightness"

    const-string v1, "screen_brightness_mode"

    const-string v2, "screen_brightness_float"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->SETTINGS:[Ljava/lang/String;

    return-void
.end method

.method constructor <init>(Landroid/content/Context;I)V
    .registers 13

    .line 85
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 63
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->main:Landroid/os/Handler;

    .line 86
    iput p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->displayId:I

    .line 87
    nop

    .line 88
    nop

    .line 89
    nop

    .line 90
    nop

    .line 92
    const/4 p2, 0x0

    const/4 v1, 0x0

    :try_start_16
    const-class v0, Landroid/hardware/display/DisplayManager;

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Landroid/hardware/display/DisplayManager;
    :try_end_1f
    .catchall {:try_start_16 .. :try_end_1f} :catchall_82

    .line 93
    :try_start_1f
    const-class v0, Landroid/hardware/display/DisplayManager;

    const-string v3, "setTemporaryBrightness"

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    sget-object v5, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    filled-new-array {v4, v5}, [Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v0, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3
    :try_end_2f
    .catchall {:try_start_1f .. :try_end_2f} :catchall_7f

    .line 94
    :try_start_2f
    const-class v0, Landroid/hardware/display/DisplayManager;

    const-string v4, "setBrightness"

    sget-object v5, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    sget-object v6, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    filled-new-array {v5, v6}, [Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {v0, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4
    :try_end_3f
    .catchall {:try_start_2f .. :try_end_3f} :catchall_7c

    .line 95
    :try_start_3f
    const-class v0, Landroid/view/Display;

    const-string v5, "getBrightnessInfo"

    new-array v6, v1, [Ljava/lang/Class;

    invoke-virtual {v0, v5, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v5
    :try_end_49
    .catchall {:try_start_3f .. :try_end_49} :catchall_79

    .line 96
    :try_start_49
    const-string v0, "android.hardware.display.BrightnessInfo"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 97
    const-string v6, "brightness"

    invoke-virtual {v0, v6}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v6
    :try_end_55
    .catchall {:try_start_49 .. :try_end_55} :catchall_76

    .line 98
    :try_start_55
    const-string v7, "brightnessMinimum"

    invoke-virtual {v0, v7}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v7
    :try_end_5b
    .catchall {:try_start_55 .. :try_end_5b} :catchall_73

    .line 99
    :try_start_5b
    const-string v8, "brightnessMaximum"

    invoke-virtual {v0, v8}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v8
    :try_end_61
    .catchall {:try_start_5b .. :try_end_61} :catchall_71

    .line 101
    :try_start_61
    const-string v9, "isBrightnessOverrideByWindow"

    invoke-virtual {v0, v9}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p2
    :try_end_67
    .catchall {:try_start_61 .. :try_end_67} :catchall_68

    .line 104
    goto :goto_6a

    .line 102
    :catchall_68
    move-exception v0

    .line 103
    nop

    .line 105
    :goto_6a
    if-eqz v2, :cond_6e

    const/4 v0, 0x1

    move v1, v0

    .line 108
    :cond_6e
    move-object v0, p2

    move-object p2, v8

    goto :goto_91

    .line 106
    :catchall_71
    move-exception v0

    goto :goto_89

    :catchall_73
    move-exception v0

    move-object v7, p2

    goto :goto_89

    :catchall_76
    move-exception v0

    move-object v6, p2

    goto :goto_88

    :catchall_79
    move-exception v0

    move-object v5, p2

    goto :goto_87

    :catchall_7c
    move-exception v0

    move-object v4, p2

    goto :goto_86

    :catchall_7f
    move-exception v0

    move-object v3, p2

    goto :goto_85

    :catchall_82
    move-exception v0

    move-object v2, p2

    move-object v3, v2

    :goto_85
    move-object v4, v3

    :goto_86
    move-object v5, v4

    :goto_87
    move-object v6, v5

    :goto_88
    move-object v7, v6

    .line 107
    :goto_89
    const-string v8, "ShoalQs"

    const-string v9, "brightness: framework API missing, no slider"

    invoke-static {v8, v9, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    move-object v0, p2

    .line 109
    :goto_91
    iput-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->dm:Landroid/hardware/display/DisplayManager;

    .line 110
    iput-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->setTemporaryBrightness:Ljava/lang/reflect/Method;

    .line 111
    iput-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->setBrightness:Ljava/lang/reflect/Method;

    .line 112
    iput-object v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->getBrightnessInfo:Ljava/lang/reflect/Method;

    .line 113
    iput-object v6, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->fBrightness:Ljava/lang/reflect/Field;

    .line 114
    iput-object v7, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->fMinimum:Ljava/lang/reflect/Field;

    .line 115
    iput-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->fMaximum:Ljava/lang/reflect/Field;

    .line 116
    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->fOverride:Ljava/lang/reflect/Field;

    .line 117
    iput-boolean v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->available:Z

    .line 118
    invoke-static {}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->background()Landroid/os/Handler;

    move-result-object p2

    iput-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->bg:Landroid/os/Handler;

    .line 119
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalUser$Watch;

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->bg:Landroid/os/Handler;

    new-instance v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController$$ExternalSyntheticLambda5;

    invoke-direct {v3, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController$$ExternalSyntheticLambda5;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;)V

    sget-object v4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalUser;->NONE:[Ljava/lang/String;

    sget-object v5, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->SETTINGS:[Ljava/lang/String;

    move-object v1, p1

    invoke-direct/range {v0 .. v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalUser$Watch;-><init>(Landroid/content/Context;Landroid/os/Handler;Ljava/lang/Runnable;[Ljava/lang/String;[Ljava/lang/String;)V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->settings:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalUser$Watch;

    .line 120
    return-void
.end method

.method private static declared-synchronized background()Landroid/os/Handler;
    .registers 3

    const-class v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;

    monitor-enter v0

    .line 56
    :try_start_3
    sget-object v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->sThread:Landroid/os/HandlerThread;

    if-nez v1, :cond_15

    .line 57
    new-instance v1, Landroid/os/HandlerThread;

    const-string v2, "ShoalBrightness"

    invoke-direct {v1, v2}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    sput-object v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->sThread:Landroid/os/HandlerThread;

    .line 58
    sget-object v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->sThread:Landroid/os/HandlerThread;

    invoke-virtual {v1}, Landroid/os/HandlerThread;->start()V

    .line 60
    :cond_15
    new-instance v1, Landroid/os/Handler;

    sget-object v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->sThread:Landroid/os/HandlerThread;

    invoke-virtual {v2}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V
    :try_end_20
    .catchall {:try_start_3 .. :try_end_20} :catchall_22

    monitor-exit v0

    return-object v1

    .line 55
    :catchall_22
    move-exception v1

    :try_start_23
    monitor-exit v0
    :try_end_24
    .catchall {:try_start_23 .. :try_end_24} :catchall_22

    throw v1
.end method

.method private declared-synchronized cancelReads()V
    .registers 3

    monitor-enter p0

    .line 146
    :try_start_1
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->binding:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->binding:I

    .line 147
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->pendingRead:Ljava/lang/Runnable;

    if-eqz v0, :cond_12

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->bg:Landroid/os/Handler;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->pendingRead:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 148
    :cond_12
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->pendingRead:Ljava/lang/Runnable;
    :try_end_15
    .catchall {:try_start_1 .. :try_end_15} :catchall_17

    .line 149
    monitor-exit p0

    return-void

    .line 145
    :catchall_17
    move-exception v0

    :try_start_18
    monitor-exit p0
    :try_end_19
    .catchall {:try_start_18 .. :try_end_19} :catchall_17

    throw v0
.end method

.method static synthetic lambda$commit$0(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController$Gesture;F)V
    .registers 3

    .line 281
    const/4 v0, 0x1

    invoke-virtual {p0, p1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController$Gesture;->apply(FZ)V

    return-void
.end method

.method private queueRead(I)V
    .registers 6

    .line 160
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->binding:I

    .line 161
    new-instance v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController$1;

    invoke-direct {v1, p0, v0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController$1;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;II)V

    iput-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->pendingRead:Ljava/lang/Runnable;

    .line 172
    if-nez p1, :cond_13

    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->bg:Landroid/os/Handler;

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->pendingRead:Ljava/lang/Runnable;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_22

    .line 173
    :cond_13
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->bg:Landroid/os/Handler;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->pendingRead:Ljava/lang/Runnable;

    const/4 v2, 0x1

    if-ne p1, v2, :cond_1d

    const-wide/16 v2, 0x64

    goto :goto_1f

    :cond_1d
    const-wide/16 v2, 0x12c

    :goto_1f
    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 174
    :goto_22
    return-void
.end method

.method private readInfo(ZI)Z
    .registers 10

    .line 228
    const/4 v0, 0x0

    :try_start_1
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->dm:Landroid/hardware/display/DisplayManager;

    iget v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->displayId:I

    invoke-virtual {v1, v2}, Landroid/hardware/display/DisplayManager;->getDisplay(I)Landroid/view/Display;

    move-result-object v1

    .line 229
    if-eqz v1, :cond_14

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->getBrightnessInfo:Ljava/lang/reflect/Method;

    new-array v3, v0, [Ljava/lang/Object;

    invoke-virtual {v2, v1, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    goto :goto_15

    :cond_14
    const/4 v1, 0x0

    .line 230
    :goto_15
    if-nez v1, :cond_18

    return v0

    .line 231
    :cond_18
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->fBrightness:Ljava/lang/reflect/Field;

    invoke-virtual {v2, v1}, Ljava/lang/reflect/Field;->getFloat(Ljava/lang/Object;)F

    move-result v2

    .line 232
    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->fMinimum:Ljava/lang/reflect/Field;

    invoke-virtual {v3, v1}, Ljava/lang/reflect/Field;->getFloat(Ljava/lang/Object;)F

    move-result v3

    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->fMaximum:Ljava/lang/reflect/Field;

    invoke-virtual {v4, v1}, Ljava/lang/reflect/Field;->getFloat(Ljava/lang/Object;)F

    move-result v4

    .line 233
    iget-object v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->fOverride:Ljava/lang/reflect/Field;

    const/4 v6, 0x1

    if-eqz v5, :cond_39

    iget-object v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->fOverride:Ljava/lang/reflect/Field;

    invoke-virtual {v5, v1}, Ljava/lang/reflect/Field;->getBoolean(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_39

    move v1, v6

    goto :goto_3a

    :cond_39
    move v1, v0

    .line 234
    :goto_3a
    cmpl-float v5, v4, v3

    if-gtz v5, :cond_3f

    return v0

    .line 235
    :cond_3f
    iput v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->minLinear:F

    .line 236
    iput v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->maxLinear:F

    .line 237
    iput-boolean v6, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->haveRange:Z

    .line 238
    if-eqz p1, :cond_59

    .line 240
    invoke-static {v2, v3, v4}, Lcom/android/settingslib/display/BrightnessUtils;->convertLinearToGammaFloat(FFF)I

    move-result p1

    .line 241
    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessMath;->levelOfGamma(I)F

    move-result p1

    .line 242
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->main:Landroid/os/Handler;

    new-instance v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController$$ExternalSyntheticLambda2;

    invoke-direct {v3, p0, p2, p1, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController$$ExternalSyntheticLambda2;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;IFZ)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_59
    .catchall {:try_start_1 .. :try_end_59} :catchall_5a

    .line 252
    :cond_59
    return v6

    .line 253
    :catchall_5a
    move-exception p1

    .line 254
    const-string p2, "ShoalQs"

    const-string v1, "brightness: read failed"

    invoke-static {p2, v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 255
    return v0
.end method

.method private declared-synchronized refreshWhileListening()V
    .registers 2

    monitor-enter p0

    .line 188
    :try_start_1
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->listening:Z

    if-eqz v0, :cond_8

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->refresh()V
    :try_end_8
    .catchall {:try_start_1 .. :try_end_8} :catchall_a

    .line 189
    :cond_8
    monitor-exit p0

    return-void

    .line 187
    :catchall_a
    move-exception v0

    :try_start_b
    monitor-exit p0
    :try_end_c
    .catchall {:try_start_b .. :try_end_c} :catchall_a

    throw v0
.end method

.method private register()V
    .registers 6

    .line 192
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->settings:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalUser$Watch;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalUser$Watch;->bind()Z

    .line 194
    :try_start_5
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->displayListener:Landroid/hardware/display/DisplayManager$DisplayListener;

    if-nez v0, :cond_23

    .line 195
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController$2;

    invoke-direct {v0, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController$2;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;)V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->displayListener:Landroid/hardware/display/DisplayManager$DisplayListener;

    .line 207
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->dm:Landroid/hardware/display/DisplayManager;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->bg:Landroid/os/Handler;

    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController$$ExternalSyntheticLambda4;

    invoke-direct {v2, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController$$ExternalSyntheticLambda4;-><init>(Landroid/os/Handler;)V

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->displayListener:Landroid/hardware/display/DisplayManager$DisplayListener;

    const-wide/16 v3, 0x20

    invoke-virtual {v0, v2, v3, v4, v1}, Landroid/hardware/display/DisplayManager;->registerDisplayListener(Ljava/util/concurrent/Executor;JLandroid/hardware/display/DisplayManager$DisplayListener;)V
    :try_end_23
    .catchall {:try_start_5 .. :try_end_23} :catchall_24

    .line 212
    :cond_23
    goto :goto_2f

    .line 209
    :catchall_24
    move-exception v0

    .line 210
    const-string v1, "ShoalQs"

    const-string v2, "brightness: display listener"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 211
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->displayListener:Landroid/hardware/display/DisplayManager$DisplayListener;

    .line 213
    :goto_2f
    return-void
.end method

.method private toLinear(F)F
    .registers 4

    .line 369
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->haveRange:Z

    if-nez v0, :cond_10

    const/4 v0, 0x0

    iget v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->binding:I

    invoke-direct {p0, v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->readInfo(ZI)Z

    move-result v0

    if-nez v0, :cond_10

    const/high16 p1, 0x7fc00000    # Float.NaN

    return p1

    .line 370
    :cond_10
    invoke-virtual {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->linearOf(F)F

    move-result p1

    return p1
.end method

.method private unregister()V
    .registers 4

    .line 216
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->settings:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalUser$Watch;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalUser$Watch;->close()V

    .line 218
    :try_start_5
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->displayListener:Landroid/hardware/display/DisplayManager$DisplayListener;

    if-eqz v0, :cond_10

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->dm:Landroid/hardware/display/DisplayManager;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->displayListener:Landroid/hardware/display/DisplayManager$DisplayListener;

    invoke-virtual {v0, v1}, Landroid/hardware/display/DisplayManager;->unregisterDisplayListener(Landroid/hardware/display/DisplayManager$DisplayListener;)V
    :try_end_10
    .catchall {:try_start_5 .. :try_end_10} :catchall_11

    .line 221
    :cond_10
    goto :goto_19

    .line 219
    :catchall_11
    move-exception v0

    .line 220
    const-string v1, "ShoalQs"

    const-string v2, "brightness: display listener off"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 222
    :goto_19
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->displayListener:Landroid/hardware/display/DisplayManager$DisplayListener;

    .line 223
    return-void
.end method


# virtual methods
.method clearTemporary()V
    .registers 3

    .line 270
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->gesture:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController$Gesture;

    if-eqz v0, :cond_e

    .line 271
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->gesture:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController$Gesture;

    const/high16 v1, 0x7fc00000    # Float.NaN

    invoke-virtual {v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController$Gesture;->preview(F)V

    .line 272
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->gesture:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController$Gesture;

    .line 274
    :cond_e
    return-void
.end method

.method commit(FLcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;Z)V
    .registers 5

    .line 278
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->available:Z

    if-nez v0, :cond_5

    return-void

    .line 279
    :cond_5
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->gesture:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController$Gesture;

    if-eqz v0, :cond_c

    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->gesture:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController$Gesture;

    goto :goto_12

    :cond_c
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController$Gesture;

    invoke-direct {v0, p0, p2, p3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController$Gesture;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;Z)V

    move-object p2, v0

    .line 280
    :goto_12
    const/4 p3, 0x0

    iput-object p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->gesture:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController$Gesture;

    .line 281
    iget-object p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->bg:Landroid/os/Handler;

    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController$$ExternalSyntheticLambda1;

    invoke-direct {v0, p2, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController$$ExternalSyntheticLambda1;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController$Gesture;F)V

    invoke-virtual {p3, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 282
    return-void
.end method

.method synthetic lambda$readInfo$0$com-android-systemui-samsung-quicksetting-shoal-ShoalBrightnessController(IFZ)V
    .registers 6

    .line 243
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->listener:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController$Listener;

    .line 244
    if-eqz v0, :cond_16

    iget v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->binding:I

    if-eq p1, v1, :cond_9

    goto :goto_16

    .line 246
    :cond_9
    :try_start_9
    invoke-interface {v0, p2, p3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController$Listener;->onBrightness(FZ)V
    :try_end_c
    .catchall {:try_start_9 .. :try_end_c} :catchall_d

    .line 249
    goto :goto_15

    .line 247
    :catchall_d
    move-exception p1

    .line 248
    const-string p2, "ShoalQs"

    const-string p3, "brightness: listener"

    invoke-static {p2, p3, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 250
    :goto_15
    return-void

    .line 244
    :cond_16
    :goto_16
    return-void
.end method

.method levelOf(F)F
    .registers 4

    .line 384
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->haveRange:Z

    if-eqz v0, :cond_16

    cmpl-float v0, p1, p1

    if-eqz v0, :cond_9

    goto :goto_16

    .line 385
    :cond_9
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->minLinear:F

    iget v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->maxLinear:F

    invoke-static {p1, v0, v1}, Lcom/android/settingslib/display/BrightnessUtils;->convertLinearToGammaFloat(FFF)I

    move-result p1

    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessMath;->levelOfGamma(I)F

    move-result p1

    return p1

    .line 384
    :cond_16
    :goto_16
    const/high16 p1, 0x7fc00000    # Float.NaN

    return p1
.end method

.method linearOf(F)F
    .registers 5

    .line 375
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->haveRange:Z

    if-nez v0, :cond_7

    const/high16 p1, 0x7fc00000    # Float.NaN

    return p1

    .line 376
    :cond_7
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->minLinear:F

    iget v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->maxLinear:F

    .line 377
    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessMath;->gammaOfLevel(F)I

    move-result p1

    const v2, 0xffff

    invoke-static {p1, v2}, Ljava/lang/Math;->min(II)I

    move-result p1

    const/4 v2, 0x0

    invoke-static {v2, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 378
    invoke-static {v0, v1, p1}, Lcom/android/settingslib/display/BrightnessUtils;->convertGammaToLinearFloat(FFI)F

    move-result p1

    .line 379
    cmpg-float v2, p1, v0

    if-gez v2, :cond_24

    goto :goto_28

    :cond_24
    invoke-static {p1, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    :goto_28
    return v0
.end method

.method declared-synchronized refresh()V
    .registers 3

    monitor-enter p0

    .line 153
    :try_start_1
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->available:Z
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_18

    if-nez v0, :cond_7

    monitor-exit p0

    return-void

    .line 154
    :cond_7
    :try_start_7
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->pendingRead:Ljava/lang/Runnable;

    if-eqz v0, :cond_12

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->bg:Landroid/os/Handler;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->pendingRead:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 155
    :cond_12
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->queueRead(I)V
    :try_end_16
    .catchall {:try_start_7 .. :try_end_16} :catchall_18

    .line 156
    monitor-exit p0

    return-void

    .line 152
    :catchall_18
    move-exception v0

    :try_start_19
    monitor-exit p0
    :try_end_1a
    .catchall {:try_start_19 .. :try_end_1a} :catchall_18

    throw v0
.end method

.method refreshForUser()V
    .registers 3

    .line 140
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->cancelReads()V

    .line 141
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->listening:Z

    if-eqz v0, :cond_19

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->settings:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalUser$Watch;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalUser$Watch;->current()Z

    move-result v0

    if-nez v0, :cond_19

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->bg:Landroid/os/Handler;

    new-instance v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController$$ExternalSyntheticLambda3;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 142
    :cond_19
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->refresh()V

    .line 143
    return-void
.end method

.method release()V
    .registers 3

    .line 177
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->listener:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController$Listener;

    .line 178
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->clearTemporary()V

    .line 179
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->listening:Z

    if-eqz v0, :cond_17

    .line 180
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->listening:Z

    .line 181
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->bg:Landroid/os/Handler;

    new-instance v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController$$ExternalSyntheticLambda0;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 183
    :cond_17
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->cancelReads()V

    .line 184
    return-void
.end method

.method setListener(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController$Listener;)V
    .registers 2

    .line 123
    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->listener:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController$Listener;

    .line 124
    return-void
.end method

.method setListening(Z)V
    .registers 3

    .line 129
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->available:Z

    if-eqz v0, :cond_26

    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->listening:Z

    if-ne v0, p1, :cond_9

    goto :goto_26

    .line 130
    :cond_9
    iput-boolean p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->listening:Z

    .line 131
    if-nez p1, :cond_13

    .line 132
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->cancelReads()V

    .line 133
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->clearTemporary()V

    .line 135
    :cond_13
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->bg:Landroid/os/Handler;

    if-eqz p1, :cond_1d

    new-instance p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController$$ExternalSyntheticLambda3;

    invoke-direct {p1, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController$$ExternalSyntheticLambda3;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;)V

    goto :goto_22

    :cond_1d
    new-instance p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController$$ExternalSyntheticLambda0;

    invoke-direct {p1, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController$$ExternalSyntheticLambda0;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;)V

    :goto_22
    invoke-virtual {v0, p1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 136
    return-void

    .line 129
    :cond_26
    :goto_26
    return-void
.end method

.method setTemporary(FLcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;Z)V
    .registers 5

    .line 263
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->available:Z

    if-nez v0, :cond_5

    return-void

    .line 264
    :cond_5
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->gesture:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController$Gesture;

    if-nez v0, :cond_10

    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController$Gesture;

    invoke-direct {v0, p0, p2, p3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController$Gesture;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;Z)V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->gesture:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController$Gesture;

    .line 265
    :cond_10
    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->gesture:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController$Gesture;

    invoke-virtual {p2, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController$Gesture;->preview(F)V

    .line 266
    return-void
.end method
