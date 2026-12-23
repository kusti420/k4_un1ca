.class final Lcom/samsung/android/settings/extended/kernel/KernelModel$Plan;
.super Ljava/lang/Object;
.source "KernelModel.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/android/settings/extended/kernel/KernelModel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Plan"
.end annotation


# instance fields
.field final cacheNeed:J

.field final copies:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/samsung/android/settings/extended/kernel/KernelModel$Copy;",
            ">;"
        }
    .end annotation
.end field

.field final dataNeed:J

.field final shortOf:Lcom/samsung/android/settings/extended/kernel/KernelModel$Short;

.field final zip:Ljava/io/File;

.field final zipInCache:Z


# direct methods
.method constructor <init>(Ljava/io/File;ZLjava/util/List;JJLcom/samsung/android/settings/extended/kernel/KernelModel$Short;)V
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            "Z",
            "Ljava/util/List<",
            "Lcom/samsung/android/settings/extended/kernel/KernelModel$Copy;",
            ">;JJ",
            "Lcom/samsung/android/settings/extended/kernel/KernelModel$Short;",
            ")V"
        }
    .end annotation

    .line 292
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 293
    iput-object p1, p0, Lcom/samsung/android/settings/extended/kernel/KernelModel$Plan;->zip:Ljava/io/File;

    .line 294
    iput-boolean p2, p0, Lcom/samsung/android/settings/extended/kernel/KernelModel$Plan;->zipInCache:Z

    .line 295
    iput-object p3, p0, Lcom/samsung/android/settings/extended/kernel/KernelModel$Plan;->copies:Ljava/util/List;

    .line 296
    iput-wide p4, p0, Lcom/samsung/android/settings/extended/kernel/KernelModel$Plan;->cacheNeed:J

    .line 297
    iput-wide p6, p0, Lcom/samsung/android/settings/extended/kernel/KernelModel$Plan;->dataNeed:J

    .line 298
    iput-object p8, p0, Lcom/samsung/android/settings/extended/kernel/KernelModel$Plan;->shortOf:Lcom/samsung/android/settings/extended/kernel/KernelModel$Short;

    return-void
.end method
