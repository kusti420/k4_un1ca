.class public final synthetic Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles;

.field public final synthetic f$1:I

.field public final synthetic f$2:Ljava/lang/Runnable;


# direct methods
.method public synthetic constructor <init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles;ILjava/lang/Runnable;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$$ExternalSyntheticLambda3;->f$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles;

    iput p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$$ExternalSyntheticLambda3;->f$1:I

    iput-object p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$$ExternalSyntheticLambda3;->f$2:Ljava/lang/Runnable;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$$ExternalSyntheticLambda3;->f$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles;

    iget v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$$ExternalSyntheticLambda3;->f$1:I

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$$ExternalSyntheticLambda3;->f$2:Ljava/lang/Runnable;

    invoke-virtual {v0, v1, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles;->lambda$load$0$com-android-systemui-samsung-quicksetting-shoal-ShoalEditTiles(ILjava/lang/Runnable;)V

    return-void
.end method
