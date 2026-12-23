.class Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$1;
.super Ljava/lang/Object;
.source "ShoalHeader.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;


# direct methods
.method constructor <init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 129
    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$1;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 132
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$1;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->-$$Nest$fputticking(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;Z)V

    .line 134
    :try_start_6
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$1;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_22

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$1;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->-$$Nest$fgetshownNow(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;)Z

    move-result v0

    if-nez v0, :cond_17

    goto :goto_22

    .line 135
    :cond_17
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$1;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->invalidate()V

    .line 136
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$1;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->-$$Nest$mscheduleTick(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;)V
    :try_end_21
    .catchall {:try_start_6 .. :try_end_21} :catchall_23

    .line 139
    goto :goto_2b

    .line 134
    :cond_22
    :goto_22
    return-void

    .line 137
    :catchall_23
    move-exception v0

    .line 138
    const-string v1, "ShoalQs"

    const-string v2, "header tick"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 140
    :goto_2b
    return-void
.end method
