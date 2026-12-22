.class final Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$EyeClick;
.super Ljava/lang/Object;
.source "ShoalColorDialogs.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "EyeClick"
.end annotation


# instance fields
.field completion:Ljava/lang/Runnable;

.field final id:I

.field final on:Z

.field preview:[Z

.field final serial:J


# direct methods
.method constructor <init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;Z[ZLjava/lang/Runnable;)V
    .registers 5

    .line 225
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 226
    iput-boolean p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$EyeClick;->on:Z

    .line 227
    iput-object p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$EyeClick;->preview:[Z

    .line 228
    iput-object p4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$EyeClick;->completion:Ljava/lang/Runnable;

    .line 229
    iget p2, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;->id:I

    iput p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$EyeClick;->id:I

    .line 230
    iget-wide p1, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;->serial:J

    iput-wide p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$EyeClick;->serial:J

    .line 231
    return-void
.end method


# virtual methods
.method drained()V
    .registers 4

    .line 243
    invoke-static {}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->-$$Nest$sfgetpendingClick()Ljava/lang/ref/WeakReference;

    move-result-object v0

    if-eqz v0, :cond_28

    invoke-static {}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->-$$Nest$sfgetpendingClick()Ljava/lang/ref/WeakReference;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    if-eq v0, p0, :cond_11

    goto :goto_28

    .line 244
    :cond_11
    const/4 v0, 0x0

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->-$$Nest$sfputpendingClick(Ljava/lang/ref/WeakReference;)V

    .line 246
    :try_start_15
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$EyeClick;->completion:Ljava/lang/Runnable;

    if-eqz v0, :cond_1e

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$EyeClick;->completion:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V
    :try_end_1e
    .catchall {:try_start_15 .. :try_end_1e} :catchall_1f

    .line 249
    :cond_1e
    goto :goto_27

    .line 247
    :catchall_1f
    move-exception v0

    .line 248
    const-string v1, "ShoalQs"

    const-string v2, "eye comfort completion"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 250
    :goto_27
    return-void

    .line 243
    :cond_28
    :goto_28
    return-void
.end method

.method takeOver()V
    .registers 3

    .line 236
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$EyeClick;->preview:[Z

    if-nez v0, :cond_5

    return-void

    .line 237
    :cond_5
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$EyeClick;->preview:[Z

    const/4 v1, 0x0

    aput-boolean v1, v0, v1

    .line 238
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$EyeClick;->preview:[Z

    .line 239
    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$EyeClick;->completion:Ljava/lang/Runnable;

    .line 240
    return-void
.end method
