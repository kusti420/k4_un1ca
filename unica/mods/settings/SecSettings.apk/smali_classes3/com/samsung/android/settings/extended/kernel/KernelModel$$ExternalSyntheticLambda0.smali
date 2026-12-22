.class public final synthetic Lcom/samsung/android/settings/extended/kernel/KernelModel$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/samsung/android/settings/extended/kernel/KernelModel$Progress;


# instance fields
.field public final synthetic f$0:Lcom/samsung/android/settings/extended/kernel/KernelModel$Progress;

.field public final synthetic f$1:[J

.field public final synthetic f$2:J


# direct methods
.method public synthetic constructor <init>(Lcom/samsung/android/settings/extended/kernel/KernelModel$Progress;[JJ)V
    .registers 5

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/samsung/android/settings/extended/kernel/KernelModel$$ExternalSyntheticLambda0;->f$0:Lcom/samsung/android/settings/extended/kernel/KernelModel$Progress;

    iput-object p2, p0, Lcom/samsung/android/settings/extended/kernel/KernelModel$$ExternalSyntheticLambda0;->f$1:[J

    iput-wide p3, p0, Lcom/samsung/android/settings/extended/kernel/KernelModel$$ExternalSyntheticLambda0;->f$2:J

    return-void
.end method


# virtual methods
.method public final progress(JJ)V
    .registers 13

    .line 0
    iget-object v0, p0, Lcom/samsung/android/settings/extended/kernel/KernelModel$$ExternalSyntheticLambda0;->f$0:Lcom/samsung/android/settings/extended/kernel/KernelModel$Progress;

    iget-object v1, p0, Lcom/samsung/android/settings/extended/kernel/KernelModel$$ExternalSyntheticLambda0;->f$1:[J

    iget-wide v2, p0, Lcom/samsung/android/settings/extended/kernel/KernelModel$$ExternalSyntheticLambda0;->f$2:J

    move-wide v4, p1

    move-wide v6, p3

    invoke-static/range {v0 .. v7}, Lcom/samsung/android/settings/extended/kernel/KernelModel;->lambda$prepareLocked$0(Lcom/samsung/android/settings/extended/kernel/KernelModel$Progress;[JJJJ)V

    return-void
.end method
