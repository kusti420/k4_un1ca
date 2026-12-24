.class public final synthetic Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$Ended$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$Ended;


# direct methods
.method public synthetic constructor <init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$Ended;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$Ended$$ExternalSyntheticLambda0;->f$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$Ended;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$Ended$$ExternalSyntheticLambda0;->f$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$Ended;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$Ended;->lambda$onSessionDestroyed$0$com-android-systemui-samsung-quicksetting-shoal-ShoalMediaDock$Ended()V

    return-void
.end method
