.class public final synthetic Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Ljava/lang/Object;

.field public final synthetic f$1:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;

.field public final synthetic f$2:Lcom/android/systemui/plugins/qs/QSTile;

.field public final synthetic f$3:I

.field public final synthetic f$4:Ljava/lang/Runnable;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;Lcom/android/systemui/plugins/qs/QSTile;ILjava/lang/Runnable;)V
    .registers 6

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$$ExternalSyntheticLambda4;->f$0:Ljava/lang/Object;

    iput-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$$ExternalSyntheticLambda4;->f$1:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;

    iput-object p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$$ExternalSyntheticLambda4;->f$2:Lcom/android/systemui/plugins/qs/QSTile;

    iput p4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$$ExternalSyntheticLambda4;->f$3:I

    iput-object p5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$$ExternalSyntheticLambda4;->f$4:Ljava/lang/Runnable;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 6

    .line 0
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$$ExternalSyntheticLambda4;->f$0:Ljava/lang/Object;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$$ExternalSyntheticLambda4;->f$1:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$$ExternalSyntheticLambda4;->f$2:Lcom/android/systemui/plugins/qs/QSTile;

    iget v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$$ExternalSyntheticLambda4;->f$3:I

    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$$ExternalSyntheticLambda4;->f$4:Ljava/lang/Runnable;

    invoke-static {v0, v1, v2, v3, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->lambda$eyeComfortSetMode$3(Ljava/lang/Object;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;Lcom/android/systemui/plugins/qs/QSTile;ILjava/lang/Runnable;)V

    return-void
.end method
