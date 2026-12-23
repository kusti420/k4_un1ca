.class public final synthetic Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$$ExternalSyntheticLambda21;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$Segmented$OnSelect;


# instance fields
.field public final synthetic f$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;

.field public final synthetic f$1:Landroid/view/View;

.field public final synthetic f$2:Lcom/android/systemui/plugins/qs/QSTile;

.field public final synthetic f$3:[Z

.field public final synthetic f$4:Ljava/lang/Runnable;


# direct methods
.method public synthetic constructor <init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;Landroid/view/View;Lcom/android/systemui/plugins/qs/QSTile;[ZLjava/lang/Runnable;)V
    .registers 6

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$$ExternalSyntheticLambda21;->f$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;

    iput-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$$ExternalSyntheticLambda21;->f$1:Landroid/view/View;

    iput-object p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$$ExternalSyntheticLambda21;->f$2:Lcom/android/systemui/plugins/qs/QSTile;

    iput-object p4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$$ExternalSyntheticLambda21;->f$3:[Z

    iput-object p5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$$ExternalSyntheticLambda21;->f$4:Ljava/lang/Runnable;

    return-void
.end method


# virtual methods
.method public final select(I)V
    .registers 8

    .line 0
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$$ExternalSyntheticLambda21;->f$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$$ExternalSyntheticLambda21;->f$1:Landroid/view/View;

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$$ExternalSyntheticLambda21;->f$2:Lcom/android/systemui/plugins/qs/QSTile;

    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$$ExternalSyntheticLambda21;->f$3:[Z

    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$$ExternalSyntheticLambda21;->f$4:Ljava/lang/Runnable;

    move v5, p1

    invoke-static/range {v0 .. v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->lambda$showNightLight$5(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;Landroid/view/View;Lcom/android/systemui/plugins/qs/QSTile;[ZLjava/lang/Runnable;I)V

    return-void
.end method
