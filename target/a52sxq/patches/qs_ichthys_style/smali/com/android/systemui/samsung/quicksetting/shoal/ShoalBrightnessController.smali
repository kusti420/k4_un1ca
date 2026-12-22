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

.field private observer:Landroid/database/ContentObserver;

.field private pendingRead:Ljava/lang/Runnable;

.field private final resolver:Landroid/content/ContentResolver;

.field private final setBrightness:Ljava/lang/reflect/Method;

.field private final setTemporaryBrightness:Ljava/lang/reflect/Method;


# direct methods
.method public static synthetic $r8$lambda$C1drDCYaEsyDW0mHCoeD6pA7GNA(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;)V
    .registers 1

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->register()V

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

.method static bridge synthetic -$$Nest$fgetobserver(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;)Landroid/database/ContentObserver;
    .registers 1

    iget-object p0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->observer:Landroid/database/ContentObserver;

    return-object p0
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

    .line 52
    const-string v0, "screen_brightness"

    const-string v1, "screen_brightness_mode"

    const-string v2, "screen_brightness_float"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->SETTINGS:[Ljava/lang/String;

    return-void
.end method

.method constructor <init>(Landroid/content/Context;I)V
    .registers 12

    .line 87
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 64
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->main:Landroid/os/Handler;

    .line 88
    iput p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->displayId:I

    .line 89
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p2

    iput-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->resolver:Landroid/content/ContentResolver;

    .line 90
    nop

    .line 91
    nop

    .line 92
    nop

    .line 93
    nop

    .line 95
    const/4 p2, 0x0

    const/4 v0, 0x0

    :try_start_1c
    const-class v1, Landroid/hardware/display/DisplayManager;

    invoke-virtual {p1, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/hardware/display/DisplayManager;
    :try_end_24
    .catchall {:try_start_1c .. :try_end_24} :catchall_8a

    .line 96
    :try_start_24
    const-class v1, Landroid/hardware/display/DisplayManager;

    const-string v2, "setTemporaryBrightness"

    sget-object v3, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    sget-object v4, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    filled-new-array {v3, v4}, [Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1
    :try_end_34
    .catchall {:try_start_24 .. :try_end_34} :catchall_87

    .line 97
    :try_start_34
    const-class v2, Landroid/hardware/display/DisplayManager;

    const-string v3, "setBrightness"

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    sget-object v5, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    filled-new-array {v4, v5}, [Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2
    :try_end_44
    .catchall {:try_start_34 .. :try_end_44} :catchall_84

    .line 98
    :try_start_44
    const-class v3, Landroid/view/Display;

    const-string v4, "getBrightnessInfo"

    new-array v5, v0, [Ljava/lang/Class;

    invoke-virtual {v3, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3
    :try_end_4e
    .catchall {:try_start_44 .. :try_end_4e} :catchall_81

    .line 99
    :try_start_4e
    const-string v4, "android.hardware.display.BrightnessInfo"

    invoke-static {v4}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v4

    .line 100
    const-string v5, "brightness"

    invoke-virtual {v4, v5}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v5
    :try_end_5a
    .catchall {:try_start_4e .. :try_end_5a} :catchall_7e

    .line 101
    :try_start_5a
    const-string v6, "brightnessMinimum"

    invoke-virtual {v4, v6}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v6
    :try_end_60
    .catchall {:try_start_5a .. :try_end_60} :catchall_7b

    .line 102
    :try_start_60
    const-string v7, "brightnessMaximum"

    invoke-virtual {v4, v7}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v7
    :try_end_66
    .catchall {:try_start_60 .. :try_end_66} :catchall_79

    .line 104
    :try_start_66
    const-string v8, "isBrightnessOverrideByWindow"

    invoke-virtual {v4, v8}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p2
    :try_end_6c
    .catchall {:try_start_66 .. :try_end_6c} :catchall_6d

    .line 107
    goto :goto_6f

    .line 105
    :catchall_6d
    move-exception v4

    .line 106
    nop

    .line 108
    :goto_6f
    if-eqz p1, :cond_72

    const/4 v0, 0x1

    .line 111
    :cond_72
    move-object v4, v3

    move-object v3, v2

    move-object v2, v1

    move v1, v0

    move-object v0, p2

    move-object p2, v7

    goto :goto_9d

    .line 109
    :catchall_79
    move-exception v4

    goto :goto_91

    :catchall_7b
    move-exception v4

    move-object v6, p2

    goto :goto_91

    :catchall_7e
    move-exception v4

    move-object v5, p2

    goto :goto_90

    :catchall_81
    move-exception v4

    move-object v3, p2

    goto :goto_8f

    :catchall_84
    move-exception v4

    move-object v2, p2

    goto :goto_8e

    :catchall_87
    move-exception v4

    move-object v1, p2

    goto :goto_8d

    :catchall_8a
    move-exception v4

    move-object p1, p2

    move-object v1, p1

    :goto_8d
    move-object v2, v1

    :goto_8e
    move-object v3, v2

    :goto_8f
    move-object v5, v3

    :goto_90
    move-object v6, v5

    .line 110
    :goto_91
    const-string v7, "ShoalQs"

    const-string v8, "brightness: framework API missing, no slider"

    invoke-static {v7, v8, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    move-object v4, v3

    move-object v3, v2

    move-object v2, v1

    move v1, v0

    move-object v0, p2

    .line 112
    :goto_9d
    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->dm:Landroid/hardware/display/DisplayManager;

    .line 113
    iput-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->setTemporaryBrightness:Ljava/lang/reflect/Method;

    .line 114
    iput-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->setBrightness:Ljava/lang/reflect/Method;

    .line 115
    iput-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->getBrightnessInfo:Ljava/lang/reflect/Method;

    .line 116
    iput-object v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->fBrightness:Ljava/lang/reflect/Field;

    .line 117
    iput-object v6, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->fMinimum:Ljava/lang/reflect/Field;

    .line 118
    iput-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->fMaximum:Ljava/lang/reflect/Field;

    .line 119
    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->fOverride:Ljava/lang/reflect/Field;

    .line 120
    iput-boolean v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->available:Z

    .line 121
    invoke-static {}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->background()Landroid/os/Handler;

    move-result-object p1

    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->bg:Landroid/os/Handler;

    .line 122
    return-void
.end method

.method private static declared-synchronized background()Landroid/os/Handler;
    .registers 3

    const-class v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;

    monitor-enter v0

    .line 57
    :try_start_3
    sget-object v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->sThread:Landroid/os/HandlerThread;

    if-nez v1, :cond_15

    .line 58
    new-instance v1, Landroid/os/HandlerThread;

    const-string v2, "ShoalBrightness"

    invoke-direct {v1, v2}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    sput-object v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->sThread:Landroid/os/HandlerThread;

    .line 59
    sget-object v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->sThread:Landroid/os/HandlerThread;

    invoke-virtual {v1}, Landroid/os/HandlerThread;->start()V

    .line 61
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

    .line 56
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

    .line 147
    :try_start_1
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->binding:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->binding:I

    .line 148
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->pendingRead:Ljava/lang/Runnable;

    if-eqz v0, :cond_12

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->bg:Landroid/os/Handler;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->pendingRead:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 149
    :cond_12
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->pendingRead:Ljava/lang/Runnable;
    :try_end_15
    .catchall {:try_start_1 .. :try_end_15} :catchall_17

    .line 150
    monitor-exit p0

    return-void

    .line 146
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

    .line 301
    const/4 v0, 0x1

    invoke-virtual {p0, p1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController$Gesture;->apply(FZ)V

    return-void
.end method

.method private queueRead(I)V
    .registers 6

    .line 161
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->binding:I

    .line 162
    new-instance v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController$1;

    invoke-direct {v1, p0, v0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController$1;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;II)V

    iput-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->pendingRead:Ljava/lang/Runnable;

    .line 173
    if-nez p1, :cond_13

    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->bg:Landroid/os/Handler;

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->pendingRead:Ljava/lang/Runnable;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_22

    .line 174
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

    .line 175
    :goto_22
    return-void
.end method

.method private readInfo(ZI)Z
    .registers 10

    .line 248
    const/4 v0, 0x0

    :try_start_1
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->dm:Landroid/hardware/display/DisplayManager;

    iget v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->displayId:I

    invoke-virtual {v1, v2}, Landroid/hardware/display/DisplayManager;->getDisplay(I)Landroid/view/Display;

    move-result-object v1

    .line 249
    if-eqz v1, :cond_14

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->getBrightnessInfo:Ljava/lang/reflect/Method;

    new-array v3, v0, [Ljava/lang/Object;

    invoke-virtual {v2, v1, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    goto :goto_15

    :cond_14
    const/4 v1, 0x0

    .line 250
    :goto_15
    if-nez v1, :cond_18

    return v0

    .line 251
    :cond_18
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->fBrightness:Ljava/lang/reflect/Field;

    invoke-virtual {v2, v1}, Ljava/lang/reflect/Field;->getFloat(Ljava/lang/Object;)F

    move-result v2

    .line 252
    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->fMinimum:Ljava/lang/reflect/Field;

    invoke-virtual {v3, v1}, Ljava/lang/reflect/Field;->getFloat(Ljava/lang/Object;)F

    move-result v3

    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->fMaximum:Ljava/lang/reflect/Field;

    invoke-virtual {v4, v1}, Ljava/lang/reflect/Field;->getFloat(Ljava/lang/Object;)F

    move-result v4

    .line 253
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

    .line 254
    :goto_3a
    cmpl-float v5, v4, v3

    if-gtz v5, :cond_3f

    return v0

    .line 255
    :cond_3f
    iput v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->minLinear:F

    .line 256
    iput v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->maxLinear:F

    .line 257
    iput-boolean v6, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->haveRange:Z

    .line 258
    if-eqz p1, :cond_59

    .line 260
    invoke-static {v2, v3, v4}, Lcom/android/settingslib/display/BrightnessUtils;->convertLinearToGammaFloat(FFF)I

    move-result p1

    .line 261
    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessMath;->levelOfGamma(I)F

    move-result p1

    .line 262
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->main:Landroid/os/Handler;

    new-instance v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController$$ExternalSyntheticLambda2;

    invoke-direct {v3, p0, p2, p1, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController$$ExternalSyntheticLambda2;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;IFZ)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_59
    .catchall {:try_start_1 .. :try_end_59} :catchall_5a

    .line 272
    :cond_59
    return v6

    .line 273
    :catchall_5a
    move-exception p1

    .line 274
    const-string p2, "ShoalQs"

    const-string v1, "brightness: read failed"

    invoke-static {p2, v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 275
    return v0
.end method

.method private declared-synchronized refreshWhileListening()V
    .registers 2

    monitor-enter p0

    .line 189
    :try_start_1
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->listening:Z

    if-eqz v0, :cond_8

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->refresh()V
    :try_end_8
    .catchall {:try_start_1 .. :try_end_8} :catchall_a

    .line 190
    :cond_8
    monitor-exit p0

    return-void

    .line 188
    :catchall_a
    move-exception v0

    :try_start_b
    monitor-exit p0
    :try_end_c
    .catchall {:try_start_b .. :try_end_c} :catchall_a

    throw v0
.end method

.method private register()V
    .registers 9

    .line 194
    const-string v0, "ShoalQs"

    :try_start_2
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->observer:Landroid/database/ContentObserver;

    if-nez v1, :cond_26

    .line 195
    new-instance v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController$2;

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->bg:Landroid/os/Handler;

    invoke-direct {v1, p0, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController$2;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;Landroid/os/Handler;)V

    iput-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->observer:Landroid/database/ContentObserver;

    .line 201
    sget-object v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->SETTINGS:[Ljava/lang/String;

    array-length v2, v1

    const/4 v3, 0x0

    move v4, v3

    :goto_14
    if-ge v4, v2, :cond_26

    aget-object v5, v1, v4

    .line 202
    iget-object v6, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->resolver:Landroid/content/ContentResolver;

    invoke-static {v5}, Landroid/provider/Settings$System;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v5

    iget-object v7, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->observer:Landroid/database/ContentObserver;

    invoke-virtual {v6, v5, v3, v7}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V
    :try_end_23
    .catchall {:try_start_2 .. :try_end_23} :catchall_27

    .line 201
    add-int/lit8 v4, v4, 0x1

    goto :goto_14

    .line 207
    :cond_26
    goto :goto_2d

    .line 205
    :catchall_27
    move-exception v1

    .line 206
    const-string v2, "brightness: settings observer"

    invoke-static {v0, v2, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 209
    :goto_2d
    :try_start_2d
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->displayListener:Landroid/hardware/display/DisplayManager$DisplayListener;

    if-nez v1, :cond_4b

    .line 210
    new-instance v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController$3;

    invoke-direct {v1, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController$3;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;)V

    iput-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->displayListener:Landroid/hardware/display/DisplayManager$DisplayListener;

    .line 222
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->dm:Landroid/hardware/display/DisplayManager;

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->bg:Landroid/os/Handler;

    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController$$ExternalSyntheticLambda3;

    invoke-direct {v3, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController$$ExternalSyntheticLambda3;-><init>(Landroid/os/Handler;)V

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->displayListener:Landroid/hardware/display/DisplayManager$DisplayListener;

    const-wide/16 v4, 0x20

    invoke-virtual {v1, v3, v4, v5, v2}, Landroid/hardware/display/DisplayManager;->registerDisplayListener(Ljava/util/concurrent/Executor;JLandroid/hardware/display/DisplayManager$DisplayListener;)V
    :try_end_4b
    .catchall {:try_start_2d .. :try_end_4b} :catchall_4c

    .line 227
    :cond_4b
    goto :goto_55

    .line 224
    :catchall_4c
    move-exception v1

    .line 225
    const-string v2, "brightness: display listener"

    invoke-static {v0, v2, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 226
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->displayListener:Landroid/hardware/display/DisplayManager$DisplayListener;

    .line 228
    :goto_55
    return-void
.end method

.method private toLinear(F)F
    .registers 4

    .line 389
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->haveRange:Z

    if-nez v0, :cond_10

    const/4 v0, 0x0

    iget v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->binding:I

    invoke-direct {p0, v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->readInfo(ZI)Z

    move-result v0

    if-nez v0, :cond_10

    const/high16 p1, 0x7fc00000    # Float.NaN

    return p1

    .line 390
    :cond_10
    invoke-virtual {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->linearOf(F)F

    move-result p1

    return p1
.end method

.method private unregister()V
    .registers 5

    .line 232
    const-string v0, "ShoalQs"

    :try_start_2
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->observer:Landroid/database/ContentObserver;

    if-eqz v1, :cond_d

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->resolver:Landroid/content/ContentResolver;

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->observer:Landroid/database/ContentObserver;

    invoke-virtual {v1, v2}, Landroid/content/ContentResolver;->unregisterContentObserver(Landroid/database/ContentObserver;)V
    :try_end_d
    .catchall {:try_start_2 .. :try_end_d} :catchall_e

    .line 235
    :cond_d
    goto :goto_14

    .line 233
    :catchall_e
    move-exception v1

    .line 234
    const-string v2, "brightness: settings observer off"

    invoke-static {v0, v2, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 236
    :goto_14
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->observer:Landroid/database/ContentObserver;

    .line 238
    :try_start_17
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->displayListener:Landroid/hardware/display/DisplayManager$DisplayListener;

    if-eqz v2, :cond_22

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->dm:Landroid/hardware/display/DisplayManager;

    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->displayListener:Landroid/hardware/display/DisplayManager$DisplayListener;

    invoke-virtual {v2, v3}, Landroid/hardware/display/DisplayManager;->unregisterDisplayListener(Landroid/hardware/display/DisplayManager$DisplayListener;)V
    :try_end_22
    .catchall {:try_start_17 .. :try_end_22} :catchall_23

    .line 241
    :cond_22
    goto :goto_29

    .line 239
    :catchall_23
    move-exception v2

    .line 240
    const-string v3, "brightness: display listener off"

    invoke-static {v0, v3, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 242
    :goto_29
    iput-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->displayListener:Landroid/hardware/display/DisplayManager$DisplayListener;

    .line 243
    return-void
.end method


# virtual methods
.method clearTemporary()V
    .registers 3

    .line 290
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->gesture:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController$Gesture;

    if-eqz v0, :cond_e

    .line 291
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->gesture:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController$Gesture;

    const/high16 v1, 0x7fc00000    # Float.NaN

    invoke-virtual {v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController$Gesture;->preview(F)V

    .line 292
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->gesture:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController$Gesture;

    .line 294
    :cond_e
    return-void
.end method

.method commit(FLcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;Z)V
    .registers 5

    .line 298
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->available:Z

    if-nez v0, :cond_5

    return-void

    .line 299
    :cond_5
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->gesture:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController$Gesture;

    if-eqz v0, :cond_c

    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->gesture:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController$Gesture;

    goto :goto_12

    :cond_c
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController$Gesture;

    invoke-direct {v0, p0, p2, p3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController$Gesture;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;Z)V

    move-object p2, v0

    .line 300
    :goto_12
    const/4 p3, 0x0

    iput-object p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->gesture:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController$Gesture;

    .line 301
    iget-object p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->bg:Landroid/os/Handler;

    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController$$ExternalSyntheticLambda1;

    invoke-direct {v0, p2, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController$$ExternalSyntheticLambda1;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController$Gesture;F)V

    invoke-virtual {p3, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 302
    return-void
.end method

.method synthetic lambda$readInfo$0$com-android-systemui-samsung-quicksetting-shoal-ShoalBrightnessController(IFZ)V
    .registers 6

    .line 263
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->listener:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController$Listener;

    .line 264
    if-eqz v0, :cond_16

    iget v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->binding:I

    if-eq p1, v1, :cond_9

    goto :goto_16

    .line 266
    :cond_9
    :try_start_9
    invoke-interface {v0, p2, p3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController$Listener;->onBrightness(FZ)V
    :try_end_c
    .catchall {:try_start_9 .. :try_end_c} :catchall_d

    .line 269
    goto :goto_15

    .line 267
    :catchall_d
    move-exception p1

    .line 268
    const-string p2, "ShoalQs"

    const-string p3, "brightness: listener"

    invoke-static {p2, p3, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 270
    :goto_15
    return-void

    .line 264
    :cond_16
    :goto_16
    return-void
.end method

.method levelOf(F)F
    .registers 4

    .line 404
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->haveRange:Z

    if-eqz v0, :cond_16

    cmpl-float v0, p1, p1

    if-eqz v0, :cond_9

    goto :goto_16

    .line 405
    :cond_9
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->minLinear:F

    iget v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->maxLinear:F

    invoke-static {p1, v0, v1}, Lcom/android/settingslib/display/BrightnessUtils;->convertLinearToGammaFloat(FFF)I

    move-result p1

    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessMath;->levelOfGamma(I)F

    move-result p1

    return p1

    .line 404
    :cond_16
    :goto_16
    const/high16 p1, 0x7fc00000    # Float.NaN

    return p1
.end method

.method linearOf(F)F
    .registers 5

    .line 395
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->haveRange:Z

    if-nez v0, :cond_7

    const/high16 p1, 0x7fc00000    # Float.NaN

    return p1

    .line 396
    :cond_7
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->minLinear:F

    iget v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->maxLinear:F

    .line 397
    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessMath;->gammaOfLevel(F)I

    move-result p1

    const v2, 0xffff

    invoke-static {p1, v2}, Ljava/lang/Math;->min(II)I

    move-result p1

    const/4 v2, 0x0

    invoke-static {v2, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 398
    invoke-static {v0, v1, p1}, Lcom/android/settingslib/display/BrightnessUtils;->convertGammaToLinearFloat(FFI)F

    move-result p1

    .line 399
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

    .line 154
    :try_start_1
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->available:Z
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_18

    if-nez v0, :cond_7

    monitor-exit p0

    return-void

    .line 155
    :cond_7
    :try_start_7
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->pendingRead:Ljava/lang/Runnable;

    if-eqz v0, :cond_12

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->bg:Landroid/os/Handler;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->pendingRead:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 156
    :cond_12
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->queueRead(I)V
    :try_end_16
    .catchall {:try_start_7 .. :try_end_16} :catchall_18

    .line 157
    monitor-exit p0

    return-void

    .line 153
    :catchall_18
    move-exception v0

    :try_start_19
    monitor-exit p0
    :try_end_1a
    .catchall {:try_start_19 .. :try_end_1a} :catchall_18

    throw v0
.end method

.method refreshForUser()V
    .registers 1

    .line 142
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->cancelReads()V

    .line 143
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->refresh()V

    .line 144
    return-void
.end method

.method release()V
    .registers 3

    .line 178
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->listener:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController$Listener;

    .line 179
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->clearTemporary()V

    .line 180
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->listening:Z

    if-eqz v0, :cond_17

    .line 181
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->listening:Z

    .line 182
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->bg:Landroid/os/Handler;

    new-instance v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController$$ExternalSyntheticLambda0;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 184
    :cond_17
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->cancelReads()V

    .line 185
    return-void
.end method

.method setListener(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController$Listener;)V
    .registers 2

    .line 125
    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->listener:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController$Listener;

    .line 126
    return-void
.end method

.method setListening(Z)V
    .registers 3

    .line 131
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->available:Z

    if-eqz v0, :cond_26

    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->listening:Z

    if-ne v0, p1, :cond_9

    goto :goto_26

    .line 132
    :cond_9
    iput-boolean p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->listening:Z

    .line 133
    if-nez p1, :cond_13

    .line 134
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->cancelReads()V

    .line 135
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->clearTemporary()V

    .line 137
    :cond_13
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->bg:Landroid/os/Handler;

    if-eqz p1, :cond_1d

    new-instance p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController$$ExternalSyntheticLambda4;

    invoke-direct {p1, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController$$ExternalSyntheticLambda4;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;)V

    goto :goto_22

    :cond_1d
    new-instance p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController$$ExternalSyntheticLambda0;

    invoke-direct {p1, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController$$ExternalSyntheticLambda0;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;)V

    :goto_22
    invoke-virtual {v0, p1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 138
    return-void

    .line 131
    :cond_26
    :goto_26
    return-void
.end method

.method setTemporary(FLcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;Z)V
    .registers 5

    .line 283
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->available:Z

    if-nez v0, :cond_5

    return-void

    .line 284
    :cond_5
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->gesture:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController$Gesture;

    if-nez v0, :cond_10

    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController$Gesture;

    invoke-direct {v0, p0, p2, p3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController$Gesture;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;Z)V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->gesture:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController$Gesture;

    .line 285
    :cond_10
    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->gesture:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController$Gesture;

    invoke-virtual {p2, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController$Gesture;->preview(F)V

    .line 286
    return-void
.end method
