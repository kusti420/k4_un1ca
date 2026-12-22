.class public final synthetic Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTooltip$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:[Landroid/view/View;

.field public final synthetic f$1:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;


# direct methods
.method public synthetic constructor <init>([Landroid/view/View;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTooltip$$ExternalSyntheticLambda0;->f$0:[Landroid/view/View;

    iput-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTooltip$$ExternalSyntheticLambda0;->f$1:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTooltip$$ExternalSyntheticLambda0;->f$0:[Landroid/view/View;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTooltip$$ExternalSyntheticLambda0;->f$1:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    invoke-static {v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTooltip;->lambda$panelListening$0([Landroid/view/View;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V

    return-void
.end method
