.class final Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController$Gesture;
.super Ljava/lang/Object;
.source "ShoalBrightnessController.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "Gesture"
.end annotation


# instance fields
.field private latest:F

.field private final mode:I

.field private posted:Z

.field private showing:Z

.field private stale:Z

.field final synthetic this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;

.field private final user:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;


# direct methods
.method constructor <init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;Z)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010,
            0x0,
            0x0
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .line 313
    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController$Gesture;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 314
    iput-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController$Gesture;->user:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;

    .line 315
    if-eqz p3, :cond_b

    const/4 p1, 0x1

    goto :goto_c

    .line 316
    :cond_b
    const/4 p1, 0x0

    :goto_c
    iput p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController$Gesture;->mode:I

    .line 317
    return-void
.end method

.method private allowed()Z
    .registers 5

    .line 336
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController$Gesture;->user:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return v1

    .line 338
    :cond_6
    :try_start_6
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController$Gesture;->user:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;

    iget-object v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;->context:Landroid/content/Context;

    const-class v2, Landroid/os/UserManager;

    invoke-virtual {v0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/UserManager;

    .line 339
    if-eqz v0, :cond_39

    const-string v2, "no_config_brightness"

    invoke-virtual {v0, v2}, Landroid/os/UserManager;->hasUserRestriction(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1d

    goto :goto_39

    .line 340
    :cond_1d
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController$Gesture;->user:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;

    iget-object v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v2, "screen_brightness_mode"

    invoke-static {v0, v2, v1}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    .line 342
    iget v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController$Gesture;->mode:I

    if-ne v2, v0, :cond_38

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController$Gesture;->user:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;->active()Z

    move-result v0
    :try_end_35
    .catchall {:try_start_6 .. :try_end_35} :catchall_3a

    if-eqz v0, :cond_38

    const/4 v1, 0x1

    :cond_38
    return v1

    .line 339
    :cond_39
    :goto_39
    return v1

    .line 343
    :catchall_3a
    move-exception v0

    .line 344
    const-string v2, "ShoalQs"

    const-string v3, "brightness: gesture policy"

    invoke-static {v2, v3, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 345
    return v1
.end method

.method private clear()V
    .registers 5

    .line 376
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController$Gesture;->showing:Z

    if-nez v0, :cond_5

    return-void

    .line 378
    :cond_5
    :try_start_5
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController$Gesture;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->-$$Nest$fgetsetTemporaryBrightness(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;)Ljava/lang/reflect/Method;

    move-result-object v0

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController$Gesture;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;

    invoke-static {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->-$$Nest$fgetdm(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;)Landroid/hardware/display/DisplayManager;

    move-result-object v1

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController$Gesture;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;

    invoke-static {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->-$$Nest$fgetdisplayId(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/high16 v3, 0x7fc00000    # Float.NaN

    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    filled-new-array {v2, v3}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 379
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController$Gesture;->showing:Z
    :try_end_2b
    .catchall {:try_start_5 .. :try_end_2b} :catchall_2c

    .line 382
    goto :goto_34

    .line 380
    :catchall_2c
    move-exception v0

    .line 381
    const-string v1, "ShoalQs"

    const-string v2, "brightness: preview clear failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 383
    :goto_34
    return-void
.end method


# virtual methods
.method apply(FZ)V
    .registers 7

    .line 351
    if-nez p2, :cond_c

    invoke-static {p1}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    if-eqz v0, :cond_c

    .line 352
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController$Gesture;->clear()V

    .line 353
    return-void

    .line 355
    :cond_c
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController$Gesture;->stale:Z

    if-eqz v0, :cond_13

    const/high16 p1, 0x7fc00000    # Float.NaN

    goto :goto_19

    :cond_13
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController$Gesture;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;

    invoke-static {v0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->-$$Nest$mtoLinear(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;F)F

    move-result p1

    .line 356
    :goto_19
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController$Gesture;->stale:Z

    const/4 v1, 0x1

    if-nez v0, :cond_26

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController$Gesture;->allowed()Z

    move-result v0

    if-nez v0, :cond_26

    iput-boolean v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController$Gesture;->stale:Z

    .line 357
    :cond_26
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController$Gesture;->stale:Z

    if-nez v0, :cond_83

    invoke-static {p1}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    if-nez v0, :cond_83

    .line 359
    if-eqz p2, :cond_57

    .line 360
    :try_start_32
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController$Gesture;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->-$$Nest$fgetsetBrightness(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;)Ljava/lang/reflect/Method;

    move-result-object v0

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController$Gesture;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;

    invoke-static {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->-$$Nest$fgetdm(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;)Landroid/hardware/display/DisplayManager;

    move-result-object v1

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController$Gesture;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;

    invoke-static {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->-$$Nest$fgetdisplayId(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    filled-new-array {v2, p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 361
    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController$Gesture;->showing:Z

    goto :goto_7a

    .line 363
    :cond_57
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController$Gesture;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->-$$Nest$fgetsetTemporaryBrightness(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;)Ljava/lang/reflect/Method;

    move-result-object v0

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController$Gesture;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;

    invoke-static {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->-$$Nest$fgetdm(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;)Landroid/hardware/display/DisplayManager;

    move-result-object v2

    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController$Gesture;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;

    invoke-static {v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->-$$Nest$fgetdisplayId(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    filled-new-array {v3, p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v0, v2, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 364
    iput-boolean v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController$Gesture;->showing:Z
    :try_end_7a
    .catchall {:try_start_32 .. :try_end_7a} :catchall_7b

    .line 366
    :goto_7a
    return-void

    .line 367
    :catchall_7b
    move-exception p1

    .line 368
    const-string v0, "ShoalQs"

    const-string v1, "brightness: display write failed"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 371
    :cond_83
    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController$Gesture;->clear()V

    .line 372
    if-eqz p2, :cond_8d

    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController$Gesture;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;

    invoke-virtual {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->refresh()V

    .line 373
    :cond_8d
    return-void
.end method

.method declared-synchronized preview(F)V
    .registers 2

    monitor-enter p0

    .line 320
    :try_start_1
    iput p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController$Gesture;->latest:F

    .line 321
    iget-boolean p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController$Gesture;->posted:Z
    :try_end_5
    .catchall {:try_start_1 .. :try_end_5} :catchall_17

    if-eqz p1, :cond_9

    monitor-exit p0

    return-void

    .line 322
    :cond_9
    :try_start_9
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController$Gesture;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;

    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->-$$Nest$fgetbg(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;)Landroid/os/Handler;

    move-result-object p1

    invoke-virtual {p1, p0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    move-result p1

    iput-boolean p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController$Gesture;->posted:Z
    :try_end_15
    .catchall {:try_start_9 .. :try_end_15} :catchall_17

    .line 323
    monitor-exit p0

    return-void

    .line 319
    :catchall_17
    move-exception p1

    :try_start_18
    monitor-exit p0
    :try_end_19
    .catchall {:try_start_18 .. :try_end_19} :catchall_17

    throw p1
.end method

.method public run()V
    .registers 3

    .line 328
    monitor-enter p0

    .line 329
    :try_start_1
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController$Gesture;->latest:F

    .line 330
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController$Gesture;->posted:Z

    .line 331
    monitor-exit p0
    :try_end_7
    .catchall {:try_start_1 .. :try_end_7} :catchall_b

    .line 332
    invoke-virtual {p0, v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController$Gesture;->apply(FZ)V

    .line 333
    return-void

    .line 331
    :catchall_b
    move-exception v0

    :try_start_c
    monitor-exit p0
    :try_end_d
    .catchall {:try_start_c .. :try_end_d} :catchall_b

    throw v0
.end method
