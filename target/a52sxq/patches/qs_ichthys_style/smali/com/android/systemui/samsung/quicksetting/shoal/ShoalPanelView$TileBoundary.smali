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

    .line 860
    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$TileBoundary;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView-IA;)V
    .registers 3

    invoke-direct {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$TileBoundary;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    return-void
.end method

.method static synthetic lambda$run$0(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V
    .registers 1

    .line 867
    invoke-static {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->-$$Nest$mbindUser(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 3

    .line 862
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$TileBoundary;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->-$$Nest$fgetwatchingTileUser(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)Z

    move-result p1

    if-eqz p1, :cond_d

    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$TileBoundary;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    invoke-virtual {p1, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->onMain(Ljava/lang/Runnable;)V

    .line 863
    :cond_d
    return-void
.end method

.method public run()V
    .registers 4

    .line 866
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$TileBoundary;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->-$$Nest$fgetstarted(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)Z

    move-result v0

    if-nez v0, :cond_9

    return-void

    .line 867
    :cond_9
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$TileBoundary;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    new-instance v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$TileBoundary$$ExternalSyntheticLambda0;

    invoke-direct {v1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$TileBoundary$$ExternalSyntheticLambda0;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    invoke-static {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->-$$Nest$smguarded(Ljava/lang/Runnable;)V

    .line 868
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$TileBoundary;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->onTilesChanged()V

    .line 869
    invoke-static {}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsed;->rowForMotion()Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;

    move-result-object v0

    .line 870
    if-eqz v0, :cond_27

    sget-object v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalQs;->livePanel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$TileBoundary;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    if-ne v1, v2, :cond_27

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->onTilesChanged()V

    .line 872
    :cond_27
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$TileBoundary;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->-$$Nest$fgetmain(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$TileBoundary;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    invoke-static {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->-$$Nest$fgettileRetry(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$TileBoundary;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->hasCallbacks(Ljava/lang/Runnable;)Z

    move-result v0

    if-nez v0, :cond_40

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$TileBoundary;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    const/16 v1, 0xfa

    invoke-static {v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->-$$Nest$fputretryDelay(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;I)V

    .line 873
    :cond_40
    return-void
.end method
