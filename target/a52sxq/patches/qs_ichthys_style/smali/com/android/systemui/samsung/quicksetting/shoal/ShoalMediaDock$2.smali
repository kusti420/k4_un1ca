.class Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$2;
.super Landroid/database/ContentObserver;
.source "ShoalMediaDock.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->setListening(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;


# direct methods
.method constructor <init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;Landroid/os/Handler;)V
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

    .line 350
    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$2;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;

    invoke-direct {p0, p2}, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V

    return-void
.end method


# virtual methods
.method synthetic lambda$onChange$0$com-android-systemui-samsung-quicksetting-shoal-ShoalMediaDock$2()V
    .registers 2

    .line 356
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$2;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->-$$Nest$mreadSettings(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;)V

    .line 357
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$2;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->-$$Nest$mpick(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;)V

    .line 358
    return-void
.end method

.method public onChange(Z)V
    .registers 2

    .line 354
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$2;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;

    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->-$$Nest$fgetlistening(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;)Z

    move-result p1

    if-eqz p1, :cond_1a

    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$2;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;

    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->-$$Nest$fgetsettingsObserver(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;)Landroid/database/ContentObserver;

    move-result-object p1

    if-eq p0, p1, :cond_11

    goto :goto_1a

    .line 355
    :cond_11
    new-instance p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$2$$ExternalSyntheticLambda0;

    invoke-direct {p1, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$2$$ExternalSyntheticLambda0;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$2;)V

    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->guarded(Ljava/lang/Runnable;)V

    .line 359
    return-void

    .line 354
    :cond_1a
    :goto_1a
    return-void
.end method
