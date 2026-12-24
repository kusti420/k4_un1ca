.class public final synthetic Lcom/android/systemui/k4/K4Events$$ExternalSyntheticLambda8;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/systemui/k4/K4Events;

.field public final synthetic f$1:Lcom/android/systemui/k4/K4Events$Lines;

.field public final synthetic f$2:J


# direct methods
.method public synthetic constructor <init>(Lcom/android/systemui/k4/K4Events;Lcom/android/systemui/k4/K4Events$Lines;J)V
    .registers 5

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/systemui/k4/K4Events$$ExternalSyntheticLambda8;->f$0:Lcom/android/systemui/k4/K4Events;

    iput-object p2, p0, Lcom/android/systemui/k4/K4Events$$ExternalSyntheticLambda8;->f$1:Lcom/android/systemui/k4/K4Events$Lines;

    iput-wide p3, p0, Lcom/android/systemui/k4/K4Events$$ExternalSyntheticLambda8;->f$2:J

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 5

    .line 0
    iget-object v0, p0, Lcom/android/systemui/k4/K4Events$$ExternalSyntheticLambda8;->f$0:Lcom/android/systemui/k4/K4Events;

    iget-object v1, p0, Lcom/android/systemui/k4/K4Events$$ExternalSyntheticLambda8;->f$1:Lcom/android/systemui/k4/K4Events$Lines;

    iget-wide v2, p0, Lcom/android/systemui/k4/K4Events$$ExternalSyntheticLambda8;->f$2:J

    invoke-virtual {v0, v1, v2, v3}, Lcom/android/systemui/k4/K4Events;->lambda$restore$0$com-android-systemui-k4-K4Events(Lcom/android/systemui/k4/K4Events$Lines;J)V

    return-void
.end method
