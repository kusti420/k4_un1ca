.class public final synthetic Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage$$ExternalSyntheticLambda9;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# instance fields
.field public final synthetic f$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;

.field public final synthetic f$1:I

.field public final synthetic f$2:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditJunctionView;


# direct methods
.method public synthetic constructor <init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;ILcom/android/systemui/samsung/quicksetting/shoal/ShoalEditJunctionView;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage$$ExternalSyntheticLambda9;->f$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;

    iput p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage$$ExternalSyntheticLambda9;->f$1:I

    iput-object p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage$$ExternalSyntheticLambda9;->f$2:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditJunctionView;

    return-void
.end method


# virtual methods
.method public final onLongClick(Landroid/view/View;)Z
    .registers 5

    .line 0
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage$$ExternalSyntheticLambda9;->f$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;

    iget v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage$$ExternalSyntheticLambda9;->f$1:I

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage$$ExternalSyntheticLambda9;->f$2:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditJunctionView;

    invoke-virtual {v0, v1, v2, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->lambda$junctionView$1$com-android-systemui-samsung-quicksetting-shoal-ShoalEditView$ExpandedPage(ILcom/android/systemui/samsung/quicksetting/shoal/ShoalEditJunctionView;Landroid/view/View;)Z

    move-result p1

    return p1
.end method
