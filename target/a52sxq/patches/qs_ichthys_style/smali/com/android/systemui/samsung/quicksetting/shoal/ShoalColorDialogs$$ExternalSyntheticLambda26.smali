.class public final synthetic Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$$ExternalSyntheticLambda26;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$EyeAction;


# instance fields
.field public final synthetic f$0:Ljava/lang/Object;

.field public final synthetic f$1:I

.field public final synthetic f$2:Lcom/android/systemui/plugins/qs/QSTile;

.field public final synthetic f$3:Landroid/view/View;

.field public final synthetic f$4:Ljava/lang/Runnable;

.field public final synthetic f$5:I

.field public final synthetic f$6:I


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;ILcom/android/systemui/plugins/qs/QSTile;Landroid/view/View;Ljava/lang/Runnable;II)V
    .registers 8

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$$ExternalSyntheticLambda26;->f$0:Ljava/lang/Object;

    iput p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$$ExternalSyntheticLambda26;->f$1:I

    iput-object p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$$ExternalSyntheticLambda26;->f$2:Lcom/android/systemui/plugins/qs/QSTile;

    iput-object p4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$$ExternalSyntheticLambda26;->f$3:Landroid/view/View;

    iput-object p5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$$ExternalSyntheticLambda26;->f$4:Ljava/lang/Runnable;

    iput p6, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$$ExternalSyntheticLambda26;->f$5:I

    iput p7, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$$ExternalSyntheticLambda26;->f$6:I

    return-void
.end method


# virtual methods
.method public final open(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;)Z
    .registers 10

    .line 0
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$$ExternalSyntheticLambda26;->f$0:Ljava/lang/Object;

    iget v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$$ExternalSyntheticLambda26;->f$1:I

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$$ExternalSyntheticLambda26;->f$2:Lcom/android/systemui/plugins/qs/QSTile;

    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$$ExternalSyntheticLambda26;->f$3:Landroid/view/View;

    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$$ExternalSyntheticLambda26;->f$4:Ljava/lang/Runnable;

    iget v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$$ExternalSyntheticLambda26;->f$5:I

    iget v6, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$$ExternalSyntheticLambda26;->f$6:I

    move-object v7, p1

    invoke-static/range {v0 .. v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->lambda$eyeComfortSetMode$0(Ljava/lang/Object;ILcom/android/systemui/plugins/qs/QSTile;Landroid/view/View;Ljava/lang/Runnable;IILcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;)Z

    move-result p1

    return p1
.end method
