.class Lcom/android/systemui/recents/slim/SlimSystem$1;
.super Ljava/lang/Object;
.source "SlimSystem.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/systemui/recents/slim/SlimSystem;->split(III)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$a:I

.field final synthetic val$b:I

.field final synthetic val$controller:Ljava/lang/Object;

.field final synthetic val$options:Landroid/os/Bundle;

.field final synthetic val$owner:I

.field final synthetic val$start:Ljava/lang/reflect/Method;


# direct methods
.method constructor <init>(ILjava/lang/reflect/Method;Ljava/lang/Object;ILandroid/os/Bundle;I)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 96
    iput p1, p0, Lcom/android/systemui/recents/slim/SlimSystem$1;->val$owner:I

    iput-object p2, p0, Lcom/android/systemui/recents/slim/SlimSystem$1;->val$start:Ljava/lang/reflect/Method;

    iput-object p3, p0, Lcom/android/systemui/recents/slim/SlimSystem$1;->val$controller:Ljava/lang/Object;

    iput p4, p0, Lcom/android/systemui/recents/slim/SlimSystem$1;->val$a:I

    iput-object p5, p0, Lcom/android/systemui/recents/slim/SlimSystem$1;->val$options:Landroid/os/Bundle;

    iput p6, p0, Lcom/android/systemui/recents/slim/SlimSystem$1;->val$b:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 12

    .line 101
    const-string v1, "SlimRecents"

    :try_start_2
    iget v0, p0, Lcom/android/systemui/recents/slim/SlimSystem$1;->val$owner:I

    if-ltz v0, :cond_60

    invoke-static {}, Lcom/android/systemui/recents/slim/SlimTasks;->currentUser()I

    move-result v0

    iget v2, p0, Lcom/android/systemui/recents/slim/SlimSystem$1;->val$owner:I

    if-eq v0, v2, :cond_f

    goto :goto_60

    .line 102
    :cond_f
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimSystem$1;->val$start:Ljava/lang/reflect/Method;

    iget-object v2, p0, Lcom/android/systemui/recents/slim/SlimSystem$1;->val$controller:Ljava/lang/Object;

    iget v3, p0, Lcom/android/systemui/recents/slim/SlimSystem$1;->val$a:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    iget-object v5, p0, Lcom/android/systemui/recents/slim/SlimSystem$1;->val$options:Landroid/os/Bundle;

    iget v3, p0, Lcom/android/systemui/recents/slim/SlimSystem$1;->val$b:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    const/4 v3, 0x0

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    const/high16 v3, 0x3f000000    # 0.5f

    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v9

    const/4 v10, 0x0

    const/4 v7, 0x0

    filled-new-array/range {v4 .. v10}, [Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 103
    iget v0, p0, Lcom/android/systemui/recents/slim/SlimSystem$1;->val$a:I

    iget v2, p0, Lcom/android/systemui/recents/slim/SlimSystem$1;->val$b:I

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "split screen: task "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " top/left, task "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " bottom/right"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_5f
    .catchall {:try_start_2 .. :try_end_5f} :catchall_61

    .line 106
    goto :goto_86

    .line 101
    :cond_60
    :goto_60
    return-void

    .line 104
    :catchall_61
    move-exception v0

    .line 105
    iget v2, p0, Lcom/android/systemui/recents/slim/SlimSystem$1;->val$a:I

    iget v3, p0, Lcom/android/systemui/recents/slim/SlimSystem$1;->val$b:I

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "SplitScreenController.startTasks "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, " + "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 107
    :goto_86
    return-void
.end method
