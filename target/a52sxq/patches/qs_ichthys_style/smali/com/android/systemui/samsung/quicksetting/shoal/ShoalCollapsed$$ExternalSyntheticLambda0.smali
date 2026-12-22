.class public final synthetic Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsed$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;

.field public final synthetic f$1:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

.field public final synthetic f$2:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;Ljava/lang/Object;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsed$$ExternalSyntheticLambda0;->f$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;

    iput-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsed$$ExternalSyntheticLambda0;->f$1:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    iput-object p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsed$$ExternalSyntheticLambda0;->f$2:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsed$$ExternalSyntheticLambda0;->f$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsed$$ExternalSyntheticLambda0;->f$1:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsed$$ExternalSyntheticLambda0;->f$2:Ljava/lang/Object;

    invoke-static {v0, v1, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsed;->lambda$install$1(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;Ljava/lang/Object;)V

    return-void
.end method
