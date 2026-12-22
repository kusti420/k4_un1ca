.class final Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Torch;
.super Ljava/lang/Object;
.source "ShoalFlashlightPopup.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Torch"
.end annotation


# static fields
.field private static final WORKER:Ljava/util/concurrent/ThreadPoolExecutor;


# instance fields
.field private final camera:Landroid/hardware/camera2/CameraManager;

.field private final impl:Lcom/android/systemui/statusbar/policy/FlashlightControllerImpl;

.field private final sec:Lcom/android/systemui/statusbar/policy/SecFlashlightControllerImpl;


# direct methods
.method static constructor <clinit>()V
    .registers 8

    .line 173
    new-instance v0, Ljava/util/concurrent/ThreadPoolExecutor;

    sget-object v5, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    new-instance v6, Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-direct {v6}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V

    new-instance v7, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Torch$$ExternalSyntheticLambda2;

    invoke-direct {v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Torch$$ExternalSyntheticLambda2;-><init>()V

    const/4 v1, 0x1

    const/4 v2, 0x1

    const-wide/16 v3, 0x1e

    invoke-direct/range {v0 .. v7}, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;Ljava/util/concurrent/ThreadFactory;)V

    sput-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Torch;->WORKER:Ljava/util/concurrent/ThreadPoolExecutor;

    .line 181
    sget-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Torch;->WORKER:Ljava/util/concurrent/ThreadPoolExecutor;

    invoke-virtual {v0, v1}, Ljava/util/concurrent/ThreadPoolExecutor;->allowCoreThreadTimeOut(Z)V

    .line 182
    return-void
.end method

.method private constructor <init>(Lcom/android/systemui/statusbar/policy/FlashlightControllerImpl;Lcom/android/systemui/statusbar/policy/SecFlashlightControllerImpl;Landroid/hardware/camera2/CameraManager;)V
    .registers 4

    .line 188
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 189
    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Torch;->impl:Lcom/android/systemui/statusbar/policy/FlashlightControllerImpl;

    .line 190
    iput-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Torch;->sec:Lcom/android/systemui/statusbar/policy/SecFlashlightControllerImpl;

    .line 191
    iput-object p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Torch;->camera:Landroid/hardware/camera2/CameraManager;

    .line 192
    return-void
.end method

.method static find(Landroid/content/Context;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Torch;
    .registers 6

    .line 196
    const-string v0, "ShoalQs"

    const/4 v1, 0x0

    :try_start_3
    sget-object v2, Lcom/android/systemui/Dependency;->sDependency:Lcom/android/systemui/Dependency;

    .line 197
    if-eqz v2, :cond_e

    const-class v3, Lcom/android/systemui/statusbar/policy/FlashlightController;

    invoke-virtual {v2, v3}, Lcom/android/systemui/Dependency;->getDependencyInner(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    goto :goto_f

    :cond_e
    move-object v2, v1

    .line 198
    :goto_f
    instance-of v3, v2, Lcom/android/systemui/statusbar/policy/FlashlightControllerImpl;

    if-nez v3, :cond_2e

    .line 199
    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "flashlight: no FlashlightControllerImpl in Dependency: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 200
    return-object v1

    .line 202
    :cond_2e
    check-cast v2, Lcom/android/systemui/statusbar/policy/FlashlightControllerImpl;

    .line 203
    iget-object v3, v2, Lcom/android/systemui/statusbar/policy/FlashlightControllerImpl;->mSecFlashlightController:Lcom/android/systemui/statusbar/policy/SecFlashlightControllerImpl;

    .line 204
    const-class v4, Landroid/hardware/camera2/CameraManager;

    invoke-virtual {p0, v4}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/hardware/camera2/CameraManager;

    .line 205
    if-eqz v3, :cond_45

    if-nez p0, :cond_3f

    goto :goto_45

    .line 209
    :cond_3f
    new-instance v4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Torch;

    invoke-direct {v4, v2, v3, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Torch;-><init>(Lcom/android/systemui/statusbar/policy/FlashlightControllerImpl;Lcom/android/systemui/statusbar/policy/SecFlashlightControllerImpl;Landroid/hardware/camera2/CameraManager;)V

    return-object v4

    .line 206
    :cond_45
    :goto_45
    const-string p0, "flashlight: no SecFlashlightController / CameraManager"

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_4a
    .catchall {:try_start_3 .. :try_end_4a} :catchall_4b

    .line 207
    return-object v1

    .line 210
    :catchall_4b
    move-exception p0

    .line 211
    const-string v2, "flashlight: controller lookup"

    invoke-static {v0, v2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 212
    return-object v1
.end method

.method static synthetic lambda$static$0(Ljava/lang/Runnable;)Ljava/lang/Thread;
    .registers 3

    .line 175
    new-instance v0, Ljava/lang/Thread;

    const-string v1, "ShoalTorch"

    invoke-direct {v0, p0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 176
    const/4 p0, 0x1

    invoke-virtual {v0, p0}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 177
    return-object v0
.end method


# virtual methods
.method controllable()Z
    .registers 4

    .line 219
    :try_start_0
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Torch;->sec:Lcom/android/systemui/statusbar/policy/SecFlashlightControllerImpl;

    invoke-virtual {v0}, Lcom/android/systemui/statusbar/policy/SecFlashlightControllerImpl;->isTorchStrengthControllable()Z

    move-result v0
    :try_end_6
    .catchall {:try_start_0 .. :try_end_6} :catchall_7

    return v0

    .line 220
    :catchall_7
    move-exception v0

    .line 221
    const-string v1, "ShoalQs"

    const-string v2, "flashlight: isTorchStrengthControllable"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 222
    const/4 v0, 0x0

    return v0
.end method

.method synthetic lambda$off$0$com-android-systemui-samsung-quicksetting-shoal-ShoalFlashlightPopup$Torch()V
    .registers 4

    .line 262
    :try_start_0
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Torch;->impl:Lcom/android/systemui/statusbar/policy/FlashlightControllerImpl;

    invoke-virtual {v0}, Lcom/android/systemui/statusbar/policy/FlashlightControllerImpl;->ensureCameraID()Ljava/lang/String;

    move-result-object v0

    .line 263
    if-eqz v0, :cond_e

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Torch;->camera:Landroid/hardware/camera2/CameraManager;

    const/4 v2, 0x0

    invoke-virtual {v1, v0, v2}, Landroid/hardware/camera2/CameraManager;->setTorchMode(Ljava/lang/String;Z)V
    :try_end_e
    .catchall {:try_start_0 .. :try_end_e} :catchall_f

    .line 266
    :cond_e
    goto :goto_17

    .line 264
    :catchall_f
    move-exception v0

    .line 265
    const-string v1, "ShoalQs"

    const-string v2, "flashlight: setTorchMode(false)"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 267
    :goto_17
    return-void
.end method

.method synthetic lambda$set$0$com-android-systemui-samsung-quicksetting-shoal-ShoalFlashlightPopup$Torch(IZ)V
    .registers 6

    .line 251
    :try_start_0
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Torch;->sec:Lcom/android/systemui/statusbar/policy/SecFlashlightControllerImpl;

    invoke-virtual {v0, p1, p2}, Lcom/android/systemui/statusbar/policy/SecFlashlightControllerImpl;->setFlashlightLevel(IZ)V
    :try_end_5
    .catchall {:try_start_0 .. :try_end_5} :catchall_6

    .line 254
    goto :goto_2f

    .line 252
    :catchall_6
    move-exception v0

    .line 253
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "flashlight: setFlashlightLevel("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, ", "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, ")"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "ShoalQs"

    invoke-static {p2, p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 255
    :goto_2f
    return-void
.end method

.method levels()I
    .registers 4

    .line 228
    :try_start_0
    sget-object v0, Lcom/android/systemui/statusbar/policy/SecFlashlightControllerImpl;->FLASHLIGHT_VALUE:[I

    .line 229
    if-eqz v0, :cond_9

    array-length v1, v0

    if-lez v1, :cond_9

    array-length v0, v0
    :try_end_8
    .catchall {:try_start_0 .. :try_end_8} :catchall_a

    return v0

    .line 232
    :cond_9
    goto :goto_12

    .line 230
    :catchall_a
    move-exception v0

    .line 231
    const-string v1, "ShoalQs"

    const-string v2, "flashlight: FLASHLIGHT_VALUE"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 233
    :goto_12
    const/4 v0, 0x5

    return v0
.end method

.method off()V
    .registers 3

    .line 260
    sget-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Torch;->WORKER:Ljava/util/concurrent/ThreadPoolExecutor;

    new-instance v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Torch$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Torch$$ExternalSyntheticLambda1;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Torch;)V

    invoke-virtual {v0, v1}, Ljava/util/concurrent/ThreadPoolExecutor;->execute(Ljava/lang/Runnable;)V

    .line 268
    return-void
.end method

.method savedLevel(I)I
    .registers 5

    .line 238
    nop

    .line 240
    :try_start_1
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Torch;->sec:Lcom/android/systemui/statusbar/policy/SecFlashlightControllerImpl;

    iget v0, v0, Lcom/android/systemui/statusbar/policy/SecFlashlightControllerImpl;->mFlashlightLevel:I
    :try_end_5
    .catchall {:try_start_1 .. :try_end_5} :catchall_6

    .line 243
    goto :goto_f

    .line 241
    :catchall_6
    move-exception v0

    .line 242
    const-string v1, "ShoalQs"

    const-string v2, "flashlight: mFlashlightLevel"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 v0, -0x1

    .line 244
    :goto_f
    invoke-static {v0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTorchLevels;->levelOfIndex(II)I

    move-result p1

    return p1
.end method

.method set(IZ)V
    .registers 5

    .line 249
    sget-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Torch;->WORKER:Ljava/util/concurrent/ThreadPoolExecutor;

    new-instance v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Torch$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Torch$$ExternalSyntheticLambda0;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFlashlightPopup$Torch;IZ)V

    invoke-virtual {v0, v1}, Ljava/util/concurrent/ThreadPoolExecutor;->execute(Ljava/lang/Runnable;)V

    .line 256
    return-void
.end method
