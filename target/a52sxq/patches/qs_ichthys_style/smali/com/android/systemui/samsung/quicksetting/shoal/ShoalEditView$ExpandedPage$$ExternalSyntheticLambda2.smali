.class public final synthetic Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnScrollChangeListener;


# instance fields
.field public final synthetic f$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;

.field public final synthetic f$1:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;


# direct methods
.method public synthetic constructor <init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage$$ExternalSyntheticLambda2;->f$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;

    iput-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage$$ExternalSyntheticLambda2;->f$1:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    return-void
.end method


# virtual methods
.method public final onScrollChange(Landroid/view/View;IIII)V
    .registers 13

    .line 0
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage$$ExternalSyntheticLambda2;->f$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage$$ExternalSyntheticLambda2;->f$1:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    move-object v2, p1

    move v3, p2

    move v4, p3

    move v5, p4

    move v6, p5

    invoke-virtual/range {v0 .. v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->lambda$new$1$com-android-systemui-samsung-quicksetting-shoal-ShoalEditView$ExpandedPage(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;Landroid/view/View;IIII)V

    return-void
.end method
