.class Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow$1;
.super Landroid/database/ContentObserver;
.source "ShoalCollapsedRow.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;-><init>(Landroid/content/Context;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;Lcom/android/systemui/qs/QSHost;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;

.field final synthetic val$panel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;


# direct methods
.method constructor <init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;Landroid/os/Handler;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0,
            0x1010
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .line 70
    iput-object p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow$1;->val$panel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow$1;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;

    invoke-direct {p0, p2}, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V

    return-void
.end method

.method static synthetic lambda$onChange$0(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;)V
    .registers 1

    .line 73
    invoke-static {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->-$$Nest$mrebuild(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;)V

    return-void
.end method


# virtual methods
.method public onChange(Z)V
    .registers 4

    .line 73
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow$1;->val$panel:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow$1;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;

    new-instance v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow$1$$ExternalSyntheticLambda0;

    invoke-direct {v1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow$1$$ExternalSyntheticLambda0;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;)V

    invoke-virtual {p1, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->onMain(Ljava/lang/Runnable;)V

    .line 74
    return-void
.end method
