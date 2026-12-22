.class Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$2;
.super Landroid/database/ContentObserver;
.source "ShoalPanelView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->watchSliderPlace(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;


# direct methods
.method constructor <init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;Landroid/os/Handler;)V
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

    .line 1507
    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$2;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    invoke-direct {p0, p2}, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V

    return-void
.end method

.method static synthetic lambda$onChange$0(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V
    .registers 1

    .line 1510
    invoke-static {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->-$$Nest$mplaceSlider(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    return-void
.end method

.method static synthetic lambda$onChange$1(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V
    .registers 1

    .line 1511
    invoke-static {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->-$$Nest$mrestyleAll(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    return-void
.end method


# virtual methods
.method public onChange(Z)V
    .registers 3

    .line 1510
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$2;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$2$$ExternalSyntheticLambda0;

    invoke-direct {v0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$2$$ExternalSyntheticLambda0;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->-$$Nest$smguarded(Ljava/lang/Runnable;)V

    .line 1511
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$2;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$2$$ExternalSyntheticLambda1;

    invoke-direct {v0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$2$$ExternalSyntheticLambda1;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->-$$Nest$smguarded(Ljava/lang/Runnable;)V

    .line 1512
    return-void
.end method
