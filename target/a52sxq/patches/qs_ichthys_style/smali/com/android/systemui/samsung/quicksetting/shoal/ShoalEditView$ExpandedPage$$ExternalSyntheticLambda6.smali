.class public final synthetic Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage$$ExternalSyntheticLambda6;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;

.field public final synthetic f$1:Z

.field public final synthetic f$2:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;ZLjava/lang/String;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage$$ExternalSyntheticLambda6;->f$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;

    iput-boolean p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage$$ExternalSyntheticLambda6;->f$1:Z

    iput-object p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage$$ExternalSyntheticLambda6;->f$2:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 5

    .line 0
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage$$ExternalSyntheticLambda6;->f$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;

    iget-boolean v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage$$ExternalSyntheticLambda6;->f$1:Z

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage$$ExternalSyntheticLambda6;->f$2:Ljava/lang/String;

    invoke-virtual {v0, v1, v2, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$ExpandedPage;->lambda$bindOptions$3$com-android-systemui-samsung-quicksetting-shoal-ShoalEditView$ExpandedPage(ZLjava/lang/String;Landroid/view/View;)V

    return-void
.end method
