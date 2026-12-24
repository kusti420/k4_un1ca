.class public final synthetic Lcom/android/systemui/k4/K4RadioCall$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:J

.field public final synthetic f$1:Landroid/content/Context;

.field public final synthetic f$2:Z


# direct methods
.method public synthetic constructor <init>(JLandroid/content/Context;Z)V
    .registers 5

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lcom/android/systemui/k4/K4RadioCall$$ExternalSyntheticLambda2;->f$0:J

    iput-object p3, p0, Lcom/android/systemui/k4/K4RadioCall$$ExternalSyntheticLambda2;->f$1:Landroid/content/Context;

    iput-boolean p4, p0, Lcom/android/systemui/k4/K4RadioCall$$ExternalSyntheticLambda2;->f$2:Z

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 5

    .line 0
    iget-wide v0, p0, Lcom/android/systemui/k4/K4RadioCall$$ExternalSyntheticLambda2;->f$0:J

    iget-object v2, p0, Lcom/android/systemui/k4/K4RadioCall$$ExternalSyntheticLambda2;->f$1:Landroid/content/Context;

    iget-boolean v3, p0, Lcom/android/systemui/k4/K4RadioCall$$ExternalSyntheticLambda2;->f$2:Z

    invoke-static {v0, v1, v2, v3}, Lcom/android/systemui/k4/K4RadioCall;->lambda$wake$0(JLandroid/content/Context;Z)V

    return-void
.end method
