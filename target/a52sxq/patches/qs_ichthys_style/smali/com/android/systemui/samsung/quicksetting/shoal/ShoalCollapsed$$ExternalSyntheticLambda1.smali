.class public final synthetic Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsed$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

.field public final synthetic f$1:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;


# direct methods
.method public synthetic constructor <init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsed$$ExternalSyntheticLambda1;->f$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    iput-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsed$$ExternalSyntheticLambda1;->f$1:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsed$$ExternalSyntheticLambda1;->f$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsed$$ExternalSyntheticLambda1;->f$1:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;

    invoke-static {v0, v1, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsed;->lambda$install$0(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;Ljava/lang/Object;)V

    return-void
.end method
