.class Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController$1;
.super Ljava/lang/Object;
.source "ShoalBrightnessController.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->queueRead(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;

.field final synthetic val$attempt:I

.field final synthetic val$session:I


# direct methods
.method constructor <init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;II)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 161
    iput p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController$1;->val$session:I

    iput p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController$1;->val$attempt:I

    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController$1;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 164
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController$1;->val$session:I

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController$1;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;

    invoke-static {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->-$$Nest$fgetbinding(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;)I

    move-result v1

    if-ne v0, v1, :cond_3b

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController$1;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;

    iget v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController$1;->val$session:I

    const/4 v2, 0x1

    invoke-static {v0, v2, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->-$$Nest$mreadInfo(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;ZI)Z

    move-result v0

    if-eqz v0, :cond_16

    goto :goto_3b

    .line 167
    :cond_16
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController$1;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;

    monitor-enter v0

    .line 168
    :try_start_19
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController$1;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;

    invoke-static {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->-$$Nest$fgetpendingRead(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;)Ljava/lang/Runnable;

    move-result-object v1

    if-ne v1, p0, :cond_36

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController$1;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;

    invoke-static {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->-$$Nest$fgetlistening(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;)Z

    move-result v1

    if-eqz v1, :cond_36

    iget v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController$1;->val$attempt:I

    const/4 v3, 0x2

    if-ge v1, v3, :cond_36

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController$1;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;

    iget v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController$1;->val$attempt:I

    add-int/2addr v3, v2

    invoke-static {v1, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;->-$$Nest$mqueueRead(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalBrightnessController;I)V

    .line 169
    :cond_36
    monitor-exit v0

    .line 170
    return-void

    .line 169
    :catchall_38
    move-exception v1

    monitor-exit v0
    :try_end_3a
    .catchall {:try_start_19 .. :try_end_3a} :catchall_38

    throw v1

    .line 164
    :cond_3b
    :goto_3b
    return-void
.end method
