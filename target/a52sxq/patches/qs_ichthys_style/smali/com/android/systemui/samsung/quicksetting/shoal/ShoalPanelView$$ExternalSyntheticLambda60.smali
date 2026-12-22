.class public final synthetic Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda60;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnLayoutChangeListener;


# instance fields
.field public final synthetic f$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;


# direct methods
.method public synthetic constructor <init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda60;->f$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    return-void
.end method


# virtual methods
.method public final onLayoutChange(Landroid/view/View;IIIIIIII)V
    .registers 11

    .line 0
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView$$ExternalSyntheticLambda60;->f$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;

    move-object p0, v0

    invoke-virtual/range {p0 .. p9}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->lambda$showEditor$0$com-android-systemui-samsung-quicksetting-shoal-ShoalPanelView(Landroid/view/View;IIIIIIII)V

    return-void
.end method
