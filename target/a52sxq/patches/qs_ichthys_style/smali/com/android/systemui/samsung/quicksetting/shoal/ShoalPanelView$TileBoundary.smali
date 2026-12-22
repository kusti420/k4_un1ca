.class final Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$TileBoundary;
.super Landroid/content/BroadcastReceiver;
.source "ShoalPanelView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "TileBoundary"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;


# direct methods
.method private constructor <init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            null
        }
    .end annotation

    .line 841
    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$TileBoundary;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView-IA;)V
    .registers 3

    invoke-direct {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$TileBoundary;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 3

    .line 843
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$TileBoundary;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->-$$Nest$fgetwatchingTileUser(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)Z

    move-result p1

    if-eqz p1, :cond_d

    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$TileBoundary;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    invoke-virtual {p1, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->onMain(Ljava/lang/Runnable;)V

    .line 844
    :cond_d
    return-void
.end method

.method public run()V
    .registers 4

    .line 847
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$TileBoundary;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->-$$Nest$fgetstarted(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)Z

    move-result v0

    if-nez v0, :cond_9

    return-void

    .line 848
    :cond_9
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$TileBoundary;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->onTilesChanged()V

    .line 849
    invoke-static {}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsed;->rowForMotion()Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;

    move-result-object v0

    .line 850
    if-eqz v0, :cond_1d

    sget-object v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalQs;->livePanel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$TileBoundary;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    if-ne v1, v2, :cond_1d

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->onTilesChanged()V

    .line 852
    :cond_1d
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$TileBoundary;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->-$$Nest$fgetmain(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$TileBoundary;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    invoke-static {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->-$$Nest$fgettileRetry(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$TileBoundary;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->hasCallbacks(Ljava/lang/Runnable;)Z

    move-result v0

    if-nez v0, :cond_36

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$TileBoundary;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    const/16 v1, 0xfa

    invoke-static {v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->-$$Nest$fputretryDelay(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;I)V

    .line 853
    :cond_36
    return-void
.end method
