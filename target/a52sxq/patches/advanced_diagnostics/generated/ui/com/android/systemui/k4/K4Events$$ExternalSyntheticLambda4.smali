.class public final synthetic Lcom/android/systemui/k4/K4Events$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/android/systemui/k4/K4Network$Sink;


# instance fields
.field public final synthetic f$0:Lcom/android/systemui/k4/K4Events;

.field public final synthetic f$1:J


# direct methods
.method public synthetic constructor <init>(Lcom/android/systemui/k4/K4Events;J)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/systemui/k4/K4Events$$ExternalSyntheticLambda4;->f$0:Lcom/android/systemui/k4/K4Events;

    iput-wide p2, p0, Lcom/android/systemui/k4/K4Events$$ExternalSyntheticLambda4;->f$1:J

    return-void
.end method


# virtual methods
.method public final event(Ljava/lang/String;Ljava/lang/String;)V
    .registers 6

    .line 0
    iget-object v0, p0, Lcom/android/systemui/k4/K4Events$$ExternalSyntheticLambda4;->f$0:Lcom/android/systemui/k4/K4Events;

    iget-wide v1, p0, Lcom/android/systemui/k4/K4Events$$ExternalSyntheticLambda4;->f$1:J

    invoke-virtual {v0, v1, v2, p1, p2}, Lcom/android/systemui/k4/K4Events;->lambda$event$0$com-android-systemui-k4-K4Events(JLjava/lang/String;Ljava/lang/String;)V

    return-void
.end method
