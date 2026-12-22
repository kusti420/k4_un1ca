.class public final synthetic Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$$ExternalSyntheticLambda10;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;

.field public final synthetic f$1:Z


# direct methods
.method public synthetic constructor <init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;Z)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$$ExternalSyntheticLambda10;->f$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;

    iput-boolean p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$$ExternalSyntheticLambda10;->f$1:Z

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$$ExternalSyntheticLambda10;->f$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;

    iget-boolean v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$$ExternalSyntheticLambda10;->f$1:Z

    invoke-virtual {v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->lambda$onVisibilityAggregated$0$com-android-systemui-samsung-quicksetting-shoal-ShoalHeader(Z)V

    return-void
.end method
