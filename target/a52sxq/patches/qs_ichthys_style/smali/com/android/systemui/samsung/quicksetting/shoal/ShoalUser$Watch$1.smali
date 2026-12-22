.class Lcom/android/systemui/samsung/quicksetting/shoal/ShoalUser$Watch$1;
.super Landroid/database/ContentObserver;
.source "ShoalUser.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/systemui/samsung/quicksetting/shoal/ShoalUser$Watch;->bind()Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalUser$Watch;


# direct methods
.method constructor <init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalUser$Watch;Landroid/os/Handler;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 103
    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalUser$Watch$1;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalUser$Watch;

    invoke-direct {p0, p2}, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V

    return-void
.end method


# virtual methods
.method public onChange(Z)V
    .registers 2

    .line 107
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalUser$Watch$1;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalUser$Watch;

    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalUser$Watch;->-$$Nest$fgetobserver(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalUser$Watch;)Landroid/database/ContentObserver;

    move-result-object p1

    if-ne p0, p1, :cond_11

    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalUser$Watch$1;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalUser$Watch;

    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalUser$Watch;->-$$Nest$fgetchanged(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalUser$Watch;)Ljava/lang/Runnable;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 108
    :cond_11
    return-void
.end method
