.class public final synthetic Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/android/systemui/plugins/qs/QSTile$Callback;


# instance fields
.field public final synthetic f$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles;

.field public final synthetic f$1:Lcom/android/systemui/plugins/qs/QSTile;

.field public final synthetic f$2:Ljava/lang/Runnable;


# direct methods
.method public synthetic constructor <init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles;Lcom/android/systemui/plugins/qs/QSTile;Ljava/lang/Runnable;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$$ExternalSyntheticLambda2;->f$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles;

    iput-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$$ExternalSyntheticLambda2;->f$1:Lcom/android/systemui/plugins/qs/QSTile;

    iput-object p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$$ExternalSyntheticLambda2;->f$2:Ljava/lang/Runnable;

    return-void
.end method


# virtual methods
.method public final onStateChanged(Lcom/android/systemui/plugins/qs/QSTile$State;)V
    .registers 5

    .line 0
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$$ExternalSyntheticLambda2;->f$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$$ExternalSyntheticLambda2;->f$1:Lcom/android/systemui/plugins/qs/QSTile;

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$$ExternalSyntheticLambda2;->f$2:Ljava/lang/Runnable;

    invoke-virtual {v0, v1, v2, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles;->lambda$collect$1$com-android-systemui-samsung-quicksetting-shoal-ShoalEditTiles(Lcom/android/systemui/plugins/qs/QSTile;Ljava/lang/Runnable;Lcom/android/systemui/plugins/qs/QSTile$State;)V

    return-void
.end method
